# Step 3 - Cari Port yang Listen

Ada sebuah web server yang jalan di port random (range 8000-8999).

Cari port-nya dan simpan ke `/root/port.txt`.

Hint: `ss -tulpn`

<details>
<summary>Stuck? Lihat jawaban</summary>

Cari baris `python3`, port ada di kolom Local Address (`0.0.0.0:80xx`).

```
ss -tulpn | awk '/python/ {n=split($5,a,":"); print a[n]}' > /root/port.txt
```{{exec}}

</details>
