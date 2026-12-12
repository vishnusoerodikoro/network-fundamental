# Step 6 - Well-known Ports

Tulis port default untuk 3 service ini ke `/root/ports.txt`, satu baris per service dengan format `nama=port`:

- SSH
- HTTPS
- DNS

Contoh format: `http=80`

<details>
<summary>Stuck? Lihat jawaban</summary>

```
printf 'ssh=22\nhttps=443\ndns=53\n' > /root/ports.txt
```{{exec}}

</details>
