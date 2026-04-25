# Aldyansyah Portfolio Setup Guide

Proyek ini adalah portofolio berbasis Laravel 11. Berikut adalah langkah-langkah untuk menjalankan proyek ini di Linux menggunakan XAMPP.

## 1. Install XAMPP
Jika Anda belum menginstal XAMPP, silakan download installer yang sudah saya siapkan atau download dari situs resmi.

**Cara Install:**
1. Buka terminal di folder proyek ini.
2. Berikan izin eksekusi pada installer (jika sudah ada):
   ```bash
   chmod +x xampp-installer.run
   ```
3. Jalankan installer dengan sudo:
   ```bash
   sudo ./xampp-installer.run
   ```
4. Ikuti instruksi di layar sampai selesai.

## 2. Setup Database
1. Buka panel kontrol XAMPP dan jalankan **Apache** dan **MySQL**.
2. Buka browser ke `http://localhost/phpmyadmin`.
3. Buat database baru dengan nama `laravelport`.
4. Pilih database tersebut, lalu klik tab **Import**.
5. Pilih file `laravelport.sql` yang ada di root folder proyek ini, lalu klik **Go/Import**.

## 3. Konfigurasi Proyek
1. Pastikan file `.env` sudah sesuai dengan konfigurasi database Anda.
2. Jalankan script setup untuk merapikan link storage dan dependensi:
   ```bash
   ./setup.sh
   ```

## 4. Menjalankan Aplikasi
1. Di terminal, jalankan perintah:
   ```bash
   php artisan serve
   ```
2. Buka browser ke `http://127.0.0.1:8000`.

---
**Catatan Perubahan:**
- Memperbaiki case-sensitivity pada model (Linux bersifat case-sensitive).
- Mengganti nama `certificate.php` menjadi `Certificate.php`.
- Memperbaiki query error pada `AboutController`.
- Menyiapkan `setup.sh` untuk otomatisasi.
