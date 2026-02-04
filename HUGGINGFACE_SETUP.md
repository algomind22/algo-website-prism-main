# 🚀 Hugging Face Model Deployment Guide

## 📋 Overview

Project ini sekarang menggunakan **Hugging Face Hub** untuk menyimpan model files (122+ MB), bukan Git LFS. Ini membuat:
- ✅ Deploy ke Railway lebih cepat
- ✅ Git repo lebih ringan
- ✅ Model auto-download on startup
- ✅ Gratis unlimited bandwidth

---

## 🎯 Quick Start

### 1️⃣ **Setup Hugging Face Account**

```bash
# Install CLI (already included in requirements.txt)
pip install huggingface_hub

# Login ke Hugging Face
huggingface-cli login
# Paste your token from: https://huggingface.co/settings/tokens
```

### 2️⃣ **Upload Models ke Hugging Face**

```bash
# Pastikan model files sudah ter-download dari LFS
git lfs pull

# Edit script dengan username Anda
nano scripts/upload_to_huggingface.py
# Change: REPO_ID = "YOUR_USERNAME/sepsis-treatment-model"

# Run upload script
python3 scripts/upload_to_huggingface.py
```

Expected output:
```
🚀 Uploading Models to Hugging Face Hub
============================================================

📦 Checking files...
✅ best_agent_ensemble.pt: 121.9 MB
✅ best_ae_mimic.pth: 125.6 KB
✅ best_bc_mimic.pth: 294.9 KB

📝 Creating/accessing repository: your-username/sepsis-treatment-model
✅ Repository ready: https://huggingface.co/your-username/sepsis-treatment-model

📤 Uploading files...
  Uploading best_agent_ensemble.pt...
  ✅ best_agent_ensemble.pt uploaded successfully!
  ...

✅ Upload Complete!
```

### 3️⃣ **Update Configuration**

Edit `app/routes/predict.py`:

```python
# Line 17-18
HF_REPO_ID = os.getenv('HF_REPO_ID', 'YOUR_USERNAME/sepsis-treatment-model')
```

Atau set environment variable:

```bash
# Local
export HF_REPO_ID="your-username/sepsis-treatment-model"

# Railway
railway variables set HF_REPO_ID=your-username/sepsis-treatment-model
```

### 4️⃣ **Test Locally**

```bash
# Remove local model files (to test download)
rm app/data/*.pt app/data/*.pth

# Run app
python3 app.py
```

Expected log:
```
[HF] Downloading best_agent_ensemble.pt from Hugging Face...
[HF] ✓ Downloaded successfully: app/data/best_agent_ensemble.pt (121.9 MB)
[Loader] Model ready for deployment.
```

### 5️⃣ **Deploy to Railway**

```bash
# Add .env di Railway (optional untuk private repos)
HF_REPO_ID=your-username/sepsis-treatment-model
HF_TOKEN=hf_xxxxxxxxxxxxx  # Only if repo is private

# Push code
git add .
git commit -m "Migrate to Hugging Face Hub"
git push origin main
```

---

## 📁 Files Structure

```
app/
├── data/
│   ├── best_agent_ensemble.pt     # Auto-downloaded from HF
│   ├── best_ae_mimic.pth          # Auto-downloaded from HF
│   ├── best_bc_mimic.pth          # Auto-downloaded from HF (if used)
│   ├── action_norm_stats.pkl      # Still in git (small)
│   └── *.npy                      # Still in git (small)
├── routes/
│   └── predict.py                 # Contains download_model_from_hf()
scripts/
└── upload_to_huggingface.py       # Upload script

.gitignore                          # Excludes *.pt, *.pth
requirements.txt                    # Includes huggingface_hub
```

---

## 🔧 How It Works

### Auto-Download Flow

