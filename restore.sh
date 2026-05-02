#!/bin/bash
# ════════════════════════════════════════════════════════════
# OpenClaw Agent Restore Script
# Run this on your NEW VPS to restore everything
# ════════════════════════════════════════════════════════════

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "🔧 Restoring from: $SCRIPT_DIR"
echo ""

# ── Step 1: Install Node.js ──
echo "📦 Step 1: Installing Node.js..."
if ! command -v node &>/dev/null; then
  curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
  apt-get install -y nodejs
fi
echo "  Node: $(node -v)"
echo ""

# ── Step 2: Install OpenClaw ──
echo "📦 Step 2: Installing OpenClaw..."
if ! command -v openclaw &>/dev/null; then
  npm install -g openclaw
fi
echo "  OpenClaw: $(openclaw --version 2>/dev/null || echo 'OK')"
echo ""

# ── Step 3: Restore Workspace ──
echo "📂 Step 3: Restoring workspace..."
WORKSPACE_DIR="$HOME/.openclaw/workspace"
mkdir -p "$WORKSPACE_DIR/memory"

cp "$SCRIPT_DIR/agent/workspace/"*.md "$WORKSPACE_DIR/" 2>/dev/null || true
cp "$SCRIPT_DIR/agent/workspace/memory/"*.md "$WORKSPACE_DIR/memory/" 2>/dev/null || true

echo "  ✅ Workspace files restored"
echo ""

# ── Step 4: Restore PM2 processes ──
echo "⚙️ Step 4: Restoring PM2..."
if command -v pm2 &>/dev/null && [ -f "$SCRIPT_DIR/infra/dump.pm2" ]; then
  pm2 resurrect "$SCRIPT_DIR/infra/dump.pm2" 2>/dev/null || echo "  ⚠️ PM2 restore skipped (run manually)"
else
  echo "  ⚠️ PM2 dump not found or pm2 not installed"
fi
echo ""

# ── Step 5: Clone project repos ──
echo "📁 Step 5: Cloning project repos..."
echo "  Run these commands manually (need GitHub token):"
echo "    cd /var/www"
echo '    git clone https://github.com/speedx404mm-rgb/e-mall-platform.git'
echo '    git clone https://github.com/speedx404mm-rgb/hiimage-ai-studio.git'
echo ""

# ── Step 6: Restore Nginx ──
echo "🌐 Step 6: Restoring Nginx configs..."
echo "  Copy from: $SCRIPT_DIR/infra/nginx/"
echo "  To: /etc/nginx/sites-available/"
echo "  Then: /usr/sbin/nginx -s reload"
echo ""

# ── Step 7: Install backend dependencies ──
echo "🔄 Step 7: Install project dependencies..."
echo "  cd /var/www/e-mall-platform/backend && npm install && npx prisma generate"
echo "  cd /var/www/e-mall-platform/frontend && npm install && npm run build"
echo ""

# ── Step 8: Start services ──
echo "🚀 Step 8: Start services..."
echo "  pm2 start /var/www/e-mall-platform/backend/server.js --name e-mall-backend"
echo "  cd /var/www/e-mall-platform/frontend && pm2 start npm --name e-mall-frontend -- start"
echo "  pm2 save"
echo ""

echo "═══════════════════════════════════════════════════════════════"
echo "✅ Restore script complete!"
echo ""
echo "Next: Read README.md for full instructions"
echo "═══════════════════════════════════════════════════════════════"
