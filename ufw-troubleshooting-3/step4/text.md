# Insiden 2: "Port 9090 nggak bisa diakses"

Laporan: *"app di port 9090 error dari server lain."*

**1. Reproduksi**

```bash
time hostb curl -m 3 -s http://10.10.0.1:9090; echo "exit code: $?"
```{{exec}}

Perhatikan: errornya **langsung** (`Connection refused`, exit 7), bukan menggantung. Ini beda dengan Insiden 1.

**2. Cek dari sisi scanner dan firewall**

```bash
hostb nmap -p 9090 10.10.0.1
ufw status | grep 9090
```{{exec}}

Statusnya `closed` (bukan `filtered`), dan rule ufw untuk 9090 **sudah ada**. Jadi firewall bukan tersangka.

**3. Apakah ada yang listen di port itu?**

```bash
ss -tulpn | grep 9090
systemctl status app9090 --no-pager
```{{exec}}

Tidak ada yang listen, service `inactive (dead)`.

**4. Perbaiki**

```bash
systemctl start app9090
hostb curl -m 3 -s http://10.10.0.1:9090
```{{exec}}

**Pelajaran:** *refused* + nmap *closed* berarti paket **sampai** ke server tapi tidak ada yang menerima. Itu masalah service, bukan firewall.
