; 0x140cace90..0x140cacfc3 linear .pdata disassembly
0000000140cace90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cace95  48897c2410           mov      qword ptr [rsp + 0x10], rdi
0000000140cace9a  f30f1009             movss    xmm1, dword ptr [rcx]
0000000140cace9e  488d3dbb344602       lea      rdi, [rip + 0x24634bb]
0000000140cacea5  f30f1015cb384602     movss    xmm2, dword ptr [rip + 0x24638cb]
0000000140cacead  488bd9               mov      rbx, rcx
0000000140caceb0  f30f101dc4384602     movss    xmm3, dword ptr [rip + 0x24638c4]
0000000140caceb8  440fb6da             movzx    r11d, dl
0000000140cacebc  458bd0               mov      r10d, r8d
0000000140cacebf  f30f59ca             mulss    xmm1, xmm2
0000000140cacec3  f30f58cb             addss    xmm1, xmm3
0000000140cacec7  f3440f2cc9           cvttss2si r9d, xmm1
0000000140cacecc  418d41ff             lea      eax, [r9 - 1]
0000000140caced0  66410f6ec1           movd     xmm0, r9d
0000000140caced5  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140caced8  0f2fc1               comiss   xmm0, xmm1
0000000140cacedb  f30f104b04           movss    xmm1, dword ptr [rbx + 4]
0000000140cacee0  f30f59ca             mulss    xmm1, xmm2
0000000140cacee4  66410f46c1           cmovbe   ax, r9w
0000000140cacee9  440fb7c8             movzx    r9d, ax
0000000140caceed  418bc1               mov      eax, r9d
0000000140cacef0  4d33ca               xor      r9, r10
0000000140cacef3  4933c2               xor      rax, r10
0000000140cacef6  49c1e908             shr      r9, 8
0000000140cacefa  41c1ea08             shr      r10d, 8
0000000140cacefe  f30f58cb             addss    xmm1, xmm3
0000000140cacf02  0fb6c8               movzx    ecx, al
0000000140cacf05  448b048f             mov      r8d, dword ptr [rdi + rcx*4]
0000000140cacf09  4533d0               xor      r10d, r8d
0000000140cacf0c  41c1ea08             shr      r10d, 8
0000000140cacf10  4d33c8               xor      r9, r8
0000000140cacf13  f30f2cc9             cvttss2si ecx, xmm1
0000000140cacf17  410fb6c1             movzx    eax, r9b
0000000140cacf1b  44331487             xor      r10d, dword ptr [rdi + rax*4]
0000000140cacf1f  8d41ff               lea      eax, [rcx - 1]
0000000140cacf22  660f6ec1             movd     xmm0, ecx
0000000140cacf26  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cacf29  0f2fc1               comiss   xmm0, xmm1
0000000140cacf2c  660f46c1             cmovbe   ax, cx
0000000140cacf30  440fb7c0             movzx    r8d, ax
0000000140cacf34  418bc0               mov      eax, r8d
0000000140cacf37  4d33c2               xor      r8, r10
0000000140cacf3a  4933c2               xor      rax, r10
0000000140cacf3d  49c1e808             shr      r8, 8
0000000140cacf41  41c1ea08             shr      r10d, 8
0000000140cacf45  0fb6c8               movzx    ecx, al
0000000140cacf48  8b148f               mov      edx, dword ptr [rdi + rcx*4]
0000000140cacf4b  4433d2               xor      r10d, edx
0000000140cacf4e  4c33c2               xor      r8, rdx
0000000140cacf51  41c1ea08             shr      r10d, 8
0000000140cacf55  410fb6c0             movzx    eax, r8b
0000000140cacf59  44331487             xor      r10d, dword ptr [rdi + rax*4]
0000000140cacf5d  4584db               test     r11b, r11b
0000000140cacf60  7453                 je       0x140cacfb5
0000000140cacf62  f30f104b08           movss    xmm1, dword ptr [rbx + 8]
0000000140cacf67  418bd2               mov      edx, r10d
0000000140cacf6a  f30f59ca             mulss    xmm1, xmm2
0000000140cacf6e  f30f58cb             addss    xmm1, xmm3
0000000140cacf72  f30f2cc9             cvttss2si ecx, xmm1
0000000140cacf76  8d41ff               lea      eax, [rcx - 1]
0000000140cacf79  660f6ec1             movd     xmm0, ecx
0000000140cacf7d  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cacf80  0f2fc1               comiss   xmm0, xmm1
0000000140cacf83  660f46c1             cmovbe   ax, cx
0000000140cacf87  41c1ea08             shr      r10d, 8
0000000140cacf8b  440fb7c8             movzx    r9d, ax
0000000140cacf8f  418bc1               mov      eax, r9d
0000000140cacf92  4c33ca               xor      r9, rdx
0000000140cacf95  4833c2               xor      rax, rdx
0000000140cacf98  49c1e908             shr      r9, 8
0000000140cacf9c  0fb6c8               movzx    ecx, al
0000000140cacf9f  448b048f             mov      r8d, dword ptr [rdi + rcx*4]
0000000140cacfa3  4d33c8               xor      r9, r8
0000000140cacfa6  4533d0               xor      r10d, r8d
0000000140cacfa9  410fb6c1             movzx    eax, r9b
0000000140cacfad  41c1ea08             shr      r10d, 8
0000000140cacfb1  44331487             xor      r10d, dword ptr [rdi + rax*4]
0000000140cacfb5  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140cacfba  418bc2               mov      eax, r10d
0000000140cacfbd  488b7c2410           mov      rdi, qword ptr [rsp + 0x10]
0000000140cacfc2  c3                   ret      
