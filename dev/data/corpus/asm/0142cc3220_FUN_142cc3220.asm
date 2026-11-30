; 0x142cc3220..0x142cc362a linear .pdata disassembly
0000000142cc3220  4c8bdc               mov      r11, rsp
0000000142cc3223  55                   push     rbp
0000000142cc3224  4156                 push     r14
0000000142cc3226  498dabe8feffff       lea      rbp, [r11 - 0x118]
0000000142cc322d  4881ec08020000       sub      rsp, 0x208
0000000142cc3234  488b05052de000       mov      rax, qword ptr [rip + 0xe02d05]
0000000142cc323b  4833c4               xor      rax, rsp
0000000142cc323e  488985b0000000       mov      qword ptr [rbp + 0xb0], rax
0000000142cc3245  49895be8             mov      qword ptr [r11 - 0x18], rbx
0000000142cc3249  4c8bf1               mov      r14, rcx
0000000142cc324c  498973e0             mov      qword ptr [r11 - 0x20], rsi
0000000142cc3250  488d4d90             lea      rcx, [rbp - 0x70]
0000000142cc3254  49897bd8             mov      qword ptr [r11 - 0x28], rdi
0000000142cc3258  418bf1               mov      esi, r9d
0000000142cc325b  410f2973a8           movaps   xmmword ptr [r11 - 0x58], xmm6
0000000142cc3260  418bf8               mov      edi, r8d
0000000142cc3263  488bda               mov      rbx, rdx
0000000142cc3266  e8559f0300           call     0x142cfd1c0
0000000142cc326b  4180be9001000000     cmp      byte ptr [r14 + 0x190], 0
0000000142cc3273  7421                 je       0x142cc3296
0000000142cc3275  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cc327a  e8419f0300           call     0x142cfd1c0
0000000142cc327f  498d8eb0010000       lea      rcx, [r14 + 0x1b0]
0000000142cc3286  498bd6               mov      rdx, r14
0000000142cc3289  e8e2c6feff           call     0x142caf970
0000000142cc328e  41c6869001000000     mov      byte ptr [r14 + 0x190], 0
0000000142cc3296  0f1033               movups   xmm6, xmmword ptr [rbx]
0000000142cc3299  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cc329e  660f6f054a782b00     movdqa   xmm0, xmmword ptr [rip + 0x2b784a]
0000000142cc32a6  660f6f0d82dd6c00     movdqa   xmm1, xmmword ptr [rip + 0x6cdd82]
0000000142cc32ae  0f54c6               andps    xmm0, xmm6
0000000142cc32b1  0fb68540010000       movzx    eax, byte ptr [rbp + 0x140]
0000000142cc32b8  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc32bc  660f6f052c302e00     movdqa   xmm0, xmmword ptr [rip + 0x2e302c]
0000000142cc32c4  0f5ec6               divps    xmm0, xmm6
0000000142cc32c7  88458a               mov      byte ptr [rbp - 0x76], al
0000000142cc32ca  410fb686c4040000     movzx    eax, byte ptr [r14 + 0x4c4]
0000000142cc32d2  884589               mov      byte ptr [rbp - 0x77], al
0000000142cc32d5  410fb686c5040000     movzx    eax, byte ptr [r14 + 0x4c5]
0000000142cc32dd  897d80               mov      dword ptr [rbp - 0x80], edi
0000000142cc32e0  897584               mov      dword ptr [rbp - 0x7c], esi
0000000142cc32e3  884588               mov      byte ptr [rbp - 0x78], al
0000000142cc32e6  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000142cc32eb  0f54c1               andps    xmm0, xmm1
0000000142cc32ee  0f550d0b172c00       andnps   xmm1, xmmword ptr [rip + 0x2c170b]
0000000142cc32f5  0f56c1               orps     xmm0, xmm1
0000000142cc32f8  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc32fd  f3410f108698010000   movss    xmm0, dword ptr [r14 + 0x198]
0000000142cc3306  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc330a  0f59c6               mulps    xmm0, xmm6
0000000142cc330d  0f5d05ac979200       minps    xmm0, xmmword ptr [rip + 0x9297ac]
0000000142cc3314  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc3319  e8a29e0300           call     0x142cfd1c0
0000000142cc331e  498bce               mov      rcx, r14
0000000142cc3321  e82ad8ffff           call     0x142cc0b50
0000000142cc3326  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142cc332b  e8b09e0300           call     0x142cfd1e0
0000000142cc3330  4180be9201000000     cmp      byte ptr [r14 + 0x192], 0
0000000142cc3338  0f280dc1162c00       movaps   xmm1, xmmword ptr [rip + 0x2c16c1]
0000000142cc333f  743a                 je       0x142cc337b
0000000142cc3341  0f28c1               movaps   xmm0, xmm1
0000000142cc3344  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc3348  0f50c0               movmskps eax, xmm0
0000000142cc334b  83f80f               cmp      eax, 0xf
0000000142cc334e  752b                 jne      0x142cc337b
0000000142cc3350  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142cc3355  e8669e0300           call     0x142cfd1c0
0000000142cc335a  488d542450           lea      rdx, [rsp + 0x50]
0000000142cc335f  498bce               mov      rcx, r14
0000000142cc3362  e819e9ffff           call     0x142cc1c80
0000000142cc3367  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142cc336c  e86f9e0300           call     0x142cfd1e0
0000000142cc3371  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cc3376  e902020000           jmp      0x142cc357d
0000000142cc337b  4983be6001000000     cmp      qword ptr [r14 + 0x160], 0
0000000142cc3383  0f84fb010000         je       0x142cc3584
0000000142cc3389  49639658030000       movsxd   rdx, dword ptr [r14 + 0x358]
0000000142cc3390  4533d2               xor      r10d, r10d
0000000142cc3393  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cc3398  418bca               mov      ecx, r10d
0000000142cc339b  894c2420             mov      dword ptr [rsp + 0x20], ecx
0000000142cc339f  4885d2               test     rdx, rdx
0000000142cc33a2  0f8edc010000         jle      0x142cc3584
0000000142cc33a8  4c89a424e8010000     mov      qword ptr [rsp + 0x1e8], r12
0000000142cc33b0  418bf2               mov      esi, r10d
0000000142cc33b3  4c89ac24e0010000     mov      qword ptr [rsp + 0x1e0], r13
0000000142cc33bb  4c89bc24d8010000     mov      qword ptr [rsp + 0x1d8], r15
0000000142cc33c3  4d8bbe48030000       mov      r15, qword ptr [r14 + 0x348]
0000000142cc33ca  42394c3e0c           cmp      dword ptr [rsi + r15 + 0xc], ecx
0000000142cc33cf  0f8577010000         jne      0x142cc354c
0000000142cc33d5  4d8b8eb8020000       mov      r9, qword ptr [r14 + 0x2b8]
0000000142cc33dc  4a63443e14           movsxd   rax, dword ptr [rsi + r15 + 0x14]
0000000142cc33e1  4c894c2430           mov      qword ptr [rsp + 0x30], r9
0000000142cc33e6  4c8d0440             lea      r8, [rax + rax*2]
0000000142cc33ea  4a63443e20           movsxd   rax, dword ptr [rsi + r15 + 0x20]
0000000142cc33ef  49c1e006             shl      r8, 6
0000000142cc33f3  4c89442440           mov      qword ptr [rsp + 0x40], r8
0000000142cc33f8  4c8d2c40             lea      r13, [rax + rax*2]
0000000142cc33fc  49c1e506             shl      r13, 6
0000000142cc3400  4d03e9               add      r13, r9
0000000142cc3403  4380bc08b000000001   cmp      byte ptr [r8 + r9 + 0xb0], 1
0000000142cc340c  0f853a010000         jne      0x142cc354c
0000000142cc3412  4180bdb000000001     cmp      byte ptr [r13 + 0xb0], 1
0000000142cc341a  0f852c010000         jne      0x142cc354c
0000000142cc3420  4e63643e38           movsxd   r12, dword ptr [rsi + r15 + 0x38]
0000000142cc3425  4a8b443e30           mov      rax, qword ptr [rsi + r15 + 0x30]
0000000142cc342a  4d85e4               test     r12, r12
0000000142cc342d  0f8e19010000         jle      0x142cc354c
0000000142cc3433  488d5db8             lea      rbx, [rbp - 0x48]
0000000142cc3437  482bd8               sub      rbx, rax
0000000142cc343a  488db8f6000000       lea      rdi, [rax + 0xf6]
0000000142cc3441  4883eb20             sub      rbx, 0x20
0000000142cc3445  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc3450  428b443e14           mov      eax, dword ptr [rsi + r15 + 0x14]
0000000142cc3455  0fb717               movzx    edx, word ptr [rdi]
0000000142cc3458  410fb78e94010000     movzx    ecx, word ptr [r14 + 0x194]
0000000142cc3460  0f1047ca             movups   xmm0, xmmword ptr [rdi - 0x36]
0000000142cc3464  898590000000         mov      dword ptr [rbp + 0x90], eax
0000000142cc346a  430fb78408a8000000   movzx    eax, word ptr [r8 + r9 + 0xa8]
0000000142cc3473  458bc2               mov      r8d, r10d
0000000142cc3476  66898594000000       mov      word ptr [rbp + 0x94], ax
0000000142cc347d  428b443e20           mov      eax, dword ptr [rsi + r15 + 0x20]
0000000142cc3482  898598000000         mov      dword ptr [rbp + 0x98], eax
0000000142cc3488  410fb785a8000000     movzx    eax, word ptr [r13 + 0xa8]
0000000142cc3490  6689859c000000       mov      word ptr [rbp + 0x9c], ax
0000000142cc3497  0f294560             movaps   xmmword ptr [rbp + 0x60], xmm0
0000000142cc349b  668995a0000000       mov      word ptr [rbp + 0xa0], dx
0000000142cc34a2  66898d96000000       mov      word ptr [rbp + 0x96], cx
0000000142cc34a9  66898d9e000000       mov      word ptr [rbp + 0x9e], cx
0000000142cc34b0  66443bd2             cmp      r10w, dx
0000000142cc34b4  7d4e                 jge      0x142cc3504
0000000142cc34b6  0fb757fe             movzx    edx, word ptr [rdi - 2]
0000000142cc34ba  488d8f2affffff       lea      rcx, [rdi - 0xd6]
0000000142cc34c1  8b41f4               mov      eax, dword ptr [rcx - 0xc]
0000000142cc34c4  41ffc0               inc      r8d
0000000142cc34c7  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000142cc34cb  89441904             mov      dword ptr [rcx + rbx + 4], eax
0000000142cc34cf  0fb701               movzx    eax, word ptr [rcx]
0000000142cc34d2  6689441908           mov      word ptr [rcx + rbx + 8], ax
0000000142cc34d7  0f114419e8           movups   xmmword ptr [rcx + rbx - 0x18], xmm0
0000000142cc34dc  48c74419fc00000000   mov      qword ptr [rcx + rbx - 4], 0
0000000142cc34e5  44895419f8           mov      dword ptr [rcx + rbx - 8], r10d
0000000142cc34ea  668954190a           mov      word ptr [rcx + rbx + 0xa], dx
0000000142cc34ef  c644190c00           mov      byte ptr [rcx + rbx + 0xc], 0
0000000142cc34f4  488d4930             lea      rcx, [rcx + 0x30]
0000000142cc34f8  0fbf85a0000000       movsx    eax, word ptr [rbp + 0xa0]
0000000142cc34ff  443bc0               cmp      r8d, eax
0000000142cc3502  7cbd                 jl       0x142cc34c1
0000000142cc3504  498b8e60010000       mov      rcx, qword ptr [r14 + 0x160]
0000000142cc350b  488d55a0             lea      rdx, [rbp - 0x60]
0000000142cc350f  41b801000000         mov      r8d, 1
0000000142cc3515  488b01               mov      rax, qword ptr [rcx]
0000000142cc3518  ff5008               call     qword ptr [rax + 8]
0000000142cc351b  4c8b442440           mov      r8, qword ptr [rsp + 0x40]
0000000142cc3520  4881c700010000       add      rdi, 0x100
0000000142cc3527  4c8b4c2430           mov      r9, qword ptr [rsp + 0x30]
0000000142cc352c  4881eb00010000       sub      rbx, 0x100
0000000142cc3533  41ba00000000         mov      r10d, 0
0000000142cc3539  4983ec01             sub      r12, 1
0000000142cc353d  0f850dffffff         jne      0x142cc3450
0000000142cc3543  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
0000000142cc3547  488b542428           mov      rdx, qword ptr [rsp + 0x28]
0000000142cc354c  ffc1                 inc      ecx
0000000142cc354e  4883c658             add      rsi, 0x58
0000000142cc3552  4883ea01             sub      rdx, 1
0000000142cc3556  894c2420             mov      dword ptr [rsp + 0x20], ecx
0000000142cc355a  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cc355f  0f855efeffff         jne      0x142cc33c3
0000000142cc3565  4c8bbc24d8010000     mov      r15, qword ptr [rsp + 0x1d8]
0000000142cc356d  4c8bac24e0010000     mov      r13, qword ptr [rsp + 0x1e0]
0000000142cc3575  4c8ba424e8010000     mov      r12, qword ptr [rsp + 0x1e8]
0000000142cc357d  0f280d7c142c00       movaps   xmm1, xmmword ptr [rip + 0x2c147c]
0000000142cc3584  4180bec604000000     cmp      byte ptr [r14 + 0x4c6], 0
0000000142cc358c  488bbc24f0010000     mov      rdi, qword ptr [rsp + 0x1f0]
0000000142cc3594  488bb424f8010000     mov      rsi, qword ptr [rsp + 0x1f8]
0000000142cc359c  488b9c2400020000     mov      rbx, qword ptr [rsp + 0x200]
0000000142cc35a4  743c                 je       0x142cc35e2
0000000142cc35a6  0f28c1               movaps   xmm0, xmm1
0000000142cc35a9  0fc2c601             cmpltps  xmm0, xmm6
0000000142cc35ad  0f50c0               movmskps eax, xmm0
0000000142cc35b0  83f80f               cmp      eax, 0xf
0000000142cc35b3  752d                 jne      0x142cc35e2
0000000142cc35b5  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cc35ba  e8019c0300           call     0x142cfd1c0
0000000142cc35bf  488d542450           lea      rdx, [rsp + 0x50]
0000000142cc35c4  498bce               mov      rcx, r14
0000000142cc35c7  e814f5ffff           call     0x142cc2ae0
0000000142cc35cc  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cc35d1  e80a9c0300           call     0x142cfd1e0
0000000142cc35d6  0f280d23142c00       movaps   xmm1, xmmword ptr [rip + 0x2c1423]
0000000142cc35dd  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000142cc35e2  0fc2ce01             cmpltps  xmm1, xmm6
0000000142cc35e6  0f28b424c0010000     movaps   xmm6, xmmword ptr [rsp + 0x1c0]
0000000142cc35ee  0f50c1               movmskps eax, xmm1
0000000142cc35f1  83f80f               cmp      eax, 0xf
0000000142cc35f4  750e                 jne      0x142cc3604
0000000142cc35f6  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000142cc35fb  f3410f118698010000   movss    dword ptr [r14 + 0x198], xmm0
0000000142cc3604  498d8eb0010000       lea      rcx, [r14 + 0x1b0]
0000000142cc360b  e820fd0200           call     0x142cf3330
0000000142cc3610  488b8db0000000       mov      rcx, qword ptr [rbp + 0xb0]
0000000142cc3617  4833cc               xor      rcx, rsp
0000000142cc361a  e82107a0ff           call     0x1426c3d40
0000000142cc361f  4881c408020000       add      rsp, 0x208
0000000142cc3626  415e                 pop      r14
0000000142cc3628  5d                   pop      rbp
0000000142cc3629  c3                   ret      
