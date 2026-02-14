# ISS Command-Line Tracker
A lightweight Bash-based command-line tool that fetches and logs real-time International Space Station (ISS) location and data using a public API.

## 🚀 Overview
This tool periodically queries the public ISS API:
```
http://api.open-notify.org/iss-now.json
```
It logs the ISS's current latitude and longitude to a structured JSON log file for later inspection or analysis.

The logger can be run manually or scheduled automatically via `cron`.

## 🛠 Requirements
* Bash
* `curl`
* (Optional) `jq` for JSON formatting

## ⚙️ Setup
Make the setup script executable and run it:
```
chmod +x setup.sh
./setup.sh
```
This prepares the required directory structure and log files.

## ▶️ Running the Tracker Manually
```
./scripts/iss_tracker.sh
```
Each execution appends the current ISS location to:
```
data/iss_log.json
```

## ⏱ Automating with Cron
To run the tracker every minute:
```
crontab -e
```
Add:
```
* * * * * /absolute/path/to/scripts/iss_tracker.sh
```
Verify installation:
```
crontab -l
```
Monitor cron output:
```
tail -f data/iss_log.json
```

## 🧾 Example Logged Output
```
{
    "message": "success", 
    "timestamp": UNIX_TIME_STAMP, 
    "iss_position": {
        "latitude": CURRENT_LATITUDE, 
        "longitude": CURRENT_LONGITUDE
    }
}
```
