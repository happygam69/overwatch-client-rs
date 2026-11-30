; 0x142cf2e40..0x142cf2f5d linear .pdata disassembly
0000000142cf2e40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf2e45  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cf2e4a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cf2e4f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf2e54  4156                 push     r14
0000000142cf2e56  4883ec30             sub      rsp, 0x30
0000000142cf2e5a  4533f6               xor      r14d, r14d
0000000142cf2e5d  488bf1               mov      rsi, rcx
0000000142cf2e60  4c8931               mov      qword ptr [rcx], r14
0000000142cf2e63  4c897108             mov      qword ptr [rcx + 8], r14
0000000142cf2e67  4c897110             mov      qword ptr [rcx + 0x10], r14
0000000142cf2e6b  4c897118             mov      qword ptr [rcx + 0x18], r14
0000000142cf2e6f  4883c130             add      rcx, 0x30
0000000142cf2e73  e848a520fe           call     0x140efd3c0
0000000142cf2e78  488d4e58             lea      rcx, [rsi + 0x58]
0000000142cf2e7c  e83fa520fe           call     0x140efd3c0
0000000142cf2e81  488d8e80000000       lea      rcx, [rsi + 0x80]
0000000142cf2e88  e833a520fe           call     0x140efd3c0
0000000142cf2e8d  488d8ea8000000       lea      rcx, [rsi + 0xa8]
0000000142cf2e94  e827a520fe           call     0x140efd3c0
0000000142cf2e99  33c9                 xor      ecx, ecx
0000000142cf2e9b  4c8936               mov      qword ptr [rsi], r14
0000000142cf2e9e  48c7460880000000     mov      qword ptr [rsi + 8], 0x80
0000000142cf2ea6  e855b0fbff           call     0x142cadf00
0000000142cf2eab  8b4e08               mov      ecx, dword ptr [rsi + 8]
0000000142cf2eae  488d2d4b7b2800       lea      rbp, [rip + 0x287b4b]
0000000142cf2eb5  c1e102               shl      ecx, 2
0000000142cf2eb8  4533c9               xor      r9d, r9d
0000000142cf2ebb  4c8bc5               mov      r8, rbp
0000000142cf2ebe  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cf2ec3  ba10000000           mov      edx, 0x10
0000000142cf2ec8  e813b0fbff           call     0x142cadee0
0000000142cf2ecd  488906               mov      qword ptr [rsi], rax
0000000142cf2ed0  418bce               mov      ecx, r14d
0000000142cf2ed3  4c897610             mov      qword ptr [rsi + 0x10], r14
0000000142cf2ed7  48c7461880000000     mov      qword ptr [rsi + 0x18], 0x80
0000000142cf2edf  e81cb0fbff           call     0x142cadf00
0000000142cf2ee4  8b4e18               mov      ecx, dword ptr [rsi + 0x18]
0000000142cf2ee7  4533c9               xor      r9d, r9d
0000000142cf2eea  c1e103               shl      ecx, 3
0000000142cf2eed  4c8bc5               mov      r8, rbp
0000000142cf2ef0  ba10000000           mov      edx, 0x10
0000000142cf2ef5  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cf2efa  e8e1affbff           call     0x142cadee0
0000000142cf2eff  48894610             mov      qword ptr [rsi + 0x10], rax
0000000142cf2f03  488d8e80000000       lea      rcx, [rsi + 0x80]
0000000142cf2f0a  c74620ffffffff       mov      dword ptr [rsi + 0x20], 0xffffffff
0000000142cf2f11  4c897624             mov      qword ptr [rsi + 0x24], r14
0000000142cf2f15  e8e687fcff           call     0x142cbb700
0000000142cf2f1a  488d4e58             lea      rcx, [rsi + 0x58]
0000000142cf2f1e  e8dd87fcff           call     0x142cbb700
0000000142cf2f23  488d4e30             lea      rcx, [rsi + 0x30]
0000000142cf2f27  e8d487fcff           call     0x142cbb700
0000000142cf2f2c  488d8ea8000000       lea      rcx, [rsi + 0xa8]
0000000142cf2f33  e8c887fcff           call     0x142cbb700
0000000142cf2f38  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf2f3d  488bc6               mov      rax, rsi
0000000142cf2f40  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142cf2f45  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000142cf2f4a  4489b6d0000000       mov      dword ptr [rsi + 0xd0], r14d
0000000142cf2f51  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cf2f56  4883c430             add      rsp, 0x30
0000000142cf2f5a  415e                 pop      r14
0000000142cf2f5c  c3                   ret      
