#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y
sudo apt-get install -y python3 python3-pip
pip3 install -r /vagrant/frontend/requirements.txt

# Run app with systemd
cat <<SERVICE | sudo tee /etc/systemd/system/frontend.service
[Unit]
Description=Frontend Flask App
After=network.target

[Service]
ExecStart=/usr/bin/python3 /vagrant/frontend/app.py
WorkingDirectory=/vagrant/frontend
Restart=always
User=vagrant

[Install]
WantedBy=multi-user.target
SERVICE

sudo systemctl daemon-reload
sudo systemctl enable frontend
sudo systemctl start frontend

