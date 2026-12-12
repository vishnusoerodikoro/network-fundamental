#!/bin/bash
F=/root/ports.txt
grep -qiE '^ssh *= *22 *$' $F 2>/dev/null && grep -qiE '^https *= *443 *$' $F && grep -qiE '^dns *= *53 *$' $F && exit 0
echo "Belum lengkap. Format: ssh=..., https=..., dns=..."
exit 1
