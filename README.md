#!/bin/bash
# Secure Vault Project

This project is a beginner-friendly Linux-based **Secure Vault System**. It allows you to safely store secrets, control file permissions, update data, and monitor security risks.  

---

## Project Files

1. **vault_setup.sh**  
   - Creates a `secure_vault` folder in your home directory.  
   - Inside, it creates 3 files:
     - `key.txt` → stores encryption keys  
     - `secrets.txt` → stores confidential data  
     - `logs.txt` → stores system logs  
   - Adds a welcome message to each file.  
   - Shows a success message and lists all files.

2. **vault_permissions.sh**  
   - Lets you check and update file permissions.  
   - Shows current permissions for each file.  
   - You can set custom permissions or use default ones:
     - `key.txt` → 600  
     - `secrets.txt` → 640  
     - `logs.txt` → 644  

3. **vault_ops.sh**  
   - A menu-driven script to manage your vault.  
   - Options include:
     - **Add Secret** → append a new secret to `secrets.txt`  
     - **Update Secret** → replace an existing secret  
     - **Add Log Entry** → append a timestamped log to `logs.txt`  
     - **Access Keys** → always denied for security  
     - **Exit** → leave the program  

4. **vault_monitor.sh**  
   - Checks all files in `secure_vault`.  
   - Reports:
     - File name  
     - Size in bytes  
     - Last modified date  
     - Current permissions  
   - If any file has permissions looser than 644, it prints:  
     `"⚠️ SECURITY RISK DETECTED"`  
   - Saves everything to `vault_report.txt`.

5. **vault_report.txt**  
   - Generated after running `vault_monitor.sh`.  
   - Contains a report of all files and any security risks.

---

## How to Run

1. Open a terminal and navigate to the folder with the scripts.  
2. Run each script in order:

```bash
bash vault_setup.sh
bash vault_permissions.sh
bash vault_ops.sh
bash vault_monitor.sh

