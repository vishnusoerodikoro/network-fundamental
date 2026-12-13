#!/bin/bash
ufw status | grep -qE "^7070/tcp .*ALLOW" || { echo "firewall 7070 belum dibuka"; exit 1; }
ss -tln | grep -q "0.0.0.0:7070" || { echo "service 7070 masih bind ke localhost"; exit 1; }
hostb curl -m 3 -s http://10.10.0.1:7070 >/dev/null
