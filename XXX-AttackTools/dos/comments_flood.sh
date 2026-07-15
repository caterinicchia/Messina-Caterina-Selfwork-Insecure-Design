#!/bin/bash

URL="http://localhost:8000/articles/30/comments"
NUM_REQUESTS=100
CSRF_TOKEN="beux9RYZm3Dbpfo9j1XYkV0kSpZrTKTaaYeiz1HV"
SESSION_COOKIE="laravel_session=eyJpdiI6InBRSU1MMW5jUWE2eUZwaD
RjdHc3Tnc9PSIsInZhbHVlIjoicitPVzRQUi8xMGtCdzQrQ2hDaHBGc2pjVjNh
dzVyT3UyUkpWU3J2dEsvcHJMeXZEY21KMG9leUcvZEI1SnQ1UjdReEJPRWVlTj
dZTC8w"
send_comment(){
    local comment_number=$1
    curl -s -H "Cookie: $SESSION_COOKIE" -X POST -d "content= commento casuale $1&_token=$CSRF_TOKEN" "$URL"
}

for ((i=1; i<=NUM_REQUESTS; i++))
do
    send_comment $i
    if [$((i % 5))-eq 0]; then
        "sleep 60"
    fi
    echo "Comment $i sent"
done
