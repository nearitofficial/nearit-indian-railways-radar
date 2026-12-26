#!/usr/bin/env bash
# ==============================================================================
# NEARIT (nearit.in) - 1-Click Automated VPS Setup Script
# Works on: Ubuntu 20.04 / 22.04 / 24.04 LTS or Debian 11 / 12
# ==============================================================================

set -e

DOMAIN="nearit.in"
APP_DIR="/var/www/nearit"

echo "=========================================================="
echo "🚀 Setting up NEARIT (Near Indian Track) on $DOMAIN"
echo "=========================================================="

# 1. Update OS Packages
echo "📦 Updating apt packages..."
apt-get update -y && apt-get upgrade -y
apt-get install -y python3 python3-pip nginx certbot python3-certbot-nginx git curl ufw

# 2. Setup Web Directory
echo "📁 Setting up application directory at $APP_DIR..."
mkdir -p "$APP_DIR"

# Copy repository files to /var/www/nearit if run from inside repo
if [ -f "server.py" ]; then
    cp -r ./* "$APP_DIR/"
fi

chown -R www-data:www-data "$APP_DIR"
chmod -R 755 "$APP_DIR"

# 3. Setup Systemd Service
echo "⚙️ Configuring systemd service..."
cp "$APP_DIR/deploy/nearit.service" /etc/systemd/system/nearit.service
systemctl daemon-reload
systemctl enable nearit
systemctl restart nearit

# 4. Setup Nginx
echo "🌐 Configuring Nginx reverse proxy..."
cp "$APP_DIR/deploy/nginx.conf" /etc/nginx/sites-available/nearit.in
ln -sf /etc/nginx/sites-available/nearit.in /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

# Test Nginx syntax
nginx -t
systemctl restart nginx

# 5. Configure Firewall
echo "🛡️ Configuring UFW firewall..."
ufw allow 'Nginx Full'
ufw allow 'OpenSSH'
ufw --force enable

# 6. Obtain Free Let's Encrypt SSL
echo "🔒 Requesting SSL Certificate for $DOMAIN and www.$DOMAIN..."
echo "Note: Make sure your Domain DNS (A record) points to this VPS IP before running this step."
certbot --nginx -d nearit.in -d www.nearit.in --non-interactive --agree-tos -m admin@nearit.in --redirect || {
    echo "⚠️ Certbot SSL automatic issuance paused. Please ensure DNS A-records are propagated and run: certbot --nginx -d nearit.in"
}

systemctl restart nginx
systemctl status nearit --no-pager

echo "=========================================================="
echo "✅ NEARIT is now LIVE at https://$DOMAIN !"
echo "=========================================================="
