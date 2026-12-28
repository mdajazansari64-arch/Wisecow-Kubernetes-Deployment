
#!/bin/bash

# Application URL
URL="${1:-https://www.google.com}"

echo "================================"
echo "   APPLICATION HEALTH CHECK"
echo "================================"

echo "Checking URL: $URL"

# Get HTTP status code
HTTP_STATUS=$(curl -L -s -o /dev/null -w "%{http_code}" --max-time 10 "$URL")

# Check application status
if [[ "$HTTP_STATUS" =~ ^2[0-9][0-9]$|^3[0-9][0-9]$ ]]; then
    echo "Application Status: UP"
    echo "HTTP Status Code: $HTTP_STATUS"
else
    echo "Application Status: DOWN"
    echo "HTTP Status Code: $HTTP_STATUS"
fi

echo "================================"
