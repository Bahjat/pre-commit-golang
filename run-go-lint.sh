#!/bin/sh

PASS=true
for FILE in "$@"
do
    if ! golint -set_exit_status "$FILE"; then
        PASS=false
    fi
done

if [ "$PASS" = "false" ]; then
    exit 1
fi