#!/bin/bash

echo "Container started at: $(date)"
echo "Hostname: $(hostname)"
echo "Running as user: $(whoami)"

# Write logs to volume
LOG_FILE=${LOG_PATH}/app.log

while true; do
    echo "App is running at: $(date)" | tee -a $LOG_FILE
    sleep 5
done
