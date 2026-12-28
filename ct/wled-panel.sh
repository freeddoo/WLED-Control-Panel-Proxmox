#!/usr/bin/env bash
# Thanks: tteck
export COMMUNITY_SCRIPTS_URL="${COMMUNITY_SCRIPTS_URL:-https://raw.githubusercontent.com/freeddoo/WLED-Control-Panel-Proxmox/main}"
_cs_boot="${COMMUNITY_SCRIPTS_CORE_DIR:-$(dirname "${BASH_SOURCE[0]}")/../../core}/core/build.func"
source "$_cs_boot" 2>/dev/null || source <(curl -fsSL "${COMMUNITY_SCRIPTS_CORE_URL:-https://raw.githubusercontent.com/community-scripts/core/main}/core/build.func")
# Copyright (c) 2026 Freeddoo
# Author: Freeddoo
# Source: https://github.com/MatWraps/WLED-Control-Panel

APP="WLED-Panel"
var_tags="${var_tags:-lighting;wled}"
var_cpu="${var_cpu:-1}"
var_ram="${var_ram:-512}"
var_disk="${var_disk:-4}"
var_os="${var_os:-debian}"
var_version="${var_version:-13}"
var_unprivileged="${var_unprivileged:-1}"

header_info "$APP"
variables
color
catch_errors

function update_script() {
  header_info
  check_container_storage
  check_container_resources

  if [[ ! -d /opt/wled-panel ]]; then
    msg_error "No ${APP} Installation Found!"
    exit
  fi

  if check_for_gh_release "wled-panel" "MatWraps/WLED-Control-Panel"; then
    msg_info "Stopping Service"
    systemctl stop wled-panel
    msg_ok "Stopped Service"

    # Settings live in /var/lib/wled-panel, so a clean install keeps them
    CLEAN_INSTALL=1 fetch_and_deploy_gh_release "wled-panel" "MatWraps/WLED-Control-Panel" "tarball"

    msg_info "Installing Dependencies"
    cd /opt/wled-panel
    $STD npm ci --omit=dev
    msg_ok "Installed Dependencies"

    msg_info "Starting Service"
    systemctl start wled-panel
    msg_ok "Started Service"
    msg_ok "Updated successfully!"
  fi
  exit
}

start
build_container
description
TAG_LIST=$(pct config "$CTID" | awk '/^tags:/{print $2}' | tr ';' '\n' | grep -vx community-script | paste -sd';' -)
pct set "$CTID" --tags "$TAG_LIST"

msg_ok "Completed successfully!\n"
echo -e "${CREATING}${GN}${APP} setup has been successfully initialized!${CL}"
echo -e "${INFO}${YW}Access it using the following URL:${CL}"
echo -e "${GATEWAY}${BGN}http://${IP}:8790${CL}"
