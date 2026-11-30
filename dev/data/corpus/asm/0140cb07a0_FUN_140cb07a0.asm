; 0x140cb07a0..0x140cb09ab linear .pdata disassembly
0000000140cb07a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb07a5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cb07aa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb07af  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cb07b4  4156                 push     r14
0000000140cb07b6  4c8bd2               mov      r10, rdx
0000000140cb07b9  488bf9               mov      rdi, rcx
0000000140cb07bc  493bd0               cmp      rdx, r8
0000000140cb07bf  0f84c7010000         je       0x140cb098c
0000000140cb07c5  660f6f2523a32c02     movdqa   xmm4, xmmword ptr [rip + 0x22ca323]
0000000140cb07cd  4c2bc2               sub      r8, rdx
0000000140cb07d0  f30f101d40432d02     movss    xmm3, dword ptr [rip + 0x22d4340]
0000000140cb07d8  48b8e1e514bc9c829753 movabs   rax, 0x5397829cbc14e5e1
0000000140cb07e2  49f7e8               imul     r8
0000000140cb07e5  4533db               xor      r11d, r11d
0000000140cb07e8  488bea               mov      rbp, rdx
0000000140cb07eb  48c1fd07             sar      rbp, 7
0000000140cb07ef  488bc5               mov      rax, rbp
0000000140cb07f2  48c1e83f             shr      rax, 0x3f
0000000140cb07f6  4803e8               add      rbp, rax
0000000140cb07f9  448d75ff             lea      r14d, [rbp - 1]
0000000140cb07fd  418bde               mov      ebx, r14d
0000000140cb0800  4585f6               test     r14d, r14d
0000000140cb0803  7e6e                 jle      0x140cb0873
0000000140cb0805  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb080b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cb0810  468d041b             lea      r8d, [rbx + r11]
0000000140cb0814  41d1f8               sar      r8d, 1
0000000140cb0817  4963c0               movsxd   rax, r8d
0000000140cb081a  4869c888010000       imul     rcx, rax, 0x188
0000000140cb0821  f3420f104c1118       movss    xmm1, dword ptr [rcx + r10 + 0x18]
0000000140cb0828  0f28c1               movaps   xmm0, xmm1
0000000140cb082b  f30f5cc2             subss    xmm0, xmm2
0000000140cb082f  0f54c4               andps    xmm0, xmm4
0000000140cb0832  0f2fc3               comiss   xmm0, xmm3
0000000140cb0835  7719                 ja       0x140cb0850
0000000140cb0837  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb083b  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb0840  7509                 jne      0x140cb084b
0000000140cb0842  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0846  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb084b  0f92c1               setb     cl
0000000140cb084e  eb06                 jmp      0x140cb0856
0000000140cb0850  0f2fd1               comiss   xmm2, xmm1
0000000140cb0853  0f97c1               seta     cl
0000000140cb0856  84c9                 test     cl, cl
0000000140cb0858  418d4001             lea      eax, [r8 + 1]
0000000140cb085c  410f44c3             cmove    eax, r11d
0000000140cb0860  410f44d8             cmove    ebx, r8d
0000000140cb0864  448bd8               mov      r11d, eax
0000000140cb0867  3bc3                 cmp      eax, ebx
0000000140cb0869  7ca5                 jl       0x140cb0810
0000000140cb086b  85c0                 test     eax, eax
0000000140cb086d  0f8819010000         js       0x140cb098c
0000000140cb0873  f3410f104918         movss    xmm1, dword ptr [r9 + 0x18]
0000000140cb0879  4d8bc1               mov      r8, r9
0000000140cb087c  418bc3               mov      eax, r11d
0000000140cb087f  4869c888010000       imul     rcx, rax, 0x188
0000000140cb0886  f3420f10541118       movss    xmm2, dword ptr [rcx + r10 + 0x18]
0000000140cb088d  0f28c2               movaps   xmm0, xmm2
0000000140cb0890  f30f5cc1             subss    xmm0, xmm1
0000000140cb0894  0f54c4               andps    xmm0, xmm4
0000000140cb0897  453bde               cmp      r11d, r14d
0000000140cb089a  0f8c81000000         jl       0x140cb0921
0000000140cb08a0  0f2fc3               comiss   xmm0, xmm3
0000000140cb08a3  7719                 ja       0x140cb08be
0000000140cb08a5  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb08a9  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb08ae  7509                 jne      0x140cb08b9
0000000140cb08b0  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb08b4  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb08b9  0f92c2               setb     dl
0000000140cb08bc  eb06                 jmp      0x140cb08c4
0000000140cb08be  0f2fca               comiss   xmm1, xmm2
0000000140cb08c1  0f97c2               seta     dl
0000000140cb08c4  b81c000000           mov      eax, 0x1c
0000000140cb08c9  84d2                 test     dl, dl
0000000140cb08cb  7407                 je       0x140cb08d4
0000000140cb08cd  892f                 mov      dword ptr [rdi], ebp
0000000140cb08cf  e9be000000           jmp      0x140cb0992
0000000140cb08d4  448937               mov      dword ptr [rdi], r14d
0000000140cb08d7  f3410f105118         movss    xmm2, dword ptr [r9 + 0x18]
0000000140cb08dd  f3420f104c1118       movss    xmm1, dword ptr [rcx + r10 + 0x18]
0000000140cb08e4  0f28c2               movaps   xmm0, xmm2
0000000140cb08e7  f30f5cc1             subss    xmm0, xmm1
0000000140cb08eb  0f54c4               andps    xmm0, xmm4
0000000140cb08ee  0f2fc3               comiss   xmm0, xmm3
0000000140cb08f1  7721                 ja       0x140cb0914
0000000140cb08f3  428b54111c           mov      edx, dword ptr [rcx + r10 + 0x1c]
0000000140cb08f8  42391400             cmp      dword ptr [rax + r8], edx
0000000140cb08fc  7509                 jne      0x140cb0907
0000000140cb08fe  4a8b441110           mov      rax, qword ptr [rcx + r10 + 0x10]
0000000140cb0903  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0907  0f92c0               setb     al
0000000140cb090a  84c0                 test     al, al
0000000140cb090c  0f94c0               sete     al
0000000140cb090f  e980000000           jmp      0x140cb0994
0000000140cb0914  0f2fca               comiss   xmm1, xmm2
0000000140cb0917  0f97c0               seta     al
0000000140cb091a  84c0                 test     al, al
0000000140cb091c  0f94c0               sete     al
0000000140cb091f  eb73                 jmp      0x140cb0994
0000000140cb0921  0f2fc3               comiss   xmm0, xmm3
0000000140cb0924  7719                 ja       0x140cb093f
0000000140cb0926  418b411c             mov      eax, dword ptr [r9 + 0x1c]
0000000140cb092a  423944111c           cmp      dword ptr [rcx + r10 + 0x1c], eax
0000000140cb092f  7509                 jne      0x140cb093a
0000000140cb0931  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000140cb0935  4a39441110           cmp      qword ptr [rcx + r10 + 0x10], rax
0000000140cb093a  0f92c2               setb     dl
0000000140cb093d  eb06                 jmp      0x140cb0945
0000000140cb093f  0f2fca               comiss   xmm1, xmm2
0000000140cb0942  0f97c2               seta     dl
0000000140cb0945  b81c000000           mov      eax, 0x1c
0000000140cb094a  84d2                 test     dl, dl
0000000140cb094c  7539                 jne      0x140cb0987
0000000140cb094e  0f28c1               movaps   xmm0, xmm1
0000000140cb0951  f30f5cc2             subss    xmm0, xmm2
0000000140cb0955  0f54c4               andps    xmm0, xmm4
0000000140cb0958  0f2fc3               comiss   xmm0, xmm3
0000000140cb095b  7719                 ja       0x140cb0976
0000000140cb095d  428b54111c           mov      edx, dword ptr [rcx + r10 + 0x1c]
0000000140cb0962  41391400             cmp      dword ptr [r8 + rax], edx
0000000140cb0966  7509                 jne      0x140cb0971
0000000140cb0968  4a8b441110           mov      rax, qword ptr [rcx + r10 + 0x10]
0000000140cb096d  49394110             cmp      qword ptr [r9 + 0x10], rax
0000000140cb0971  0f92c0               setb     al
0000000140cb0974  eb06                 jmp      0x140cb097c
0000000140cb0976  0f2fd1               comiss   xmm2, xmm1
0000000140cb0979  0f97c0               seta     al
0000000140cb097c  84c0                 test     al, al
0000000140cb097e  7507                 jne      0x140cb0987
0000000140cb0980  44891f               mov      dword ptr [rdi], r11d
0000000140cb0983  b001                 mov      al, 1
0000000140cb0985  eb0d                 jmp      0x140cb0994
0000000140cb0987  44891f               mov      dword ptr [rdi], r11d
0000000140cb098a  eb06                 jmp      0x140cb0992
0000000140cb098c  c70700000000         mov      dword ptr [rdi], 0
0000000140cb0992  32c0                 xor      al, al
0000000140cb0994  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000140cb0999  488b6c2418           mov      rbp, qword ptr [rsp + 0x18]
0000000140cb099e  488b742420           mov      rsi, qword ptr [rsp + 0x20]
0000000140cb09a3  488b7c2428           mov      rdi, qword ptr [rsp + 0x28]
0000000140cb09a8  415e                 pop      r14
0000000140cb09aa  c3                   ret      
