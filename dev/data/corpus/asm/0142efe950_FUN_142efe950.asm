; 0x142efe950..0x142efecd8 linear .pdata disassembly
0000000142efe950  488bc1               mov      rax, rcx
0000000142efe953  4c8bc9               mov      r9, rcx
0000000142efe956  4c8d15a31610fd       lea      r10, [rip - 0x2efe95d]
0000000142efe95d  0fb6d2               movzx    edx, dl
0000000142efe960  49bb0101010101010101 movabs   r11, 0x101010101010101
0000000142efe96a  4c0fafda             imul     r11, rdx
0000000142efe96e  66490f6ec3           movq     xmm0, r11
0000000142efe973  4983f80f             cmp      r8, 0xf
0000000142efe977  0f8783000000         ja       0x142efea00
0000000142efe97d  0f1f00               nop      dword ptr [rax]
0000000142efe980  4903c8               add      rcx, r8
0000000142efe983  478b8c8230956103     mov      r9d, dword ptr [r10 + r8*4 + 0x3619530]
0000000142efe98b  4d03ca               add      r9, r10
0000000142efe98e  41ffe1               jmp      r9
0000000142efe991  4c8959f1             mov      qword ptr [rcx - 0xf], r11
0000000142efe995  448959f9             mov      dword ptr [rcx - 7], r11d
0000000142efe999  66448959fd           mov      word ptr [rcx - 3], r11w
0000000142efe99e  448859ff             mov      byte ptr [rcx - 1], r11b
0000000142efe9a2  c3                   ret      
0000000142efe9a3  4c8959f2             mov      qword ptr [rcx - 0xe], r11
0000000142efe9a7  448959fa             mov      dword ptr [rcx - 6], r11d
0000000142efe9ab  66448959fe           mov      word ptr [rcx - 2], r11w
0000000142efe9b0  c3                   ret      
0000000142efe9b1  666666666666660f1f840000000000 nop      word ptr [rax + rax]
0000000142efe9c0  4c8959f3             mov      qword ptr [rcx - 0xd], r11
0000000142efe9c4  448959fb             mov      dword ptr [rcx - 5], r11d
0000000142efe9c8  448859ff             mov      byte ptr [rcx - 1], r11b
0000000142efe9cc  c3                   ret      
0000000142efe9cd  0f1f00               nop      dword ptr [rax]
0000000142efe9d0  4c8959f4             mov      qword ptr [rcx - 0xc], r11
0000000142efe9d4  448959fc             mov      dword ptr [rcx - 4], r11d
0000000142efe9d8  c3                   ret      
0000000142efe9d9  4c8959f5             mov      qword ptr [rcx - 0xb], r11
0000000142efe9dd  66448959fd           mov      word ptr [rcx - 3], r11w
0000000142efe9e2  448859ff             mov      byte ptr [rcx - 1], r11b
0000000142efe9e6  c3                   ret      
0000000142efe9e7  4c8959f7             mov      qword ptr [rcx - 9], r11
0000000142efe9eb  448859ff             mov      byte ptr [rcx - 1], r11b
0000000142efe9ef  c3                   ret      
0000000142efe9f0  4c8959f6             mov      qword ptr [rcx - 0xa], r11
0000000142efe9f4  66448959fe           mov      word ptr [rcx - 2], r11w
0000000142efe9f9  c3                   ret      
0000000142efe9fa  4c8959f8             mov      qword ptr [rcx - 8], r11
0000000142efe9fe  c3                   ret      
0000000142efe9ff  90                   nop      
0000000142efea00  660f6cc0             punpcklqdq xmm0, xmm0
0000000142efea04  4983f820             cmp      r8, 0x20
0000000142efea08  770c                 ja       0x142efea16
0000000142efea0a  f30f7f01             movdqu   xmmword ptr [rcx], xmm0
0000000142efea0e  f3420f7f4401f0       movdqu   xmmword ptr [rcx + r8 - 0x10], xmm0
0000000142efea15  c3                   ret      
0000000142efea16  833d7b75bc0003       cmp      dword ptr [rip + 0xbc757b], 3
0000000142efea1d  0f82dd010000         jb       0x142efec00
0000000142efea23  4c3b057675bc00       cmp      r8, qword ptr [rip + 0xbc7576]
0000000142efea2a  7616                 jbe      0x142efea42
0000000142efea2c  4c3b057575bc00       cmp      r8, qword ptr [rip + 0xbc7575]
0000000142efea33  770d                 ja       0x142efea42
0000000142efea35  f60568b0320102       test     byte ptr [rip + 0x132b068], 2
0000000142efea3c  0f85fefeffff         jne      0x142efe940
0000000142efea42  c4e37d18c001         vinsertf128 ymm0, ymm0, xmm0, 1
0000000142efea48  4c8bc9               mov      r9, rcx
0000000142efea4b  4983e11f             and      r9, 0x1f
0000000142efea4f  4983e920             sub      r9, 0x20
0000000142efea53  492bc9               sub      rcx, r9
0000000142efea56  492bd1               sub      rdx, r9
0000000142efea59  4d03c1               add      r8, r9
0000000142efea5c  4981f800010000       cmp      r8, 0x100
0000000142efea63  7665                 jbe      0x142efeaca
0000000142efea65  4c3b053c75bc00       cmp      r8, qword ptr [rip + 0xbc753c]
0000000142efea6c  0f87ce000000         ja       0x142efeb40
0000000142efea72  6666666666660f1f840000000000 nop      word ptr [rax + rax]
0000000142efea80  c5fd7f01             vmovdqa  ymmword ptr [rcx], ymm0
0000000142efea84  c5fd7f4120           vmovdqa  ymmword ptr [rcx + 0x20], ymm0
0000000142efea89  c5fd7f4140           vmovdqa  ymmword ptr [rcx + 0x40], ymm0
0000000142efea8e  c5fd7f4160           vmovdqa  ymmword ptr [rcx + 0x60], ymm0
0000000142efea93  c5fd7f8180000000     vmovdqa  ymmword ptr [rcx + 0x80], ymm0
0000000142efea9b  c5fd7f81a0000000     vmovdqa  ymmword ptr [rcx + 0xa0], ymm0
0000000142efeaa3  c5fd7f81c0000000     vmovdqa  ymmword ptr [rcx + 0xc0], ymm0
0000000142efeaab  c5fd7f81e0000000     vmovdqa  ymmword ptr [rcx + 0xe0], ymm0
0000000142efeab3  4881c100010000       add      rcx, 0x100
0000000142efeaba  4981e800010000       sub      r8, 0x100
0000000142efeac1  4981f800010000       cmp      r8, 0x100
0000000142efeac8  73b6                 jae      0x142efea80
0000000142efeaca  4d8d481f             lea      r9, [r8 + 0x1f]
0000000142efeace  4983e1e0             and      r9, 0xffffffffffffffe0
0000000142efead2  4d8bd9               mov      r11, r9
0000000142efead5  49c1eb05             shr      r11, 5
0000000142efead9  478b9c9a70956103     mov      r11d, dword ptr [r10 + r11*4 + 0x3619570]
0000000142efeae1  4d03da               add      r11, r10
0000000142efeae4  41ffe3               jmp      r11
0000000142efeae7  c4a17e7f840900ffffff vmovdqu  ymmword ptr [rcx + r9 - 0x100], ymm0
0000000142efeaf1  c4a17e7f840920ffffff vmovdqu  ymmword ptr [rcx + r9 - 0xe0], ymm0
0000000142efeafb  c4a17e7f840940ffffff vmovdqu  ymmword ptr [rcx + r9 - 0xc0], ymm0
0000000142efeb05  c4a17e7f840960ffffff vmovdqu  ymmword ptr [rcx + r9 - 0xa0], ymm0
0000000142efeb0f  c4a17e7f440980       vmovdqu  ymmword ptr [rcx + r9 - 0x80], ymm0
0000000142efeb16  c4a17e7f4409a0       vmovdqu  ymmword ptr [rcx + r9 - 0x60], ymm0
0000000142efeb1d  c4a17e7f4409c0       vmovdqu  ymmword ptr [rcx + r9 - 0x40], ymm0
0000000142efeb24  c4a17e7f4401e0       vmovdqu  ymmword ptr [rcx + r8 - 0x20], ymm0
0000000142efeb2b  c5fe7f00             vmovdqu  ymmword ptr [rax], ymm0
0000000142efeb2f  c5f877               vzeroupper 
0000000142efeb32  c3                   ret      
0000000142efeb33  66666666660f1f840000000000 nop      word ptr [rax + rax]
0000000142efeb40  c5fde701             vmovntdq ymmword ptr [rcx], ymm0
0000000142efeb44  c5fde74120           vmovntdq ymmword ptr [rcx + 0x20], ymm0
0000000142efeb49  c5fde74140           vmovntdq ymmword ptr [rcx + 0x40], ymm0
0000000142efeb4e  c5fde74160           vmovntdq ymmword ptr [rcx + 0x60], ymm0
0000000142efeb53  c5fde78180000000     vmovntdq ymmword ptr [rcx + 0x80], ymm0
0000000142efeb5b  c5fde781a0000000     vmovntdq ymmword ptr [rcx + 0xa0], ymm0
0000000142efeb63  c5fde781c0000000     vmovntdq ymmword ptr [rcx + 0xc0], ymm0
0000000142efeb6b  c5fde781e0000000     vmovntdq ymmword ptr [rcx + 0xe0], ymm0
0000000142efeb73  4881c100010000       add      rcx, 0x100
0000000142efeb7a  4981e800010000       sub      r8, 0x100
0000000142efeb81  4981f800010000       cmp      r8, 0x100
0000000142efeb88  73b6                 jae      0x142efeb40
0000000142efeb8a  4d8d481f             lea      r9, [r8 + 0x1f]
0000000142efeb8e  4983e1e0             and      r9, 0xffffffffffffffe0
0000000142efeb92  4d8bd9               mov      r11, r9
0000000142efeb95  49c1eb05             shr      r11, 5
0000000142efeb99  478b9c9a94956103     mov      r11d, dword ptr [r10 + r11*4 + 0x3619594]
0000000142efeba1  4d03da               add      r11, r10
0000000142efeba4  41ffe3               jmp      r11
0000000142efeba7  c4a17de7840900ffffff vmovntdq ymmword ptr [rcx + r9 - 0x100], ymm0
0000000142efebb1  c4a17de7840920ffffff vmovntdq ymmword ptr [rcx + r9 - 0xe0], ymm0
0000000142efebbb  c4a17de7840940ffffff vmovntdq ymmword ptr [rcx + r9 - 0xc0], ymm0
0000000142efebc5  c4a17de7840960ffffff vmovntdq ymmword ptr [rcx + r9 - 0xa0], ymm0
0000000142efebcf  c4a17de7440980       vmovntdq ymmword ptr [rcx + r9 - 0x80], ymm0
0000000142efebd6  c4a17de74409a0       vmovntdq ymmword ptr [rcx + r9 - 0x60], ymm0
0000000142efebdd  c4a17de74409c0       vmovntdq ymmword ptr [rcx + r9 - 0x40], ymm0
0000000142efebe4  c4a17e7f4401e0       vmovdqu  ymmword ptr [rcx + r8 - 0x20], ymm0
0000000142efebeb  c5fe7f00             vmovdqu  ymmword ptr [rax], ymm0
0000000142efebef  0faef8               sfence   
0000000142efebf2  c5f877               vzeroupper 
0000000142efebf5  c3                   ret      
0000000142efebf6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142efec00  4c3b059973bc00       cmp      r8, qword ptr [rip + 0xbc7399]
0000000142efec07  760d                 jbe      0x142efec16
0000000142efec09  f60594ae320102       test     byte ptr [rip + 0x132ae94], 2
0000000142efec10  0f852afdffff         jne      0x142efe940
0000000142efec16  4c8bc9               mov      r9, rcx
0000000142efec19  4983e10f             and      r9, 0xf
0000000142efec1d  4983e910             sub      r9, 0x10
0000000142efec21  492bc9               sub      rcx, r9
0000000142efec24  492bd1               sub      rdx, r9
0000000142efec27  4d03c1               add      r8, r9
0000000142efec2a  4981f880000000       cmp      r8, 0x80
0000000142efec31  764b                 jbe      0x142efec7e
0000000142efec33  66666666660f1f840000000000 nop      word ptr [rax + rax]
0000000142efec40  660f7f01             movdqa   xmmword ptr [rcx], xmm0
0000000142efec44  660f7f4110           movdqa   xmmword ptr [rcx + 0x10], xmm0
0000000142efec49  660f7f4120           movdqa   xmmword ptr [rcx + 0x20], xmm0
0000000142efec4e  660f7f4130           movdqa   xmmword ptr [rcx + 0x30], xmm0
0000000142efec53  660f7f4140           movdqa   xmmword ptr [rcx + 0x40], xmm0
0000000142efec58  660f7f4150           movdqa   xmmword ptr [rcx + 0x50], xmm0
0000000142efec5d  660f7f4160           movdqa   xmmword ptr [rcx + 0x60], xmm0
0000000142efec62  660f7f4170           movdqa   xmmword ptr [rcx + 0x70], xmm0
0000000142efec67  4881c180000000       add      rcx, 0x80
0000000142efec6e  4981e880000000       sub      r8, 0x80
0000000142efec75  4981f880000000       cmp      r8, 0x80
0000000142efec7c  73c2                 jae      0x142efec40
0000000142efec7e  4d8d480f             lea      r9, [r8 + 0xf]
0000000142efec82  4983e1f0             and      r9, 0xfffffffffffffff0
0000000142efec86  4d8bd9               mov      r11, r9
0000000142efec89  49c1eb04             shr      r11, 4
0000000142efec8d  478b9c9ab8956103     mov      r11d, dword ptr [r10 + r11*4 + 0x36195b8]
0000000142efec95  4d03da               add      r11, r10
0000000142efec98  41ffe3               jmp      r11
0000000142efec9b  f3420f7f440980       movdqu   xmmword ptr [rcx + r9 - 0x80], xmm0
0000000142efeca2  f3420f7f440990       movdqu   xmmword ptr [rcx + r9 - 0x70], xmm0
0000000142efeca9  f3420f7f4409a0       movdqu   xmmword ptr [rcx + r9 - 0x60], xmm0
0000000142efecb0  f3420f7f4409b0       movdqu   xmmword ptr [rcx + r9 - 0x50], xmm0
0000000142efecb7  f3420f7f4409c0       movdqu   xmmword ptr [rcx + r9 - 0x40], xmm0
0000000142efecbe  f3420f7f4409d0       movdqu   xmmword ptr [rcx + r9 - 0x30], xmm0
0000000142efecc5  f3420f7f4409e0       movdqu   xmmword ptr [rcx + r9 - 0x20], xmm0
0000000142efeccc  f3420f7f4401f0       movdqu   xmmword ptr [rcx + r8 - 0x10], xmm0
0000000142efecd3  f30f7f00             movdqu   xmmword ptr [rax], xmm0
0000000142efecd7  c3                   ret      
