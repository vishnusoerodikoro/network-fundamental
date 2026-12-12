#!/bin/bash
# Setup lab: port, token, dan host dibuat random supaya jawaban tiap peserta beda
mkdir -p /opt/.lab /srv/lab
PORT=$((RANDOM % 1000 + 8000))
TOKEN="KC-$(head -c 6 /dev/urandom | od -An -tx1 | tr -d ' \n')"
HOSTIP="10.10.$((RANDOM % 200 + 10)).$((RANDOM % 200 + 10))"
cat > /opt/.lab/env <<EOT
PORT=$PORT
TOKEN=$TOKEN
HOSTIP=$HOSTIP
EOT
echo "<h1>$TOKEN</h1>" > /srv/lab/index.html
grep -q "app.lab.local" /etc/hosts || echo "$HOSTIP app.lab.local" >> /etc/hosts
cd /srv/lab && nohup python3 -m http.server "$PORT" --bind 0.0.0.0 >/var/log/lab-http.log 2>&1 &
touch /tmp/lab-ready
