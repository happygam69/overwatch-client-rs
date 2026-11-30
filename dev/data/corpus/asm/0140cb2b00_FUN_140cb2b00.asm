; 0x140cb2b00..0x140cb2d61 linear .pdata disassembly
0000000140cb2b00  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cb2b05  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000140cb2b0a  57                   push     rdi
0000000140cb2b0b  4883ec50             sub      rsp, 0x50
0000000140cb2b0f  488db9d0100000       lea      rdi, [rcx + 0x10d0]
0000000140cb2b16  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cb2b1b  f7070c008000         test     dword ptr [rdi], 0x80000c
0000000140cb2b21  0f28f2               movaps   xmm6, xmm2
0000000140cb2b24  488bea               mov      rbp, rdx
0000000140cb2b27  488bd9               mov      rbx, rcx
0000000140cb2b2a  7442                 je       0x140cb2b6e
0000000140cb2b2c  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb2b31  e89a47ffff           call     0x140ca72d0
0000000140cb2b36  0f28ce               movaps   xmm1, xmm6
0000000140cb2b39  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb2b3e  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb2b42  488bcf               mov      rcx, rdi
0000000140cb2b45  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cb2b48  810f00000008         or       dword ptr [rdi], 0x8000000
0000000140cb2b4e  0f108730040000       movups   xmm0, xmmword ptr [rdi + 0x430]
0000000140cb2b55  0f58c1               addps    xmm0, xmm1
0000000140cb2b58  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000140cb2b5d  0f118730040000       movups   xmmword ptr [rdi + 0x430], xmm0
0000000140cb2b64  e87768feff           call     0x140c993e0
0000000140cb2b69  e9de010000           jmp      0x140cb2d4c
0000000140cb2b6e  f30f10055e7f2c02     movss    xmm0, dword ptr [rip + 0x22c7f5e]
0000000140cb2b76  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000140cb2b7b  488db11c060000       lea      rsi, [rcx + 0x61c]
0000000140cb2b82  0f2f06               comiss   xmm0, dword ptr [rsi]
0000000140cb2b85  7214                 jb       0x140cb2b9b
0000000140cb2b87  0f2f8120060000       comiss   xmm0, dword ptr [rcx + 0x620]
0000000140cb2b8e  0f83b3010000         jae      0x140cb2d47
0000000140cb2b94  488db11c060000       lea      rsi, [rcx + 0x61c]
0000000140cb2b9b  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb2ba0  e82b47ffff           call     0x140ca72d0
0000000140cb2ba5  0f105510             movups   xmm2, xmmword ptr [rbp + 0x10]
0000000140cb2ba9  0f57e4               xorps    xmm4, xmm4
0000000140cb2bac  0f282d2ddc4502       movaps   xmm5, xmmword ptr [rip + 0x245dc2d]
0000000140cb2bb3  0fc6f600             shufps   xmm6, xmm6, 0
0000000140cb2bb7  0f5930               mulps    xmm6, xmmword ptr [rax]
0000000140cb2bba  0f59d6               mulps    xmm2, xmm6
0000000140cb2bbd  0f28ca               movaps   xmm1, xmm2
0000000140cb2bc0  0f28c2               movaps   xmm0, xmm2
0000000140cb2bc3  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb2bc7  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb2bcb  0f58c1               addps    xmm0, xmm1
0000000140cb2bce  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb2bd2  0f58c2               addps    xmm0, xmm2
0000000140cb2bd5  0f28c0               movaps   xmm0, xmm0
0000000140cb2bd8  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2bdc  0f594510             mulps    xmm0, xmmword ptr [rbp + 0x10]
0000000140cb2be0  0f5cf0               subps    xmm6, xmm0
0000000140cb2be3  0f28ce               movaps   xmm1, xmm6
0000000140cb2be6  0f59ce               mulps    xmm1, xmm6
0000000140cb2be9  0f28d1               movaps   xmm2, xmm1
0000000140cb2bec  0f28c1               movaps   xmm0, xmm1
0000000140cb2bef  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2bf3  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2bf7  0f58d0               addps    xmm2, xmm0
0000000140cb2bfa  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2bfe  0f58d1               addps    xmm2, xmm1
0000000140cb2c01  0f2f15c87e2c02       comiss   xmm2, dword ptr [rip + 0x22c7ec8]
0000000140cb2c08  7630                 jbe      0x140cb2c3a
0000000140cb2c0a  f30f10e2             movss    xmm4, xmm2
0000000140cb2c0e  0f28d5               movaps   xmm2, xmm5
0000000140cb2c11  0f28dc               movaps   xmm3, xmm4
0000000140cb2c14  0f28cc               movaps   xmm1, xmm4
0000000140cb2c17  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cb2c1b  0f28c3               movaps   xmm0, xmm3
0000000140cb2c1e  f30f59c3             mulss    xmm0, xmm3
0000000140cb2c22  f30f591dd6db4502     mulss    xmm3, dword ptr [rip + 0x245dbd6]
0000000140cb2c2a  f30f59c8             mulss    xmm1, xmm0
0000000140cb2c2e  f30f5cd1             subss    xmm2, xmm1
0000000140cb2c32  f30f59d3             mulss    xmm2, xmm3
0000000140cb2c36  f30f59e2             mulss    xmm4, xmm2
0000000140cb2c3a  0f109bc0000000       movups   xmm3, xmmword ptr [rbx + 0xc0]
0000000140cb2c41  0f28d3               movaps   xmm2, xmm3
0000000140cb2c44  0f59d6               mulps    xmm2, xmm6
0000000140cb2c47  0f28ca               movaps   xmm1, xmm2
0000000140cb2c4a  0f28c2               movaps   xmm0, xmm2
0000000140cb2c4d  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb2c51  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb2c55  0f58c1               addps    xmm0, xmm1
0000000140cb2c58  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb2c5c  0f58c2               addps    xmm0, xmm2
0000000140cb2c5f  0f28c0               movaps   xmm0, xmm0
0000000140cb2c62  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2c66  0f59c3               mulps    xmm0, xmm3
0000000140cb2c69  0f5cf0               subps    xmm6, xmm0
0000000140cb2c6c  0f28d6               movaps   xmm2, xmm6
0000000140cb2c6f  0f28c6               movaps   xmm0, xmm6
0000000140cb2c72  0fc6d655             shufps   xmm2, xmm6, 0x55
0000000140cb2c76  0f28ce               movaps   xmm1, xmm6
0000000140cb2c79  f30f59d2             mulss    xmm2, xmm2
0000000140cb2c7d  f30f59c6             mulss    xmm0, xmm6
0000000140cb2c81  0fc6ceaa             shufps   xmm1, xmm6, 0xaa
0000000140cb2c85  f30f59c9             mulss    xmm1, xmm1
0000000140cb2c89  f30f58d0             addss    xmm2, xmm0
0000000140cb2c8d  f30f58d1             addss    xmm2, xmm1
0000000140cb2c91  0f2f15387e2c02       comiss   xmm2, dword ptr [rip + 0x22c7e38]
0000000140cb2c98  7244                 jb       0x140cb2cde
0000000140cb2c9a  0f28ce               movaps   xmm1, xmm6
0000000140cb2c9d  0f59ce               mulps    xmm1, xmm6
0000000140cb2ca0  0f28d1               movaps   xmm2, xmm1
0000000140cb2ca3  0f28c1               movaps   xmm0, xmm1
0000000140cb2ca6  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2caa  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2cae  0f58d0               addps    xmm2, xmm0
0000000140cb2cb1  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2cb5  0f58d1               addps    xmm2, xmm1
0000000140cb2cb8  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb2cbb  0f28c1               movaps   xmm0, xmm1
0000000140cb2cbe  0f59c1               mulps    xmm0, xmm1
0000000140cb2cc1  0f590d38db4502       mulps    xmm1, xmmword ptr [rip + 0x245db38]
0000000140cb2cc8  0f59c2               mulps    xmm0, xmm2
0000000140cb2ccb  0f5ce8               subps    xmm5, xmm0
0000000140cb2cce  0f28c4               movaps   xmm0, xmm4
0000000140cb2cd1  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2cd5  0f59e9               mulps    xmm5, xmm1
0000000140cb2cd8  0f59f5               mulps    xmm6, xmm5
0000000140cb2cdb  0f59f0               mulps    xmm6, xmm0
0000000140cb2cde  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140cb2ce3  488bd5               mov      rdx, rbp
0000000140cb2ce6  4c8d442420           lea      r8, [rsp + 0x20]
0000000140cb2ceb  488bcb               mov      rcx, rbx
0000000140cb2cee  e8bd240000           call     0x140cb51b0
0000000140cb2cf3  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000140cb2cf8  0f59ce               mulps    xmm1, xmm6
0000000140cb2cfb  0f28d1               movaps   xmm2, xmm1
0000000140cb2cfe  0f28c1               movaps   xmm0, xmm1
0000000140cb2d01  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb2d05  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb2d09  0f58d0               addps    xmm2, xmm0
0000000140cb2d0c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb2d10  0f58d1               addps    xmm2, xmm1
0000000140cb2d13  0f2f151adb4502       comiss   xmm2, dword ptr [rip + 0x245db1a]
0000000140cb2d1a  730a                 jae      0x140cb2d26
0000000140cb2d1c  f30f108320060000     movss    xmm0, dword ptr [rbx + 0x620]
0000000140cb2d24  eb04                 jmp      0x140cb2d2a
0000000140cb2d26  f30f1006             movss    xmm0, dword ptr [rsi]
0000000140cb2d2a  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb2d2e  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cb2d35  0f59f0               mulps    xmm6, xmm0
0000000140cb2d38  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb2d3d  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140cb2d42  e89966feff           call     0x140c993e0
0000000140cb2d47  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140cb2d4c  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000140cb2d51  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
0000000140cb2d56  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cb2d5b  4883c450             add      rsp, 0x50
0000000140cb2d5f  5f                   pop      rdi
0000000140cb2d60  c3                   ret      
