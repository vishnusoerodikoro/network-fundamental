# Selesai! Cheat sheet troubleshooting

| Gejala dari klien | nmap | Artinya | Cek | Fix |
|---|---|---|---|---|
| Menggantung lalu **timeout** | `filtered` | Firewall membuang paket | `ufw status` | `ufw allow <port>` |
| Langsung **refused** | `closed` | Tidak ada yang listen | `ss -tulpn`, `systemctl status` | start / perbaiki service |
| Refused padahal service jalan | `closed` | Service bind ke `127.0.0.1` | `ss -tulpn` (Local Address) | ubah bind ke `0.0.0.0` |

**Urutan diagnosis:** reproduksi dengan `curl` → `ss -tulpn` (listen? alamat?) → `nmap` dari luar (filtered/closed) → `ufw status` → `systemctl status`.

Satu kalimat untuk diingat: **timeout = tanya firewall, refused = tanya service.**
