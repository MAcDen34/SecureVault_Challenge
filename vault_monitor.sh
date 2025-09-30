#!/bin/bash
#Creating a  Vault Monitoring

VAULT_DIR="secure_vault"
REPORT="$VAULT_DIR/vault_report.txt"

# Check if secure_vault exists

if [ ! -d "$VAULT_DIR" ]; then
    echo "[!] Error: $VAULT_DIR not found. Run vault_setup.sh first."
    exit 1
fi

# Create or clear the report file

echo "Vault Monitoring Report" > "$REPORT"
echo "========================" >> "$REPORT"

# Go through each file in the vault

for file in $VAULT_DIR/*; do
    name=$(basename "$file")       # File name
    size=$(stat -c%s "$file")      # File size in bytes
    date=$(stat -c%y "$file" | cut -d. -f1)  # Last modified date
    perms=$(stat -c%a "$file")     # Numeric permissions

    echo "File: $name" >> "$REPORT"
    echo "Size: $size bytes" >> "$REPORT"
    echo "Last Modified: $date" >> "$REPORT"
    echo "Permissions: $perms" >> "$REPORT"

    # Check if permissions are too open
    if [ "$perms" -gt 644 ]; then
        echo "⚠️ SECURITY RISK DETECTED" >> "$REPORT"
    fi

    echo "-------------------------" >> "$REPORT"
done

echo "[+] Report saved to $REPORT"

