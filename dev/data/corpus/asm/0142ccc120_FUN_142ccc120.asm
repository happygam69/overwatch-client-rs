; 0x142ccc120..0x142ccc197 linear .pdata disassembly
0000000142ccc120  4c8bdc               mov      r11, rsp
0000000142ccc123  53                   push     rbx
0000000142ccc124  4883ec70             sub      rsp, 0x70
0000000142ccc128  488b05119edf00       mov      rax, qword ptr [rip + 0xdf9e11]
0000000142ccc12f  4833c4               xor      rax, rsp
0000000142ccc132  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142ccc137  33c0                 xor      eax, eax
0000000142ccc139  4c8bc2               mov      r8, rdx
0000000142ccc13c  488bd1               mov      rdx, rcx
0000000142ccc13f  498943b8             mov      qword ptr [r11 - 0x48], rax
0000000142ccc143  498d4ba8             lea      rcx, [r11 - 0x58]
0000000142ccc147  498943c0             mov      qword ptr [r11 - 0x40], rax
0000000142ccc14b  498943c8             mov      qword ptr [r11 - 0x38], rax
0000000142ccc14f  498943d0             mov      qword ptr [r11 - 0x30], rax
0000000142ccc153  498943d8             mov      qword ptr [r11 - 0x28], rax
0000000142ccc157  498943e0             mov      qword ptr [r11 - 0x20], rax
0000000142ccc15b  e800e3ffff           call     0x142cca460
0000000142ccc160  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000142ccc165  0fb6d8               movzx    ebx, al
0000000142ccc168  e8931dfeff           call     0x142cadf00
0000000142ccc16d  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142ccc172  e8891dfeff           call     0x142cadf00
0000000142ccc177  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142ccc17c  e87f1dfeff           call     0x142cadf00
0000000142ccc181  0fb6c3               movzx    eax, bl
0000000142ccc184  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000142ccc189  4833cc               xor      rcx, rsp
0000000142ccc18c  e8af7b9fff           call     0x1426c3d40
0000000142ccc191  4883c470             add      rsp, 0x70
0000000142ccc195  5b                   pop      rbx
0000000142ccc196  c3                   ret      
