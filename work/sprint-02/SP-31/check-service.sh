
#!/usr/bin/env bash

URL="${1:-http://127.0.0.1:8080/api/health}"

HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$URL")
CURL_STATUS=$?

if [ "$CURL_STATUS" -ne 0 ]; then
    echo "SP-31: ошибка соединения с сервисом"
    exit 1
fi

if [ "$HTTP_CODE" = "200" ]; then
    echo "SP-31: сервис работает, HTTP 200"
    exit 0
else
    echo "SP-31: ошибка сервиса, HTTP $HTTP_CODE"
    exit 1
fi

