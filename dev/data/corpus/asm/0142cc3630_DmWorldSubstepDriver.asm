; 0x142cc3630..0x142cc3814 linear .pdata disassembly
0000000142cc3630  4c8bdc               mov      r11, rsp
0000000142cc3633  49895b18             mov      qword ptr [r11 + 0x18], rbx
0000000142cc3637  49896b20             mov      qword ptr [r11 + 0x20], rbp
0000000142cc363b  56                   push     rsi
0000000142cc363c  4154                 push     r12
0000000142cc363e  4157                 push     r15
0000000142cc3640  4883ec70             sub      rsp, 0x70
0000000142cc3644  8bac24b0000000       mov      ebp, dword ptr [rsp + 0xb0]
0000000142cc364b  458bf9               mov      r15d, r9d
0000000142cc364e  488bb424b8000000     mov      rsi, qword ptr [rsp + 0xb8]
0000000142cc3656  458be0               mov      r12d, r8d
0000000142cc3659  488bd9               mov      rbx, rcx
0000000142cc365c  85ed                 test     ebp, ebp
0000000142cc365e  0f849a010000         je       0x142cc37fe
0000000142cc3664  0f281595132c00       movaps   xmm2, xmmword ptr [rip + 0x2c1395]
0000000142cc366b  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142cc3670  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142cc3673  0f28c6               movaps   xmm0, xmm6
0000000142cc3676  0fc2c200             cmpeqps  xmm0, xmm2
0000000142cc367a  0f50c0               movmskps eax, xmm0
0000000142cc367d  83f80f               cmp      eax, 0xf
0000000142cc3680  0f8473010000         je       0x142cc37f9
0000000142cc3686  49897b08             mov      qword ptr [r11 + 8], rdi
0000000142cc368a  4863be0c010000       movsxd   rdi, dword ptr [rsi + 0x10c]
0000000142cc3691  85ff                 test     edi, edi
0000000142cc3693  0f8458010000         je       0x142cc37f1
0000000142cc3699  80b99001000000       cmp      byte ptr [rcx + 0x190], 0
0000000142cc36a0  4d897310             mov      qword ptr [r11 + 0x10], r14
0000000142cc36a4  741d                 je       0x142cc36c3
0000000142cc36a6  4881c1b0010000       add      rcx, 0x1b0
0000000142cc36ad  488bd3               mov      rdx, rbx
0000000142cc36b0  e8bbc2feff           call     0x142caf970
0000000142cc36b5  c6839001000000       mov      byte ptr [rbx + 0x190], 0
0000000142cc36bc  0f28153d132c00       movaps   xmm2, xmmword ptr [rip + 0x2c133d]
0000000142cc36c3  4c8bf7               mov      r14, rdi
0000000142cc36c6  33ff                 xor      edi, edi
0000000142cc36c8  4d85f6               test     r14, r14
0000000142cc36cb  7e6b                 jle      0x142cc3738
0000000142cc36cd  8bd7                 mov      edx, edi
0000000142cc36cf  90                   nop      
0000000142cc36d0  488b8600010000       mov      rax, qword ptr [rsi + 0x100]
0000000142cc36d7  488b04d0             mov      rax, qword ptr [rax + rdx*8]
0000000142cc36db  4c8bc8               mov      r9, rax
0000000142cc36de  49c1e920             shr      r9, 0x20
0000000142cc36e2  85c0                 test     eax, eax
0000000142cc36e4  0f88ff000000         js       0x142cc37e9
0000000142cc36ea  3b8394020000         cmp      eax, dword ptr [rbx + 0x294]
0000000142cc36f0  0f8df3000000         jge      0x142cc37e9
0000000142cc36f6  4863c8               movsxd   rcx, eax
0000000142cc36f9  4c69c1c0010000       imul     r8, rcx, 0x1c0
0000000142cc3700  488b8b88020000       mov      rcx, qword ptr [rbx + 0x288]
0000000142cc3707  41390408             cmp      dword ptr [r8 + rcx], eax
0000000142cc370b  0f85d8000000         jne      0x142cc37e9
0000000142cc3711  6645398c0898010000   cmp      word ptr [r8 + rcx + 0x198], r9w
0000000142cc371a  0f85c9000000         jne      0x142cc37e9
0000000142cc3720  48ffc2               inc      rdx
0000000142cc3723  41c68408b301000001   mov      byte ptr [r8 + rcx + 0x1b3], 1
0000000142cc372c  493bd6               cmp      rdx, r14
0000000142cc372f  7c9f                 jl       0x142cc36d0
0000000142cc3731  0f2815c8122c00       movaps   xmm2, xmmword ptr [rip + 0x2c12c8]
0000000142cc3738  660f6f05b0732b00     movdqa   xmm0, xmmword ptr [rip + 0x2b73b0]
0000000142cc3740  660f6f0de8d86c00     movdqa   xmm1, xmmword ptr [rip + 0x6cd8e8]
0000000142cc3748  0f54c6               andps    xmm0, xmm6
0000000142cc374b  0fb683c5040000       movzx    eax, byte ptr [rbx + 0x4c5]
0000000142cc3752  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142cc3757  4489642450           mov      dword ptr [rsp + 0x50], r12d
0000000142cc375c  44897c2454           mov      dword ptr [rsp + 0x54], r15d
0000000142cc3761  66c74424590001       mov      word ptr [rsp + 0x59], 0x100
0000000142cc3768  88442458             mov      byte ptr [rsp + 0x58], al
0000000142cc376c  0fc2c801             cmpltps  xmm1, xmm0
0000000142cc3770  660f6f05782b2e00     movdqa   xmm0, xmmword ptr [rip + 0x2e2b78]
0000000142cc3778  0f5ec6               divps    xmm0, xmm6
0000000142cc377b  0f54c1               andps    xmm0, xmm1
0000000142cc377e  0f55ca               andnps   xmm1, xmm2
0000000142cc3781  0f56c1               orps     xmm0, xmm1
0000000142cc3784  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc3789  0f280590753a00       movaps   xmm0, xmmword ptr [rip + 0x3a7590]
0000000142cc3790  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc3795  85ed                 test     ebp, ebp
0000000142cc3797  7e1d                 jle      0x142cc37b6
0000000142cc3799  0f1f8000000000       nop      dword ptr [rax]
0000000142cc37a0  4c8bc6               mov      r8, rsi
0000000142cc37a3  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc37a8  488bcb               mov      rcx, rbx
0000000142cc37ab  e860edffff           call     0x142cc2510
0000000142cc37b0  4883ed01             sub      rbp, 1
0000000142cc37b4  75ea                 jne      0x142cc37a0
0000000142cc37b6  4d85f6               test     r14, r14
0000000142cc37b9  7e2e                 jle      0x142cc37e9
0000000142cc37bb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc37c0  488b8600010000       mov      rax, qword ptr [rsi + 0x100]
0000000142cc37c7  48630cf8             movsxd   rcx, dword ptr [rax + rdi*8]
0000000142cc37cb  48ffc7               inc      rdi
0000000142cc37ce  488b8388020000       mov      rax, qword ptr [rbx + 0x288]
0000000142cc37d5  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cc37dc  c68402b301000000     mov      byte ptr [rdx + rax + 0x1b3], 0
0000000142cc37e4  493bfe               cmp      rdi, r14
0000000142cc37e7  7cd7                 jl       0x142cc37c0
0000000142cc37e9  4c8bb42498000000     mov      r14, qword ptr [rsp + 0x98]
0000000142cc37f1  488bbc2490000000     mov      rdi, qword ptr [rsp + 0x90]
0000000142cc37f9  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cc37fe  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000142cc3803  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000142cc3807  498b6b38             mov      rbp, qword ptr [r11 + 0x38]
0000000142cc380b  498be3               mov      rsp, r11
0000000142cc380e  415f                 pop      r15
0000000142cc3810  415c                 pop      r12
0000000142cc3812  5e                   pop      rsi
0000000142cc3813  c3                   ret      
