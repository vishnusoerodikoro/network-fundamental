# Tantangan: Port 7070

Laporan: *"app di port 7070 nggak bisa diakses dari server lain, tapi di server sendiri jalan."*

Ada **dua masalah sekaligus**. Temukan dan perbaiki keduanya.

Mulai dari gejala:

```bash
hostb curl -m 3 -s http://10.10.0.1:7070; echo "exit code: $?"
```{{exec}}

Gunakan alat yang sama seperti Insiden 1 dan 2: `ss -tulpn`, `hostb nmap`, `ufw status`, `systemctl status`.

<details>
<summary>Hint 1</summary>

Timeout berarti apa? Cek `ufw status`. Setelah itu dibuka, apakah errornya berubah?
</details>

<details>
<summary>Hint 2</summary>

Lihat kolom Local Address di `ss -tulpn | grep 7070`. Apa bedanya `127.0.0.1` dan `0.0.0.0`?
</details>

<details>
<summary>Solusi</summary>

Masalah 1: firewall belum allow 7070.

```bash
ufw allow 7070/tcp
```

Masalah 2: service hanya bind ke 127.0.0.1 (error berubah jadi refused setelah firewall dibuka).

```bash
sed -i 's/--bind 127.0.0.1/--bind 0.0.0.0/' /etc/systemd/system/app7070.service
systemctl daemon-reload
systemctl restart app7070
hostb curl -m 3 -s http://10.10.0.1:7070
```
</details>
