#!/bin/bash
APP_DIR="/home/rrp/taller/fase0/app"
LOG_FILE="/home/rrp/taller/fase0/provision.log"
CURRENT_USER=$(whoami)

log_info() {
    echo "[$(date '+%d-%m-%Y %H:%M:%S')] $1" >> "$LOG_FILE"
    echo "$1"
}


# Main Execution
log_info "Starting provisioning process for user: $CURRENT_USER"

log_info "Updating package lists..."
sudo apt update -y


if [ ! -d "$APP_DIR" ]; then
log_info "Creating application directory..."
mkdir -p "$APP_DIR"
else
log_info "Application directory already exists."
fi


log_info "Creating index.html configuration file..."
echo "<html><body><h1>Provisioned by $CURRENT_USER</h1></body></html>" > "$APP_DIR/index.html"


if [ -f "$APP_DIR/index.html" ]; then
log_info "Provisioning completed successfully!"
else
log_info "Error: Provisioning failed."
fi

