; 0x142ce4ae0..0x142ce4c09 linear .pdata disassembly
0000000142ce4ae0  4053                 push     rbx
0000000142ce4ae2  4883ec30             sub      rsp, 0x30
0000000142ce4ae6  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000142ce4aeb  4533db               xor      r11d, r11d
0000000142ce4aee  0f28f9               movaps   xmm7, xmm1
0000000142ce4af1  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000142ce4af6  488bd9               mov      rbx, rcx
0000000142ce4af9  66440f6f057ebd4200   movdqa   xmm8, xmmword ptr [rip + 0x42bd7e]
0000000142ce4b02  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce4b06  66443b99f6000000     cmp      r11w, word ptr [rcx + 0xf6]
0000000142ce4b0e  0f8de5000000         jge      0x142ce4bf9
0000000142ce4b14  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142ce4b19  418bf3               mov      esi, r11d
0000000142ce4b1c  48897c2448           mov      qword ptr [rsp + 0x48], rdi
0000000142ce4b21  418bfb               mov      edi, r11d
0000000142ce4b24  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142ce4b29  0f1f8000000000       nop      dword ptr [rax]
0000000142ce4b30  488b8388000000       mov      rax, qword ptr [rbx + 0x88]
0000000142ce4b37  41ffc3               inc      r11d
0000000142ce4b3a  4c8b8310010000       mov      r8, qword ptr [rbx + 0x110]
0000000142ce4b41  488b8b90000000       mov      rcx, qword ptr [rbx + 0x90]
0000000142ce4b48  4c0fbf4c3002         movsx    r9, word ptr [rax + rsi + 2]
0000000142ce4b4e  480fbf1430           movsx    rdx, word ptr [rax + rsi]
0000000142ce4b53  4d03c9               add      r9, r9
0000000142ce4b56  4c0fbf543004         movsx    r10, word ptr [rax + rsi + 4]
0000000142ce4b5c  4803d2               add      rdx, rdx
0000000142ce4b5f  f30f105c0f04         movss    xmm3, dword ptr [rdi + rcx + 4]
0000000142ce4b65  4d03d2               add      r10, r10
0000000142ce4b68  f30f104c0f08         movss    xmm1, dword ptr [rdi + rcx + 8]
0000000142ce4b6e  4883c606             add      rsi, 6
0000000142ce4b72  430f102cc8           movups   xmm5, xmmword ptr [r8 + r9*8]
0000000142ce4b77  0f28c5               movaps   xmm0, xmm5
0000000142ce4b7a  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ce4b7e  410f5804d0           addps    xmm0, xmmword ptr [r8 + rdx*8]
0000000142ce4b83  430f1034d0           movups   xmm6, xmmword ptr [r8 + r10*8]
0000000142ce4b88  0f28d6               movaps   xmm2, xmm6
0000000142ce4b8b  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ce4b8f  0f58c6               addps    xmm0, xmm6
0000000142ce4b92  410f59c0             mulps    xmm0, xmm8
0000000142ce4b96  0f5cd0               subps    xmm2, xmm0
0000000142ce4b99  f30f10040f           movss    xmm0, dword ptr [rdi + rcx]
0000000142ce4b9e  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce4ba2  4883c70c             add      rdi, 0xc
0000000142ce4ba6  0f59d7               mulps    xmm2, xmm7
0000000142ce4ba9  0f59c2               mulps    xmm0, xmm2
0000000142ce4bac  0f59da               mulps    xmm3, xmm2
0000000142ce4baf  0f59ca               mulps    xmm1, xmm2
0000000142ce4bb2  410f5804d0           addps    xmm0, xmmword ptr [r8 + rdx*8]
0000000142ce4bb7  0f58eb               addps    xmm5, xmm3
0000000142ce4bba  0f58f1               addps    xmm6, xmm1
0000000142ce4bbd  410f1104d0           movups   xmmword ptr [r8 + rdx*8], xmm0
0000000142ce4bc2  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce4bc9  420f112cc8           movups   xmmword ptr [rax + r9*8], xmm5
0000000142ce4bce  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce4bd5  420f1134d0           movups   xmmword ptr [rax + r10*8], xmm6
0000000142ce4bda  0fbf83f6000000       movsx    eax, word ptr [rbx + 0xf6]
0000000142ce4be1  443bd8               cmp      r11d, eax
0000000142ce4be4  0f8c46ffffff         jl       0x142ce4b30
0000000142ce4bea  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142ce4bef  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142ce4bf4  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142ce4bf9  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000142ce4bfe  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000142ce4c03  4883c430             add      rsp, 0x30
0000000142ce4c07  5b                   pop      rbx
0000000142ce4c08  c3                   ret      
