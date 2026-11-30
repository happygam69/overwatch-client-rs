; 0x140651ab0..0x140651b3f linear .pdata disassembly
0000000140651ab0  4053                 push     rbx
0000000140651ab2  4883ec50             sub      rsp, 0x50
0000000140651ab6  83796000             cmp      dword ptr [rcx + 0x60], 0
0000000140651aba  488bd9               mov      rbx, rcx
0000000140651abd  746f                 je       0x140651b2e
0000000140651abf  80b9ea02000000       cmp      byte ptr [rcx + 0x2ea], 0
0000000140651ac6  7566                 jne      0x140651b2e
0000000140651ac8  c681ea02000001       mov      byte ptr [rcx + 0x2ea], 1
0000000140651acf  4c8d0d2a8f9202       lea      r9, [rip + 0x2928f2a]
0000000140651ad6  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140651adb  e810b16500           call     0x140cacbf0
0000000140651ae0  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140651ae4  7603                 jbe      0x140651ae9
0000000140651ae6  488b00               mov      rax, qword ptr [rax]
0000000140651ae9  837b6410             cmp      dword ptr [rbx + 0x64], 0x10
0000000140651aed  488d4b50             lea      rcx, [rbx + 0x50]
0000000140651af1  7603                 jbe      0x140651af6
0000000140651af3  488b09               mov      rcx, qword ptr [rcx]
0000000140651af6  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140651afb  4533c9               xor      r9d, r9d
0000000140651afe  4533c0               xor      r8d, r8d
0000000140651b01  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000140651b09  ba02000000           mov      edx, 2
0000000140651b0e  e81d6c6c01           call     0x141d18730
0000000140651b13  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140651b18  e883735601           call     0x141bb8ea0
0000000140651b1d  48c783f002000000000000 mov      qword ptr [rbx + 0x2f0], 0
0000000140651b28  4883c450             add      rsp, 0x50
0000000140651b2c  5b                   pop      rbx
0000000140651b2d  c3                   ret      
0000000140651b2e  48c781f002000000000000 mov      qword ptr [rcx + 0x2f0], 0
0000000140651b39  4883c450             add      rsp, 0x50
0000000140651b3d  5b                   pop      rbx
0000000140651b3e  c3                   ret      
