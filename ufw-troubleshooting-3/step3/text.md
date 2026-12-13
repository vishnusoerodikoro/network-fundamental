# Insiden 1: "Port 8080 nggak bisa diakses"

Laporan dari tim app: *"app kami di port 8080 timeout dari server lain."*

Diagnosis berurutan. Jangan lompat ke solusi:

**1. Reproduksi gejalanya**

```bash
hostb curl -m 3 -s http://10.10.0.1:8080; echo "exit code: $?"
```{{exec}}

**2. Apakah service-nya hidup dan listen di alamat yang benar?**

```bash
ss -tulpn | grep 8080
```{{exec}}

**3. Apakah firewall membuangnya?**

```bash
hostb nmap -p 8080 10.10.0.1
ufw status numbered
```{{exec}}

Kesimpulan: service **listen di 0.0.0.0** (sehat) tapi klien **timeout** dan nmap bilang `filtered`. Ini pola khas **firewall**.

**4. Perbaiki** (buka hanya port yang dibutuhkan):

```bash
ufw allow 8080/tcp
hostb curl -m 3 -s http://10.10.0.1:8080
```{{exec}}
