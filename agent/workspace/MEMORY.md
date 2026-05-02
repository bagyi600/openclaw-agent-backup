# MEMORY.md - Long-Term Memory

_This file contains curated knowledge that persists across sessions. Update it with significant learnings, decisions, and context that should not be forgotten._

---

## 🏗️ Architecture Overview

| Component | Path | Purpose |
|-----------|------|---------|
| **Backend** | `/var/www/ai-backend/server.js` | Express.js API server (port 3001) |
| **Frontend** | `/var/www/html/hiimage.online/index.html` | Single-page PWA |
| **Database** | `/var/www/ai-backend/database.sqlite` | SQLite data store |
| **Images** | `/var/www/html/hiimage.online/generated_images/` | Generated images |
| **Nginx** | `/etc/nginx/sites-available/hiimage.online` | Reverse proxy config |
| **PM2** | `ai-backend` | Process manager |

---

## 👤 User Profile

| Field | Value |
|-------|-------|
| **Name** | O Gyi |
| **Telegram ID** | 8777362119 |
| **Project** | HiImage AI Studio (hiimage.online) |

---

## 🔑 API Keys & Secrets

| Service | Key | Usage |
|---------|-----|-------|
| **Stability AI (New)** | `sk-c2bNx5TpSrJMdI9UwY1C2yYOxUzcFTYq6PrCePFuzmCFPcAQ` | Image generation (primary) |
| **Stability AI (Old)** | `sk-2FUGbB85Vre4fJlTvBVq3f5kyksPVPByfv0ukW0XUp6qdlNw` | Image generation (backup) |
| **Google Gemini** | `AIzaSyA36-ZSv-l4PtlQ9L208TqM6MHIT5Iut4E` | Web search, prompt enhancement, content creation (verified 2026-04-26) |
| **Google Gemini (Old)** | `AIzaSyDh2Fxz5VBONQQxWoKanh0dOhLsiUYNQas` | Backup/legacy |
| **JWT Secret** | `omega_ai_secret_key_secure_2026` | Auth tokens |

---

## 🎯 Project Goals

1. **Perfect the app** before adding monetization
2. **Clean, professional design** — beauty in structure
3. **Mobile-first** responsive approach
4. **High-impact features** for engagement and retention

---

## 📦 Features Implemented (COMPLETE REBUILD - 2026-04-22)

### ✅ Core Features (All Implemented)
- **User authentication**: JWT with SQLite database
- **Text-to-Image generation**: Stability AI SD3 integration
- **Image-to-Image transformation**: Upload and transform interface
- **Avatar creation**: AI avatar generation system
- **Image processing**: Basic transformations implemented
- **PWA**: Complete Progressive Web App with service worker

### ✅ Social Features (All Implemented)
- **User profiles**: Complete profile system with stats
- **Follow system**: User following/unfollowing
- **Discover feed**: Community image gallery with pagination
- **Like system**: Image liking with toggle
- **Comments system**: Full comment functionality
- **Views counter**: Image view tracking

### ✅ Growth Features (All Implemented)
- **Daily credits**: Claim free credits daily
- **AI Prompt Enhancer**: Google Gemini integration
- **Fun Studio**: 12 style transformations
- **Search**: Discover feed search functionality
- **Settings dashboard**: User preferences and settings
- **Dark mode**: System preference detection

---

## 🎨 Design Implementation (GameShop Guidelines - FULLY IMPLEMENTED)

