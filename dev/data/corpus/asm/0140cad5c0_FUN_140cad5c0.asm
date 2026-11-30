; 0x140cad5c0..0x140cad847 linear .pdata disassembly
0000000140cad5c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cad5c5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cad5ca  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140cad5cf  57                   push     rdi
0000000140cad5d0  4156                 push     r14
0000000140cad5d2  4157                 push     r15
0000000140cad5d4  4883ec40             sub      rsp, 0x40
0000000140cad5d8  80bc248000000000     cmp      byte ptr [rsp + 0x80], 0
0000000140cad5e0  488d7118             lea      rsi, [rcx + 0x18]
0000000140cad5e4  410fb6e9             movzx    ebp, r9b
0000000140cad5e8  488d591c             lea      rbx, [rcx + 0x1c]
0000000140cad5ec  4d8bf0               mov      r14, r8
0000000140cad5ef  4c8bfa               mov      r15, rdx
0000000140cad5f2  488bf9               mov      rdi, rcx
0000000140cad5f5  7459                 je       0x140cad650
0000000140cad5f7  448b16               mov      r10d, dword ptr [rsi]
0000000140cad5fa  8b03                 mov      eax, dword ptr [rbx]
0000000140cad5fc  413bc2               cmp      eax, r10d
0000000140cad5ff  7334                 jae      0x140cad635
0000000140cad601  4c8b4708             mov      r8, qword ptr [rdi + 8]
0000000140cad605  8d5001               lea      edx, [rax + 1]
0000000140cad608  8bc8                 mov      ecx, eax
0000000140cad60a  8913                 mov      dword ptr [rbx], edx
0000000140cad60c  c1ea06               shr      edx, 6
0000000140cad60f  49d3e8               shr      r8, cl
0000000140cad612  c1e806               shr      eax, 6
0000000140cad615  3bc2                 cmp      eax, edx
0000000140cad617  7416                 je       0x140cad62f
0000000140cad619  418d423f             lea      eax, [r10 + 0x3f]
0000000140cad61d  c1e806               shr      eax, 6
0000000140cad620  3bd0                 cmp      edx, eax
0000000140cad622  730b                 jae      0x140cad62f
0000000140cad624  488b07               mov      rax, qword ptr [rdi]
0000000140cad627  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cad62b  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140cad62f  41f6c001             test     r8b, 1
0000000140cad633  751b                 jne      0x140cad650
0000000140cad635  418b07               mov      eax, dword ptr [r15]
0000000140cad638  418906               mov      dword ptr [r14], eax
0000000140cad63b  418b4704             mov      eax, dword ptr [r15 + 4]
0000000140cad63f  41894604             mov      dword ptr [r14 + 4], eax
0000000140cad643  418b4708             mov      eax, dword ptr [r15 + 8]
0000000140cad647  41894608             mov      dword ptr [r14 + 8], eax
0000000140cad64b  e9de010000           jmp      0x140cad82e
0000000140cad650  4084ed               test     bpl, bpl
0000000140cad653  7554                 jne      0x140cad6a9
0000000140cad655  448b0e               mov      r9d, dword ptr [rsi]
0000000140cad658  8b03                 mov      eax, dword ptr [rbx]
0000000140cad65a  413bc1               cmp      eax, r9d
0000000140cad65d  734a                 jae      0x140cad6a9
0000000140cad65f  4c8b4708             mov      r8, qword ptr [rdi + 8]
0000000140cad663  8d5001               lea      edx, [rax + 1]
0000000140cad666  8bc8                 mov      ecx, eax
0000000140cad668  8913                 mov      dword ptr [rbx], edx
0000000140cad66a  c1ea06               shr      edx, 6
0000000140cad66d  49d3e8               shr      r8, cl
0000000140cad670  c1e806               shr      eax, 6
0000000140cad673  3bc2                 cmp      eax, edx
0000000140cad675  741e                 je       0x140cad695
0000000140cad677  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad67b  c1e806               shr      eax, 6
0000000140cad67e  3bd0                 cmp      edx, eax
0000000140cad680  7313                 jae      0x140cad695
0000000140cad682  488b07               mov      rax, qword ptr [rdi]
0000000140cad685  488d7718             lea      rsi, [rdi + 0x18]
0000000140cad689  488d5f1c             lea      rbx, [rdi + 0x1c]
0000000140cad68d  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cad691  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140cad695  41f6c001             test     r8b, 1
0000000140cad699  740e                 je       0x140cad6a9
0000000140cad69b  33c0                 xor      eax, eax
0000000140cad69d  498906               mov      qword ptr [r14], rax
0000000140cad6a0  41894608             mov      dword ptr [r14 + 8], eax
0000000140cad6a4  e985010000           jmp      0x140cad82e
0000000140cad6a9  f3410f1006           movss    xmm0, dword ptr [r14]
0000000140cad6ae  4533c9               xor      r9d, r9d
0000000140cad6b1  f3410f100f           movss    xmm1, dword ptr [r15]
0000000140cad6b6  4d8bc6               mov      r8, r14
0000000140cad6b9  4c89642460           mov      qword ptr [rsp + 0x60], r12
0000000140cad6be  488bcf               mov      rcx, rdi
0000000140cad6c1  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140cad6c6  f30f103516d42c02     movss    xmm6, dword ptr [rip + 0x22cd416]
0000000140cad6ce  f30f58c6             addss    xmm0, xmm6
0000000140cad6d2  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140cad6d7  f30f103d19392d02     movss    xmm7, dword ptr [rip + 0x22d3919]
0000000140cad6df  f30f58ce             addss    xmm1, xmm6
0000000140cad6e3  f30f59c7             mulss    xmm0, xmm7
0000000140cad6e7  f30f59cf             mulss    xmm1, xmm7
0000000140cad6eb  f3410f1106           movss    dword ptr [r14], xmm0
0000000140cad6f0  e80b030000           call     0x140cada00
0000000140cad6f5  f3410f1006           movss    xmm0, dword ptr [r14]
0000000140cad6fa  4d8d4604             lea      r8, [r14 + 4]
0000000140cad6fe  f30f58c0             addss    xmm0, xmm0
0000000140cad702  4533c9               xor      r9d, r9d
0000000140cad705  488bcf               mov      rcx, rdi
0000000140cad708  f30f5cc6             subss    xmm0, xmm6
0000000140cad70c  f3410f1106           movss    dword ptr [r14], xmm0
0000000140cad711  f3410f104604         movss    xmm0, dword ptr [r14 + 4]
0000000140cad717  f3410f104f04         movss    xmm1, dword ptr [r15 + 4]
0000000140cad71d  f30f58c6             addss    xmm0, xmm6
0000000140cad721  f30f58ce             addss    xmm1, xmm6
0000000140cad725  f30f59c7             mulss    xmm0, xmm7
0000000140cad729  f30f59cf             mulss    xmm1, xmm7
0000000140cad72d  f3410f114604         movss    dword ptr [r14 + 4], xmm0
0000000140cad733  e8c8020000           call     0x140cada00
0000000140cad738  f3410f104604         movss    xmm0, dword ptr [r14 + 4]
0000000140cad73e  f30f58c0             addss    xmm0, xmm0
0000000140cad742  f30f5cc6             subss    xmm0, xmm6
0000000140cad746  f3410f114604         movss    dword ptr [r14 + 4], xmm0
0000000140cad74c  4084ed               test     bpl, bpl
0000000140cad74f  744a                 je       0x140cad79b
0000000140cad751  f3410f104608         movss    xmm0, dword ptr [r14 + 8]
0000000140cad757  4d8d4608             lea      r8, [r14 + 8]
0000000140cad75b  f3410f104f08         movss    xmm1, dword ptr [r15 + 8]
0000000140cad761  f30f58c6             addss    xmm0, xmm6
0000000140cad765  f30f58ce             addss    xmm1, xmm6
0000000140cad769  4533c9               xor      r9d, r9d
0000000140cad76c  488bcf               mov      rcx, rdi
0000000140cad76f  f30f59c7             mulss    xmm0, xmm7
0000000140cad773  f30f59cf             mulss    xmm1, xmm7
0000000140cad777  f3410f114608         movss    dword ptr [r14 + 8], xmm0
0000000140cad77d  e87e020000           call     0x140cada00
0000000140cad782  f3410f104608         movss    xmm0, dword ptr [r14 + 8]
0000000140cad788  f30f58c0             addss    xmm0, xmm0
0000000140cad78c  f30f5cc6             subss    xmm0, xmm6
0000000140cad790  f3410f114608         movss    dword ptr [r14 + 8], xmm0
0000000140cad796  e984000000           jmp      0x140cad81f
0000000140cad79b  448b0e               mov      r9d, dword ptr [rsi]
0000000140cad79e  8b03                 mov      eax, dword ptr [rbx]
0000000140cad7a0  413bc1               cmp      eax, r9d
0000000140cad7a3  7204                 jb       0x140cad7a9
0000000140cad7a5  32d2                 xor      dl, dl
0000000140cad7a7  eb36                 jmp      0x140cad7df
0000000140cad7a9  488b5708             mov      rdx, qword ptr [rdi + 8]
0000000140cad7ad  448d4001             lea      r8d, [rax + 1]
0000000140cad7b1  8bc8                 mov      ecx, eax
0000000140cad7b3  448903               mov      dword ptr [rbx], r8d
0000000140cad7b6  41c1e806             shr      r8d, 6
0000000140cad7ba  48d3ea               shr      rdx, cl
0000000140cad7bd  c1e806               shr      eax, 6
0000000140cad7c0  413bc0               cmp      eax, r8d
0000000140cad7c3  7417                 je       0x140cad7dc
0000000140cad7c5  418d413f             lea      eax, [r9 + 0x3f]
0000000140cad7c9  c1e806               shr      eax, 6
0000000140cad7cc  443bc0               cmp      r8d, eax
0000000140cad7cf  730b                 jae      0x140cad7dc
0000000140cad7d1  488b07               mov      rax, qword ptr [rdi]
0000000140cad7d4  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140cad7d8  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140cad7dc  80e201               and      dl, 1
0000000140cad7df  f3410f1006           movss    xmm0, dword ptr [r14]
0000000140cad7e4  f3410f104e04         movss    xmm1, dword ptr [r14 + 4]
0000000140cad7ea  f30f59c0             mulss    xmm0, xmm0
0000000140cad7ee  f30f59c9             mulss    xmm1, xmm1
0000000140cad7f2  f30f5cf0             subss    xmm6, xmm0
0000000140cad7f6  0f57c0               xorps    xmm0, xmm0
0000000140cad7f9  f30f5cf1             subss    xmm6, xmm1
0000000140cad7fd  0f28c8               movaps   xmm1, xmm0
0000000140cad800  f30f5fce             maxss    xmm1, xmm6
0000000140cad804  f30f51c1             sqrtss   xmm0, xmm1
0000000140cad808  f3410f114608         movss    dword ptr [r14 + 8], xmm0
0000000140cad80e  84d2                 test     dl, dl
0000000140cad810  740d                 je       0x140cad81f
0000000140cad812  0f5705873f2d02       xorps    xmm0, xmmword ptr [rip + 0x22d3f87]
0000000140cad819  f3410f114608         movss    dword ptr [r14 + 8], xmm0
0000000140cad81f  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140cad824  4c8b642460           mov      r12, qword ptr [rsp + 0x60]
0000000140cad829  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140cad82e  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140cad833  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140cad838  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000140cad83d  4883c440             add      rsp, 0x40
0000000140cad841  415f                 pop      r15
0000000140cad843  415e                 pop      r14
0000000140cad845  5f                   pop      rdi
0000000140cad846  c3                   ret      
