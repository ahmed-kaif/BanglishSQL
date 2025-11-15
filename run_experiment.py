import os
import glob
import json
import re
import sqlite3
import pandas as pd
from datasets import load_dataset, Dataset, DatasetDict
from transformers import (
    MT5ForConditionalGeneration,
    MT5Tokenizer,
    Trainer,
    TrainingArguments,
    DataCollatorForSeq2Seq
)
from sqlalchemy import create_engine, text
import warnings

# --- 0. GLOBAL CONFIGURATION ---
# --- Adjust these settings as needed ---

BASE_DATA_DIR = "NL_to_SQL"          # Your main data folder
DB_OUTPUT_DIR = "./databases"        # Folder to store the created .sqlite files
MODEL_OUTPUT_DIR = "./nl2sql_model"  # Folder to save your trained model

# Model & Training Hyperparameters
MODEL_NAME = "google/mt5-base"      # Small, fast model.
MAX_INPUT_LENGTH = 512
MAX_TARGET_LENGTH = 128
BATCH_SIZE = 1                      # Increase if your GPU (if any) allows
NUM_EPOCHS = 5                       # Increased for better results
LEARNING_RATE = 5e-5
TEST_SPLIT_SIZE = 0.2                # Use 20% of data for the test set

# Suppress warnings
warnings.filterwarnings("ignore")
os.environ["TOKENIZERS_PARALLELISM"] = "false"

# --- 1. DATABASE AND DATA PREPARATION ---

def setup_databases(base_dir, output_dir):
    """
    Finds all .sql files and creates a .sqlite database for each.
    Returns a map of {db_id: db_path}
    """
    print(f"--- Setting up databases in {output_dir} ---")
    os.makedirs(output_dir, exist_ok=True)
    
    sql_files = glob.glob(os.path.join(base_dir, "*", "*.sql"))
    db_path_map = {}
    
    for sql_file in sql_files:
        db_id = os.path.basename(os.path.dirname(sql_file))
        db_path = os.path.join(output_dir, f"{db_id}.sqlite")
        
        # Remove existing database to start fresh
        if os.path.exists(db_path):
            os.remove(db_path)
        
        try:
            with open(sql_file, 'r', encoding='utf-8') as f:
                sql_script = f.read()

            # Create/connect to the database
            conn = sqlite3.connect(db_path)
            cursor = conn.cursor()
            
            # Execute the SQL script with IGNORE errors for constraints
            # Split by semicolon and execute statements individually
            statements = [s.strip() for s in sql_script.split(';') if s.strip()]
            for statement in statements:
                try:
                    cursor.execute(statement)
                except sqlite3.IntegrityError as e:
                    # Skip UNIQUE constraint violations - these are expected duplicates
                    if 'UNIQUE constraint failed' in str(e):
                        pass  # Ignore duplicate entries
                    else:
                        raise  # Re-raise other integrity errors
                except sqlite3.OperationalError as e:
                    # Skip column not found errors - schema mismatch with data
                    if 'no column named' in str(e) or 'no such table' in str(e):
                        pass  # Ignore schema mismatches
                    else:
                        raise  # Re-raise other operational errors
            
            conn.commit()
            conn.close()
            
            db_path_map[db_id] = db_path
            print(f"  [OK] Created database: {db_path} (ID: {db_id})")
        
        except Exception as e:
            print(f"  [ERROR] Failed to create {db_path}: {e}")
            
    return db_path_map


