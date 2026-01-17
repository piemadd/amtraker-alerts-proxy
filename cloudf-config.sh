#cloud-config
packages:
  - git
  - bun
runcmd:
  - git clone https://github.com/piemadd/amtraker-alerts-proxy /home/linuxuser/amtraker-alerts-proxy
  - cd /piemadd/amtraker-alerts-proxy
  - ./home/linuxuser/amtraker-alerts-proxy/start.sh
  # Note: Commands run by cloud-init during the final stage may not keep the application running as a background service
  # Consider using systemd services for long-running applications