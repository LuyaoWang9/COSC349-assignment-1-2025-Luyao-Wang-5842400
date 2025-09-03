#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -y
sudo apt-get install -y mysql-server

# Allow remote access (important for other VMs)
# Allow remote access
sudo sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mysql.conf.d/mysqld.cnf
sudo systemctl restart mysql


# Load initial schema & data
sudo mysql < /vagrant/db/init.sql

