# 05. NAT 설정

내부 사설 IP(192.168.10.0/24)가 R1·R2 어느 회선으로 나가도 WAN 주소로 변환되게 구성

R1

```
ip access-list standard NAT-LAN
	permit 192.168.10.0 0.0.0.255

ip nat inside source list NAT-LAN interface g2 overload

interface g1
	ip nat inside
interface g2
	ip nat outside
```

R2

```
ip access-list standard NAT-LAN
	permit 192.168.10.0 0.0.0.255

ip nat inside source list NAT-LAN interface g2 overload

interface g1
	ip nat inside
interface g2
	ip nat outside
```
