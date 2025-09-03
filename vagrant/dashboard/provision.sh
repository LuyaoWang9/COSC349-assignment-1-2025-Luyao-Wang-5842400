#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y
sudo apt-get install -y python3 python3-pip
pip3 install -r /vagrant/dashboard/requirements.txt

# Run app with systemd
cat <<SERVICE | sudo tee /etc/systemd/system/dashboard.service
[Unit]
Description=Dashboard Flask App
After=network.target

[Service]
ExecStart=/usr/bin/python3 /vagrant/dashboard/dashboard.py
WorkingDirectory=/vagrant/dashboard
Restart=always
User=vagrant

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable dashboard
sudo systemctl start dashboard

