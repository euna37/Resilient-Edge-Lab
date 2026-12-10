# 06. QoS 설정

WAN을 10Mbps로 제한하고, 혼잡해도 IP SLA 감시(ICMP)와 관리 트래픽(SSH, SNMP, Syslog)이 먼저 나가게 구성

R1

```
ip access-list extended QOS-CRITICAL
	permit icmp any any
	permit tcp any any eq 22
	permit udp any any eq snmp
	permit udp any any eq syslog

class-map match-any CRITICAL
	match access-group name QOS-CRITICAL

policy-map QOS-CHILD
	class CRITICAL
		priority percent 20
	class class-default
		fair-queue

policy-map WAN-OUT
	class class-default
		shape average 10000000
		service-policy QOS-CHILD

interface g2
	service-policy output WAN-OUT
```

R2

```
ip access-list extended QOS-CRITICAL
	permit icmp any any
	permit tcp any any eq 22
	permit udp any any eq snmp
	permit udp any any eq syslog

class-map match-any CRITICAL
	match access-group name QOS-CRITICAL

policy-map QOS-CHILD
	class CRITICAL
		priority percent 20
	class class-default
		fair-queue

policy-map WAN-OUT
	class class-default
		shape average 10000000
		service-policy QOS-CHILD

interface g2
	service-policy output WAN-OUT
```
