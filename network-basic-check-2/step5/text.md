# Step 5 - Tes Koneksi HTTP

1. Pastikan port dari Step 3 bisa dikoneksikan: `nc -zv localhost <port>`
2. Ambil isi halaman web-nya pakai curl dan simpan ke `/root/body.txt`

```
curl -s http://localhost:<port> > /root/body.txt
```

Ganti `<port>` dengan port dari Step 3.

<details>
<summary>Stuck? Lihat jawaban</summary>

```
nc -zv localhost $(cat /root/port.txt)
curl -s http://localhost:$(cat /root/port.txt) > /root/body.txt
```{{exec}}

</details>
