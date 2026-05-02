# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

---

## 🖥️ Server Details

| Item | Value |
|------|-------|
| **Host** | srv1458836 |
| **OS** | Linux 6.8.0-90-generic (x64) |
| **Node** | v22.22.1 |
| **Shell** | bash |

---

## 🌐 HiImage Project

### Paths
| Purpose | Path |
|---------|------|
| AI Backend | `/var/www/ai-backend/server.js` |
| Frontend | `/var/www/html/hiimage.online/index.html` |
| Database | `/var/www/ai-backend/database.sqlite` |
| Images | `/var/www/html/hiimage.online/generated_images/` |
| Nginx config | `/etc/nginx/sites-available/hiimage.online` |

### Commands
| Task | Command |
|------|---------|
| Restart AI backend | `pm2 restart ai-backend` |
| Restart E-Mall backend | `pm2 restart e-mall-backend` |
| Restart E-Mall frontend | `pm2 restart e-mall-frontend` |
| View logs | `pm2 logs ai-backend` or `pm2 logs e-mall-backend` |
| Check status | `pm2 status` |
| Reload nginx | `/usr/sbin/nginx -s reload` |

### Database Queries
```bash
# Check users
sqlite3 /var/www/ai-backend/database.sqlite "SELECT id, email, username, credits, is_premium FROM users"

# Add credits
sqlite3 /var/www/ai-backend/database.sqlite "UPDATE users SET credits = 999999 WHERE email = 'demo@mail.com'"

# Check images
sqlite3 /var/www/ai-backend/database.sqlite "SELECT COUNT(*) FROM images"
```

---

## 🔑 API Keys

| Service | Key | Notes |
|---------|-----|-------|
| Stability AI | `sk-c2bNx5TpSrJMdI9UwY1C2yYOxUzcFTYq6PrCePFuzmCFPcAQ` | Image generation (new) |
| Stability AI (old) | `sk-2FUGbB85Vre4fJlTvBVq3f5kyksPVPByfv0ukW0XUp6qdlNw` | Backup/legacy |
| Google Gemini | `AIzaSyA36-ZSv-l4PtlQ9L208TqM6MHIT5Iut4E` | Web search, image analysis, content creation (UPDATED 2026-04-26 — works with gemini-2.5-flash/pro) |
| OpenRouter | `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` | Not currently used |

---

## 👤 Accounts

| Account | Email | Password | Notes |
|---------|-------|----------|-------|
| Demo | demo@mail.com | 123123 | Premium, unlimited credits |

---

## 🌐 E-Mall Platform

### Paths
| Purpose | Path |
|---------|------|
| Frontend Next.js | `/var/www/html/nextjs-emall/` |
| Nginx config | `/etc/nginx/sites-available/e-mall.shop` |
| API client | `/var/www/html/nextjs-emall/lib/api.ts` |
| User store | `/var/www/html/nextjs-emall/store/useUserStore.ts` |

### Port Map
| Service | Port | PM2 Name |
|---------|------|----------|
| Express Backend | 3001 | `e-mall-backend` |
| Next.js Frontend | 3003 | `e-mall-frontend` |

### Test User
| Field | Value |
|-------|-------|
| Phone | `+15551234567` |
| Password | `123123` |
| Balance | 2668.48 PEN |

---

## 🔧 Common Tasks

### Update Frontend
```bash
# Edit file
nano /var/www/html/hiimage.online/index.html

# No build step - changes are live immediately
```

### Update Backend
```bash
# Edit file
nano /var/www/ai-backend/server.js

# Restart to apply
pm2 restart ai-backend
```

### Check SSL
```bash
certbot certificates
# Expires: 2026-06-30
```

---

## 📊 Status Endpoints

| Endpoint | Purpose |
|----------|---------|
| `/api/health` | Backend health check |
| `/api/user` | Current user info |
| `/api/templates` | Prompt templates |

---

_Keep this file updated as you discover new tools and configurations._