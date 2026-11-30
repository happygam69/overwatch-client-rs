; 0x142cf91f0..0x142cf999e linear .pdata disassembly
0000000142cf91f0  4c8bdc               mov      r11, rsp
0000000142cf91f3  53                   push     rbx
0000000142cf91f4  4881ec10010000       sub      rsp, 0x110
0000000142cf91fb  410f2973d8           movaps   xmmword ptr [r11 - 0x28], xmm6
0000000142cf9200  410f297bc8           movaps   xmmword ptr [r11 - 0x38], xmm7
0000000142cf9205  450f2943b8           movaps   xmmword ptr [r11 - 0x48], xmm8
0000000142cf920a  450f294ba8           movaps   xmmword ptr [r11 - 0x58], xmm9
0000000142cf920f  450f295398           movaps   xmmword ptr [r11 - 0x68], xmm10
0000000142cf9214  488b0525cddc00       mov      rax, qword ptr [rip + 0xdccd25]
0000000142cf921b  4833c4               xor      rax, rsp
0000000142cf921e  4889842490000000     mov      qword ptr [rsp + 0x90], rax
0000000142cf9226  488b01               mov      rax, qword ptr [rcx]
0000000142cf9229  488bd9               mov      rbx, rcx
0000000142cf922c  49896b10             mov      qword ptr [r11 + 0x10], rbp
0000000142cf9230  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000142cf9234  49897bf0             mov      qword ptr [r11 - 0x10], rdi
0000000142cf9238  33ff                 xor      edi, edi
0000000142cf923a  448bd7               mov      r10d, edi
0000000142cf923d  488bb088020000       mov      rsi, qword ptr [rax + 0x288]
0000000142cf9244  4d8973e8             mov      qword ptr [r11 - 0x18], r14
0000000142cf9248  39b9c0000000         cmp      dword ptr [rcx + 0xc0], edi
0000000142cf924e  0f8ebe020000         jle      0x142cf9512
0000000142cf9254  450f295b88           movaps   xmmword ptr [r11 - 0x78], xmm11
0000000142cf9259  8bd7                 mov      edx, edi
0000000142cf925b  66440f6f1d8cb93a00   movdqa   xmm11, xmmword ptr [rip + 0x3ab98c]
0000000142cf9264  448bdf               mov      r11d, edi
0000000142cf9267  448bc7               mov      r8d, edi
0000000142cf926a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf9270  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf9277  49630c03             movsxd   rcx, dword ptr [r11 + rax]
0000000142cf927b  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf9282  4c69c9c0010000       imul     r9, rcx, 0x1c0
0000000142cf9289  410f10443150         movups   xmm0, xmmword ptr [r9 + rsi + 0x50]
0000000142cf928f  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142cf9293  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf929a  410f10443160         movups   xmm0, xmmword ptr [r9 + rsi + 0x60]
0000000142cf92a0  0f11440210           movups   xmmword ptr [rdx + rax + 0x10], xmm0
0000000142cf92a5  4180bc31ac01000002   cmp      byte ptr [r9 + rsi + 0x1ac], 2
0000000142cf92ae  7558                 jne      0x142cf9308
0000000142cf92b0  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf92b7  0f280532197a00       movaps   xmm0, xmmword ptr [rip + 0x7a1932]
0000000142cf92be  410f110400           movups   xmmword ptr [r8 + rax], xmm0
0000000142cf92c3  0f280d36197a00       movaps   xmm1, xmmword ptr [rip + 0x7a1936]
0000000142cf92ca  410f114c0010         movups   xmmword ptr [r8 + rax + 0x10], xmm1
0000000142cf92d0  0f280539197a00       movaps   xmm0, xmmword ptr [rip + 0x7a1939]
0000000142cf92d7  410f11440020         movups   xmmword ptr [r8 + rax + 0x20], xmm0
0000000142cf92dd  0f280d3c197a00       movaps   xmm1, xmmword ptr [rip + 0x7a193c]
0000000142cf92e4  410f114c0030         movups   xmmword ptr [r8 + rax + 0x30], xmm1
0000000142cf92ea  0f28050fb72800       movaps   xmm0, xmmword ptr [rip + 0x28b70f]
0000000142cf92f1  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf92f8  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142cf92fc  0f2805fdb62800       movaps   xmm0, xmmword ptr [rip + 0x28b6fd]
0000000142cf9303  e9d9010000           jmp      0x142cf94e1
0000000142cf9308  410f10643120         movups   xmm4, xmmword ptr [r9 + rsi + 0x20]
0000000142cf930e  410f28eb             movaps   xmm5, xmm11
0000000142cf9312  0f28dc               movaps   xmm3, xmm4
0000000142cf9315  0f58dc               addps    xmm3, xmm4
0000000142cf9318  0f28d3               movaps   xmm2, xmm3
0000000142cf931b  0f28cb               movaps   xmm1, xmm3
0000000142cf931e  0fc6cbe6             shufps   xmm1, xmm3, 0xe6
0000000142cf9322  0f59d4               mulps    xmm2, xmm4
0000000142cf9325  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cf9329  0f28c2               movaps   xmm0, xmm2
0000000142cf932c  0fc6c2c1             shufps   xmm0, xmm2, 0xc1
0000000142cf9330  0f540509b83a00       andps    xmm0, xmmword ptr [rip + 0x3ab809]
0000000142cf9337  0f5ce8               subps    xmm5, xmm0
0000000142cf933a  0fc6d2da             shufps   xmm2, xmm2, 0xda
0000000142cf933e  0f5415fbb73a00       andps    xmm2, xmmword ptr [rip + 0x3ab7fb]
0000000142cf9345  0f28c4               movaps   xmm0, xmm4
0000000142cf9348  0fc6c4d0             shufps   xmm0, xmm4, 0xd0
0000000142cf934c  0f59c8               mulps    xmm1, xmm0
0000000142cf934f  0fc6e4ff             shufps   xmm4, xmm4, 0xff
0000000142cf9353  0f5cea               subps    xmm5, xmm2
0000000142cf9356  410f10943110010000   movups   xmm2, xmmword ptr [r9 + rsi + 0x110]
0000000142cf935f  0f59e3               mulps    xmm4, xmm3
0000000142cf9362  410f109c3100010000   movups   xmm3, xmmword ptr [r9 + rsi + 0x100]
0000000142cf936b  440f28c5             movaps   xmm8, xmm5
0000000142cf936f  440f28cd             movaps   xmm9, xmm5
0000000142cf9373  440f28d4             movaps   xmm10, xmm4
0000000142cf9377  440f58d1             addps    xmm10, xmm1
0000000142cf937b  0f5ccc               subps    xmm1, xmm4
0000000142cf937e  410f28c2             movaps   xmm0, xmm10
0000000142cf9382  0fc6c149             shufps   xmm0, xmm1, 0x49
0000000142cf9386  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cf938a  440fc6c0ed           shufps   xmm8, xmm0, 0xed
0000000142cf938f  440fc6c84c           shufps   xmm9, xmm0, 0x4c
0000000142cf9394  440fc6d1a0           shufps   xmm10, xmm1, 0xa0
0000000142cf9399  450fc6c072           shufps   xmm8, xmm8, 0x72
0000000142cf939e  450fc6c978           shufps   xmm9, xmm9, 0x78
0000000142cf93a3  410f28c0             movaps   xmm0, xmm8
0000000142cf93a7  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cf93ac  410f28c9             movaps   xmm1, xmm9
0000000142cf93b0  0f59c3               mulps    xmm0, xmm3
0000000142cf93b3  410fc6c900           shufps   xmm1, xmm9, 0
0000000142cf93b8  450fc6d288           shufps   xmm10, xmm10, 0x88
0000000142cf93bd  440fc6d5e4           shufps   xmm10, xmm5, 0xe4
0000000142cf93c2  410f10ac31f0000000   movups   xmm5, xmmword ptr [r9 + rsi + 0xf0]
0000000142cf93cb  410f28f2             movaps   xmm6, xmm10
0000000142cf93cf  0f59cd               mulps    xmm1, xmm5
0000000142cf93d2  410f28fa             movaps   xmm7, xmm10
0000000142cf93d6  410fc6f200           shufps   xmm6, xmm10, 0
0000000142cf93db  410f28e2             movaps   xmm4, xmm10
0000000142cf93df  0f59f2               mulps    xmm6, xmm2
0000000142cf93e2  410fc6fa55           shufps   xmm7, xmm10, 0x55
0000000142cf93e7  410fc6e2aa           shufps   xmm4, xmm10, 0xaa
0000000142cf93ec  0f59fa               mulps    xmm7, xmm2
0000000142cf93ef  0f58f0               addps    xmm6, xmm0
0000000142cf93f2  0f59e2               mulps    xmm4, xmm2
0000000142cf93f5  410f28c0             movaps   xmm0, xmm8
0000000142cf93f9  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142cf93fe  0f59c3               mulps    xmm0, xmm3
0000000142cf9401  0f58f1               addps    xmm6, xmm1
0000000142cf9404  410f28c9             movaps   xmm1, xmm9
0000000142cf9408  410fc6c955           shufps   xmm1, xmm9, 0x55
0000000142cf940d  0f59cd               mulps    xmm1, xmm5
0000000142cf9410  0f58f8               addps    xmm7, xmm0
0000000142cf9413  410f28c0             movaps   xmm0, xmm8
0000000142cf9417  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000142cf941c  0f59c3               mulps    xmm0, xmm3
0000000142cf941f  0f28de               movaps   xmm3, xmm6
0000000142cf9422  0fc6deaa             shufps   xmm3, xmm6, 0xaa
0000000142cf9426  0f58f9               addps    xmm7, xmm1
0000000142cf9429  410f59da             mulps    xmm3, xmm10
0000000142cf942d  0f58e0               addps    xmm4, xmm0
0000000142cf9430  410f28c9             movaps   xmm1, xmm9
0000000142cf9434  0f28c6               movaps   xmm0, xmm6
0000000142cf9437  410fc6c9aa           shufps   xmm1, xmm9, 0xaa
0000000142cf943c  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142cf9440  410f59c0             mulps    xmm0, xmm8
0000000142cf9444  0f59cd               mulps    xmm1, xmm5
0000000142cf9447  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cf944b  0f58d8               addps    xmm3, xmm0
0000000142cf944e  410f59f1             mulps    xmm6, xmm9
0000000142cf9452  0f58e1               addps    xmm4, xmm1
0000000142cf9455  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf945c  0f58de               addps    xmm3, xmm6
0000000142cf945f  0f280d9ab52800       movaps   xmm1, xmmword ptr [rip + 0x28b59a]
0000000142cf9466  0f28c7               movaps   xmm0, xmm7
0000000142cf9469  0fc6c4aa             shufps   xmm0, xmm4, 0xaa
0000000142cf946d  450fc6d2e9           shufps   xmm10, xmm10, 0xe9
0000000142cf9472  440f59d0             mulps    xmm10, xmm0
0000000142cf9476  0f28c7               movaps   xmm0, xmm7
0000000142cf9479  410f111c00           movups   xmmword ptr [r8 + rax], xmm3
0000000142cf947e  0f28d3               movaps   xmm2, xmm3
0000000142cf9481  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142cf9485  450fc6c0e9           shufps   xmm8, xmm8, 0xe9
0000000142cf948a  440f59c0             mulps    xmm8, xmm0
0000000142cf948e  0f28c3               movaps   xmm0, xmm3
0000000142cf9491  450fc6c9e9           shufps   xmm9, xmm9, 0xe9
0000000142cf9496  0fc6fc00             shufps   xmm7, xmm4, 0
0000000142cf949a  440f59cf             mulps    xmm9, xmm7
0000000142cf949e  450f58d0             addps    xmm10, xmm8
0000000142cf94a2  450f58d1             addps    xmm10, xmm9
0000000142cf94a6  410fc6c24d           shufps   xmm0, xmm10, 0x4d
0000000142cf94ab  0fc6c078             shufps   xmm0, xmm0, 0x78
0000000142cf94af  410f11440010         movups   xmmword ptr [r8 + rax + 0x10], xmm0
0000000142cf94b5  410fc6d29e           shufps   xmm2, xmm10, 0x9e
0000000142cf94ba  0fc6d278             shufps   xmm2, xmm2, 0x78
0000000142cf94be  410f11540020         movups   xmmword ptr [r8 + rax + 0x20], xmm2
0000000142cf94c4  410f114c0030         movups   xmmword ptr [r8 + rax + 0x30], xmm1
0000000142cf94ca  410f10443130         movups   xmm0, xmmword ptr [r9 + rsi + 0x30]
0000000142cf94d0  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf94d7  0f110402             movups   xmmword ptr [rdx + rax], xmm0
0000000142cf94db  410f10443140         movups   xmm0, xmmword ptr [r9 + rsi + 0x40]
0000000142cf94e1  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf94e8  41ffc2               inc      r10d
0000000142cf94eb  4983c304             add      r11, 4
0000000142cf94ef  4983c040             add      r8, 0x40
0000000142cf94f3  0f11440210           movups   xmmword ptr [rdx + rax + 0x10], xmm0
0000000142cf94f8  4883c220             add      rdx, 0x20
0000000142cf94fc  443b93c0000000       cmp      r10d, dword ptr [rbx + 0xc0]
0000000142cf9503  0f8c67fdffff         jl       0x142cf9270
0000000142cf9509  440f289c24a0000000   movaps   xmm11, xmmword ptr [rsp + 0xa0]
0000000142cf9512  0f104350             movups   xmm0, xmmword ptr [rbx + 0x50]
0000000142cf9516  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf951d  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf9522  0f104b60             movups   xmm1, xmmword ptr [rbx + 0x60]
0000000142cf9526  4889442470           mov      qword ptr [rsp + 0x70], rax
0000000142cf952b  488d4b08             lea      rcx, [rbx + 8]
0000000142cf952f  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf9536  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cf953b  0f104370             movups   xmm0, xmmword ptr [rbx + 0x70]
0000000142cf953f  4889442478           mov      qword ptr [rsp + 0x78], rax
0000000142cf9544  488b83b8000000       mov      rax, qword ptr [rbx + 0xb8]
0000000142cf954b  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cf9550  0f108b80000000       movups   xmm1, xmmword ptr [rbx + 0x80]
0000000142cf9557  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142cf955f  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cf9564  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cf9569  e8b20c0200           call     0x142d1a220
0000000142cf956e  8bef                 mov      ebp, edi
0000000142cf9570  39bb80000000         cmp      dword ptr [rbx + 0x80], edi
0000000142cf9576  7e20                 jle      0x142cf9598
0000000142cf9578  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf9580  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf9585  488d4b08             lea      rcx, [rbx + 8]
0000000142cf9589  e832290200           call     0x142d1bec0
0000000142cf958e  ffc5                 inc      ebp
0000000142cf9590  3bab80000000         cmp      ebp, dword ptr [rbx + 0x80]
0000000142cf9596  7ce8                 jl       0x142cf9580
0000000142cf9598  660f6f3540c98400     movdqa   xmm6, xmmword ptr [rip + 0x84c940]
0000000142cf95a0  488bac2428010000     mov      rbp, qword ptr [rsp + 0x128]
0000000142cf95a8  39bb84000000         cmp      dword ptr [rbx + 0x84], edi
0000000142cf95ae  7e26                 jle      0x142cf95d6
0000000142cf95b0  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cf95b5  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142cf95ba  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf95bf  488d4b08             lea      rcx, [rbx + 8]
0000000142cf95c3  e818230200           call     0x142d1b8e0
0000000142cf95c8  84c0                 test     al, al
0000000142cf95ca  750a                 jne      0x142cf95d6
0000000142cf95cc  ffc7                 inc      edi
0000000142cf95ce  3bbb84000000         cmp      edi, dword ptr [rbx + 0x84]
0000000142cf95d4  7cda                 jl       0x142cf95b0
0000000142cf95d6  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf95dd  0f280dac9c3800       movaps   xmm1, xmmword ptr [rip + 0x389cac]
0000000142cf95e4  4c8bb42400010000     mov      r14, qword ptr [rsp + 0x100]
0000000142cf95ec  488bbc2408010000     mov      rdi, qword ptr [rsp + 0x108]
0000000142cf95f4  486308               movsxd   rcx, dword ptr [rax]
0000000142cf95f7  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf95fe  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cf9605  0f1028               movups   xmm5, xmmword ptr [rax]
0000000142cf9608  0f106010             movups   xmm4, xmmword ptr [rax + 0x10]
0000000142cf960c  0f28c5               movaps   xmm0, xmm5
0000000142cf960f  0f54c1               andps    xmm0, xmm1
0000000142cf9612  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf9616  0f50c0               movmskps eax, xmm0
0000000142cf9619  4803d6               add      rdx, rsi
0000000142cf961c  a807                 test     al, 7
0000000142cf961e  0f8582000000         jne      0x142cf96a6
0000000142cf9624  0f28c4               movaps   xmm0, xmm4
0000000142cf9627  0f54c1               andps    xmm0, xmm1
0000000142cf962a  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf962e  0f50c0               movmskps eax, xmm0
0000000142cf9631  85c0                 test     eax, eax
0000000142cf9633  7571                 jne      0x142cf96a6
0000000142cf9635  0f105a70             movups   xmm3, xmmword ptr [rdx + 0x70]
0000000142cf9639  0f28d4               movaps   xmm2, xmm4
0000000142cf963c  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cf9640  0f28cb               movaps   xmm1, xmm3
0000000142cf9643  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf9647  0f28c2               movaps   xmm0, xmm2
0000000142cf964a  0f59cc               mulps    xmm1, xmm4
0000000142cf964d  0f59c3               mulps    xmm0, xmm3
0000000142cf9650  0f11aa80000000       movups   xmmword ptr [rdx + 0x80], xmm5
0000000142cf9657  0f116a50             movups   xmmword ptr [rdx + 0x50], xmm5
0000000142cf965b  0f11a290000000       movups   xmmword ptr [rdx + 0x90], xmm4
0000000142cf9662  0f5cc8               subps    xmm1, xmm0
0000000142cf9665  0f116260             movups   xmmword ptr [rdx + 0x60], xmm4
0000000142cf9669  0f28c4               movaps   xmm0, xmm4
0000000142cf966c  0f116220             movups   xmmword ptr [rdx + 0x20], xmm4
0000000142cf9670  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cf9674  0f59c3               mulps    xmm0, xmm3
0000000142cf9677  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf967b  0f58c1               addps    xmm0, xmm1
0000000142cf967e  0f28c8               movaps   xmm1, xmm0
0000000142cf9681  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cf9685  0f59cc               mulps    xmm1, xmm4
0000000142cf9688  0f59c2               mulps    xmm0, xmm2
0000000142cf968b  0f5cc8               subps    xmm1, xmm0
0000000142cf968e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9692  0f58c9               addps    xmm1, xmm1
0000000142cf9695  0f58cb               addps    xmm1, xmm3
0000000142cf9698  0f5ce9               subps    xmm5, xmm1
0000000142cf969b  0f116a10             movups   xmmword ptr [rdx + 0x10], xmm5
0000000142cf969f  0f280dea9b3800       movaps   xmm1, xmmword ptr [rip + 0x389bea]
0000000142cf96a6  488b8390000000       mov      rax, qword ptr [rbx + 0x90]
0000000142cf96ad  440f104b50           movups   xmm9, xmmword ptr [rbx + 0x50]
0000000142cf96b2  66440f6f15b5b42800   movdqa   xmm10, xmmword ptr [rip + 0x28b4b5]
0000000142cf96bb  66440f6f059c3b6200   movdqa   xmm8, xmmword ptr [rip + 0x623b9c]
0000000142cf96c4  486308               movsxd   rcx, dword ptr [rax]
0000000142cf96c7  660f6f2db1398f00     movdqa   xmm5, xmmword ptr [rip + 0x8f39b1]
0000000142cf96cf  660f6f3d99398f00     movdqa   xmm7, xmmword ptr [rip + 0x8f3999]
0000000142cf96d7  4869c9c0010000       imul     rcx, rcx, 0x1c0
0000000142cf96de  4803ce               add      rcx, rsi
0000000142cf96e1  488bb42430010000     mov      rsi, qword ptr [rsp + 0x130]
0000000142cf96e9  80b9ac01000002       cmp      byte ptr [rcx + 0x1ac], 2
0000000142cf96f0  0f8472020000         je       0x142cf9968
0000000142cf96f6  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf96fd  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cf9700  0f106010             movups   xmm4, xmmword ptr [rax + 0x10]
0000000142cf9704  0f28c3               movaps   xmm0, xmm3
0000000142cf9707  0f54c1               andps    xmm0, xmm1
0000000142cf970a  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf970e  0f50c0               movmskps eax, xmm0
0000000142cf9711  a807                 test     al, 7
0000000142cf9713  7511                 jne      0x142cf9726
0000000142cf9715  0f28c4               movaps   xmm0, xmm4
0000000142cf9718  0f54c1               andps    xmm0, xmm1
0000000142cf971b  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf971f  0f50c0               movmskps eax, xmm0
0000000142cf9722  a807                 test     al, 7
0000000142cf9724  740a                 je       0x142cf9730
0000000142cf9726  0f281dd3b22800       movaps   xmm3, xmmword ptr [rip + 0x28b2d3]
0000000142cf972d  0f28e3               movaps   xmm4, xmm3
0000000142cf9730  0f2835e9153700       movaps   xmm6, xmmword ptr [rip + 0x3715e9]
0000000142cf9737  0f28d3               movaps   xmm2, xmm3
0000000142cf973a  410f59d1             mulps    xmm2, xmm9
0000000142cf973e  0f59d2               mulps    xmm2, xmm2
0000000142cf9741  0f28ca               movaps   xmm1, xmm2
0000000142cf9744  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf9748  f30f58d1             addss    xmm2, xmm1
0000000142cf974c  0f28c1               movaps   xmm0, xmm1
0000000142cf974f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf9753  f30f58d0             addss    xmm2, xmm0
0000000142cf9757  0f28c2               movaps   xmm0, xmm2
0000000142cf975a  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cf975e  440fc2c001           cmpltps  xmm8, xmm0
0000000142cf9763  410f50c0             movmskps eax, xmm8
0000000142cf9767  83f80f               cmp      eax, 0xf
0000000142cf976a  750f                 jne      0x142cf977b
0000000142cf976c  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf9770  410f28f2             movaps   xmm6, xmm10
0000000142cf9774  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf9778  0f5ef2               divps    xmm6, xmm2
0000000142cf977b  80b9b501000000       cmp      byte ptr [rcx + 0x1b5], 0
0000000142cf9782  7541                 jne      0x142cf97c5
0000000142cf9784  0f28d4               movaps   xmm2, xmm4
0000000142cf9787  410f59d1             mulps    xmm2, xmm9
0000000142cf978b  0f59d2               mulps    xmm2, xmm2
0000000142cf978e  0f28ca               movaps   xmm1, xmm2
0000000142cf9791  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf9795  f30f58d1             addss    xmm2, xmm1
0000000142cf9799  0f28c1               movaps   xmm0, xmm1
0000000142cf979c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf97a0  f30f58d0             addss    xmm2, xmm0
0000000142cf97a4  0f28c2               movaps   xmm0, xmm2
0000000142cf97a7  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cf97ab  0fc2f801             cmpltps  xmm7, xmm0
0000000142cf97af  0f50c7               movmskps eax, xmm7
0000000142cf97b2  83f80f               cmp      eax, 0xf
0000000142cf97b5  750e                 jne      0x142cf97c5
0000000142cf97b7  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf97bb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf97bf  0f5eea               divps    xmm5, xmm2
0000000142cf97c2  0f5df5               minps    xmm6, xmm5
0000000142cf97c5  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf97cc  0f28fe               movaps   xmm7, xmm6
0000000142cf97cf  660f6f0dc97f2800     movdqa   xmm1, xmmword ptr [rip + 0x287fc9]
0000000142cf97d7  0f59f4               mulps    xmm6, xmm4
0000000142cf97da  0f59fb               mulps    xmm7, xmm3
0000000142cf97dd  0f28ee               movaps   xmm5, xmm6
0000000142cf97e0  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142cf97e4  440f28c7             movaps   xmm8, xmm7
0000000142cf97e8  450f59c1             mulps    xmm8, xmm9
0000000142cf97ec  440f5800             addps    xmm8, xmmword ptr [rax]
0000000142cf97f0  440f1100             movups   xmmword ptr [rax], xmm8
0000000142cf97f4  488b83a8000000       mov      rax, qword ptr [rbx + 0xa8]
0000000142cf97fb  0f106010             movups   xmm4, xmmword ptr [rax + 0x10]
0000000142cf97ff  0f57cc               xorps    xmm1, xmm4
0000000142cf9802  0f28c4               movaps   xmm0, xmm4
0000000142cf9805  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cf9809  0f28d4               movaps   xmm2, xmm4
0000000142cf980c  0f59e8               mulps    xmm5, xmm0
0000000142cf980f  0f28dc               movaps   xmm3, xmm4
0000000142cf9812  0fc6d127             shufps   xmm2, xmm1, 0x27
0000000142cf9816  0f28c6               movaps   xmm0, xmm6
0000000142cf9819  0fc6c600             shufps   xmm0, xmm6, 0
0000000142cf981d  0fc6d993             shufps   xmm3, xmm1, 0x93
0000000142cf9821  0fc6d2d8             shufps   xmm2, xmm2, 0xd8
0000000142cf9825  0f59d0               mulps    xmm2, xmm0
0000000142cf9828  0f28c6               movaps   xmm0, xmm6
0000000142cf982b  0fc6c6aa             shufps   xmm0, xmm6, 0xaa
0000000142cf982f  0fc6dbc6             shufps   xmm3, xmm3, 0xc6
0000000142cf9833  0f59d8               mulps    xmm3, xmm0
0000000142cf9836  0f2805b33a8f00       movaps   xmm0, xmmword ptr [rip + 0x8f3ab3]
0000000142cf983d  0f58ea               addps    xmm5, xmm2
0000000142cf9840  410f59c1             mulps    xmm0, xmm9
0000000142cf9844  0f58eb               addps    xmm5, xmm3
0000000142cf9847  0f59e8               mulps    xmm5, xmm0
0000000142cf984a  0f58ec               addps    xmm5, xmm4
0000000142cf984d  f30f10258f122800     movss    xmm4, dword ptr [rip + 0x28128f]
0000000142cf9855  0f28c5               movaps   xmm0, xmm5
0000000142cf9858  0f59c5               mulps    xmm0, xmm5
0000000142cf985b  0f28c8               movaps   xmm1, xmm0
0000000142cf985e  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cf9862  0f58c8               addps    xmm1, xmm0
0000000142cf9865  410f28c0             movaps   xmm0, xmm8
0000000142cf9869  0f28d1               movaps   xmm2, xmm1
0000000142cf986c  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cf9870  0f58d1               addps    xmm2, xmm1
0000000142cf9873  f30f51d2             sqrtss   xmm2, xmm2
0000000142cf9877  f30f5ee2             divss    xmm4, xmm2
0000000142cf987b  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cf987f  0f59e5               mulps    xmm4, xmm5
0000000142cf9882  0f116010             movups   xmmword ptr [rax + 0x10], xmm4
0000000142cf9886  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf988d  0f1138               movups   xmmword ptr [rax], xmm7
0000000142cf9890  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf9897  0f117010             movups   xmmword ptr [rax + 0x10], xmm6
0000000142cf989b  0f280dee993800       movaps   xmm1, xmmword ptr [rip + 0x3899ee]
0000000142cf98a2  0f54c1               andps    xmm0, xmm1
0000000142cf98a5  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf98a9  0f50c0               movmskps eax, xmm0
0000000142cf98ac  a807                 test     al, 7
0000000142cf98ae  7577                 jne      0x142cf9927
0000000142cf98b0  0f28c4               movaps   xmm0, xmm4
0000000142cf98b3  0f54c1               andps    xmm0, xmm1
0000000142cf98b6  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cf98ba  0f50c0               movmskps eax, xmm0
0000000142cf98bd  85c0                 test     eax, eax
0000000142cf98bf  7566                 jne      0x142cf9927
0000000142cf98c1  0f105970             movups   xmm3, xmmword ptr [rcx + 0x70]
0000000142cf98c5  0f28d4               movaps   xmm2, xmm4
0000000142cf98c8  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cf98cc  0f28cb               movaps   xmm1, xmm3
0000000142cf98cf  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cf98d3  0f28c2               movaps   xmm0, xmm2
0000000142cf98d6  0f59cc               mulps    xmm1, xmm4
0000000142cf98d9  0f59c3               mulps    xmm0, xmm3
0000000142cf98dc  440f114150           movups   xmmword ptr [rcx + 0x50], xmm8
0000000142cf98e1  0f116160             movups   xmmword ptr [rcx + 0x60], xmm4
0000000142cf98e5  0f116120             movups   xmmword ptr [rcx + 0x20], xmm4
0000000142cf98e9  0f5cc8               subps    xmm1, xmm0
0000000142cf98ec  0f28c4               movaps   xmm0, xmm4
0000000142cf98ef  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cf98f3  0f59c3               mulps    xmm0, xmm3
0000000142cf98f6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf98fa  0f58c1               addps    xmm0, xmm1
0000000142cf98fd  0f28c8               movaps   xmm1, xmm0
0000000142cf9900  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cf9904  0f59cc               mulps    xmm1, xmm4
0000000142cf9907  0f59c2               mulps    xmm0, xmm2
0000000142cf990a  0f5cc8               subps    xmm1, xmm0
0000000142cf990d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cf9911  0f58c9               addps    xmm1, xmm1
0000000142cf9914  0f58cb               addps    xmm1, xmm3
0000000142cf9917  440f5cc1             subps    xmm8, xmm1
0000000142cf991b  440f114110           movups   xmmword ptr [rcx + 0x10], xmm8
0000000142cf9920  0f280d69993800       movaps   xmm1, xmmword ptr [rip + 0x389969]
0000000142cf9927  0f54f9               andps    xmm7, xmm1
0000000142cf992a  0fc2f900             cmpeqps  xmm7, xmm1
0000000142cf992e  0f50c7               movmskps eax, xmm7
0000000142cf9931  a807                 test     al, 7
0000000142cf9933  752b                 jne      0x142cf9960
0000000142cf9935  0f54f1               andps    xmm6, xmm1
0000000142cf9938  0fc2f100             cmpeqps  xmm6, xmm1
0000000142cf993c  0f50c6               movmskps eax, xmm6
0000000142cf993f  a807                 test     al, 7
0000000142cf9941  751d                 jne      0x142cf9960
0000000142cf9943  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf994a  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cf994d  0f114130             movups   xmmword ptr [rcx + 0x30], xmm0
0000000142cf9951  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000142cf9958  0f104010             movups   xmm0, xmmword ptr [rax + 0x10]
0000000142cf995c  0f114140             movups   xmmword ptr [rcx + 0x40], xmm0
0000000142cf9960  488b13               mov      rdx, qword ptr [rbx]
0000000142cf9963  e88897fbff           call     0x142cb30f0
0000000142cf9968  488b8c2490000000     mov      rcx, qword ptr [rsp + 0x90]
0000000142cf9970  4833cc               xor      rcx, rsp
0000000142cf9973  e8c8a39cff           call     0x1426c3d40
0000000142cf9978  4c8d9c2410010000     lea      r11, [rsp + 0x110]
0000000142cf9980  410f2873e0           movaps   xmm6, xmmword ptr [r11 - 0x20]
0000000142cf9985  410f287bd0           movaps   xmm7, xmmword ptr [r11 - 0x30]
0000000142cf998a  450f2843c0           movaps   xmm8, xmmword ptr [r11 - 0x40]
0000000142cf998f  450f284bb0           movaps   xmm9, xmmword ptr [r11 - 0x50]
0000000142cf9994  450f2853a0           movaps   xmm10, xmmword ptr [r11 - 0x60]
0000000142cf9999  498be3               mov      rsp, r11
0000000142cf999c  5b                   pop      rbx
0000000142cf999d  c3                   ret      
