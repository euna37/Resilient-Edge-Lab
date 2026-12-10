# 09. NMS 설정

장비 Syslog를 NMS로 모으고, Zabbix가 SNMP로 R1·R2·SW1 상태와 BGP 이웃 상태를 감시하게 구성

NMS (/etc/rsyslog.conf)

```
module(load="imudp")
input(type="imudp" port="514")
```

NMS (netplan, ens37 = 패키지 설치용 VMware NAT)

```
ens33: 192.168.10.20/24, default via 192.168.10.254 metric 200
ens37: 192.168.11.20/24, default via 192.168.11.2
```

NMS (Zabbix 설치)

```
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
```

Zabbix 호스트 (SNMP v2, 그룹 Network)

| 호스트 | IP | 템플릿 |
|---|---|---|
| R1 | 192.168.10.252 | Cisco IOS by SNMP |
| R2 | 192.168.10.253 | Cisco IOS by SNMP |
| SW1 | 192.168.10.250 | Cisco IOS by SNMP |

Zabbix BGP 감시 (R1)

| 항목 | 값 |
|---|---|
| Item key | bgp.state[10.1.1.1] |
| OID | 1.3.6.1.2.1.15.3.1.2.10.1.1.1 |
| Interval | 10s |
| Trigger | last(/R1/bgp.state[10.1.1.1])<>6 (High) |
