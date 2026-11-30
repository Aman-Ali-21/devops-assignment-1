#!/bin/bash
# site_check.sh: check that the local web server answers with HTTP 200

URL="http://localhost"
CODE=$(curl -s --max-time 5 -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') OK"
else
    echo "$(date '+%Y-%m-%d %H:%M:%S') FAIL $CODE"
    exit 1
fi
