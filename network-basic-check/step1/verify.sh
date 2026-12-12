#!/bin/bash
ANS=$(tr -d ' \n' < /root/ip.txt 2>/dev/null)
ALL=$(hostname -I)
for ip in $ALL; do [ "$ANS" = "$ip" ] && exit 0; done
echo "IP di /root/ip.txt belum sesuai. Cek lagi pakai: ip a"
exit 1