```python
# predict.py - load_model() function

def load_model(model_path, device):
    # 1. Check if file exists locally
    # 2. If not (or is LFS pointer), download from HF
    model_path = download_model_from_hf('best_agent_ensemble.pt')
    
    # 3. Load normally with torch.load()
    checkpoint = torch.load(model_path, ...)
```

### First Startup (No Cache)
```
[HF] Downloading best_agent_ensemble.pt from Hugging Face...
[HF] ✓ Downloaded successfully: app/data/best_agent_ensemble.pt (121.9 MB)
[Loader] Loading model from: app/data/best_agent_ensemble.pt
✓ Ensemble weights loaded for 5 agents.
[Loader] Model ready for deployment.
```

### Subsequent Startups (Cached)
```
[HF] Model already exists: app/data/best_agent_ensemble.pt (121.9 MB)
[Loader] Loading model from: app/data/best_agent_ensemble.pt
✓ Ensemble weights loaded for 5 agents.
[Loader] Model ready for deployment.
```

---

## 🌐 Public vs Private Repos

### Public Repo (Recommended)
- ✅ Free unlimited downloads
- ✅ No authentication needed
- ✅ Easier deployment
- ⚠️ Anyone can download model

```python
HF_REPO_ID = "your-username/sepsis-treatment-model"
HF_TOKEN = None  # Not needed for public repos
```

### Private Repo
- ✅ Model tetap private
- ⚠️ Need HF token for downloads
- Set `HF_TOKEN` environment variable

```bash
# Railway
railway variables set HF_TOKEN=hf_xxxxxxxxxxxxxx
```

---

## 🧹 Cleanup Git LFS (After HF Migration)

```bash
# 1. Untrack LFS files
git lfs untrack "*.pt" "*.pth"

# 2. Remove from git cache
git rm --cached app/data/best_agent_ensemble.pt
git rm --cached app/data/best_ae_mimic.pth
git rm --cached app/data/best_bc_mimic.pth

# 3. Update .gitignore
echo "app/data/*.pt" >> .gitignore
echo "app/data/*.pth" >> .gitignore

# 4. Commit changes
git add .gitattributes .gitignore
git commit -m "Remove LFS, migrate to Hugging Face"

# 5. Force push (removes LFS history)
git push origin main --force
```

⚠️ **Warning**: Force push akan overwrite remote history!

---

## 🐛 Troubleshooting

### Error: "Could not download from Hugging Face"

**Cause**: Network issue or wrong repo name

**Solution**:
```python
# Check HF_REPO_ID
print(os.getenv('HF_REPO_ID'))

# Test manual download
from huggingface_hub import hf_hub_download
hf_hub_download(
    repo_id="your-username/sepsis-treatment-model",
    filename="best_agent_ensemble.pt"
)
```

### Error: "Model file not found"

**Cause**: File belum di-upload ke HF

**Solution**:
```bash
# Re-run upload script
python3 scripts/upload_to_huggingface.py
```

### Error: "Access denied" (Private Repo)

**Cause**: Missing or invalid HF token

**Solution**:
```bash
# Get token from: https://huggingface.co/settings/tokens
export HF_TOKEN="hf_xxxxxxxxxxxxxx"
```

---

## 📊 Comparison: LFS vs Hugging Face

| Feature | Git LFS | Hugging Face |
|---------|---------|--------------|
| Storage | GitHub (1GB free) | HF (Unlimited) |
| Bandwidth | 1GB/month free | Unlimited |
| Deploy Speed | Slow (git lfs pull) | Fast (HTTP download) |
| Caching | Per clone | Persistent in Railway volume |
| Cost | $5/50GB | Free |
| Model Versioning | Git tags | HF commits |

---

## 🎓 Resources

- [Hugging Face Hub Docs](https://huggingface.co/docs/hub)
- [huggingface_hub Python Client](https://huggingface.co/docs/huggingface_hub)
- [Model Card Guide](https://huggingface.co/docs/hub/model-cards)

---

**Status**: ✅ Ready for Production  
**Last Updated**: 2026-02-04
