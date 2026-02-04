# 🚀 RAILWAY DEPLOYMENT GUIDE - PRISM Application

## ✅ Pre-Deployment Checklist

- [x] Git LFS configured for large model files (122 MB)
- [x] Docker configuration optimized
- [x] Environment variables template created (.env.example)
- [x] Dependencies using CPU-only PyTorch
- [ ] Test Docker build locally (optional but recommended)

---

## 📦 What's Being Deployed

**Application Stack:**
- Flask 3.1.0 + Flask-SocketIO (Real-time features)
- PyTorch 2.6.0 (CPU-only for smaller image)
- MongoDB Atlas (Database)
- Gunicorn + Eventlet (Production server)

**Model Files (via Git LFS):**
- `best_agent_ensemble.pt` - 122 MB (SAC Agent Ensemble)
- `best_ae_mimic.pth` - 126 KB (AutoEncoder)
- `best_bc_mimic.pth` - 295 KB (Behavior Cloning)

---

## 🔧 Step-by-Step Deployment

### **Step 1: Prepare GitHub Repository**

```bash
# Pastikan semua changes sudah di-commit
git status

# Jika ada perubahan, commit dulu
git add .
git commit -m "Prepare for Railway deployment"
git push origin main
```

### **Step 2: Create Railway Project**

1. **Login ke Railway** → https://railway.app
2. **New Project** → **Deploy from GitHub repo**
3. **Connect GitHub Account** (jika belum)
4. **Select Repository:** `alghzlee/algo-website-prism-main`
5. Railway akan auto-detect Dockerfile ✅

### **Step 3: Configure Environment Variables**

Di Railway Dashboard → **Variables Tab**, tambahkan:

```env
SECRET_KEY=e494223907c03b9433ed01b01a2614c219ddadde2c10196d05b3c5a9ce88c12c
TOKEN_KEY=OSEN3TSDF84
MONGODB_URL=mongodb+srv://test:i8occYBohwEHC7mO@cluster0.65vwu8z.mongodb.net/?appName=Cluster0
DB_NAME=ICU
FLASK_DEBUG=false
```

**IMPORTANT:** Railway akan otomatis set `PORT` variable, jangan di-override!

### **Step 4: Configure Build Settings**

Railway biasanya auto-detect, tapi pastikan:

- **Builder:** Docker
- **Dockerfile Path:** `Dockerfile` (root directory)
- **Health Check Path:** `/sign-in` (sudah di-set di railway.json)
- **Start Command:** Menggunakan CMD dari Dockerfile

### **Step 5: Enable Git LFS**

Railway **automatically supports Git LFS**, tapi untuk memastikan:

1. Check build logs saat deployment pertama
2. Cari kata kunci: `Git LFS` atau `Downloading`
3. Model files harus di-download dari LFS (bukan dari git objects)

### **Step 6: Deploy!**

1. Click **Deploy** atau Railway akan auto-deploy setelah setup
2. **Monitor Build Logs:**
   - Building CSS (Node.js stage)
   - Installing Python dependencies
   - Downloading LFS files ← **CRITICAL CHECK**
   - Test imports
   
3. **Wait for deployment** (first build ~5-10 minutes karena download models)

### **Step 7: Verify Deployment**

Setelah deploy sukses:

```bash
# Test health check
curl https://your-app.railway.app/sign-in

# Test SocketIO endpoint (jika ada)
curl https://your-app.railway.app/socket.io/

# Check logs di Railway Dashboard
```

---

## 🐛 Troubleshooting Common Issues

### **Issue 1: Build Timeout**
**Error:** Build takes too long / timeout

**Solution:**
- Railway Free Plan: 10 min build timeout
- Upgrade to Pro jika perlu
- Model files di LFS harusnya cepat (parallel download)

### **Issue 2: LFS Files Not Downloaded**
**Error:** `FileNotFoundError: best_agent_ensemble.pt`

