#!/bin/bash
# Zabbix 8.0 + PostgreSQL + Apache (Ubuntu 26.04)
wget https://repo.zabbix.com/zabbix/8.0/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_8.0+ubuntu26.04_all.deb
sudo dpkg -i zabbix-release_latest_8.0+ubuntu26.04_all.deb
sudo apt update
sudo apt install -y zabbix-server-pgsql zabbix-frontend-php php-pgsql zabbix-apache-conf zabbix-sql-scripts zabbix-agent postgresql

sudo -u postgres createuser --pwprompt <user>
sudo -u postgres createdb -O <user> zabbix
zcat /usr/share/zabbix/sql-scripts/postgresql/server.sql.gz | sudo -u <user> psql zabbix
# /etc/zabbix/zabbix_server.conf : DBUser=<user>, DBPassword=<password>

sudo a2enmod proxy_fcgi setenvif
sudo a2enconf php8.5-fpm
sudo systemctl restart zabbix-server zabbix-agent apache2 php8.5-fpm
sudo systemctl enable zabbix-server zabbix-agent apache2 php8.5-fpm
