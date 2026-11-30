; 0x142cdfc50..0x142cdfddc linear .pdata disassembly
0000000142cdfc50  4c8bdc               mov      r11, rsp
0000000142cdfc53  55                   push     rbp
0000000142cdfc54  56                   push     rsi
0000000142cdfc55  57                   push     rdi
0000000142cdfc56  4881ec90010000       sub      rsp, 0x190
0000000142cdfc5d  410f2973c8           movaps   xmmword ptr [r11 - 0x38], xmm6
0000000142cdfc62  410f297bb8           movaps   xmmword ptr [r11 - 0x48], xmm7
0000000142cdfc67  488b05d262de00       mov      rax, qword ptr [rip + 0xde62d2]
0000000142cdfc6e  4833c4               xor      rax, rsp
0000000142cdfc71  4889842450010000     mov      qword ptr [rsp + 0x150], rax
0000000142cdfc79  33f6                 xor      esi, esi
0000000142cdfc7b  0f28fb               movaps   xmm7, xmm3
0000000142cdfc7e  418be8               mov      ebp, r8d
0000000142cdfc81  0f28f1               movaps   xmm6, xmm1
0000000142cdfc84  488bf9               mov      rdi, rcx
0000000142cdfc87  4038b188000000       cmp      byte ptr [rcx + 0x88], sil
0000000142cdfc8e  0f841b010000         je       0x142cdfdaf
0000000142cdfc94  49895be0             mov      qword ptr [r11 - 0x20], rbx
0000000142cdfc98  488d442440           lea      rax, [rsp + 0x40]
0000000142cdfc9d  4d8973d8             mov      qword ptr [r11 - 0x28], r14
0000000142cdfca1  4532f6               xor      r14b, r14b
0000000142cdfca4  49894398             mov      qword ptr [r11 - 0x68], rax
0000000142cdfca8  49c743a020000000     mov      qword ptr [r11 - 0x60], 0x20
0000000142cdfcb0  4839b148010000       cmp      qword ptr [rcx + 0x148], rsi
0000000142cdfcb7  7416                 je       0x142cdfccf
0000000142cdfcb9  488d542440           lea      rdx, [rsp + 0x40]
0000000142cdfcbe  41b601               mov      r14b, 1
0000000142cdfcc1  e8baf3ffff           call     0x142cdf080
0000000142cdfcc6  84c0                 test     al, al
0000000142cdfcc8  7532                 jne      0x142cdfcfc
0000000142cdfcca  e9b9000000           jmp      0x142cdfd88
0000000142cdfccf  488b9940010000       mov      rbx, qword ptr [rcx + 0x140]
0000000142cdfcd6  4885db               test     rbx, rbx
0000000142cdfcd9  7421                 je       0x142cdfcfc
0000000142cdfcdb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cdfce0  488bcb               mov      rcx, rbx
0000000142cdfce3  e8d8f4ffff           call     0x142cdf1c0
0000000142cdfce8  84c0                 test     al, al
0000000142cdfcea  0f84af000000         je       0x142cdfd9f
0000000142cdfcf0  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cdfcf7  4885db               test     rbx, rbx
0000000142cdfcfa  75e4                 jne      0x142cdfce0
0000000142cdfcfc  0f28cf               movaps   xmm1, xmm7
0000000142cdfcff  488bcf               mov      rcx, rdi
0000000142cdfd02  e819f5ffff           call     0x142cdf220
0000000142cdfd07  85ed                 test     ebp, ebp
0000000142cdfd09  7e75                 jle      0x142cdfd80
0000000142cdfd0b  f30f103de5122a00     movss    xmm7, dword ptr [rip + 0x2a12e5]
0000000142cdfd13  0f1f4000             nop      dword ptr [rax]
0000000142cdfd17  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cdfd20  448b4f0c             mov      r9d, dword ptr [rdi + 0xc]
0000000142cdfd24  0f28ce               movaps   xmm1, xmm6
0000000142cdfd27  448b4708             mov      r8d, dword ptr [rdi + 8]
0000000142cdfd2b  0fb74f58             movzx    ecx, word ptr [rdi + 0x58]
0000000142cdfd2f  4584f6               test     r14b, r14b
0000000142cdfd32  750c                 jne      0x142cdfd40
0000000142cdfd34  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000142cdfd39  e8724efeff           call     0x142cc4bb0
0000000142cdfd3e  eb17                 jmp      0x142cdfd57
0000000142cdfd40  488d442440           lea      rax, [rsp + 0x40]
0000000142cdfd45  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cdfd4a  c744242001000000     mov      dword ptr [rsp + 0x20], 1
0000000142cdfd52  e8794ffeff           call     0x142cc4cd0
0000000142cdfd57  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cdfd5c  c7442430ffff7f7f     mov      dword ptr [rsp + 0x30], 0x7f7fffff
0000000142cdfd64  0f28ce               movaps   xmm1, xmm6
0000000142cdfd67  488bcf               mov      rcx, rdi
0000000142cdfd6a  ffc6                 inc      esi
0000000142cdfd6c  e89ff9ffff           call     0x142cdf710
0000000142cdfd71  f30f10442430         movss    xmm0, dword ptr [rsp + 0x30]
0000000142cdfd77  0f2fc7               comiss   xmm0, xmm7
0000000142cdfd7a  7304                 jae      0x142cdfd80
0000000142cdfd7c  3bf5                 cmp      esi, ebp
0000000142cdfd7e  7ca0                 jl       0x142cdfd20
0000000142cdfd80  488bcf               mov      rcx, rdi
0000000142cdfd83  e8c8f5ffff           call     0x142cdf350
0000000142cdfd88  488b8c2440010000     mov      rcx, qword ptr [rsp + 0x140]
0000000142cdfd90  488d442440           lea      rax, [rsp + 0x40]
0000000142cdfd95  483bc8               cmp      rcx, rax
0000000142cdfd98  7405                 je       0x142cdfd9f
0000000142cdfd9a  e861e1fcff           call     0x142cadf00
0000000142cdfd9f  488b9c2488010000     mov      rbx, qword ptr [rsp + 0x188]
0000000142cdfda7  4c8bb42480010000     mov      r14, qword ptr [rsp + 0x180]
0000000142cdfdaf  8bc6                 mov      eax, esi
0000000142cdfdb1  488b8c2450010000     mov      rcx, qword ptr [rsp + 0x150]
0000000142cdfdb9  4833cc               xor      rcx, rsp
0000000142cdfdbc  e87f3f9eff           call     0x1426c3d40
0000000142cdfdc1  0f28b42470010000     movaps   xmm6, xmmword ptr [rsp + 0x170]
0000000142cdfdc9  0f28bc2460010000     movaps   xmm7, xmmword ptr [rsp + 0x160]
0000000142cdfdd1  4881c490010000       add      rsp, 0x190
0000000142cdfdd8  5f                   pop      rdi
0000000142cdfdd9  5e                   pop      rsi
0000000142cdfdda  5d                   pop      rbp
0000000142cdfddb  c3                   ret      
