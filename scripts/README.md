
# Linux System Health Monitoring

## Project Overview

This Bash script monitors the basic health of a Linux system.

It collects CPU usage, memory usage, disk usage, and running process count.

It also generates warning alerts when resource usage exceeds the configured thresholds.

## Features

- CPU usage monitoring
- Memory usage monitoring
- Disk usage monitoring
- Running process count
- Configurable usage thresholds
- Normal and warning status messages

## Threshold Configuration

The default thresholds are:

| Resource | Threshold |
|---|---:|
| CPU | 80% |
| Memory | 80% |
| Disk | 80% |

Threshold values can be modified inside `system-health.sh`.

## Project Structure

```text
scripts/
├── system-health.sh
└── README.md
```

## Requirements

- Linux environment
- Bash
- Docker (optional, for Windows testing)
- procps
- gawk
- coreutils

## How to Run on Linux

Make the script executable:

```bash
chmod +x system-health.sh
```

Execute the script:

```bash
./system-health.sh
```

## How to Test on Windows Using Docker

Start an Ubuntu container from PowerShell:

```powershell
docker run -it --rm -v "${PWD}\scripts:/scripts" ubuntu:22.04 bash
```

Install required packages inside Ubuntu:

```bash
apt-get update
apt-get install -y procps gawk coreutils
```

Run the monitoring script:

```bash
bash /scripts/system-health.sh
```

## Sample Output

```text
================================
      SYSTEM HEALTH REPORT
================================
CPU Usage: 100%
Memory Usage: 7%
Disk Usage: 3%
Running Processes: 5
================================
         HEALTH ALERTS
================================
WARNING: High CPU Usage!
Memory Status: Normal
Disk Status: Normal
================================
       MONITORING COMPLETE
================================
```

Note: Sample values are illustrative test results and will vary depending on the environment.

## Important Note

This script reports resource usage from the Linux environment where it runs.

When executed inside Docker, it does not represent the complete Windows host's resource usage.
