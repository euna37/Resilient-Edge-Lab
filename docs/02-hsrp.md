# 02. HSRP 설정

R1 장애 시 게이트웨이(192.168.10.254)가 R2로 넘어가 통신이 유지되게 구성

R1

```
interface g1
	standby version 2
	standby 10 ip 192.168.10.254
	standby 10 priority 110
	standby 10 preempt
```

R2

```
interface g1
	standby version 2
	standby 10 ip 192.168.10.254
	standby 10 preempt
```
