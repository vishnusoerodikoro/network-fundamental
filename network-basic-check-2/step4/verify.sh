#!/bin/bash
source /opt/.lab/env
ANS=$(tr -d ' \n' < /root/app-ip.txt 2>/dev/null)
[ "$ANS" = "$HOSTIP" ] && exit 0
echo "IP app.lab.local belum sesuai. Coba: getent hosts app.lab.local"
exit 1