**Solution:**
```bash
# Verify LFS pointers di GitHub
git lfs ls-files

# Re-push jika perlu
git lfs push origin main --all
```

### **Issue 3: Memory Issues (OOM)**
**Error:** `Out of memory` during startup

**Solution:**
- Railway Free: 512 MB RAM
- PyTorch CPU-only: ~300-400 MB
- Model loading: ~150 MB
- **Total:** ~550 MB (tight!)
- **Fix:** Upgrade to Pro (8GB) atau optimize model loading (lazy load)

### **Issue 4: MongoDB Connection Failed**
**Error:** `ServerSelectionTimeoutError`

**Solution:**
1. Check MongoDB Atlas IP Whitelist
2. Add `0.0.0.0/0` (allow all) untuk Railway dynamic IPs
3. Atau gunakan Railway's MongoDB plugin

### **Issue 5: PORT Binding Error**
**Error:** `Address already in use`

**Solution:**
- Railway provides `$PORT` env var (random)
- Dockerfile sudah fixed: `${PORT:-5001}`
- JANGAN hardcode port 5001

---

## 📊 Expected Build Output

```
Building... ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 100%

Step 1/15: FROM node:18-alpine AS css-builder
Step 2/15: WORKDIR /build
Step 3/15: COPY package*.json ./
Step 4/15: RUN npm install
Step 5/15: RUN npx tailwindcss...
✅ CSS built successfully

Step 6/15: FROM python:3.11-slim
Step 7/15: COPY requirements.txt
Step 8/15: RUN pip install...
✅ Dependencies installed

Step 9/15: COPY app/ ./app/
✅ Downloading LFS objects: best_agent_ensemble.pt (122 MB)
✅ Downloading LFS objects: best_ae_mimic.pth (126 KB)
✅ Downloading LFS objects: best_bc_mimic.pth (295 KB)

Step 14/15: RUN python -c "print('Build test: imports OK')"
✅ Build test: imports OK

Deployment successful! 🎉
URL: https://algo-website-prism-main-production.up.railway.app
```

---

## 🔒 Security Checklist

- [x] `.env` in `.gitignore` (credentials not exposed)
- [x] `.env.example` for documentation
- [ ] Change `SECRET_KEY` untuk production (generate baru)
- [ ] Restrict MongoDB IP whitelist (setelah tau Railway IPs)
- [ ] Enable HTTPS (Railway default)
- [ ] Set `FLASK_DEBUG=false` di production

---

## 💰 Cost Estimation (Railway)

**Free Plan (Hobby):**
- $0/month
- 500 hours/month
- 512 MB RAM ⚠️ (tight untuk ML app)
- 1 GB Disk

**Pro Plan (Recommended for ML):**
- $5/month (base) + usage
- Unlimited hours
- 8 GB RAM ✅
- 100 GB Disk
- Custom domains

**Expected Usage:**
- Build time: ~5-10 min (first deploy)
- Runtime memory: ~550 MB (Free OK, tapi tight)
- Disk: ~1.5 GB (with models)

---

## 🚀 Next Steps After Deployment

1. **Monitor logs** selama 24 jam pertama
2. **Test all endpoints** (authentication, prediction, websocket)
3. **Setup custom domain** (optional)
4. **Configure auto-deploy** dari GitHub (Railway default)
5. **Setup monitoring** (Sentry, LogRocket, dll)
6. **Backup strategy** untuk MongoDB

---

## 📞 Support & Resources

- Railway Docs: https://docs.railway.app
- Git LFS: https://git-lfs.com
- Flask SocketIO: https://flask-socketio.readthedocs.io
- MongoDB Atlas: https://www.mongodb.com/docs/atlas

---

## ✅ Final Pre-Deploy Command

```bash
# Final check sebelum deploy
git status                    # No uncommitted changes
git lfs ls-files             # LFS files tracked
docker build -t prism-test . # Test build locally (optional)
git push origin main          # Push ke GitHub
# → Then deploy via Railway dashboard
```

**Status: READY TO DEPLOY! 🚀**
