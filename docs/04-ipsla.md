# 04. IP SLA 설정

R1이 5초마다 ISP1 너머(10.11.11.2)로 ping을 보내고, 실패하면 HSRP 우선순위를 110에서 90으로 낮춰 R2로 전환되게 구성

R1

```
ip sla 1
	icmp-echo 10.11.11.2 source-interface g2
	frequency 5
ip sla schedule 1 life forever start-time now

track 1 ip sla 1 reachability

interface g1
	standby 10 track 1 decrement 20
```
