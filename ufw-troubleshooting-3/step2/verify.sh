#!/bin/bash
S=$(ufw status verbose)
echo "$S" | grep -q "Status: active" || { echo "ufw belum aktif"; exit 1; }
echo "$S" | grep -q "deny (incoming)" || { echo "default incoming belum deny"; exit 1; }
echo "$S" | grep -qE "^22/tcp .*ALLOW" || { echo "port 22 belum di-allow"; exit 1; }
echo "$S" | grep -qE "^80/tcp .*ALLOW" || { echo "port 80 belum di-allow"; exit 1; }
hostb curl -m 3 -s http://10.10.0.1 >/dev/null
