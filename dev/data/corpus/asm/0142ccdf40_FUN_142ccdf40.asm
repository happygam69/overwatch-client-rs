; 0x142ccdf40..0x142cce42c linear .pdata disassembly
0000000142ccdf40  488bc4               mov      rax, rsp
0000000142ccdf43  55                   push     rbp
0000000142ccdf44  53                   push     rbx
0000000142ccdf45  57                   push     rdi
0000000142ccdf46  488da848ffffff       lea      rbp, [rax - 0xb8]
0000000142ccdf4d  4881eca0010000       sub      rsp, 0x1a0
0000000142ccdf54  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142ccdf58  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142ccdf5c  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142ccdf61  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142ccdf66  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142ccdf6b  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142ccdf70  440f29a878ffffff     movaps   xmmword ptr [rax - 0x88], xmm13
0000000142ccdf78  440f29b068ffffff     movaps   xmmword ptr [rax - 0x98], xmm14
0000000142ccdf80  488b05b97fdf00       mov      rax, qword ptr [rip + 0xdf7fb9]
0000000142ccdf87  4833c4               xor      rax, rsp
0000000142ccdf8a  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142ccdf8e  488bda               mov      rbx, rdx
0000000142ccdf91  418b5038             mov      edx, dword ptr [r8 + 0x38]
0000000142ccdf95  85d2                 test     edx, edx
0000000142ccdf97  0f8ee9000000         jle      0x142cce086
0000000142ccdf9d  f30f104110           movss    xmm0, dword ptr [rcx + 0x10]
0000000142ccdfa2  33ff                 xor      edi, edi
0000000142ccdfa4  410f104910           movups   xmm1, xmmword ptr [r9 + 0x10]
0000000142ccdfa9  410f1010             movups   xmm2, xmmword ptr [r8]
0000000142ccdfad  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142ccdfb1  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ccdfb5  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142ccdfba  410f1001             movups   xmm0, xmmword ptr [r9]
0000000142ccdfbe  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ccdfc2  660f6f05f6004500     movdqa   xmm0, xmmword ptr [rip + 0x4500f6]
0000000142ccdfca  410f5f4050           maxps    xmm0, xmmword ptr [r8 + 0x50]
0000000142ccdfcf  48894580             mov      qword ptr [rbp - 0x80], rax
0000000142ccdfd3  410fb64072           movzx    eax, byte ptr [r8 + 0x72]
0000000142ccdfd8  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000142ccdfdd  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142ccdfe2  895588               mov      dword ptr [rbp - 0x78], edx
0000000142ccdfe5  488d542460           lea      rdx, [rsp + 0x60]
0000000142ccdfea  c744246801000000     mov      dword ptr [rsp + 0x68], 1
0000000142ccdff2  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000142ccdff6  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142ccdffb  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142ccdfff  0f5cca               subps    xmm1, xmm2
0000000142cce002  410f104040           movups   xmm0, xmmword ptr [r8 + 0x40]
0000000142cce007  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cce00b  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cce010  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cce014  0f2805e5692b00       movaps   xmm0, xmmword ptr [rip + 0x2b69e5]
0000000142cce01b  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cce020  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cce025  0f2805f4cc3900       movaps   xmm0, xmmword ptr [rip + 0x39ccf4]
0000000142cce02c  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cce031  0f2955c0             movaps   xmmword ptr [rbp - 0x40], xmm2
0000000142cce035  0f294de0             movaps   xmmword ptr [rbp - 0x20], xmm1
0000000142cce039  884500               mov      byte ptr [rbp], al
0000000142cce03c  c6450100             mov      byte ptr [rbp + 1], 0
0000000142cce040  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cce045  e816b4ffff           call     0x142cc9460
0000000142cce04a  84c0                 test     al, al
0000000142cce04c  0f8495030000         je       0x142cce3e7
0000000142cce052  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cce057  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142cce05c  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cce05f  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cce064  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cce068  b8ffffffff           mov      eax, 0xffffffff
0000000142cce06d  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142cce071  894330               mov      dword ptr [rbx + 0x30], eax
0000000142cce074  66894338             mov      word ptr [rbx + 0x38], ax
0000000142cce078  b001                 mov      al, 1
0000000142cce07a  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142cce07d  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142cce081  e963030000           jmp      0x142cce3e9
0000000142cce086  450f104910           movups   xmm9, xmmword ptr [r9 + 0x10]
0000000142cce08b  410f1020             movups   xmm4, xmmword ptr [r8]
0000000142cce08f  450f28d1             movaps   xmm10, xmm9
0000000142cce093  f3440f107110         movss    xmm14, dword ptr [rcx + 0x10]
0000000142cce099  0f28cc               movaps   xmm1, xmm4
0000000142cce09c  410f5c09             subps    xmm1, xmmword ptr [r9]
0000000142cce0a0  450fc6d1c9           shufps   xmm10, xmm9, 0xc9
0000000142cce0a5  450f28e9             movaps   xmm13, xmm9
0000000142cce0a9  410f28da             movaps   xmm3, xmm10
0000000142cce0ad  450fc6e9ff           shufps   xmm13, xmm9, 0xff
0000000142cce0b2  450fc6f600           shufps   xmm14, xmm14, 0
0000000142cce0b7  410f28ee             movaps   xmm5, xmm14
0000000142cce0bb  410f586850           addps    xmm5, xmmword ptr [r8 + 0x50]
0000000142cce0c0  0f59d9               mulps    xmm3, xmm1
0000000142cce0c3  0f28c1               movaps   xmm0, xmm1
0000000142cce0c6  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cce0ca  410f59c1             mulps    xmm0, xmm9
0000000142cce0ce  0f59ed               mulps    xmm5, xmm5
0000000142cce0d1  0f5cd8               subps    xmm3, xmm0
0000000142cce0d4  410f28c5             movaps   xmm0, xmm13
0000000142cce0d8  0f59c1               mulps    xmm0, xmm1
0000000142cce0db  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cce0df  0f58d8               addps    xmm3, xmm0
0000000142cce0e2  0f28c3               movaps   xmm0, xmm3
0000000142cce0e5  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cce0e9  410f59da             mulps    xmm3, xmm10
0000000142cce0ed  410f59c1             mulps    xmm0, xmm9
0000000142cce0f1  0f5cd8               subps    xmm3, xmm0
0000000142cce0f4  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cce0f8  0f58db               addps    xmm3, xmm3
0000000142cce0fb  0f58d9               addps    xmm3, xmm1
0000000142cce0fe  0f5c19               subps    xmm3, xmmword ptr [rcx]
0000000142cce101  0f28d3               movaps   xmm2, xmm3
0000000142cce104  0f59d3               mulps    xmm2, xmm3
0000000142cce107  0f28ca               movaps   xmm1, xmm2
0000000142cce10a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce10e  f30f58d1             addss    xmm2, xmm1
0000000142cce112  0f28c1               movaps   xmm0, xmm1
0000000142cce115  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce119  f30f58d0             addss    xmm2, xmm0
0000000142cce11d  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cce121  0fc2d501             cmpltps  xmm2, xmm5
0000000142cce125  0f50c2               movmskps eax, xmm2
0000000142cce128  83f80f               cmp      eax, 0xf
0000000142cce12b  7564                 jne      0x142cce191
0000000142cce12d  4180787200           cmp      byte ptr [r8 + 0x72], 0
0000000142cce132  0f84af020000         je       0x142cce3e7
0000000142cce138  410f105810           movups   xmm3, xmmword ptr [r8 + 0x10]
0000000142cce13d  0f5cdc               subps    xmm3, xmm4
0000000142cce140  0f28d3               movaps   xmm2, xmm3
0000000142cce143  0f59d3               mulps    xmm2, xmm3
0000000142cce146  0f28ca               movaps   xmm1, xmm2
0000000142cce149  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce14d  f30f58d1             addss    xmm2, xmm1
0000000142cce151  0f28c1               movaps   xmm0, xmm1
0000000142cce154  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce158  f30f58d0             addss    xmm2, xmm0
0000000142cce15c  0f2f15b5264400       comiss   xmm2, dword ptr [rip + 0x4426b5]
0000000142cce163  7617                 jbe      0x142cce17c
0000000142cce165  f30f100d77c92a00     movss    xmm1, dword ptr [rip + 0x2ac977]
0000000142cce16d  f30f51d2             sqrtss   xmm2, xmm2
0000000142cce171  f30f5eca             divss    xmm1, xmm2
0000000142cce175  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cce179  0f59d9               mulps    xmm3, xmm1
0000000142cce17c  0f1123               movups   xmmword ptr [rbx], xmm4
0000000142cce17f  33ff                 xor      edi, edi
0000000142cce181  0f115b10             movups   xmmword ptr [rbx + 0x10], xmm3
0000000142cce185  0f280574682b00       movaps   xmm0, xmmword ptr [rip + 0x2b6874]
0000000142cce18c  e9d7feffff           jmp      0x142cce068
0000000142cce191  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cce196  0f5ccc               subps    xmm1, xmm4
0000000142cce199  0f28c1               movaps   xmm0, xmm1
0000000142cce19c  0f28d1               movaps   xmm2, xmm1
0000000142cce19f  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cce1a3  410f59c1             mulps    xmm0, xmm9
0000000142cce1a7  410f59d2             mulps    xmm2, xmm10
0000000142cce1ab  0f5cd0               subps    xmm2, xmm0
0000000142cce1ae  0f28c1               movaps   xmm0, xmm1
0000000142cce1b1  410f59c5             mulps    xmm0, xmm13
0000000142cce1b5  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cce1b9  0f58d0               addps    xmm2, xmm0
0000000142cce1bc  0f28c2               movaps   xmm0, xmm2
0000000142cce1bf  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cce1c3  410f59d2             mulps    xmm2, xmm10
0000000142cce1c7  410f59c1             mulps    xmm0, xmm9
0000000142cce1cb  0f5cd0               subps    xmm2, xmm0
0000000142cce1ce  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cce1d2  0f58d2               addps    xmm2, xmm2
0000000142cce1d5  0f58d1               addps    xmm2, xmm1
0000000142cce1d8  0f28f2               movaps   xmm6, xmm2
0000000142cce1db  0f59f2               mulps    xmm6, xmm2
0000000142cce1de  0f28ce               movaps   xmm1, xmm6
0000000142cce1e1  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cce1e5  f30f58f1             addss    xmm6, xmm1
0000000142cce1e9  0f28c1               movaps   xmm0, xmm1
0000000142cce1ec  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce1f0  f30f58f0             addss    xmm6, xmm0
0000000142cce1f4  0f2f351d264400       comiss   xmm6, dword ptr [rip + 0x44261d]
0000000142cce1fb  0f86e6010000         jbe      0x142cce3e7
0000000142cce201  f30f103ddbc82a00     movss    xmm7, dword ptr [rip + 0x2ac8db]
0000000142cce209  66440f6f1d8e352b00   movdqa   xmm11, xmmword ptr [rip + 0x2b358e]
0000000142cce212  440f28c7             movaps   xmm8, xmm7
0000000142cce216  f30f51f6             sqrtss   xmm6, xmm6
0000000142cce21a  f3440f5ec6           divss    xmm8, xmm6
0000000142cce21f  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cce223  450fc6c000           shufps   xmm8, xmm8, 0
0000000142cce228  440f59c2             mulps    xmm8, xmm2
0000000142cce22c  410f28e0             movaps   xmm4, xmm8
0000000142cce230  0f59e3               mulps    xmm4, xmm3
0000000142cce233  0f28cc               movaps   xmm1, xmm4
0000000142cce236  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142cce23a  f30f58e1             addss    xmm4, xmm1
0000000142cce23e  0f28c1               movaps   xmm0, xmm1
0000000142cce241  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce245  f30f58e0             addss    xmm4, xmm0
0000000142cce249  0fc6e400             shufps   xmm4, xmm4, 0
0000000142cce24d  410f57e3             xorps    xmm4, xmm11
0000000142cce251  0f28d4               movaps   xmm2, xmm4
0000000142cce254  410f59d0             mulps    xmm2, xmm8
0000000142cce258  0f58d3               addps    xmm2, xmm3
0000000142cce25b  0f59d2               mulps    xmm2, xmm2
0000000142cce25e  0f28ca               movaps   xmm1, xmm2
0000000142cce261  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce265  f30f58d1             addss    xmm2, xmm1
0000000142cce269  0f28c1               movaps   xmm0, xmm1
0000000142cce26c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce270  f30f58d0             addss    xmm2, xmm0
0000000142cce274  0f28c5               movaps   xmm0, xmm5
0000000142cce277  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cce27b  0fc2c201             cmpltps  xmm0, xmm2
0000000142cce27f  0f50c0               movmskps eax, xmm0
0000000142cce282  83f80f               cmp      eax, 0xf
0000000142cce285  0f845c010000         je       0x142cce3e7
0000000142cce28b  0f5cea               subps    xmm5, xmm2
0000000142cce28e  0f51c5               sqrtps   xmm0, xmm5
0000000142cce291  0f5ce0               subps    xmm4, xmm0
0000000142cce294  0f28c4               movaps   xmm0, xmm4
0000000142cce297  0fc20561672b0001     cmpltps  xmm0, xmmword ptr [rip + 0x2b6761]
0000000142cce29f  0f50c0               movmskps eax, xmm0
0000000142cce2a2  83f80f               cmp      eax, 0xf
0000000142cce2a5  0f843c010000         je       0x142cce3e7
0000000142cce2ab  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cce2b0  0f59c6               mulps    xmm0, xmm6
0000000142cce2b3  0fc2c401             cmpltps  xmm0, xmm4
0000000142cce2b7  0f50c0               movmskps eax, xmm0
0000000142cce2ba  83f80f               cmp      eax, 0xf
0000000142cce2bd  0f8424010000         je       0x142cce3e7
0000000142cce2c3  0f28ec               movaps   xmm5, xmm4
0000000142cce2c6  410f59e8             mulps    xmm5, xmm8
0000000142cce2ca  0f58eb               addps    xmm5, xmm3
0000000142cce2cd  0f28d5               movaps   xmm2, xmm5
0000000142cce2d0  0f59d5               mulps    xmm2, xmm5
0000000142cce2d3  0f28ca               movaps   xmm1, xmm2
0000000142cce2d6  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce2da  f30f58d1             addss    xmm2, xmm1
0000000142cce2de  0f28c1               movaps   xmm0, xmm1
0000000142cce2e1  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce2e5  f30f58d0             addss    xmm2, xmm0
0000000142cce2e9  0f2f1528254400       comiss   xmm2, dword ptr [rip + 0x442528]
0000000142cce2f0  7611                 jbe      0x142cce303
0000000142cce2f2  f30f51d2             sqrtss   xmm2, xmm2
0000000142cce2f6  f30f5efa             divss    xmm7, xmm2
0000000142cce2fa  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142cce2fe  0f59ef               mulps    xmm5, xmm7
0000000142cce301  eb08                 jmp      0x142cce30b
0000000142cce303  410f28eb             movaps   xmm5, xmm11
0000000142cce307  410f57e8             xorps    xmm5, xmm8
0000000142cce30b  0f28d5               movaps   xmm2, xmm5
0000000142cce30e  33ff                 xor      edi, edi
0000000142cce310  410f59d6             mulps    xmm2, xmm14
0000000142cce314  0f5811               addps    xmm2, xmmword ptr [rcx]
0000000142cce317  0f28ca               movaps   xmm1, xmm2
0000000142cce31a  0f28c2               movaps   xmm0, xmm2
0000000142cce31d  410f59c2             mulps    xmm0, xmm10
0000000142cce321  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cce325  410f59c9             mulps    xmm1, xmm9
0000000142cce329  0f5cc8               subps    xmm1, xmm0
0000000142cce32c  0f28c2               movaps   xmm0, xmm2
0000000142cce32f  410f59c5             mulps    xmm0, xmm13
0000000142cce333  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cce337  0f58c8               addps    xmm1, xmm0
0000000142cce33a  0f28c1               movaps   xmm0, xmm1
0000000142cce33d  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cce341  410f59c1             mulps    xmm0, xmm9
0000000142cce345  410f59ca             mulps    xmm1, xmm10
0000000142cce349  0f5cc1               subps    xmm0, xmm1
0000000142cce34c  0f28cd               movaps   xmm1, xmm5
0000000142cce34f  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cce353  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cce357  0f58c0               addps    xmm0, xmm0
0000000142cce35a  0f58c2               addps    xmm0, xmm2
0000000142cce35d  410f5801             addps    xmm0, xmmword ptr [r9]
0000000142cce361  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cce364  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142cce369  0f59ca               mulps    xmm1, xmm2
0000000142cce36c  0f28da               movaps   xmm3, xmm2
0000000142cce36f  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cce373  0f28c3               movaps   xmm0, xmm3
0000000142cce376  0f59c5               mulps    xmm0, xmm5
0000000142cce379  0f5cc8               subps    xmm1, xmm0
0000000142cce37c  0f28c2               movaps   xmm0, xmm2
0000000142cce37f  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cce383  0f59c5               mulps    xmm0, xmm5
0000000142cce386  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cce38a  0f58c1               addps    xmm0, xmm1
0000000142cce38d  0f28c8               movaps   xmm1, xmm0
0000000142cce390  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cce394  0f59c3               mulps    xmm0, xmm3
0000000142cce397  0f59ca               mulps    xmm1, xmm2
0000000142cce39a  0f5cc8               subps    xmm1, xmm0
0000000142cce39d  660f6f054bc72a00     movdqa   xmm0, xmmword ptr [rip + 0x2ac74b]
0000000142cce3a5  0f54c6               andps    xmm0, xmm6
0000000142cce3a8  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cce3ac  0f58c9               addps    xmm1, xmm1
0000000142cce3af  0f58cd               addps    xmm1, xmm5
0000000142cce3b2  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cce3b6  660f6f0d722c6c00     movdqa   xmm1, xmmword ptr [rip + 0x6c2c72]
0000000142cce3be  0fc2c801             cmpltps  xmm1, xmm0
0000000142cce3c2  660f6f05267f2d00     movdqa   xmm0, xmmword ptr [rip + 0x2d7f26]
0000000142cce3ca  0f5ec6               divps    xmm0, xmm6
0000000142cce3cd  0f54c1               andps    xmm0, xmm1
0000000142cce3d0  0f550d29662b00       andnps   xmm1, xmmword ptr [rip + 0x2b6629]
0000000142cce3d7  0f56c1               orps     xmm0, xmm1
0000000142cce3da  0f59c4               mulps    xmm0, xmm4
0000000142cce3dd  410f5d4020           minps    xmm0, xmmword ptr [r8 + 0x20]
0000000142cce3e2  e981fcffff           jmp      0x142cce068
0000000142cce3e7  32c0                 xor      al, al
0000000142cce3e9  488b4d10             mov      rcx, qword ptr [rbp + 0x10]
0000000142cce3ed  4833cc               xor      rcx, rsp
0000000142cce3f0  e84b599fff           call     0x1426c3d40
0000000142cce3f5  4c8d9c24a0010000     lea      r11, [rsp + 0x1a0]
0000000142cce3fd  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cce402  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cce407  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cce40c  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cce411  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cce416  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cce41b  450f286b90           movaps   xmm13, xmmword ptr [r11 - 0x70]
0000000142cce420  450f287380           movaps   xmm14, xmmword ptr [r11 - 0x80]
0000000142cce425  498be3               mov      rsp, r11
0000000142cce428  5f                   pop      rdi
0000000142cce429  5b                   pop      rbx
0000000142cce42a  5d                   pop      rbp
0000000142cce42b  c3                   ret      
