; 0x142cfcba0..0x142cfcfbd linear .pdata disassembly
0000000142cfcba0  4055                 push     rbp
0000000142cfcba2  53                   push     rbx
0000000142cfcba3  56                   push     rsi
0000000142cfcba4  4154                 push     r12
0000000142cfcba6  4155                 push     r13
0000000142cfcba8  4156                 push     r14
0000000142cfcbaa  488dac2418faffff     lea      rbp, [rsp - 0x5e8]
0000000142cfcbb2  4881ece8060000       sub      rsp, 0x6e8
0000000142cfcbb9  0f29bc24c0060000     movaps   xmmword ptr [rsp + 0x6c0], xmm7
0000000142cfcbc1  488b057893dc00       mov      rax, qword ptr [rip + 0xdc9378]
0000000142cfcbc8  4833c4               xor      rax, rsp
0000000142cfcbcb  488985b0050000       mov      qword ptr [rbp + 0x5b0], rax
0000000142cfcbd2  4d8be1               mov      r12, r9
0000000142cfcbd5  4c8bea               mov      r13, rdx
0000000142cfcbd8  4d8bc8               mov      r9, r8
0000000142cfcbdb  4c8bf1               mov      r14, rcx
0000000142cfcbde  4c8b82b8020000       mov      r8, qword ptr [rdx + 0x2b8]
0000000142cfcbe5  49634114             movsxd   rax, dword ptr [r9 + 0x14]
0000000142cfcbe9  488d1c40             lea      rbx, [rax + rax*2]
0000000142cfcbed  49634120             movsxd   rax, dword ptr [r9 + 0x20]
0000000142cfcbf1  48c1e306             shl      rbx, 6
0000000142cfcbf5  4903d8               add      rbx, r8
0000000142cfcbf8  488bcb               mov      rcx, rbx
0000000142cfcbfb  488d3440             lea      rsi, [rax + rax*2]
0000000142cfcbff  48c1e606             shl      rsi, 6
0000000142cfcc03  4903f0               add      rsi, r8
0000000142cfcc06  4c8bc2               mov      r8, rdx
0000000142cfcc09  488d542450           lea      rdx, [rsp + 0x50]
0000000142cfcc0e  e86dbffbff           call     0x142cb8b80
0000000142cfcc13  0f285c2450           movaps   xmm3, xmmword ptr [rsp + 0x50]
0000000142cfcc18  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfcc1d  660f6f252b414100     movdqa   xmm4, xmmword ptr [rip + 0x41412b]
0000000142cfcc25  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cfcc2a  0f57642460           xorps    xmm4, xmmword ptr [rsp + 0x60]
0000000142cfcc2f  0f28cb               movaps   xmm1, xmm3
0000000142cfcc32  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cfcc36  0f28d4               movaps   xmm2, xmm4
0000000142cfcc39  0f59cc               mulps    xmm1, xmm4
0000000142cfcc3c  4c8bc6               mov      r8, rsi
0000000142cfcc3f  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142cfcc43  0f28c2               movaps   xmm0, xmm2
0000000142cfcc46  0f296580             movaps   xmmword ptr [rbp - 0x80], xmm4
0000000142cfcc4a  0f59c3               mulps    xmm0, xmm3
0000000142cfcc4d  0f5cc8               subps    xmm1, xmm0
0000000142cfcc50  0f28c4               movaps   xmm0, xmm4
0000000142cfcc53  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142cfcc57  0f59c3               mulps    xmm0, xmm3
0000000142cfcc5a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfcc5e  0f58c1               addps    xmm0, xmm1
0000000142cfcc61  0f28c8               movaps   xmm1, xmm0
0000000142cfcc64  0f59d0               mulps    xmm2, xmm0
0000000142cfcc67  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfcc6b  0f59cc               mulps    xmm1, xmm4
0000000142cfcc6e  0f5cca               subps    xmm1, xmm2
0000000142cfcc71  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfcc75  0f58c9               addps    xmm1, xmm1
0000000142cfcc78  0f58cb               addps    xmm1, xmm3
0000000142cfcc7b  0f570d1e4b2800       xorps    xmm1, xmmword ptr [rip + 0x284b1e]
0000000142cfcc82  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cfcc87  e8f48ffdff           call     0x142cd5c80
0000000142cfcc8c  410f107e10           movups   xmm7, xmmword ptr [r14 + 0x10]
0000000142cfcc91  4d8d4610             lea      r8, [r14 + 0x10]
0000000142cfcc95  410f106010           movups   xmm4, xmmword ptr [r8 + 0x10]
0000000142cfcc9a  0f28cf               movaps   xmm1, xmm7
0000000142cfcc9d  0f105810             movups   xmm3, xmmword ptr [rax + 0x10]
0000000142cfcca1  0f1028               movups   xmm5, xmmword ptr [rax]
0000000142cfcca4  0f28c3               movaps   xmm0, xmm3
0000000142cfcca7  0fc2c402             cmpleps  xmm0, xmm4
0000000142cfccab  0fc2cd02             cmpleps  xmm1, xmm5
0000000142cfccaf  0f54c8               andps    xmm1, xmm0
0000000142cfccb2  0f50c1               movmskps eax, xmm1
0000000142cfccb5  83e007               and      eax, 7
0000000142cfccb8  3c07                 cmp      al, 7
0000000142cfccba  7539                 jne      0x142cfccf5
0000000142cfccbc  f30f109688000000     movss    xmm2, dword ptr [rsi + 0x88]
0000000142cfccc4  0f28cd               movaps   xmm1, xmm5
0000000142cfccc7  f30f5915697e2800     mulss    xmm2, dword ptr [rip + 0x287e69]
0000000142cfcccf  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cfccd3  0f28c2               movaps   xmm0, xmm2
0000000142cfccd6  0f5cca               subps    xmm1, xmm2
0000000142cfccd9  0f58c3               addps    xmm0, xmm3
0000000142cfccdc  0fc2cf02             cmpleps  xmm1, xmm7
0000000142cfcce0  0fc2e002             cmpleps  xmm4, xmm0
0000000142cfcce4  0f54e1               andps    xmm4, xmm1
0000000142cfcce7  0f50c4               movmskps eax, xmm4
0000000142cfccea  83e007               and      eax, 7
0000000142cfcced  3c07                 cmp      al, 7
0000000142cfccef  0f8471020000         je       0x142cfcf66
0000000142cfccf5  f30f108688000000     movss    xmm0, dword ptr [rsi + 0x88]
0000000142cfccfd  488d4590             lea      rax, [rbp - 0x70]
0000000142cfcd01  0f28cb               movaps   xmm1, xmm3
0000000142cfcd04  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cfcd08  0f5cdd               subps    xmm3, xmm5
0000000142cfcd0b  48898590010000       mov      qword ptr [rbp + 0x190], rax
0000000142cfcd12  48c7859801000080000000 mov      qword ptr [rbp + 0x198], 0x80
0000000142cfcd1d  0f58cd               addps    xmm1, xmm5
0000000142cfcd20  4889bc24e0060000     mov      qword ptr [rsp + 0x6e0], rdi
0000000142cfcd28  488d5590             lea      rdx, [rbp - 0x70]
0000000142cfcd2c  33ff                 xor      edi, edi
0000000142cfcd2e  4c89bc24d8060000     mov      qword ptr [rsp + 0x6d8], r15
0000000142cfcd36  0f591da3772800       mulps    xmm3, xmmword ptr [rip + 0x2877a3]
0000000142cfcd3d  0f590d9c772800       mulps    xmm1, xmmword ptr [rip + 0x28779c]
0000000142cfcd44  0f58d8               addps    xmm3, xmm0
0000000142cfcd47  0f28c1               movaps   xmm0, xmm1
0000000142cfcd4a  0f5cc3               subps    xmm0, xmm3
0000000142cfcd4d  0f58d9               addps    xmm3, xmm1
0000000142cfcd50  410f1100             movups   xmmword ptr [r8], xmm0
0000000142cfcd54  410f115e20           movups   xmmword ptr [r14 + 0x20], xmm3
0000000142cfcd59  48634324             movsxd   rax, dword ptr [rbx + 0x24]
0000000142cfcd5d  488d0c80             lea      rcx, [rax + rax*4]
0000000142cfcd61  48c1e104             shl      rcx, 4
0000000142cfcd65  807b2003             cmp      byte ptr [rbx + 0x20], 3
0000000142cfcd69  7516                 jne      0x142cfcd81
0000000142cfcd6b  49038d18030000       add      rcx, qword ptr [r13 + 0x318]
0000000142cfcd72  440fb78e98000000     movzx    r9d, word ptr [rsi + 0x98]
0000000142cfcd7a  e8f11cfbff           call     0x142caea70
0000000142cfcd7f  eb0c                 jmp      0x142cfcd8d
0000000142cfcd81  49038d30030000       add      rcx, qword ptr [r13 + 0x330]
0000000142cfcd88  e8f333fdff           call     0x142cd0180
0000000142cfcd8d  4c63bd9c010000       movsxd   r15, dword ptr [rbp + 0x19c]
0000000142cfcd94  488d85a0010000       lea      rax, [rbp + 0x1a0]
0000000142cfcd9b  498b5e38             mov      rbx, qword ptr [r14 + 0x38]
0000000142cfcd9f  488985a0050000       mov      qword ptr [rbp + 0x5a0], rax
0000000142cfcda6  c785a805000020000000 mov      dword ptr [rbp + 0x5a8], 0x20
0000000142cfcdb0  4489bdac050000       mov      dword ptr [rbp + 0x5ac], r15d
0000000142cfcdb7  4183ff20             cmp      r15d, 0x20
0000000142cfcdbb  7e2d                 jle      0x142cfcdea
0000000142cfcdbd  418bcf               mov      ecx, r15d
0000000142cfcdc0  4489bda8050000       mov      dword ptr [rbp + 0x5a8], r15d
0000000142cfcdc7  4c8d0532dc2700       lea      r8, [rip + 0x27dc32]
0000000142cfcdce  c1e105               shl      ecx, 5
0000000142cfcdd1  4533c9               xor      r9d, r9d
0000000142cfcdd4  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cfcdd9  ba10000000           mov      edx, 0x10
0000000142cfcdde  e8fd10fbff           call     0x142cadee0
0000000142cfcde3  488985a0050000       mov      qword ptr [rbp + 0x5a0], rax
0000000142cfcdea  4d634e30             movsxd   r9, dword ptr [r14 + 0x30]
0000000142cfcdee  498bf7               mov      rsi, r15
0000000142cfcdf1  4585ff               test     r15d, r15d
0000000142cfcdf4  0f8e9a000000         jle      0x142cfce94
0000000142cfcdfa  4c8bd7               mov      r10, rdi
0000000142cfcdfd  488bcf               mov      rcx, rdi
0000000142cfce00  488bd7               mov      rdx, rdi
0000000142cfce03  488b8590010000       mov      rax, qword ptr [rbp + 0x190]
0000000142cfce0a  468b0490             mov      r8d, dword ptr [rax + r10*4]
0000000142cfce0e  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce15  44890410             mov      dword ptr [rax + rdx], r8d
0000000142cfce19  493bc9               cmp      rcx, r9
0000000142cfce1c  7d27                 jge      0x142cfce45
0000000142cfce1e  488bc1               mov      rax, rcx
0000000142cfce21  48c1e005             shl      rax, 5
0000000142cfce25  4803c3               add      rax, rbx
0000000142cfce28  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cfce30  443900               cmp      dword ptr [rax], r8d
0000000142cfce33  0f8d55010000         jge      0x142cfcf8e
0000000142cfce39  48ffc1               inc      rcx
0000000142cfce3c  4883c020             add      rax, 0x20
0000000142cfce40  493bc9               cmp      rcx, r9
0000000142cfce43  7ceb                 jl       0x142cfce30
0000000142cfce45  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce4c  66897c1018           mov      word ptr [rax + rdx + 0x18], di
0000000142cfce51  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce58  66897c101a           mov      word ptr [rax + rdx + 0x1a], di
0000000142cfce5d  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce64  66897c101c           mov      word ptr [rax + rdx + 0x1c], di
0000000142cfce69  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce70  c7441008ffffffff     mov      dword ptr [rax + rdx + 8], 0xffffffff
0000000142cfce78  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfce7f  40887c1016           mov      byte ptr [rax + rdx + 0x16], dil
0000000142cfce84  49ffc2               inc      r10
0000000142cfce87  4883c220             add      rdx, 0x20
0000000142cfce8b  4d3bd7               cmp      r10, r15
0000000142cfce8e  0f8c6fffffff         jl       0x142cfce03
0000000142cfce94  45397e34             cmp      dword ptr [r14 + 0x34], r15d
0000000142cfce98  7d5b                 jge      0x142cfcef5
0000000142cfce9a  4d85e4               test     r12, r12
0000000142cfce9d  7408                 je       0x142cfcea7
0000000142cfce9f  498bcc               mov      rcx, r12
0000000142cfcea2  e8797d99ff           call     0x142694c20
0000000142cfcea7  458b4634             mov      r8d, dword ptr [r14 + 0x34]
0000000142cfceab  498d4d08             lea      rcx, [r13 + 8]
0000000142cfceaf  498b5638             mov      rdx, qword ptr [r14 + 0x38]
0000000142cfceb3  41b101               mov      r9b, 1
0000000142cfceb6  41c1e005             shl      r8d, 5
0000000142cfceba  e8a111ffff           call     0x142cee060
0000000142cfcebf  438d043f             lea      eax, [r15 + r15]
0000000142cfcec3  ba04000000           mov      edx, 4
0000000142cfcec8  3bc2                 cmp      eax, edx
0000000142cfceca  498d4d08             lea      rcx, [r13 + 8]
0000000142cfcece  41b001               mov      r8b, 1
0000000142cfced1  0f4fd0               cmovg    edx, eax
0000000142cfced4  41895634             mov      dword ptr [r14 + 0x34], edx
0000000142cfced8  c1e205               shl      edx, 5
0000000142cfcedb  e8600fffff           call     0x142cede40
0000000142cfcee0  49894638             mov      qword ptr [r14 + 0x38], rax
0000000142cfcee4  4d85e4               test     r12, r12
0000000142cfcee7  7408                 je       0x142cfcef1
0000000142cfcee9  498bcc               mov      rcx, r12
0000000142cfceec  e85f7d99ff           call     0x142694c50
0000000142cfcef1  498b5e38             mov      rbx, qword ptr [r14 + 0x38]
0000000142cfcef5  4585ff               test     r15d, r15d
0000000142cfcef8  7e2b                 jle      0x142cfcf25
0000000142cfcefa  660f1f440000         nop      word ptr [rax + rax]
0000000142cfcf00  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfcf07  488d7f20             lea      rdi, [rdi + 0x20]
0000000142cfcf0b  0f104438e0           movups   xmm0, xmmword ptr [rax + rdi - 0x20]
0000000142cfcf10  0f11443be0           movups   xmmword ptr [rbx + rdi - 0x20], xmm0
0000000142cfcf15  0f104c38f0           movups   xmm1, xmmword ptr [rax + rdi - 0x10]
0000000142cfcf1a  0f114c3bf0           movups   xmmword ptr [rbx + rdi - 0x10], xmm1
0000000142cfcf1f  4883ee01             sub      rsi, 1
0000000142cfcf23  75db                 jne      0x142cfcf00
0000000142cfcf25  488b8da0050000       mov      rcx, qword ptr [rbp + 0x5a0]
0000000142cfcf2c  488d85a0010000       lea      rax, [rbp + 0x1a0]
0000000142cfcf33  488bbc24e0060000     mov      rdi, qword ptr [rsp + 0x6e0]
0000000142cfcf3b  45897e30             mov      dword ptr [r14 + 0x30], r15d
0000000142cfcf3f  4c8bbc24d8060000     mov      r15, qword ptr [rsp + 0x6d8]
0000000142cfcf47  483bc8               cmp      rcx, rax
0000000142cfcf4a  7405                 je       0x142cfcf51
0000000142cfcf4c  e8af0ffbff           call     0x142cadf00
0000000142cfcf51  488b8d90010000       mov      rcx, qword ptr [rbp + 0x190]
0000000142cfcf58  488d4590             lea      rax, [rbp - 0x70]
0000000142cfcf5c  483bc8               cmp      rcx, rax
0000000142cfcf5f  7405                 je       0x142cfcf66
0000000142cfcf61  e89a0ffbff           call     0x142cadf00
0000000142cfcf66  488b8db0050000       mov      rcx, qword ptr [rbp + 0x5b0]
0000000142cfcf6d  4833cc               xor      rcx, rsp
0000000142cfcf70  e8cb6d9cff           call     0x1426c3d40
0000000142cfcf75  0f28bc24c0060000     movaps   xmm7, xmmword ptr [rsp + 0x6c0]
0000000142cfcf7d  4881c4e8060000       add      rsp, 0x6e8
0000000142cfcf84  415e                 pop      r14
0000000142cfcf86  415d                 pop      r13
0000000142cfcf88  415c                 pop      r12
0000000142cfcf8a  5e                   pop      rsi
0000000142cfcf8b  5b                   pop      rbx
0000000142cfcf8c  5d                   pop      rbp
0000000142cfcf8d  c3                   ret      
0000000142cfcf8e  488bc1               mov      rax, rcx
0000000142cfcf91  48c1e005             shl      rax, 5
0000000142cfcf95  44390418             cmp      dword ptr [rax + rbx], r8d
0000000142cfcf99  0f85a6feffff         jne      0x142cfce45
0000000142cfcf9f  0f100418             movups   xmm0, xmmword ptr [rax + rbx]
0000000142cfcfa3  0f104c1810           movups   xmm1, xmmword ptr [rax + rbx + 0x10]
0000000142cfcfa8  488b85a0050000       mov      rax, qword ptr [rbp + 0x5a0]
0000000142cfcfaf  0f110410             movups   xmmword ptr [rax + rdx], xmm0
0000000142cfcfb3  0f114c1010           movups   xmmword ptr [rax + rdx + 0x10], xmm1
0000000142cfcfb8  e9c7feffff           jmp      0x142cfce84
