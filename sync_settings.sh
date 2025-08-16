#!/bin/bash

# Load credentials and configuration
if [ ! -f ~/.config/quantum-cipher/credentials.env ]; then
    echo "Error: Credentials file not found"
    exit 1
fi
source ~/.config/quantum-cipher/credentials.env

# Security check function
check_permission() {
    local permission=$1
    local token_var=$2
    
    if [[ "${!permission}" != "true" ]]; then
        echo "Operation not permitted: $permission is disabled"
        return 1
    }
    
    if [[ -z "${!token_var}" ]]; then
        echo "Missing required token: $token_var"
        return 1
    }
    
    return 0
}

# Secure logging function
log_message() {
    local message=$1
    local log_file="$LOG_DIR/sync.log"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    
    # Remove any sensitive data from logs
    message=$(echo "$message" | sed 's/token [^ ]*/token [REDACTED]/g')
    
    echo "[$timestamp] $message" >> "$log_file"
    echo "$message"
}

# Settings sync with permission check
sync_settings() {
    if check_permission "ALLOW_SETTINGS_SYNC" "GITHUB_SYNC_TOKEN"; then
        log_message "Syncing settings (restricted mode)..."
        # Add your sync logic here with GITHUB_SYNC_TOKEN
    fi
}

# Profile reading with permission check
read_profile() {
    if check_permission "ALLOW_PROFILE_READ" "GITHUB_READ_TOKEN"; then
        log_message "Reading profile data (restricted mode)..."
        # Add your profile read logic here with GITHUB_READ_TOKEN
    fi
}

# Secure backup function
create_backup() {
    if [[ "$ALLOW_BACKUP" == "true" ]]; then
        local timestamp=$(date +%Y%m%d_%H%M%S)
        log_message "Creating secure backup..."
        
        # Encrypt backup if security level is high
        if [[ "$SECURITY_LEVEL" == "high" ]]; then
            tar -czf - -C "$SYNC_DIR" . | openssl enc -aes-256-cbc -salt \
                -out "$BACKUP_DIR/vscode_backup_$timestamp.tar.gz.enc"
        else
            tar -czf "$BACKUP_DIR/vscode_backup_$timestamp.tar.gz" -C "$SYNC_DIR" .
        fi
        
        # Retain only specified number of backups
        ls -t "$BACKUP_DIR"/vscode_backup_* | tail -n +"$((BACKUP_RETENTION+1))" | xargs -r rm
    fi
}

# Main execution with security checks
main() {
    log_message "=== Starting secure sync process ==="
    
    # Verify workspace integrity
    if [[ ! -d "$SYNC_DIR" || ! -d "$BACKUP_DIR" ]]; then
        log_message "Error: Required directories not found"
        exit 1
    fi
    
    sync_settings
    read_profile
    create_backup
    
    log_message "=== Secure sync process completed ==="
}

# Run main function
main