def load_and_combine_data(base_dir):
    """
    Finds all .json files, loads them, and combines them into a
    Hugging Face Dataset, adding 'db_id' and 'db_schema_raw'.
    """
    print(f"--- Loading and combining JSON data from {base_dir} ---")
    json_files = glob.glob(os.path.join(base_dir, "*", "*.json"))
    
    all_data = []
    for json_file in json_files:
        db_id = os.path.basename(os.path.dirname(json_file))
        
        with open(json_file, 'r', encoding='utf-8') as f:
            try:
                data = json.load(f)
                # Handle both JSON array and JSON lines format
                if isinstance(data, list):
                    entries = data
                else:
                    entries = [data]
                
                for entry in entries:
                    if isinstance(entry, dict):
                        entry['db_id'] = db_id
                        # Store the raw schema dict for inference later
                        if 'db_schema' in entry:
                            entry['db_schema_raw'] = json.dumps(entry['db_schema'])
                        all_data.append(entry)
            except json.JSONDecodeError:
                print(f"  [WARN] Skipping invalid JSON file: {json_file}")
                    
    print(f"  Loaded {len(all_data)} total examples from {len(json_files)} files.")
    
    # Convert list of dicts to a pandas DataFrame, then to Dataset
    df = pd.DataFrame(all_data)
    
    # Ensure all required columns are present, fill with None if not
    required_cols = ['db_id', 'db_schema_raw', 'db_schema', 'nl_query_code_mixed', 'sql_query_gold']
    for col in required_cols:
        if col not in df.columns:
            df[col] = None
            print(f"  [WARN] Column '{col}' missing, filling with None.")
            
    # Drop rows where essential data is missing
    df.dropna(subset=['db_schema', 'nl_query_code_mixed', 'sql_query_gold'], inplace=True)
    
    print(f"  {len(df)} valid examples remaining after cleaning.")
    
    # Convert to Dataset object
    dataset = Dataset.from_pandas(df)
    return dataset


# --- 2. PREPROCESSING AND TOKENIZATION ---

def normalize_text(text):
    """Basic text cleaning."""
    if text is None:
        return ""
    text = re.sub(r'\s+', ' ', text).strip()
    return text

def linearize_schema(schema_dict):
    """Converts the nested db_schema into a single string."""
    try:
        table_strings = []
        tables = {}
        for col_info in schema_dict.get('column_info', []):
            table_name = col_info['table_name']
            if table_name not in tables:
                tables[table_name] = []
            col_str = f"{col_info['column_name']}: {col_info['data_type']}"
            tables[table_name].append(col_str)

        for table_name, col_list in tables.items():
            cols_joined = ", ".join(col_list)
            table_strings.append(f"table {table_name} ({cols_joined})")
        
        fk_strings = []
        for fk in schema_dict.get('foreign_keys', []):
            fk_strings.append(f"({fk[0]} -> {fk[1]})")
            
        schema_part = " | ".join(table_strings)
        fk_part = f"foreign_keys ({', '.join(fk_strings)})"
        
        return f"[DB_SCHEMA] | {schema_part} | {fk_part}"
    except Exception as e:
        print(f"  [ERROR] Failing to linearize schema: {e}. Schema was: {schema_dict}")
        return "[DB_SCHEMA] | error"


def preprocess_function(examples):
    """Creates the 'input_text' and 'target_text' columns."""
    inputs = []
    for i in range(len(examples['nl_query_code_mixed'])):
        schema_str = linearize_schema(examples['db_schema'][i])
        nl_query = normalize_text(examples['nl_query_code_mixed'][i])
        
        # This is the final input format for the model
        task_prefix = "translate text to sql: "
        inputs.append(f"{task_prefix}{schema_str} | [NL_QUERY] {nl_query}")

    targets = [normalize_text(sql) for sql in examples['sql_query_gold']]
    
    return {"input_text": inputs, "target_text": targets}


def tokenize_function(examples, tokenizer):
    """Tokenizes the preprocessed input and target text."""
    model_inputs = tokenizer(
        examples['input_text'], 
        max_length=MAX_INPUT_LENGTH, 
        truncation=True, 
        padding="max_length"
    )
    
    labels = tokenizer(
        text_target=examples['target_text'], 
        max_length=MAX_TARGET_LENGTH, 
        truncation=True, 
        padding="max_length"
    )
    
    model_inputs["labels"] = labels["input_ids"]
    return model_inputs


# --- 3. MODEL TRAINING ---

