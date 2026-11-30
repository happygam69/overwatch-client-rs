; 0x142cd6c60..0x142cd6e4e linear .pdata disassembly
0000000142cd6c60  4056                 push     rsi
0000000142cd6c62  4c8bda               mov      r11, rdx
0000000142cd6c65  488bf2               mov      rsi, rdx
0000000142cd6c68  4c2bd9               sub      r11, rcx
0000000142cd6c6b  4c8bc1               mov      r8, rcx
0000000142cd6c6e  49c1fb04             sar      r11, 4
0000000142cd6c72  4983fb02             cmp      r11, 2
0000000142cd6c76  0f8cf5000000         jl       0x142cd6d71
0000000142cd6c7c  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cd6c81  4d8bcb               mov      r9, r11
0000000142cd6c84  49d1f9               sar      r9, 1
0000000142cd6c87  49ffc9               dec      r9
0000000142cd6c8a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142cd6c8f  498bd9               mov      rbx, r9
0000000142cd6c92  48c1e304             shl      rbx, 4
0000000142cd6c96  4803d9               add      rbx, rcx
0000000142cd6c99  4a8d3c4d02000000     lea      rdi, [r9*2 + 2]
0000000142cd6ca1  498bd1               mov      rdx, r9
0000000142cd6ca4  4c8bd7               mov      r10, rdi
0000000142cd6ca7  0f1013               movups   xmm2, xmmword ptr [rbx]
0000000142cd6caa  493bfb               cmp      rdi, r11
0000000142cd6cad  7d3f                 jge      0x142cd6cee
0000000142cd6caf  90                   nop      
0000000142cd6cb0  498bc2               mov      rax, r10
0000000142cd6cb3  498d4aff             lea      rcx, [r10 - 1]
0000000142cd6cb7  4803c0               add      rax, rax
0000000142cd6cba  f3410f1044c004       movss    xmm0, dword ptr [r8 + rax*8 + 4]
0000000142cd6cc1  410f2f44c0f4         comiss   xmm0, dword ptr [r8 + rax*8 - 0xc]
0000000142cd6cc7  490f46ca             cmovbe   rcx, r10
0000000142cd6ccb  4803d2               add      rdx, rdx
0000000142cd6cce  488bc1               mov      rax, rcx
0000000142cd6cd1  4803c0               add      rax, rax
0000000142cd6cd4  4c8d144d02000000     lea      r10, [rcx*2 + 2]
0000000142cd6cdc  410f1004c0           movups   xmm0, xmmword ptr [r8 + rax*8]
0000000142cd6ce1  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6ce6  488bd1               mov      rdx, rcx
0000000142cd6ce9  4d3bd3               cmp      r10, r11
0000000142cd6cec  7cc2                 jl       0x142cd6cb0
0000000142cd6cee  4d3bd3               cmp      r10, r11
0000000142cd6cf1  7518                 jne      0x142cd6d0b
0000000142cd6cf3  498bc2               mov      rax, r10
0000000142cd6cf6  4803c0               add      rax, rax
0000000142cd6cf9  4803d2               add      rdx, rdx
0000000142cd6cfc  410f1044c0f0         movups   xmm0, xmmword ptr [r8 + rax*8 - 0x10]
0000000142cd6d02  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6d07  498d52ff             lea      rdx, [r10 - 1]
0000000142cd6d0b  493bd1               cmp      rdx, r9
0000000142cd6d0e  7e3a                 jle      0x142cd6d4a
0000000142cd6d10  0f28ca               movaps   xmm1, xmm2
0000000142cd6d13  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd6d17  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd6d20  488d42ff             lea      rax, [rdx - 1]
0000000142cd6d24  48d1f8               sar      rax, 1
0000000142cd6d27  488bc8               mov      rcx, rax
0000000142cd6d2a  4803c9               add      rcx, rcx
0000000142cd6d2d  410f2f4cc804         comiss   xmm1, dword ptr [r8 + rcx*8 + 4]
0000000142cd6d33  7315                 jae      0x142cd6d4a
0000000142cd6d35  410f1004c8           movups   xmm0, xmmword ptr [r8 + rcx*8]
0000000142cd6d3a  4803d2               add      rdx, rdx
0000000142cd6d3d  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6d42  488bd0               mov      rdx, rax
0000000142cd6d45  493bc1               cmp      rax, r9
0000000142cd6d48  7fd6                 jg       0x142cd6d20
0000000142cd6d4a  4803d2               add      rdx, rdx
0000000142cd6d4d  410f1114d0           movups   xmmword ptr [r8 + rdx*8], xmm2
0000000142cd6d52  4d85c9               test     r9, r9
0000000142cd6d55  7410                 je       0x142cd6d67
0000000142cd6d57  49ffc9               dec      r9
0000000142cd6d5a  4883eb10             sub      rbx, 0x10
0000000142cd6d5e  4883ef02             sub      rdi, 2
0000000142cd6d62  e93affffff           jmp      0x142cd6ca1
0000000142cd6d67  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000142cd6d6c  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142cd6d71  4983fb01             cmp      r11, 1
0000000142cd6d75  0f8ed1000000         jle      0x142cd6e4c
0000000142cd6d7b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd6d80  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cd6d84  4883ee10             sub      rsi, 0x10
0000000142cd6d88  33d2                 xor      edx, edx
0000000142cd6d8a  4c8bd6               mov      r10, rsi
0000000142cd6d8d  41b902000000         mov      r9d, 2
0000000142cd6d93  4d2bd0               sub      r10, r8
0000000142cd6d96  49c1fa04             sar      r10, 4
0000000142cd6d9a  0f1016               movups   xmm2, xmmword ptr [rsi]
0000000142cd6d9d  0f1106               movups   xmmword ptr [rsi], xmm0
0000000142cd6da0  4d3bca               cmp      r9, r10
0000000142cd6da3  7d3e                 jge      0x142cd6de3
0000000142cd6da5  498bc1               mov      rax, r9
0000000142cd6da8  498d49ff             lea      rcx, [r9 - 1]
0000000142cd6dac  4803c0               add      rax, rax
0000000142cd6daf  f3410f1044c004       movss    xmm0, dword ptr [r8 + rax*8 + 4]
0000000142cd6db6  410f2f44c0f4         comiss   xmm0, dword ptr [r8 + rax*8 - 0xc]
0000000142cd6dbc  490f46c9             cmovbe   rcx, r9
0000000142cd6dc0  4803d2               add      rdx, rdx
0000000142cd6dc3  488bc1               mov      rax, rcx
0000000142cd6dc6  4803c0               add      rax, rax
0000000142cd6dc9  4c8d0c4d02000000     lea      r9, [rcx*2 + 2]
0000000142cd6dd1  410f1004c0           movups   xmm0, xmmword ptr [r8 + rax*8]
0000000142cd6dd6  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6ddb  488bd1               mov      rdx, rcx
0000000142cd6dde  4d3bca               cmp      r9, r10
0000000142cd6de1  7cc2                 jl       0x142cd6da5
0000000142cd6de3  7518                 jne      0x142cd6dfd
0000000142cd6de5  498bc1               mov      rax, r9
0000000142cd6de8  4803c0               add      rax, rax
0000000142cd6deb  4803d2               add      rdx, rdx
0000000142cd6dee  410f1044c0f0         movups   xmm0, xmmword ptr [r8 + rax*8 - 0x10]
0000000142cd6df4  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6df9  498d51ff             lea      rdx, [r9 - 1]
0000000142cd6dfd  4885d2               test     rdx, rdx
0000000142cd6e00  7e38                 jle      0x142cd6e3a
0000000142cd6e02  0f28ca               movaps   xmm1, xmm2
0000000142cd6e05  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd6e09  0f1f8000000000       nop      dword ptr [rax]
0000000142cd6e10  488d42ff             lea      rax, [rdx - 1]
0000000142cd6e14  48d1f8               sar      rax, 1
0000000142cd6e17  488bc8               mov      rcx, rax
0000000142cd6e1a  4803c9               add      rcx, rcx
0000000142cd6e1d  410f2f4cc804         comiss   xmm1, dword ptr [r8 + rcx*8 + 4]
0000000142cd6e23  7315                 jae      0x142cd6e3a
0000000142cd6e25  410f1004c8           movups   xmm0, xmmword ptr [r8 + rcx*8]
0000000142cd6e2a  4803d2               add      rdx, rdx
0000000142cd6e2d  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142cd6e32  488bd0               mov      rdx, rax
0000000142cd6e35  4885c0               test     rax, rax
0000000142cd6e38  7fd6                 jg       0x142cd6e10
0000000142cd6e3a  4803d2               add      rdx, rdx
0000000142cd6e3d  410f1114d0           movups   xmmword ptr [r8 + rdx*8], xmm2
0000000142cd6e42  4983fa01             cmp      r10, 1
0000000142cd6e46  0f8f34ffffff         jg       0x142cd6d80
0000000142cd6e4c  5e                   pop      rsi
0000000142cd6e4d  c3                   ret      
