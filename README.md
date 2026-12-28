# WLED Control Panel - Proxmox LXC

Unofficial Proxmox VE helper script for [WLED Control Panel](https://github.com/MatWraps/WLED-Control-Panel) by MatWraps.
Not affiliated with community-scripts or the WLED project.

## Install

Run on the Proxmox host, as root:

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/freeddoo/WLED-Control-Panel-Proxmox/main/ct/wled-panel.sh)"
```

Defaults: Debian 13, 1 CPU, 512 MB RAM, 4 GB disk, unprivileged.
Web UI: `http://<container-ip>:8790`

## Update

Type `update` in the container console. Take a Proxmox snapshot or backup first.

## Configuration

- Options: `/etc/wled-panel.env` (then `systemctl restart wled-panel`)
- Data: `/var/lib/wled-panel`

## Credits

Built on [community-scripts](https://github.com/community-scripts/ProxmoxVE), originally created by tteck.

## Disclaimer

This script is provided "as is", without warranty of any kind. Use it at your own risk.
The author is not responsible for any damage, data loss, downtime or security issue
resulting from its use. Review the script before running it, and back up your
Proxmox host and containers first.

Written with help from Claude (Anthropic).
