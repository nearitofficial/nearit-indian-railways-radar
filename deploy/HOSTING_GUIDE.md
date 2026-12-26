# NEARIT (nearit.in) - VPS Hosting & Deployment Guide

This guide explains how to deploy **NEARIT - Near Indian Track** on any Linux VPS (Hostinger, DigitalOcean, Hetzner, AWS, Linode) with SSL HTTPS for domain **`nearit.in`**.

---

## 1. Domain DNS Setup (Hostinger / Cloudflare / GoDaddy)
Before running the setup on your VPS, configure your Domain's DNS records:

| Type | Name / Host | Value / Target | TTL |
|---|---|---|---|
| **A** | `@` (or `nearit.in`) | `YOUR_VPS_PUBLIC_IP` | 300 / Auto |
| **A** | `www` | `YOUR_VPS_PUBLIC_IP` | 300 / Auto |

*Note: Allow 5-15 minutes for DNS propagation.*

---

## 2. 1-Minute Automated Setup on VPS

1. **Connect to your VPS via SSH:**
   ```bash
   ssh root@YOUR_VPS_PUBLIC_IP
   ```

2. **Upload or Clone your project to VPS:**
   ```bash
   mkdir -p /var/www/nearit
   cd /var/www/nearit
   # Clone git repo or upload files via SFTP/scp:
   # git clone <your-repo-url> .
   ```

3. **Run the 1-Click Setup Script:**
   ```bash
   chmod +x deploy/vps_setup.sh
   sudo ./deploy/vps_setup.sh
   ```

The script will automatically:
- Install Python 3, Nginx, Certbot SSL, and UFW firewall.
- Configure systemd service `nearit.service` (auto-starts on VPS reboot).
- Issue a free Let's Encrypt SSL certificate for `nearit.in` and `www.nearit.in`.
- Set up HTTP to HTTPS redirection and gzip compression.

---

## 3. Useful Commands on VPS

* **Check Service Status:**
  ```bash
  systemctl status nearit
  ```
* **View Live Service Logs:**
  ```bash
  journalctl -u nearit -f
  ```
* **Restart NEARIT Server:**
  ```bash
  systemctl restart nearit
  ```
* **Reload Nginx:**
  ```bash
  nginx -t && systemctl reload nginx
  ```

---

## 4. Alternative: Docker Deployment
If you prefer running via Docker and Docker Compose:
```bash
docker compose up -d --build
```
The service will start on port `3000`.
