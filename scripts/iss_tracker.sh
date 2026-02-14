#!/usr/bin/env bash

# URL for the ISS API tracker
ISS_ENDPOINT="http://api.open-notify.org/iss-now.json"

# Get the current directory absolute path to build
# path to log file.
CURR_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Build path to log file using CURR_DIR
ISS_LOG="$CURR_DIR/../data/iss_log.json"

if [ ! -f "$ISS_LOG" ]
then
    echo "Error: Log file does not exist. Did you run setup.sh?" >&2
    exit 1
fi

# curl request to ISS API tracker for ISS location.
# Append JSON output to iss_log.json file for logging.
curl -s "$ISS_ENDPOINT" | jq '.' >> "$ISS_LOG"
echo >> "$ISS_LOG"
