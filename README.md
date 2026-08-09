# 3X-UI Railway Deployment

## Quick Start

1. Fork this repo
2. Connect to Railway
3. Set environment variables
4. Deploy!

## Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `PANEL_PORT` | `54321` | Panel port |
| `XUI_USER` | `admin` | Panel username |
| `XUI_PASSWORD` | (random) | Panel password |

## Deploy to Railway

1. Go to [railway.app](https://railway.app)
2. Login with GitHub
3. Click "New Project" > "Deploy from GitHub Repo"
4. Select this repo
5. Go to "Variables" tab and set:
   - `XUI_USER` = your username
   - `XUI_PASSWORD` = your strong password
   - `PANEL_PORT` = 54321
6. Go to "Settings" > "Networking" > "Generate Domain"
7. Your panel is ready!

## Login

After deployment, login with:
- **URL**: Your Railway domain
- **Username**: Value of `XUI_USER`
- **Password**: Value of `XUI_PASSWORD`

## Create Your First Connection

1. Go to "Inbounds" > "Add Inbound"
2. Select:
   - Protocol: `vless`
   - Security: `reality`
   - Fingerprint: `chrome`
3. Go to "Clients" > "Add Client"
4. Copy the link and import to V2rayNG / Nekobox

## Monthly Renewal

Railway gives $5 free credit per month. To keep your panel running:

**Option 1:** Delete and redeploy every 30 days
**Option 2:** Use multiple GitHub accounts
**Option 3:** Switch to Oracle Cloud (free VPS)

## Security Tips

- Use a strong password
- Change the panel path from `/`
- Use VLESS + Reality protocol
- Monitor connected users regularly
- Take backups frequently
