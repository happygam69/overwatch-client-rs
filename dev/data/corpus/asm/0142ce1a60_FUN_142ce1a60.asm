; 0x142ce1a60..0x142ce1d69 linear .pdata disassembly
0000000142ce1a60  4883ec48             sub      rsp, 0x48
0000000142ce1a64  0f280555917b00       movaps   xmm0, xmmword ptr [rip + 0x7b9155]
0000000142ce1a6b  660f6f156d2a2a00     movdqa   xmm2, xmmword ptr [rip + 0x2a2a6d]
0000000142ce1a73  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142ce1a78  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000142ce1a7d  440f294c2410         movaps   xmmword ptr [rsp + 0x10], xmm9
0000000142ce1a83  66440f6f0d64902900   movdqa   xmm9, xmmword ptr [rip + 0x299064]
0000000142ce1a8c  0f114120             movups   xmmword ptr [rcx + 0x20], xmm0
0000000142ce1a90  0f280d39917b00       movaps   xmm1, xmmword ptr [rip + 0x7b9139]
0000000142ce1a97  0f114930             movups   xmmword ptr [rcx + 0x30], xmm1
0000000142ce1a9b  0f28053e917b00       movaps   xmm0, xmmword ptr [rip + 0x7b913e]
0000000142ce1aa2  0f114140             movups   xmmword ptr [rcx + 0x40], xmm0
0000000142ce1aa6  0f280d13917b00       movaps   xmm1, xmmword ptr [rip + 0x7b9113]
0000000142ce1aad  0f114950             movups   xmmword ptr [rcx + 0x50], xmm1
0000000142ce1ab1  0f280518917b00       movaps   xmm0, xmmword ptr [rip + 0x7b9118]
0000000142ce1ab8  0f114160             movups   xmmword ptr [rcx + 0x60], xmm0
0000000142ce1abc  0f280d1d917b00       movaps   xmm1, xmmword ptr [rip + 0x7b911d]
0000000142ce1ac3  0f114970             movups   xmmword ptr [rcx + 0x70], xmm1
0000000142ce1ac7  0f280562917b00       movaps   xmm0, xmmword ptr [rip + 0x7b9162]
0000000142ce1ace  0f118180000000       movups   xmmword ptr [rcx + 0x80], xmm0
0000000142ce1ad5  0f280d64917b00       movaps   xmm1, xmmword ptr [rip + 0x7b9164]
0000000142ce1adc  0f118990000000       movups   xmmword ptr [rcx + 0x90], xmm1
0000000142ce1ae3  0f280566917b00       movaps   xmm0, xmmword ptr [rip + 0x7b9166]
0000000142ce1aea  0f1181a0000000       movups   xmmword ptr [rcx + 0xa0], xmm0
0000000142ce1af1  0f280d68917b00       movaps   xmm1, xmmword ptr [rip + 0x7b9168]
0000000142ce1af8  0f1189b0000000       movups   xmmword ptr [rcx + 0xb0], xmm1
0000000142ce1aff  0f28052a917b00       movaps   xmm0, xmmword ptr [rip + 0x7b912a]
0000000142ce1b06  0f1181c0000000       movups   xmmword ptr [rcx + 0xc0], xmm0
0000000142ce1b0d  0f280d2c917b00       movaps   xmm1, xmmword ptr [rip + 0x7b912c]
0000000142ce1b14  0f1189d0000000       movups   xmmword ptr [rcx + 0xd0], xmm1
0000000142ce1b1b  0f28052e917b00       movaps   xmm0, xmmword ptr [rip + 0x7b912e]
0000000142ce1b22  0f1181e0000000       movups   xmmword ptr [rcx + 0xe0], xmm0
0000000142ce1b29  0f280d30917b00       movaps   xmm1, xmmword ptr [rip + 0x7b9130]
0000000142ce1b30  0f1189f0000000       movups   xmmword ptr [rcx + 0xf0], xmm1
0000000142ce1b37  0f2805f2907b00       movaps   xmm0, xmmword ptr [rip + 0x7b90f2]
0000000142ce1b3e  0f118100010000       movups   xmmword ptr [rcx + 0x100], xmm0
0000000142ce1b45  0f280df4907b00       movaps   xmm1, xmmword ptr [rip + 0x7b90f4]
0000000142ce1b4c  0f118910010000       movups   xmmword ptr [rcx + 0x110], xmm1
0000000142ce1b53  0f2805f6907b00       movaps   xmm0, xmmword ptr [rip + 0x7b90f6]
0000000142ce1b5a  0f118120010000       movups   xmmword ptr [rcx + 0x120], xmm0
0000000142ce1b61  0f280df8907b00       movaps   xmm1, xmmword ptr [rip + 0x7b90f8]
0000000142ce1b68  0f118930010000       movups   xmmword ptr [rcx + 0x130], xmm1
0000000142ce1b6f  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142ce1b72  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142ce1b75  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142ce1b79  0f114910             movups   xmmword ptr [rcx + 0x10], xmm1
0000000142ce1b7d  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142ce1b81  660f6f0da7f46a00     movdqa   xmm1, xmmword ptr [rip + 0x6af4a7]
0000000142ce1b89  0f5d05008a2a00       minps    xmm0, xmmword ptr [rip + 0x2a8a00]
0000000142ce1b90  0f5fd0               maxps    xmm2, xmm0
0000000142ce1b93  0f119160010000       movups   xmmword ptr [rcx + 0x160], xmm2
0000000142ce1b9a  0f28057f913800       movaps   xmm0, xmmword ptr [rip + 0x38917f]
0000000142ce1ba1  0fc6d227             shufps   xmm2, xmm2, 0x27
0000000142ce1ba5  f30f10d0             movss    xmm2, xmm0
0000000142ce1ba9  410f28c1             movaps   xmm0, xmm9
0000000142ce1bad  0fc6d227             shufps   xmm2, xmm2, 0x27
0000000142ce1bb1  0f119160010000       movups   xmmword ptr [rcx + 0x160], xmm2
0000000142ce1bb8  0f54c2               andps    xmm0, xmm2
0000000142ce1bbb  0fc2c801             cmpltps  xmm1, xmm0
0000000142ce1bbf  660f6f0529472c00     movdqa   xmm0, xmmword ptr [rip + 0x2c4729]
0000000142ce1bc7  0f5ec2               divps    xmm0, xmm2
0000000142ce1bca  0f54c1               andps    xmm0, xmm1
0000000142ce1bcd  0f550d2c2e2a00       andnps   xmm1, xmmword ptr [rip + 0x2a2e2c]
0000000142ce1bd4  c781a401000000000000 mov      dword ptr [rcx + 0x1a4], 0
0000000142ce1bde  0f56c1               orps     xmm0, xmm1
0000000142ce1be1  0f118170010000       movups   xmmword ptr [rcx + 0x170], xmm0
0000000142ce1be8  4d85c0               test     r8, r8
0000000142ce1beb  7412                 je       0x142ce1bff
0000000142ce1bed  480fbf4240           movsx    rax, word ptr [rdx + 0x40]
0000000142ce1bf2  6683f8ff             cmp      ax, -1
0000000142ce1bf6  7407                 je       0x142ce1bff
0000000142ce1bf8  450fb70440           movzx    r8d, word ptr [r8 + rax*2]
0000000142ce1bfd  eb06                 jmp      0x142ce1c05
0000000142ce1bff  41b8ffffffff         mov      r8d, 0xffffffff
0000000142ce1c05  66448981a0010000     mov      word ptr [rcx + 0x1a0], r8w
0000000142ce1c0d  0f57ff               xorps    xmm7, xmm7
0000000142ce1c10  f30f105230           movss    xmm2, dword ptr [rdx + 0x30]
0000000142ce1c15  0f57ed               xorps    xmm5, xmm5
0000000142ce1c18  f30f100da47b2a00     movss    xmm1, dword ptr [rip + 0x2a7ba4]
0000000142ce1c20  0f2fd1               comiss   xmm2, xmm1
0000000142ce1c23  f30f106234           movss    xmm4, dword ptr [rdx + 0x34]
0000000142ce1c28  f30f1035b48e2900     movss    xmm6, dword ptr [rip + 0x298eb4]
0000000142ce1c30  0f861e010000         jbe      0x142ce1d54
0000000142ce1c36  0f2fe1               comiss   xmm4, xmm1
0000000142ce1c39  0f8615010000         jbe      0x142ce1d54
0000000142ce1c3f  f30f105a38           movss    xmm3, dword ptr [rdx + 0x38]
0000000142ce1c44  0f2fdf               comiss   xmm3, xmm7
0000000142ce1c47  0f8207010000         jb       0x142ce1d54
0000000142ce1c4d  0f28c2               movaps   xmm0, xmm2
0000000142ce1c50  f30f5cc4             subss    xmm0, xmm4
0000000142ce1c54  410f54c1             andps    xmm0, xmm9
0000000142ce1c58  0f2fd8               comiss   xmm3, xmm0
0000000142ce1c5b  7278                 jb       0x142ce1cd5
0000000142ce1c5d  0f2f1db4eb4200       comiss   xmm3, dword ptr [rip + 0x42ebb4]
0000000142ce1c64  726f                 jb       0x142ce1cd5
0000000142ce1c66  0f2fc1               comiss   xmm0, xmm1
0000000142ce1c69  730c                 jae      0x142ce1c77
0000000142ce1c6b  c781a401000002000000 mov      dword ptr [rcx + 0x1a4], 2
0000000142ce1c75  eb68                 jmp      0x142ce1cdf
0000000142ce1c77  f30f100d658e2900     movss    xmm1, dword ptr [rip + 0x298e65]
0000000142ce1c7f  0f28c4               movaps   xmm0, xmm4
0000000142ce1c82  f30f5ecb             divss    xmm1, xmm3
0000000142ce1c86  c781a401000003000000 mov      dword ptr [rcx + 0x1a4], 3
0000000142ce1c90  f30f5cc2             subss    xmm0, xmm2
0000000142ce1c94  f30f59db             mulss    xmm3, xmm3
0000000142ce1c98  0f28e9               movaps   xmm5, xmm1
0000000142ce1c9b  0f57f6               xorps    xmm6, xmm6
0000000142ce1c9e  f30f59e8             mulss    xmm5, xmm0
0000000142ce1ca2  f30f59c0             mulss    xmm0, xmm0
0000000142ce1ca6  f30f5cd8             subss    xmm3, xmm0
0000000142ce1caa  0f28c5               movaps   xmm0, xmm5
0000000142ce1cad  410f54c1             andps    xmm0, xmm9
0000000142ce1cb1  f30f59051fb49000     mulss    xmm0, dword ptr [rip + 0x90b41f]
0000000142ce1cb9  f30f5fdf             maxss    xmm3, xmm7
0000000142ce1cbd  f30f51f3             sqrtss   xmm6, xmm3
0000000142ce1cc1  f30f59f1             mulss    xmm6, xmm1
0000000142ce1cc5  0f2ff0               comiss   xmm6, xmm0
0000000142ce1cc8  731c                 jae      0x142ce1ce6
0000000142ce1cca  f30f1035128e2900     movss    xmm6, dword ptr [rip + 0x298e12]
0000000142ce1cd2  0f57ed               xorps    xmm5, xmm5
0000000142ce1cd5  c781a401000001000000 mov      dword ptr [rcx + 0x1a4], 1
0000000142ce1cdf  f30f5fd4             maxss    xmm2, xmm4
0000000142ce1ce3  0f28e2               movaps   xmm4, xmm2
0000000142ce1ce6  f30f104238           movss    xmm0, dword ptr [rdx + 0x38]
0000000142ce1ceb  f30f590505f32900     mulss    xmm0, dword ptr [rip + 0x29f305]
0000000142ce1cf3  f30f104a3c           movss    xmm1, dword ptr [rdx + 0x3c]
0000000142ce1cf8  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000142ce1cfc  f30f10d4             movss    xmm2, xmm4
0000000142ce1d00  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000142ce1d04  f30f10d0             movss    xmm2, xmm0
0000000142ce1d08  0fc6d227             shufps   xmm2, xmm2, 0x27
0000000142ce1d0c  f30f10d1             movss    xmm2, xmm1
0000000142ce1d10  0f28cd               movaps   xmm1, xmm5
0000000142ce1d13  0fc6d239             shufps   xmm2, xmm2, 0x39
0000000142ce1d17  0f291424             movaps   xmmword ptr [rsp], xmm2
0000000142ce1d1b  f30f5ece             divss    xmm1, xmm6
0000000142ce1d1f  48c744240800000000   mov      qword ptr [rsp + 8], 0
0000000142ce1d28  0f280424             movaps   xmm0, xmmword ptr [rsp]
0000000142ce1d2c  f30f10c5             movss    xmm0, xmm5
0000000142ce1d30  0f119180010000       movups   xmmword ptr [rcx + 0x180], xmm2
0000000142ce1d37  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ce1d3b  f30f10c1             movss    xmm0, xmm1
0000000142ce1d3f  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ce1d43  0f118190010000       movups   xmmword ptr [rcx + 0x190], xmm0
0000000142ce1d4a  0fb64242             movzx    eax, byte ptr [rdx + 0x42]
0000000142ce1d4e  8981a8010000         mov      dword ptr [rcx + 0x1a8], eax
0000000142ce1d54  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142ce1d59  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000142ce1d5e  440f284c2410         movaps   xmm9, xmmword ptr [rsp + 0x10]
0000000142ce1d64  4883c448             add      rsp, 0x48
0000000142ce1d68  c3                   ret      
