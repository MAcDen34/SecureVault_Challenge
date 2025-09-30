#!/bin/bash

# Vault permissions

VAULT_DIR="secure_vault"

# Check if the secure_vault exists

if [ ! -d "$VAULT_DIR" ]; then 
	echo " [!] Error: $VAULT_DIR doesn't exist. Run  vault_setup.sh first "
	exist 1
fi

# Calling a function to update the permission 

 update_permission() {
	local file="$1"
	local default_perm="$2"

	echo 
	echo "File: $file"
       ls -l "$file"

       read -p "Do you want to update the permissions for $(basename "$file")? (y/n) : " choice

        if [[ "$choice" =~ ^[Yy]$ ]]; then

        read -p "Enter new permission (e.g., 600): " new_perm

        if [[ -n "$new_perm" ]]; then
            chmod "$new_perm" "$file"
            echo "[+] Permissions updated to $new_perm"

        else

            chmod "$default_perm" "$file"
            echo "[*] No input given. Default permission $default_perm applied."
        fi

    else

        chmod "$default_perm" "$file"
        echo "[*] Default permission $default_perm applied."
    fi

}

# Update permissions for each file

  update_permission "$VAULT_DIR/key.txt" 600
  update_permission "$VAULT_DIR/secrets.txt" 640
  update_permission "$VAULT_DIR/logs.txt" 644

# Show final permissions
  echo
  echo "[+] Final Vault Permissions:"
  ls -l "$VAULT_DIR"
