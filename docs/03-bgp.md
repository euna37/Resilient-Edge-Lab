# 03. BGP 설정

ISP 2곳과 eBGP로 연결하고 R1 쪽(ISP1) 경로를 Local Preference 200으로 우선 사용하게 구성

R1

```
route-map LP200 permit 10
	set local-preference 200

router bgp 65001
	neighbor 10.1.1.1 remote-as 100
	neighbor 10.1.1.1 route-map LP200 in
	neighbor 192.168.10.253 remote-as 65001
	neighbor 192.168.10.253 next-hop-self
```

R2

```
router bgp 65001
	neighbor 10.2.2.1 remote-as 200
	neighbor 192.168.10.252 remote-as 65001
	neighbor 192.168.10.252 next-hop-self
```

ISP1

```
router bgp 100
	network 10.1.1.0 mask 255.255.255.0
	network 10.11.11.0 mask 255.255.255.0
	neighbor 10.1.1.2 remote-as 65001
	neighbor 10.11.11.2 remote-as 300
```

ISP2

```
router bgp 200
	network 10.2.2.0 mask 255.255.255.0
	network 10.22.22.0 mask 255.255.255.0
	neighbor 10.2.2.2 remote-as 65001
	neighbor 10.22.22.2 remote-as 300
```

INTERNET

```
router bgp 300
	neighbor 10.11.11.1 remote-as 100
	neighbor 10.11.11.1 default-originate
	neighbor 10.22.22.1 remote-as 200
	neighbor 10.22.22.1 default-originate
```
