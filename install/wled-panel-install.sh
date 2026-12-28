#!/usr/bin/env bash

# Copyright (c) 2026 Freeddoo
# Author: Freeddoo
# Source: https://github.com/MatWraps/WLED-Control-Panel

source /dev/stdin <<<"$FUNCTIONS_FILE_PATH"
color
verb_ip6
catch_errors
setting_up_container
network_check
update_os

NODE_VERSION="22" setup_nodejs
fetch_and_deploy_gh_release "wled-panel" "MatWraps/WLED-Control-Panel" "tarball"

msg_info "Installing WLED-Panel"
cd /opt/wled-panel
$STD npm ci --omit=dev
mkdir -p /var/lib/wled-panel
cat <<ENV >/etc/wled-panel.env
# After editing: systemctl restart wled-panel
# WLED_PANEL_PASSWORD=changeme
# WLED_PANEL_USER=admin
# WLED_SCAN_SUBNETS=192.168.1,192.168.20
# WLED_PANEL_AUTH_MODE=remote
ENV
chmod 600 /etc/wled-panel.env
msg_ok "Installed WLED-Panel"

msg_info "Creating Service"
cat <<UNIT >/etc/systemd/system/wled-panel.service
[Unit]
Description=WLED Control Panel
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/opt/wled-panel
Environment=NODE_ENV=production
Environment=PORT=8790
Environment=WLED_PANEL_DATA=/var/lib/wled-panel
EnvironmentFile=-/etc/wled-panel.env
ExecStart=/usr/bin/node server.js
Restart=on-failure
RestartSec=5

[Install]
WantedBy=multi-user.target
UNIT
systemctl enable -q --now wled-panel
msg_ok "Created Service"

motd_ssh
customize
cleanup_lxc
