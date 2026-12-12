#!/bin/bash
source /opt/.lab/env
ANS=$(tr -d ' \n' < /root/port.txt 2>/dev/null)
[ "$ANS" = "$PORT" ] && exit 0
echo "Port belum sesuai. Cari baris python3 di output: ss -tulpn"
exit 1
