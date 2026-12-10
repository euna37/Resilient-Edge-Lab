# 07. Zone-Based Firewall 설정

내부에서 시작한 통신만 inspect로 허용하고, 외부에서 먼저 들어오는 접근은 차단되게 구성

R1

```
license boot level network-advantage addon dna-advantage

class-map type inspect match-any IN-OUT-CLASS
	match protocol icmp
	match protocol tcp
	match protocol udp

policy-map type inspect IN-OUT-POLICY
	class type inspect IN-OUT-CLASS
		inspect
	class class-default
		drop

zone security INSIDE
zone security OUTSIDE

zone-pair security IN-OUT source INSIDE destination OUTSIDE
	service-policy type inspect IN-OUT-POLICY

interface g1
	zone-member security INSIDE
interface g2
	zone-member security OUTSIDE
```

R2

```
license boot level network-advantage addon dna-advantage

class-map type inspect match-any IN-OUT-CLASS
	match protocol icmp
	match protocol tcp
	match protocol udp

policy-map type inspect IN-OUT-POLICY
	class type inspect IN-OUT-CLASS
		inspect
	class class-default
		drop

zone security INSIDE
zone security OUTSIDE

zone-pair security IN-OUT source INSIDE destination OUTSIDE
	service-policy type inspect IN-OUT-POLICY

interface g1
	zone-member security INSIDE
interface g2
	zone-member security OUTSIDE
```
