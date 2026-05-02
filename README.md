# OpenClaw Agent Full Backup

Complete backup of your OpenClaw coding agent (CodeForge) for VPS migration.

## 📦 What's Included

| Directory | Contents |
|-----------|----------|
| `agent/workspace/` | SOUL.md, IDENTITY.md, USER.md, AGENTS.md, MEMORY.md, TOOLS.md + 29 daily memory logs |
| `agent/identity/` | Device keys, Telegram pairing, auth tokens (for reconnection) |
| `agent/config/` | OpenClaw config, cron jobs, MCP settings |
| `infra/` | Nginx configs, PM2 dump, SSL cert info |
| `projects/` | GitHub repo links + server commands reference |
| `scripts/` | Helper scripts |
| `restore.sh` | One-command restore script |

## 🚀 How to Restore on a New VPS

### Option 1: Automatic (restore.sh)
```bash
git clone https://github.com/bagyi600/openclaw-agent-backup.git
cd openclaw-agent-backup
chmod +x restore.sh
./restore.sh
```

### Option 2: Manual Step-by-Step

#### 1. Install Node.js
```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
apt-get install -y nodejs
```

#### 2. Install OpenClaw
```bash
npm install -g openclaw
```

#### 3. Restore Workspace Files
```bash
mkdir -p ~/.openclaw/workspace/memory
cp agent/workspace/*.md ~/.openclaw/workspace/
cp agent/workspace/memory/*.md ~/.openclaw/workspace/memory/
```

#### 4. Restore OpenClaw Identity (CRITICAL for Telegram reconnection)
```bash
mkdir -p ~/.openclaw/identity ~/.openclaw/credentials
cp agent/identity/* ~/.openclaw/identity/ 2>/dev/null
cp agent/identity/*.json ~/.openclaw/credentials/ 2>/dev/null
```

#### 5. Clone Project Repos
```bash
mkdir -p /var/www
cd /var/www

# E-Mall Platform
git clone https://github.com/speedx404mm-rgb/e-mall-platform.git

# HiImage AI Studio
git clone https://github.com/speedx404mm-rgb/hiimage-ai-studio.git
```

#### 6. Install Project Dependencies & Start Services
```bash
# Backend
cd /var/www/e-mall-platform/backend
npm install
npx prisma generate

# Frontend
cd /var/www/e-mall-platform/frontend
npm install
npm run build

# Start with PM2
pm2 start /var/www/e-mall-platform/backend/server.js --name e-mall-backend
cd /var/www/e-mall-platform/frontend && pm2 start npm --name e-mall-frontend -- start
pm2 save
```

#### 7. Set Up Nginx
```bash
cp infra/nginx/* /etc/nginx/sites-available/
# Update SSL cert paths in configs
certbot --nginx -d hiimage.online -d www.hiimage.online
certbot --nginx -d e-mall.shop -d www.e-mall.shop
/usr/sbin/nginx -s reload
```

#### 8. Set Up OpenClaw Gateway (Telegram)
```bash
openclaw gateway start
# The device identity from Step 4 should reconnect automatically
```

## 🔑 Important Notes

- **GitHub (speedx404mm-rgb)**: Token-based auth. Use PAT for cloning.
- **GitHub (bagyi600)**: Main account with 2FA (for backup repo).
- **Stability AI API Key**: In `backend/server.js` — get fresh key if expired.
- **Gemini API Key**: In `backend/server.js` — verify still active.
- **Domain SSL**: Certificates expire. Run certbot on new server.
- **Database**: SQLite file. Copy `backend/prisma/dev.db` from old server if you want to preserve data. NEW VPS = fresh DB.

## 📊 Quick Reference

| Service | Port | PM2 Name |
|---------|------|----------|
| Backend | 3001 | e-mall-backend |
| Frontend | 3003 | e-mall-frontend |
| Admin | 3004 | emall-admin |

## 💬 Need Help?

When the new VPS is ready and OpenClaw is running, message me on Telegram and I'll help you through any issues.

---

*Backup created: 2026-05-02*
*Agent: CodeForge 🔨*
