#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq ufw nginx nmap netcat-openbsd curl iproute2 dnsutils >/dev/null

# --- "host lain" simulasi: network namespace 'client' (10.10.0.2) <-> host (10.10.0.1)
ip netns add client 2>/dev/null
ip link add veth-host type veth peer name veth-client 2>/dev/null
ip link set veth-client netns client
ip addr add 10.10.0.1/24 dev veth-host
ip link set veth-host up
ip netns exec client ip addr add 10.10.0.2/24 dev veth-client
ip netns exec client ip link set veth-client up
ip netns exec client ip link set lo up
cat > /usr/local/bin/hostb <<'EOS'
#!/bin/bash
# hostb = "host B": jalankan perintah dari host klien simulasi (10.10.0.2)
exec ip netns exec client "$@"
EOS
chmod +x /usr/local/bin/hostb

# --- service
systemctl enable --now nginx >/dev/null 2>&1
mk() { # nama port bind
  mkdir -p /srv/$1; echo "$1 OK (port $2)" > /srv/$1/index.html
  cat > /etc/systemd/system/$1.service <<EOU
[Unit]
Description=Demo $1
After=network.target
[Service]
ExecStart=/usr/bin/python3 -m http.server $2 --bind $3 --directory /srv/$1
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOU
}
mk app8080 8080 0.0.0.0
mk app9090 9090 0.0.0.0
mk app7070 7070 127.0.0.1
systemctl daemon-reload
systemctl start app8080 app7070      # app9090 sengaja TIDAK dijalankan

# --- ufw: nonaktif, tapi ada "rule warisan" untuk 9090
ufw --force disable >/dev/null 2>&1
ufw allow 9090/tcp >/dev/null 2>&1
touch /tmp/ready
