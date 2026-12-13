# UFW & Troubleshooting Service

Skenario: kamu sysadmin. Beberapa tim lapor "service kami nggak bisa diakses". Tugasmu menentukan **penyebabnya**:

- firewall (ufw) yang memblokir?
- service-nya mati?
- service-nya jalan tapi salah alamat (bind)?

## Setup lab
Satu VM ini bertindak sebagai **server** (`10.10.0.1`). Ada **klien simulasi** (`10.10.0.2`) yang dijalankan lewat perintah `fc` (from client).

> Kenapa pakai `fc`? ufw selalu mengizinkan traffic `localhost`. Kalau kamu `curl localhost`, firewall tidak pernah terlihat bekerja. Dengan `fc`, traffic datang dari "host lain" seperti kondisi nyata.

Tunggu sampai terminal menampilkan **"Lab siap"**, lalu klik Start.
