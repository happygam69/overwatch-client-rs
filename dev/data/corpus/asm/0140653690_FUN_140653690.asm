; 0x140653690..0x1406536da linear .pdata disassembly
0000000140653690  4053                 push     rbx
0000000140653692  4883ec20             sub      rsp, 0x20
0000000140653696  488b49f8             mov      rcx, qword ptr [rcx - 8]
000000014065369a  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
00000001406536a4  4803c8               add      rcx, rax
00000001406536a7  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
00000001406536b1  4833c8               xor      rcx, rax
00000001406536b4  e83775efff           call     0x14054abf0
00000001406536b9  488bd8               mov      rbx, rax
00000001406536bc  488d4850             lea      rcx, [rax + 0x50]
00000001406536c0  e86b255900           call     0x140be5c30
00000001406536c5  f30f100d17749202     movss    xmm1, dword ptr [rip + 0x2927417]
00000001406536cd  488bcb               mov      rcx, rbx
00000001406536d0  4883c420             add      rsp, 0x20
00000001406536d4  5b                   pop      rbx
00000001406536d5  e9465c1f00           jmp      0x140849320
