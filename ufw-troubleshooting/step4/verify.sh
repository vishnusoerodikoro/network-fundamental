#!/bin/bash
systemctl is-active --quiet app9090 || { echo "app9090 belum jalan"; exit 1; }
fc curl -m 3 -s http://10.10.0.1:9090 >/dev/null
