; 0x142ca9330..0x142ca9506 linear .pdata disassembly
0000000142ca9330  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ca9335  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142ca933a  89542410             mov      dword ptr [rsp + 0x10], edx
0000000142ca933e  57                   push     rdi
0000000142ca933f  4881ec30040000       sub      rsp, 0x430
0000000142ca9346  488b05f3cbe100       mov      rax, qword ptr [rip + 0xe1cbf3]
0000000142ca934d  4833c4               xor      rax, rsp
0000000142ca9350  4889842420040000     mov      qword ptr [rsp + 0x420], rax
0000000142ca9358  488bf1               mov      rsi, rcx
0000000142ca935b  488d942448040000     lea      rdx, [rsp + 0x448]
0000000142ca9363  488d0df639e600       lea      rcx, [rip + 0xe639f6]
0000000142ca936a  e881f9ffff           call     0x142ca8cf0
0000000142ca936f  488bc8               mov      rcx, rax
0000000142ca9372  488bd8               mov      rbx, rax
0000000142ca9375  488b10               mov      rdx, qword ptr [rax]
0000000142ca9378  e8f32c0000           call     0x142cac070
0000000142ca937d  48c70300000000       mov      qword ptr [rbx], 0
0000000142ca9384  48895b08             mov      qword ptr [rbx + 8], rbx
0000000142ca9388  48895b10             mov      qword ptr [rbx + 0x10], rbx
0000000142ca938c  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000142ca9394  488b3e               mov      rdi, qword ptr [rsi]
0000000142ca9397  483b7e08             cmp      rdi, qword ptr [rsi + 8]
0000000142ca939b  0f8340010000         jae      0x142ca94e1
0000000142ca93a1  4c8d1508585e00       lea      r10, [rip + 0x5e5808]
0000000142ca93a8  b00d                 mov      al, 0xd
0000000142ca93aa  660f1f440000         nop      word ptr [rax + rax]
0000000142ca93b0  3c22                 cmp      al, 0x22
0000000142ca93b2  740f                 je       0x142ca93c3
0000000142ca93b4  410fb64201           movzx    eax, byte ptr [r10 + 1]
0000000142ca93b9  49ffc2               inc      r10
0000000142ca93bc  84c0                 test     al, al
0000000142ca93be  75f0                 jne      0x142ca93b0
0000000142ca93c0  4533d2               xor      r10d, r10d
0000000142ca93c3  0fb617               movzx    edx, byte ptr [rdi]
0000000142ca93c6  4532c0               xor      r8b, r8b
0000000142ca93c9  488bdf               mov      rbx, rdi
0000000142ca93cc  84d2                 test     dl, dl
0000000142ca93ce  7456                 je       0x142ca9426
0000000142ca93d0  450fb6c8             movzx    r9d, r8b
0000000142ca93d4  488d05d5575e00       lea      rax, [rip + 0x5e57d5]
0000000142ca93db  b10d                 mov      cl, 0xd
0000000142ca93dd  0f1f00               nop      dword ptr [rax]
0000000142ca93e0  3aca                 cmp      cl, dl
0000000142ca93e2  7415                 je       0x142ca93f9
0000000142ca93e4  0fb64801             movzx    ecx, byte ptr [rax + 1]
0000000142ca93e8  48ffc0               inc      rax
0000000142ca93eb  84c9                 test     cl, cl
0000000142ca93ed  75f1                 jne      0x142ca93e0
0000000142ca93ef  33c9                 xor      ecx, ecx
0000000142ca93f1  84d2                 test     dl, dl
0000000142ca93f3  480f44c8             cmove    rcx, rax
0000000142ca93f7  eb03                 jmp      0x142ca93fc
0000000142ca93f9  488bc8               mov      rcx, rax
0000000142ca93fc  4885c9               test     rcx, rcx
0000000142ca93ff  7425                 je       0x142ca9426
0000000142ca9401  4d85d2               test     r10, r10
0000000142ca9404  7416                 je       0x142ca941c
0000000142ca9406  80fa22               cmp      dl, 0x22
0000000142ca9409  7511                 jne      0x142ca941c
0000000142ca940b  4584c0               test     r8b, r8b
0000000142ca940e  410f94c0             sete     r8b
0000000142ca9412  48ffc3               inc      rbx
0000000142ca9415  4584c9               test     r9b, r9b
0000000142ca9418  740c                 je       0x142ca9426
0000000142ca941a  eb03                 jmp      0x142ca941f
0000000142ca941c  48ffc3               inc      rbx
0000000142ca941f  0fb613               movzx    edx, byte ptr [rbx]
0000000142ca9422  84d2                 test     dl, dl
0000000142ca9424  75aa                 jne      0x142ca93d0
0000000142ca9426  0fb613               movzx    edx, byte ptr [rbx]
0000000142ca9429  4533c9               xor      r9d, r9d
0000000142ca942c  84d2                 test     dl, dl
0000000142ca942e  0f8489000000         je       0x142ca94bd
0000000142ca9434  410fb6c0             movzx    eax, r8b
0000000142ca9438  4d85d2               test     r10, r10
0000000142ca943b  741f                 je       0x142ca945c
0000000142ca943d  80fa22               cmp      dl, 0x22
0000000142ca9440  751a                 jne      0x142ca945c
0000000142ca9442  4d85c9               test     r9, r9
0000000142ca9445  7405                 je       0x142ca944c
0000000142ca9447  4584c0               test     r8b, r8b
0000000142ca944a  7468                 je       0x142ca94b4
0000000142ca944c  4584c0               test     r8b, r8b
0000000142ca944f  410f94c0             sete     r8b
0000000142ca9453  48ffc3               inc      rbx
0000000142ca9456  84c0                 test     al, al
0000000142ca9458  755a                 jne      0x142ca94b4
0000000142ca945a  eb4c                 jmp      0x142ca94a8
0000000142ca945c  4584c0               test     r8b, r8b
0000000142ca945f  7530                 jne      0x142ca9491
0000000142ca9461  488d0548575e00       lea      rax, [rip + 0x5e5748]
0000000142ca9468  b10d                 mov      cl, 0xd
0000000142ca946a  660f1f440000         nop      word ptr [rax + rax]
0000000142ca9470  3aca                 cmp      cl, dl
0000000142ca9472  7415                 je       0x142ca9489
0000000142ca9474  0fb64801             movzx    ecx, byte ptr [rax + 1]
0000000142ca9478  48ffc0               inc      rax
0000000142ca947b  84c9                 test     cl, cl
0000000142ca947d  75f1                 jne      0x142ca9470
0000000142ca947f  33c9                 xor      ecx, ecx
0000000142ca9481  84d2                 test     dl, dl
0000000142ca9483  480f44c8             cmove    rcx, rax
0000000142ca9487  eb03                 jmp      0x142ca948c
0000000142ca9489  488bc8               mov      rcx, rax
0000000142ca948c  4885c9               test     rcx, rcx
0000000142ca948f  7520                 jne      0x142ca94b1
0000000142ca9491  498d4101             lea      rax, [r9 + 1]
0000000142ca9495  483d00040000         cmp      rax, 0x400
0000000142ca949b  7308                 jae      0x142ca94a5
0000000142ca949d  4288540c20           mov      byte ptr [rsp + r9 + 0x20], dl
0000000142ca94a2  4c8bc8               mov      r9, rax
0000000142ca94a5  48ffc3               inc      rbx
0000000142ca94a8  0fb613               movzx    edx, byte ptr [rbx]
0000000142ca94ab  84d2                 test     dl, dl
0000000142ca94ad  7585                 jne      0x142ca9434
0000000142ca94af  eb03                 jmp      0x142ca94b4
0000000142ca94b1  48ffc3               inc      rbx
0000000142ca94b4  4981f900040000       cmp      r9, 0x400
0000000142ca94bb  7306                 jae      0x142ca94c3
0000000142ca94bd  42c6440c2000         mov      byte ptr [rsp + r9 + 0x20], 0
0000000142ca94c3  8b942448040000       mov      edx, dword ptr [rsp + 0x448]
0000000142ca94ca  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142ca94cf  488bfb               mov      rdi, rbx
0000000142ca94d2  e829130000           call     0x142caa800
0000000142ca94d7  483b5e08             cmp      rbx, qword ptr [rsi + 8]
0000000142ca94db  0f82c0feffff         jb       0x142ca93a1
0000000142ca94e1  488b8c2420040000     mov      rcx, qword ptr [rsp + 0x420]
0000000142ca94e9  4833cc               xor      rcx, rsp
0000000142ca94ec  e84fa8a1ff           call     0x1426c3d40
0000000142ca94f1  4c8d9c2430040000     lea      r11, [rsp + 0x430]
0000000142ca94f9  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142ca94fd  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000142ca9501  498be3               mov      rsp, r11
0000000142ca9504  5f                   pop      rdi
0000000142ca9505  c3                   ret      
