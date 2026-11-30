; 0x142cf2f60..0x142cf307a linear .pdata disassembly
0000000142cf2f60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf2f65  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cf2f6a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cf2f6f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf2f74  4156                 push     r14
0000000142cf2f76  4883ec30             sub      rsp, 0x30
0000000142cf2f7a  4533f6               xor      r14d, r14d
0000000142cf2f7d  488bf1               mov      rsi, rcx
0000000142cf2f80  4c8931               mov      qword ptr [rcx], r14
0000000142cf2f83  4c897108             mov      qword ptr [rcx + 8], r14
0000000142cf2f87  4c897110             mov      qword ptr [rcx + 0x10], r14
0000000142cf2f8b  4c897118             mov      qword ptr [rcx + 0x18], r14
0000000142cf2f8f  4883c130             add      rcx, 0x30
0000000142cf2f93  e828a420fe           call     0x140efd3c0
0000000142cf2f98  488d4e58             lea      rcx, [rsi + 0x58]
0000000142cf2f9c  e81fa420fe           call     0x140efd3c0
0000000142cf2fa1  488d8e80000000       lea      rcx, [rsi + 0x80]
0000000142cf2fa8  e813a420fe           call     0x140efd3c0
0000000142cf2fad  488d8ea8000000       lea      rcx, [rsi + 0xa8]
0000000142cf2fb4  e807a420fe           call     0x140efd3c0
0000000142cf2fb9  33c9                 xor      ecx, ecx
0000000142cf2fbb  4c8936               mov      qword ptr [rsi], r14
0000000142cf2fbe  48c7460880000000     mov      qword ptr [rsi + 8], 0x80
0000000142cf2fc6  e835affbff           call     0x142cadf00
0000000142cf2fcb  8b4e08               mov      ecx, dword ptr [rsi + 8]
0000000142cf2fce  488d2d2b7a2800       lea      rbp, [rip + 0x287a2b]
0000000142cf2fd5  c1e102               shl      ecx, 2
0000000142cf2fd8  4533c9               xor      r9d, r9d
0000000142cf2fdb  4c8bc5               mov      r8, rbp
0000000142cf2fde  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cf2fe3  ba10000000           mov      edx, 0x10
0000000142cf2fe8  e8f3aefbff           call     0x142cadee0
0000000142cf2fed  488906               mov      qword ptr [rsi], rax
0000000142cf2ff0  418bce               mov      ecx, r14d
0000000142cf2ff3  4c897610             mov      qword ptr [rsi + 0x10], r14
0000000142cf2ff7  48c7461880000000     mov      qword ptr [rsi + 0x18], 0x80
0000000142cf2fff  e8fcaefbff           call     0x142cadf00
0000000142cf3004  8b4e18               mov      ecx, dword ptr [rsi + 0x18]
0000000142cf3007  4533c9               xor      r9d, r9d
0000000142cf300a  c1e103               shl      ecx, 3
0000000142cf300d  4c8bc5               mov      r8, rbp
0000000142cf3010  ba10000000           mov      edx, 0x10
0000000142cf3015  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cf301a  e8c1aefbff           call     0x142cadee0
0000000142cf301f  48894610             mov      qword ptr [rsi + 0x10], rax
0000000142cf3023  488d8e80000000       lea      rcx, [rsi + 0x80]
0000000142cf302a  c74620ffffffff       mov      dword ptr [rsi + 0x20], 0xffffffff
0000000142cf3031  4c897624             mov      qword ptr [rsi + 0x24], r14
0000000142cf3035  e8c686fcff           call     0x142cbb700
0000000142cf303a  488d4e58             lea      rcx, [rsi + 0x58]
0000000142cf303e  e8bd86fcff           call     0x142cbb700
0000000142cf3043  488d4e30             lea      rcx, [rsi + 0x30]
0000000142cf3047  e8b486fcff           call     0x142cbb700
0000000142cf304c  488d8ea8000000       lea      rcx, [rsi + 0xa8]
0000000142cf3053  e8a886fcff           call     0x142cbb700
0000000142cf3058  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf305d  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142cf3062  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000142cf3067  4489b6d0000000       mov      dword ptr [rsi + 0xd0], r14d
0000000142cf306e  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cf3073  4883c430             add      rsp, 0x30
0000000142cf3077  415e                 pop      r14
0000000142cf3079  c3                   ret      
