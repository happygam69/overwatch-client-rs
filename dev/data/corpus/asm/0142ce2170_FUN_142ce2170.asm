; 0x142ce2170..0x142ce2508 linear .pdata disassembly
0000000142ce2170  4c8bdc               mov      r11, rsp
0000000142ce2173  55                   push     rbp
0000000142ce2174  56                   push     rsi
0000000142ce2175  57                   push     rdi
0000000142ce2176  4155                 push     r13
0000000142ce2178  4156                 push     r14
0000000142ce217a  4157                 push     r15
0000000142ce217c  498dabf8feffff       lea      rbp, [r11 - 0x108]
0000000142ce2183  4881ecd8010000       sub      rsp, 0x1d8
0000000142ce218a  410f297ba8           movaps   xmmword ptr [r11 - 0x58], xmm7
0000000142ce218f  450f294398           movaps   xmmword ptr [r11 - 0x68], xmm8
0000000142ce2194  450f294b88           movaps   xmmword ptr [r11 - 0x78], xmm9
0000000142ce2199  488b05a03dde00       mov      rax, qword ptr [rip + 0xde3da0]
0000000142ce21a0  4833c4               xor      rax, rsp
0000000142ce21a3  48898580000000       mov      qword ptr [rbp + 0x80], rax
0000000142ce21aa  0f10a9f0010000       movups   xmm5, xmmword ptr [rcx + 0x1f0]
0000000142ce21b1  4533ed               xor      r13d, r13d
0000000142ce21b4  0f10a1e0010000       movups   xmm4, xmmword ptr [rcx + 0x1e0]
0000000142ce21bb  0f28dd               movaps   xmm3, xmm5
0000000142ce21be  410f1008             movups   xmm1, xmmword ptr [r8]
0000000142ce21c2  488bf9               mov      rdi, rcx
0000000142ce21c5  660f6f1523412c00     movdqa   xmm2, xmmword ptr [rip + 0x2c4123]
0000000142ce21cd  0f5ccc               subps    xmm1, xmm4
0000000142ce21d0  0f5e9100020000       divps    xmm2, xmmword ptr [rcx + 0x200]
0000000142ce21d7  4532ff               xor      r15b, r15b
0000000142ce21da  b9ffff0000           mov      ecx, 0xffff
0000000142ce21df  4c8bf2               mov      r14, rdx
0000000142ce21e2  4c896d30             mov      qword ptr [rbp + 0x30], r13
0000000142ce21e6  418bf5               mov      esi, r13d
0000000142ce21e9  44896d38             mov      dword ptr [rbp + 0x38], r13d
0000000142ce21ed  66894d70             mov      word ptr [rbp + 0x70], cx
0000000142ce21f1  44886d72             mov      byte ptr [rbp + 0x72], r13b
0000000142ce21f5  410f107820           movups   xmm7, xmmword ptr [r8 + 0x20]
0000000142ce21fa  0f28c1               movaps   xmm0, xmm1
0000000142ce21fd  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ce2201  0f59c5               mulps    xmm0, xmm5
0000000142ce2204  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142ce2209  0f28f5               movaps   xmm6, xmm5
0000000142ce220c  0fc6f5c9             shufps   xmm6, xmm5, 0xc9
0000000142ce2210  440f28c6             movaps   xmm8, xmm6
0000000142ce2214  0fc6ddff             shufps   xmm3, xmm5, 0xff
0000000142ce2218  440f59c1             mulps    xmm8, xmm1
0000000142ce221c  440f5cc0             subps    xmm8, xmm0
0000000142ce2220  0f28c3               movaps   xmm0, xmm3
0000000142ce2223  0f59c1               mulps    xmm0, xmm1
0000000142ce2226  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142ce222b  440f58c0             addps    xmm8, xmm0
0000000142ce222f  410f28c0             movaps   xmm0, xmm8
0000000142ce2233  410fc6c0c9           shufps   xmm0, xmm8, 0xc9
0000000142ce2238  0f59c5               mulps    xmm0, xmm5
0000000142ce223b  440f59c6             mulps    xmm8, xmm6
0000000142ce223f  440f5cc0             subps    xmm8, xmm0
0000000142ce2243  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142ce2248  450f58c0             addps    xmm8, xmm8
0000000142ce224c  440f58c1             addps    xmm8, xmm1
0000000142ce2250  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142ce2255  0f5ccc               subps    xmm1, xmm4
0000000142ce2258  440f59c2             mulps    xmm8, xmm2
0000000142ce225c  0f28c1               movaps   xmm0, xmm1
0000000142ce225f  440f28c9             movaps   xmm9, xmm1
0000000142ce2263  440f59ce             mulps    xmm9, xmm6
0000000142ce2267  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ce226b  0f59c5               mulps    xmm0, xmm5
0000000142ce226e  440f5cc8             subps    xmm9, xmm0
0000000142ce2272  0f28c1               movaps   xmm0, xmm1
0000000142ce2275  0f59c3               mulps    xmm0, xmm3
0000000142ce2278  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce227d  440f58c8             addps    xmm9, xmm0
0000000142ce2281  410f28c1             movaps   xmm0, xmm9
0000000142ce2285  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142ce228a  440f59ce             mulps    xmm9, xmm6
0000000142ce228e  410f2873b8           movaps   xmm6, xmmword ptr [r11 - 0x48]
0000000142ce2293  0f59c5               mulps    xmm0, xmm5
0000000142ce2296  440f5cc8             subps    xmm9, xmm0
0000000142ce229a  0f2805afaa2a00       movaps   xmm0, xmmword ptr [rip + 0x2aaaaf]
0000000142ce22a1  0f294540             movaps   xmmword ptr [rbp + 0x40], xmm0
0000000142ce22a5  0f280504ae9000       movaps   xmm0, xmmword ptr [rip + 0x90ae04]
0000000142ce22ac  0f294560             movaps   xmmword ptr [rbp + 0x60], xmm0
0000000142ce22b0  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce22b5  450f58c9             addps    xmm9, xmm9
0000000142ce22b9  440f58c9             addps    xmm9, xmm1
0000000142ce22bd  0f280d3c272a00       movaps   xmm1, xmmword ptr [rip + 0x2a273c]
0000000142ce22c4  0f294d50             movaps   xmmword ptr [rbp + 0x50], xmm1
0000000142ce22c8  440f59ca             mulps    xmm9, xmm2
0000000142ce22cc  66443bafe8000000     cmp      r13w, word ptr [rdi + 0xe8]
0000000142ce22d4  0f8df7010000         jge      0x142ce24d1
0000000142ce22da  49895b20             mov      qword ptr [r11 + 0x20], rbx
0000000142ce22de  418bdd               mov      ebx, r13d
0000000142ce22e1  4d8963c8             mov      qword ptr [r11 - 0x38], r12
0000000142ce22e5  41bcffffffff         mov      r12d, 0xffffffff
0000000142ce22eb  0f1f440000           nop      dword ptr [rax + rax]
0000000142ce22f0  488b4770             mov      rax, qword ptr [rdi + 0x70]
0000000142ce22f4  480fbf1418           movsx    rdx, word ptr [rax + rbx]
0000000142ce22f9  4c0fbf441802         movsx    r8, word ptr [rax + rbx + 2]
0000000142ce22ff  4c0fbf4c1804         movsx    r9, word ptr [rax + rbx + 4]
0000000142ce2305  488bc2               mov      rax, rdx
0000000142ce2308  66894df4             mov      word ptr [rbp - 0xc], cx
0000000142ce230c  488d542420           lea      rdx, [rsp + 0x20]
0000000142ce2311  488b8f10010000       mov      rcx, qword ptr [rdi + 0x110]
0000000142ce2318  4803c0               add      rax, rax
0000000142ce231b  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142ce2320  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142ce2325  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ce232a  4489642450           mov      dword ptr [rsp + 0x50], r12d
0000000142ce232f  44896c2454           mov      dword ptr [rsp + 0x54], r13d
0000000142ce2334  664489642458         mov      word ptr [rsp + 0x58], r12w
0000000142ce233a  4c896c245c           mov      qword ptr [rsp + 0x5c], r13
0000000142ce233f  440f294500           movaps   xmmword ptr [rbp], xmm8
0000000142ce2344  440f294d10           movaps   xmmword ptr [rbp + 0x10], xmm9
0000000142ce2349  0f297d20             movaps   xmmword ptr [rbp + 0x20], xmm7
0000000142ce234d  448965ec             mov      dword ptr [rbp - 0x14], r12d
0000000142ce2351  48c745d0ffffffff     mov      qword ptr [rbp - 0x30], 0xffffffffffffffff
0000000142ce2359  48c745d8ffffffff     mov      qword ptr [rbp - 0x28], 0xffffffffffffffff
0000000142ce2361  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
0000000142ce2365  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142ce2369  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142ce236d  48c745e0ffffffff     mov      qword ptr [rbp - 0x20], 0xffffffffffffffff
0000000142ce2375  6644896de8           mov      word ptr [rbp - 0x18], r13w
0000000142ce237a  44886dea             mov      byte ptr [rbp - 0x16], r13b
0000000142ce237e  44896df0             mov      dword ptr [rbp - 0x10], r13d
0000000142ce2382  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142ce2386  498bc0               mov      rax, r8
0000000142ce2389  4803c0               add      rax, rax
0000000142ce238c  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142ce2391  4c8d4500             lea      r8, [rbp]
0000000142ce2395  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142ce2399  498bc1               mov      rax, r9
0000000142ce239c  4803c0               add      rax, rax
0000000142ce239f  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142ce23a3  0f1004c1             movups   xmm0, xmmword ptr [rcx + rax*8]
0000000142ce23a7  488d4c2470           lea      rcx, [rsp + 0x70]
0000000142ce23ac  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142ce23b0  e8dbc9feff           call     0x142cced90
0000000142ce23b5  84c0                 test     al, al
0000000142ce23b7  0f84e2000000         je       0x142ce249f
0000000142ce23bd  0f1097f0010000       movups   xmm2, xmmword ptr [rdi + 0x1f0]
0000000142ce23c4  41b701               mov      r15b, 1
0000000142ce23c7  0f28642420           movaps   xmm4, xmmword ptr [rsp + 0x20]
0000000142ce23cc  0f28da               movaps   xmm3, xmm2
0000000142ce23cf  0f59a700020000       mulps    xmm4, xmmword ptr [rdi + 0x200]
0000000142ce23d6  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000142ce23db  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce23df  0f28c3               movaps   xmm0, xmm3
0000000142ce23e2  0f59c4               mulps    xmm0, xmm4
0000000142ce23e5  0f28cc               movaps   xmm1, xmm4
0000000142ce23e8  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce23ec  0f59ca               mulps    xmm1, xmm2
0000000142ce23ef  0f5cc8               subps    xmm1, xmm0
0000000142ce23f2  0f28c2               movaps   xmm0, xmm2
0000000142ce23f5  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce23f9  0f59c4               mulps    xmm0, xmm4
0000000142ce23fc  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce2400  0f58c1               addps    xmm0, xmm1
0000000142ce2403  0f28c8               movaps   xmm1, xmm0
0000000142ce2406  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce240a  0f59ca               mulps    xmm1, xmm2
0000000142ce240d  0f59c3               mulps    xmm0, xmm3
0000000142ce2410  0f5cc8               subps    xmm1, xmm0
0000000142ce2413  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce2417  0f58c9               addps    xmm1, xmm1
0000000142ce241a  0f58cc               addps    xmm1, xmm4
0000000142ce241d  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142ce2422  0f588fe0010000       addps    xmm1, xmmword ptr [rdi + 0x1e0]
0000000142ce2429  410f110e             movups   xmmword ptr [r14], xmm1
0000000142ce242d  0f28cc               movaps   xmm1, xmm4
0000000142ce2430  0f1097f0010000       movups   xmm2, xmmword ptr [rdi + 0x1f0]
0000000142ce2437  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce243b  0f28da               movaps   xmm3, xmm2
0000000142ce243e  0f59ca               mulps    xmm1, xmm2
0000000142ce2441  41897630             mov      dword ptr [r14 + 0x30], esi
0000000142ce2445  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce2449  0f28c3               movaps   xmm0, xmm3
0000000142ce244c  45896e34             mov      dword ptr [r14 + 0x34], r13d
0000000142ce2450  0f59c4               mulps    xmm0, xmm4
0000000142ce2453  6645896638           mov      word ptr [r14 + 0x38], r12w
0000000142ce2458  0f5cc8               subps    xmm1, xmm0
0000000142ce245b  0f28c2               movaps   xmm0, xmm2
0000000142ce245e  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce2462  0f59c4               mulps    xmm0, xmm4
0000000142ce2465  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce2469  0f58c1               addps    xmm0, xmm1
0000000142ce246c  0f28c8               movaps   xmm1, xmm0
0000000142ce246f  0f59d8               mulps    xmm3, xmm0
0000000142ce2472  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce2476  0f59ca               mulps    xmm1, xmm2
0000000142ce2479  0f5ccb               subps    xmm1, xmm3
0000000142ce247c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce2480  0f58c9               addps    xmm1, xmm1
0000000142ce2483  0f58cc               addps    xmm1, xmm4
0000000142ce2486  410f114e10           movups   xmmword ptr [r14 + 0x10], xmm1
0000000142ce248b  0fbf87e8000000       movsx    eax, word ptr [rdi + 0xe8]
0000000142ce2492  41894640             mov      dword ptr [r14 + 0x40], eax
0000000142ce2496  45896e3c             mov      dword ptr [r14 + 0x3c], r13d
0000000142ce249a  410f117e20           movups   xmmword ptr [r14 + 0x20], xmm7
0000000142ce249f  0fbf87e8000000       movsx    eax, word ptr [rdi + 0xe8]
0000000142ce24a6  ffc6                 inc      esi
0000000142ce24a8  4883c306             add      rbx, 6
0000000142ce24ac  3bf0                 cmp      esi, eax
0000000142ce24ae  7d11                 jge      0x142ce24c1
0000000142ce24b0  0f280d49252a00       movaps   xmm1, xmmword ptr [rip + 0x2a2549]
0000000142ce24b7  b9ffff0000           mov      ecx, 0xffff
0000000142ce24bc  e92ffeffff           jmp      0x142ce22f0
0000000142ce24c1  4c8ba424d0010000     mov      r12, qword ptr [rsp + 0x1d0]
0000000142ce24c9  488b9c2428020000     mov      rbx, qword ptr [rsp + 0x228]
0000000142ce24d1  410fb6c7             movzx    eax, r15b
0000000142ce24d5  488b8d80000000       mov      rcx, qword ptr [rbp + 0x80]
0000000142ce24dc  4833cc               xor      rcx, rsp
0000000142ce24df  e85c189eff           call     0x1426c3d40
0000000142ce24e4  4c8d9c24d8010000     lea      r11, [rsp + 0x1d8]
0000000142ce24ec  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142ce24f1  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142ce24f6  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142ce24fb  498be3               mov      rsp, r11
0000000142ce24fe  415f                 pop      r15
0000000142ce2500  415e                 pop      r14
0000000142ce2502  415d                 pop      r13
0000000142ce2504  5f                   pop      rdi
0000000142ce2505  5e                   pop      rsi
0000000142ce2506  5d                   pop      rbp
0000000142ce2507  c3                   ret      
