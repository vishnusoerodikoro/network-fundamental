#!/bin/bash
source /opt/.lab/env
grep -q "$TOKEN" /root/body.txt 2>/dev/null && exit 0
echo "Isi /root/body.txt belum benar. Pastikan curl ke port yang tepat."
exit 1
