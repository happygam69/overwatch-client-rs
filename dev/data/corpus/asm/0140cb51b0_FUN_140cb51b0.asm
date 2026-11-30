; 0x140cb51b0..0x140cb534c linear .pdata disassembly
0000000140cb51b0  4053                 push     rbx
0000000140cb51b2  4883ec30             sub      rsp, 0x30
0000000140cb51b6  448b91d0100000       mov      r10d, dword ptr [rcx + 0x10d0]
0000000140cb51bd  498bd9               mov      rbx, r9
0000000140cb51c0  f30f108a84000000     movss    xmm1, dword ptr [rdx + 0x84]
0000000140cb51c8  4183e202             and      r10d, 2
0000000140cb51cc  80ba9b00000000       cmp      byte ptr [rdx + 0x9b], 0
0000000140cb51d3  4d8bc8               mov      r9, r8
0000000140cb51d6  4c8bd9               mov      r11, rcx
0000000140cb51d9  0f57ed               xorps    xmm5, xmm5
0000000140cb51dc  745d                 je       0x140cb523b
0000000140cb51de  0f2fcd               comiss   xmm1, xmm5
0000000140cb51e1  760c                 jbe      0x140cb51ef
0000000140cb51e3  b8dc050000           mov      eax, 0x5dc
0000000140cb51e8  b9d0050000           mov      ecx, 0x5d0
0000000140cb51ed  eb0a                 jmp      0x140cb51f9
0000000140cb51ef  b8e0050000           mov      eax, 0x5e0
0000000140cb51f4  b9d4050000           mov      ecx, 0x5d4
0000000140cb51f9  4585d2               test     r10d, r10d
0000000140cb51fc  41b8d8050000         mov      r8d, 0x5d8
0000000140cb5202  480f44c1             cmove    rax, rcx
0000000140cb5206  b9e4050000           mov      ecx, 0x5e4
0000000140cb520b  410f44c8             cmove    ecx, r8d
0000000140cb520f  f3420f590c18         mulss    xmm1, dword ptr [rax + r11]
0000000140cb5215  f3420f102419         movss    xmm4, dword ptr [rcx + r11]
0000000140cb521b  f30f59a280000000     mulss    xmm4, dword ptr [rdx + 0x80]
0000000140cb5223  0f28c1               movaps   xmm0, xmm1
0000000140cb5226  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cb522a  0f594240             mulps    xmm0, xmmword ptr [rdx + 0x40]
0000000140cb522e  0fc6e400             shufps   xmm4, xmm4, 0
0000000140cb5232  0f596250             mulps    xmm4, xmmword ptr [rdx + 0x50]
0000000140cb5236  0f58e0               addps    xmm4, xmm0
0000000140cb5239  eb6a                 jmp      0x140cb52a5
0000000140cb523b  0f2fcd               comiss   xmm1, xmm5
0000000140cb523e  760c                 jbe      0x140cb524c
0000000140cb5240  b8dc050000           mov      eax, 0x5dc
0000000140cb5245  b9d0050000           mov      ecx, 0x5d0
0000000140cb524a  eb0a                 jmp      0x140cb5256
0000000140cb524c  b8e0050000           mov      eax, 0x5e0
0000000140cb5251  b9d4050000           mov      ecx, 0x5d4
0000000140cb5256  4585d2               test     r10d, r10d
0000000140cb5259  c744242400000000     mov      dword ptr [rsp + 0x24], 0
0000000140cb5261  41b8d8050000         mov      r8d, 0x5d8
0000000140cb5267  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000140cb526f  0f28642420           movaps   xmm4, xmmword ptr [rsp + 0x20]
0000000140cb5274  480f44c1             cmove    rax, rcx
0000000140cb5278  b9e4050000           mov      ecx, 0x5e4
0000000140cb527d  410f44c8             cmove    ecx, r8d
0000000140cb5281  f3420f590c18         mulss    xmm1, dword ptr [rax + r11]
0000000140cb5287  f3420f100419         movss    xmm0, dword ptr [rcx + r11]
0000000140cb528d  f30f598280000000     mulss    xmm0, dword ptr [rdx + 0x80]
0000000140cb5295  f30f10e0             movss    xmm4, xmm0
0000000140cb5299  0fc6e4d2             shufps   xmm4, xmm4, 0xd2
0000000140cb529d  f30f10e1             movss    xmm4, xmm1
0000000140cb52a1  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000140cb52a5  0f28d4               movaps   xmm2, xmm4
0000000140cb52a8  410f1121             movups   xmmword ptr [r9], xmm4
0000000140cb52ac  0fc6d255             shufps   xmm2, xmm2, 0x55
0000000140cb52b0  0f28c4               movaps   xmm0, xmm4
0000000140cb52b3  f30f59d2             mulss    xmm2, xmm2
0000000140cb52b7  0f28cc               movaps   xmm1, xmm4
0000000140cb52ba  f30f59c4             mulss    xmm0, xmm4
0000000140cb52be  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb52c2  f30f59c9             mulss    xmm1, xmm1
0000000140cb52c6  f30f58d0             addss    xmm2, xmm0
0000000140cb52ca  f30f58d1             addss    xmm2, xmm1
0000000140cb52ce  0f2f15fb572c02       comiss   xmm2, dword ptr [rip + 0x22c57fb]
0000000140cb52d5  730c                 jae      0x140cb52e3
0000000140cb52d7  c703000080bf         mov      dword ptr [rbx], 0xbf800000
0000000140cb52dd  4883c430             add      rsp, 0x30
0000000140cb52e1  5b                   pop      rbx
0000000140cb52e2  c3                   ret      
0000000140cb52e3  0f28da               movaps   xmm3, xmm2
0000000140cb52e6  0f2815f3b44502       movaps   xmm2, xmmword ptr [rip + 0x245b4f3]
0000000140cb52ed  0fc6db00             shufps   xmm3, xmm3, 0
0000000140cb52f1  0f52cb               rsqrtps  xmm1, xmm3
0000000140cb52f4  0f28c1               movaps   xmm0, xmm1
0000000140cb52f7  0f59c1               mulps    xmm0, xmm1
0000000140cb52fa  0f590dffb44502       mulps    xmm1, xmmword ptr [rip + 0x245b4ff]
0000000140cb5301  0f59c3               mulps    xmm0, xmm3
0000000140cb5304  0f5cd0               subps    xmm2, xmm0
0000000140cb5307  0f59d1               mulps    xmm2, xmm1
0000000140cb530a  0f28c2               movaps   xmm0, xmm2
0000000140cb530d  0f59d3               mulps    xmm2, xmm3
0000000140cb5310  0f59c4               mulps    xmm0, xmm4
0000000140cb5313  0f2fd5               comiss   xmm2, xmm5
0000000140cb5316  410f1101             movups   xmmword ptr [r9], xmm0
0000000140cb531a  f30f1113             movss    dword ptr [rbx], xmm2
0000000140cb531e  7626                 jbe      0x140cb5346
0000000140cb5320  f30f101dbc572c02     movss    xmm3, dword ptr [rip + 0x22c57bc]
0000000140cb5328  4d8bc1               mov      r8, r9
0000000140cb532b  498bcb               mov      rcx, r11
0000000140cb532e  e8ad21ffff           call     0x140ca74e0
0000000140cb5333  0f57d2               xorps    xmm2, xmm2
0000000140cb5336  f30f10d0             movss    xmm2, xmm0
0000000140cb533a  f30f1003             movss    xmm0, dword ptr [rbx]
0000000140cb533e  f30f5dc2             minss    xmm0, xmm2
0000000140cb5342  f30f1103             movss    dword ptr [rbx], xmm0
0000000140cb5346  4883c430             add      rsp, 0x30
0000000140cb534a  5b                   pop      rbx
0000000140cb534b  c3                   ret      
