#!/bin/bash
# Making the directory in the user_home
mkdir -p secure_vault
# Create the files inside the Vault Directory
touch secure_vault/{key.txt,secrets.txt,logs.txt} 
echo "Welcome to Secrets" >  secure_vault/secrets.txt
echo "Welcome to Key" >  secure_vault/key.txt
echo "Welcome to logs" >  secure_vault/logs.txt
echo "[+] Secure_vault has been sucessfully created"
# List all files in the working directory 
ls -l secure_vault
