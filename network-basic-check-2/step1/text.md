# Step 1 - Cek IP Address

Cari IPv4 address utama mesin ini, lalu simpan ke `/root/ip.txt`.

Hint: `ip a` atau `hostname -I`

```
hostname -I | awk '{print $1}' > /root/ip.txt
```{{exec}}

Klik **Check**.

<details>
<summary>Stuck? Lihat jawaban</summary>

```
hostname -I | awk '{print $1}' > /root/ip.txt
```{{exec}}

</details>
