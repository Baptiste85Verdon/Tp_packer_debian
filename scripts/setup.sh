#!/bin/bash
set -euo pipefail

# Force sudo pour vagrant
export DEBIAN_FRONTEND=noninteractive

# Update + paquets (AVEC SUDO)
sudo apt-get update -qq
sudo apt-get upgrade -y -qq
sudo apt-get install -y curl git vim htop net-tools -qq

# Clé SSH Vagrant
mkdir -p /home/vagrant/.ssh
curl -fsSL https://raw.githubusercontent.com/hashicorp/vagrant/master/keys/vagrant.pub >> /home/vagrant/.ssh/authorized_keys
chmod 0700 /home/vagrant/.ssh
chmod 0600 /home/vagrant/.ssh/authorized_keys
chown -R vagrant:vagrant /home/vagrant/.ssh

# Sudo NOPASSWD
echo "vagrant ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/vagrant
sudo chmod 0440 /etc/sudoers.d/vagrant

# Nettoyage
sudo apt-get autoremove -y -qq
sudo apt-get autoclean -qq
sudo apt-get clean -qq
sudo rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
history -c
