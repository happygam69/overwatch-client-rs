; 0x142cee720..0x142cee77d linear .pdata disassembly
0000000142cee720  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cee725  57                   push     rdi
0000000142cee726  4883ec60             sub      rsp, 0x60
0000000142cee72a  488bd9               mov      rbx, rcx
0000000142cee72d  488bfa               mov      rdi, rdx
0000000142cee730  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cee735  e82649e4fe           call     0x141b33060
0000000142cee73a  488bd7               mov      rdx, rdi
0000000142cee73d  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000142cee742  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cee747  48897c2458           mov      qword ptr [rsp + 0x58], rdi
0000000142cee74c  e88fb50200           call     0x142d19ce0
0000000142cee751  84c0                 test     al, al
0000000142cee753  7504                 jne      0x142cee759
0000000142cee755  32db                 xor      bl, bl
0000000142cee757  eb0c                 jmp      0x142cee765
0000000142cee759  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cee75e  e8fdfbffff           call     0x142cee360
0000000142cee763  b301                 mov      bl, 1
0000000142cee765  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cee76a  e831f1ffff           call     0x142ced8a0
0000000142cee76f  0fb6c3               movzx    eax, bl
0000000142cee772  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cee777  4883c460             add      rsp, 0x60
0000000142cee77b  5f                   pop      rdi
0000000142cee77c  c3                   ret      
