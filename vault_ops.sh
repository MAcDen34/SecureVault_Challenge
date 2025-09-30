#!/bin/bash
#Creating a Vault Operations

# Define the vault directory and files

VAULT_DIR="secure_vault"
SECRETS="$VAULT_DIR/secrets.txt"
LOGS="$VAULT_DIR/logs.txt"
KEYS="$VAULT_DIR/key.txt"

# Check if vault exists

if [ ! -d "$VAULT_DIR" ]; then
    echo "[!] Error: Vault does not exist. Run vault_setup.sh first."
    exit 1
fi

# Run the menu until the user exits

while true
do
    echo
    echo "====== Secure Vault Menu ======"
    echo "1) Add Secret"
    echo "2) Update Secret"
    echo "3) Add Log Entry"
    echo "4) Access Keys"
    echo "5) Exit"
    echo "================================"

    read -p "Choose an option [1-5]: " choice

    if [ "$choice" = "1" ]; then
        # Add a new secret
        read -p "Enter new secret: " secret
        echo "$secret" >> "$SECRETS"
        echo "[+] Secret added."

    elif [ "$choice" = "2" ]; then
        # Update an existing secret
        read -p "Enter the secret to update: " old_secret
        read -p "Enter the new secret: " new_secret
        if grep -q "$old_secret" "$SECRETS"; then
            sed -i "s/$old_secret/$new_secret/" "$SECRETS"
            echo "[+] Secret updated."
        else
            echo "[!] No match found."
        fi

    elif [ "$choice" = "3" ]; then
        # Add a log entry with timestamp
        read -p "Enter log entry: " log
        echo "$(date '+%Y-%m-%d %H:%M:%S') - $log" >> "$LOGS"
        echo "[+] Log entry added."

    elif [ "$choice" = "4" ]; then
        # Access to keys is always denied
        echo "ACCESS DENIED 🚫"

    elif [ "$choice" = "5" ]; then
        # Exit the menu
        echo "Exiting Vault... Goodbye!"
        break

    else
        # Wrong input
        echo "[!] Invalid choice. Please try again."
    fi
done
