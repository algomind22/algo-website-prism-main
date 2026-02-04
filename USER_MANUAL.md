# 📘 PRISM User Manual
## Panduan Langkah-Langkah Mengakses Aplikasi PRISM

![PRISM Logo](./prism_logo_light.png)

---

## 📋 Daftar Isi
1. [Tentang PRISM](#tentang-prism)
2. [Memulai: Login ke Sistem](#memulai-login-ke-sistem)
3. [Tutorial Langkah-Langkah Menggunakan PRISM](#tutorial-langkah-langkah)
4. [Workflow Lengkap: Dari Login hingga Treatment](#workflow-lengkap)
5. [FAQ](#faq)

---

## 🏥 Tentang PRISM

### Apa itu PRISM?

**PRISM** (Predictive Risk Intelligence for Sepsis Management) adalah aplikasi web berbasis kecerdasan buatan untuk monitoring dan penanganan pasien sepsis di ICU.

**Tagline**: *"Akses Cepat untuk Penanganan Sepsis Optimal"*

### Siapa yang Menggunakan PRISM?
- 👨‍⚕️ Dokter ICU
- 👩‍⚕️ Perawat ICU
- 🏥 Staff Medis Rumah Sakit
- 👔 Administrator Sistem

---

## 🚀 Memulai: Login ke Sistem

### Langkah 1: Akses Website PRISM

1. Buka browser (Chrome, Firefox, Safari, atau Edge)
2. Ketik URL PRISM yang diberikan oleh administrator
3. Tekan **Enter**

### Langkah 2: Halaman Login

Anda akan melihat halaman login dengan:
- Form email
- Form password
- Tombol "Login"
- Link "Forget Password?"
- Informasi "Terms" dan "Privacy Policy"

### Langkah 3: Memasukkan Kredensial

1. **Klik** pada field **"Your email"**
2. **Ketik** email Anda (contoh: `dokter@hospital.com`)
3. **Klik** pada field **"Your password"**
4. **Ketik** password Anda
5. **Klik** tombol **"Login"** berwarna cyan

### Langkah 4: Verifikasi Login

- ✅ Jika **berhasil**: Muncul popup "Login Success!" → Klik "Oke" → Diarahkan ke Dashboard
- ❌ Jika **gagal**: Muncul popup "Login Failed!" → Periksa kembali email/password

### Jika Lupa Password

1. **Klik** link **"Forget Password?"** di bawah form password
2. **Masukkan** email address Anda
3. **Ikuti** instruksi reset password yang dikirim ke email

---

## 📖 Tutorial Langkah-Langkah

### 🏠 TUTORIAL 1: Mengakses Dashboard Bed Selection

**Setelah login berhasil, Anda akan langsung berada di Dashboard Bed Selection.**

#### Langkah 1: Memahami Tampilan Dashboard

Anda akan melihat:
- **Navbar** (atas): Logo PRISM, Notifications, Dark Mode Toggle, Profile Avatar
- **Tab ICU**: ICU 501, ICU 502, ICU 503, dst (hanya ICU 501 yang aktif)
- **Search Bar**: Untuk mencari bed tertentu
- **Grid Bed Cards**: 8 bed ICU ditampilkan sebagai card

#### Langkah 2: Melihat Informasi Bed

Setiap card bed menampilkan:
- Gambar ilustrasi bed hospital
- Nomor bed (contoh: "Bed ICU 50100001")
- Status: "Bed ICU sudah terisi"
- Tombol "Detail"

#### Langkah 3: Mencari Bed Tertentu

1. **Klik** pada search bar di kanan atas
2. **Ketik** nomor bed (contoh: `50100003`)
3. Card bed akan **terfilter otomatis**
4. Hanya bed yang sesuai yang ditampilkan

#### Langkah 4: Memilih Bed untuk Monitoring

1. **Pilih** bed yang ingin dimonitor
2. **Klik** tombol **"Detail"** pada card bed tersebut
3. Anda akan diarahkan ke **Similarity Analysis** untuk bed tersebut

---

### 🔍 TUTORIAL 2: Mengakses Similarity Analysis

**Setelah klik "Detail" pada bed, Anda masuk ke halaman monitoring dengan tab Similarity.**

#### Langkah 1: Memahami Navbar Monitoring

Di bagian atas, Anda akan melihat menu:
- **ICU 501** (dropdown): Bisa ganti ke bed lain
- **INFORMATION** (disabled)
- **SIMILARITY** (aktif, teks biru)
- **PREDICTION**
- **TREATMENT**
- **SUMMARY** (disabled)
- **DIAGNOSIS** (disabled)
- **HIGH-ORDER REASONING** (disabled)

#### Langkah 2: Melihat Data Similarity

1. Halaman akan menampilkan **grafik similar patients**
2. Grafik berbentuk **line chart** dengan warna putih/cyan
3. Data update **secara real-time** setiap detik
4. Grafik menunjukkan pola SOFA score dari pasien serupa

#### Langkah 3: Ganti Bed (Opsional)

1. **Klik** dropdown **"ICU 501"** di navbar
2. **Pilih** bed lain (contoh: Bed 50100002)
3. Halaman akan refresh dengan data bed yang baru

---

### 📈 TUTORIAL 3: Mengakses Prediction

**Dari halaman Similarity, beralih ke tab Prediction.**

#### Langkah 1: Klik Tab Prediction

1. **Klik** menu **"PREDICTION"** di navbar
2. Menu akan berubah warna menjadi **cyan** (aktif)
3. Halaman akan beralih ke mode Prediction

#### Langkah 2: Monitoring Data Prediction

1. Sistem akan menampilkan **prediksi kondisi pasien**
2. Data vital signs dimonitor secara **real-time**
3. Koneksi menggunakan **WebSocket** untuk update otomatis
4. **Tidak perlu refresh** halaman manual

#### Langkah 3: Memahami Hasil Prediksi

1. Lihat **skor prediksi** yang ditampilkan
2. Perhatikan **alert** jika ada kondisi berbahaya
3. Catat **rekomendasi tindakan** preventif yang muncul

---

### 💊 TUTORIAL 4: Mengakses Treatment Recommendation

**Dari Prediction, beralih ke Treatment untuk melihat rekomendasi.**

#### Langkah 1: Klik Tab Treatment

1. **Klik** menu **"TREATMENT"** di navbar
2. Menu akan highlight dengan warna **cyan**
3. Halaman treatment akan terbuka

#### Langkah 2: Melihat Rekomendasi Treatment

1. Sistem menampilkan **saran treatment** berbasis AI
2. Rekomendasi berdasarkan:
   - Data historis pasien serupa
   - Kondisi saat ini pasien
   - Pattern matching dari database

#### Langkah 3: Menerapkan Rekomendasi

1. **Review** semua rekomendasi yang diberikan
2. **Diskusikan** dengan tim medis
3. **Pilih** treatment yang sesuai
4. **Dokumentasikan** keputusan di sistem rumah sakit

---

### 👤 TUTORIAL 5: Mengelola Profile

**Mengakses dan mengedit informasi profil pengguna.**

#### Langkah 1: Buka Profile Menu

1. **Klik** foto avatar di **pojok kanan atas** navbar
2. Dropdown menu akan muncul dengan opsi:
   - Profile
   - User Management (hanya untuk Admin)
   - Logout

#### Langkah 2: Masuk ke Halaman Profile

1. **Klik** opsi **"Profile"** di dropdown
2. Halaman profile akan terbuka

#### Langkah 3: Edit Informasi Profile

1. **Update** informasi yang ingin diubah:
   - Nama
   - Email
   - Password (opsional)
   - Data lainnya
2. **Upload foto profil** baru (klik area foto)
3. **Pilih** file gambar dari komputer Anda

#### Langkah 4: Simpan Perubahan

1. **Scroll** ke bawah halaman
2. **Klik** tombol **"Save"** atau **"Update"**
3. Sistem akan menampilkan konfirmasi berhasil
4. Profile akan terupdate

---

### 🌓 TUTORIAL 6: Mengaktifkan Dark Mode

**Toggle antara light dan dark theme.**

#### Cara Mengaktifkan Dark Mode:

1. **Lihat** navbar di bagian atas
2. **Cari** toggle switch (bulat dengan icon bulan/matahari)
3. **Klik** toggle tersebut
4. Theme akan berubah ke **dark mode** (background gelap)
5. Toggle akan bergeser ke posisi aktif

#### Cara Kembali ke Light Mode:

1. **Klik** toggle switch lagi
2. Theme akan kembali ke **light mode** (background terang)

**Catatan**: Preferensi theme Anda akan **tersimpan otomatis** di browser dan tetap aktif saat login berikutnya.

---

### 🚪 TUTORIAL 7: Logout dari Sistem

**Keluar dari aplikasi dengan aman.**

#### Langkah Logout:

1. **Klik** foto avatar di pojok kanan atas
2. Dropdown menu akan muncul
3. **Klik** opsi **"Logout"** di bagian bawah menu
4. Sistem akan:
   - Menghapus session Anda
   - Menghapus token autentikasi
   - Redirect ke halaman login
5. Anda berhasil logout

**Penting**: Selalu lakukan logout saat selesai menggunakan PRISM, terutama di komputer bersama!

---

## 🔄 Workflow Lengkap: Dari Login hingga Treatment

### Skenario: Monitoring Pasien ICU Bed 50100002

#### LANGKAH 1: Login
```
1. Buka browser → Akses URL PRISM
2. Masukkan email: dokter@hospital.com
3. Masukkan password: [password Anda]
4. Klik "Login"
5. Popup "Login Success!" → Klik "Oke"
```

#### LANGKAH 2: Pilih Bed dari Dashboard
```
6. Anda berada di Dashboard Bed Selection
7. Lihat card "Bed ICU 50100002"
8. Klik tombol "Detail" pada card tersebut
```

#### LANGKAH 3: Lihat Similarity Analysis
```
9. Halaman Similarity terbuka untuk Bed 50100002
10. Perhatikan grafik "Similar Patients"
11. Grafik menunjukkan trend SOFA score
12. Data update otomatis setiap detik
```

#### LANGKAH 4: Cek Prediction
```
13. Klik tab "PREDICTION" di navbar
14. Lihat prediksi kondisi pasien
15. Perhatikan vital signs yang dimonitor
16. Catat jika ada alert kondisi berbahaya
```

#### LANGKAH 5: Lihat Treatment Recommendation
```
17. Klik tab "TREATMENT" di navbar
18. Review rekomendasi treatment dari AI
19. Diskusikan dengan tim medis
20. Implementasikan treatment yang sesuai
```

#### LANGKAH 6: Monitor Bed Lain (Opsional)
```
21. Klik dropdown "ICU 501" di navbar
22. Pilih bed lain (contoh: Bed 50100003)
23. Ulangi langkah similarity → prediction → treatment
```

#### LANGKAH 7: Logout
```
24. Klik avatar di pojok kanan atas
25. Klik "Logout"
26. Selesai
```

---

## 📊 Fitur-Fitur PRISM

### 1. Dashboard Bed Selection
- ✅ Monitoring 8 bed ICU (50100001 - 50100008)
- ✅ Search & filter bed
- ✅ Quick access ke detail pasien

### 2. Similarity Analysis
- ✅ Analisis pasien dengan kondisi serupa
- ✅ Grafik trend real-time
- ✅ Pattern matching dari historical data

### 3. Prediction
- ✅ Prediksi kondisi pasien dengan ML
- ✅ Monitoring vital signs kontinyu
- ✅ Alert otomatis untuk kondisi kritis

### 4. Treatment Recommendation
- ✅ Rekomendasi treatment berbasis AI
- ✅ Personalisasi berdasarkan kondisi pasien
- ✅ Reference dari data historis

### 5. SOFA Score Monitoring
- ✅ Perhitungan Sequential Organ Failure Assessment
- ✅ Tracking perubahan kondisi organ
- ✅ Visualisasi trend score

### 6. User Management (Admin Only)
- ✅ Kelola akun pengguna
- ✅ Atur role dan permission
- ✅ Monitor aktivitas user

### 7. Dark Mode
- ✅ Toggle light/dark theme
- ✅ Nyaman untuk mata
- ✅ Preferensi tersimpan otomatis

---

## ❓ FAQ (Frequently Asked Questions)

### Q1: Bagaimana cara pertama kali login ke PRISM?
**A:** Buka browser → Akses URL PRISM → Masukkan email dan password yang diberikan admin → Klik "Login".

### Q2: Saya lupa password, apa yang harus dilakukan?
**A:** Di halaman login, klik link "Forget Password?" → Masukkan email Anda → Ikuti instruksi reset via email.

### Q3: Bagaimana cara memilih bed ICU yang ingin dimonitor?
**A:** Di Dashboard Bed Selection → Pilih card bed yang diinginkan → Klik tombol "Detail".

### Q4: Bagaimana cara pindah dari Similarity ke Prediction?
**A:** Klik tab "PREDICTION" di navbar bagian atas halaman.

### Q5: Di mana saya bisa melihat rekomendasi treatment?
**A:** Pilih bed dari dashboard → Klik tab "TREATMENT" di navbar.

### Q6: Bagaimana cara mengganti bed yang sedang dimonitor?
**A:** Klik dropdown "ICU 501" di navbar → Pilih nomor bed lain dari daftar.

### Q7: Apakah data update secara otomatis atau perlu refresh manual?
**A:** Data update **otomatis secara real-time** menggunakan WebSocket. Tidak perlu refresh manual.

### Q8: Bagaimana cara mengaktifkan dark mode?
**A:** Klik toggle switch (icon bulan/matahari) di navbar kanan atas.

### Q9: Bagaimana cara edit foto profil saya?
**A:** Klik avatar → Pilih "Profile" → Klik area foto → Upload gambar baru → Klik "Save".

### Q10: Bagaimana cara logout yang benar?
**A:** Klik avatar di pojok kanan atas → Klik "Logout" → Akan redirect ke halaman login.

### Q11: Apa yang harus dilakukan jika grafik tidak muncul?
**A:** Pastikan koneksi internet stabil → Refresh halaman (F5) → Jika masih bermasalah, hubungi administrator.

### Q12: Bisakah saya monitoring beberapa bed sekaligus?
**A:** Saat ini sistem fokus pada monitoring satu bed per waktu. Anda perlu pindah antar bed menggunakan dropdown.

### Q13: Apakah PRISM bisa diakses dari smartphone?
**A:** Ya, PRISM memiliki responsive design dan dapat diakses dari smartphone/tablet.

### Q14: Siapa yang bisa mengakses User Management?
**A:** Hanya user dengan role **Admin** yang memiliki akses ke menu User Management.

### Q15: Apakah rekomendasi treatment dari PRISM bisa langsung diikuti?
**A:** Rekomendasi PRISM adalah **alat bantu** untuk tenaga medis. Keputusan akhir tetap pada judgement dokter dan tim medis.

---

## 🔒 Keamanan & Privacy

- ✅ Semua data pasien terenkripsi
- ✅ Akses berbasis autentikasi (email & password)
- ✅ Role-based access control (Admin/User)
- ✅ Session timeout otomatis untuk keamanan
- ✅ Compliance dengan standar keamanan data kesehatan
- ✅ HTTPS encryption untuk transmisi data

---

## 📞 Dukungan Teknis

Jika mengalami masalah teknis:
- 📧 Email: support@prism-hospital.com (contoh)
- 📱 Hubungi administrator sistem Anda
- 💬 Laporkan bug atau saran kepada tim development

---

## ⚠️ Disclaimer

> **PENTING**: PRISM adalah alat bantu berbasis AI untuk mendukung keputusan medis. Rekomendasi yang diberikan **tidak menggantikan** penilaian profesional dokter dan tim medis. Keputusan akhir treatment selalu berada pada tenaga medis yang menangani pasien.

---

## 📝 Tips Penggunaan

### ✨ Best Practices:

1. **Selalu logout** setelah selesai menggunakan PRISM
2. **Jangan share** password dengan orang lain
3. **Monitor berkala** untuk update kondisi pasien terbaru
4. **Diskusikan** rekomendasi AI dengan tim medis sebelum implementasi
5. **Gunakan dark mode** saat bekerja di ruangan gelap untuk kenyamanan mata
6. **Update profile** Anda untuk pengalaman yang lebih personal
7. **Periksa koneksi internet** sebelum mulai monitoring untuk data real-time yang akurat

---

## 📌 Ringkasan Navigasi Cepat

| Dari | Ke | Cara |
|------|-----|------|
| Login | Dashboard | Otomatis setelah login berhasil |
| Dashboard | Similarity | Klik "Detail" pada bed card |
| Similarity | Prediction | Klik tab "PREDICTION" di navbar |
| Prediction | Treatment | Klik tab "TREATMENT" di navbar |
| Any Page | Dashboard | Klik logo PRISM di navbar kiri |
| Any Page | Profile | Klik avatar → "Profile" |
| Any Page | Logout | Klik avatar → "Logout" |
| Any Page | Dark Mode | Klik toggle switch di navbar |

---

**Versi Manual**: 2.0 (Step-by-Step Edition)  
**Terakhir Diupdate**: Januari 2026  
**Fokus**: Tutorial Langkah-Langkah Akses

---

© 2026 PRISM - Predictive Risk Intelligence for Sepsis Management
