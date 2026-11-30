; 0x140cb09b0..0x140cb0bb5 linear .pdata disassembly
0000000140cb09b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb09b5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cb09ba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb09bf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cb09c4  4156                 push     r14
0000000140cb09c6  4c8bd2               mov      r10, rdx
0000000140cb09c9  488bf9               mov      rdi, rcx
0000000140cb09cc  493bd0               cmp      rdx, r8
0000000140cb09cf  0f84c1010000         je       0x140cb0b96
0000000140cb09d5  660f6f2513a12c02     movdqa   xmm4, xmmword ptr [rip + 0x22ca113]
0000000140cb09dd  4c2bc2               sub      r8, rdx
0000000140cb09e0  f30f101d30412d02     movss    xmm3, dword ptr [rip + 0x22d4130]
0000000140cb09e8  48b82549922449922449 movabs   rax, 0x4924924924924925
0000000140cb09f2  49f7e8               imul     r8
0000000140cb09f5  4533db               xor      r11d, r11d
0000000140cb09f8  488bea               mov      rbp, rdx
0000000140cb09fb  48c1fd04             sar      rbp, 4
0000000140cb09ff  488bc5               mov      rax, rbp
0000000140cb0a02  48c1e83f             shr      rax, 0x3f
0000000140cb0a06  4803e8               add      rbp, rax
0000000140cb0a09  448d75ff             lea      r14d, [rbp - 1]
0000000140cb0a0d  418bde               mov      ebx, r14d
0000000140cb0a10  4585f6               test     r14d, r14d
0000000140cb0a13  7e6b                 jle      0x140cb0a80
0000000140cb0a15  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb0a1b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cb0a20  468d041b             lea      r8d, [rbx + r11]
0000000140cb0a24  41d1f8               sar      r8d, 1
0000000140cb0a27  4963c0               movsxd   rax, r8d
0000000140cb0a2a  486bc838             imul     rcx, rax, 0x38
0000000140cb0a2e  f3420f104c1118       movss    xmm1, dword ptr [rcx + r10 + 0x18]
0000000140cb0a35  0f28c1               movaps   xmm0, xmm1
0000000140cb0a38  f30f5cc2             subss    xmm0, xmm2
0000000140cb0a3c  0f54c4               andps    xmm0, xmm4
0000000140cb0a3f  0f2fc3               comiss   xmm0, xmm3
0000000140cb0a42  7719                 ja       0x140cb0a5d
0000000140cb0a44  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0a48  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb0a4d  7509                 jne      0x140cb0a58
0000000140cb0a4f  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0a53  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb0a58  0f92c1               setb     cl
0000000140cb0a5b  eb06                 jmp      0x140cb0a63
0000000140cb0a5d  0f2fd1               comiss   xmm2, xmm1
0000000140cb0a60  0f97c1               seta     cl
0000000140cb0a63  84c9                 test     cl, cl
0000000140cb0a65  418d4001             lea      eax, [r8 + 1]
0000000140cb0a69  410f44c3             cmove    eax, r11d
0000000140cb0a6d  410f44d8             cmove    ebx, r8d
0000000140cb0a71  448bd8               mov      r11d, eax
0000000140cb0a74  3bc3                 cmp      eax, ebx
0000000140cb0a76  7ca8                 jl       0x140cb0a20
0000000140cb0a78  85c0                 test     eax, eax
0000000140cb0a7a  0f8816010000         js       0x140cb0b96
0000000140cb0a80  f3410f104918         movss    xmm1, dword ptr [r9 + 0x18]
0000000140cb0a86  4d8bc1               mov      r8, r9
0000000140cb0a89  418bc3               mov      eax, r11d
0000000140cb0a8c  486bc838             imul     rcx, rax, 0x38
0000000140cb0a90  f3420f10541118       movss    xmm2, dword ptr [rcx + r10 + 0x18]
0000000140cb0a97  0f28c2               movaps   xmm0, xmm2
0000000140cb0a9a  f30f5cc1             subss    xmm0, xmm1
0000000140cb0a9e  0f54c4               andps    xmm0, xmm4
0000000140cb0aa1  453bde               cmp      r11d, r14d
0000000140cb0aa4  0f8c81000000         jl       0x140cb0b2b
0000000140cb0aaa  0f2fc3               comiss   xmm0, xmm3
0000000140cb0aad  7719                 ja       0x140cb0ac8
0000000140cb0aaf  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0ab3  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb0ab8  7509                 jne      0x140cb0ac3
0000000140cb0aba  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0abe  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb0ac3  0f92c2               setb     dl
0000000140cb0ac6  eb06                 jmp      0x140cb0ace
0000000140cb0ac8  0f2fca               comiss   xmm1, xmm2
0000000140cb0acb  0f97c2               seta     dl
0000000140cb0ace  b81c000000           mov      eax, 0x1c
0000000140cb0ad3  84d2                 test     dl, dl
0000000140cb0ad5  7407                 je       0x140cb0ade
0000000140cb0ad7  892f                 mov      dword ptr [rdi], ebp
0000000140cb0ad9  e9be000000           jmp      0x140cb0b9c
0000000140cb0ade  448937               mov      dword ptr [rdi], r14d
0000000140cb0ae1  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb0ae7  f3420f104c1118       movss    xmm1, dword ptr [rcx + r10 + 0x18]
0000000140cb0aee  0f28c2               movaps   xmm0, xmm2
0000000140cb0af1  f30f5cc1             subss    xmm0, xmm1
0000000140cb0af5  0f54c4               andps    xmm0, xmm4
0000000140cb0af8  0f2fc3               comiss   xmm0, xmm3
0000000140cb0afb  7721                 ja       0x140cb0b1e
0000000140cb0afd  428b54111c           mov      edx, dword ptr [rcx + r10 + 0x1c]
0000000140cb0b02  42391400             cmp      dword ptr [rax + r8], edx
0000000140cb0b06  7509                 jne      0x140cb0b11
0000000140cb0b08  4a8b441110           mov      rax, qword ptr [rcx + r10 + 0x10]
0000000140cb0b0d  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0b11  0f92c0               setb     al
0000000140cb0b14  84c0                 test     al, al
0000000140cb0b16  0f94c0               sete     al
0000000140cb0b19  e980000000           jmp      0x140cb0b9e
0000000140cb0b1e  0f2fca               comiss   xmm1, xmm2
0000000140cb0b21  0f97c0               seta     al
0000000140cb0b24  84c0                 test     al, al
0000000140cb0b26  0f94c0               sete     al
0000000140cb0b29  eb73                 jmp      0x140cb0b9e
0000000140cb0b2b  0f2fc3               comiss   xmm0, xmm3
0000000140cb0b2e  7719                 ja       0x140cb0b49
0000000140cb0b30  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb0b34  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb0b39  7509                 jne      0x140cb0b44
0000000140cb0b3b  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0b3f  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb0b44  0f92c2               setb     dl
0000000140cb0b47  eb06                 jmp      0x140cb0b4f
0000000140cb0b49  0f2fca               comiss   xmm1, xmm2
0000000140cb0b4c  0f97c2               seta     dl
0000000140cb0b4f  b81c000000           mov      eax, 0x1c
0000000140cb0b54  84d2                 test     dl, dl
0000000140cb0b56  7539                 jne      0x140cb0b91
0000000140cb0b58  0f28c1               movaps   xmm0, xmm1
0000000140cb0b5b  f30f5cc2             subss    xmm0, xmm2
0000000140cb0b5f  0f54c4               andps    xmm0, xmm4
0000000140cb0b62  0f2fc3               comiss   xmm0, xmm3
0000000140cb0b65  7719                 ja       0x140cb0b80
0000000140cb0b67  428b54111c           mov      edx, dword ptr [rcx + r10 + 0x1c]
0000000140cb0b6c  41391400             cmp      dword ptr [r8 + rax], edx
0000000140cb0b70  7509                 jne      0x140cb0b7b
0000000140cb0b72  4a8b441110           mov      rax, qword ptr [rcx + r10 + 0x10]
0000000140cb0b77  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0b7b  0f92c0               setb     al
0000000140cb0b7e  eb06                 jmp      0x140cb0b86
0000000140cb0b80  0f2fd1               comiss   xmm2, xmm1
0000000140cb0b83  0f97c0               seta     al
0000000140cb0b86  84c0                 test     al, al
0000000140cb0b88  7507                 jne      0x140cb0b91
0000000140cb0b8a  44891f               mov      dword ptr [rdi], r11d
0000000140cb0b8d  b001                 mov      al, 1
0000000140cb0b8f  eb0d                 jmp      0x140cb0b9e
0000000140cb0b91  44891f               mov      dword ptr [rdi], r11d
0000000140cb0b94  eb06                 jmp      0x140cb0b9c
0000000140cb0b96  c70700000000         mov      dword ptr [rdi], 0
0000000140cb0b9c  32c0                 xor      al, al
0000000140cb0b9e  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000140cb0ba3  488b6c2418           mov      rbp, qword ptr [rsp + 0x18]
0000000140cb0ba8  488b742420           mov      rsi, qword ptr [rsp + 0x20]
0000000140cb0bad  488b7c2428           mov      rdi, qword ptr [rsp + 0x28]
0000000140cb0bb2  415e                 pop      r14
0000000140cb0bb4  c3                   ret      
