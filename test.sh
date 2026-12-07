#!/bin/sh
set -eu

if ! body=$(docker exec test-client wget -T 5 -qO- http://web/); then
    echo "FAIL: test-client could not fetch http://web/." >&2
    exit 1
fi

case "$body" in
    *'<p>The validation page is live.</p>'*)
        echo "PASS: test-client fetched the custom page from http://web/."
        ;;
    *)
        echo "FAIL: http://web/ did not return the custom page." >&2
        exit 1
        ;;
esac
