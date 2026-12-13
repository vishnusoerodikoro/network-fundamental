#!/bin/bash
echo -n "Menyiapkan lab (install ufw, nginx, nmap, klien simulasi)"
while [ ! -f /tmp/ready ]; do echo -n "."; sleep 2; done
echo; echo "Lab siap. Klik Start."