def train_model(train_dataset, eval_dataset, tokenizer):
    """Loads a pre-trained model and fine-tunes it."""
    print(f"--- 5. Starting Model Training ---")
    
    # Load pre-trained model
    model = MT5ForConditionalGeneration.from_pretrained(MODEL_NAME)
    
    # Define training arguments
    training_args = TrainingArguments(
        output_dir=MODEL_OUTPUT_DIR,
        num_train_epochs=NUM_EPOCHS,
        per_device_train_batch_size=BATCH_SIZE,
        per_device_eval_batch_size=BATCH_SIZE,
        gradient_accumulation_steps=4, # (1 * 4 = 4)
        max_grad_norm=1.0,
        # fp16=True,                       # Speeds up training
        optim="adafactor",
        learning_rate=LEARNING_RATE,
        logging_dir=f"{MODEL_OUTPUT_DIR}/logs",
        logging_steps=10,
        eval_strategy="epoch",  # Evaluate validation loss each epoch
        save_strategy="epoch",        # Save model each epoch
        save_total_limit=2,           # Only keep the best 2
        load_best_model_at_end=True,  # Load the best model after training
        report_to="none",             # Disable external logging
    )
    
    # Data collator for dynamic padding
    data_collator = DataCollatorForSeq2Seq(tokenizer, model=model)

    # Initialize Trainer
    trainer = Trainer(
        model=model,
        args=training_args,
        train_dataset=train_dataset,
        eval_dataset=eval_dataset,
        tokenizer=tokenizer,
        data_collator=data_collator,
    )

    # Start training!
    trainer.train()
    
    print("  Training complete! 🎉")
    
    # Save the final best model and tokenizer
    trainer.save_model()
    tokenizer.save_pretrained(MODEL_OUTPUT_DIR)
    print(f"  Best model saved to {MODEL_OUTPUT_DIR}")
    
    return trainer


# --- 4. MODEL EVALUATION (MANUAL LOOP VERSION) ---

def execute_sql(sql_query, db_path):
    """
    Executes a SQL query on a given database and returns the result.
    Results are returned as a sorted set of tuples for comparison.
    """
    if not os.path.exists(db_path):
        return "Error: DB file not found"
        
    try:
        engine = create_engine(f"sqlite:///{db_path}")
        with engine.connect() as connection:
            result = connection.execute(text(sql_query))
            result_tuples = result.fetchall()
            sorted_results = sorted(result_tuples)
            return ("Success", set(sorted_results))
            
    except Exception as e:
        return ("Error", str(e))


def evaluate_model(processed_test_dataset, db_path_map, model_path, tokenizer):
    """
    Evaluates the model on the test set for Exact Match (EM)
    and Execution Accuracy (EX).
    
    *** NEW: This function runs a MANUAL loop to avoid OOM errors. ***
    """
    print(f"--- 6. Evaluating Model from {model_path} (Manual Loop) ---")
    
    import torch  # Import torch inside for this function
    
    try:
        model = MT5ForConditionalGeneration.from_pretrained(model_path)
        # Move model to GPU if available
        if torch.cuda.is_available():
            model.to("cuda")
        model.eval()  # Set model to evaluation mode
    except Exception as e:
        print(f"  [FATAL ERROR] Could not load model from {model_path}. Error: {e}")
        return

    em_correct = 0
    ex_correct = 0
    total = 0
    results_log = []

    print(f"  Iterating over {len(processed_test_dataset)} test samples...")
    
    # Manually iterate with no_grad to save memory
    with torch.no_grad():
        for i, sample in enumerate(processed_test_dataset):
            # Print progress every 10 samples
            if (i + 1) % 10 == 0:
                print(f"    ... processed {i+1} / {len(processed_test_dataset)}")
                
            db_id = sample['db_id']
            nl_query = sample['nl_query_code_mixed']
            input_text = sample['input_text']
            gold_sql = sample['target_text'] # Already normalized from preprocess_function
            
            db_path = db_path_map.get(db_id)
            if not db_path:
                print(f"  [WARN] Skipping sample {i}, no db_path for db_id '{db_id}'")
                continue
                
            total += 1
            
            # 1. Generate SQL
            try:
                inputs = tokenizer(
                    input_text, 
                    return_tensors="pt", 
                    max_length=MAX_INPUT_LENGTH, 
                    truncation=True
                )
                # Move inputs to GPU
                if torch.cuda.is_available():
                    inputs = inputs.to("cuda")

                output_sequences = model.generate(
                    input_ids=inputs["input_ids"],
                    max_length=MAX_TARGET_LENGTH,
                    num_beams=5  # Use beam search for better results
                )
                
                pred_sql = tokenizer.decode(
                    output_sequences[0], 
                    skip_special_tokens=True
                )
            except Exception as e:
                print(f"  [ERROR] SQL generation failed for query {i}: {e}")
                pred_sql = f"GENERATION_ERROR: {e}"

            
            # 2. Check Exact Match (EM)
            is_em_correct = (pred_sql == gold_sql)
            if is_em_correct:
                em_correct += 1
                
            # 3. Check Execution Accuracy (EX)
            pred_result_status, pred_result_data = execute_sql(pred_sql, db_path)
            gold_result_status, gold_result_data = execute_sql(gold_sql, db_path)
            
            is_ex_correct = (
                pred_result_status == "Success" and
                gold_result_status == "Success" and
                pred_result_data == gold_result_data
            )
            
            if is_ex_correct:
                ex_correct += 1
            
            results_log.append({
                "db_id": db_id,
                "query": nl_query,
                "gold_sql": gold_sql,
                "pred_sql": pred_sql,
                "EM": is_em_correct,
                "EX": is_ex_correct,
                "pred_result": str(pred_result_data) if pred_result_status == "Success" else pred_result_status,
                "gold_result": str(gold_result_data) if gold_result_status == "Success" else gold_result_status
            })
    
    report = {
        "total_samples": total,
        "exact_match_correct": em_correct,
        "execution_correct": ex_correct,
        "exact_match_accuracy": (em_correct / total) * 100 if total > 0 else 0,
        "execution_accuracy": (ex_correct / total) * 100 if total > 0 else 0
    }
    
    with open("evaluation_log.json", "w", encoding="utf-8") as f:
        json.dump(results_log, f, indent=2, ensure_ascii=False)
        
    print("  Evaluation complete. Log saved to evaluation_log.json")
    
    # Clean up model from GPU memory
    del model
    if torch.cuda.is_available():
        torch.cuda.empty_cache()
            
    return report


