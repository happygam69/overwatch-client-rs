; 0x142ce4870..0x142ce4975 linear .pdata disassembly
0000000142ce4870  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142ce4875  57                   push     rdi
0000000142ce4876  4883ec30             sub      rsp, 0x30
0000000142ce487a  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142ce487d  488d8160020000       lea      rax, [rcx + 0x260]
0000000142ce4884  488bf9               mov      rdi, rcx
0000000142ce4887  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142ce488c  0f57f6               xorps    xmm6, xmm6
0000000142ce488f  0f1100               movups   xmmword ptr [rax], xmm0
0000000142ce4892  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142ce4896  0f114810             movups   xmmword ptr [rax + 0x10], xmm1
0000000142ce489a  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142ce489e  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000142ce48a2  0f104a30             movups   xmm1, xmmword ptr [rdx + 0x30]
0000000142ce48a6  0f114830             movups   xmmword ptr [rax + 0x30], xmm1
0000000142ce48aa  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142ce48ae  0f114040             movups   xmmword ptr [rax + 0x40], xmm0
0000000142ce48b2  0f104a50             movups   xmm1, xmmword ptr [rdx + 0x50]
0000000142ce48b6  0f114850             movups   xmmword ptr [rax + 0x50], xmm1
0000000142ce48ba  0f104260             movups   xmm0, xmmword ptr [rdx + 0x60]
0000000142ce48be  0f114060             movups   xmmword ptr [rax + 0x60], xmm0
0000000142ce48c2  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
0000000142ce48c6  0f114070             movups   xmmword ptr [rax + 0x70], xmm0
0000000142ce48ca  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
0000000142ce48d1  0f118880000000       movups   xmmword ptr [rax + 0x80], xmm1
0000000142ce48d8  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
0000000142ce48df  0f118090000000       movups   xmmword ptr [rax + 0x90], xmm0
0000000142ce48e6  0fbf81f8000000       movsx    eax, word ptr [rcx + 0xf8]
0000000142ce48ed  660f6ec0             movd     xmm0, eax
0000000142ce48f1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142ce48f4  0f2fc6               comiss   xmm0, xmm6
0000000142ce48f7  760c                 jbe      0x142ce4905
0000000142ce48f9  f30f1035e3612900     movss    xmm6, dword ptr [rip + 0x2961e3]
0000000142ce4901  f30f5ef0             divss    xmm6, xmm0
0000000142ce4905  33db                 xor      ebx, ebx
0000000142ce4907  ffc0                 inc      eax
0000000142ce4909  85c0                 test     eax, eax
0000000142ce490b  7e58                 jle      0x142ce4965
0000000142ce490d  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142ce4912  8bf3                 mov      esi, ebx
0000000142ce4914  0f1f4000             nop      dword ptr [rax]
0000000142ce4918  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce4920  f30f108fd0020000     movss    xmm1, dword ptr [rdi + 0x2d0]
0000000142ce4928  660f6ec3             movd     xmm0, ebx
0000000142ce492c  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142ce492f  f30f59c6             mulss    xmm0, xmm6
0000000142ce4933  e8c8a09eff           call     0x1426cea00
0000000142ce4938  488b8790010000       mov      rax, qword ptr [rdi + 0x190]
0000000142ce493f  488d7604             lea      rsi, [rsi + 4]
0000000142ce4943  f30f5987cc020000     mulss    xmm0, dword ptr [rdi + 0x2cc]
0000000142ce494b  ffc3                 inc      ebx
0000000142ce494d  f30f114406fc         movss    dword ptr [rsi + rax - 4], xmm0
0000000142ce4953  0fbf87f8000000       movsx    eax, word ptr [rdi + 0xf8]
0000000142ce495a  ffc0                 inc      eax
0000000142ce495c  3bd8                 cmp      ebx, eax
0000000142ce495e  7cc0                 jl       0x142ce4920
0000000142ce4960  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142ce4965  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142ce496a  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142ce496f  4883c430             add      rsp, 0x30
0000000142ce4973  5f                   pop      rdi
0000000142ce4974  c3                   ret      
