# Step 2 - Cek Default Gateway

Cari IP **default gateway** dan simpan ke `/root/gateway.txt`.

Hint: `ip route`, cari baris `default via ...`

<details>
<summary>Stuck? Lihat jawaban</summary>

```
ip route | awk '/^default/ {print $3}' > /root/gateway.txt
```{{exec}}

</details>
