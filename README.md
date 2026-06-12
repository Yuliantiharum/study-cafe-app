# StudyCafe – Railway Deployment

## Cara Deploy ke Railway

### 1. Buat akun Railway

Daftar di https://railway.app

### 2. Upload project ke GitHub

```bash
git init
git add .
git commit -m "Initial commit StudyCafe"
git remote add origin https://github.com/USERNAME/studycafe.git
git push -u origin main
```

### 3. Deploy di Railway

1. Klik **New Project** → **Deploy from GitHub repo**
2. Pilih repository `studycafe`
3. Railway otomatis deteksi Dockerfile dan mulai build

### 4. Tambah MySQL Database

1. Di dashboard project, klik **+ New** → **Database** → **MySQL**
2. Railway otomatis isi environment variable berikut:
   - `MYSQLHOST`
   - `MYSQLUSER`
   - `MYSQLPASSWORD`
   - `MYSQLDATABASE`
   - `MYSQLPORT`

### 5. Import Database Schema

1. Klik service MySQL di Railway
2. Masuk tab **Query**
3. Copy-paste isi file `init.sql` dan jalankan

### 6. Akses Website

Railway akan beri URL seperti:
`https://studycafe-production.up.railway.app`

## Struktur File

```
├── index.php          # Halaman utama
├── Login.php          # Halaman login
├── koneksi.php        # Koneksi database (pakai env Railway)
├── simpan_booking.php # Simpan data booking
├── css.css            # Stylesheet
├── js.js              # JavaScript
├── init.sql           # Schema database
├── Dockerfile         # Config Docker untuk Railway
├── railway.json       # Config Railway
└── .htaccess          # Config Apache
```
