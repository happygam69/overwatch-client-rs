; 0x141fe8090..0x141fe81cc linear .pdata disassembly
0000000141fe8090  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141fe8095  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000141fe809a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141fe809f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000141fe80a4  4156                 push     r14
0000000141fe80a6  4883ec20             sub      rsp, 0x20
0000000141fe80aa  4533f6               xor      r14d, r14d
0000000141fe80ad  8bea                 mov      ebp, edx
0000000141fe80af  488bf9               mov      rdi, rcx
0000000141fe80b2  4c397178             cmp      qword ptr [rcx + 0x78], r14
0000000141fe80b6  740f                 je       0x141fe80c7
0000000141fe80b8  488b4160             mov      rax, qword ptr [rcx + 0x60]
0000000141fe80bc  4883c160             add      rcx, 0x60
0000000141fe80c0  ff5008               call     qword ptr [rax + 8]
0000000141fe80c3  4c897778             mov      qword ptr [rdi + 0x78], r14
0000000141fe80c7  44897770             mov      dword ptr [rdi + 0x70], r14d
0000000141fe80cb  488b5740             mov      rdx, qword ptr [rdi + 0x40]
0000000141fe80cf  4885d2               test     rdx, rdx
0000000141fe80d2  741d                 je       0x141fe80f1
0000000141fe80d4  4439774c             cmp      dword ptr [rdi + 0x4c], r14d
0000000141fe80d8  7c17                 jl       0x141fe80f1
0000000141fe80da  488d0d379ca101       lea      rcx, [rip + 0x1a19c37]
0000000141fe80e1  e8aa0059fe           call     0x140578190
0000000141fe80e6  81674c00000080       and      dword ptr [rdi + 0x4c], 0x80000000
0000000141fe80ed  4c897740             mov      qword ptr [rdi + 0x40], r14
0000000141fe80f1  44897748             mov      dword ptr [rdi + 0x48], r14d
0000000141fe80f5  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000141fe80fc  488b8790000000       mov      rax, qword ptr [rdi + 0x90]
0000000141fe8103  ff5010               call     qword ptr [rax + 0x10]
0000000141fe8106  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000141fe810d  e88e72c9ff           call     0x141c7f3a0
0000000141fe8112  488d050756f900       lea      rax, [rip + 0xf95607]
0000000141fe8119  48894760             mov      qword ptr [rdi + 0x60], rax
0000000141fe811d  488b5750             mov      rdx, qword ptr [rdi + 0x50]
0000000141fe8121  4885d2               test     rdx, rdx
0000000141fe8124  741d                 je       0x141fe8143
0000000141fe8126  4439775c             cmp      dword ptr [rdi + 0x5c], r14d
0000000141fe812a  7c17                 jl       0x141fe8143
0000000141fe812c  488d0de59ba101       lea      rcx, [rip + 0x1a19be5]
0000000141fe8133  e8580059fe           call     0x140578190
0000000141fe8138  81675c00000080       and      dword ptr [rdi + 0x5c], 0x80000000
0000000141fe813f  4c897750             mov      qword ptr [rdi + 0x50], r14
0000000141fe8143  44897758             mov      dword ptr [rdi + 0x58], r14d
0000000141fe8147  488b5740             mov      rdx, qword ptr [rdi + 0x40]
0000000141fe814b  4885d2               test     rdx, rdx
0000000141fe814e  741d                 je       0x141fe816d
0000000141fe8150  4439774c             cmp      dword ptr [rdi + 0x4c], r14d
0000000141fe8154  7c17                 jl       0x141fe816d
0000000141fe8156  488d0dbb9ba101       lea      rcx, [rip + 0x1a19bbb]
0000000141fe815d  e82e0059fe           call     0x140578190
0000000141fe8162  81674c00000080       and      dword ptr [rdi + 0x4c], 0x80000000
0000000141fe8169  4c897740             mov      qword ptr [rdi + 0x40], r14
0000000141fe816d  44897748             mov      dword ptr [rdi + 0x48], r14d
0000000141fe8171  488b5710             mov      rdx, qword ptr [rdi + 0x10]
0000000141fe8175  4885d2               test     rdx, rdx
0000000141fe8178  741d                 je       0x141fe8197
0000000141fe817a  4439771c             cmp      dword ptr [rdi + 0x1c], r14d
0000000141fe817e  7c17                 jl       0x141fe8197
0000000141fe8180  488d0d919ba101       lea      rcx, [rip + 0x1a19b91]
0000000141fe8187  e8040059fe           call     0x140578190
0000000141fe818c  81671c00000080       and      dword ptr [rdi + 0x1c], 0x80000000
0000000141fe8193  4c897710             mov      qword ptr [rdi + 0x10], r14
0000000141fe8197  44897718             mov      dword ptr [rdi + 0x18], r14d
0000000141fe819b  40f6c501             test     bpl, 1
0000000141fe819f  740d                 je       0x141fe81ae
0000000141fe81a1  ba70020000           mov      edx, 0x270
0000000141fe81a6  488bcf               mov      rcx, rdi
0000000141fe81a9  e8e27dbcff           call     0x141baff90
0000000141fe81ae  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141fe81b3  488bc7               mov      rax, rdi
0000000141fe81b6  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000141fe81bb  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000141fe81c0  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fe81c5  4883c420             add      rsp, 0x20
0000000141fe81c9  415e                 pop      r14
0000000141fe81cb  c3                   ret      
