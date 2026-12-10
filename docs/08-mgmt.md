# 08. 관리 접속 설정

NMS(192.168.10.20)에서만 SNMP로 장비 상태를 읽고, 모든 장비 로그가 NMS로 모이게 구성

R1, R2, SW1

```
ip domain name lab.local
crypto key generate rsa modulus 2048
username <user> privilege 15 secret <password>
line vty 0 4
	login local
	transport input ssh

ip access-list standard NMS-ONLY
	permit 192.168.10.20
snmp-server community <community> RO NMS-ONLY

service timestamps log datetime msec localtime
logging host 192.168.10.20
logging trap informational
```
