# Step 1: Kondisi awal

Cek port apa yang sedang listen di server:

```bash
ss -tulpn | grep -E ':(22|80|8080|9090|7070)\s'
```{{exec}}

Perhatikan kolom **Local Address**: `0.0.0.0:80` artinya bisa dijangkau dari luar, `127.0.0.1:7070` artinya hanya dari server itu sendiri. Port 9090 tidak muncul sama sekali.

Cek status firewall:

```bash
ufw status verbose
```{{exec}}

Sekarang tes dari "host lain" (ufw masih mati, jadi semua harusnya lolos):

```bash
hostb curl -m 3 -s http://10.10.0.1 | head -5
```{{exec}}

```bash
hostb curl -m 3 -s http://10.10.0.1:8080
```{{exec}}

**Pertanyaan diskusi:** kenapa `curl localhost:7070` berhasil tapi dari `hostb` nanti akan gagal?
