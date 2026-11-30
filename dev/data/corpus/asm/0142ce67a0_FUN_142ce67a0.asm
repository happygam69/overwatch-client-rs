; 0x142ce67a0..0x142ce82e0 linear .pdata disassembly
0000000142ce67a0  4c8bdc               mov      r11, rsp
0000000142ce67a3  55                   push     rbp
0000000142ce67a4  53                   push     rbx
0000000142ce67a5  498dab68feffff       lea      rbp, [r11 - 0x198]
0000000142ce67ac  4881ec88020000       sub      rsp, 0x288
0000000142ce67b3  488b0586f7dd00       mov      rax, qword ptr [rip + 0xddf786]
0000000142ce67ba  4833c4               xor      rax, rsp
0000000142ce67bd  488985c0000000       mov      qword ptr [rbp + 0xc0], rax
0000000142ce67c4  80b9f402000000       cmp      byte ptr [rcx + 0x2f4], 0
0000000142ce67cb  488bd9               mov      rbx, rcx
0000000142ce67ce  0f84f31a0000         je       0x142ce82c7
0000000142ce67d4  4d896320             mov      qword ptr [r11 + 0x20], r12
0000000142ce67d8  450f294b98           movaps   xmmword ptr [r11 - 0x68], xmm9
0000000142ce67dd  450f295388           movaps   xmmword ptr [r11 - 0x78], xmm10
0000000142ce67e2  450f29a368ffffff     movaps   xmmword ptr [r11 - 0x98], xmm12
0000000142ce67ea  450f29ab58ffffff     movaps   xmmword ptr [r11 - 0xa8], xmm13
0000000142ce67f2  450f29bb38ffffff     movaps   xmmword ptr [r11 - 0xc8], xmm15
0000000142ce67fa  450f2943a8           movaps   xmmword ptr [r11 - 0x58], xmm8
0000000142ce67ff  440f2805f9e12900     movaps   xmm8, xmmword ptr [rip + 0x29e1f9]
0000000142ce6807  450f299b78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm11
0000000142ce680f  84d2                 test     dl, dl
0000000142ce6811  740b                 je       0x142ce681e
0000000142ce6813  450f28d8             movaps   xmm11, xmm8
0000000142ce6817  440f2945d0           movaps   xmmword ptr [rbp - 0x30], xmm8
0000000142ce681c  eb1c                 jmp      0x142ce683a
0000000142ce681e  f3440f1099ec020000   movss    xmm11, dword ptr [rcx + 0x2ec]
0000000142ce6827  f3440f599950030000   mulss    xmm11, dword ptr [rcx + 0x350]
0000000142ce6830  450fc6db00           shufps   xmm11, xmm11, 0
0000000142ce6835  440f295dd0           movaps   xmmword ptr [rbp - 0x30], xmm11
0000000142ce683a  4889b424a8020000     mov      qword ptr [rsp + 0x2a8], rsi
0000000142ce6842  4533e4               xor      r12d, r12d
0000000142ce6845  450f57e4             xorps    xmm12, xmm12
0000000142ce6849  4889bc24b0020000     mov      qword ptr [rsp + 0x2b0], rdi
0000000142ce6851  4c89ac2480020000     mov      qword ptr [rsp + 0x280], r13
0000000142ce6859  4c89b42478020000     mov      qword ptr [rsp + 0x278], r14
0000000142ce6861  4c89bc2470020000     mov      qword ptr [rsp + 0x270], r15
0000000142ce6869  0f29b42460020000     movaps   xmmword ptr [rsp + 0x260], xmm6
0000000142ce6871  0f29bc2450020000     movaps   xmmword ptr [rsp + 0x250], xmm7
0000000142ce6879  440f29b424e0010000   movaps   xmmword ptr [rsp + 0x1e0], xmm14
0000000142ce6882  4489642424           mov      dword ptr [rsp + 0x24], r12d
0000000142ce6887  4439a14c020000       cmp      dword ptr [rcx + 0x24c], r12d
0000000142ce688e  0f8e6e0e0000         jle      0x142ce7702
0000000142ce6894  418bcc               mov      ecx, r12d
0000000142ce6897  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142ce689c  0f1f4000             nop      dword ptr [rax]
0000000142ce68a0  0f281df95f9000       movaps   xmm3, xmmword ptr [rip + 0x905ff9]
0000000142ce68a7  418bd4               mov      edx, r12d
0000000142ce68aa  4c8b8340020000       mov      r8, qword ptr [rbx + 0x240]
0000000142ce68b1  498bfc               mov      rdi, r12
0000000142ce68b4  4c03c1               add      r8, rcx
0000000142ce68b7  c744242001000000     mov      dword ptr [rsp + 0x20], 1
0000000142ce68bf  410f106060           movups   xmm4, xmmword ptr [r8 + 0x60]
0000000142ce68c4  410f10b080010000     movups   xmm6, xmmword ptr [r8 + 0x180]
0000000142ce68cc  410f104870           movups   xmm1, xmmword ptr [r8 + 0x70]
0000000142ce68d1  0f28fe               movaps   xmm7, xmm6
0000000142ce68d4  410f598860010000     mulps    xmm1, xmmword ptr [r8 + 0x160]
0000000142ce68dc  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce68e0  0f28e9               movaps   xmm5, xmm1
0000000142ce68e3  0f28c1               movaps   xmm0, xmm1
0000000142ce68e6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce68ea  0fc6e900             shufps   xmm5, xmm1, 0
0000000142ce68ee  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce68f2  0f28d5               movaps   xmm2, xmm5
0000000142ce68f5  0f5fd0               maxps    xmm2, xmm0
0000000142ce68f8  0f28c6               movaps   xmm0, xmm6
0000000142ce68fb  0f5fd1               maxps    xmm2, xmm1
0000000142ce68fe  0fc6c655             shufps   xmm0, xmm6, 0x55
0000000142ce6902  0f28cb               movaps   xmm1, xmm3
0000000142ce6905  0f59c2               mulps    xmm0, xmm2
0000000142ce6908  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce690c  0f59cc               mulps    xmm1, xmm4
0000000142ce690f  0f59fa               mulps    xmm7, xmm2
0000000142ce6912  0f28d4               movaps   xmm2, xmm4
0000000142ce6915  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce6919  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce691d  0f59f5               mulps    xmm6, xmm5
0000000142ce6920  0f5ff8               maxps    xmm7, xmm0
0000000142ce6923  0f28c2               movaps   xmm0, xmm2
0000000142ce6926  0f583d83679000       addps    xmm7, xmmword ptr [rip + 0x906783]
0000000142ce692d  0f59c3               mulps    xmm0, xmm3
0000000142ce6930  0f5cc8               subps    xmm1, xmm0
0000000142ce6933  0f28c4               movaps   xmm0, xmm4
0000000142ce6936  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce693a  0f59c3               mulps    xmm0, xmm3
0000000142ce693d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce6941  0f58c1               addps    xmm0, xmm1
0000000142ce6944  0f28c8               movaps   xmm1, xmm0
0000000142ce6947  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce694b  0f59c2               mulps    xmm0, xmm2
0000000142ce694e  0f59cc               mulps    xmm1, xmm4
0000000142ce6951  0f5cc8               subps    xmm1, xmm0
0000000142ce6954  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce6958  0f58c9               addps    xmm1, xmm1
0000000142ce695b  0f58cb               addps    xmm1, xmm3
0000000142ce695e  0f59f1               mulps    xmm6, xmm1
0000000142ce6961  410f104850           movups   xmm1, xmmword ptr [r8 + 0x50]
0000000142ce6966  0f28d1               movaps   xmm2, xmm1
0000000142ce6969  0f5cd6               subps    xmm2, xmm6
0000000142ce696c  0f58ce               addps    xmm1, xmm6
0000000142ce696f  0f28c2               movaps   xmm0, xmm2
0000000142ce6972  0f5fd1               maxps    xmm2, xmm1
0000000142ce6975  0f5dc1               minps    xmm0, xmm1
0000000142ce6978  0f58d7               addps    xmm2, xmm7
0000000142ce697b  0f5cc7               subps    xmm0, xmm7
0000000142ce697e  410f118040010000     movups   xmmword ptr [r8 + 0x140], xmm0
0000000142ce6986  410f119050010000     movups   xmmword ptr [r8 + 0x150], xmm2
0000000142ce698e  410f109040010000     movups   xmm2, xmmword ptr [r8 + 0x140]
0000000142ce6996  4c0fbf93ea000000     movsx    r10, word ptr [rbx + 0xea]
0000000142ce699e  0fbf8be4000000       movsx    ecx, word ptr [rbx + 0xe4]
0000000142ce69a5  440f280553e02900     movaps   xmm8, xmmword ptr [rip + 0x29e053]
0000000142ce69ad  0f2955e0             movaps   xmmword ptr [rbp - 0x20], xmm2
0000000142ce69b1  410f109850010000     movups   xmm3, xmmword ptr [r8 + 0x150]
0000000142ce69b9  0f295df0             movaps   xmmword ptr [rbp - 0x10], xmm3
0000000142ce69bd  443bd1               cmp      r10d, ecx
0000000142ce69c0  0f8d150d0000         jge      0x142ce76db
0000000142ce69c6  448b8da0000000       mov      r9d, dword ptr [rbp + 0xa0]
0000000142ce69cd  4f8d3c12             lea      r15, [r10 + r10]
0000000142ce69d1  4d8bf2               mov      r14, r10
0000000142ce69d4  4c897c2428           mov      qword ptr [rsp + 0x28], r15
0000000142ce69d9  49c1e604             shl      r14, 4
0000000142ce69dd  4e8d2c9500000000     lea      r13, [r10*4]
0000000142ce69e5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142ce69f0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce69f4  0fb7f1               movzx    esi, cx
0000000142ce69f7  460f2e2428           ucomiss  xmm12, dword ptr [rax + r13]
0000000142ce69fc  0f84650c0000         je       0x142ce7667
0000000142ce6a02  4c8b9b10010000       mov      r11, qword ptr [rbx + 0x110]
0000000142ce6a09  0f28c3               movaps   xmm0, xmm3
0000000142ce6a0c  430f100c33           movups   xmm1, xmmword ptr [r11 + r14]
0000000142ce6a11  0f5cc1               subps    xmm0, xmm1
0000000142ce6a14  0f5cca               subps    xmm1, xmm2
0000000142ce6a17  0f56c1               orps     xmm0, xmm1
0000000142ce6a1a  0f50c0               movmskps eax, xmm0
0000000142ce6a1d  a807                 test     al, 7
0000000142ce6a1f  0f85420c0000         jne      0x142ce7667
0000000142ce6a25  488b4330             mov      rax, qword ptr [rbx + 0x30]
0000000142ce6a29  460fbf3c38           movsx    r15d, word ptr [rax + r15]
0000000142ce6a2e  443b7c2420           cmp      r15d, dword ptr [rsp + 0x20]
0000000142ce6a33  0f8e2b060000         jle      0x142ce7064
0000000142ce6a39  85d2                 test     edx, edx
0000000142ce6a3b  0f8e08060000         jle      0x142ce7049
0000000142ce6a41  83fa04               cmp      edx, 4
0000000142ce6a44  7d24                 jge      0x142ce6a6a
0000000142ce6a46  b804000000           mov      eax, 4
0000000142ce6a4b  488dbda0000000       lea      rdi, [rbp + 0xa0]
0000000142ce6a52  2bc2                 sub      eax, edx
0000000142ce6a54  4863c8               movsxd   rcx, eax
0000000142ce6a57  4863c2               movsxd   rax, edx
0000000142ce6a5a  488d3c87             lea      rdi, [rdi + rax*4]
0000000142ce6a5e  4963c1               movsxd   rax, r9d
0000000142ce6a61  f3ab                 rep stosd dword ptr [rdi], eax
0000000142ce6a63  448b8da0000000       mov      r9d, dword ptr [rbp + 0xa0]
0000000142ce6a6a  410f108080010000     movups   xmm0, xmmword ptr [r8 + 0x180]
0000000142ce6a72  4863bda4000000       movsxd   rdi, dword ptr [rbp + 0xa4]
0000000142ce6a79  0f28f0               movaps   xmm6, xmm0
0000000142ce6a7c  486395a8000000       movsxd   rdx, dword ptr [rbp + 0xa8]
0000000142ce6a83  4803ff               add      rdi, rdi
0000000142ce6a86  486385ac000000       movsxd   rax, dword ptr [rbp + 0xac]
0000000142ce6a8d  4803d2               add      rdx, rdx
0000000142ce6a90  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142ce6a94  410f10a870010000     movups   xmm5, xmmword ptr [r8 + 0x170]
0000000142ce6a9c  410f1014fb           movups   xmm2, xmmword ptr [r11 + rdi*8]
0000000142ce6aa1  410f10b890010000     movups   xmm7, xmmword ptr [r8 + 0x190]
0000000142ce6aa9  0fc6f0aa             shufps   xmm6, xmm0, 0xaa
0000000142ce6aad  410f108060010000     movups   xmm0, xmmword ptr [r8 + 0x160]
0000000142ce6ab5  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142ce6ab9  0f28c2               movaps   xmm0, xmm2
0000000142ce6abc  4d63c9               movsxd   r9, r9d
0000000142ce6abf  4d03c9               add      r9, r9
0000000142ce6ac2  48c1e004             shl      rax, 4
0000000142ce6ac6  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142ce6acb  470f1014cb           movups   xmm10, xmmword ptr [r11 + r9*8]
0000000142ce6ad0  410f140403           unpcklps xmm0, xmmword ptr [r11 + rax]
0000000142ce6ad5  450f28f2             movaps   xmm14, xmm10
0000000142ce6ad9  410f151403           unpckhps xmm2, xmmword ptr [r11 + rax]
0000000142ce6ade  450f1434d3           unpcklps xmm14, xmmword ptr [r11 + rdx*8]
0000000142ce6ae3  450f1514d3           unpckhps xmm10, xmmword ptr [r11 + rdx*8]
0000000142ce6ae8  450f28fe             movaps   xmm15, xmm14
0000000142ce6aec  440f14f8             unpcklps xmm15, xmm0
0000000142ce6af0  440f15f0             unpckhps xmm14, xmm0
0000000142ce6af4  440f14d2             unpcklps xmm10, xmm2
0000000142ce6af8  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000142ce6afe  410f109010010000     movups   xmm2, xmmword ptr [r8 + 0x110]
0000000142ce6b06  450f108800010000     movups   xmm9, xmmword ptr [r8 + 0x100]
0000000142ce6b0e  0f28c2               movaps   xmm0, xmm2
0000000142ce6b11  410f109820010000     movups   xmm3, xmmword ptr [r8 + 0x120]
0000000142ce6b19  450f28e9             movaps   xmm13, xmm9
0000000142ce6b1d  410f10a030010000     movups   xmm4, xmmword ptr [r8 + 0x130]
0000000142ce6b25  450f28e1             movaps   xmm12, xmm9
0000000142ce6b29  450fc6e900           shufps   xmm13, xmm9, 0
0000000142ce6b2e  0f28cb               movaps   xmm1, xmm3
0000000142ce6b31  450fc6e155           shufps   xmm12, xmm9, 0x55
0000000142ce6b36  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce6b3a  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce6b3e  410f59c6             mulps    xmm0, xmm14
0000000142ce6b42  410f59ca             mulps    xmm1, xmm10
0000000142ce6b46  450fc6c9aa           shufps   xmm9, xmm9, 0xaa
0000000142ce6b4b  450f59ef             mulps    xmm13, xmm15
0000000142ce6b4f  450f59e7             mulps    xmm12, xmm15
0000000142ce6b53  450f59cf             mulps    xmm9, xmm15
0000000142ce6b57  440f58e8             addps    xmm13, xmm0
0000000142ce6b5b  440f297da0           movaps   xmmword ptr [rbp - 0x60], xmm15
0000000142ce6b60  0f28c4               movaps   xmm0, xmm4
0000000142ce6b63  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce6b67  440f58e9             addps    xmm13, xmm1
0000000142ce6b6b  0f28cd               movaps   xmm1, xmm5
0000000142ce6b6e  0fc6cd00             shufps   xmm1, xmm5, 0
0000000142ce6b72  440f58e8             addps    xmm13, xmm0
0000000142ce6b76  0f28c2               movaps   xmm0, xmm2
0000000142ce6b79  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce6b7d  410f59c6             mulps    xmm0, xmm14
0000000142ce6b81  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce6b85  440f59e9             mulps    xmm13, xmm1
0000000142ce6b89  0f28cb               movaps   xmm1, xmm3
0000000142ce6b8c  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce6b90  440f58e0             addps    xmm12, xmm0
0000000142ce6b94  410f59ca             mulps    xmm1, xmm10
0000000142ce6b98  0f28c4               movaps   xmm0, xmm4
0000000142ce6b9b  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce6b9f  410f59d6             mulps    xmm2, xmm14
0000000142ce6ba3  440f58e1             addps    xmm12, xmm1
0000000142ce6ba7  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce6bab  0f28cd               movaps   xmm1, xmm5
0000000142ce6bae  410f59da             mulps    xmm3, xmm10
0000000142ce6bb2  440f58ca             addps    xmm9, xmm2
0000000142ce6bb6  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ce6bba  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce6bbe  440f58e0             addps    xmm12, xmm0
0000000142ce6bc2  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce6bc6  440f58cb             addps    xmm9, xmm3
0000000142ce6bca  440f59e1             mulps    xmm12, xmm1
0000000142ce6bce  440f58cc             addps    xmm9, xmm4
0000000142ce6bd2  440f59cd             mulps    xmm9, xmm5
0000000142ce6bd6  660f6f15c2ab2900     movdqa   xmm2, xmmword ptr [rip + 0x29abc2]
0000000142ce6bde  410f28d9             movaps   xmm3, xmm9
0000000142ce6be2  0f57d6               xorps    xmm2, xmm6
0000000142ce6be5  410f59d9             mulps    xmm3, xmm9
0000000142ce6be9  0fb7ce               movzx    ecx, si
0000000142ce6bec  410f28c4             movaps   xmm0, xmm12
0000000142ce6bf0  410f59c4             mulps    xmm0, xmm12
0000000142ce6bf4  0f58d8               addps    xmm3, xmm0
0000000142ce6bf7  0f28c3               movaps   xmm0, xmm3
0000000142ce6bfa  0f58059f649000       addps    xmm0, xmmword ptr [rip + 0x90649f]
0000000142ce6c01  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce6c04  0f28c7               movaps   xmm0, xmm7
0000000142ce6c07  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142ce6c0b  0f59cb               mulps    xmm1, xmm3
0000000142ce6c0e  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce6c12  0f59c8               mulps    xmm1, xmm0
0000000142ce6c15  410f58cd             addps    xmm1, xmm13
0000000142ce6c19  0f5dce               minps    xmm1, xmm6
0000000142ce6c1c  0f5fd1               maxps    xmm2, xmm1
0000000142ce6c1f  410f28cd             movaps   xmm1, xmm13
0000000142ce6c23  0f5cca               subps    xmm1, xmm2
0000000142ce6c26  0f58f2               addps    xmm6, xmm2
0000000142ce6c29  410f109080010000     movups   xmm2, xmmword ptr [r8 + 0x180]
0000000142ce6c31  0f28c1               movaps   xmm0, xmm1
0000000142ce6c34  0f59c1               mulps    xmm0, xmm1
0000000142ce6c37  0f59fe               mulps    xmm7, xmm6
0000000142ce6c3a  0f58c3               addps    xmm0, xmm3
0000000142ce6c3d  0f58055c649000       addps    xmm0, xmmword ptr [rip + 0x90645c]
0000000142ce6c44  0f52d8               rsqrtps  xmm3, xmm0
0000000142ce6c47  0f28c2               movaps   xmm0, xmm2
0000000142ce6c4a  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce6c4e  0f58f8               addps    xmm7, xmm0
0000000142ce6c51  0f28e3               movaps   xmm4, xmm3
0000000142ce6c54  0f59e1               mulps    xmm4, xmm1
0000000142ce6c57  0f28eb               movaps   xmm5, xmm3
0000000142ce6c5a  410f59ec             mulps    xmm5, xmm12
0000000142ce6c5e  410f59d9             mulps    xmm3, xmm9
0000000142ce6c62  0f28c4               movaps   xmm0, xmm4
0000000142ce6c65  0f59c1               mulps    xmm0, xmm1
0000000142ce6c68  0f28d5               movaps   xmm2, xmm5
0000000142ce6c6b  410f59d4             mulps    xmm2, xmm12
0000000142ce6c6f  0f28cb               movaps   xmm1, xmm3
0000000142ce6c72  410f59c9             mulps    xmm1, xmm9
0000000142ce6c76  0f58d0               addps    xmm2, xmm0
0000000142ce6c79  410f28c0             movaps   xmm0, xmm8
0000000142ce6c7d  0f58d1               addps    xmm2, xmm1
0000000142ce6c80  0f5cd7               subps    xmm2, xmm7
0000000142ce6c83  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce6c87  0f50c0               movmskps eax, xmm0
0000000142ce6c8a  83f80f               cmp      eax, 0xf
0000000142ce6c8d  0f84b6030000         je       0x142ce7049
0000000142ce6c93  410f10b0c0000000     movups   xmm6, xmmword ptr [r8 + 0xc0]
0000000142ce6c9b  450f109080000000     movups   xmm10, xmmword ptr [r8 + 0x80]
0000000142ce6ca3  0f28fe               movaps   xmm7, xmm6
0000000142ce6ca6  410f5dd0             minps    xmm2, xmm8
0000000142ce6caa  450f108090000000     movups   xmm8, xmmword ptr [r8 + 0x90]
0000000142ce6cb2  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce6cb6  0f28c2               movaps   xmm0, xmm2
0000000142ce6cb9  0f59c4               mulps    xmm0, xmm4
0000000142ce6cbc  0f2865c0             movaps   xmm4, xmmword ptr [rbp - 0x40]
0000000142ce6cc0  0f28cc               movaps   xmm1, xmm4
0000000142ce6cc3  0fc6cc00             shufps   xmm1, xmm4, 0
0000000142ce6cc7  440f5ce8             subps    xmm13, xmm0
0000000142ce6ccb  0f28c2               movaps   xmm0, xmm2
0000000142ce6cce  0f59c5               mulps    xmm0, xmm5
0000000142ce6cd1  0f28ee               movaps   xmm5, xmm6
0000000142ce6cd4  0f59d3               mulps    xmm2, xmm3
0000000142ce6cd7  410f1098e0000000     movups   xmm3, xmmword ptr [r8 + 0xe0]
0000000142ce6cdf  440f59e9             mulps    xmm13, xmm1
0000000142ce6ce3  440f5ce0             subps    xmm12, xmm0
0000000142ce6ce7  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142ce6ceb  440f5cca             subps    xmm9, xmm2
0000000142ce6cef  410f1090d0000000     movups   xmm2, xmmword ptr [r8 + 0xd0]
0000000142ce6cf7  0f28cc               movaps   xmm1, xmm4
0000000142ce6cfa  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142ce6cfe  0f28c2               movaps   xmm0, xmm2
0000000142ce6d01  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce6d05  440f59e1             mulps    xmm12, xmm1
0000000142ce6d09  0f28cb               movaps   xmm1, xmm3
0000000142ce6d0c  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce6d10  410f59fd             mulps    xmm7, xmm13
0000000142ce6d14  410f59c4             mulps    xmm0, xmm12
0000000142ce6d18  410f59ed             mulps    xmm5, xmm13
0000000142ce6d1c  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce6d20  0f58f8               addps    xmm7, xmm0
0000000142ce6d23  410f59f5             mulps    xmm6, xmm13
0000000142ce6d27  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce6d2b  440f59cc             mulps    xmm9, xmm4
0000000142ce6d2f  410f10a0f0000000     movups   xmm4, xmmword ptr [r8 + 0xf0]
0000000142ce6d37  0f28c4               movaps   xmm0, xmm4
0000000142ce6d3a  440f296c2440         movaps   xmmword ptr [rsp + 0x40], xmm13
0000000142ce6d40  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce6d44  410f59c9             mulps    xmm1, xmm9
0000000142ce6d48  440f296580           movaps   xmmword ptr [rbp - 0x80], xmm12
0000000142ce6d4d  440f294d90           movaps   xmmword ptr [rbp - 0x70], xmm9
0000000142ce6d52  0f58f9               addps    xmm7, xmm1
0000000142ce6d55  0f28cb               movaps   xmm1, xmm3
0000000142ce6d58  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce6d5c  410f59c9             mulps    xmm1, xmm9
0000000142ce6d60  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce6d64  0f58f8               addps    xmm7, xmm0
0000000142ce6d67  410f59d9             mulps    xmm3, xmm9
0000000142ce6d6b  0f28c2               movaps   xmm0, xmm2
0000000142ce6d6e  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce6d72  410f59c4             mulps    xmm0, xmm12
0000000142ce6d76  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce6d7a  440f28ff             movaps   xmm15, xmm7
0000000142ce6d7e  440f5c7da0           subps    xmm15, xmmword ptr [rbp - 0x60]
0000000142ce6d83  410f59d4             mulps    xmm2, xmm12
0000000142ce6d87  0f58e8               addps    xmm5, xmm0
0000000142ce6d8a  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
0000000142ce6d8f  0f28c4               movaps   xmm0, xmm4
0000000142ce6d92  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce6d96  0f58f2               addps    xmm6, xmm2
0000000142ce6d99  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce6d9d  0f58e9               addps    xmm5, xmm1
0000000142ce6da0  0f58f3               addps    xmm6, xmm3
0000000142ce6da3  0f58e8               addps    xmm5, xmm0
0000000142ce6da6  410f28c7             movaps   xmm0, xmm15
0000000142ce6daa  410f59c7             mulps    xmm0, xmm15
0000000142ce6dae  0f58f4               addps    xmm6, xmm4
0000000142ce6db1  440f28ed             movaps   xmm13, xmm5
0000000142ce6db5  0f296dc0             movaps   xmmword ptr [rbp - 0x40], xmm5
0000000142ce6db9  450f5cee             subps    xmm13, xmm14
0000000142ce6dbd  440f28f6             movaps   xmm14, xmm6
0000000142ce6dc1  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ce6dc6  440f5c742450         subps    xmm14, xmmword ptr [rsp + 0x50]
0000000142ce6dcc  410f28d5             movaps   xmm2, xmm13
0000000142ce6dd0  410f59d5             mulps    xmm2, xmm13
0000000142ce6dd4  410f28ce             movaps   xmm1, xmm14
0000000142ce6dd8  410f59ce             mulps    xmm1, xmm14
0000000142ce6ddc  0f58d0               addps    xmm2, xmm0
0000000142ce6ddf  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce6de6  0f58d1               addps    xmm2, xmm1
0000000142ce6de9  450fc6908000000000   shufps   xmm10, xmmword ptr [r8 + 0x80], 0
0000000142ce6df2  410f28c0             movaps   xmm0, xmm8
0000000142ce6df6  440f59542440         mulps    xmm10, xmmword ptr [rsp + 0x40]
0000000142ce6dfc  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142ce6e01  420f103cc8           movups   xmm7, xmmword ptr [rax + r9*8]
0000000142ce6e06  0f581593629000       addps    xmm2, xmmword ptr [rip + 0x906293]
0000000142ce6e0d  0f1034f8             movups   xmm6, xmmword ptr [rax + rdi*8]
0000000142ce6e11  0f28df               movaps   xmm3, xmm7
0000000142ce6e14  0f141cd0             unpcklps xmm3, xmmword ptr [rax + rdx*8]
0000000142ce6e18  0f153cd0             unpckhps xmm7, xmmword ptr [rax + rdx*8]
0000000142ce6e1c  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce6e21  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce6e25  440f52da             rsqrtps  xmm11, xmm2
0000000142ce6e29  0f28d6               movaps   xmm2, xmm6
0000000142ce6e2c  0f141408             unpcklps xmm2, xmmword ptr [rax + rcx]
0000000142ce6e30  440f58d0             addps    xmm10, xmm0
0000000142ce6e34  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce6e3c  450f28cb             movaps   xmm9, xmm11
0000000142ce6e40  0f153408             unpckhps xmm6, xmmword ptr [rax + rcx]
0000000142ce6e44  0f28c8               movaps   xmm1, xmm0
0000000142ce6e47  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce6e4b  450f28e3             movaps   xmm12, xmm11
0000000142ce6e4f  0f594d90             mulps    xmm1, xmmword ptr [rbp - 0x70]
0000000142ce6e53  450f59cf             mulps    xmm9, xmm15
0000000142ce6e57  450f59e5             mulps    xmm12, xmm13
0000000142ce6e5b  440f58d1             addps    xmm10, xmm1
0000000142ce6e5f  450f59de             mulps    xmm11, xmm14
0000000142ce6e63  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce6e6b  0f28c1               movaps   xmm0, xmm1
0000000142ce6e6e  0f14fe               unpcklps xmm7, xmm6
0000000142ce6e71  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce6e75  0f28cb               movaps   xmm1, xmm3
0000000142ce6e78  440f58d0             addps    xmm10, xmm0
0000000142ce6e7c  0f14ca               unpcklps xmm1, xmm2
0000000142ce6e7f  410f108080000000     movups   xmm0, xmmword ptr [r8 + 0x80]
0000000142ce6e87  440f28c0             movaps   xmm8, xmm0
0000000142ce6e8b  0f15da               unpckhps xmm3, xmm2
0000000142ce6e8e  440fc6c055           shufps   xmm8, xmm0, 0x55
0000000142ce6e93  410f28d4             movaps   xmm2, xmm12
0000000142ce6e97  440f59442440         mulps    xmm8, xmmword ptr [rsp + 0x40]
0000000142ce6e9d  440f5cd1             subps    xmm10, xmm1
0000000142ce6ea1  410f108890000000     movups   xmm1, xmmword ptr [r8 + 0x90]
0000000142ce6ea9  0f28c1               movaps   xmm0, xmm1
0000000142ce6eac  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce6eb0  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce6eb4  440f58c0             addps    xmm8, xmm0
0000000142ce6eb8  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce6ec0  0f28c8               movaps   xmm1, xmm0
0000000142ce6ec3  0fc6c855             shufps   xmm1, xmm0, 0x55
0000000142ce6ec7  0f594d90             mulps    xmm1, xmmword ptr [rbp - 0x70]
0000000142ce6ecb  440f58c1             addps    xmm8, xmm1
0000000142ce6ecf  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce6ed7  0f28c1               movaps   xmm0, xmm1
0000000142ce6eda  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce6ede  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce6ee2  440f58c0             addps    xmm8, xmm0
0000000142ce6ee6  410f108090000000     movups   xmm0, xmmword ptr [r8 + 0x90]
0000000142ce6eee  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce6ef2  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce6ef6  440f5cc3             subps    xmm8, xmm3
0000000142ce6efa  410f109880000000     movups   xmm3, xmmword ptr [r8 + 0x80]
0000000142ce6f02  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce6f06  0f595c2440           mulps    xmm3, xmmword ptr [rsp + 0x40]
0000000142ce6f0b  410f59d0             mulps    xmm2, xmm8
0000000142ce6f0f  0f58d8               addps    xmm3, xmm0
0000000142ce6f12  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce6f1a  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce6f1e  0f594590             mulps    xmm0, xmmword ptr [rbp - 0x70]
0000000142ce6f22  0f58d8               addps    xmm3, xmm0
0000000142ce6f25  410f28c1             movaps   xmm0, xmm9
0000000142ce6f29  410f59c2             mulps    xmm0, xmm10
0000000142ce6f2d  0f58d9               addps    xmm3, xmm1
0000000142ce6f30  410f28cb             movaps   xmm1, xmm11
0000000142ce6f34  0f58d0               addps    xmm2, xmm0
0000000142ce6f37  0f5cdf               subps    xmm3, xmm7
0000000142ce6f3a  0f59cb               mulps    xmm1, xmm3
0000000142ce6f3d  0f58d1               addps    xmm2, xmm1
0000000142ce6f40  0f28c2               movaps   xmm0, xmm2
0000000142ce6f43  410f59c1             mulps    xmm0, xmm9
0000000142ce6f47  0f28642470           movaps   xmm4, xmmword ptr [rsp + 0x70]
0000000142ce6f4c  440f5cd0             subps    xmm10, xmm0
0000000142ce6f50  0f28c2               movaps   xmm0, xmm2
0000000142ce6f53  450f59cf             mulps    xmm9, xmm15
0000000142ce6f57  410f59c4             mulps    xmm0, xmm12
0000000142ce6f5b  410f59d3             mulps    xmm2, xmm11
0000000142ce6f5f  450f59e5             mulps    xmm12, xmm13
0000000142ce6f63  440f5cc0             subps    xmm8, xmm0
0000000142ce6f67  450f59de             mulps    xmm11, xmm14
0000000142ce6f6b  0f5cda               subps    xmm3, xmm2
0000000142ce6f6e  410f28c2             movaps   xmm0, xmm10
0000000142ce6f72  410f59c2             mulps    xmm0, xmm10
0000000142ce6f76  450f58e1             addps    xmm12, xmm9
0000000142ce6f7a  410f28d0             movaps   xmm2, xmm8
0000000142ce6f7e  410f59d0             mulps    xmm2, xmm8
0000000142ce6f82  0f28cb               movaps   xmm1, xmm3
0000000142ce6f85  0f295c2450           movaps   xmmword ptr [rsp + 0x50], xmm3
0000000142ce6f8a  0f59cb               mulps    xmm1, xmm3
0000000142ce6f8d  450f58e3             addps    xmm12, xmm11
0000000142ce6f91  440f285dd0           movaps   xmm11, xmmword ptr [rbp - 0x30]
0000000142ce6f96  0f58d0               addps    xmm2, xmm0
0000000142ce6f99  0f28dd               movaps   xmm3, xmm5
0000000142ce6f9c  0f286c2460           movaps   xmm5, xmmword ptr [rsp + 0x60]
0000000142ce6fa1  0f58d1               addps    xmm2, xmm1
0000000142ce6fa4  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000142ce6fa8  0fc6c9ff             shufps   xmm1, xmm1, 0xff
0000000142ce6fac  410f59cb             mulps    xmm1, xmm11
0000000142ce6fb0  0f5815e9609000       addps    xmm2, xmmword ptr [rip + 0x9060e9]
0000000142ce6fb7  440f59e1             mulps    xmm12, xmm1
0000000142ce6fbb  0f284c2450           movaps   xmm1, xmmword ptr [rsp + 0x50]
0000000142ce6fc0  0f52c2               rsqrtps  xmm0, xmm2
0000000142ce6fc3  410f59c4             mulps    xmm0, xmm12
0000000142ce6fc7  0f5d05523d3800       minps    xmm0, xmmword ptr [rip + 0x383d52]
0000000142ce6fce  0f59c8               mulps    xmm1, xmm0
0000000142ce6fd1  440f59c0             mulps    xmm8, xmm0
0000000142ce6fd5  440f59d0             mulps    xmm10, xmm0
0000000142ce6fd9  0f5ce1               subps    xmm4, xmm1
0000000142ce6fdc  410f5cd8             subps    xmm3, xmm8
0000000142ce6fe0  410f5cea             subps    xmm5, xmm10
0000000142ce6fe4  0f28cc               movaps   xmm1, xmm4
0000000142ce6fe7  0f152512da2900       unpckhps xmm4, xmmword ptr [rip + 0x29da12]
0000000142ce6fee  0f140d0bda2900       unpcklps xmm1, xmmword ptr [rip + 0x29da0b]
0000000142ce6ff5  0f28d5               movaps   xmm2, xmm5
0000000142ce6ff8  0f15eb               unpckhps xmm5, xmm3
0000000142ce6ffb  0f14d3               unpcklps xmm2, xmm3
0000000142ce6ffe  0f28c2               movaps   xmm0, xmm2
0000000142ce7001  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ce7005  0fc6c144             shufps   xmm0, xmm1, 0x44
0000000142ce7009  430f1104cb           movups   xmmword ptr [r11 + r9*8], xmm0
0000000142ce700e  0f28c5               movaps   xmm0, xmm5
0000000142ce7011  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce7018  0fc6c444             shufps   xmm0, xmm4, 0x44
0000000142ce701c  0fc6ecee             shufps   xmm5, xmm4, 0xee
0000000142ce7020  0f1114f8             movups   xmmword ptr [rax + rdi*8], xmm2
0000000142ce7024  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce702b  0f1104d0             movups   xmmword ptr [rax + rdx*8], xmm0
0000000142ce702f  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce7036  0f112c01             movups   xmmword ptr [rcx + rax], xmm5
0000000142ce703a  0fb78be4000000       movzx    ecx, word ptr [rbx + 0xe4]
0000000142ce7041  440f2805b7d92900     movaps   xmm8, xmmword ptr [rip + 0x29d9b7]
0000000142ce7049  ba01000000           mov      edx, 1
0000000142ce704e  44897c2420           mov      dword ptr [rsp + 0x20], r15d
0000000142ce7053  8bfa                 mov      edi, edx
0000000142ce7055  448995a0000000       mov      dword ptr [rbp + 0xa0], r10d
0000000142ce705c  458bca               mov      r9d, r10d
0000000142ce705f  e903060000           jmp      0x142ce7667
0000000142ce7064  448994bda0000000     mov      dword ptr [rbp + rdi*4 + 0xa0], r10d
0000000142ce706c  ffc2                 inc      edx
0000000142ce706e  48ffc7               inc      rdi
0000000142ce7071  83fa04               cmp      edx, 4
0000000142ce7074  0f85e6050000         jne      0x142ce7660
0000000142ce707a  410f10a870010000     movups   xmm5, xmmword ptr [r8 + 0x170]
0000000142ce7082  410f108080010000     movups   xmm0, xmmword ptr [r8 + 0x180]
0000000142ce708a  410f10b890010000     movups   xmm7, xmmword ptr [r8 + 0x190]
0000000142ce7092  0f28f0               movaps   xmm6, xmm0
0000000142ce7095  4c638da0000000       movsxd   r9, dword ptr [rbp + 0xa0]
0000000142ce709c  4863bda4000000       movsxd   rdi, dword ptr [rbp + 0xa4]
0000000142ce70a3  4d8bf9               mov      r15, r9
0000000142ce70a6  486395a8000000       movsxd   rdx, dword ptr [rbp + 0xa8]
0000000142ce70ad  4d03ff               add      r15, r15
0000000142ce70b0  486385ac000000       movsxd   rax, dword ptr [rbp + 0xac]
0000000142ce70b7  4803d2               add      rdx, rdx
0000000142ce70ba  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142ce70be  4803ff               add      rdi, rdi
0000000142ce70c1  0fc6f0aa             shufps   xmm6, xmm0, 0xaa
0000000142ce70c5  410f108060010000     movups   xmm0, xmmword ptr [r8 + 0x160]
0000000142ce70cd  470f100cfb           movups   xmm9, xmmword ptr [r11 + r15*8]
0000000142ce70d2  410f1014fb           movups   xmm2, xmmword ptr [r11 + rdi*8]
0000000142ce70d7  450f28f1             movaps   xmm14, xmm9
0000000142ce70db  450f1434d3           unpcklps xmm14, xmmword ptr [r11 + rdx*8]
0000000142ce70e0  450f150cd3           unpckhps xmm9, xmmword ptr [r11 + rdx*8]
0000000142ce70e5  450f28fe             movaps   xmm15, xmm14
0000000142ce70e9  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142ce70ee  0f28c2               movaps   xmm0, xmm2
0000000142ce70f1  48c1e004             shl      rax, 4
0000000142ce70f5  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142ce70fa  410f140403           unpcklps xmm0, xmmword ptr [r11 + rax]
0000000142ce70ff  410f151403           unpckhps xmm2, xmmword ptr [r11 + rax]
0000000142ce7104  440f14f8             unpcklps xmm15, xmm0
0000000142ce7108  440f15f0             unpckhps xmm14, xmm0
0000000142ce710c  440f14ca             unpcklps xmm9, xmm2
0000000142ce7110  440f297c2460         movaps   xmmword ptr [rsp + 0x60], xmm15
0000000142ce7116  440f294db0           movaps   xmmword ptr [rbp - 0x50], xmm9
0000000142ce711b  410f109010010000     movups   xmm2, xmmword ptr [r8 + 0x110]
0000000142ce7123  450f109000010000     movups   xmm10, xmmword ptr [r8 + 0x100]
0000000142ce712b  0f28c2               movaps   xmm0, xmm2
0000000142ce712e  410f109820010000     movups   xmm3, xmmword ptr [r8 + 0x120]
0000000142ce7136  450f28ea             movaps   xmm13, xmm10
0000000142ce713a  410f10a030010000     movups   xmm4, xmmword ptr [r8 + 0x130]
0000000142ce7142  450f28e2             movaps   xmm12, xmm10
0000000142ce7146  450fc6ea00           shufps   xmm13, xmm10, 0
0000000142ce714b  0f28cb               movaps   xmm1, xmm3
0000000142ce714e  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce7152  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce7156  450fc6e255           shufps   xmm12, xmm10, 0x55
0000000142ce715b  410f59c6             mulps    xmm0, xmm14
0000000142ce715f  410f59c9             mulps    xmm1, xmm9
0000000142ce7163  450f59ef             mulps    xmm13, xmm15
0000000142ce7167  450f59e7             mulps    xmm12, xmm15
0000000142ce716b  450fc6d2aa           shufps   xmm10, xmm10, 0xaa
0000000142ce7170  440f58e8             addps    xmm13, xmm0
0000000142ce7174  450f59d7             mulps    xmm10, xmm15
0000000142ce7178  0f28c4               movaps   xmm0, xmm4
0000000142ce717b  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce717f  440f58e9             addps    xmm13, xmm1
0000000142ce7183  0f28cd               movaps   xmm1, xmm5
0000000142ce7186  0fc6cd00             shufps   xmm1, xmm5, 0
0000000142ce718a  440f58e8             addps    xmm13, xmm0
0000000142ce718e  0f28c2               movaps   xmm0, xmm2
0000000142ce7191  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce7195  410f59c6             mulps    xmm0, xmm14
0000000142ce7199  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce719d  440f59e9             mulps    xmm13, xmm1
0000000142ce71a1  0f28cb               movaps   xmm1, xmm3
0000000142ce71a4  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce71a8  440f58e0             addps    xmm12, xmm0
0000000142ce71ac  410f59c9             mulps    xmm1, xmm9
0000000142ce71b0  0f28c4               movaps   xmm0, xmm4
0000000142ce71b3  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce71b7  410f59d6             mulps    xmm2, xmm14
0000000142ce71bb  440f58e1             addps    xmm12, xmm1
0000000142ce71bf  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce71c3  0f28cd               movaps   xmm1, xmm5
0000000142ce71c6  410f59d9             mulps    xmm3, xmm9
0000000142ce71ca  440f58d2             addps    xmm10, xmm2
0000000142ce71ce  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000142ce71d2  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce71d6  440f58e0             addps    xmm12, xmm0
0000000142ce71da  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000142ce71de  440f58d3             addps    xmm10, xmm3
0000000142ce71e2  440f59e1             mulps    xmm12, xmm1
0000000142ce71e6  440f58d4             addps    xmm10, xmm4
0000000142ce71ea  660f6f15aea52900     movdqa   xmm2, xmmword ptr [rip + 0x29a5ae]
0000000142ce71f2  410f28c4             movaps   xmm0, xmm12
0000000142ce71f6  410f59c4             mulps    xmm0, xmm12
0000000142ce71fa  0f57d6               xorps    xmm2, xmm6
0000000142ce71fd  440f59d5             mulps    xmm10, xmm5
0000000142ce7201  410f28e5             movaps   xmm4, xmm13
0000000142ce7205  410f28ec             movaps   xmm5, xmm12
0000000142ce7209  410f28da             movaps   xmm3, xmm10
0000000142ce720d  450f28ca             movaps   xmm9, xmm10
0000000142ce7211  410f59da             mulps    xmm3, xmm10
0000000142ce7215  0f58d8               addps    xmm3, xmm0
0000000142ce7218  0f28c3               movaps   xmm0, xmm3
0000000142ce721b  0f58057e5e9000       addps    xmm0, xmmword ptr [rip + 0x905e7e]
0000000142ce7222  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce7225  0f28c7               movaps   xmm0, xmm7
0000000142ce7228  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142ce722c  0f59cb               mulps    xmm1, xmm3
0000000142ce722f  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce7233  0f59c8               mulps    xmm1, xmm0
0000000142ce7236  410f58cd             addps    xmm1, xmm13
0000000142ce723a  0f5dce               minps    xmm1, xmm6
0000000142ce723d  0f5fd1               maxps    xmm2, xmm1
0000000142ce7240  0f5ce2               subps    xmm4, xmm2
0000000142ce7243  0f58f2               addps    xmm6, xmm2
0000000142ce7246  410f28d4             movaps   xmm2, xmm12
0000000142ce724a  0f28c4               movaps   xmm0, xmm4
0000000142ce724d  0f59c4               mulps    xmm0, xmm4
0000000142ce7250  0f59fe               mulps    xmm7, xmm6
0000000142ce7253  0f58c3               addps    xmm0, xmm3
0000000142ce7256  0f5805435e9000       addps    xmm0, xmmword ptr [rip + 0x905e43]
0000000142ce725d  0f52c8               rsqrtps  xmm1, xmm0
0000000142ce7260  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142ce7264  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce7268  0f28d9               movaps   xmm3, xmm1
0000000142ce726b  0f58f8               addps    xmm7, xmm0
0000000142ce726e  0f59e9               mulps    xmm5, xmm1
0000000142ce7271  440f59c9             mulps    xmm9, xmm1
0000000142ce7275  410f28ca             movaps   xmm1, xmm10
0000000142ce7279  0f59dc               mulps    xmm3, xmm4
0000000142ce727c  0f59d5               mulps    xmm2, xmm5
0000000142ce727f  410f59c9             mulps    xmm1, xmm9
0000000142ce7283  0f28c3               movaps   xmm0, xmm3
0000000142ce7286  0f59c4               mulps    xmm0, xmm4
0000000142ce7289  0f58d0               addps    xmm2, xmm0
0000000142ce728c  410f28c0             movaps   xmm0, xmm8
0000000142ce7290  0f58d1               addps    xmm2, xmm1
0000000142ce7293  0f5cd7               subps    xmm2, xmm7
0000000142ce7296  0fc2c201             cmpltps  xmm0, xmm2
0000000142ce729a  0f50c0               movmskps eax, xmm0
0000000142ce729d  83f80f               cmp      eax, 0xf
0000000142ce72a0  0f84b2030000         je       0x142ce7658
0000000142ce72a6  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000142ce72ab  410f10b0c0000000     movups   xmm6, xmmword ptr [r8 + 0xc0]
0000000142ce72b3  0f28c1               movaps   xmm0, xmm1
0000000142ce72b6  410f10a0f0000000     movups   xmm4, xmmword ptr [r8 + 0xf0]
0000000142ce72be  0f28fe               movaps   xmm7, xmm6
0000000142ce72c1  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce72c5  410f5dd0             minps    xmm2, xmm8
0000000142ce72c9  450f108090000000     movups   xmm8, xmmword ptr [r8 + 0x90]
0000000142ce72d1  0f59ea               mulps    xmm5, xmm2
0000000142ce72d4  0f59da               mulps    xmm3, xmm2
0000000142ce72d7  440f59ca             mulps    xmm9, xmm2
0000000142ce72db  410f1090d0000000     movups   xmm2, xmmword ptr [r8 + 0xd0]
0000000142ce72e3  440f5ce5             subps    xmm12, xmm5
0000000142ce72e7  0fc6fe00             shufps   xmm7, xmm6, 0
0000000142ce72eb  440f5ceb             subps    xmm13, xmm3
0000000142ce72ef  410f1098e0000000     movups   xmm3, xmmword ptr [r8 + 0xe0]
0000000142ce72f7  0f28ee               movaps   xmm5, xmm6
0000000142ce72fa  0fc6ee55             shufps   xmm5, xmm6, 0x55
0000000142ce72fe  450f5cd1             subps    xmm10, xmm9
0000000142ce7302  450f108880000000     movups   xmm9, xmmword ptr [r8 + 0x80]
0000000142ce730a  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
0000000142ce730e  440f59e8             mulps    xmm13, xmm0
0000000142ce7312  0f28c1               movaps   xmm0, xmm1
0000000142ce7315  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce7319  440f59e0             mulps    xmm12, xmm0
0000000142ce731d  0f28c2               movaps   xmm0, xmm2
0000000142ce7320  0fc6c200             shufps   xmm0, xmm2, 0
0000000142ce7324  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce7328  440f59d1             mulps    xmm10, xmm1
0000000142ce732c  0f28cb               movaps   xmm1, xmm3
0000000142ce732f  410f59c4             mulps    xmm0, xmm12
0000000142ce7333  0fc6cb00             shufps   xmm1, xmm3, 0
0000000142ce7337  410f59ca             mulps    xmm1, xmm10
0000000142ce733b  410f59fd             mulps    xmm7, xmm13
0000000142ce733f  410f59ed             mulps    xmm5, xmm13
0000000142ce7343  410f59f5             mulps    xmm6, xmm13
0000000142ce7347  0f58f8               addps    xmm7, xmm0
0000000142ce734a  440f296d90           movaps   xmmword ptr [rbp - 0x70], xmm13
0000000142ce734f  0f28c4               movaps   xmm0, xmm4
0000000142ce7352  440f296580           movaps   xmmword ptr [rbp - 0x80], xmm12
0000000142ce7357  0fc6c400             shufps   xmm0, xmm4, 0
0000000142ce735b  440f29542440         movaps   xmmword ptr [rsp + 0x40], xmm10
0000000142ce7361  0f58f9               addps    xmm7, xmm1
0000000142ce7364  0f28cb               movaps   xmm1, xmm3
0000000142ce7367  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142ce736b  410f59ca             mulps    xmm1, xmm10
0000000142ce736f  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce7373  0f58f8               addps    xmm7, xmm0
0000000142ce7376  410f59da             mulps    xmm3, xmm10
0000000142ce737a  0f28c2               movaps   xmm0, xmm2
0000000142ce737d  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ce7381  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ce7385  410f59d4             mulps    xmm2, xmm12
0000000142ce7389  440f28ff             movaps   xmm15, xmm7
0000000142ce738d  440f5c7c2460         subps    xmm15, xmmword ptr [rsp + 0x60]
0000000142ce7393  410f59c4             mulps    xmm0, xmm12
0000000142ce7397  0f58f2               addps    xmm6, xmm2
0000000142ce739a  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000142ce739f  0f58e8               addps    xmm5, xmm0
0000000142ce73a2  0f28c4               movaps   xmm0, xmm4
0000000142ce73a5  0fc6c455             shufps   xmm0, xmm4, 0x55
0000000142ce73a9  0f58f3               addps    xmm6, xmm3
0000000142ce73ac  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142ce73b0  0f58e9               addps    xmm5, xmm1
0000000142ce73b3  0f58f4               addps    xmm6, xmm4
0000000142ce73b6  0f58e8               addps    xmm5, xmm0
0000000142ce73b9  410f28c7             movaps   xmm0, xmm15
0000000142ce73bd  410f59c7             mulps    xmm0, xmm15
0000000142ce73c1  0f2975a0             movaps   xmmword ptr [rbp - 0x60], xmm6
0000000142ce73c5  440f28ed             movaps   xmm13, xmm5
0000000142ce73c9  0f296c2470           movaps   xmmword ptr [rsp + 0x70], xmm5
0000000142ce73ce  450f5cee             subps    xmm13, xmm14
0000000142ce73d2  440f28f6             movaps   xmm14, xmm6
0000000142ce73d6  440f5c75b0           subps    xmm14, xmmword ptr [rbp - 0x50]
0000000142ce73db  410f28d5             movaps   xmm2, xmm13
0000000142ce73df  410f59d5             mulps    xmm2, xmm13
0000000142ce73e3  410f28ce             movaps   xmm1, xmm14
0000000142ce73e7  410f59ce             mulps    xmm1, xmm14
0000000142ce73eb  0f58d0               addps    xmm2, xmm0
0000000142ce73ee  0f58d1               addps    xmm2, xmm1
0000000142ce73f1  0f5815a85c9000       addps    xmm2, xmmword ptr [rip + 0x905ca8]
0000000142ce73f8  450fc6888000000000   shufps   xmm9, xmmword ptr [r8 + 0x80], 0
0000000142ce7401  410f28c0             movaps   xmm0, xmm8
0000000142ce7405  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce740c  440f594d90           mulps    xmm9, xmmword ptr [rbp - 0x70]
0000000142ce7411  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142ce7416  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce741b  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce741f  420f103cf8           movups   xmm7, xmmword ptr [rax + r15*8]
0000000142ce7424  0f1034f8             movups   xmm6, xmmword ptr [rax + rdi*8]
0000000142ce7428  0f28df               movaps   xmm3, xmm7
0000000142ce742b  0f141cd0             unpcklps xmm3, xmmword ptr [rax + rdx*8]
0000000142ce742f  0f153cd0             unpckhps xmm7, xmmword ptr [rax + rdx*8]
0000000142ce7433  440f58c8             addps    xmm9, xmm0
0000000142ce7437  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce743f  0f28c8               movaps   xmm1, xmm0
0000000142ce7442  440f52da             rsqrtps  xmm11, xmm2
0000000142ce7446  0fc6c800             shufps   xmm1, xmm0, 0
0000000142ce744a  0f28d6               movaps   xmm2, xmm6
0000000142ce744d  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce7452  450f28d3             movaps   xmm10, xmm11
0000000142ce7456  0f141408             unpcklps xmm2, xmmword ptr [rax + rcx]
0000000142ce745a  450f28e3             movaps   xmm12, xmm11
0000000142ce745e  0f153408             unpckhps xmm6, xmmword ptr [rax + rcx]
0000000142ce7462  450f59d7             mulps    xmm10, xmm15
0000000142ce7466  440f58c9             addps    xmm9, xmm1
0000000142ce746a  450f59e5             mulps    xmm12, xmm13
0000000142ce746e  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce7476  0f28c1               movaps   xmm0, xmm1
0000000142ce7479  0f14fe               unpcklps xmm7, xmm6
0000000142ce747c  0fc6c100             shufps   xmm0, xmm1, 0
0000000142ce7480  0f28cb               movaps   xmm1, xmm3
0000000142ce7483  440f58c8             addps    xmm9, xmm0
0000000142ce7487  0f14ca               unpcklps xmm1, xmm2
0000000142ce748a  410f108080000000     movups   xmm0, xmmword ptr [r8 + 0x80]
0000000142ce7492  440f28c0             movaps   xmm8, xmm0
0000000142ce7496  0f15da               unpckhps xmm3, xmm2
0000000142ce7499  440fc6c055           shufps   xmm8, xmm0, 0x55
0000000142ce749e  440f594590           mulps    xmm8, xmmword ptr [rbp - 0x70]
0000000142ce74a3  440f5cc9             subps    xmm9, xmm1
0000000142ce74a7  450f59de             mulps    xmm11, xmm14
0000000142ce74ab  410f108890000000     movups   xmm1, xmmword ptr [r8 + 0x90]
0000000142ce74b3  0f28c1               movaps   xmm0, xmm1
0000000142ce74b6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce74ba  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce74be  440f58c0             addps    xmm8, xmm0
0000000142ce74c2  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce74ca  0f28c8               movaps   xmm1, xmm0
0000000142ce74cd  0fc6c855             shufps   xmm1, xmm0, 0x55
0000000142ce74d1  0f594c2440           mulps    xmm1, xmmword ptr [rsp + 0x40]
0000000142ce74d6  440f58c1             addps    xmm8, xmm1
0000000142ce74da  410f1088b0000000     movups   xmm1, xmmword ptr [r8 + 0xb0]
0000000142ce74e2  0f28c1               movaps   xmm0, xmm1
0000000142ce74e5  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce74e9  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce74ed  440f58c0             addps    xmm8, xmm0
0000000142ce74f1  410f108090000000     movups   xmm0, xmmword ptr [r8 + 0x90]
0000000142ce74f9  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce74fd  0f594580             mulps    xmm0, xmmword ptr [rbp - 0x80]
0000000142ce7501  440f5cc3             subps    xmm8, xmm3
0000000142ce7505  410f109880000000     movups   xmm3, xmmword ptr [r8 + 0x80]
0000000142ce750d  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142ce7511  0f595d90             mulps    xmm3, xmmword ptr [rbp - 0x70]
0000000142ce7515  410f28d0             movaps   xmm2, xmm8
0000000142ce7519  410f59d4             mulps    xmm2, xmm12
0000000142ce751d  0f58d8               addps    xmm3, xmm0
0000000142ce7520  410f1080a0000000     movups   xmm0, xmmword ptr [r8 + 0xa0]
0000000142ce7528  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000142ce752c  0f59442440           mulps    xmm0, xmmword ptr [rsp + 0x40]
0000000142ce7531  0f58d8               addps    xmm3, xmm0
0000000142ce7534  410f28c1             movaps   xmm0, xmm9
0000000142ce7538  410f59c2             mulps    xmm0, xmm10
0000000142ce753c  0f58d9               addps    xmm3, xmm1
0000000142ce753f  0f58d0               addps    xmm2, xmm0
0000000142ce7542  0f5cdf               subps    xmm3, xmm7
0000000142ce7545  0f28cb               movaps   xmm1, xmm3
0000000142ce7548  410f59cb             mulps    xmm1, xmm11
0000000142ce754c  0f58d1               addps    xmm2, xmm1
0000000142ce754f  0f28c2               movaps   xmm0, xmm2
0000000142ce7552  410f59c2             mulps    xmm0, xmm10
0000000142ce7556  440f5cc8             subps    xmm9, xmm0
0000000142ce755a  0f28c2               movaps   xmm0, xmm2
0000000142ce755d  0f2865a0             movaps   xmm4, xmmword ptr [rbp - 0x60]
0000000142ce7561  410f59c4             mulps    xmm0, xmm12
0000000142ce7565  410f59d3             mulps    xmm2, xmm11
0000000142ce7569  450f59e5             mulps    xmm12, xmm13
0000000142ce756d  440f5cc0             subps    xmm8, xmm0
0000000142ce7571  450f59de             mulps    xmm11, xmm14
0000000142ce7575  0f5cda               subps    xmm3, xmm2
0000000142ce7578  450f59d7             mulps    xmm10, xmm15
0000000142ce757c  410f28c1             movaps   xmm0, xmm9
0000000142ce7580  410f59c1             mulps    xmm0, xmm9
0000000142ce7584  410f28d0             movaps   xmm2, xmm8
0000000142ce7588  410f59d0             mulps    xmm2, xmm8
0000000142ce758c  450f58e2             addps    xmm12, xmm10
0000000142ce7590  0f28cb               movaps   xmm1, xmm3
0000000142ce7593  0f295c2460           movaps   xmmword ptr [rsp + 0x60], xmm3
0000000142ce7598  0f59cb               mulps    xmm1, xmm3
0000000142ce759b  0f28dd               movaps   xmm3, xmm5
0000000142ce759e  0f286c2450           movaps   xmm5, xmmword ptr [rsp + 0x50]
0000000142ce75a3  0f58d0               addps    xmm2, xmm0
0000000142ce75a6  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142ce75aa  450f58e3             addps    xmm12, xmm11
0000000142ce75ae  440f285dd0           movaps   xmm11, xmmword ptr [rbp - 0x30]
0000000142ce75b3  0fc6c0ff             shufps   xmm0, xmm0, 0xff
0000000142ce75b7  410f59c3             mulps    xmm0, xmm11
0000000142ce75bb  0f58d1               addps    xmm2, xmm1
0000000142ce75be  440f59e0             mulps    xmm12, xmm0
0000000142ce75c2  0f5815d75a9000       addps    xmm2, xmmword ptr [rip + 0x905ad7]
0000000142ce75c9  0f52ca               rsqrtps  xmm1, xmm2
0000000142ce75cc  410f59cc             mulps    xmm1, xmm12
0000000142ce75d0  0f5d0d49373800       minps    xmm1, xmmword ptr [rip + 0x383749]
0000000142ce75d7  0f28c1               movaps   xmm0, xmm1
0000000142ce75da  410f59c0             mulps    xmm0, xmm8
0000000142ce75de  0f5cd8               subps    xmm3, xmm0
0000000142ce75e1  0f28c1               movaps   xmm0, xmm1
0000000142ce75e4  0f594c2460           mulps    xmm1, xmmword ptr [rsp + 0x60]
0000000142ce75e9  410f59c1             mulps    xmm0, xmm9
0000000142ce75ed  0f5ce1               subps    xmm4, xmm1
0000000142ce75f0  0f5ce8               subps    xmm5, xmm0
0000000142ce75f3  0f28cc               movaps   xmm1, xmm4
0000000142ce75f6  0f152503d42900       unpckhps xmm4, xmmword ptr [rip + 0x29d403]
0000000142ce75fd  0f140dfcd32900       unpcklps xmm1, xmmword ptr [rip + 0x29d3fc]
0000000142ce7604  0f28d5               movaps   xmm2, xmm5
0000000142ce7607  0f15eb               unpckhps xmm5, xmm3
0000000142ce760a  0f14d3               unpcklps xmm2, xmm3
0000000142ce760d  0f28c2               movaps   xmm0, xmm2
0000000142ce7610  0fc6d1ee             shufps   xmm2, xmm1, 0xee
0000000142ce7614  0fc6c144             shufps   xmm0, xmm1, 0x44
0000000142ce7618  430f1104fb           movups   xmmword ptr [r11 + r15*8], xmm0
0000000142ce761d  0f28c5               movaps   xmm0, xmm5
0000000142ce7620  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce7627  0fc6c444             shufps   xmm0, xmm4, 0x44
0000000142ce762b  0fc6ecee             shufps   xmm5, xmm4, 0xee
0000000142ce762f  0f1114f8             movups   xmmword ptr [rax + rdi*8], xmm2
0000000142ce7633  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce763a  0f1104d0             movups   xmmword ptr [rax + rdx*8], xmm0
0000000142ce763e  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce7645  0f112c01             movups   xmmword ptr [rcx + rax], xmm5
0000000142ce7649  0fb78be4000000       movzx    ecx, word ptr [rbx + 0xe4]
0000000142ce7650  440f2805a8d32900     movaps   xmm8, xmmword ptr [rip + 0x29d3a8]
0000000142ce7658  418bd4               mov      edx, r12d
0000000142ce765b  498bfc               mov      rdi, r12
0000000142ce765e  eb07                 jmp      0x142ce7667
0000000142ce7660  448b8da0000000       mov      r9d, dword ptr [rbp + 0xa0]
0000000142ce7667  488344242802         add      qword ptr [rsp + 0x28], 2
0000000142ce766d  41ffc2               inc      r10d
0000000142ce7670  0f2855e0             movaps   xmm2, xmmword ptr [rbp - 0x20]
0000000142ce7674  4983c504             add      r13, 4
0000000142ce7678  0f285df0             movaps   xmm3, xmmword ptr [rbp - 0x10]
0000000142ce767c  4983c610             add      r14, 0x10
0000000142ce7680  4c8b7c2428           mov      r15, qword ptr [rsp + 0x28]
0000000142ce7685  450f57e4             xorps    xmm12, xmm12
0000000142ce7689  0fbfc1               movsx    eax, cx
0000000142ce768c  443bd0               cmp      r10d, eax
0000000142ce768f  0f8c5bf3ffff         jl       0x142ce69f0
0000000142ce7695  85d2                 test     edx, edx
0000000142ce7697  7e42                 jle      0x142ce76db
0000000142ce7699  83fa04               cmp      edx, 4
0000000142ce769c  7d1d                 jge      0x142ce76bb
0000000142ce769e  b804000000           mov      eax, 4
0000000142ce76a3  488dbda0000000       lea      rdi, [rbp + 0xa0]
0000000142ce76aa  2bc2                 sub      eax, edx
0000000142ce76ac  4863c8               movsxd   rcx, eax
0000000142ce76af  4863c2               movsxd   rax, edx
0000000142ce76b2  488d3c87             lea      rdi, [rdi + rax*4]
0000000142ce76b6  4963c1               movsxd   rax, r9d
0000000142ce76b9  f3ab                 rep stosd dword ptr [rdi], eax
0000000142ce76bb  4c8d4d00             lea      r9, [rbp]
0000000142ce76bf  440f295d00           movaps   xmmword ptr [rbp], xmm11
0000000142ce76c4  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000142ce76cb  488bcb               mov      rcx, rbx
0000000142ce76ce  e81dddffff           call     0x142ce53f0
0000000142ce76d3  440f280525d32900     movaps   xmm8, xmmword ptr [rip + 0x29d325]
0000000142ce76db  8b442424             mov      eax, dword ptr [rsp + 0x24]
0000000142ce76df  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000142ce76e4  ffc0                 inc      eax
0000000142ce76e6  4881c1b0010000       add      rcx, 0x1b0
0000000142ce76ed  89442424             mov      dword ptr [rsp + 0x24], eax
0000000142ce76f1  48894c2438           mov      qword ptr [rsp + 0x38], rcx
0000000142ce76f6  3b834c020000         cmp      eax, dword ptr [rbx + 0x24c]
0000000142ce76fc  0f8c9ef1ffff         jl       0x142ce68a0
0000000142ce7702  f30f108b4c030000     movss    xmm1, dword ptr [rbx + 0x34c]
0000000142ce770a  440f28c9             movaps   xmm9, xmm1
0000000142ce770e  f30f590d3e2e2a00     mulss    xmm1, dword ptr [rip + 0x2a2e3e]
0000000142ce7716  4489642438           mov      dword ptr [rsp + 0x38], r12d
0000000142ce771b  f3440f590dd4982900   mulss    xmm9, dword ptr [rip + 0x2998d4]
0000000142ce7724  440f28d1             movaps   xmm10, xmm1
0000000142ce7728  440f282d80599000     movaps   xmm13, xmmword ptr [rip + 0x905980]
0000000142ce7730  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ce7735  450fc6c900           shufps   xmm9, xmm9, 0
0000000142ce773a  66443ba3fe000000     cmp      r12w, word ptr [rbx + 0xfe]
0000000142ce7742  0f8d97030000         jge      0x142ce7adf
0000000142ce7748  498bcc               mov      rcx, r12
0000000142ce774b  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142ce7750  488bb380010000       mov      rsi, qword ptr [rbx + 0x180]
0000000142ce7757  448bb3f8020000       mov      r14d, dword ptr [rbx + 0x2f8]
0000000142ce775e  4803f1               add      rsi, rcx
0000000142ce7761  4183fe01             cmp      r14d, 1
0000000142ce7765  7506                 jne      0x142ce776d
0000000142ce7767  410f28dd             movaps   xmm3, xmm13
0000000142ce776b  eb35                 jmp      0x142ce77a2
0000000142ce776d  4183fe02             cmp      r14d, 2
0000000142ce7771  7506                 jne      0x142ce7779
0000000142ce7773  410f28d9             movaps   xmm3, xmm9
0000000142ce7777  eb29                 jmp      0x142ce77a2
0000000142ce7779  4183fe03             cmp      r14d, 3
0000000142ce777d  741f                 je       0x142ce779e
0000000142ce777f  448bb6a8010000       mov      r14d, dword ptr [rsi + 0x1a8]
0000000142ce7786  4183fe01             cmp      r14d, 1
0000000142ce778a  7506                 jne      0x142ce7792
0000000142ce778c  410f28dd             movaps   xmm3, xmm13
0000000142ce7790  eb10                 jmp      0x142ce77a2
0000000142ce7792  4183fe02             cmp      r14d, 2
0000000142ce7796  7506                 jne      0x142ce779e
0000000142ce7798  410f28d9             movaps   xmm3, xmm9
0000000142ce779c  eb04                 jmp      0x142ce77a2
0000000142ce779e  410f28da             movaps   xmm3, xmm10
0000000142ce77a2  0f106660             movups   xmm4, xmmword ptr [rsi + 0x60]
0000000142ce77a6  41b901000000         mov      r9d, 1
0000000142ce77ac  0f10be80010000       movups   xmm7, xmmword ptr [rsi + 0x180]
0000000142ce77b3  418bd4               mov      edx, r12d
0000000142ce77b6  0f108e60010000       movups   xmm1, xmmword ptr [rsi + 0x160]
0000000142ce77bd  0f28f7               movaps   xmm6, xmm7
0000000142ce77c0  0f594e70             mulps    xmm1, xmmword ptr [rsi + 0x70]
0000000142ce77c4  498bcc               mov      rcx, r12
0000000142ce77c7  44894c2424           mov      dword ptr [rsp + 0x24], r9d
0000000142ce77cc  0fc6f700             shufps   xmm6, xmm7, 0
0000000142ce77d0  0f28e9               movaps   xmm5, xmm1
0000000142ce77d3  0f28c1               movaps   xmm0, xmm1
0000000142ce77d6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce77da  0fc6e900             shufps   xmm5, xmm1, 0
0000000142ce77de  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ce77e2  0f28d5               movaps   xmm2, xmm5
0000000142ce77e5  0f5fd0               maxps    xmm2, xmm0
0000000142ce77e8  0f28c7               movaps   xmm0, xmm7
0000000142ce77eb  0f5fd1               maxps    xmm2, xmm1
0000000142ce77ee  0fc6c755             shufps   xmm0, xmm7, 0x55
0000000142ce77f2  0f59c2               mulps    xmm0, xmm2
0000000142ce77f5  0f59f2               mulps    xmm6, xmm2
0000000142ce77f8  0f28d4               movaps   xmm2, xmm4
0000000142ce77fb  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
0000000142ce77ff  0fc6d4c9             shufps   xmm2, xmm4, 0xc9
0000000142ce7803  0f59fd               mulps    xmm7, xmm5
0000000142ce7806  0f5ff0               maxps    xmm6, xmm0
0000000142ce7809  0f28c2               movaps   xmm0, xmm2
0000000142ce780c  0f58f3               addps    xmm6, xmm3
0000000142ce780f  0f281d8a509000       movaps   xmm3, xmmword ptr [rip + 0x90508a]
0000000142ce7816  0f59c3               mulps    xmm0, xmm3
0000000142ce7819  0f28cb               movaps   xmm1, xmm3
0000000142ce781c  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce7820  0f59cc               mulps    xmm1, xmm4
0000000142ce7823  0f5cc8               subps    xmm1, xmm0
0000000142ce7826  0f28c4               movaps   xmm0, xmm4
0000000142ce7829  0fc6c4ff             shufps   xmm0, xmm4, 0xff
0000000142ce782d  0f59c3               mulps    xmm0, xmm3
0000000142ce7830  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7834  0f58c1               addps    xmm0, xmm1
0000000142ce7837  0f28c8               movaps   xmm1, xmm0
0000000142ce783a  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce783e  0f59cc               mulps    xmm1, xmm4
0000000142ce7841  0f59c2               mulps    xmm0, xmm2
0000000142ce7844  0f5cc8               subps    xmm1, xmm0
0000000142ce7847  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce784b  0f58c9               addps    xmm1, xmm1
0000000142ce784e  0f58cb               addps    xmm1, xmm3
0000000142ce7851  0f59f9               mulps    xmm7, xmm1
0000000142ce7854  0f104e50             movups   xmm1, xmmword ptr [rsi + 0x50]
0000000142ce7858  0f5ccf               subps    xmm1, xmm7
0000000142ce785b  0f587e50             addps    xmm7, xmmword ptr [rsi + 0x50]
0000000142ce785f  0f28c1               movaps   xmm0, xmm1
0000000142ce7862  0f5dc7               minps    xmm0, xmm7
0000000142ce7865  0f5fcf               maxps    xmm1, xmm7
0000000142ce7868  0f5cc6               subps    xmm0, xmm6
0000000142ce786b  0f58ce               addps    xmm1, xmm6
0000000142ce786e  0f118640010000       movups   xmmword ptr [rsi + 0x140], xmm0
0000000142ce7875  0f118e50010000       movups   xmmword ptr [rsi + 0x150], xmm1
0000000142ce787c  0f10f9               movups   xmm7, xmm1
0000000142ce787f  4c0fbfbbea000000     movsx    r15, word ptr [rbx + 0xea]
0000000142ce7887  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce788e  0f10b640010000       movups   xmm6, xmmword ptr [rsi + 0x140]
0000000142ce7895  443bf8               cmp      r15d, eax
0000000142ce7898  0f8d0f020000         jge      0x142ce7aad
0000000142ce789e  4f8d043f             lea      r8, [r15 + r15]
0000000142ce78a2  4d8bef               mov      r13, r15
0000000142ce78a5  4a8d3cbd00000000     lea      rdi, [r15*4]
0000000142ce78ad  4c89442428           mov      qword ptr [rsp + 0x28], r8
0000000142ce78b2  49c1e504             shl      r13, 4
0000000142ce78b6  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142ce78bb  0f1f440000           nop      dword ptr [rax + rax]
0000000142ce78c0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce78c4  440f2e2407           ucomiss  xmm12, dword ptr [rdi + rax]
0000000142ce78c9  0f8438010000         je       0x142ce7a07
0000000142ce78cf  488b8310010000       mov      rax, qword ptr [rbx + 0x110]
0000000142ce78d6  0f28cf               movaps   xmm1, xmm7
0000000142ce78d9  420f100428           movups   xmm0, xmmword ptr [rax + r13]
0000000142ce78de  0f5cc8               subps    xmm1, xmm0
0000000142ce78e1  0f5cc6               subps    xmm0, xmm6
0000000142ce78e4  0f56c8               orps     xmm1, xmm0
0000000142ce78e7  0f50c1               movmskps eax, xmm1
0000000142ce78ea  a807                 test     al, 7
0000000142ce78ec  0f8515010000         jne      0x142ce7a07
0000000142ce78f2  488b4330             mov      rax, qword ptr [rbx + 0x30]
0000000142ce78f6  420fbf0400           movsx    eax, word ptr [rax + r8]
0000000142ce78fb  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142ce78ff  413bc1               cmp      eax, r9d
0000000142ce7902  0f8e96000000         jle      0x142ce799e
0000000142ce7908  85d2                 test     edx, edx
0000000142ce790a  7e7b                 jle      0x142ce7987
0000000142ce790c  83fa04               cmp      edx, 4
0000000142ce790f  7d26                 jge      0x142ce7937
0000000142ce7911  b804000000           mov      eax, 4
0000000142ce7916  488dbdb0000000       lea      rdi, [rbp + 0xb0]
0000000142ce791d  2bc2                 sub      eax, edx
0000000142ce791f  4863c8               movsxd   rcx, eax
0000000142ce7922  4863c2               movsxd   rax, edx
0000000142ce7925  488d3c87             lea      rdi, [rdi + rax*4]
0000000142ce7929  486385b0000000       movsxd   rax, dword ptr [rbp + 0xb0]
0000000142ce7930  f3ab                 rep stosd dword ptr [rdi], eax
0000000142ce7932  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142ce7937  488d95b0000000       lea      rdx, [rbp + 0xb0]
0000000142ce793e  4c8bc6               mov      r8, rsi
0000000142ce7941  488bcb               mov      rcx, rbx
0000000142ce7944  4183fe01             cmp      r14d, 1
0000000142ce7948  7510                 jne      0x142ce795a
0000000142ce794a  4c8d4d10             lea      r9, [rbp + 0x10]
0000000142ce794e  440f295d10           movaps   xmmword ptr [rbp + 0x10], xmm11
0000000142ce7953  e898daffff           call     0x142ce53f0
0000000142ce7958  eb24                 jmp      0x142ce797e
0000000142ce795a  4183fe02             cmp      r14d, 2
0000000142ce795e  7510                 jne      0x142ce7970
0000000142ce7960  4c8d4d20             lea      r9, [rbp + 0x20]
0000000142ce7964  440f295d20           movaps   xmmword ptr [rbp + 0x20], xmm11
0000000142ce7969  e8a2d2ffff           call     0x142ce4c10
0000000142ce796e  eb0e                 jmp      0x142ce797e
0000000142ce7970  4c8d4d30             lea      r9, [rbp + 0x30]
0000000142ce7974  440f295d30           movaps   xmmword ptr [rbp + 0x30], xmm11
0000000142ce7979  e8c2e0ffff           call     0x142ce5a40
0000000142ce797e  4c8b442428           mov      r8, qword ptr [rsp + 0x28]
0000000142ce7983  8b442420             mov      eax, dword ptr [rsp + 0x20]
0000000142ce7987  ba01000000           mov      edx, 1
0000000142ce798c  89442424             mov      dword ptr [rsp + 0x24], eax
0000000142ce7990  8bca                 mov      ecx, edx
0000000142ce7992  4489bdb0000000       mov      dword ptr [rbp + 0xb0], r15d
0000000142ce7999  448bc8               mov      r9d, eax
0000000142ce799c  eb69                 jmp      0x142ce7a07
0000000142ce799e  4489bc8db0000000     mov      dword ptr [rbp + rcx*4 + 0xb0], r15d
0000000142ce79a6  ffc2                 inc      edx
0000000142ce79a8  48ffc1               inc      rcx
0000000142ce79ab  83fa04               cmp      edx, 4
0000000142ce79ae  7557                 jne      0x142ce7a07
0000000142ce79b0  488d95b0000000       lea      rdx, [rbp + 0xb0]
0000000142ce79b7  4c8bc6               mov      r8, rsi
0000000142ce79ba  488bcb               mov      rcx, rbx
0000000142ce79bd  4183fe01             cmp      r14d, 1
0000000142ce79c1  7510                 jne      0x142ce79d3
0000000142ce79c3  4c8d4d40             lea      r9, [rbp + 0x40]
0000000142ce79c7  440f295d40           movaps   xmmword ptr [rbp + 0x40], xmm11
0000000142ce79cc  e81fdaffff           call     0x142ce53f0
0000000142ce79d1  eb24                 jmp      0x142ce79f7
0000000142ce79d3  4183fe02             cmp      r14d, 2
0000000142ce79d7  7510                 jne      0x142ce79e9
0000000142ce79d9  4c8d4d50             lea      r9, [rbp + 0x50]
0000000142ce79dd  440f295d50           movaps   xmmword ptr [rbp + 0x50], xmm11
0000000142ce79e2  e829d2ffff           call     0x142ce4c10
0000000142ce79e7  eb0e                 jmp      0x142ce79f7
0000000142ce79e9  4c8d4d60             lea      r9, [rbp + 0x60]
0000000142ce79ed  440f295d60           movaps   xmmword ptr [rbp + 0x60], xmm11
0000000142ce79f2  e849e0ffff           call     0x142ce5a40
0000000142ce79f7  4c8b442428           mov      r8, qword ptr [rsp + 0x28]
0000000142ce79fc  418bd4               mov      edx, r12d
0000000142ce79ff  448b4c2424           mov      r9d, dword ptr [rsp + 0x24]
0000000142ce7a04  498bcc               mov      rcx, r12
0000000142ce7a07  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce7a0e  4883c704             add      rdi, 4
0000000142ce7a12  4983c002             add      r8, 2
0000000142ce7a16  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142ce7a1b  41ffc7               inc      r15d
0000000142ce7a1e  4c89442428           mov      qword ptr [rsp + 0x28], r8
0000000142ce7a23  4983c510             add      r13, 0x10
0000000142ce7a27  443bf8               cmp      r15d, eax
0000000142ce7a2a  0f8c90feffff         jl       0x142ce78c0
0000000142ce7a30  85d2                 test     edx, edx
0000000142ce7a32  7e79                 jle      0x142ce7aad
0000000142ce7a34  83fa04               cmp      edx, 4
0000000142ce7a37  7d21                 jge      0x142ce7a5a
0000000142ce7a39  b804000000           mov      eax, 4
0000000142ce7a3e  488dbdb0000000       lea      rdi, [rbp + 0xb0]
0000000142ce7a45  2bc2                 sub      eax, edx
0000000142ce7a47  4863c8               movsxd   rcx, eax
0000000142ce7a4a  4863c2               movsxd   rax, edx
0000000142ce7a4d  488d3c87             lea      rdi, [rdi + rax*4]
0000000142ce7a51  486385b0000000       movsxd   rax, dword ptr [rbp + 0xb0]
0000000142ce7a58  f3ab                 rep stosd dword ptr [rdi], eax
0000000142ce7a5a  488d95b0000000       lea      rdx, [rbp + 0xb0]
0000000142ce7a61  4c8bc6               mov      r8, rsi
0000000142ce7a64  488bcb               mov      rcx, rbx
0000000142ce7a67  4183fe01             cmp      r14d, 1
0000000142ce7a6b  7510                 jne      0x142ce7a7d
0000000142ce7a6d  4c8d4d70             lea      r9, [rbp + 0x70]
0000000142ce7a71  440f295d70           movaps   xmmword ptr [rbp + 0x70], xmm11
0000000142ce7a76  e875d9ffff           call     0x142ce53f0
0000000142ce7a7b  eb30                 jmp      0x142ce7aad
0000000142ce7a7d  4183fe02             cmp      r14d, 2
0000000142ce7a81  7516                 jne      0x142ce7a99
0000000142ce7a83  4c8d8d80000000       lea      r9, [rbp + 0x80]
0000000142ce7a8a  440f299d80000000     movaps   xmmword ptr [rbp + 0x80], xmm11
0000000142ce7a92  e879d1ffff           call     0x142ce4c10
0000000142ce7a97  eb14                 jmp      0x142ce7aad
0000000142ce7a99  4c8d8d90000000       lea      r9, [rbp + 0x90]
0000000142ce7aa0  440f299d90000000     movaps   xmmword ptr [rbp + 0x90], xmm11
0000000142ce7aa8  e893dfffff           call     0x142ce5a40
0000000142ce7aad  8b542438             mov      edx, dword ptr [rsp + 0x38]
0000000142ce7ab1  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142ce7ab6  ffc2                 inc      edx
0000000142ce7ab8  0fbf83fe000000       movsx    eax, word ptr [rbx + 0xfe]
0000000142ce7abf  4881c1b0010000       add      rcx, 0x1b0
0000000142ce7ac6  89542438             mov      dword ptr [rsp + 0x38], edx
0000000142ce7aca  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142ce7acf  3bd0                 cmp      edx, eax
0000000142ce7ad1  0f8c79fcffff         jl       0x142ce7750
0000000142ce7ad7  440f280521cf2900     movaps   xmm8, xmmword ptr [rip + 0x29cf21]
0000000142ce7adf  458bd4               mov      r10d, r12d
0000000142ce7ae2  66440f6f3d45956a00   movdqa   xmm15, xmmword ptr [rip + 0x6a9545]
0000000142ce7aeb  66440f6f15fce72b00   movdqa   xmm10, xmmword ptr [rip + 0x2be7fc]
0000000142ce7af4  4c8bbc2470020000     mov      r15, qword ptr [rsp + 0x270]
0000000142ce7afc  4c8bb42478020000     mov      r14, qword ptr [rsp + 0x278]
0000000142ce7b04  4c8bac2480020000     mov      r13, qword ptr [rsp + 0x280]
0000000142ce7b0c  488bb424a8020000     mov      rsi, qword ptr [rsp + 0x2a8]
0000000142ce7b14  0f282d854f9000       movaps   xmm5, xmmword ptr [rip + 0x904f85]
0000000142ce7b1b  4439a35c020000       cmp      dword ptr [rbx + 0x25c], r12d
0000000142ce7b22  0f8e91030000         jle      0x142ce7eb9
0000000142ce7b28  4d8bcc               mov      r9, r12
0000000142ce7b2b  0f1f440000           nop      dword ptr [rax + rax]
0000000142ce7b30  488b8350020000       mov      rax, qword ptr [rbx + 0x250]
0000000142ce7b37  420f100408           movups   xmm0, xmmword ptr [rax + r9]
0000000142ce7b3c  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142ce7b41  420f10440820         movups   xmm0, xmmword ptr [rax + r9 + 0x20]
0000000142ce7b47  420f107c0810         movups   xmm7, xmmword ptr [rax + r9 + 0x10]
0000000142ce7b4d  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142ce7b51  420f105c0830         movups   xmm3, xmmword ptr [rax + r9 + 0x30]
0000000142ce7b57  0f295de0             movaps   xmmword ptr [rbp - 0x20], xmm3
0000000142ce7b5b  460f106c0840         movups   xmm13, xmmword ptr [rax + r9 + 0x40]
0000000142ce7b61  420f104c0850         movups   xmm1, xmmword ptr [rax + r9 + 0x50]
0000000142ce7b67  450f28f5             movaps   xmm14, xmm13
0000000142ce7b6b  410f28f5             movaps   xmm6, xmm13
0000000142ce7b6f  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142ce7b74  f3420f10840880000000 movss    xmm0, dword ptr [rax + r9 + 0x80]
0000000142ce7b7e  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce7b82  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142ce7b86  f3420f10840884000000 movss    xmm0, dword ptr [rax + r9 + 0x84]
0000000142ce7b90  420f10540860         movups   xmm2, xmmword ptr [rax + r9 + 0x60]
0000000142ce7b96  0f59d1               mulps    xmm2, xmm1
0000000142ce7b99  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce7b9d  410f59c3             mulps    xmm0, xmm11
0000000142ce7ba1  410fc6f5ff           shufps   xmm6, xmm13, 0xff
0000000142ce7ba6  0f28ca               movaps   xmm1, xmm2
0000000142ce7ba9  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ce7bad  410f59cd             mulps    xmm1, xmm13
0000000142ce7bb1  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ce7bb5  450fc6f5c9           shufps   xmm14, xmm13, 0xc9
0000000142ce7bba  410f28c6             movaps   xmm0, xmm14
0000000142ce7bbe  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ce7bc3  0f59c2               mulps    xmm0, xmm2
0000000142ce7bc6  0f5cc8               subps    xmm1, xmm0
0000000142ce7bc9  0f28c6               movaps   xmm0, xmm6
0000000142ce7bcc  0f59c2               mulps    xmm0, xmm2
0000000142ce7bcf  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7bd3  0f58c8               addps    xmm1, xmm0
0000000142ce7bd6  0f28c5               movaps   xmm0, xmm5
0000000142ce7bd9  440f28c9             movaps   xmm9, xmm1
0000000142ce7bdd  440fc6c9c9           shufps   xmm9, xmm1, 0xc9
0000000142ce7be2  410f59ce             mulps    xmm1, xmm14
0000000142ce7be6  450f59cd             mulps    xmm9, xmm13
0000000142ce7bea  440f5cc9             subps    xmm9, xmm1
0000000142ce7bee  0f28cd               movaps   xmm1, xmm5
0000000142ce7bf1  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142ce7bf5  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce7bfa  450f58c9             addps    xmm9, xmm9
0000000142ce7bfe  440f58ca             addps    xmm9, xmm2
0000000142ce7c02  420f10540870         movups   xmm2, xmmword ptr [rax + r9 + 0x70]
0000000142ce7c08  0f59ca               mulps    xmm1, xmm2
0000000142ce7c0b  440f58cb             addps    xmm9, xmm3
0000000142ce7c0f  0f28da               movaps   xmm3, xmm2
0000000142ce7c12  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce7c16  0f59c3               mulps    xmm0, xmm3
0000000142ce7c19  0f5cc8               subps    xmm1, xmm0
0000000142ce7c1c  0f28c2               movaps   xmm0, xmm2
0000000142ce7c1f  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce7c23  0f59c5               mulps    xmm0, xmm5
0000000142ce7c26  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7c2a  0f58c1               addps    xmm0, xmm1
0000000142ce7c2d  0f28e0               movaps   xmm4, xmm0
0000000142ce7c30  0fc6e0c9             shufps   xmm4, xmm0, 0xc9
0000000142ce7c34  0f59c3               mulps    xmm0, xmm3
0000000142ce7c37  0f59e2               mulps    xmm4, xmm2
0000000142ce7c3a  0f5ce0               subps    xmm4, xmm0
0000000142ce7c3d  410f28c6             movaps   xmm0, xmm14
0000000142ce7c41  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ce7c45  0f58e4               addps    xmm4, xmm4
0000000142ce7c48  0f58e5               addps    xmm4, xmm5
0000000142ce7c4b  0f59c4               mulps    xmm0, xmm4
0000000142ce7c4e  0f28cc               movaps   xmm1, xmm4
0000000142ce7c51  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce7c55  410f59cd             mulps    xmm1, xmm13
0000000142ce7c59  0f5cc8               subps    xmm1, xmm0
0000000142ce7c5c  0f28c6               movaps   xmm0, xmm6
0000000142ce7c5f  0f59c4               mulps    xmm0, xmm4
0000000142ce7c62  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7c66  0f58c8               addps    xmm1, xmm0
0000000142ce7c69  0f28f1               movaps   xmm6, xmm1
0000000142ce7c6c  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce7c70  410f59f5             mulps    xmm6, xmm13
0000000142ce7c74  410f59ce             mulps    xmm1, xmm14
0000000142ce7c78  0f5cf1               subps    xmm6, xmm1
0000000142ce7c7b  480fbf93ea000000     movsx    rdx, word ptr [rbx + 0xea]
0000000142ce7c83  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce7c8a  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce7c8e  0f58f6               addps    xmm6, xmm6
0000000142ce7c91  0f58f4               addps    xmm6, xmm4
0000000142ce7c94  3bd0                 cmp      edx, eax
0000000142ce7c96  0f8d06020000         jge      0x142ce7ea2
0000000142ce7c9c  66440f6f1d4b2e2900   movdqa   xmm11, xmmword ptr [rip + 0x292e4b]
0000000142ce7ca5  488d3c9500000000     lea      rdi, [rdx*4]
0000000142ce7cad  488bca               mov      rcx, rdx
0000000142ce7cb0  48c1e104             shl      rcx, 4
0000000142ce7cb4  0f1f4000             nop      dword ptr [rax]
0000000142ce7cb8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce7cc0  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce7cc4  440f2e2407           ucomiss  xmm12, dword ptr [rdi + rax]
0000000142ce7cc9  0f84ae010000         je       0x142ce7e7d
0000000142ce7ccf  4c8b8310010000       mov      r8, qword ptr [rbx + 0x110]
0000000142ce7cd6  410f102408           movups   xmm4, xmmword ptr [r8 + rcx]
0000000142ce7cdb  0f28d4               movaps   xmm2, xmm4
0000000142ce7cde  410f5cd1             subps    xmm2, xmm9
0000000142ce7ce2  0f59d6               mulps    xmm2, xmm6
0000000142ce7ce5  0f28ca               movaps   xmm1, xmm2
0000000142ce7ce8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce7cec  f30f58d1             addss    xmm2, xmm1
0000000142ce7cf0  0f28c1               movaps   xmm0, xmm1
0000000142ce7cf3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce7cf7  f30f58d0             addss    xmm2, xmm0
0000000142ce7cfb  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce7cff  0f28c2               movaps   xmm0, xmm2
0000000142ce7d02  410fc2c001           cmpltps  xmm0, xmm8
0000000142ce7d07  0f50c0               movmskps eax, xmm0
0000000142ce7d0a  83f80f               cmp      eax, 0xf
0000000142ce7d0d  0f855d010000         jne      0x142ce7e70
0000000142ce7d13  660f6f2d859a2900     movdqa   xmm5, xmmword ptr [rip + 0x299a85]
0000000142ce7d1b  0f576df0             xorps    xmm5, xmmword ptr [rbp - 0x10]
0000000142ce7d1f  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce7d26  0f59ea               mulps    xmm5, xmm2
0000000142ce7d29  0f28d7               movaps   xmm2, xmm7
0000000142ce7d2c  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142ce7d30  0f28c5               movaps   xmm0, xmm5
0000000142ce7d33  0f596da0             mulps    xmm5, xmmword ptr [rbp - 0x60]
0000000142ce7d37  0f59c6               mulps    xmm0, xmm6
0000000142ce7d3a  0f58e0               addps    xmm4, xmm0
0000000142ce7d3d  0f28cc               movaps   xmm1, xmm4
0000000142ce7d40  0f5c4de0             subps    xmm1, xmmword ptr [rbp - 0x20]
0000000142ce7d44  0f28c1               movaps   xmm0, xmm1
0000000142ce7d47  0f28d9               movaps   xmm3, xmm1
0000000142ce7d4a  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ce7d4e  410f59c5             mulps    xmm0, xmm13
0000000142ce7d52  410f59de             mulps    xmm3, xmm14
0000000142ce7d56  0f5cd8               subps    xmm3, xmm0
0000000142ce7d59  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000142ce7d5e  0f59c1               mulps    xmm0, xmm1
0000000142ce7d61  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce7d65  0f58d8               addps    xmm3, xmm0
0000000142ce7d68  0f28c3               movaps   xmm0, xmm3
0000000142ce7d6b  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142ce7d6f  410f59c5             mulps    xmm0, xmm13
0000000142ce7d73  410f59de             mulps    xmm3, xmm14
0000000142ce7d77  0f5cd8               subps    xmm3, xmm0
0000000142ce7d7a  410f28c2             movaps   xmm0, xmm10
0000000142ce7d7e  0f5e442460           divps    xmm0, xmmword ptr [rsp + 0x60]
0000000142ce7d83  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce7d87  0f58db               addps    xmm3, xmm3
0000000142ce7d8a  0f58d9               addps    xmm3, xmm1
0000000142ce7d8d  0f59d8               mulps    xmm3, xmm0
0000000142ce7d90  0f28c2               movaps   xmm0, xmm2
0000000142ce7d93  0f595db0             mulps    xmm3, xmmword ptr [rbp - 0x50]
0000000142ce7d97  0f59c3               mulps    xmm0, xmm3
0000000142ce7d9a  0f28cb               movaps   xmm1, xmm3
0000000142ce7d9d  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce7da1  0f59cf               mulps    xmm1, xmm7
0000000142ce7da4  0f5cc8               subps    xmm1, xmm0
0000000142ce7da7  0f28c7               movaps   xmm0, xmm7
0000000142ce7daa  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142ce7dae  0f59c3               mulps    xmm0, xmm3
0000000142ce7db1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7db5  0f58c1               addps    xmm0, xmm1
0000000142ce7db8  0f28c8               movaps   xmm1, xmm0
0000000142ce7dbb  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce7dbf  0f59c2               mulps    xmm0, xmm2
0000000142ce7dc2  0f59cf               mulps    xmm1, xmm7
0000000142ce7dc5  0f5cc8               subps    xmm1, xmm0
0000000142ce7dc8  0f28c4               movaps   xmm0, xmm4
0000000142ce7dcb  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7dcf  0f58c9               addps    xmm1, xmm1
0000000142ce7dd2  0f58cb               addps    xmm1, xmm3
0000000142ce7dd5  0f28dc               movaps   xmm3, xmm4
0000000142ce7dd8  0f5c1c08             subps    xmm3, xmmword ptr [rax + rcx]
0000000142ce7ddc  0f584c2450           addps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce7de1  0f5cc1               subps    xmm0, xmm1
0000000142ce7de4  0f5cd8               subps    xmm3, xmm0
0000000142ce7de7  0f28d3               movaps   xmm2, xmm3
0000000142ce7dea  0f59d6               mulps    xmm2, xmm6
0000000142ce7ded  0f28ca               movaps   xmm1, xmm2
0000000142ce7df0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce7df4  f30f58d1             addss    xmm2, xmm1
0000000142ce7df8  0f28c1               movaps   xmm0, xmm1
0000000142ce7dfb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce7dff  f30f58d0             addss    xmm2, xmm0
0000000142ce7e03  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce7e07  0f59d6               mulps    xmm2, xmm6
0000000142ce7e0a  0f5cda               subps    xmm3, xmm2
0000000142ce7e0d  0f28d3               movaps   xmm2, xmm3
0000000142ce7e10  0f59d3               mulps    xmm2, xmm3
0000000142ce7e13  0f28ca               movaps   xmm1, xmm2
0000000142ce7e16  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce7e1a  f30f58d1             addss    xmm2, xmm1
0000000142ce7e1e  0f28c1               movaps   xmm0, xmm1
0000000142ce7e21  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce7e25  f30f58d0             addss    xmm2, xmm0
0000000142ce7e29  0f28c5               movaps   xmm0, xmm5
0000000142ce7e2c  f30f51d2             sqrtss   xmm2, xmm2
0000000142ce7e30  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce7e34  0fc2c202             cmpleps  xmm0, xmm2
0000000142ce7e38  0f50c0               movmskps eax, xmm0
0000000142ce7e3b  83f80f               cmp      eax, 0xf
0000000142ce7e3e  752d                 jne      0x142ce7e6d
0000000142ce7e40  410f28c3             movaps   xmm0, xmm11
0000000142ce7e44  410f28cf             movaps   xmm1, xmm15
0000000142ce7e48  0f54c2               andps    xmm0, xmm2
0000000142ce7e4b  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce7e4f  410f28c2             movaps   xmm0, xmm10
0000000142ce7e53  0f5ec2               divps    xmm0, xmm2
0000000142ce7e56  0f54c1               andps    xmm0, xmm1
0000000142ce7e59  410f55c8             andnps   xmm1, xmm8
0000000142ce7e5d  0f56c1               orps     xmm0, xmm1
0000000142ce7e60  0f59c5               mulps    xmm0, xmm5
0000000142ce7e63  0f5d05b62e3800       minps    xmm0, xmmword ptr [rip + 0x382eb6]
0000000142ce7e6a  0f59d8               mulps    xmm3, xmm0
0000000142ce7e6d  0f5ce3               subps    xmm4, xmm3
0000000142ce7e70  410f112408           movups   xmmword ptr [r8 + rcx], xmm4
0000000142ce7e75  440f280583cb2900     movaps   xmm8, xmmword ptr [rip + 0x29cb83]
0000000142ce7e7d  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce7e84  ffc2                 inc      edx
0000000142ce7e86  4883c704             add      rdi, 4
0000000142ce7e8a  4883c110             add      rcx, 0x10
0000000142ce7e8e  3bd0                 cmp      edx, eax
0000000142ce7e90  0f8c2afeffff         jl       0x142ce7cc0
0000000142ce7e96  0f282d034c9000       movaps   xmm5, xmmword ptr [rip + 0x904c03]
0000000142ce7e9d  440f285dd0           movaps   xmm11, xmmword ptr [rbp - 0x30]
0000000142ce7ea2  41ffc2               inc      r10d
0000000142ce7ea5  4981c190000000       add      r9, 0x90
0000000142ce7eac  443b935c020000       cmp      r10d, dword ptr [rbx + 0x25c]
0000000142ce7eb3  0f8c77fcffff         jl       0x142ce7b30
0000000142ce7eb9  66443ba300010000     cmp      r12w, word ptr [rbx + 0x100]
0000000142ce7ec1  0f8d98030000         jge      0x142ce825f
0000000142ce7ec7  4d8bcc               mov      r9, r12
0000000142ce7eca  660f1f440000         nop      word ptr [rax + rax]
0000000142ce7ed0  488b8388010000       mov      rax, qword ptr [rbx + 0x188]
0000000142ce7ed7  420f100408           movups   xmm0, xmmword ptr [rax + r9]
0000000142ce7edc  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142ce7ee1  420f10440820         movups   xmm0, xmmword ptr [rax + r9 + 0x20]
0000000142ce7ee7  420f107c0810         movups   xmm7, xmmword ptr [rax + r9 + 0x10]
0000000142ce7eed  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142ce7ef1  420f105c0830         movups   xmm3, xmmword ptr [rax + r9 + 0x30]
0000000142ce7ef7  0f295de0             movaps   xmmword ptr [rbp - 0x20], xmm3
0000000142ce7efb  460f106c0840         movups   xmm13, xmmword ptr [rax + r9 + 0x40]
0000000142ce7f01  420f104c0850         movups   xmm1, xmmword ptr [rax + r9 + 0x50]
0000000142ce7f07  450f28f5             movaps   xmm14, xmm13
0000000142ce7f0b  410f28f5             movaps   xmm6, xmm13
0000000142ce7f0f  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142ce7f14  f3420f10840880000000 movss    xmm0, dword ptr [rax + r9 + 0x80]
0000000142ce7f1e  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce7f22  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142ce7f26  f3420f10840884000000 movss    xmm0, dword ptr [rax + r9 + 0x84]
0000000142ce7f30  420f10540860         movups   xmm2, xmmword ptr [rax + r9 + 0x60]
0000000142ce7f36  0f59d1               mulps    xmm2, xmm1
0000000142ce7f39  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ce7f3d  410f59c3             mulps    xmm0, xmm11
0000000142ce7f41  410fc6f5ff           shufps   xmm6, xmm13, 0xff
0000000142ce7f46  0f28ca               movaps   xmm1, xmm2
0000000142ce7f49  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142ce7f4d  410f59cd             mulps    xmm1, xmm13
0000000142ce7f51  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ce7f55  0f28c2               movaps   xmm0, xmm2
0000000142ce7f58  450fc6f5c9           shufps   xmm14, xmm13, 0xc9
0000000142ce7f5d  410f59c6             mulps    xmm0, xmm14
0000000142ce7f61  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000142ce7f66  0f5cc8               subps    xmm1, xmm0
0000000142ce7f69  0f28c2               movaps   xmm0, xmm2
0000000142ce7f6c  0f59c6               mulps    xmm0, xmm6
0000000142ce7f6f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7f73  0f58c8               addps    xmm1, xmm0
0000000142ce7f76  0f28c5               movaps   xmm0, xmm5
0000000142ce7f79  440f28c9             movaps   xmm9, xmm1
0000000142ce7f7d  440fc6c9c9           shufps   xmm9, xmm1, 0xc9
0000000142ce7f82  410f59ce             mulps    xmm1, xmm14
0000000142ce7f86  450f59cd             mulps    xmm9, xmm13
0000000142ce7f8a  440f5cc9             subps    xmm9, xmm1
0000000142ce7f8e  0f28cd               movaps   xmm1, xmm5
0000000142ce7f91  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142ce7f95  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142ce7f9a  450f58c9             addps    xmm9, xmm9
0000000142ce7f9e  440f58ca             addps    xmm9, xmm2
0000000142ce7fa2  420f10540870         movups   xmm2, xmmword ptr [rax + r9 + 0x70]
0000000142ce7fa8  0f59ca               mulps    xmm1, xmm2
0000000142ce7fab  440f58cb             addps    xmm9, xmm3
0000000142ce7faf  0f28da               movaps   xmm3, xmm2
0000000142ce7fb2  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ce7fb6  0f59c3               mulps    xmm0, xmm3
0000000142ce7fb9  0f5cc8               subps    xmm1, xmm0
0000000142ce7fbc  0f28c2               movaps   xmm0, xmm2
0000000142ce7fbf  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ce7fc3  0f59c5               mulps    xmm0, xmm5
0000000142ce7fc6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce7fca  0f58c1               addps    xmm0, xmm1
0000000142ce7fcd  0f28e0               movaps   xmm4, xmm0
0000000142ce7fd0  0fc6e0c9             shufps   xmm4, xmm0, 0xc9
0000000142ce7fd4  0f59c3               mulps    xmm0, xmm3
0000000142ce7fd7  0f59e2               mulps    xmm4, xmm2
0000000142ce7fda  0f5ce0               subps    xmm4, xmm0
0000000142ce7fdd  410f28c6             movaps   xmm0, xmm14
0000000142ce7fe1  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ce7fe5  0f58e4               addps    xmm4, xmm4
0000000142ce7fe8  0f58e5               addps    xmm4, xmm5
0000000142ce7feb  0f59c4               mulps    xmm0, xmm4
0000000142ce7fee  0f28cc               movaps   xmm1, xmm4
0000000142ce7ff1  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ce7ff5  410f59cd             mulps    xmm1, xmm13
0000000142ce7ff9  0f5cc8               subps    xmm1, xmm0
0000000142ce7ffc  0f28c4               movaps   xmm0, xmm4
0000000142ce7fff  0f59c6               mulps    xmm0, xmm6
0000000142ce8002  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8006  0f58c8               addps    xmm1, xmm0
0000000142ce8009  410f28c6             movaps   xmm0, xmm14
0000000142ce800d  0f28f1               movaps   xmm6, xmm1
0000000142ce8010  0f59c1               mulps    xmm0, xmm1
0000000142ce8013  0fc6f1c9             shufps   xmm6, xmm1, 0xc9
0000000142ce8017  410f59f5             mulps    xmm6, xmm13
0000000142ce801b  480fbf93ea000000     movsx    rdx, word ptr [rbx + 0xea]
0000000142ce8023  0f5cf0               subps    xmm6, xmm0
0000000142ce8026  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce802d  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142ce8031  0f58f6               addps    xmm6, xmm6
0000000142ce8034  0f58f4               addps    xmm6, xmm4
0000000142ce8037  3bd0                 cmp      edx, eax
0000000142ce8039  0f8d06020000         jge      0x142ce8245
0000000142ce803f  66440f6f1da82a2900   movdqa   xmm11, xmmword ptr [rip + 0x292aa8]
0000000142ce8048  488d3c9500000000     lea      rdi, [rdx*4]
0000000142ce8050  488bca               mov      rcx, rdx
0000000142ce8053  48c1e104             shl      rcx, 4
0000000142ce8057  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ce8060  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142ce8064  440f2e2407           ucomiss  xmm12, dword ptr [rdi + rax]
0000000142ce8069  0f84b1010000         je       0x142ce8220
0000000142ce806f  4c8b8310010000       mov      r8, qword ptr [rbx + 0x110]
0000000142ce8076  410f101c08           movups   xmm3, xmmword ptr [r8 + rcx]
0000000142ce807b  0f28d3               movaps   xmm2, xmm3
0000000142ce807e  410f5cd1             subps    xmm2, xmm9
0000000142ce8082  0f59d6               mulps    xmm2, xmm6
0000000142ce8085  0f28ca               movaps   xmm1, xmm2
0000000142ce8088  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce808c  f30f58d1             addss    xmm2, xmm1
0000000142ce8090  0f28c1               movaps   xmm0, xmm1
0000000142ce8093  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce8097  f30f58d0             addss    xmm2, xmm0
0000000142ce809b  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce809f  0f28c2               movaps   xmm0, xmm2
0000000142ce80a2  410fc2c001           cmpltps  xmm0, xmm8
0000000142ce80a7  0f50c0               movmskps eax, xmm0
0000000142ce80aa  83f80f               cmp      eax, 0xf
0000000142ce80ad  0f856d010000         jne      0x142ce8220
0000000142ce80b3  660f6f2de5962900     movdqa   xmm5, xmmword ptr [rip + 0x2996e5]
0000000142ce80bb  410f28ce             movaps   xmm1, xmm14
0000000142ce80bf  0f576df0             xorps    xmm5, xmmword ptr [rbp - 0x10]
0000000142ce80c3  488b8318010000       mov      rax, qword ptr [rbx + 0x118]
0000000142ce80ca  0f59ea               mulps    xmm5, xmm2
0000000142ce80cd  0f28e5               movaps   xmm4, xmm5
0000000142ce80d0  0f596da0             mulps    xmm5, xmmword ptr [rbp - 0x60]
0000000142ce80d4  0f59e6               mulps    xmm4, xmm6
0000000142ce80d7  0f58e3               addps    xmm4, xmm3
0000000142ce80da  410f28de             movaps   xmm3, xmm14
0000000142ce80de  0f28d4               movaps   xmm2, xmm4
0000000142ce80e1  0f5c55e0             subps    xmm2, xmmword ptr [rbp - 0x20]
0000000142ce80e5  0f59ca               mulps    xmm1, xmm2
0000000142ce80e8  0f28c2               movaps   xmm0, xmm2
0000000142ce80eb  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142ce80ef  410f59c5             mulps    xmm0, xmm13
0000000142ce80f3  0f5cc8               subps    xmm1, xmm0
0000000142ce80f6  0f28c2               movaps   xmm0, xmm2
0000000142ce80f9  0f59442470           mulps    xmm0, xmmword ptr [rsp + 0x70]
0000000142ce80fe  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8102  0f58c8               addps    xmm1, xmm0
0000000142ce8105  0f59d9               mulps    xmm3, xmm1
0000000142ce8108  0f28c1               movaps   xmm0, xmm1
0000000142ce810b  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ce810f  410f59c5             mulps    xmm0, xmm13
0000000142ce8113  0f5cd8               subps    xmm3, xmm0
0000000142ce8116  410f28c2             movaps   xmm0, xmm10
0000000142ce811a  0f5e442460           divps    xmm0, xmmword ptr [rsp + 0x60]
0000000142ce811f  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ce8123  0f58db               addps    xmm3, xmm3
0000000142ce8126  0f58da               addps    xmm3, xmm2
0000000142ce8129  0f28d7               movaps   xmm2, xmm7
0000000142ce812c  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142ce8130  0f59d8               mulps    xmm3, xmm0
0000000142ce8133  0f595db0             mulps    xmm3, xmmword ptr [rbp - 0x50]
0000000142ce8137  0f28cb               movaps   xmm1, xmm3
0000000142ce813a  0f28c3               movaps   xmm0, xmm3
0000000142ce813d  0f59c2               mulps    xmm0, xmm2
0000000142ce8140  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ce8144  0f59cf               mulps    xmm1, xmm7
0000000142ce8147  0f5cc8               subps    xmm1, xmm0
0000000142ce814a  0f28c7               movaps   xmm0, xmm7
0000000142ce814d  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142ce8151  0f59c3               mulps    xmm0, xmm3
0000000142ce8154  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8158  0f58c1               addps    xmm0, xmm1
0000000142ce815b  0f28c8               movaps   xmm1, xmm0
0000000142ce815e  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ce8162  0f59c2               mulps    xmm0, xmm2
0000000142ce8165  0f59cf               mulps    xmm1, xmm7
0000000142ce8168  0f5cc8               subps    xmm1, xmm0
0000000142ce816b  0f28c4               movaps   xmm0, xmm4
0000000142ce816e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ce8172  0f58c9               addps    xmm1, xmm1
0000000142ce8175  0f58cb               addps    xmm1, xmm3
0000000142ce8178  0f28dc               movaps   xmm3, xmm4
0000000142ce817b  0f5c1c08             subps    xmm3, xmmword ptr [rax + rcx]
0000000142ce817f  0f584c2450           addps    xmm1, xmmword ptr [rsp + 0x50]
0000000142ce8184  0f5cc1               subps    xmm0, xmm1
0000000142ce8187  0f5cd8               subps    xmm3, xmm0
0000000142ce818a  0f28d3               movaps   xmm2, xmm3
0000000142ce818d  0f59d6               mulps    xmm2, xmm6
0000000142ce8190  0f28ca               movaps   xmm1, xmm2
0000000142ce8193  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce8197  f30f58d1             addss    xmm2, xmm1
0000000142ce819b  0f28c1               movaps   xmm0, xmm1
0000000142ce819e  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce81a2  f30f58d0             addss    xmm2, xmm0
0000000142ce81a6  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce81aa  0f59d6               mulps    xmm2, xmm6
0000000142ce81ad  0f5cda               subps    xmm3, xmm2
0000000142ce81b0  0f28d3               movaps   xmm2, xmm3
0000000142ce81b3  0f59d3               mulps    xmm2, xmm3
0000000142ce81b6  0f28ca               movaps   xmm1, xmm2
0000000142ce81b9  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ce81bd  f30f58d1             addss    xmm2, xmm1
0000000142ce81c1  0f28c1               movaps   xmm0, xmm1
0000000142ce81c4  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ce81c8  f30f58d0             addss    xmm2, xmm0
0000000142ce81cc  f30f51d2             sqrtss   xmm2, xmm2
0000000142ce81d0  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ce81d4  0f28c5               movaps   xmm0, xmm5
0000000142ce81d7  0fc2c202             cmpleps  xmm0, xmm2
0000000142ce81db  0f50c0               movmskps eax, xmm0
0000000142ce81de  83f80f               cmp      eax, 0xf
0000000142ce81e1  752d                 jne      0x142ce8210
0000000142ce81e3  410f28c3             movaps   xmm0, xmm11
0000000142ce81e7  410f28cf             movaps   xmm1, xmm15
0000000142ce81eb  0f54c2               andps    xmm0, xmm2
0000000142ce81ee  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce81f2  410f28c2             movaps   xmm0, xmm10
0000000142ce81f6  0f5ec2               divps    xmm0, xmm2
0000000142ce81f9  0f54c1               andps    xmm0, xmm1
0000000142ce81fc  410f55c8             andnps   xmm1, xmm8
0000000142ce8200  0f56c1               orps     xmm0, xmm1
0000000142ce8203  0f59c5               mulps    xmm0, xmm5
0000000142ce8206  0f5d05132b3800       minps    xmm0, xmmword ptr [rip + 0x382b13]
0000000142ce820d  0f59d8               mulps    xmm3, xmm0
0000000142ce8210  0f5ce3               subps    xmm4, xmm3
0000000142ce8213  410f112408           movups   xmmword ptr [r8 + rcx], xmm4
0000000142ce8218  440f2805e0c72900     movaps   xmm8, xmmword ptr [rip + 0x29c7e0]
0000000142ce8220  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce8227  ffc2                 inc      edx
0000000142ce8229  4883c704             add      rdi, 4
0000000142ce822d  4883c110             add      rcx, 0x10
0000000142ce8231  3bd0                 cmp      edx, eax
0000000142ce8233  0f8c27feffff         jl       0x142ce8060
0000000142ce8239  0f282d60489000       movaps   xmm5, xmmword ptr [rip + 0x904860]
0000000142ce8240  440f285dd0           movaps   xmm11, xmmword ptr [rbp - 0x30]
0000000142ce8245  0fbf8300010000       movsx    eax, word ptr [rbx + 0x100]
0000000142ce824c  41ffc4               inc      r12d
0000000142ce824f  4981c190000000       add      r9, 0x90
0000000142ce8256  443be0               cmp      r12d, eax
0000000142ce8259  0f8c71fcffff         jl       0x142ce7ed0
0000000142ce825f  440f28b424e0010000   movaps   xmm14, xmmword ptr [rsp + 0x1e0]
0000000142ce8268  0f28b42460020000     movaps   xmm6, xmmword ptr [rsp + 0x260]
0000000142ce8270  0f28bc2450020000     movaps   xmm7, xmmword ptr [rsp + 0x250]
0000000142ce8278  488bbc24b0020000     mov      rdi, qword ptr [rsp + 0x2b0]
0000000142ce8280  440f28842440020000   movaps   xmm8, xmmword ptr [rsp + 0x240]
0000000142ce8289  440f289c2410020000   movaps   xmm11, xmmword ptr [rsp + 0x210]
0000000142ce8292  440f288c2430020000   movaps   xmm9, xmmword ptr [rsp + 0x230]
0000000142ce829b  440f28942420020000   movaps   xmm10, xmmword ptr [rsp + 0x220]
0000000142ce82a4  440f28a42400020000   movaps   xmm12, xmmword ptr [rsp + 0x200]
0000000142ce82ad  4c8ba424b8020000     mov      r12, qword ptr [rsp + 0x2b8]
0000000142ce82b5  440f28ac24f0010000   movaps   xmm13, xmmword ptr [rsp + 0x1f0]
0000000142ce82be  440f28bc24d0010000   movaps   xmm15, xmmword ptr [rsp + 0x1d0]
0000000142ce82c7  488b8dc0000000       mov      rcx, qword ptr [rbp + 0xc0]
0000000142ce82ce  4833cc               xor      rcx, rsp
0000000142ce82d1  e86aba9dff           call     0x1426c3d40
0000000142ce82d6  4881c488020000       add      rsp, 0x288
0000000142ce82dd  5b                   pop      rbx
0000000142ce82de  5d                   pop      rbp
0000000142ce82df  c3                   ret      
