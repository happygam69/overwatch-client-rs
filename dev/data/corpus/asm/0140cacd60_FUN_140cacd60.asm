; 0x140cacd60..0x140cace84 linear .pdata disassembly
0000000140cacd60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cacd65  f30f1009             movss    xmm1, dword ptr [rcx]
0000000140cacd69  488d1df0354602       lea      rbx, [rip + 0x24635f0]
0000000140cacd70  f30f101d003a4602     movss    xmm3, dword ptr [rip + 0x2463a00]
0000000140cacd78  4c8bd9               mov      r11, rcx
0000000140cacd7b  f30f1015f9394602     movss    xmm2, dword ptr [rip + 0x24639f9]
0000000140cacd83  f30f59cb             mulss    xmm1, xmm3
0000000140cacd87  448bd2               mov      r10d, edx
0000000140cacd8a  f30f58ca             addss    xmm1, xmm2
0000000140cacd8e  f3440f2cc1           cvttss2si r8d, xmm1
0000000140cacd93  418d40ff             lea      eax, [r8 - 1]
0000000140cacd97  66410f6ec0           movd     xmm0, r8d
0000000140cacd9c  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cacd9f  0f2fc1               comiss   xmm0, xmm1
0000000140cacda2  f3410f104b04         movss    xmm1, dword ptr [r11 + 4]
0000000140cacda8  f30f59cb             mulss    xmm1, xmm3
0000000140cacdac  66410f46c0           cmovbe   ax, r8w
0000000140cacdb1  440fb7c8             movzx    r9d, ax
0000000140cacdb5  418bc1               mov      eax, r9d
0000000140cacdb8  4d33ca               xor      r9, r10
0000000140cacdbb  4933c2               xor      rax, r10
0000000140cacdbe  49c1e908             shr      r9, 8
0000000140cacdc2  0fb6c8               movzx    ecx, al
0000000140cacdc5  f30f58ca             addss    xmm1, xmm2
0000000140cacdc9  41c1ea08             shr      r10d, 8
0000000140cacdcd  448b048b             mov      r8d, dword ptr [rbx + rcx*4]
0000000140cacdd1  4533d0               xor      r10d, r8d
0000000140cacdd4  4d33c8               xor      r9, r8
0000000140cacdd7  41c1ea08             shr      r10d, 8
0000000140cacddb  410fb6c1             movzx    eax, r9b
0000000140cacddf  f30f2cc9             cvttss2si ecx, xmm1
0000000140cacde3  44331483             xor      r10d, dword ptr [rbx + rax*4]
0000000140cacde7  458bca               mov      r9d, r10d
0000000140cacdea  8d41ff               lea      eax, [rcx - 1]
0000000140cacded  660f6ec1             movd     xmm0, ecx
0000000140cacdf1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cacdf4  0f2fc1               comiss   xmm0, xmm1
0000000140cacdf7  f3410f104b08         movss    xmm1, dword ptr [r11 + 8]
0000000140cacdfd  f30f59cb             mulss    xmm1, xmm3
0000000140cace01  660f46c1             cmovbe   ax, cx
0000000140cace05  440fb7c0             movzx    r8d, ax
0000000140cace09  418bc0               mov      eax, r8d
0000000140cace0c  4d33c1               xor      r8, r9
0000000140cace0f  4933c1               xor      rax, r9
0000000140cace12  49c1e808             shr      r8, 8
0000000140cace16  0fb6c8               movzx    ecx, al
0000000140cace19  f30f58ca             addss    xmm1, xmm2
0000000140cace1d  41c1e908             shr      r9d, 8
0000000140cace21  8b148b               mov      edx, dword ptr [rbx + rcx*4]
0000000140cace24  4c33c2               xor      r8, rdx
0000000140cace27  410fb6c0             movzx    eax, r8b
0000000140cace2b  4433ca               xor      r9d, edx
0000000140cace2e  f30f2cc9             cvttss2si ecx, xmm1
0000000140cace32  41c1e908             shr      r9d, 8
0000000140cace36  44330c83             xor      r9d, dword ptr [rbx + rax*4]
0000000140cace3a  458bd1               mov      r10d, r9d
0000000140cace3d  8d41ff               lea      eax, [rcx - 1]
0000000140cace40  660f6ec1             movd     xmm0, ecx
0000000140cace44  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cace47  0f2fc1               comiss   xmm0, xmm1
0000000140cace4a  660f46c1             cmovbe   ax, cx
0000000140cace4e  440fb7c0             movzx    r8d, ax
0000000140cace52  418bc0               mov      eax, r8d
0000000140cace55  4d33c2               xor      r8, r10
0000000140cace58  4933c2               xor      rax, r10
0000000140cace5b  49c1e808             shr      r8, 8
0000000140cace5f  0fb6c8               movzx    ecx, al
0000000140cace62  41c1ea08             shr      r10d, 8
0000000140cace66  8b148b               mov      edx, dword ptr [rbx + rcx*4]
0000000140cace69  4433d2               xor      r10d, edx
0000000140cace6c  4c33c2               xor      r8, rdx
0000000140cace6f  41c1ea08             shr      r10d, 8
0000000140cace73  410fb6c8             movzx    ecx, r8b
0000000140cace77  4433148b             xor      r10d, dword ptr [rbx + rcx*4]
0000000140cace7b  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cace80  418bc2               mov      eax, r10d
0000000140cace83  c3                   ret      
