; 0x142cd75d0..0x142cd7b20 linear .pdata disassembly
0000000142cd75d0  4055                 push     rbp
0000000142cd75d2  53                   push     rbx
0000000142cd75d3  57                   push     rdi
0000000142cd75d4  488dac2470feffff     lea      rbp, [rsp - 0x190]
0000000142cd75dc  4881ec90020000       sub      rsp, 0x290
0000000142cd75e3  0f29b42460020000     movaps   xmmword ptr [rsp + 0x260], xmm6
0000000142cd75eb  488b054ee9de00       mov      rax, qword ptr [rip + 0xdee94e]
0000000142cd75f2  4833c4               xor      rax, rsp
0000000142cd75f5  48898550010000       mov      qword ptr [rbp + 0x150], rax
0000000142cd75fc  33ff                 xor      edi, edi
0000000142cd75fe  0f28f3               movaps   xmm6, xmm3
0000000142cd7601  48897920             mov      qword ptr [rcx + 0x20], rdi
0000000142cd7605  488bd9               mov      rbx, rcx
0000000142cd7608  48897928             mov      qword ptr [rcx + 0x28], rdi
0000000142cd760c  0f2f35b1212b00       comiss   xmm6, dword ptr [rip + 0x2b21b1]
0000000142cd7613  488939               mov      qword ptr [rcx], rdi
0000000142cd7616  48897908             mov      qword ptr [rcx + 8], rdi
0000000142cd761a  48897910             mov      qword ptr [rcx + 0x10], rdi
0000000142cd761e  48897918             mov      qword ptr [rcx + 0x18], rdi
0000000142cd7622  48897930             mov      qword ptr [rcx + 0x30], rdi
0000000142cd7626  48897938             mov      qword ptr [rcx + 0x38], rdi
0000000142cd762a  0f82cc040000         jb       0x142cd7afc
0000000142cd7630  f30f109dd0010000     movss    xmm3, dword ptr [rbp + 0x1d0]
0000000142cd7638  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cd763d  89bd40010000         mov      dword ptr [rbp + 0x140], edi
0000000142cd7643  e858a90200           call     0x142d01fa0
0000000142cd7648  84c0                 test     al, al
0000000142cd764a  0f84ac040000         je       0x142cd7afc
0000000142cd7650  8b8d40010000         mov      ecx, dword ptr [rbp + 0x140]
0000000142cd7656  4533c9               xor      r9d, r9d
0000000142cd7659  4c89a42480020000     mov      qword ptr [rsp + 0x280], r12
0000000142cd7661  4c8d2598332a00       lea      r12, [rip + 0x2a3398]
0000000142cd7668  4d8bc4               mov      r8, r12
0000000142cd766b  f30f11742438         movss    dword ptr [rsp + 0x38], xmm6
0000000142cd7671  4c89b42478020000     mov      qword ptr [rsp + 0x278], r14
0000000142cd7679  8d4102               lea      eax, [rcx + 2]
0000000142cd767c  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000142cd7681  8d1409               lea      edx, [rcx + rcx]
0000000142cd7684  894330               mov      dword ptr [rbx + 0x30], eax
0000000142cd7687  8d0449               lea      eax, [rcx + rcx*2]
0000000142cd768a  89532c               mov      dword ptr [rbx + 0x2c], edx
0000000142cd768d  8d0c52               lea      ecx, [rdx + rdx*2]
0000000142cd7690  897c243c             mov      dword ptr [rsp + 0x3c], edi
0000000142cd7694  03c0                 add      eax, eax
0000000142cd7696  c1e102               shl      ecx, 2
0000000142cd7699  ba10000000           mov      edx, 0x10
0000000142cd769e  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cd76a1  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd76a6  e83568fdff           call     0x142cadee0
0000000142cd76ab  448bcf               mov      r9d, edi
0000000142cd76ae  488903               mov      qword ptr [rbx], rax
0000000142cd76b1  39bd40010000         cmp      dword ptr [rbp + 0x140], edi
0000000142cd76b7  0f8e82000000         jle      0x142cd773f
0000000142cd76bd  0f285c2430           movaps   xmm3, xmmword ptr [rsp + 0x30]
0000000142cd76c2  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cd76c7  8bd7                 mov      edx, edi
0000000142cd76c9  0f1f8000000000       nop      dword ptr [rax]
0000000142cd76d0  488b03               mov      rax, qword ptr [rbx]
0000000142cd76d3  0f28cb               movaps   xmm1, xmm3
0000000142cd76d6  410f5808             addps    xmm1, xmmword ptr [r8]
0000000142cd76da  f30f110c02           movss    dword ptr [rdx + rax], xmm1
0000000142cd76df  0f28c1               movaps   xmm0, xmm1
0000000142cd76e2  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd76e6  f30f11440204         movss    dword ptr [rdx + rax + 4], xmm0
0000000142cd76ec  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd76f0  f30f114c0208         movss    dword ptr [rdx + rax + 8], xmm1
0000000142cd76f6  4883c20c             add      rdx, 0xc
0000000142cd76fa  8b8540010000         mov      eax, dword ptr [rbp + 0x140]
0000000142cd7700  410f1010             movups   xmm2, xmmword ptr [r8]
0000000142cd7704  4103c1               add      eax, r9d
0000000142cd7707  0f5cd3               subps    xmm2, xmm3
0000000142cd770a  4898                 cdqe     
0000000142cd770c  41ffc1               inc      r9d
0000000142cd770f  4983c010             add      r8, 0x10
0000000142cd7713  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd7717  488b03               mov      rax, qword ptr [rbx]
0000000142cd771a  0f28c2               movaps   xmm0, xmm2
0000000142cd771d  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142cd7721  f30f111488           movss    dword ptr [rax + rcx*4], xmm2
0000000142cd7726  f30f11448804         movss    dword ptr [rax + rcx*4 + 4], xmm0
0000000142cd772c  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd7730  f30f11548808         movss    dword ptr [rax + rcx*4 + 8], xmm2
0000000142cd7736  443b8d40010000       cmp      r9d, dword ptr [rbp + 0x140]
0000000142cd773d  7c91                 jl       0x142cd76d0
0000000142cd773f  8b4b30               mov      ecx, dword ptr [rbx + 0x30]
0000000142cd7742  4533c9               xor      r9d, r9d
0000000142cd7745  c1e104               shl      ecx, 4
0000000142cd7748  4d8bc4               mov      r8, r12
0000000142cd774b  ba10000000           mov      edx, 0x10
0000000142cd7750  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd7755  e88667fdff           call     0x142cadee0
0000000142cd775a  48894308             mov      qword ptr [rbx + 8], rax
0000000142cd775e  8bd7                 mov      edx, edi
0000000142cd7760  488938               mov      qword ptr [rax], rdi
0000000142cd7763  c740080000803f       mov      dword ptr [rax + 8], 0x3f800000
0000000142cd776a  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cd776e  660f6f0d2aa02a00     movdqa   xmm1, xmmword ptr [rip + 0x2aa02a]
0000000142cd7776  0f570d23539100       xorps    xmm1, xmmword ptr [rip + 0x915323]
0000000142cd777d  0f28c1               movaps   xmm0, xmm1
0000000142cd7780  f30f114810           movss    dword ptr [rax + 0x10], xmm1
0000000142cd7785  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd7789  f30f114014           movss    dword ptr [rax + 0x14], xmm0
0000000142cd778e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd7792  f30f114818           movss    dword ptr [rax + 0x18], xmm1
0000000142cd7797  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cd779b  f30f11700c           movss    dword ptr [rax + 0xc], xmm6
0000000142cd77a0  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cd77a4  f30f11701c           movss    dword ptr [rax + 0x1c], xmm6
0000000142cd77a9  39bd40010000         cmp      dword ptr [rbp + 0x140], edi
0000000142cd77af  7e6f                 jle      0x142cd7820
0000000142cd77b1  488bcf               mov      rcx, rdi
0000000142cd77b4  0f1f4000             nop      dword ptr [rax]
0000000142cd77b8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd77c0  0f104c0d40           movups   xmm1, xmmword ptr [rbp + rcx + 0x40]
0000000142cd77c5  ffc2                 inc      edx
0000000142cd77c7  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cd77cb  0f28c1               movaps   xmm0, xmm1
0000000142cd77ce  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cd77d2  f30f114c0120         movss    dword ptr [rcx + rax + 0x20], xmm1
0000000142cd77d8  f30f11440124         movss    dword ptr [rcx + rax + 0x24], xmm0
0000000142cd77de  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd77e2  f30f114c0128         movss    dword ptr [rcx + rax + 0x28], xmm1
0000000142cd77e8  0f10540d40           movups   xmm2, xmmword ptr [rbp + rcx + 0x40]
0000000142cd77ed  0f59540c40           mulps    xmm2, xmmword ptr [rsp + rcx + 0x40]
0000000142cd77f2  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cd77f6  0f28ca               movaps   xmm1, xmm2
0000000142cd77f9  0f28c2               movaps   xmm0, xmm2
0000000142cd77fc  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cd7800  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cd7804  0f58c8               addps    xmm1, xmm0
0000000142cd7807  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cd780b  0f58ca               addps    xmm1, xmm2
0000000142cd780e  f30f114c012c         movss    dword ptr [rcx + rax + 0x2c], xmm1
0000000142cd7814  4883c110             add      rcx, 0x10
0000000142cd7818  3b9540010000         cmp      edx, dword ptr [rbp + 0x140]
0000000142cd781e  7ca0                 jl       0x142cd77c0
0000000142cd7820  8b4b34               mov      ecx, dword ptr [rbx + 0x34]
0000000142cd7823  4533c9               xor      r9d, r9d
0000000142cd7826  c1e102               shl      ecx, 2
0000000142cd7829  4d8bc4               mov      r8, r12
0000000142cd782c  ba10000000           mov      edx, 0x10
0000000142cd7831  4889b42488020000     mov      qword ptr [rsp + 0x288], rsi
0000000142cd7839  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd783e  e89d66fdff           call     0x142cadee0
0000000142cd7843  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142cd7847  448bd7               mov      r10d, edi
0000000142cd784a  8b8540010000         mov      eax, dword ptr [rbp + 0x140]
0000000142cd7850  448d3400             lea      r14d, [rax + rax]
0000000142cd7854  448d1c8500000000     lea      r11d, [rax*4]
0000000142cd785c  85c0                 test     eax, eax
0000000142cd785e  0f8e93000000         jle      0x142cd78f7
0000000142cd7864  8bf7                 mov      esi, edi
0000000142cd7866  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd7870  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7874  450fb6c2             movzx    r8d, r10b
0000000142cd7878  4c63ce               movsxd   r9, esi
0000000142cd787b  83c602               add      esi, 2
0000000142cd787e  418d4802             lea      ecx, [r8 + 2]
0000000142cd7882  4502c0               add      r8b, r8b
0000000142cd7885  42c6048801           mov      byte ptr [rax + r9*4], 1
0000000142cd788a  4502c3               add      r8b, r11b
0000000142cd788d  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7891  42c6448804ff         mov      byte ptr [rax + r9*4 + 4], 0xff
0000000142cd7897  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd789b  4688548801           mov      byte ptr [rax + r9*4 + 1], r10b
0000000142cd78a0  41ffc2               inc      r10d
0000000142cd78a3  418bc2               mov      eax, r10d
0000000142cd78a6  99                   cdq      
0000000142cd78a7  f7bd40010000         idiv     dword ptr [rbp + 0x140]
0000000142cd78ad  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd78b1  4288548805           mov      byte ptr [rax + r9*4 + 5], dl
0000000142cd78b6  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd78ba  42887c8802           mov      byte ptr [rax + r9*4 + 2], dil
0000000142cd78bf  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd78c3  42884c8806           mov      byte ptr [rax + r9*4 + 6], cl
0000000142cd78c8  8b8540010000         mov      eax, dword ptr [rbp + 0x140]
0000000142cd78ce  8d0c00               lea      ecx, [rax + rax]
0000000142cd78d1  8bc6                 mov      eax, esi
0000000142cd78d3  99                   cdq      
0000000142cd78d4  f7f9                 idiv     ecx
0000000142cd78d6  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd78da  4288548803           mov      byte ptr [rax + r9*4 + 3], dl
0000000142cd78df  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd78e3  4688448807           mov      byte ptr [rax + r9*4 + 7], r8b
0000000142cd78e8  8b8540010000         mov      eax, dword ptr [rbp + 0x140]
0000000142cd78ee  443bd0               cmp      r10d, eax
0000000142cd78f1  0f8c79ffffff         jl       0x142cd7870
0000000142cd78f7  410fb6f3             movzx    esi, r11b
0000000142cd78fb  448bd7               mov      r10d, edi
0000000142cd78fe  85c0                 test     eax, eax
0000000142cd7900  0f8ebd000000         jle      0x142cd79c3
0000000142cd7906  4c89bc2470020000     mov      qword ptr [rsp + 0x270], r15
0000000142cd790e  458bfe               mov      r15d, r14d
0000000142cd7911  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7915  458d4201             lea      r8d, [r10 + 1]
0000000142cd7919  4d63cf               movsxd   r9, r15d
0000000142cd791c  410fb6ca             movzx    ecx, r10b
0000000142cd7920  4183c702             add      r15d, 2
0000000142cd7924  42c6048801           mov      byte ptr [rax + r9*4], 1
0000000142cd7929  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd792d  42c6448804ff         mov      byte ptr [rax + r9*4 + 4], 0xff
0000000142cd7933  028d40010000         add      cl, byte ptr [rbp + 0x140]
0000000142cd7939  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd793d  42884c8801           mov      byte ptr [rax + r9*4 + 1], cl
0000000142cd7942  418bc0               mov      eax, r8d
0000000142cd7945  8b8d40010000         mov      ecx, dword ptr [rbp + 0x140]
0000000142cd794b  99                   cdq      
0000000142cd794c  f7f9                 idiv     ecx
0000000142cd794e  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7952  02d1                 add      dl, cl
0000000142cd7954  418d4a02             lea      ecx, [r10 + 2]
0000000142cd7958  4288548805           mov      byte ptr [rax + r9*4 + 5], dl
0000000142cd795d  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7961  42884c8802           mov      byte ptr [rax + r9*4 + 2], cl
0000000142cd7966  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd796a  42c644880601         mov      byte ptr [rax + r9*4 + 6], 1
0000000142cd7970  418bc0               mov      eax, r8d
0000000142cd7973  99                   cdq      
0000000142cd7974  f7bd40010000         idiv     dword ptr [rbp + 0x140]
0000000142cd797a  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd797e  02d2                 add      dl, dl
0000000142cd7980  fec2                 inc      dl
0000000142cd7982  4002d6               add      dl, sil
0000000142cd7985  4288548803           mov      byte ptr [rax + r9*4 + 3], dl
0000000142cd798a  8b8d40010000         mov      ecx, dword ptr [rbp + 0x140]
0000000142cd7990  8d41ff               lea      eax, [rcx - 1]
0000000142cd7993  4103c2               add      eax, r10d
0000000142cd7996  458bd0               mov      r10d, r8d
0000000142cd7999  99                   cdq      
0000000142cd799a  f7f9                 idiv     ecx
0000000142cd799c  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd79a0  02d2                 add      dl, dl
0000000142cd79a2  fec2                 inc      dl
0000000142cd79a4  4102d6               add      dl, r14b
0000000142cd79a7  4288548807           mov      byte ptr [rax + r9*4 + 7], dl
0000000142cd79ac  8b8540010000         mov      eax, dword ptr [rbp + 0x140]
0000000142cd79b2  443bc0               cmp      r8d, eax
0000000142cd79b5  0f8c56ffffff         jl       0x142cd7911
0000000142cd79bb  4c8bbc2470020000     mov      r15, qword ptr [rsp + 0x270]
0000000142cd79c3  488bb42488020000     mov      rsi, qword ptr [rsp + 0x288]
0000000142cd79cb  448bd7               mov      r10d, edi
0000000142cd79ce  85c0                 test     eax, eax
0000000142cd79d0  0f8ea6000000         jle      0x142cd7a7c
0000000142cd79d6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd79e0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd79e4  410fb6ca             movzx    ecx, r10b
0000000142cd79e8  4d63cb               movsxd   r9, r11d
0000000142cd79eb  4183c302             add      r11d, 2
0000000142cd79ef  42c6048801           mov      byte ptr [rax + r9*4], 1
0000000142cd79f4  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd79f8  42c6448804ff         mov      byte ptr [rax + r9*4 + 4], 0xff
0000000142cd79fe  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a02  4688548801           mov      byte ptr [rax + r9*4 + 1], r10b
0000000142cd7a07  028d40010000         add      cl, byte ptr [rbp + 0x140]
0000000142cd7a0d  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a11  42884c8805           mov      byte ptr [rax + r9*4 + 5], cl
0000000142cd7a16  418d4a02             lea      ecx, [r10 + 2]
0000000142cd7a1a  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a1e  42884c8802           mov      byte ptr [rax + r9*4 + 2], cl
0000000142cd7a23  8b8d40010000         mov      ecx, dword ptr [rbp + 0x140]
0000000142cd7a29  8d41ff               lea      eax, [rcx - 1]
0000000142cd7a2c  4103c2               add      eax, r10d
0000000142cd7a2f  99                   cdq      
0000000142cd7a30  f7f9                 idiv     ecx
0000000142cd7a32  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a36  410fb6ca             movzx    ecx, r10b
0000000142cd7a3a  80c202               add      dl, 2
0000000142cd7a3d  02c9                 add      cl, cl
0000000142cd7a3f  4102ce               add      cl, r14b
0000000142cd7a42  4288548806           mov      byte ptr [rax + r9*4 + 6], dl
0000000142cd7a47  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a4b  42884c8803           mov      byte ptr [rax + r9*4 + 3], cl
0000000142cd7a50  8b8d40010000         mov      ecx, dword ptr [rbp + 0x140]
0000000142cd7a56  8d41ff               lea      eax, [rcx - 1]
0000000142cd7a59  4103c2               add      eax, r10d
0000000142cd7a5c  41ffc2               inc      r10d
0000000142cd7a5f  99                   cdq      
0000000142cd7a60  f7f9                 idiv     ecx
0000000142cd7a62  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cd7a66  02d2                 add      dl, dl
0000000142cd7a68  fec2                 inc      dl
0000000142cd7a6a  4288548807           mov      byte ptr [rax + r9*4 + 7], dl
0000000142cd7a6f  443b9540010000       cmp      r10d, dword ptr [rbp + 0x140]
0000000142cd7a76  0f8c64ffffff         jl       0x142cd79e0
0000000142cd7a7c  8b4b30               mov      ecx, dword ptr [rbx + 0x30]
0000000142cd7a7f  4533c9               xor      r9d, r9d
0000000142cd7a82  4d8bc4               mov      r8, r12
0000000142cd7a85  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142cd7a8a  ba10000000           mov      edx, 0x10
0000000142cd7a8f  e84c64fdff           call     0x142cadee0
0000000142cd7a94  4c8bb42478020000     mov      r14, qword ptr [rsp + 0x278]
0000000142cd7a9c  4c8ba42480020000     mov      r12, qword ptr [rsp + 0x280]
0000000142cd7aa4  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142cd7aa8  408838               mov      byte ptr [rax], dil
0000000142cd7aab  0fb68d40010000       movzx    ecx, byte ptr [rbp + 0x140]
0000000142cd7ab2  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cd7ab6  02c9                 add      cl, cl
0000000142cd7ab8  fec1                 inc      cl
0000000142cd7aba  884801               mov      byte ptr [rax + 1], cl
0000000142cd7abd  39bd40010000         cmp      dword ptr [rbp + 0x140], edi
0000000142cd7ac3  7e2b                 jle      0x142cd7af0
0000000142cd7ac5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd7ad0  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000142cd7ad4  440fb6c7             movzx    r8d, dil
0000000142cd7ad8  4863d7               movsxd   rdx, edi
0000000142cd7adb  4502c0               add      r8b, r8b
0000000142cd7ade  41fec0               inc      r8b
0000000142cd7ae1  ffc7                 inc      edi
0000000142cd7ae3  4488440202           mov      byte ptr [rdx + rax + 2], r8b
0000000142cd7ae8  3bbd40010000         cmp      edi, dword ptr [rbp + 0x140]
0000000142cd7aee  7ce0                 jl       0x142cd7ad0
0000000142cd7af0  488bcb               mov      rcx, rbx
0000000142cd7af3  e858f3ffff           call     0x142cd6e50
0000000142cd7af8  b001                 mov      al, 1
0000000142cd7afa  eb02                 jmp      0x142cd7afe
0000000142cd7afc  32c0                 xor      al, al
0000000142cd7afe  488b8d50010000       mov      rcx, qword ptr [rbp + 0x150]
0000000142cd7b05  4833cc               xor      rcx, rsp
0000000142cd7b08  e833c29eff           call     0x1426c3d40
0000000142cd7b0d  0f28b42460020000     movaps   xmm6, xmmword ptr [rsp + 0x260]
0000000142cd7b15  4881c490020000       add      rsp, 0x290
0000000142cd7b1c  5f                   pop      rdi
0000000142cd7b1d  5b                   pop      rbx
0000000142cd7b1e  5d                   pop      rbp
0000000142cd7b1f  c3                   ret      
