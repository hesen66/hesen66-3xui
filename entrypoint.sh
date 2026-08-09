#!/bin/bash

# ========================================
# 3X-UI Railway Entrypoint
# ========================================

set -e

# Default values
PANEL_PORT=${PANEL_PORT:-54321}
XUI_USER=${XUI_USER:-admin}
XUI_PASSWORD=${XUI_PASSWORD:-$(openssl rand -hex 8)}

echo "=========================================="
echo "  3X-UI Panel - Railway Deployment"
echo "=========================================="
echo "  Port:     $PANEL_PORT"
echo "  Username: $XUI_USER"
echo "=========================================="

# Set the panel credentials in x-ui config
x-ui setting -username "$XUI_USER" -password "$XUI_PASSWORD" 2>/dev/null || true

# Start x-ui on the specified port
x-ui port "$PANEL_PORT" 2>/dev/null || true

# Run x-ui in foreground
exec x-ui run
