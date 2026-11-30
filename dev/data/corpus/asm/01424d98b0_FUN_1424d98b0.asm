; 0x1424d98b0..0x1424d9977 linear .pdata disassembly
00000001424d98b0  4053                 push     rbx
00000001424d98b2  56                   push     rsi
00000001424d98b3  57                   push     rdi
00000001424d98b4  4881ecb0000000       sub      rsp, 0xb0
00000001424d98bb  488b057ec65e01       mov      rax, qword ptr [rip + 0x15ec67e]
00000001424d98c2  4833c4               xor      rax, rsp
00000001424d98c5  48898424a0000000     mov      qword ptr [rsp + 0xa0], rax
00000001424d98cd  498bf1               mov      rsi, r9
00000001424d98d0  488bf9               mov      rdi, rcx
00000001424d98d3  4584c0               test     r8b, r8b
00000001424d98d6  742d                 je       0x1424d9905
00000001424d98d8  e8d32bf0ff           call     0x1423dc4b0
00000001424d98dd  41b901000000         mov      r9d, 1
00000001424d98e3  f0440fc10de8f3d401   lock xadd dword ptr [rip + 0x1d4f3e8], r9d
00000001424d98ec  41ffc1               inc      r9d
00000001424d98ef  488d15ea96f900       lea      rdx, [rip + 0xf996ea]
00000001424d98f6  448bc0               mov      r8d, eax
00000001424d98f9  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424d98fe  e89dfeffff           call     0x1424d97a0
00000001424d9903  eb14                 jmp      0x1424d9919
00000001424d9905  448bc2               mov      r8d, edx
00000001424d9908  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424d990d  488d15e496f900       lea      rdx, [rip + 0xf996e4]
00000001424d9914  e887feffff           call     0x1424d97a0
00000001424d9919  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424d991e  e80d351f00           call     0x1426cce30
00000001424d9923  488bcf               mov      rcx, rdi
00000001424d9926  488bd8               mov      rbx, rax
00000001424d9929  e802351f00           call     0x1426cce30
00000001424d992e  488d4802             lea      rcx, [rax + 2]
00000001424d9932  4803cb               add      rcx, rbx
00000001424d9935  4881f90c030000       cmp      rcx, 0x30c
00000001424d993c  7604                 jbe      0x1424d9942
00000001424d993e  b003                 mov      al, 3
00000001424d9940  eb1a                 jmp      0x1424d995c
00000001424d9942  488b9424f0000000     mov      rdx, qword ptr [rsp + 0xf0]
00000001424d994a  4c8d4c2420           lea      r9, [rsp + 0x20]
00000001424d994f  4c8bc7               mov      r8, rdi
00000001424d9952  488bce               mov      rcx, rsi
00000001424d9955  e856821c00           call     0x1426a1bb0
00000001424d995a  32c0                 xor      al, al
00000001424d995c  488b8c24a0000000     mov      rcx, qword ptr [rsp + 0xa0]
00000001424d9964  4833cc               xor      rcx, rsp
00000001424d9967  e8d4a31e00           call     0x1426c3d40
00000001424d996c  4881c4b0000000       add      rsp, 0xb0
00000001424d9973  5f                   pop      rdi
00000001424d9974  5e                   pop      rsi
00000001424d9975  5b                   pop      rbx
00000001424d9976  c3                   ret      
