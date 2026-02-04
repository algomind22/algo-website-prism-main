# 📚 PRISM Technical Documentation
## Comprehensive Codebase Documentation

**Version:** 1.0  
**Last Updated:** Januari 2026  
**Project:** PRISM - Predictive Risk Intelligence for Sepsis Management

---

## 📋 Table of Contents

1. [System Overview](#1-system-overview)
2. [Architecture](#2-architecture)
3. [API Reference](#3-api-reference)
4. [Machine Learning Models](#4-machine-learning-models)
5. [Database Schema](#5-database-schema)
6. [WebSocket Events](#6-websocket-events)
7. [Authentication & Security](#7-authentication--security)
8. [Configuration](#8-configuration)
9. [Deployment](#9-deployment)
10. [Development Guide](#10-development-guide)

---

## 1. System Overview

### 1.1 What is PRISM?

**PRISM** (Predictive Risk Intelligence for Sepsis Management) adalah aplikasi web berbasis AI untuk:
- Monitoring pasien sepsis di ICU secara real-time
- Memberikan rekomendasi treatment menggunakan Deep Reinforcement Learning
- Analisis pasien dengan kondisi serupa (similarity analysis)
- Perhitungan dan tracking SOFA Score

### 1.2 Technology Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | HTML5, TailwindCSS, JavaScript, Chart.js |
| **Backend** | Python 3.11, Flask 3.1.0, Flask-SocketIO |
| **ML Framework** | PyTorch 2.6.0 (CPU) |
| **Database** | MongoDB Atlas (NoSQL) |
| **File Storage** | MongoDB GridFS |
| **WSGI Server** | Gunicorn + Eventlet |
| **Containerization** | Docker |
| **Cloud Platform** | Railway.app |

### 1.3 Directory Structure

```
algo-website-prism-main/
├── app/
│   ├── __init__.py           # Application factory
│   ├── extensions.py         # Flask extensions
│   ├── data/                 # ML models & data
│   │   ├── SAC_deepQnet.py   # Model architecture
│   │   ├── best_agent_ensemble.pt
│   │   └── best_ae_mimic.pth
│   ├── middleware/           # Auth decorators
│   │   └── authenticate.py
│   ├── routes/               # API endpoints
│   │   ├── auth.py
│   │   ├── predict.py
│   │   ├── profile.py
│   │   ├── similarity.py
│   │   └── ...
│   ├── services/             # Business logic
│   │   ├── gridfs_service.py
│   │   └── monitoring_patient_service.py
│   ├── websockets/           # Real-time handlers
│   │   ├── patient_monitoring_socket.py
│   │   └── treatment_recommendation_socket.py
│   ├── templates/            # Jinja2 HTML
│   └── static/               # CSS, JS, Images
├── config.py                 # App configuration
├── Dockerfile
├── requirements.txt
└── wsgi.py
```

---

## 2. Architecture

### 2.1 System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                             │
│   Browser (Chrome/Firefox/Safari) - HTML5/CSS3/JavaScript       │
└─────────────────────────────────────────────────────────────────┘
                            │ HTTPS
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                       APPLICATION LAYER                          │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐  │
│  │ Flask Routes│  │ WebSocket   │  │   ML Inference Engine   │  │
│  │  REST API   │  │ SocketIO    │  │  ┌───────────────────┐  │  │
│  │             │  │             │  │  │ Ensemble SAC (5)  │  │  │
│  │ - Auth      │  │ - Patient   │  │  │ + AutoEncoder     │  │  │
│  │ - Profile   │  │   Monitoring│  │  │ + Clinical Safety │  │  │
│  │ - Predict   │  │ - Treatment │  │  └───────────────────┘  │  │
│  └─────────────┘  └─────────────┘  └─────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────────────┐
│                        DATA LAYER                                │
│  ┌─────────────────────────────────────────────────────────┐    │
│  │                   MongoDB Atlas                          │    │
│  │  Collections: users, similarity_patient, vital_signs    │    │
│  │  GridFS: profiles/, images/, models/                    │    │
│  └─────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────┘
```

### 2.2 Request Flow

```
1. Client Request → 2. Gunicorn/Eventlet → 3. Flask Router
       ↓
4. Authentication Middleware (JWT validation)
       ↓
5. Route Handler → 6. Service Layer → 7. Database/ML Model
       ↓
8. Response (JSON/HTML)
```

---

## 3. API Reference

### 3.1 Authentication Endpoints

#### POST `/sign-in/check`
Login user dan mendapatkan JWT token.

**Request:**
```
Content-Type: application/x-www-form-urlencoded

email=user@example.com
password=yourpassword
```

**Response (Success):**
```json
{
  "result": "success",
  "token": "eyJhbGciOiJIUzI1NiIs..."
}
```

**Response (Failed):**
```json
{
  "result": "fail",
  "msg": "Wrong email or password!"
}
```

---

#### POST `/sign-up/save`
Registrasi user baru (requires admin token).

**Request:**
```
Content-Type: application/x-www-form-urlencoded

first_name=John
last_name=Doe
username=johndoe
email=john@example.com
password=securepassword
role=user
phone=081234567890
address=Jakarta
```

**Response:**
```json
{
  "exists": false
}
```

---

#### DELETE `/logout`
Logout dan hapus token.

**Headers:** Cookie `mytoken`

**Response:**
```json
{
  "message": "Token successfully deleted"
}
```

---

#### DELETE `/users/delete/email/<email>`
Hapus user (admin only).

**Response:**
```json
{
  "message": "User deleted successfully"
}
```

---

### 3.2 Profile Endpoints

#### GET `/profile`
Halaman profil user (HTML).

#### POST `/update-profile`
Update profil user.

**Request:**
```
Content-Type: multipart/form-data

username=newusername
first_name=New
last_name=Name
phone=081234567890
address=New Address
filePict=[file upload]
```

**Response:**
```json
{
  "msg": "Profile successfully updated!"
}
```

---

#### GET `/user-management`
Halaman manajemen user (admin only, HTML).

---

### 3.3 Patient Monitoring Endpoints

#### GET `/dashboard`
Dashboard bed selection (HTML).

#### GET `/similarity/<bed_id>`
Halaman similarity analysis untuk bed tertentu.

#### GET `/get-data-similarity`
Mendapatkan data pasien serupa.

**Response:**
```json
[
  {
    "icustayid": 50100001,
    "age": "60",
    "gender": "M",
    "weight": "73",
    "height": "169"
  }
]
```

#### POST `/search-data-similarity`
Pencarian data similarity dengan filter.

---

#### GET `/prediction/<bed_id>`
Halaman prediksi untuk bed tertentu.

#### GET `/treatment/<bed_id>`
Halaman treatment recommendation.

---

### 3.4 ML Prediction Endpoints

#### POST `/predict`
Prediksi rekomendasi dosis berdasarkan Clinician Policy.

**Headers:** Cookie `mytoken`

**Request:**
```json
{
  "SOFA": 8,
  "age": 65,
  "Weight_kg": 70,
  "GCS": 12,
  "HR": 95,
  "SysBP": 110,
  "MeanBP": 75,
  "DiaBP": 60,
  "RR": 22,
  "Temp_C": 38.2,
  "SpO2": 94,
  "Sodium": 138,
  "Chloride": 104,
  "Glucose": 150,
  "Calcium": 8.5,
  "Hb": 10.2,
  "WBC_count": 15000,
  "Platelets_count": 120,
  "PTT": 35,
  "PT": 14,
  "Arterial_pH": 7.35,
  "paO2": 85,
  "paCO2": 42,
  "HCO3": 22,
  "Arterial_lactate": 3.2,
  "BUN": 28,
  "Creatinine": 1.8,
  "SGOT": 45,
  "Total_bili": 2.5,
  "INR": 1.3,
  "input_total": 2500,
  "output_total": 1800,
  "Shock_Index": 0.86,
  "PaO2_FiO2": 212,
  "cumulated_balance": 700,
  "CO2_mEqL": 24,
  "Ionised_Ca": 1.1
}
```

**Response:**
```json
{
  "recommended_action_clinician": {
    "iv_fluid_ml": 285.5,
    "vasopressor_dose_ug_kg_min": 0.12
  }
}
```

---

#### POST `/predict-sac`
Prediksi rekomendasi dosis menggunakan SAC Model (personalized).

**Request:** Same as `/predict`

**Response:**
```json
{
  "recommended_action_model_personalize": {
    "iv_fluid_ml": 250.3,
    "vasopressor_dose_ug_kg_min": 0.15
  }
}
```

---

### 3.5 Asset Endpoints

#### GET `/assets/<path:filename>`
Mengambil file dari MongoDB GridFS.

**Example:** `/assets/profiles/user_at_example_com.jpg`

---

## 4. Machine Learning Models

### 4.1 Model Architecture Overview

```
Input (37 features)
       │
       ▼
┌──────────────┐
│  AutoEncoder │ (37 → 128 → 24 → Latent)
│  Compression │
└──────────────┘
       │
       ▼ (24 dim latent)
┌─────────────────────────────────────┐
│         Ensemble SAC (5 agents)      │
│  ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐ ┌─────┐
│  │SAC 1│ │SAC 2│ │SAC 3│ │SAC 4│ │SAC 5│
│  └─────┘ └─────┘ └─────┘ └─────┘ └─────┘
│           Mean/Vote Aggregation      │
└─────────────────────────────────────┘
       │
       ▼
Output (2D action: IV fluid, Vasopressor)
```

### 4.2 AutoEncoder

**Purpose:** Dimensionality reduction dari 37 fitur klinis ke 24 latent features.

```python
class AutoEncoder(nn.Module):
    # Encoder: 37 → 128 → 24 (dengan Tanh normalization)
    # Decoder: 24 → 128 → 37 (untuk reconstruction loss)
```

**Hyperparameters:**
| Parameter | Value |
|-----------|-------|
| Input Dim | 37 |
| Hidden Dim | 128 |
| Latent Dim | 24 |
| Activation | ReLU (hidden), Tanh (latent) |

### 4.3 Actor Network (Policy)

```python
class Actor(nn.Module):
    # Network: state_dim → 512 → 512 → 512 → action_dim
    # Activation: GELU, ReLU
    # Output: mean, log_std (untuk sampling)
```

**Output:**
- Continuous actions dalam range [-1, 1] (tanh)
- Rescaled ke dosage aktual menggunakan action_scale dan action_bias

### 4.4 Critic Network (Q-Function)

```python
class Critic(nn.Module):
    # Twin Critics (Q1 dan Q2 untuk stability)
    # Network: (state + action) → 512 → 512 → 512 → 1
    # Activation: Mish
```

### 4.5 Ensemble Strategy

| Strategy | Description |
|----------|-------------|
| `mean` | Rata-rata action dari 5 agents |
| `vote` | Pilih action dengan Q-value tertinggi |

### 4.6 Clinical Safety Penalty

Model mengintegrasikan penalti keamanan klinis:

1. **Vasopressor Safety:** Jika MAP > 78 mmHg, kurangi vasopressor
2. **Fluid Safety:** Jika cumulated_balance > 5000 mL, kurangi IV fluid

```python
safety_penalty = vaso_penalty + fluid_penalty
actor_loss = sac_loss + (bc_weight * bc_loss) + (safety_weight * safety_penalty)
```

### 4.7 Model Files

| File | Size | Description |
|------|------|-------------|
| `best_agent_ensemble.pt` | ~8.4 MB | Trained SAC weights |
| `best_ae_mimic.pth` | ~67 KB | AutoEncoder weights |
| `action_norm_stats.pkl` | ~110 B | Action normalization stats |
| `state_norm_stats.pkl` | ~118 B | State normalization stats |
| `phys_actionsb.npy` | ~378 KB | Physician policy data |

---

## 5. Database Schema

### 5.1 Collections

#### `users`
```javascript
{
  "_id": ObjectId,
  "email": String,           // unique, required
  "password": String,        // SHA256 hash
  "username": String,
  "first_name": String,
  "last_name": String,
  "phone": String,
  "address": String,
  "role": String,            // "admin" | "user"
  "profile": String,         // filename
  "profilePict": String      // GridFS path atau URL
}
```

#### `similarity_patient`
```javascript
{
  "_id": ObjectId,
  "icustayid": Number,
  "age": String,
  "gender": String,
  "weight": String,
  "height": String
}
```

#### `df_with_readable_charttime`
```javascript
{
  "_id": ObjectId,
  "icustayid": Number,
  "charttime": String,
  "SOFA": Number,
  "HR": Number,
  "SysBP": Number,
  "MeanBP": Number,
  "DiaBP": Number,
  "RR": Number,
  "Temp_C": Number,
  "SpO2": Number,
  "GCS": Number,
  // ... 37 features total
}
```

### 5.2 GridFS Buckets

| Prefix | Usage |
|--------|-------|
| `profiles/` | User profile pictures |
| `images/` | Static images |
| `models/` | ML model files (optional) |

---

## 6. WebSocket Events

### 6.1 Namespace: `/monitoring_patient`

#### Event: `connect`
**Direction:** Client ← Server

**Response:**
```json
{
  "status": "Connected to data vital patient"
}
```

---

#### Event: `get_data_monitoring_patient`
**Direction:** Client → Server

**Request:**
```json
{
  "icustayid": 50100001
}
```

---

#### Event: `data_monitoring_patient`
**Direction:** Client ← Server

**Response (every 10 seconds):**
```json
{
  "icustayid": 50100001,
  "charttime": "2024-01-15 08:00:00",
  "SOFA": 8,
  "HR": 95,
  "SysBP": 110,
  "MeanBP": 75,
  // ... vital signs
}
```

---

## 7. Authentication & Security

### 7.1 JWT Token

- **Algorithm:** HS256
- **Expiration:** 8 hours
- **Storage:** HTTP Cookie (`mytoken`)

**Token Payload:**
```json
{
  "id": "user@example.com",
  "exp": 1705345678
}
```

### 7.2 Decorators

#### `@token_required`
Memvalidasi JWT token. Return 401 jika invalid.

#### `@admin_required`
Memvalidasi JWT + role admin. Return 403 jika bukan admin.

### 7.3 Password Hashing

```python
password_hash = hashlib.sha256(password.encode('utf-8')).hexdigest()
```

### 7.4 Security Headers

- CORS enabled untuk semua origins (`*`)
- HTTPS enforced di production (Railway)

---

## 8. Configuration

### 8.1 Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `SECRET_KEY` | ✅ | JWT signing key |
| `MONGODB_URL` | ✅ | MongoDB Atlas connection string |
| `DBNAME` | ✅ | Database name |
| `PORT` | ❌ | Server port (default: 5001) |
| `FLASK_ENV` | ❌ | Environment (development/production) |

### 8.2 config.py

```python
class Config:
    SECRET_KEY = os.getenv('SECRET_KEY', 'default-secret')
    MONGODB_URL = os.getenv('MONGODB_URL')
    DBNAME = os.getenv('DBNAME', 'prism_db')
```

---

## 9. Deployment

### 9.1 Docker

**Build:**
```bash
docker build -t prism-web:latest .
```

**Run:**
```bash
docker run -d \
  -p 5001:5001 \
  -e SECRET_KEY=your-secret \
  -e MONGODB_URL=mongodb+srv://... \
  -e DBNAME=prism_db \
  prism-web:latest
```

### 9.2 Railway.app

1. Connect GitHub repository
2. Set environment variables
3. Deploy automatically

### 9.3 Health Check

```bash
curl http://localhost:5001/
# Should return 200 OK
```

---

## 10. Development Guide

### 10.1 Local Setup

```bash
# 1. Create virtual environment
python -m venv venv
source venv/bin/activate  # macOS/Linux
.\venv\Scripts\activate   # Windows

# 2. Install dependencies
pip install -r requirements.txt

# 3. Set environment variables
export SECRET_KEY=dev-secret
export MONGODB_URL=mongodb+srv://...
export DBNAME=prism_db

# 4. Run development server
python app.py
```

### 10.2 Code Style

- **Python:** PEP 8
- **JavaScript:** ES6+
- **HTML:** Jinja2 templates

### 10.3 Adding New Routes

1. Create blueprint di `app/routes/`
2. Register blueprint di `app/__init__.py`
3. Add authentication decorator jika diperlukan

```python
# app/routes/new_feature.py
from flask import Blueprint
from app.middleware.authenticate import token_required

new_feature_ = Blueprint('new_feature', __name__)

@new_feature_.route('/new-endpoint')
@token_required
def new_endpoint():
    return {"message": "Hello"}
```

### 10.4 Adding WebSocket Events

1. Create handler di `app/websockets/`
2. Register blueprint di `app/__init__.py`

```python
@socketio.on('new_event', namespace='/new_namespace')
def handle_new_event(data):
    emit('response', {'data': 'value'})
```

---

## 📄 License

© 2026 PRISM - Predictive Risk Intelligence for Sepsis Management

---

## 📞 Support

- **Repository:** [GitHub]
- **Documentation:** This file
- **Issues:** GitHub Issues
