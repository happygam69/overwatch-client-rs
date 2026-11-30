; 0x140ca9f40..0x140caa023 linear .pdata disassembly
0000000140ca9f40  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140ca9f45  4157                 push     r15
0000000140ca9f47  4883ec30             sub      rsp, 0x30
0000000140ca9f4b  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140ca9f50  4881c1181b0000       add      rcx, 0x1b18
0000000140ca9f57  f30f1035850b2d02     movss    xmm6, dword ptr [rip + 0x22d0b85]
0000000140ca9f5f  4d8bf8               mov      r15, r8
0000000140ca9f62  e8097feeff           call     0x140b91e70
0000000140ca9f67  4c8bf0               mov      r14, rax
0000000140ca9f6a  4885c0               test     rax, rax
0000000140ca9f6d  0f849c000000         je       0x140caa00f
0000000140ca9f73  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000140ca9f78  33db                 xor      ebx, ebx
0000000140ca9f7a  395808               cmp      dword ptr [rax + 8], ebx
0000000140ca9f7d  7e77                 jle      0x140ca9ff6
0000000140ca9f7f  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000140ca9f84  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000140ca9f89  0f1f8000000000       nop      dword ptr [rax]
0000000140ca9f90  4863c3               movsxd   rax, ebx
0000000140ca9f93  488d0c80             lea      rcx, [rax + rax*4]
0000000140ca9f97  498b06               mov      rax, qword ptr [r14]
0000000140ca9f9a  488d0cc8             lea      rcx, [rax + rcx*8]
0000000140ca9f9e  e8ad9d0c00           call     0x140d73d50
0000000140ca9fa3  488bf0               mov      rsi, rax
0000000140ca9fa6  4885c0               test     rax, rax
0000000140ca9fa9  7439                 je       0x140ca9fe4
0000000140ca9fab  488b08               mov      rcx, qword ptr [rax]
0000000140ca9fae  488d159b86f802       lea      rdx, [rip + 0x2f8869b]
0000000140ca9fb5  4c8b4110             mov      r8, qword ptr [rcx + 0x10]
0000000140ca9fb9  488bc8               mov      rcx, rax
0000000140ca9fbc  41ffd0               call     r8
0000000140ca9fbf  33ff                 xor      edi, edi
0000000140ca9fc1  84c0                 test     al, al
0000000140ca9fc3  480f45fe             cmovne   rdi, rsi
0000000140ca9fc7  4885ff               test     rdi, rdi
0000000140ca9fca  7418                 je       0x140ca9fe4
0000000140ca9fcc  488bcf               mov      rcx, rdi
0000000140ca9fcf  e89c622000           call     0x140eb0270
0000000140ca9fd4  488bcf               mov      rcx, rdi
0000000140ca9fd7  f30f59f0             mulss    xmm6, xmm0
0000000140ca9fdb  e8f0662000           call     0x140eb06d0
0000000140ca9fe0  41c60701             mov      byte ptr [r15], 1
0000000140ca9fe4  ffc3                 inc      ebx
0000000140ca9fe6  413b5e08             cmp      ebx, dword ptr [r14 + 8]
0000000140ca9fea  7ca4                 jl       0x140ca9f90
0000000140ca9fec  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140ca9ff1  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140ca9ff6  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca9ffb  0f28c6               movaps   xmm0, xmm6
0000000140ca9ffe  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000140caa003  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140caa008  4883c430             add      rsp, 0x30
0000000140caa00c  415f                 pop      r15
0000000140caa00e  c3                   ret      
0000000140caa00f  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000140caa014  0f28c6               movaps   xmm0, xmm6
0000000140caa017  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140caa01c  4883c430             add      rsp, 0x30
0000000140caa020  415f                 pop      r15
0000000140caa022  c3                   ret      
