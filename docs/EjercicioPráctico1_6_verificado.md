1. Topología (alineada con captura EVE-NG / image_de6ea2.png)
- Núcleo MPLS/OSPF 100: P (5.5.5.5) <-> PE-01-PRINCIPAL (10.10.10.0/30, e0/0), PE-MATRIZ-BACKUP (10.10.10.4/30, e0/1), PE-02 (10.10.10.12/30, e0/2), RR (10.10.10.8/30, e0/3).
- Bordes VRF UIC2026: CE-MATRIZ-PRINCIPAL <-> PE-01-PRINCIPAL (10.20.20.0/30), CE-MATRIZ-BACKUP <-> PE-MATRIZ-BACKUP (10.20.20.4/30), CE-SUCURSAL <-> PE-02 (10.20.20.8/30).
- Extensiones visibles en el canvas: 10.30.30.0/30 y 10.30.30.4/30 hacia Kemp (R9) / R17 (VPC 172.16.0.0/28, Linux 172.17.1.0/27), árbol de switches/IOL (R10-R15, win-server-2022) y enlaces hacia Net (fuera de OSPF 100 / MPLS).

2. Direccionamiento y correcciones clave sobre el borrador del docente
- PE-02 OSPF 100: network 10.10.10.12 0.0.0.3 area 0 (corregido desde 0.0.0.03).
- RR OSPF 100: mpls ldp sync (corregido desde mpl ldp sync).
- MP-BGP VPNv4: neighbor 4.4.4.4 activate en PEs y send-community both + route-reflector-client en RR.
- CE-MATRIZ-PRINCIPAL: redistribute connected (completado desde redistribute connec).

