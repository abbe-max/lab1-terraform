#!/bin/bash
apt-get update
apt-get install -y ufw fail2ban unattended-upgrades auditd

ufw default deny incoming
ufw default allow outgoing
ufw allow ssh
ufw --force enable

dpkg-reconfigure -plow unattended-upgrades

sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config

systemctl restart ssh || systemctl restart sshd

echo "Startup script completed at $(date)" > /var/log/startup-complete.log