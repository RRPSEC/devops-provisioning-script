# Local Server Provisioning Script

This project contains a lightweight Bash script designed to automate the initial provisioning and setup of a local application directory on Ubuntu/Debian systems.

## Features

- **Automated Updates**: Safely updates package lists using `apt`.
- **Directory Setup**: Detects and creates the application directory if missing.
- **HTML Configuration**: Generates a dynamic `index.html` file populated with system metadata.
- **Robust Logging**: Records timestamps, user information, and execution steps to a persistent `provision.log` file.
- **Status Verification**: Verifies the creation of files and reports erros if the provisioning fails.

## Project Structure

- `provision.sh`: The main executable provisioning script.
- `provision.log`: Persistent log file recording all execution events.
- `app/index.html`: The generated application landing page.

## Usage

1. Grant execution permissions to the script:
   ```bash
   chmod +x provision.sh
   ```

2. Run the script:
   ```bash
   ./provision.sh
   ```

3. View the execution logs:
   ```bash
   cat provision.log
   ```
