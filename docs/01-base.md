# 01. 기본 설정 (IP, VLAN)

## 설계

LAN은 VLAN 10 하나(192.168.10.0/24)로 구성하고, 게이트웨이는 HSRP VIP(.254)를 사용한다.

| 링크 | 대역 | IP |
|---|---|---|
| LAN (SW1) | 192.168.10.0/24 | PC1 .10, NMS .20, SW1 .250, R1 G1 .252, R2 G1 .253, VIP .254 |
| R1 G2 – ISP1 G1 | 10.1.1.0/24 | ISP1 .1, R1 .2 |
| R2 G2 – ISP2 G1 | 10.2.2.0/24 | ISP2 .1, R2 .2 |
| ISP1 G2 – INTERNET G1 | 10.11.11.0/24 | ISP1 .1, INTERNET .2 |
| ISP2 G2 – INTERNET G2 | 10.22.22.0/24 | ISP2 .1, INTERNET .2 |

| SW1 포트 | 연결 |
|---|---|
| E0/0 | PC1 |
| E0/1 | NMS |
| E0/2 | R1 G1 |
| E0/3 | R2 G1 |

장비별 설정은 [configs/](../configs), 서버 설정은 [servers/](../servers) 참고.

## 확인

```
R1# show ip interface brief
R1# ping 10.1.1.1
PC1$ ping 192.168.10.252
```
