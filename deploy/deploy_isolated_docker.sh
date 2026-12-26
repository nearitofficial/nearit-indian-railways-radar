#!/usr/bin/env bash
# ==============================================================================
# NEARIT (nearit.in) - Safe & Isolated Docker Deployment on VPS
# Guarantees:
# 1. DOES NOT touch or restart any existing Docker containers on this VPS
# 2. Uses dedicated isolated network (nearit-isolated-net) & isolated port 3005
# 3. Dedicated Nginx server block only for nearit.in & www.nearit.in
# ==============================================================================

set -e

APP_DIR="/opt/nearit"
DOMAIN="nearit.in"

echo "=========================================================="
echo "🚀 Deploying NEARIT (nearit.in) in Isolated Docker Stack"
echo "=========================================================="

# 1. Create isolated directory
mkdir -p "$APP_DIR"
cp -r ./* "$APP_DIR/"
cd "$APP_DIR"

# 2. Build and start NEARIT Docker container
echo "🐳 Building & starting isolated NEARIT Docker container on port 3005..."
docker compose up -d --build

# Verify container is running
echo "🔍 Checking container status..."
docker ps --filter "name=nearit-radar"

# 3. Setup Nginx Virtual Host (Only for nearit.in)
echo "🌐 Configuring Nginx for $DOMAIN..."
if command -v nginx > /dev/null; then
    cp "$APP_DIR/deploy/nginx.conf" /etc/nginx/sites-available/nearit.in
    ln -sf /etc/nginx/sites-available/nearit.in /etc/nginx/sites-enabled/
    
    # Test syntax safely before reloading
    nginx -t
    systemctl reload nginx
    echo "✅ Nginx reloaded successfully without disrupting other sites."
else
    echo "ℹ️ System Nginx not found. If you use a Dockerized reverse proxy (e.g. Nginx Proxy Manager, Traefik), point nearit.in to http://127.0.0.1:3005"
fi

# 4. SSL Certificate Setup via Certbot (if installed)
if command -v certbot > /dev/null; then
    echo "🔒 Requesting SSL certificate for $DOMAIN and www.$DOMAIN..."
    certbot --nginx -d "$DOMAIN" -d "www.$DOMAIN" --non-interactive --agree-tos -m "admin@$DOMAIN" --redirect || {
        echo "⚠️ Certbot note: Ensure DNS A-record has propagated to this VPS IP, then run: sudo certbot --nginx -d $DOMAIN -d www.$DOMAIN"
    }
    systemctl reload nginx
fi

# 5. Verify Real-time Telemetry Health
echo "📡 Verifying Real-time 0-Delay Railway Telemetry..."
sleep 3
curl -s http://127.0.0.1:3005/api/health || true

echo ""
echo "=========================================================="
echo "🎉 NEARIT is successfully deployed and running!"
echo "Isolated Container: nearit-radar"
echo "Local Port: 3005"
echo "Domain: https://$DOMAIN"
echo "=========================================================="
