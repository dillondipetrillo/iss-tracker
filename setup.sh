#!/usr/bin/env bash

# If any commands fail, stop execution
set -e

# Create runtime directory for logging curl calls
echo "Creating project directories..."
mkdir -p data

# Initialize iss_log.json file if it doesn't exit
if [ ! -f data/iss_log.json ]
then
    echo "Initializing ISS log file..."
    touch data/iss_log.json
fi

# Make iss_tracker.sh executable
echo "Setting script permissions..."
chmod 755 scripts/iss_tracker.sh

# Checking dependencies..."
if ! command -v curl &> /dev/null
then
    echo "curl not found. Please install curl."
    exit 1
fi

if ! command -v jq &> /dev/null
then
    echo "jq not found. Please install jq."
    exit 1
fi

echo "Setup complete."
