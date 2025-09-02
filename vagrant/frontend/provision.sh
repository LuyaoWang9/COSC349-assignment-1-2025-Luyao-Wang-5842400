#!/usr/bin/env bash
set -e
sudo apt-get update
sudo apt-get install -y python3 python3-pip
pip3 install -r /vagrant/frontend/requirements.txt

# systemd service for frontend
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