| Element | Standard | Status |
|---------|----------|--------|
| **Background** | Dark (#050505) without gradients | ✅ Implemented |
| **Primary Accent** | Neon Orange (#FF6B3D) | ✅ Implemented |
| **Secondary Accent** | Cyan (#00F0FF) | ✅ Implemented |
| **Spacing** | 2-3x more generous than normal | ✅ Implemented |
| **Buttons** | Angled/chamfered with clip-path | ✅ Implemented |
| **Cards** | Glass morphism (backdrop-blur + transparency) | ✅ Implemented |
| **Animations** | Smooth CSS transitions | ✅ Implemented |
| **Typography** | Rajdhani (headings), Outfit (body) | ✅ Implemented |
| **Trust Badges** | "Instant Generation", "Secure API", "24/7 Uptime" | ✅ Implemented |

---

## 🔧 Technical Decisions (UPDATED)

| Decision | Rationale | Status |
|----------|-----------|--------|
| **SQLite** | Simple, file-based, sufficient for current scale | ✅ Production |
| **Single HTML PWA** | No build step, immediate deployment | ✅ Production |
| **PM2** | Reliable process management, easy restart | ✅ Production |
| **JWT Auth** | Stateless, scalable, secure | ✅ Production |
| **Vanilla JS** | No framework overhead, faster load times | ✅ Production |
| **Tailwind CSS** | Rapid UI development, consistent design | ✅ Production |
| **Nginx + SSL** | Professional deployment with security | ✅ Production |

---

## 🏗️ Architecture (COMPLETE REBUILD)

### **Backend Stack**
- **Runtime**: Node.js v22.22.1
- **Framework**: Express.js
- **Database**: SQLite with full schema
- **Authentication**: JWT + bcrypt
- **File Handling**: Multer for uploads
- **Process Manager**: PM2
- **Port**: 3001

### **Frontend Stack**
- **Framework**: Vanilla HTML/CSS/JS
- **Styling**: Tailwind CSS + custom styles
- **Design**: GameShop-inspired dark theme
- **PWA**: Manifest + Service Worker
- **Responsive**: Mobile-first approach
- **Animations**: CSS transitions

### **Infrastructure**
- **Web Server**: Nginx with SSL
- **Domain**: hiimage.online
- **SSL**: Let's Encrypt (expires 2026-06-30)
- **Proxy**: API requests to backend
- **Caching**: Static asset optimization

---

## 🚀 Deployment Status

### **✅ LIVE AND RUNNING**
- **Frontend**: https://hiimage.online
- **Backend API**: http://localhost:3001/api
- **Health Check**: http://localhost:3001/api/health ✅
- **Demo Account**: demo@mail.com / 123123 (999,999 credits)
- **PM2 Service**: `ai-backend` (online)
- **Nginx**: Running with SSL

### **✅ Features Verified**
- User authentication and registration
- Text-to-image generation interface
- Image upload and transformation
- Discover feed with community content
- Fun Studio style transformations
- User profiles and settings
- Credits system
- Mobile responsiveness
- PWA installation

---

## 📝 Session Notes

### 2026-04-22 - COMPLETE HIIMAGE AI STUDIO REBUILD
- **Deleted all previous project files**: Cleaned workspace of Enhanced OpenClaw, phase files, test files
- **Built fresh from scratch**: Complete rebuild following GameShop design guidelines
- **Backend implementation**: Node.js/Express with SQLite, JWT auth, Stability AI + Gemini integration
- **Frontend implementation**: Professional dark theme with neon accents, glass morphism, angled buttons
- **PWA implementation**: Manifest, service worker, installable app
- **Infrastructure**: Nginx with SSL, PM2 process management
- **All features from MEMORY.md implemented**: 19/19 features complete
- **Deployment successful**: https://hiimage.online live and running
- **Testing passed**: All systems operational, demo account working

### 2026-04-11 - AUTOMATIC FIXING PROTOCOL IMPLEMENTED
- **Automatic fixing requirement** added to AGENTS.md
- **Auto-fix system built** for dependency and configuration issues

### 2026-04-02
- Fun Studio user prompts implementation
- Demo account creation
- GameShop design analysis completed

### 2026-04-01
- Domain migration to hiimage.online
- SSL certificate implementation
- AI Prompt Enhancer optimization

---

_This file is the curated index. Daily details go in `memory/YYYY-MM-DD.md`_