; 0x140cb0bc0..0x140cb0da9 linear .pdata disassembly
0000000140cb0bc0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb0bc5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cb0bca  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb0bcf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cb0bd4  4156                 push     r14
0000000140cb0bd6  498bf8               mov      rdi, r8
0000000140cb0bd9  488bf1               mov      rsi, rcx
0000000140cb0bdc  493bd0               cmp      rdx, r8
0000000140cb0bdf  0f84a5010000         je       0x140cb0d8a
0000000140cb0be5  660f6f25039f2c02     movdqa   xmm4, xmmword ptr [rip + 0x22c9f03]
0000000140cb0bed  482bfa               sub      rdi, rdx
0000000140cb0bf0  f30f101d203f2d02     movss    xmm3, dword ptr [rip + 0x22d3f20]
0000000140cb0bf8  4533d2               xor      r10d, r10d
0000000140cb0bfb  48c1ff06             sar      rdi, 6
0000000140cb0bff  448d77ff             lea      r14d, [rdi - 1]
0000000140cb0c03  418bde               mov      ebx, r14d
0000000140cb0c06  4585f6               test     r14d, r14d
0000000140cb0c09  7e64                 jle      0x140cb0c6f
0000000140cb0c0b  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb0c11  468d1c13             lea      r11d, [rbx + r10]
0000000140cb0c15  41d1fb               sar      r11d, 1
0000000140cb0c18  4963cb               movsxd   rcx, r11d
0000000140cb0c1b  48c1e106             shl      rcx, 6
0000000140cb0c1f  f30f104c1118         movss    xmm1, dword ptr [rcx + rdx + 0x18]
0000000140cb0c25  0f28c1               movaps   xmm0, xmm1
0000000140cb0c28  f30f5cc2             subss    xmm0, xmm2
0000000140cb0c2c  0f54c4               andps    xmm0, xmm4
0000000140cb0c2f  0f2fc3               comiss   xmm0, xmm3
0000000140cb0c32  7718                 ja       0x140cb0c4c
0000000140cb0c34  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0c38  3944111c             cmp      dword ptr [rcx + rdx + 0x1c], eax
0000000140cb0c3c  7509                 jne      0x140cb0c47
0000000140cb0c3e  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0c42  4839441110           cmp      qword ptr [rcx + rdx + 0x10], rax
0000000140cb0c47  0f92c1               setb     cl
0000000140cb0c4a  eb06                 jmp      0x140cb0c52
0000000140cb0c4c  0f2fd1               comiss   xmm2, xmm1
0000000140cb0c4f  0f97c1               seta     cl
0000000140cb0c52  84c9                 test     cl, cl
0000000140cb0c54  418d4301             lea      eax, [r11 + 1]
0000000140cb0c58  410f44c2             cmove    eax, r10d
0000000140cb0c5c  410f44db             cmove    ebx, r11d
0000000140cb0c60  448bd0               mov      r10d, eax
0000000140cb0c63  3bc3                 cmp      eax, ebx
0000000140cb0c65  7caa                 jl       0x140cb0c11
0000000140cb0c67  85c0                 test     eax, eax
0000000140cb0c69  0f881b010000         js       0x140cb0d8a
0000000140cb0c6f  f3410f104918         movss    xmm1, dword ptr [r9 + 0x18]
0000000140cb0c75  418bca               mov      ecx, r10d
0000000140cb0c78  48c1e106             shl      rcx, 6
0000000140cb0c7c  f30f10541118         movss    xmm2, dword ptr [rcx + rdx + 0x18]
0000000140cb0c82  0f28c2               movaps   xmm0, xmm2
0000000140cb0c85  f30f5cc1             subss    xmm0, xmm1
0000000140cb0c89  0f54c4               andps    xmm0, xmm4
0000000140cb0c8c  453bd6               cmp      r10d, r14d
0000000140cb0c8f  0f8c85000000         jl       0x140cb0d1a
0000000140cb0c95  0f2fc3               comiss   xmm0, xmm3
0000000140cb0c98  4d8bd1               mov      r10, r9
0000000140cb0c9b  7719                 ja       0x140cb0cb6
0000000140cb0c9d  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0ca1  3944111c             cmp      dword ptr [rcx + rdx + 0x1c], eax
0000000140cb0ca5  7509                 jne      0x140cb0cb0
0000000140cb0ca7  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0cab  4839441110           cmp      qword ptr [rcx + rdx + 0x10], rax
0000000140cb0cb0  410f92c0             setb     r8b
0000000140cb0cb4  eb07                 jmp      0x140cb0cbd
0000000140cb0cb6  0f2fca               comiss   xmm1, xmm2
0000000140cb0cb9  410f97c0             seta     r8b
0000000140cb0cbd  b81c000000           mov      eax, 0x1c
0000000140cb0cc2  4584c0               test     r8b, r8b
0000000140cb0cc5  7407                 je       0x140cb0cce
0000000140cb0cc7  893e                 mov      dword ptr [rsi], edi
0000000140cb0cc9  e9c2000000           jmp      0x140cb0d90
0000000140cb0cce  448936               mov      dword ptr [rsi], r14d
0000000140cb0cd1  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb0cd7  f30f104c1118         movss    xmm1, dword ptr [rcx + rdx + 0x18]
0000000140cb0cdd  0f28c2               movaps   xmm0, xmm2
0000000140cb0ce0  f30f5cc1             subss    xmm0, xmm1
0000000140cb0ce4  0f54c4               andps    xmm0, xmm4
0000000140cb0ce7  0f2fc3               comiss   xmm0, xmm3
0000000140cb0cea  7721                 ja       0x140cb0d0d
0000000140cb0cec  448b44111c           mov      r8d, dword ptr [rcx + rdx + 0x1c]
0000000140cb0cf1  46390410             cmp      dword ptr [rax + r10], r8d
0000000140cb0cf5  7509                 jne      0x140cb0d00
0000000140cb0cf7  488b441110           mov      rax, qword ptr [rcx + rdx + 0x10]
0000000140cb0cfc  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0d00  0f92c0               setb     al
0000000140cb0d03  84c0                 test     al, al
0000000140cb0d05  0f94c0               sete     al
0000000140cb0d08  e985000000           jmp      0x140cb0d92
0000000140cb0d0d  0f2fca               comiss   xmm1, xmm2
0000000140cb0d10  0f97c0               seta     al
0000000140cb0d13  84c0                 test     al, al
0000000140cb0d15  0f94c0               sete     al
0000000140cb0d18  eb78                 jmp      0x140cb0d92
0000000140cb0d1a  0f2fc3               comiss   xmm0, xmm3
0000000140cb0d1d  4d8bd9               mov      r11, r9
0000000140cb0d20  7719                 ja       0x140cb0d3b
0000000140cb0d22  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0d26  3944111c             cmp      dword ptr [rcx + rdx + 0x1c], eax
0000000140cb0d2a  7509                 jne      0x140cb0d35
0000000140cb0d2c  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0d30  4839441110           cmp      qword ptr [rcx + rdx + 0x10], rax
0000000140cb0d35  410f92c0             setb     r8b
0000000140cb0d39  eb07                 jmp      0x140cb0d42
0000000140cb0d3b  0f2fca               comiss   xmm1, xmm2
0000000140cb0d3e  410f97c0             seta     r8b
0000000140cb0d42  b81c000000           mov      eax, 0x1c
0000000140cb0d47  4584c0               test     r8b, r8b
0000000140cb0d4a  7539                 jne      0x140cb0d85
0000000140cb0d4c  0f28c1               movaps   xmm0, xmm1
0000000140cb0d4f  f30f5cc2             subss    xmm0, xmm2
0000000140cb0d53  0f54c4               andps    xmm0, xmm4
0000000140cb0d56  0f2fc3               comiss   xmm0, xmm3
0000000140cb0d59  7719                 ja       0x140cb0d74
0000000140cb0d5b  448b44111c           mov      r8d, dword ptr [rcx + rdx + 0x1c]
0000000140cb0d60  45390403             cmp      dword ptr [r11 + rax], r8d
0000000140cb0d64  7509                 jne      0x140cb0d6f
0000000140cb0d66  488b441110           mov      rax, qword ptr [rcx + rdx + 0x10]
0000000140cb0d6b  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0d6f  0f92c0               setb     al
0000000140cb0d72  eb06                 jmp      0x140cb0d7a
0000000140cb0d74  0f2fd1               comiss   xmm2, xmm1
0000000140cb0d77  0f97c0               seta     al
0000000140cb0d7a  84c0                 test     al, al
0000000140cb0d7c  7507                 jne      0x140cb0d85
0000000140cb0d7e  448916               mov      dword ptr [rsi], r10d
0000000140cb0d81  b001                 mov      al, 1
0000000140cb0d83  eb0d                 jmp      0x140cb0d92
0000000140cb0d85  448916               mov      dword ptr [rsi], r10d
0000000140cb0d88  eb06                 jmp      0x140cb0d90
0000000140cb0d8a  c70600000000         mov      dword ptr [rsi], 0
0000000140cb0d90  32c0                 xor      al, al
0000000140cb0d92  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000140cb0d97  488b6c2418           mov      rbp, qword ptr [rsp + 0x18]
0000000140cb0d9c  488b742420           mov      rsi, qword ptr [rsp + 0x20]
0000000140cb0da1  488b7c2428           mov      rdi, qword ptr [rsp + 0x28]
0000000140cb0da6  415e                 pop      r14
0000000140cb0da8  c3                   ret      