# --- 5. INFERENCE CLASS (for final use) ---

class NL2SQL_Inference:
    def __init__(self, model_path):
        print(f"--- 7. Loading Final Model for Inference ---")
        try:
            self.model = MT5ForConditionalGeneration.from_pretrained(model_path)
            self.tokenizer = MT5Tokenizer.from_pretrained(model_path)
            print("  Model loaded successfully.")
        except Exception as e:
            print(f"  [ERROR] Could not load model. Did training complete? {e}")
            self.model = None
            
    def generate_sql(self, nl_query, db_schema_dict):
        if not self.model:
            return "Error: Model not loaded."
            
        # 1. Linearize the schema
        schema_str = linearize_schema(db_schema_dict)
        
        # 2. Format the input
        task_prefix = "translate text to sql: "
        input_text = f"{task_prefix}{schema_str} | [NL_QUERY] {normalize_text(nl_query)}"
        
        # 3. Tokenize
        inputs = self.tokenizer(
            input_text, 
            return_tensors="pt", 
            max_length=MAX_INPUT_LENGTH, 
            truncation=True
        )
        
        # 4. Generate SQL
        output_sequences = self.model.generate(
            input_ids=inputs["input_ids"],
            max_length=MAX_TARGET_LENGTH,
            num_beams=5  # Use beam search for better results
        )
        
        # 5. Decode
        generated_sql = self.tokenizer.decode(
            output_sequences[0], 
            skip_special_tokens=True
        )
        
        return generated_sql


# --- MAIN EXECUTION SCRIPT (NEW VERSION 2) ---

