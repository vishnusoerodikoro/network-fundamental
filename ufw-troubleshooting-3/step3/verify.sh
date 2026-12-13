#!/bin/bash
ufw status | grep -qE "^8080/tcp .*ALLOW" || { echo "rule 8080 belum ada"; exit 1; }
hostb curl -m 3 -s http://10.10.0.1:8080 >/dev/null
