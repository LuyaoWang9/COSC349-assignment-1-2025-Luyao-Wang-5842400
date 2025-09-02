#!/usr/bin/env bash
set -e
sudo apt-get update
sudo apt-get install -y mysql-server

sudo systemctl enable mysql
sudo systemctl start mysql

# allow remote connections
sudo sed -i "s/^bind-address.*/bind-address = 0.0.0.0/" /etc/mysql/mysql.conf.d/mysqld.cnf
sudo systemctl restart mysql

# run init.sql
sudo mysql < /vagrant/db/init.sql
