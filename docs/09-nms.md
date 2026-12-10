# 09. NMS 설정

장비 로그를 Syslog로 NMS에 모으고, Zabbix가 SNMP로 R1·R2·SW1 상태와 두 회선의 BGP 상태를 감시하게 구성

NMS IP (/etc/netplan/00-installer-config.yaml)

```
network:
  ethernets:
    ens33:
      match:
        macaddress: 00:0c:29:15:f9:c0
      set-name: ens33
      addresses: [192.168.10.20/24]
      routes:
        - to: default
          via: 192.168.10.254
          metric: 200
    ens37:
      addresses: [192.168.11.20/24]
      routes:
        - to: default
          via: 192.168.11.2
      nameservers:
        addresses: [192.168.11.2, 8.8.8.8]
  version: 2
```

Syslog (/etc/rsyslog.conf)

```
module(load="imudp")
input(type="imudp" port="514")
```

Zabbix 설치

```
wget https://repo.zabbix.com/zabbix/8.0/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_8.0+ubuntu26.04_all.deb
dpkg -i zabbix-release_latest_8.0+ubuntu26.04_all.deb
apt update
apt install -y zabbix-server-pgsql zabbix-frontend-php php-pgsql zabbix-apache-conf zabbix-sql-scripts zabbix-agent postgresql

sudo -u postgres psql -c "CREATE USER <user> PASSWORD '<password>';"
sudo -u postgres createdb -O <user> zabbix
zcat /usr/share/zabbix/sql-scripts/postgresql/server.sql.gz | psql -h localhost -U <user> zabbix

a2enmod proxy_fcgi setenvif
a2enconf php8.5-fpm
systemctl restart zabbix-server zabbix-agent apache2 php8.5-fpm
systemctl enable zabbix-server zabbix-agent apache2 php8.5-fpm
```

Zabbix 서버 (/etc/zabbix/zabbix_server.conf)

```
DBUser=<user>
DBPassword=<password>
```

Zabbix 호스트

| 호스트 | SNMP 인터페이스 | 템플릿 | 그룹 |
|---|---|---|---|
| R1 | 192.168.10.252:161 (v2) | Cisco IOS by SNMP | Network |
| R2 | 192.168.10.253:161 (v2) | Cisco IOS by SNMP | Network |
| SW1 | 192.168.10.250:161 (v2) | Cisco IOS by SNMP | Network |

Zabbix BGP 감시 (10s, 6 = Established)

| 호스트 | Item key | OID | Trigger (High) |
|---|---|---|---|
| R1 | bgp.state[10.1.1.1] | 1.3.6.1.2.1.15.3.1.2.10.1.1.1 | last(/R1/bgp.state[10.1.1.1])<>6 |
| R2 | bgp.state[10.2.2.1] | 1.3.6.1.2.1.15.3.1.2.10.2.2.1 | last(/R2/bgp.state[10.2.2.1])<>6 |
