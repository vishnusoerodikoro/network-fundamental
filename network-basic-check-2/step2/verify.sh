#!/bin/bash
GW=$(ip route | awk '/^default/ {print $3; exit}')
ANS=$(tr -d ' \n' < /root/gateway.txt 2>/dev/null)
[ -n "$GW" ] && [ "$ANS" = "$GW" ] && exit 0
echo "Gateway di /root/gateway.txt belum sesuai. Cek: ip route"
exit 1
