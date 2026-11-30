; 0x1424d9800..0x1424d98a3 linear .pdata disassembly
00000001424d9800  4053                 push     rbx
00000001424d9802  4881ec70040000       sub      rsp, 0x470
00000001424d9809  488b0530c75e01       mov      rax, qword ptr [rip + 0x15ec730]
00000001424d9810  4833c4               xor      rax, rsp
00000001424d9813  4889842460040000     mov      qword ptr [rsp + 0x460], rax
00000001424d981b  488bd9               mov      rbx, rcx
00000001424d981e  4c8bc9               mov      r9, rcx
00000001424d9821  4c8bc2               mov      r8, rdx
00000001424d9824  488d8c2450010000     lea      rcx, [rsp + 0x150]
00000001424d982c  ba0c030000           mov      edx, 0x30c
00000001424d9831  e84a010000           call     0x1424d9980
00000001424d9836  3d0c030000           cmp      eax, 0x30c
00000001424d983b  7216                 jb       0x1424d9853
00000001424d983d  4c8bc3               mov      r8, rbx
00000001424d9840  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424d9845  ba21000000           mov      edx, 0x21
00000001424d984a  e86158fbff           call     0x14248f0b0
00000001424d984f  b003                 mov      al, 3
00000001424d9851  eb37                 jmp      0x1424d988a
00000001424d9853  488d8c2450010000     lea      rcx, [rsp + 0x150]
00000001424d985b  e8904c1c00           call     0x14269e4f0
00000001424d9860  8bd8                 mov      ebx, eax
00000001424d9862  85c0                 test     eax, eax
00000001424d9864  7422                 je       0x1424d9888
00000001424d9866  8bc8                 mov      ecx, eax
00000001424d9868  e8b3471c00           call     0x14269e020
00000001424d986d  83f805               cmp      eax, 5
00000001424d9870  7416                 je       0x1424d9888
00000001424d9872  448bc3               mov      r8d, ebx
00000001424d9875  488d4c2450           lea      rcx, [rsp + 0x50]
00000001424d987a  ba00010000           mov      edx, 0x100
00000001424d987f  e87c771c00           call     0x1426a1000
00000001424d9884  b001                 mov      al, 1
00000001424d9886  eb02                 jmp      0x1424d988a
00000001424d9888  32c0                 xor      al, al
00000001424d988a  488b8c2460040000     mov      rcx, qword ptr [rsp + 0x460]
00000001424d9892  4833cc               xor      rcx, rsp
00000001424d9895  e8a6a41e00           call     0x1426c3d40
00000001424d989a  4881c470040000       add      rsp, 0x470
00000001424d98a1  5b                   pop      rbx
00000001424d98a2  c3                   ret      