------------------------------------------------------------------------
EVOLUCIÓN / CIERRE VERIFICADO (Ansible + NVRAM)
------------------------------------------------------------------------
=== PE-01-PRINCIPAL : show ip ospf neighbor ===
    "stdout": "Neighbor ID     Pri   State           Dead Time   Address         Interface\n5.5.5.5           0   FULL/  -        00:00:38    10.10.10.1      Ethernet0/0",
    "stdout_lines": [
        "Neighbor ID     Pri   State           Dead Time   Address         Interface",
        "5.5.5.5           0   FULL/  -        00:00:38    10.10.10.1      Ethernet0/0"
    ]
}
=== PE-01-PRINCIPAL : show ip route vrf UIC2026 ===
    "stdout": "Routing Table: UIC2026\nCodes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP\n       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area \n       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2\n       E1 - OSPF external type 1, E2 - OSPF external type 2\n       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2\n       ia - IS-IS inter area, * - candidate default, U - per-user static route\n       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP\n       a - application route\n       + - replicated route, % - next hop override\n\nGateway of last resort is not set\n\n      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks\nC        10.20.20.0/30 is directly connected, Ethernet0/1\nL        10.20.20.2/32 is directly connected, Ethernet0/1\nB        10.20.20.4/30 [200/0] via 2.2.2.2, 00:06:11\nB        10.20.20.8/30 [200/0] via 3.3.3.3, 00:30:32\nB     192.168.10.0/24 [200/0] via 3.3.3.3, 00:30:32\nB     192.168.20.0/24 [200/0] via 3.3.3.3, 00:30:32",
    "stdout_lines": [
        "Routing Table: UIC2026",
        "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
        "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
        "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
        "       E1 - OSPF external type 1, E2 - OSPF external type 2",
        "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
        "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
        "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
        "       a - application route",
        "       + - replicated route, % - next hop override",
        "",
        "Gateway of last resort is not set",
        "",
        "      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks",
        "C        10.20.20.0/30 is directly connected, Ethernet0/1",
        "L        10.20.20.2/32 is directly connected, Ethernet0/1",
        "B        10.20.20.4/30 [200/0] via 2.2.2.2, 00:06:11",
        "B        10.20.20.8/30 [200/0] via 3.3.3.3, 00:30:32",
        "B     192.168.10.0/24 [200/0] via 3.3.3.3, 00:30:32",
        "B     192.168.20.0/24 [200/0] via 3.3.3.3, 00:30:32"
    ]
}
=== PE-MATRIZ-BACKUP : show ip ospf neighbor ===
    "stdout": "Neighbor ID     Pri   State           Dead Time   Address         Interface\n5.5.5.5           0   FULL/  -        00:00:39    10.10.10.5      Ethernet0/0",
    "stdout_lines": [
        "Neighbor ID     Pri   State           Dead Time   Address         Interface",
        "5.5.5.5           0   FULL/  -        00:00:39    10.10.10.5      Ethernet0/0"
    ]
}
=== PE-MATRIZ-BACKUP : show ip route vrf UIC2026 ===
    "stdout": "Routing Table: UIC2026\nCodes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP\n       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area \n       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2\n       E1 - OSPF external type 1, E2 - OSPF external type 2\n       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2\n       ia - IS-IS inter area, * - candidate default, U - per-user static route\n       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP\n       a - application route\n       + - replicated route, % - next hop override\n\nGateway of last resort is not set\n\n      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks\nB        10.20.20.0/30 [200/0] via 1.1.1.1, 00:06:18\nC        10.20.20.4/30 is directly connected, Ethernet0/1\nL        10.20.20.6/32 is directly connected, Ethernet0/1\nB        10.20.20.8/30 [200/0] via 3.3.3.3, 00:06:18\nB     192.168.10.0/24 [200/0] via 3.3.3.3, 00:06:18\nB     192.168.20.0/24 [200/0] via 3.3.3.3, 00:06:18",
    "stdout_lines": [
        "Routing Table: UIC2026",
        "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
        "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
        "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
        "       E1 - OSPF external type 1, E2 - OSPF external type 2",
        "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
        "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
        "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
        "       a - application route",
        "       + - replicated route, % - next hop override",
        "",
        "Gateway of last resort is not set",
        "",
        "      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks",
        "B        10.20.20.0/30 [200/0] via 1.1.1.1, 00:06:18",
        "C        10.20.20.4/30 is directly connected, Ethernet0/1",
        "L        10.20.20.6/32 is directly connected, Ethernet0/1",
        "B        10.20.20.8/30 [200/0] via 3.3.3.3, 00:06:18",
        "B     192.168.10.0/24 [200/0] via 3.3.3.3, 00:06:18",
        "B     192.168.20.0/24 [200/0] via 3.3.3.3, 00:06:18"
    ]
}
=== PE-02 : show ip ospf neighbor ===
    "stdout": "Neighbor ID     Pri   State           Dead Time   Address         Interface\n5.5.5.5           0   FULL/  -        00:00:34    10.10.10.13     Ethernet0/0",
    "stdout_lines": [
        "Neighbor ID     Pri   State           Dead Time   Address         Interface",
        "5.5.5.5           0   FULL/  -        00:00:34    10.10.10.13     Ethernet0/0"
    ]
}
=== PE-02 : show ip route vrf UIC2026 ===
    "stdout": "Routing Table: UIC2026\nCodes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP\n       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area \n       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2\n       E1 - OSPF external type 1, E2 - OSPF external type 2\n       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2\n       ia - IS-IS inter area, * - candidate default, U - per-user static route\n       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP\n       a - application route\n       + - replicated route, % - next hop override\n\nGateway of last resort is not set\n\n      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks\nB        10.20.20.0/30 [200/0] via 1.1.1.1, 00:30:46\nB        10.20.20.4/30 [200/0] via 2.2.2.2, 00:06:25\nC        10.20.20.8/30 is directly connected, Ethernet0/1\nL        10.20.20.10/32 is directly connected, Ethernet0/1\nS     192.168.10.0/24 [1/0] via 10.20.20.9\nS     192.168.20.0/24 [1/0] via 10.20.20.9",
    "stdout_lines": [
        "Routing Table: UIC2026",
        "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
        "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
        "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
        "       E1 - OSPF external type 1, E2 - OSPF external type 2",
        "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
        "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
        "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
        "       a - application route",
        "       + - replicated route, % - next hop override",
        "",
        "Gateway of last resort is not set",
        "",
        "      10.0.0.0/8 is variably subnetted, 4 subnets, 2 masks",
        "B        10.20.20.0/30 [200/0] via 1.1.1.1, 00:30:46",
        "B        10.20.20.4/30 [200/0] via 2.2.2.2, 00:06:25",
        "C        10.20.20.8/30 is directly connected, Ethernet0/1",
        "L        10.20.20.10/32 is directly connected, Ethernet0/1",
        "S     192.168.10.0/24 [1/0] via 10.20.20.9",
        "S     192.168.20.0/24 [1/0] via 10.20.20.9"
    ]
}
=== P : show ip ospf neighbor ===
    "stdout": "Neighbor ID     Pri   State           Dead Time   Address         Interface\n3.3.3.3           0   FULL/  -        00:00:34    10.10.10.14     Ethernet0/2\n4.4.4.4           0   FULL/  -        00:00:32    10.10.10.10     Ethernet0/3\n2.2.2.2           0   FULL/  -        00:00:37    10.10.10.6      Ethernet0/1\n1.1.1.1           0   FULL/  -        00:00:36    10.10.10.2      Ethernet0/0",
    "stdout_lines": [
        "Neighbor ID     Pri   State           Dead Time   Address         Interface",
        "3.3.3.3           0   FULL/  -        00:00:34    10.10.10.14     Ethernet0/2",
        "4.4.4.4           0   FULL/  -        00:00:32    10.10.10.10     Ethernet0/3",
        "2.2.2.2           0   FULL/  -        00:00:37    10.10.10.6      Ethernet0/1",
        "1.1.1.1           0   FULL/  -        00:00:36    10.10.10.2      Ethernet0/0"
    ]
}
=== P : show ip route vrf UIC2026 ===
    "stdout": "% IP routing table vrf UIC2026 does not exist",
    "stdout_lines": [
        "% IP routing table vrf UIC2026 does not exist"
    ]
}
=== RR : show ip ospf neighbor ===
    "stdout": "Neighbor ID     Pri   State           Dead Time   Address         Interface\n5.5.5.5           0   FULL/  -        00:00:39    10.10.10.9      Ethernet0/0",
    "stdout_lines": [
        "Neighbor ID     Pri   State           Dead Time   Address         Interface",
        "5.5.5.5           0   FULL/  -        00:00:39    10.10.10.9      Ethernet0/0"
    ]
}
=== RR : show ip route vrf UIC2026 ===
    "stdout": "% IP routing table vrf UIC2026 does not exist",
    "stdout_lines": [
        "% IP routing table vrf UIC2026 does not exist"
    ]
}
