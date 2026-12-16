# Generator Video Otomatis: paket situs statis

Isi paket: `index.html` (aplikasi mandiri, ±7 MB), `deploy.sh`, alur deploy otomatis `.github/workflows/pages.yml`, `LICENSE`, `NOTICE.md`.
Alur deploy membuat `robots.txt` dan `sitemap.xml` dengan alamat yang benar secara otomatis.

## Cara otomatis (disarankan)
Pasang git dan GitHub CLI (https://cli.github.com/), lalu jalankan di folder paket ini:
```
./deploy.sh generator-video
```
Skrip akan login ke GitHub bila perlu (Anda menyetujuinya sendiri di browser), membuat repositori publik, mengaktifkan Pages, mengunggah berkas, menunggu proses deploy, dan mencetak alamat situs. Langkah Google Search Console di bawah tetap dilakukan manual.

## Cara manual (alternatif)
(sekali saja, lebih mudah dari komputer)
1. Buat akun GitHub, lalu buat repositori **publik** baru, misalnya `generator-video`.
2. Dari folder paket ini:
   ```
   git init -b main
   git add .
   git commit -m "Situs pertama"
   git remote add origin https://github.com/USERNAME/generator-video.git
   git push -u origin main
   ```
3. Di GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
   Jika proses di tab **Actions** gagal karena Pages belum aktif, aktifkan dulu lalu klik **Re-run**.
4. Alamat situs: `https://USERNAME.github.io/generator-video/`. Setiap `git push` ke cabang `main` memperbarui situs otomatis.

## Agar dikenali Google
1. Buka Google Search Console, tambah properti **URL prefix** dengan alamat situs di atas.
2. Untuk verifikasi, tempel tag meta yang diberikan Google di tempat yang ditandai komentar pada `<head>` di `index.html`, lalu push.
3. Kirim `https://USERNAME.github.io/generator-video/sitemap.xml` di menu Sitemaps.

Google tidak menjamin sebuah halaman diindeks, dan prosesnya bisa memakan waktu hari sampai minggu.

## Catatan
- Domain sendiri: isi `SITE_URL` di `pages.yml` dengan alamat lengkap berakhiran `/`.
- Hosting gratis ada batasnya (ukuran situs dan lalu lintas); periksa dokumentasi GitHub Pages terbaru.
- Platform lain yang menyajikan berkas statis juga bisa dipakai; `index.html` berdiri sendiri.
