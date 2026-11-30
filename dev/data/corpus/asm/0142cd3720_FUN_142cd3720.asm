; 0x142cd3720..0x142cd37c6 linear .pdata disassembly
0000000142cd3720  4883ec28             sub      rsp, 0x28
0000000142cd3724  8b4130               mov      eax, dword ptr [rcx + 0x30]
0000000142cd3727  0f281de2979100       movaps   xmm3, xmmword ptr [rip + 0x9197e2]
0000000142cd372e  660f6f256ae02a00     movdqa   xmm4, xmmword ptr [rip + 0x2ae06a]
0000000142cd3736  4c8b4910             mov      r9, qword ptr [rcx + 0x10]
0000000142cd373a  0f57e3               xorps    xmm4, xmm3
0000000142cd373d  85c0                 test     eax, eax
0000000142cd373f  7e5d                 jle      0x142cd379e
0000000142cd3741  410f106820           movups   xmm5, xmmword ptr [r8 + 0x20]
0000000142cd3746  8bc8                 mov      ecx, eax
0000000142cd3748  0f29742410           movaps   xmmword ptr [rsp + 0x10], xmm6
0000000142cd374d  410f1030             movups   xmm6, xmmword ptr [r8]
0000000142cd3751  0f293c24             movaps   xmmword ptr [rsp], xmm7
0000000142cd3755  410f107810           movups   xmm7, xmmword ptr [r8 + 0x10]
0000000142cd375a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd3760  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142cd3764  4983c110             add      r9, 0x10
0000000142cd3768  0f28d1               movaps   xmm2, xmm1
0000000142cd376b  0f28c1               movaps   xmm0, xmm1
0000000142cd376e  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cd3772  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cd3776  0f59d7               mulps    xmm2, xmm7
0000000142cd3779  0f59c6               mulps    xmm0, xmm6
0000000142cd377c  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd3780  0f59cd               mulps    xmm1, xmm5
0000000142cd3783  0f58d0               addps    xmm2, xmm0
0000000142cd3786  0f58d1               addps    xmm2, xmm1
0000000142cd3789  0f5dda               minps    xmm3, xmm2
0000000142cd378c  0f5fe2               maxps    xmm4, xmm2
0000000142cd378f  4883e901             sub      rcx, 1
0000000142cd3793  75cb                 jne      0x142cd3760
0000000142cd3795  0f283c24             movaps   xmm7, xmmword ptr [rsp]
0000000142cd3799  0f28742410           movaps   xmm6, xmmword ptr [rsp + 0x10]
0000000142cd379e  410f104030           movups   xmm0, xmmword ptr [r8 + 0x30]
0000000142cd37a3  488bc2               mov      rax, rdx
0000000142cd37a6  0f5c1d13a94400       subps    xmm3, xmmword ptr [rip + 0x44a913]
0000000142cd37ad  0f58d8               addps    xmm3, xmm0
0000000142cd37b0  0f58c4               addps    xmm0, xmm4
0000000142cd37b3  0f111a               movups   xmmword ptr [rdx], xmm3
0000000142cd37b6  0f580503a94400       addps    xmm0, xmmword ptr [rip + 0x44a903]
0000000142cd37bd  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142cd37c1  4883c428             add      rsp, 0x28
0000000142cd37c5  c3                   ret      
