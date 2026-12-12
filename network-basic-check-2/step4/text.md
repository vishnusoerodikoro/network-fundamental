# Step 4 - Resolve Nama Host

Host `app.lab.local` sudah terdaftar di sistem ini.

Cari IP-nya dan simpan ke `/root/app-ip.txt`.

Hint: `getent hosts app.lab.local` (kalau mau tau asalnya, lihat `/etc/hosts`)

<details>
<summary>Stuck? Lihat jawaban</summary>

```
getent hosts app.lab.local | awk '{print $1}' > /root/app-ip.txt
```{{exec}}

</details>
