# 🚂 Railway Clean Deployment Guide - PRISM

## ✅ Repository Telah Dibersihkan (2026-02-05)

### 📊 Hasil Pembersihan

**Sebelum:**
- Total size: 1.1GB
- Banyak cache files (__pycache__, .pyc)
- procfile (huruf kecil - tidak sesuai Railway)

**Sesudah:**
- Tracked files: 127MB (89% reduction!)
- Semua cache files dihapus
- Procfile (huruf kapital - ✅ Railway compatible)
- .gitignore updated

### 🔧 Yang Telah Dilakukan

1. ✅ **Hapus semua Python cache**
   ```bash
   find . -type d -name "__pycache__" -exec rm -rf {} +
   find . -name "*.pyc" -delete
   ```

2. ✅ **Rename Procfile**
   ```bash
   mv procfile Procfile  # Railway requires capital P
   ```

3. ✅ **Update .gitignore**
   - Tambah ignore untuk file dokumentasi yang tidak esensial
   - Tambah ignore untuk logo files
   - Tambah ignore untuk notebook files

4. ✅ **Commit & Push**
   ```bash
   git add .gitignore requirements.txt
   git add QUICK_START.md RAILWAY_DEPLOY.md ...
   git rm .env.example
   git commit -m "chore: Clean repo for Railway deployment"
   git push origin main
   ```

---

## 🚀 Langkah Selanjutnya: Deploy ke Railway

### 1. Login ke Railway
1. Buka [railway.app](https://railway.app)
2. Login dengan GitHub account Anda

### 2. Buat New Project
1. Klik **"New Project"**
2. Pilih **"Deploy from GitHub repo"**
3. Pilih repository: `alghzlee/algo-website-prism-main`
4. Railway akan otomatis detect:
   - ✅ Dockerfile
   - ✅ railway.json
   - ✅ Procfile (dengan P kapital)

### 3. Set Environment Variables

Railway memerlukan environment variables berikut:

```bash
# MongoDB Connection
MONGO_URI=mongodb+srv://your-mongo-connection-string

# JWT Secret
SECRET_KEY=your-secret-key-here

# Flask Configuration
FLASK_ENV=production

# Hugging Face Token (untuk download models)
HF_TOKEN=your-huggingface-token

# Port (Railway akan set otomatis, tapi bisa juga manual)
PORT=8080
```

**Cara Set Environment Variables di Railway:**
1. Klik project Anda
2. Klik tab **"Variables"**
3. Tambahkan satu per satu variable di atas
4. Klik **"Add"** untuk setiap variable

### 4. Deploy Configuration

Railway sudah dikonfigurasi dengan optimal:

**File: railway.json**
```json
{
    "build": {
        "builder": "DOCKERFILE",
        "dockerfilePath": "Dockerfile"
    },
    "deploy": {
        "healthcheckPath": "/health",
        "healthcheckTimeout": 300,
        "restartPolicyType": "ON_FAILURE",
        "restartPolicyMaxRetries": 3
    }
}
```

**File: Dockerfile**
- ✅ Multi-stage build (CSS + Python)
- ✅ Download models dari Hugging Face
- ✅ Optimized untuk Railway

**File: Procfile**
```
web: gunicorn --worker-class eventlet -w 1 -b 0.0.0.0:$PORT wsgi:app
```

### 5. Trigger Deployment

Setelah connect repo dan set environment variables:

1. Railway akan **otomatis build & deploy**
2. Monitor logs di tab **"Deployments"**
3. Tunggu hingga status **"Success"** (bisa 5-10 menit)

### 6. Verifikasi Deployment

Setelah deploy sukses:

1. Railway akan provide URL: `https://your-app.up.railway.app`
2. Buka URL tersebut
3. Test endpoint:
   - `/health` - harus return status healthy
   - `/` - harus redirect ke login atau dashboard

---

## 🐛 Troubleshooting

### Issue: "Repo tidak terload di Railway"

**Penyebab:**
- Repo terlalu besar (> 500MB)
- Terlalu banyak cache files
- File tidak ter-ignore dengan benar

**Solusi:** ✅ SUDAH DILAKUKAN
- Ukuran repo diperkecil dari 1.1GB → 127MB
- Semua cache dihapus
- .gitignore updated

### Issue: "Build timeout"

**Penyebab:**
- Download models terlalu lama
- Healthcheck timeout

**Solusi:**
1. Model sudah di-host di Hugging Face
2. Healthcheck timeout sudah di-set ke 300 seconds
3. Jika masih timeout, bisa disable model preloading sementara

### Issue: "Application crash"

**Cek logs:**
```bash
railway logs
```

**Common fixes:**
- Pastikan MONGO_URI benar
- Pastikan HF_TOKEN valid
- Pastikan semua environment variables sudah di-set

---

## 📝 Checklist Deployment

- [x] Repository dibersihkan (cache dihapus)
- [x] .gitignore updated
- [x] Procfile dengan P kapital
- [x] Commit & push ke GitHub
- [ ] Login ke Railway
- [ ] Connect GitHub repository
- [ ] Set environment variables
- [ ] Trigger deployment
- [ ] Verifikasi deployment sukses
- [ ] Test aplikasi

---

## 🔗 Resources

- Repository: https://github.com/alghzlee/algo-website-prism-main
- Railway: https://railway.app
- Hugging Face Models: https://huggingface.co/your-username/prism-models

---

## 📞 Support

Jika ada masalah:
1. Cek Railway logs
2. Cek file RAILWAY_DEPLOY.md untuk panduan detail
3. Cek TECHNICAL_DOCUMENTATION.md untuk arsitektur sistem

---

**Last Updated:** 2026-02-05  
**Status:** ✅ Repository Ready for Railway Deployment
