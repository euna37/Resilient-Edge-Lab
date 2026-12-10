# 10. 장애 시험

회선을 직접 끊고 장비 로그(msec)와 Zabbix 기록으로 전환·복귀·감지 시간을 측정

## 1. R1 WAN 장애 → R2 전환

R1 g2 shutdown

| 시각 | 이벤트 | 경과 |
|---|---|---|
| 07:42:04.394 | R1 BGP 10.1.1.1 Down | 0초 |
| 07:42:08.813 | R1 Track 1 Up → Down | +4.4초 |
| 07:42:09.759 | R2 HSRP Standby → Active | **+5.4초** |

## 2. 복구 → R1 복귀

R1 g2 no shutdown

| 시각 | 이벤트 | 경과 |
|---|---|---|
| 07:43:51.896 | R1 g2 up | 0초 |
| 07:43:58.821 | R1 Track 1 Down → Up | +6.9초 |
| 07:44:00.998 | R1 HSRP Standby → Active | **+9.1초** |
| 07:44:16.725 | R1 BGP 10.1.1.1 Up | +24.8초 |

R1이 BGP보다 먼저 Active가 되지만, 그동안은 iBGP로 받은 R2 경유 경로로 나가 통신이 끊기지 않음

## 3. Zabbix 감지

| 장애 | 발생 | 감지 / 해결 | 걸린 시간 |
|---|---|---|---|
| R1 g2 shutdown | 07:42:04 | BGP ISP1 down 07:42:11 | 약 7초 |
| R1 g2 shutdown | 07:42:04 | Interface Gi2 Link down 07:43:01 | 약 57초 (폴링 1분) |
| ISP1 g1 shutdown | 07:45:47 | BGP ISP1 down 07:48:11 | 약 143초 |
| ISP1 g1 no shutdown | 07:49:28 | RESOLVED 07:49:51 | 약 23초 |

ISP 쪽 장애는 R1 인터페이스가 up으로 남아 BGP hold time(180초)이 끝나야 감지됨. 마지막 keepalive 시점에 따라 120~180초 사이
