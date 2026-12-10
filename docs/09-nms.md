# 09. NMS 설정

장비 Syslog를 NMS로 모으고, Zabbix가 SNMP로 R1·R2·SW1 상태와 BGP 이웃 상태를 감시하게 구성

NMS (/etc/rsyslog.conf)

```
module(load="imudp")
input(type="imudp" port="514")
```

Zabbix 호스트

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
