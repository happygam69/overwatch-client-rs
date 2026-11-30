; 0x142ceeee0..0x142cef7e7 linear .pdata disassembly
0000000142ceeee0  4055                 push     rbp
0000000142ceeee2  57                   push     rdi
0000000142ceeee3  4155                 push     r13
0000000142ceeee5  4156                 push     r14
0000000142ceeee7  4157                 push     r15
0000000142ceeee9  4881eca0000000       sub      rsp, 0xa0
0000000142ceeef0  4533c9               xor      r9d, r9d
0000000142ceeef3  4863d2               movsxd   rdx, edx
0000000142ceeef6  4c8bf9               mov      r15, rcx
0000000142ceeef9  458be9               mov      r13d, r9d
0000000142ceeefc  418bc1               mov      eax, r9d
0000000142ceeeff  4c8d34d500000000     lea      r14, [rdx*8]
0000000142ceef07  488b5128             mov      rdx, qword ptr [rcx + 0x28]
0000000142ceef0b  498b2c16             mov      rbp, qword ptr [r14 + rdx]
0000000142ceef0f  4c8bc5               mov      r8, rbp
0000000142ceef12  488b7d30             mov      rdi, qword ptr [rbp + 0x30]
0000000142ceef16  4c8b5528             mov      r10, qword ptr [rbp + 0x28]
0000000142ceef1a  4c395730             cmp      qword ptr [rdi + 0x30], r10
0000000142ceef1e  7531                 jne      0x142ceef51
0000000142ceef20  48635138             movsxd   rdx, dword ptr [rcx + 0x38]
0000000142ceef24  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142ceef28  4c8d04d0             lea      r8, [rax + rdx*8]
0000000142ceef2c  8d4201               lea      eax, [rdx + 1]
0000000142ceef2f  894138               mov      dword ptr [rcx + 0x38], eax
0000000142ceef32  4d8910               mov      qword ptr [r8], r10
0000000142ceef35  4d894240             mov      qword ptr [r10 + 0x40], r8
0000000142ceef39  4c894540             mov      qword ptr [rbp + 0x40], r8
0000000142ceef3d  4c894740             mov      qword ptr [rdi + 0x40], r8
0000000142ceef41  4881c4a0000000       add      rsp, 0xa0
0000000142ceef48  415f                 pop      r15
0000000142ceef4a  415e                 pop      r14
0000000142ceef4c  415d                 pop      r13
0000000142ceef4e  5f                   pop      rdi
0000000142ceef4f  5d                   pop      rbp
0000000142ceef50  c3                   ret      
0000000142ceef51  498b4a38             mov      rcx, qword ptr [r10 + 0x38]
0000000142ceef55  48899c24e8000000     mov      qword ptr [rsp + 0xe8], rbx
0000000142ceef5d  488b5d38             mov      rbx, qword ptr [rbp + 0x38]
0000000142ceef61  4889b42498000000     mov      qword ptr [rsp + 0x98], rsi
0000000142ceef69  488b7738             mov      rsi, qword ptr [rdi + 0x38]
0000000142ceef6d  0f29b42480000000     movaps   xmmword ptr [rsp + 0x80], xmm6
0000000142ceef75  0f1033               movups   xmm6, xmmword ptr [rbx]
0000000142ceef78  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000142ceef7d  0f1039               movups   xmm7, xmmword ptr [rcx]
0000000142ceef80  440f29442460         movaps   xmmword ptr [rsp + 0x60], xmm8
0000000142ceef86  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000142ceef8c  440f29542440         movaps   xmmword ptr [rsp + 0x40], xmm10
0000000142ceef92  440f295c2430         movaps   xmmword ptr [rsp + 0x30], xmm11
0000000142ceef98  440f101e             movups   xmm11, xmmword ptr [rsi]
0000000142ceef9c  0f1f4000             nop      dword ptr [rax]
0000000142ceefa0  4d894850             mov      qword ptr [r8 + 0x50], r9
0000000142ceefa4  0f28de               movaps   xmm3, xmm6
0000000142ceefa7  0f5cdf               subps    xmm3, xmm7
0000000142ceefaa  4d894858             mov      qword ptr [r8 + 0x58], r9
0000000142ceefae  410f28e3             movaps   xmm4, xmm11
0000000142ceefb2  4c8d4f30             lea      r9, [rdi + 0x30]
0000000142ceefb6  0f5ce6               subps    xmm4, xmm6
0000000142ceefb9  0f28eb               movaps   xmm5, xmm3
0000000142ceefbc  0fc6ebc9             shufps   xmm5, xmm3, 0xc9
0000000142ceefc0  440f28c4             movaps   xmm8, xmm4
0000000142ceefc4  0f28c5               movaps   xmm0, xmm5
0000000142ceefc7  440fc6c4c9           shufps   xmm8, xmm4, 0xc9
0000000142ceefcc  410f28c8             movaps   xmm1, xmm8
0000000142ceefd0  0f59c4               mulps    xmm0, xmm4
0000000142ceefd3  0f59cb               mulps    xmm1, xmm3
0000000142ceefd6  0f5cc8               subps    xmm1, xmm0
0000000142ceefd9  0fc6c900             shufps   xmm1, xmm1, 0
0000000142ceefdd  0fc20d1b5a290001     cmpltps  xmm1, xmmword ptr [rip + 0x295a1b]
0000000142ceefe5  0f50c9               movmskps ecx, xmm1
0000000142ceefe8  83f90f               cmp      ecx, 0xf
0000000142ceefeb  750c                 jne      0x142ceeff9
0000000142ceefed  c7432806000000       mov      dword ptr [rbx + 0x28], 6
0000000142ceeff4  e924010000           jmp      0x142cef11d
0000000142ceeff9  c7432808000000       mov      dword ptr [rbx + 0x28], 8
0000000142cef000  4d8bd9               mov      r11, r9
0000000142cef003  0f280d96da8f00       movaps   xmm1, xmmword ptr [rip + 0x8fda96]
0000000142cef00a  498b11               mov      rdx, qword ptr [r9]
0000000142cef00d  0f28d1               movaps   xmm2, xmm1
0000000142cef010  440f59c1             mulps    xmm8, xmm1
0000000142cef014  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cef018  0f59e9               mulps    xmm5, xmm1
0000000142cef01b  440f28ca             movaps   xmm9, xmm2
0000000142cef01f  440f59cc             mulps    xmm9, xmm4
0000000142cef023  440f28d2             movaps   xmm10, xmm2
0000000142cef027  440f59d3             mulps    xmm10, xmm3
0000000142cef02b  450f5cc8             subps    xmm9, xmm8
0000000142cef02f  440f28c7             movaps   xmm8, xmm7
0000000142cef033  450f5cc3             subps    xmm8, xmm11
0000000142cef037  440f5cd5             subps    xmm10, xmm5
0000000142cef03b  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cef040  410f28c0             movaps   xmm0, xmm8
0000000142cef044  410fc6c0c9           shufps   xmm0, xmm8, 0xc9
0000000142cef049  440f59c2             mulps    xmm8, xmm2
0000000142cef04d  0f59c1               mulps    xmm0, xmm1
0000000142cef050  450fc6d2c9           shufps   xmm10, xmm10, 0xc9
0000000142cef055  440f5cc0             subps    xmm8, xmm0
0000000142cef059  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cef05e  493bd2               cmp      rdx, r10
0000000142cef061  0f84b6000000         je       0x142cef11d
0000000142cef067  0f282d92592900       movaps   xmm5, xmmword ptr [rip + 0x295992]
0000000142cef06e  6690                 nop      
0000000142cef070  488b4a38             mov      rcx, qword ptr [rdx + 0x38]
0000000142cef074  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cef077  0f28dc               movaps   xmm3, xmm4
0000000142cef07a  0f5cde               subps    xmm3, xmm6
0000000142cef07d  0f28d3               movaps   xmm2, xmm3
0000000142cef080  410f59d2             mulps    xmm2, xmm10
0000000142cef084  0f28ca               movaps   xmm1, xmm2
0000000142cef087  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cef08b  f30f58d1             addss    xmm2, xmm1
0000000142cef08f  0f28c1               movaps   xmm0, xmm1
0000000142cef092  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef096  f30f58d0             addss    xmm2, xmm0
0000000142cef09a  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cef09e  0fc2d501             cmpltps  xmm2, xmm5
0000000142cef0a2  0f50ca               movmskps ecx, xmm2
0000000142cef0a5  83f90f               cmp      ecx, 0xf
0000000142cef0a8  7557                 jne      0x142cef101
0000000142cef0aa  410f59d9             mulps    xmm3, xmm9
0000000142cef0ae  0f28cb               movaps   xmm1, xmm3
0000000142cef0b1  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cef0b5  f30f58d9             addss    xmm3, xmm1
0000000142cef0b9  0f28c1               movaps   xmm0, xmm1
0000000142cef0bc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef0c0  f30f58d8             addss    xmm3, xmm0
0000000142cef0c4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cef0c8  0fc2dd01             cmpltps  xmm3, xmm5
0000000142cef0cc  0f50cb               movmskps ecx, xmm3
0000000142cef0cf  83f90f               cmp      ecx, 0xf
0000000142cef0d2  752d                 jne      0x142cef101
0000000142cef0d4  0f5ce7               subps    xmm4, xmm7
0000000142cef0d7  410f59e0             mulps    xmm4, xmm8
0000000142cef0db  0f28cc               movaps   xmm1, xmm4
0000000142cef0de  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cef0e2  f30f58e1             addss    xmm4, xmm1
0000000142cef0e6  0f28c1               movaps   xmm0, xmm1
0000000142cef0e9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef0ed  f30f58e0             addss    xmm4, xmm0
0000000142cef0f1  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cef0f5  0fc2e501             cmpltps  xmm4, xmm5
0000000142cef0f9  0f50cc               movmskps ecx, xmm4
0000000142cef0fc  83f90f               cmp      ecx, 0xf
0000000142cef0ff  7412                 je       0x142cef113
0000000142cef101  488b5230             mov      rdx, qword ptr [rdx + 0x30]
0000000142cef105  4d8bcb               mov      r9, r11
0000000142cef108  493bd2               cmp      rdx, r10
0000000142cef10b  0f855fffffff         jne      0x142cef070
0000000142cef111  eb0a                 jmp      0x142cef11d
0000000142cef113  c7432807000000       mov      dword ptr [rbx + 0x28], 7
0000000142cef11a  4d8bcb               mov      r9, r11
0000000142cef11d  837b2808             cmp      dword ptr [rbx + 0x28], 8
0000000142cef121  752a                 jne      0x142cef14d
0000000142cef123  4885c0               test     rax, rax
0000000142cef126  750d                 jne      0x142cef135
0000000142cef128  4d894058             mov      qword ptr [r8 + 0x58], r8
0000000142cef12c  498bc0               mov      rax, r8
0000000142cef12f  4d894050             mov      qword ptr [r8 + 0x50], r8
0000000142cef133  eb18                 jmp      0x142cef14d
0000000142cef135  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef139  4c894158             mov      qword ptr [rcx + 0x58], r8
0000000142cef13d  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef141  49894850             mov      qword ptr [r8 + 0x50], rcx
0000000142cef145  49894058             mov      qword ptr [r8 + 0x58], rax
0000000142cef149  4c894050             mov      qword ptr [rax + 0x50], r8
0000000142cef14d  4d8bd0               mov      r10, r8
0000000142cef150  488bde               mov      rbx, rsi
0000000142cef153  4c8bc7               mov      r8, rdi
0000000142cef156  41ffc5               inc      r13d
0000000142cef159  498b39               mov      rdi, qword ptr [r9]
0000000142cef15c  0f28fe               movaps   xmm7, xmm6
0000000142cef15f  410f28f3             movaps   xmm6, xmm11
0000000142cef163  41b900000000         mov      r9d, 0
0000000142cef169  488b7738             mov      rsi, qword ptr [rdi + 0x38]
0000000142cef16d  440f101e             movups   xmm11, xmmword ptr [rsi]
0000000142cef171  4c3bc5               cmp      r8, rbp
0000000142cef174  0f8526feffff         jne      0x142ceefa0
0000000142cef17a  498b4f28             mov      rcx, qword ptr [r15 + 0x28]
0000000142cef17e  4489ac24d8000000     mov      dword ptr [rsp + 0xd8], r13d
0000000142cef186  498b1c0e             mov      rbx, qword ptr [r14 + rcx]
0000000142cef18a  4885c0               test     rax, rax
0000000142cef18d  0f8431050000         je       0x142cef6c4
0000000142cef193  4c89a42490000000     mov      qword ptr [rsp + 0x90], r12
0000000142cef19b  458d75fd             lea      r14d, [r13 - 3]
0000000142cef19f  440f29642420         movaps   xmmword ptr [rsp + 0x20], xmm12
0000000142cef1a5  440f293424           movaps   xmmword ptr [rsp], xmm14
0000000142cef1aa  440f296c2410         movaps   xmmword ptr [rsp + 0x10], xmm13
0000000142cef1b0  4c8b5830             mov      r11, qword ptr [rax + 0x30]
0000000142cef1b4  4c8d6030             lea      r12, [rax + 0x30]
0000000142cef1b8  488b7828             mov      rdi, qword ptr [rax + 0x28]
0000000142cef1bc  4c8be8               mov      r13, rax
0000000142cef1bf  488b5058             mov      rdx, qword ptr [rax + 0x58]
0000000142cef1c3  498b6b30             mov      rbp, qword ptr [r11 + 0x30]
0000000142cef1c7  488b7728             mov      rsi, qword ptr [rdi + 0x28]
0000000142cef1cb  483bd0               cmp      rdx, rax
0000000142cef1ce  7504                 jne      0x142cef1d4
0000000142cef1d0  33c0                 xor      eax, eax
0000000142cef1d2  eb13                 jmp      0x142cef1e7
0000000142cef1d4  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef1d8  48894a50             mov      qword ptr [rdx + 0x50], rcx
0000000142cef1dc  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef1e0  488bc2               mov      rax, rdx
0000000142cef1e3  48895158             mov      qword ptr [rcx + 0x58], rdx
0000000142cef1e7  4d634734             movsxd   r8, dword ptr [r15 + 0x34]
0000000142cef1eb  41ffce               dec      r14d
0000000142cef1ee  498b4b38             mov      rcx, qword ptr [r11 + 0x38]
0000000142cef1f2  4c8b4f38             mov      r9, qword ptr [rdi + 0x38]
0000000142cef1f6  48898c24d0000000     mov      qword ptr [rsp + 0xd0], rcx
0000000142cef1fe  418d4802             lea      ecx, [r8 + 2]
0000000142cef202  4c898c24e0000000     mov      qword ptr [rsp + 0xe0], r9
0000000142cef20a  41894f34             mov      dword ptr [r15 + 0x34], ecx
0000000142cef20e  4b8d1c40             lea      rbx, [r8 + r8*2]
0000000142cef212  488b8c24d0000000     mov      rcx, qword ptr [rsp + 0xd0]
0000000142cef21a  48c1e305             shl      rbx, 5
0000000142cef21e  49035f08             add      rbx, qword ptr [r15 + 8]
0000000142cef222  4c8d5360             lea      r10, [rbx + 0x60]
0000000142cef226  4c895320             mov      qword ptr [rbx + 0x20], r10
0000000142cef22a  49895a20             mov      qword ptr [r10 + 0x20], rbx
0000000142cef22e  4c894b38             mov      qword ptr [rbx + 0x38], r9
0000000142cef232  49894a38             mov      qword ptr [r10 + 0x38], rcx
0000000142cef236  4d634738             movsxd   r8, dword ptr [r15 + 0x38]
0000000142cef23a  498b4f10             mov      rcx, qword ptr [r15 + 0x10]
0000000142cef23e  4e8d0cc1             lea      r9, [rcx + r8*8]
0000000142cef242  418d4801             lea      ecx, [r8 + 1]
0000000142cef246  4c8b8424e0000000     mov      r8, qword ptr [rsp + 0xe0]
0000000142cef24e  41894f38             mov      dword ptr [r15 + 0x38], ecx
0000000142cef252  498939               mov      qword ptr [r9], rdi
0000000142cef255  4c894f40             mov      qword ptr [rdi + 0x40], r9
0000000142cef259  4d894d40             mov      qword ptr [r13 + 0x40], r9
0000000142cef25d  4d894a40             mov      qword ptr [r10 + 0x40], r9
0000000142cef261  4c8b8c24d0000000     mov      r9, qword ptr [rsp + 0xd0]
0000000142cef269  4d891424             mov      qword ptr [r12], r10
0000000142cef26d  4d896a28             mov      qword ptr [r10 + 0x28], r13
0000000142cef271  448bac24d8000000     mov      r13d, dword ptr [rsp + 0xd8]
0000000142cef279  49897a30             mov      qword ptr [r10 + 0x30], rdi
0000000142cef27d  41ffcd               dec      r13d
0000000142cef280  4c895728             mov      qword ptr [rdi + 0x28], r10
0000000142cef284  48895e30             mov      qword ptr [rsi + 0x30], rbx
0000000142cef288  48897328             mov      qword ptr [rbx + 0x28], rsi
0000000142cef28c  4c895b30             mov      qword ptr [rbx + 0x30], r11
0000000142cef290  49895b28             mov      qword ptr [r11 + 0x28], rbx
0000000142cef294  488b4d38             mov      rcx, qword ptr [rbp + 0x38]
0000000142cef298  450f1021             movups   xmm12, xmmword ptr [r9]
0000000142cef29c  450f1008             movups   xmm9, xmmword ptr [r8]
0000000142cef2a0  450f28c4             movaps   xmm8, xmm12
0000000142cef2a4  4489ac24d8000000     mov      dword ptr [rsp + 0xd8], r13d
0000000142cef2ac  450f5cc1             subps    xmm8, xmm9
0000000142cef2b0  440f1031             movups   xmm14, xmmword ptr [rcx]
0000000142cef2b4  4183fd03             cmp      r13d, 3
0000000142cef2b8  0f84ed030000         je       0x142cef6ab
0000000142cef2be  488b4e38             mov      rcx, qword ptr [rsi + 0x38]
0000000142cef2c2  33d2                 xor      edx, edx
0000000142cef2c4  458b5028             mov      r10d, dword ptr [r8 + 0x28]
0000000142cef2c8  410f28d9             movaps   xmm3, xmm9
0000000142cef2cc  450f28e8             movaps   xmm13, xmm8
0000000142cef2d0  450fc6e8c9           shufps   xmm13, xmm8, 0xc9
0000000142cef2d5  440f1011             movups   xmm10, xmmword ptr [rcx]
0000000142cef2d9  410f28cd             movaps   xmm1, xmm13
0000000142cef2dd  410f5cda             subps    xmm3, xmm10
0000000142cef2e1  0f59cb               mulps    xmm1, xmm3
0000000142cef2e4  0f28e3               movaps   xmm4, xmm3
0000000142cef2e7  0fc6e3c9             shufps   xmm4, xmm3, 0xc9
0000000142cef2eb  0f28c4               movaps   xmm0, xmm4
0000000142cef2ee  410f59c0             mulps    xmm0, xmm8
0000000142cef2f2  0f5cc8               subps    xmm1, xmm0
0000000142cef2f5  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cef2f9  0fc20dff56290001     cmpltps  xmm1, xmmword ptr [rip + 0x2956ff]
0000000142cef301  0f50c9               movmskps ecx, xmm1
0000000142cef304  83f90f               cmp      ecx, 0xf
0000000142cef307  0f94c2               sete     dl
0000000142cef30a  83f201               xor      edx, 1
0000000142cef30d  8d4a06               lea      ecx, [rdx + 6]
0000000142cef310  41894828             mov      dword ptr [r8 + 0x28], ecx
0000000142cef314  83f907               cmp      ecx, 7
0000000142cef317  0f851d010000         jne      0x142cef43a
0000000142cef31d  41c7402808000000     mov      dword ptr [r8 + 0x28], 8
0000000142cef325  410f28c5             movaps   xmm0, xmm13
0000000142cef329  0f280d70d78f00       movaps   xmm1, xmmword ptr [rip + 0x8fd770]
0000000142cef330  410f28f2             movaps   xmm6, xmm10
0000000142cef334  410f5cf4             subps    xmm6, xmm12
0000000142cef338  0f59c1               mulps    xmm0, xmm1
0000000142cef33b  33d2                 xor      edx, edx
0000000142cef33d  0f28d1               movaps   xmm2, xmm1
0000000142cef340  0f59e1               mulps    xmm4, xmm1
0000000142cef343  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cef347  0f28fa               movaps   xmm7, xmm2
0000000142cef34a  440f28da             movaps   xmm11, xmm2
0000000142cef34e  410f59f8             mulps    xmm7, xmm8
0000000142cef352  440f59db             mulps    xmm11, xmm3
0000000142cef356  0f5cf8               subps    xmm7, xmm0
0000000142cef359  0f28c6               movaps   xmm0, xmm6
0000000142cef35c  0fc6c6c9             shufps   xmm0, xmm6, 0xc9
0000000142cef360  0f59f2               mulps    xmm6, xmm2
0000000142cef363  440f5cdc             subps    xmm11, xmm4
0000000142cef367  0f59c1               mulps    xmm0, xmm1
0000000142cef36a  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cef36e  450fc6dbc9           shufps   xmm11, xmm11, 0xc9
0000000142cef373  0f5cf0               subps    xmm6, xmm0
0000000142cef376  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cef37a  4585f6               test     r14d, r14d
0000000142cef37d  0f8eb7000000         jle      0x142cef43a
0000000142cef383  0f282d76562900       movaps   xmm5, xmmword ptr [rip + 0x295676]
0000000142cef38a  660f1f440000         nop      word ptr [rax + rax]
0000000142cef390  488b4d38             mov      rcx, qword ptr [rbp + 0x38]
0000000142cef394  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cef397  0f28dc               movaps   xmm3, xmm4
0000000142cef39a  410f5cd9             subps    xmm3, xmm9
0000000142cef39e  0f28d3               movaps   xmm2, xmm3
0000000142cef3a1  410f59d3             mulps    xmm2, xmm11
0000000142cef3a5  0f28ca               movaps   xmm1, xmm2
0000000142cef3a8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cef3ac  f30f58d1             addss    xmm2, xmm1
0000000142cef3b0  0f28c1               movaps   xmm0, xmm1
0000000142cef3b3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef3b7  f30f58d0             addss    xmm2, xmm0
0000000142cef3bb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cef3bf  0fc2d501             cmpltps  xmm2, xmm5
0000000142cef3c3  0f50ca               movmskps ecx, xmm2
0000000142cef3c6  83f90f               cmp      ecx, 0xf
0000000142cef3c9  7556                 jne      0x142cef421
0000000142cef3cb  0f59df               mulps    xmm3, xmm7
0000000142cef3ce  0f28cb               movaps   xmm1, xmm3
0000000142cef3d1  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cef3d5  f30f58d9             addss    xmm3, xmm1
0000000142cef3d9  0f28c1               movaps   xmm0, xmm1
0000000142cef3dc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef3e0  f30f58d8             addss    xmm3, xmm0
0000000142cef3e4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cef3e8  0fc2dd01             cmpltps  xmm3, xmm5
0000000142cef3ec  0f50cb               movmskps ecx, xmm3
0000000142cef3ef  83f90f               cmp      ecx, 0xf
0000000142cef3f2  752d                 jne      0x142cef421
0000000142cef3f4  410f5ce2             subps    xmm4, xmm10
0000000142cef3f8  0f59e6               mulps    xmm4, xmm6
0000000142cef3fb  0f28cc               movaps   xmm1, xmm4
0000000142cef3fe  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cef402  f30f58e1             addss    xmm4, xmm1
0000000142cef406  0f28c1               movaps   xmm0, xmm1
0000000142cef409  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef40d  f30f58e0             addss    xmm4, xmm0
0000000142cef411  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cef415  0fc2e501             cmpltps  xmm4, xmm5
0000000142cef419  0f50cc               movmskps ecx, xmm4
0000000142cef41c  83f90f               cmp      ecx, 0xf
0000000142cef41f  7411                 je       0x142cef432
0000000142cef421  488b6d30             mov      rbp, qword ptr [rbp + 0x30]
0000000142cef425  ffc2                 inc      edx
0000000142cef427  413bd6               cmp      edx, r14d
0000000142cef42a  0f8c60ffffff         jl       0x142cef390
0000000142cef430  eb0f                 jmp      0x142cef441
0000000142cef432  41c7402807000000     mov      dword ptr [r8 + 0x28], 7
0000000142cef43a  0f282dbf552900       movaps   xmm5, xmmword ptr [rip + 0x2955bf]
0000000142cef441  4183782808           cmp      dword ptr [r8 + 0x28], 8
0000000142cef446  7561                 jne      0x142cef4a9
0000000142cef448  4183fa08             cmp      r10d, 8
0000000142cef44c  752f                 jne      0x142cef47d
0000000142cef44e  488b4f50             mov      rcx, qword ptr [rdi + 0x50]
0000000142cef452  483bc7               cmp      rax, rdi
0000000142cef455  48894b50             mov      qword ptr [rbx + 0x50], rcx
0000000142cef459  488b4f58             mov      rcx, qword ptr [rdi + 0x58]
0000000142cef45d  48894b58             mov      qword ptr [rbx + 0x58], rcx
0000000142cef461  488b4f50             mov      rcx, qword ptr [rdi + 0x50]
0000000142cef465  48895958             mov      qword ptr [rcx + 0x58], rbx
0000000142cef469  488b4f58             mov      rcx, qword ptr [rdi + 0x58]
0000000142cef46d  48895950             mov      qword ptr [rcx + 0x50], rbx
0000000142cef471  488bcb               mov      rcx, rbx
0000000142cef474  480f45c8             cmovne   rcx, rax
0000000142cef478  488bc1               mov      rax, rcx
0000000142cef47b  eb5c                 jmp      0x142cef4d9
0000000142cef47d  4885c0               test     rax, rax
0000000142cef480  750d                 jne      0x142cef48f
0000000142cef482  48895b58             mov      qword ptr [rbx + 0x58], rbx
0000000142cef486  488bc3               mov      rax, rbx
0000000142cef489  48895b50             mov      qword ptr [rbx + 0x50], rbx
0000000142cef48d  eb4a                 jmp      0x142cef4d9
0000000142cef48f  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef493  48895958             mov      qword ptr [rcx + 0x58], rbx
0000000142cef497  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef49b  48894b50             mov      qword ptr [rbx + 0x50], rcx
0000000142cef49f  48894358             mov      qword ptr [rbx + 0x58], rax
0000000142cef4a3  48895850             mov      qword ptr [rax + 0x50], rbx
0000000142cef4a7  eb30                 jmp      0x142cef4d9
0000000142cef4a9  4183fa08             cmp      r10d, 8
0000000142cef4ad  7531                 jne      0x142cef4e0
0000000142cef4af  488b5750             mov      rdx, qword ptr [rdi + 0x50]
0000000142cef4b3  483bd7               cmp      rdx, rdi
0000000142cef4b6  7504                 jne      0x142cef4bc
0000000142cef4b8  33c0                 xor      eax, eax
0000000142cef4ba  eb24                 jmp      0x142cef4e0
0000000142cef4bc  488b4f58             mov      rcx, qword ptr [rdi + 0x58]
0000000142cef4c0  48894a58             mov      qword ptr [rdx + 0x58], rcx
0000000142cef4c4  488b5758             mov      rdx, qword ptr [rdi + 0x58]
0000000142cef4c8  488b4f50             mov      rcx, qword ptr [rdi + 0x50]
0000000142cef4cc  48894a50             mov      qword ptr [rdx + 0x50], rcx
0000000142cef4d0  483bc7               cmp      rax, rdi
0000000142cef4d3  7504                 jne      0x142cef4d9
0000000142cef4d5  488b4758             mov      rax, qword ptr [rdi + 0x58]
0000000142cef4d9  0f282d20552900       movaps   xmm5, xmmword ptr [rip + 0x295520]
0000000142cef4e0  458b4128             mov      r8d, dword ptr [r9 + 0x28]
0000000142cef4e4  33d2                 xor      edx, edx
0000000142cef4e6  410f28f6             movaps   xmm6, xmm14
0000000142cef4ea  410f28c5             movaps   xmm0, xmm13
0000000142cef4ee  410f5cf4             subps    xmm6, xmm12
0000000142cef4f2  410f28c8             movaps   xmm1, xmm8
0000000142cef4f6  0f28de               movaps   xmm3, xmm6
0000000142cef4f9  0f59c6               mulps    xmm0, xmm6
0000000142cef4fc  0fc6dec9             shufps   xmm3, xmm6, 0xc9
0000000142cef500  0f59cb               mulps    xmm1, xmm3
0000000142cef503  0f5cc8               subps    xmm1, xmm0
0000000142cef506  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cef50a  0fc2cd01             cmpltps  xmm1, xmm5
0000000142cef50e  0f50c9               movmskps ecx, xmm1
0000000142cef511  83f90f               cmp      ecx, 0xf
0000000142cef514  0f94c2               sete     dl
0000000142cef517  83f201               xor      edx, 1
0000000142cef51a  8d4a06               lea      ecx, [rdx + 6]
0000000142cef51d  41894928             mov      dword ptr [r9 + 0x28], ecx
0000000142cef521  83f907               cmp      ecx, 7
0000000142cef524  0f8510010000         jne      0x142cef63a
0000000142cef52a  41c7412808000000     mov      dword ptr [r9 + 0x28], 8
0000000142cef532  410f28f9             movaps   xmm7, xmm9
0000000142cef536  0f280d63d58f00       movaps   xmm1, xmmword ptr [rip + 0x8fd563]
0000000142cef53d  410f5cfe             subps    xmm7, xmm14
0000000142cef541  0f28d1               movaps   xmm2, xmm1
0000000142cef544  0f59d9               mulps    xmm3, xmm1
0000000142cef547  33d2                 xor      edx, edx
0000000142cef549  0fc6d1c9             shufps   xmm2, xmm1, 0xc9
0000000142cef54d  0f28c1               movaps   xmm0, xmm1
0000000142cef550  410f59c5             mulps    xmm0, xmm13
0000000142cef554  440f59c2             mulps    xmm8, xmm2
0000000142cef558  0f59f2               mulps    xmm6, xmm2
0000000142cef55b  440f5cc0             subps    xmm8, xmm0
0000000142cef55f  0f28c7               movaps   xmm0, xmm7
0000000142cef562  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cef566  0f59fa               mulps    xmm7, xmm2
0000000142cef569  0f5cf3               subps    xmm6, xmm3
0000000142cef56c  0f59c1               mulps    xmm0, xmm1
0000000142cef56f  450fc6c0c9           shufps   xmm8, xmm8, 0xc9
0000000142cef574  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cef578  0f5cf8               subps    xmm7, xmm0
0000000142cef57b  0fc6ffc9             shufps   xmm7, xmm7, 0xc9
0000000142cef57f  4585f6               test     r14d, r14d
0000000142cef582  0f8eb2000000         jle      0x142cef63a
0000000142cef588  0f282d71542900       movaps   xmm5, xmmword ptr [rip + 0x295471]
0000000142cef58f  90                   nop      
0000000142cef590  488b4e38             mov      rcx, qword ptr [rsi + 0x38]
0000000142cef594  410f28d0             movaps   xmm2, xmm8
0000000142cef598  0f1021               movups   xmm4, xmmword ptr [rcx]
0000000142cef59b  0f28dc               movaps   xmm3, xmm4
0000000142cef59e  410f5cdc             subps    xmm3, xmm12
0000000142cef5a2  0f59d3               mulps    xmm2, xmm3
0000000142cef5a5  0f28ca               movaps   xmm1, xmm2
0000000142cef5a8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cef5ac  f30f58d1             addss    xmm2, xmm1
0000000142cef5b0  0f28c1               movaps   xmm0, xmm1
0000000142cef5b3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef5b7  f30f58d0             addss    xmm2, xmm0
0000000142cef5bb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cef5bf  0fc2d501             cmpltps  xmm2, xmm5
0000000142cef5c3  0f50ca               movmskps ecx, xmm2
0000000142cef5c6  83f90f               cmp      ecx, 0xf
0000000142cef5c9  7556                 jne      0x142cef621
0000000142cef5cb  0f59de               mulps    xmm3, xmm6
0000000142cef5ce  0f28cb               movaps   xmm1, xmm3
0000000142cef5d1  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cef5d5  f30f58d9             addss    xmm3, xmm1
0000000142cef5d9  0f28c1               movaps   xmm0, xmm1
0000000142cef5dc  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef5e0  f30f58d8             addss    xmm3, xmm0
0000000142cef5e4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cef5e8  0fc2dd01             cmpltps  xmm3, xmm5
0000000142cef5ec  0f50cb               movmskps ecx, xmm3
0000000142cef5ef  83f90f               cmp      ecx, 0xf
0000000142cef5f2  752d                 jne      0x142cef621
0000000142cef5f4  410f5ce1             subps    xmm4, xmm9
0000000142cef5f8  0f59e7               mulps    xmm4, xmm7
0000000142cef5fb  0f28cc               movaps   xmm1, xmm4
0000000142cef5fe  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cef602  f30f58e1             addss    xmm4, xmm1
0000000142cef606  0f28c1               movaps   xmm0, xmm1
0000000142cef609  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cef60d  f30f58e0             addss    xmm4, xmm0
0000000142cef611  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cef615  0fc2e501             cmpltps  xmm4, xmm5
0000000142cef619  0f50cc               movmskps ecx, xmm4
0000000142cef61c  83f90f               cmp      ecx, 0xf
0000000142cef61f  7411                 je       0x142cef632
0000000142cef621  488b7628             mov      rsi, qword ptr [rsi + 0x28]
0000000142cef625  ffc2                 inc      edx
0000000142cef627  413bd6               cmp      edx, r14d
0000000142cef62a  0f8c60ffffff         jl       0x142cef590
0000000142cef630  eb08                 jmp      0x142cef63a
0000000142cef632  41c7412807000000     mov      dword ptr [r9 + 0x28], 7
0000000142cef63a  4183792808           cmp      dword ptr [r9 + 0x28], 8
0000000142cef63f  7535                 jne      0x142cef676
0000000142cef641  4183f808             cmp      r8d, 8
0000000142cef645  745b                 je       0x142cef6a2
0000000142cef647  4885c0               test     rax, rax
0000000142cef64a  750d                 jne      0x142cef659
0000000142cef64c  4d895b58             mov      qword ptr [r11 + 0x58], r11
0000000142cef650  498bc3               mov      rax, r11
0000000142cef653  4d895b50             mov      qword ptr [r11 + 0x50], r11
0000000142cef657  eb49                 jmp      0x142cef6a2
0000000142cef659  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef65d  4c895958             mov      qword ptr [rcx + 0x58], r11
0000000142cef661  488b4850             mov      rcx, qword ptr [rax + 0x50]
0000000142cef665  49894b50             mov      qword ptr [r11 + 0x50], rcx
0000000142cef669  49894358             mov      qword ptr [r11 + 0x58], rax
0000000142cef66d  4c895850             mov      qword ptr [rax + 0x50], r11
0000000142cef671  e93afbffff           jmp      0x142cef1b0
0000000142cef676  4183f808             cmp      r8d, 8
0000000142cef67a  7526                 jne      0x142cef6a2
0000000142cef67c  498b5350             mov      rdx, qword ptr [r11 + 0x50]
0000000142cef680  493bd3               cmp      rdx, r11
0000000142cef683  7426                 je       0x142cef6ab
0000000142cef685  498b4b58             mov      rcx, qword ptr [r11 + 0x58]
0000000142cef689  48894a58             mov      qword ptr [rdx + 0x58], rcx
0000000142cef68d  498b5358             mov      rdx, qword ptr [r11 + 0x58]
0000000142cef691  498b4b50             mov      rcx, qword ptr [r11 + 0x50]
0000000142cef695  48894a50             mov      qword ptr [rdx + 0x50], rcx
0000000142cef699  493bc3               cmp      rax, r11
0000000142cef69c  7504                 jne      0x142cef6a2
0000000142cef69e  498b4358             mov      rax, qword ptr [r11 + 0x58]
0000000142cef6a2  4885c0               test     rax, rax
0000000142cef6a5  0f8505fbffff         jne      0x142cef1b0
0000000142cef6ab  440f286c2410         movaps   xmm13, xmmword ptr [rsp + 0x10]
0000000142cef6b1  440f28642420         movaps   xmm12, xmmword ptr [rsp + 0x20]
0000000142cef6b7  4c8ba42490000000     mov      r12, qword ptr [rsp + 0x90]
0000000142cef6bf  440f283424           movaps   xmm14, xmmword ptr [rsp]
0000000142cef6c4  488b7b30             mov      rdi, qword ptr [rbx + 0x30]
0000000142cef6c8  440f285c2430         movaps   xmm11, xmmword ptr [rsp + 0x30]
0000000142cef6ce  440f28542440         movaps   xmm10, xmmword ptr [rsp + 0x40]
0000000142cef6d4  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000142cef6da  440f28442460         movaps   xmm8, xmmword ptr [rsp + 0x60]
0000000142cef6e0  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000142cef6e5  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000142cef6ed  4183fd03             cmp      r13d, 3
0000000142cef6f1  0f8e9a000000         jle      0x142cef791
0000000142cef6f7  418d75fd             lea      esi, [r13 - 3]
0000000142cef6fb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cef700  4d634734             movsxd   r8, dword ptr [r15 + 0x34]
0000000142cef704  4c8b5f30             mov      r11, qword ptr [rdi + 0x30]
0000000142cef708  418d4001             lea      eax, [r8 + 1]
0000000142cef70c  4863c8               movsxd   rcx, eax
0000000142cef70f  4f8d1440             lea      r10, [r8 + r8*2]
0000000142cef713  418d4002             lea      eax, [r8 + 2]
0000000142cef717  49c1e205             shl      r10, 5
0000000142cef71b  4d035708             add      r10, qword ptr [r15 + 8]
0000000142cef71f  41894734             mov      dword ptr [r15 + 0x34], eax
0000000142cef723  4c8d0c49             lea      r9, [rcx + rcx*2]
0000000142cef727  49c1e105             shl      r9, 5
0000000142cef72b  4d034f08             add      r9, qword ptr [r15 + 8]
0000000142cef72f  4d894a20             mov      qword ptr [r10 + 0x20], r9
0000000142cef733  4d895120             mov      qword ptr [r9 + 0x20], r10
0000000142cef737  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cef73b  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cef73f  488b4338             mov      rax, qword ptr [rbx + 0x38]
0000000142cef743  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cef747  49635738             movsxd   rdx, dword ptr [r15 + 0x38]
0000000142cef74b  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cef74f  4c8d04d0             lea      r8, [rax + rdx*8]
0000000142cef753  8d4201               lea      eax, [rdx + 1]
0000000142cef756  41894738             mov      dword ptr [r15 + 0x38], eax
0000000142cef75a  498918               mov      qword ptr [r8], rbx
0000000142cef75d  4c894340             mov      qword ptr [rbx + 0x40], r8
0000000142cef761  4c894740             mov      qword ptr [rdi + 0x40], r8
0000000142cef765  4d894240             mov      qword ptr [r10 + 0x40], r8
0000000142cef769  48897b30             mov      qword ptr [rbx + 0x30], rdi
0000000142cef76d  48895f28             mov      qword ptr [rdi + 0x28], rbx
0000000142cef771  4c895730             mov      qword ptr [rdi + 0x30], r10
0000000142cef775  49897a28             mov      qword ptr [r10 + 0x28], rdi
0000000142cef779  498bfb               mov      rdi, r11
0000000142cef77c  49895a30             mov      qword ptr [r10 + 0x30], rbx
0000000142cef780  4c895328             mov      qword ptr [rbx + 0x28], r10
0000000142cef784  498bd9               mov      rbx, r9
0000000142cef787  4883ee01             sub      rsi, 1
0000000142cef78b  0f856fffffff         jne      0x142cef700
0000000142cef791  4c8b4f30             mov      r9, qword ptr [rdi + 0x30]
0000000142cef795  488bb42498000000     mov      rsi, qword ptr [rsp + 0x98]
0000000142cef79d  48897b30             mov      qword ptr [rbx + 0x30], rdi
0000000142cef7a1  48895f28             mov      qword ptr [rdi + 0x28], rbx
0000000142cef7a5  49895930             mov      qword ptr [r9 + 0x30], rbx
0000000142cef7a9  4c894b28             mov      qword ptr [rbx + 0x28], r9
0000000142cef7ad  49635738             movsxd   rdx, dword ptr [r15 + 0x38]
0000000142cef7b1  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cef7b5  4c8d04d0             lea      r8, [rax + rdx*8]
0000000142cef7b9  8d4201               lea      eax, [rdx + 1]
0000000142cef7bc  41894738             mov      dword ptr [r15 + 0x38], eax
0000000142cef7c0  498918               mov      qword ptr [r8], rbx
0000000142cef7c3  4c894340             mov      qword ptr [rbx + 0x40], r8
0000000142cef7c7  488b9c24e8000000     mov      rbx, qword ptr [rsp + 0xe8]
0000000142cef7cf  4c894740             mov      qword ptr [rdi + 0x40], r8
0000000142cef7d3  4d894140             mov      qword ptr [r9 + 0x40], r8
0000000142cef7d7  4881c4a0000000       add      rsp, 0xa0
0000000142cef7de  415f                 pop      r15
0000000142cef7e0  415e                 pop      r14
0000000142cef7e2  415d                 pop      r13
0000000142cef7e4  5f                   pop      rdi
0000000142cef7e5  5d                   pop      rbp
0000000142cef7e6  c3                   ret      