if __name__ == "__main__":
    
    # --- 1. Setup Databases ---
    db_map = setup_databases(BASE_DATA_DIR, DB_OUTPUT_DIR)
    if not db_map:
        print("[FATAL ERROR] No databases were created. Check your .sql files.")
        exit()

    # --- 2. Load and Combine Data ---
    full_dataset = load_and_combine_data(BASE_DATA_DIR)
    if len(full_dataset) == 0:
        print("[FATAL ERROR] No data was loaded. Check your .json files.")
        exit()

    # --- 3. Preprocess ---
    print(f"--- 3. Loading Tokenizer and Preprocessing ---")
    tokenizer = MT5Tokenizer.from_pretrained(MODEL_NAME)
    
    # Process the data
    # We remove columns we know we don't need for training OR eval
    processed_dataset = full_dataset.map(
        preprocess_function, 
        batched=True,
        remove_columns=['db_schema', 'sql_paraphrases', 'linguistic_annotations', 'schema_linking_gold', 'value_spans']
    )
    
    # --- 4. Create Train/Test Split ---
    print(f"--- 4. Splitting Data (Test Size: {TEST_SPLIT_SIZE}) ---")
    # *** CRITICAL FIX: Split the PROCESSED dataset, not the tokenized one ***
    data_splits = processed_dataset.train_test_split(test_size=TEST_SPLIT_SIZE, shuffle=True)
    
    train_processed = data_splits['train']
    test_processed = data_splits['test']
    
    print(f"  Training samples: {len(train_processed)}")
    print(f"  Testing samples: {len(test_processed)}")
    
    # --- 5. Tokenize the splits ---
    print("  Tokenizing training data...")
    # Tokenize the training split
    train_data = train_processed.map(
        lambda x: tokenize_function(x, tokenizer),
        batched=True,
        # Now we remove all text columns, keeping only tokens for training
        remove_columns=['db_id', 'db_schema_raw', 'nl_query_code_mixed', 'sql_query_gold', 'input_text', 'target_text']
    )
    
    # We also tokenize the test split for the Trainer's .evaluate() method
    print("  Tokenizing validation data for trainer...")
    test_data_tokenized = test_processed.map(
        lambda x: tokenize_function(x, tokenizer),
        batched=True,
        remove_columns=['db_id', 'db_schema_raw', 'nl_query_code_mixed', 'sql_query_gold', 'input_text', 'target_text']
    )

    # --- 6. Train the Model ---
    # We pass test_data_tokenized as the 'eval_dataset' so the trainer
    # can report 'eval_loss' during training.
    trainer = train_model(train_data, test_data_tokenized, tokenizer)
    
    # --- 7. Evaluate on Test Set ---
    
    # Delete the trainer and all tokenized data to free VRAM
    print("  Training complete. Clearing GPU cache before final evaluation...")
    del trainer
    del train_data
    del test_data_tokenized
    
    import torch
    torch.cuda.empty_cache()
    print("  GPU cache cleared.")

    # *** NEW: Run evaluation using the PROCESSED test set ***
    final_report = evaluate_model(
        processed_test_dataset=test_processed, # Pass the UNTOKENIZED test data
        db_path_map=db_map, 
        model_path=MODEL_OUTPUT_DIR,
        tokenizer=tokenizer
    )
    
    if final_report:
        # --- THIS IS YOUR FINAL RESULT ---
        print("\n\n" + "="*50)
        print("      FINAL EXPERIMENT RESULTS (for Research Paper)")
        print("="*50)
        print(f"  Total Test Samples:   {final_report['total_samples']}")
        print(f"  Exact Match (EM):     {final_report['exact_match_accuracy']:.2f}%")
        print(f"  Execution Accuracy (EX): {final_report['execution_accuracy']:.2f}%")
        print("="*50)
        print("  Full log file: evaluation_log.json")
        print("  Trained model saved to: " + MODEL_OUTPUT_DIR)
        print("="*50 + "\n")
    else:
        print("\n\n[FATAL ERROR] Evaluation failed to produce a report.\n\n")

    
    # --- 8. Inference Example ---
    try:
        predictor = NL2SQL_Inference(MODEL_OUTPUT_DIR)
        
        # Use a sample from the test set we saved
        sample = test_processed[0] 
        sample_query = sample['nl_query_code_mixed']
        sample_schema_dict = json.loads(sample['db_schema_raw'])
        
        print(f"--- 8. Inference Demonstration ---")
        print(f"  Sample NL Query: {sample_query}")
        
        generated_sql = predictor.generate_sql(sample_query, sample_schema_dict)
        print(f"  Generated SQL:   {generated_sql}")

    except Exception as e:
        print(f"Could not run inference demo: {e}")