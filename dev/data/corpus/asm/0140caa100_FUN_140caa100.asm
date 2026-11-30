; 0x140caa100..0x140caa1f9 linear .pdata disassembly
0000000140caa100  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000140caa105  4156                 push     r14
0000000140caa107  4883ec40             sub      rsp, 0x40
0000000140caa10b  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140caa110  4881c1181b0000       add      rcx, 0x1b18
0000000140caa117  f30f1035c5092d02     movss    xmm6, dword ptr [rip + 0x22d09c5]
0000000140caa11f  498be8               mov      rbp, r8
0000000140caa122  e8497deeff           call     0x140b91e70
0000000140caa127  4c8bf0               mov      r14, rax
0000000140caa12a  4885c0               test     rax, rax
0000000140caa12d  0f84b2000000         je       0x140caa1e5
0000000140caa133  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140caa138  33db                 xor      ebx, ebx
0000000140caa13a  395808               cmp      dword ptr [rax + 8], ebx
0000000140caa13d  0f8e89000000         jle      0x140caa1cc
0000000140caa143  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140caa148  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140caa14d  0f57ff               xorps    xmm7, xmm7
0000000140caa150  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000140caa155  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140caa160  4863c3               movsxd   rax, ebx
0000000140caa163  488d0c80             lea      rcx, [rax + rax*4]
0000000140caa167  498b06               mov      rax, qword ptr [r14]
0000000140caa16a  488d0cc8             lea      rcx, [rax + rcx*8]
0000000140caa16e  e8dd9b0c00           call     0x140d73d50
0000000140caa173  488bf0               mov      rsi, rax
0000000140caa176  4885c0               test     rax, rax
0000000140caa179  743a                 je       0x140caa1b5
0000000140caa17b  488b08               mov      rcx, qword ptr [rax]
0000000140caa17e  488d15cb84f802       lea      rdx, [rip + 0x2f884cb]
0000000140caa185  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000140caa189  488bc8               mov      rcx, rax
0000000140caa18c  41ffd0               call     r8
0000000140caa18f  33ff                 xor      edi, edi
0000000140caa191  84c0                 test     al, al
0000000140caa193  480f45fe             cmovne   rdi, rsi
0000000140caa197  4885ff               test     rdi, rdi
0000000140caa19a  7419                 je       0x140caa1b5
0000000140caa19c  488bcf               mov      rcx, rdi
0000000140caa19f  e8cc602000           call     0x140eb0270
0000000140caa1a4  0f2fbfc4010000       comiss   xmm7, dword ptr [rdi + 0x1c4]
0000000140caa1ab  f30f59f0             mulss    xmm6, xmm0
0000000140caa1af  0f92c0               setb     al
0000000140caa1b2  084500               or       byte ptr [rbp], al
0000000140caa1b5  ffc3                 inc      ebx
0000000140caa1b7  413b5e08             cmp      ebx, dword ptr [r14 + 8]
0000000140caa1bb  7ca3                 jl       0x140caa160
0000000140caa1bd  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140caa1c2  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000140caa1c7  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140caa1cc  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140caa1d1  0f28c6               movaps   xmm0, xmm6
0000000140caa1d4  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000140caa1d9  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140caa1de  4883c440             add      rsp, 0x40
0000000140caa1e2  415e                 pop      r14
0000000140caa1e4  c3                   ret      
0000000140caa1e5  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000140caa1ea  0f28c6               movaps   xmm0, xmm6
0000000140caa1ed  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140caa1f2  4883c440             add      rsp, 0x40
0000000140caa1f6  415e                 pop      r14
0000000140caa1f8  c3                   ret      
