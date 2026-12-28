
# Application Health Checker

## Overview
A Bash script that checks whether a web application is reachable using HTTP requests.

## Features
- Checks application URL.
- Retrieves HTTP status code.
- Displays UP or DOWN status.
- Supports custom URLs.
- Uses a 10-second timeout.

## Requirements
- Linux
- Bash
- curl

## Usage

```bash
bash app-health-check.sh https://www.google.com
```

If no URL is provided, the script checks Google by default.

## Test Results

| URL | HTTP Status | Result |
|---|---:|---|
| https://www.google.com | 200 | UP |
| http://localhost:9999 | 000 | DOWN |

## Status Logic
- HTTP 2xx and 3xx: Application UP
- Other responses or connection failures: Application DOWN

## Windows Testing with Docker

Start Ubuntu:

```powershell
docker run -it --rm -v "${PWD}\scripts:/scripts" ubuntu:22.04 bash
```

Install curl:

```bash
apt-get update && apt-get install -y curl
```

Run the script:

```bash
bash /scripts/app-health-check.sh https://www.google.com
```
