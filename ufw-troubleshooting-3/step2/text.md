# Step 2: Aktifkan ufw dengan default deny

Standar DevOps: **tolak semua yang masuk, izinkan per port**. Urutannya penting: izinkan SSH **sebelum** enable, kalau tidak kamu bisa lockout dari server.

```bash
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp
ufw enable
```{{exec}}

(Jawab `y` kalau diminta konfirmasi.)

```bash
ufw status verbose
```{{exec}}

Nginx masih berjalan di port 80. Tes dari klien:

```bash
hostb curl -m 3 -sv http://10.10.0.1 -o /dev/null 2>&1 | tail -3
```{{exec}}

Hasilnya **timeout** (menggantung 3 detik), bukan error cepat. Sekarang lihat dari sisi scanner:

```bash
hostb nmap -p 22,80,8080 10.10.0.1
```{{exec}}

Port 22 `open`, port 80 dan 8080 `filtered`. Nginx hidup, tapi firewall membuang paketnya diam-diam.

Buka port 80 lalu tes ulang:

```bash
ufw allow 80/tcp
hostb curl -m 3 -s http://10.10.0.1 | head -3
```{{exec}}

**Catatan:** ada rule `9090` yang sudah ada sebelum kamu mulai ("rule warisan"). Kita pakai itu di Step 4.
