; 0x142cfa960..0x142cfb4d6 linear .pdata disassembly
0000000142cfa960  4055                 push     rbp
0000000142cfa962  57                   push     rdi
0000000142cfa963  488dac24e8d4ffff     lea      rbp, [rsp - 0x2b18]
0000000142cfa96b  b8182c0000           mov      eax, 0x2c18
0000000142cfa970  e86b939cff           call     0x1426c3ce0
0000000142cfa975  482be0               sub      rsp, rax
0000000142cfa978  488b05c1b5dc00       mov      rax, qword ptr [rip + 0xdcb5c1]
0000000142cfa97f  4833c4               xor      rax, rsp
0000000142cfa982  488985902a0000       mov      qword ptr [rbp + 0x2a90], rax
0000000142cfa989  488b85582b0000       mov      rax, qword ptr [rbp + 0x2b58]
0000000142cfa990  4d8bd0               mov      r10, r8
0000000142cfa993  4863bd502b0000       movsxd   rdi, dword ptr [rbp + 0x2b50]
0000000142cfa99a  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cfa99f  488b85602b0000       mov      rax, qword ptr [rbp + 0x2b60]
0000000142cfa9a6  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cfa9ab  4c894c2438           mov      qword ptr [rsp + 0x38], r9
0000000142cfa9b0  4c89442450           mov      qword ptr [rsp + 0x50], r8
0000000142cfa9b5  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000142cfa9ba  85ff                 test     edi, edi
0000000142cfa9bc  0f84e80a0000         je       0x142cfb4aa
0000000142cfa9c2  410fb781f4000000     movzx    eax, word ptr [r9 + 0xf4]
0000000142cfa9ca  488d4d60             lea      rcx, [rbp + 0x60]
0000000142cfa9ce  498b5230             mov      rdx, qword ptr [r10 + 0x30]
0000000142cfa9d2  48899c24302c0000     mov      qword ptr [rsp + 0x2c30], rbx
0000000142cfa9da  4889b424102c0000     mov      qword ptr [rsp + 0x2c10], rsi
0000000142cfa9e2  4c89a424082c0000     mov      qword ptr [rsp + 0x2c08], r12
0000000142cfa9ea  4c89ac24002c0000     mov      qword ptr [rsp + 0x2c00], r13
0000000142cfa9f2  4c89b424f82b0000     mov      qword ptr [rsp + 0x2bf8], r14
0000000142cfa9fa  4c89bc24f02b0000     mov      qword ptr [rsp + 0x2bf0], r15
0000000142cfaa02  0f29b424e02b0000     movaps   xmmword ptr [rsp + 0x2be0], xmm6
0000000142cfaa0a  0f29bc24d02b0000     movaps   xmmword ptr [rsp + 0x2bd0], xmm7
0000000142cfaa12  6689442430           mov      word ptr [rsp + 0x30], ax
0000000142cfaa17  49634038             movsxd   rax, dword ptr [r8 + 0x38]
0000000142cfaa1b  4c8bc0               mov      r8, rax
0000000142cfaa1e  440f298424c02b0000   movaps   xmmword ptr [rsp + 0x2bc0], xmm8
0000000142cfaa27  49c1e008             shl      r8, 8
0000000142cfaa2b  440f299424a02b0000   movaps   xmmword ptr [rsp + 0x2ba0], xmm10
0000000142cfaa34  89442434             mov      dword ptr [rsp + 0x34], eax
0000000142cfaa38  e873382000           call     0x142efe2b0
0000000142cfaa3d  4c8b5c2438           mov      r11, qword ptr [rsp + 0x38]
0000000142cfaa42  4533c9               xor      r9d, r9d
0000000142cfaa45  f30f103d0be42b00     movss    xmm7, dword ptr [rip + 0x2be40b]
0000000142cfaa4d  b801000000           mov      eax, 1
0000000142cfaa52  f3440f1015b5288f00   movss    xmm10, dword ptr [rip + 0x8f28b5]
0000000142cfaa5b  8bd8                 mov      ebx, eax
0000000142cfaa5d  6644898d82000000     mov      word ptr [rbp + 0x82], r9w
0000000142cfaa65  4c8bff               mov      r15, rdi
0000000142cfaa68  410f1083c0000000     movups   xmm0, xmmword ptr [r11 + 0xc0]
0000000142cfaa70  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142cfaa74  6644898db2000000     mov      word ptr [rbp + 0xb2], r9w
0000000142cfaa7c  6644898de2000000     mov      word ptr [rbp + 0xe2], r9w
0000000142cfaa84  6644898d12010000     mov      word ptr [rbp + 0x112], r9w
0000000142cfaa8c  6644898d82010000     mov      word ptr [rbp + 0x182], r9w
0000000142cfaa94  6644898db2010000     mov      word ptr [rbp + 0x1b2], r9w
0000000142cfaa9c  6644898de2010000     mov      word ptr [rbp + 0x1e2], r9w
0000000142cfaaa4  6644898d12020000     mov      word ptr [rbp + 0x212], r9w
0000000142cfaaac  6644898d82020000     mov      word ptr [rbp + 0x282], r9w
0000000142cfaab4  6644898db2020000     mov      word ptr [rbp + 0x2b2], r9w
0000000142cfaabc  6644898de2020000     mov      word ptr [rbp + 0x2e2], r9w
0000000142cfaac4  6644898d12030000     mov      word ptr [rbp + 0x312], r9w
0000000142cfaacc  48897c2448           mov      qword ptr [rsp + 0x48], rdi
0000000142cfaad1  483bf8               cmp      rdi, rax
0000000142cfaad4  7e7e                 jle      0x142cfab54
0000000142cfaad6  448bc8               mov      r9d, eax
0000000142cfaad9  4c8d5510             lea      r10, [rbp + 0x10]
0000000142cfaadd  8bd0                 mov      edx, eax
0000000142cfaadf  4d8d83c0010000       lea      r8, [r11 + 0x1c0]
0000000142cfaae6  4883fa03             cmp      rdx, 3
0000000142cfaaea  7d68                 jge      0x142cfab54
0000000142cfaaec  4885d2               test     rdx, rdx
0000000142cfaaef  7e43                 jle      0x142cfab34
0000000142cfaaf1  410f1020             movups   xmm4, xmmword ptr [r8]
0000000142cfaaf5  488d4500             lea      rax, [rbp]
0000000142cfaaf9  0f28df               movaps   xmm3, xmm7
0000000142cfaafc  488bca               mov      rcx, rdx
0000000142cfaaff  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cfab02  4883c010             add      rax, 0x10
0000000142cfab06  0f59d4               mulps    xmm2, xmm4
0000000142cfab09  0f28ca               movaps   xmm1, xmm2
0000000142cfab0c  0f28c2               movaps   xmm0, xmm2
0000000142cfab0f  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cfab13  0fc6c200             shufps   xmm0, xmm2, 0
0000000142cfab17  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142cfab1b  0f58c8               addps    xmm1, xmm0
0000000142cfab1e  0f58ca               addps    xmm1, xmm2
0000000142cfab21  f30f5fcb             maxss    xmm1, xmm3
0000000142cfab25  0f28d9               movaps   xmm3, xmm1
0000000142cfab28  4883e901             sub      rcx, 1
0000000142cfab2c  75d1                 jne      0x142cfaaff
0000000142cfab2e  410f2fca             comiss   xmm1, xmm10
0000000142cfab32  7311                 jae      0x142cfab45
0000000142cfab34  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cfab38  ffc3                 inc      ebx
0000000142cfab3a  48ffc2               inc      rdx
0000000142cfab3d  410f1102             movups   xmmword ptr [r10], xmm0
0000000142cfab41  4983c210             add      r10, 0x10
0000000142cfab45  49ffc1               inc      r9
0000000142cfab48  4981c000010000       add      r8, 0x100
0000000142cfab4f  4d3bcf               cmp      r9, r15
0000000142cfab52  7c92                 jl       0x142cfaae6
0000000142cfab54  c745f820000000       mov      dword ptr [rbp - 8], 0x20
0000000142cfab5b  4c8d742470           lea      r14, [rsp + 0x70]
0000000142cfab60  4c8975f0             mov      qword ptr [rbp - 0x10], r14
0000000142cfab64  4c8d0595fe2700       lea      r8, [rip + 0x27fe95]
0000000142cfab6b  897dfc               mov      dword ptr [rbp - 4], edi
0000000142cfab6e  83ff20               cmp      edi, 0x20
0000000142cfab71  7e25                 jle      0x142cfab98
0000000142cfab73  8d0cbd00000000       lea      ecx, [rdi*4]
0000000142cfab7a  897df8               mov      dword ptr [rbp - 8], edi
0000000142cfab7d  4533c9               xor      r9d, r9d
0000000142cfab80  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cfab85  ba10000000           mov      edx, 0x10
0000000142cfab8a  e85133fbff           call     0x142cadee0
0000000142cfab8f  4c8bf0               mov      r14, rax
0000000142cfab92  488945f0             mov      qword ptr [rbp - 0x10], rax
0000000142cfab96  eb04                 jmp      0x142cfab9c
0000000142cfab98  85ff                 test     edi, edi
0000000142cfab9a  7e1d                 jle      0x142cfabb9
0000000142cfab9c  4c8bc7               mov      r8, rdi
0000000142cfab9f  baffffffff           mov      edx, 0xffffffff
0000000142cfaba4  49c1e002             shl      r8, 2
0000000142cfaba8  498bce               mov      rcx, r14
0000000142cfabab  e8a03d2000           call     0x142efe950
0000000142cfabb0  4c8b5c2438           mov      r11, qword ptr [rsp + 0x38]
0000000142cfabb5  4c8b75f0             mov      r14, qword ptr [rbp - 0x10]
0000000142cfabb9  f3440f1005565c4100   movss    xmm8, dword ptr [rip + 0x415c56]
0000000142cfabc2  4533d2               xor      r10d, r10d
0000000142cfabc5  f30f102d17ff2700     movss    xmm5, dword ptr [rip + 0x27ff17]
0000000142cfabcd  458be2               mov      r12d, r10d
0000000142cfabd0  0f2825299e2800       movaps   xmm4, xmmword ptr [rip + 0x289e29]
0000000142cfabd7  0f57f6               xorps    xmm6, xmm6
0000000142cfabda  4c63eb               movsxd   r13, ebx
0000000142cfabdd  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000142cfabe2  4d85ed               test     r13, r13
0000000142cfabe5  7e16                 jle      0x142cfabfd
0000000142cfabe7  488d4530             lea      rax, [rbp + 0x30]
0000000142cfabeb  498bcd               mov      rcx, r13
0000000142cfabee  6690                 nop      
0000000142cfabf0  0f1120               movups   xmmword ptr [rax], xmm4
0000000142cfabf3  488d4010             lea      rax, [rax + 0x10]
0000000142cfabf7  4883e901             sub      rcx, 1
0000000142cfabfb  75f3                 jne      0x142cfabf0
0000000142cfabfd  4032f6               xor      sil, sil
0000000142cfac00  498bfa               mov      rdi, r10
0000000142cfac03  4d85ff               test     r15, r15
0000000142cfac06  0f8edb020000         jle      0x142cfaee7
0000000142cfac0c  4981c3c0000000       add      r11, 0xc0
0000000142cfac13  0f1f4000             nop      dword ptr [rax]
0000000142cfac17  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfac20  0f28df               movaps   xmm3, xmm7
0000000142cfac23  458bca               mov      r9d, r10d
0000000142cfac26  4d8bc2               mov      r8, r10
0000000142cfac29  418bd2               mov      edx, r10d
0000000142cfac2c  498bca               mov      rcx, r10
0000000142cfac2f  4983fd04             cmp      r13, 4
0000000142cfac33  0f8c85010000         jl       0x142cfadbe
0000000142cfac39  498d5dfd             lea      rbx, [r13 - 3]
0000000142cfac3d  b802000000           mov      eax, 2
0000000142cfac42  4c8d5510             lea      r10, [rbp + 0x10]
0000000142cfac46  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cfac50  410f1062f0           movups   xmm4, xmmword ptr [r10 - 0x10]
0000000142cfac55  0f28d4               movaps   xmm2, xmm4
0000000142cfac58  0f59d4               mulps    xmm2, xmm4
0000000142cfac5b  0f28ca               movaps   xmm1, xmm2
0000000142cfac5e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfac62  f30f58d1             addss    xmm2, xmm1
0000000142cfac66  0f28c1               movaps   xmm0, xmm1
0000000142cfac69  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfac6d  f30f58d0             addss    xmm2, xmm0
0000000142cfac71  0f2ed6               ucomiss  xmm2, xmm6
0000000142cfac74  742d                 je       0x142cfaca3
0000000142cfac76  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cfac7a  0f59cc               mulps    xmm1, xmm4
0000000142cfac7d  0f28d1               movaps   xmm2, xmm1
0000000142cfac80  0f28c1               movaps   xmm0, xmm1
0000000142cfac83  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cfac87  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cfac8b  0f58d0               addps    xmm2, xmm0
0000000142cfac8e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cfac92  0f58d1               addps    xmm2, xmm1
0000000142cfac95  0f2fd3               comiss   xmm2, xmm3
0000000142cfac98  7609                 jbe      0x142cfaca3
0000000142cfac9a  0f28da               movaps   xmm3, xmm2
0000000142cfac9d  448bca               mov      r9d, edx
0000000142cfaca0  4c8bc1               mov      r8, rcx
0000000142cfaca3  410f1022             movups   xmm4, xmmword ptr [r10]
0000000142cfaca7  0f28d4               movaps   xmm2, xmm4
0000000142cfacaa  0f59d4               mulps    xmm2, xmm4
0000000142cfacad  0f28ca               movaps   xmm1, xmm2
0000000142cfacb0  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfacb4  f30f58d1             addss    xmm2, xmm1
0000000142cfacb8  0f28c1               movaps   xmm0, xmm1
0000000142cfacbb  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfacbf  f30f58d0             addss    xmm2, xmm0
0000000142cfacc3  0f2ed6               ucomiss  xmm2, xmm6
0000000142cfacc6  742f                 je       0x142cfacf7
0000000142cfacc8  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cfaccc  0f59cc               mulps    xmm1, xmm4
0000000142cfaccf  0f28d1               movaps   xmm2, xmm1
0000000142cfacd2  0f28c1               movaps   xmm0, xmm1
0000000142cfacd5  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cfacd9  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cfacdd  0f58d0               addps    xmm2, xmm0
0000000142cface0  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cface4  0f58d1               addps    xmm2, xmm1
0000000142cface7  0f2fd3               comiss   xmm2, xmm3
0000000142cfacea  760b                 jbe      0x142cfacf7
0000000142cfacec  0f28da               movaps   xmm3, xmm2
0000000142cfacef  448d48ff             lea      r9d, [rax - 1]
0000000142cfacf3  4c8d4101             lea      r8, [rcx + 1]
0000000142cfacf7  410f106210           movups   xmm4, xmmword ptr [r10 + 0x10]
0000000142cfacfc  0f28d4               movaps   xmm2, xmm4
0000000142cfacff  0f59d4               mulps    xmm2, xmm4
0000000142cfad02  0f28ca               movaps   xmm1, xmm2
0000000142cfad05  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfad09  f30f58d1             addss    xmm2, xmm1
0000000142cfad0d  0f28c1               movaps   xmm0, xmm1
0000000142cfad10  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfad14  f30f58d0             addss    xmm2, xmm0
0000000142cfad18  0f2ed6               ucomiss  xmm2, xmm6
0000000142cfad1b  742e                 je       0x142cfad4b
0000000142cfad1d  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cfad21  0f59cc               mulps    xmm1, xmm4
0000000142cfad24  0f28d1               movaps   xmm2, xmm1
0000000142cfad27  0f28c1               movaps   xmm0, xmm1
0000000142cfad2a  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cfad2e  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cfad32  0f58d0               addps    xmm2, xmm0
0000000142cfad35  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cfad39  0f58d1               addps    xmm2, xmm1
0000000142cfad3c  0f2fd3               comiss   xmm2, xmm3
0000000142cfad3f  760a                 jbe      0x142cfad4b
0000000142cfad41  0f28da               movaps   xmm3, xmm2
0000000142cfad44  4c8d4102             lea      r8, [rcx + 2]
0000000142cfad48  448bc8               mov      r9d, eax
0000000142cfad4b  410f106220           movups   xmm4, xmmword ptr [r10 + 0x20]
0000000142cfad50  0f28d4               movaps   xmm2, xmm4
0000000142cfad53  0f59d4               mulps    xmm2, xmm4
0000000142cfad56  0f28ca               movaps   xmm1, xmm2
0000000142cfad59  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfad5d  f30f58d1             addss    xmm2, xmm1
0000000142cfad61  0f28c1               movaps   xmm0, xmm1
0000000142cfad64  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfad68  f30f58d0             addss    xmm2, xmm0
0000000142cfad6c  0f2ed6               ucomiss  xmm2, xmm6
0000000142cfad6f  742f                 je       0x142cfada0
0000000142cfad71  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cfad75  0f59cc               mulps    xmm1, xmm4
0000000142cfad78  0f28d1               movaps   xmm2, xmm1
0000000142cfad7b  0f28c1               movaps   xmm0, xmm1
0000000142cfad7e  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cfad82  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cfad86  0f58d0               addps    xmm2, xmm0
0000000142cfad89  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cfad8d  0f58d1               addps    xmm2, xmm1
0000000142cfad90  0f2fd3               comiss   xmm2, xmm3
0000000142cfad93  760b                 jbe      0x142cfada0
0000000142cfad95  0f28da               movaps   xmm3, xmm2
0000000142cfad98  448d4801             lea      r9d, [rax + 1]
0000000142cfad9c  4c8d4103             lea      r8, [rcx + 3]
0000000142cfada0  83c204               add      edx, 4
0000000142cfada3  83c004               add      eax, 4
0000000142cfada6  4883c104             add      rcx, 4
0000000142cfadaa  4983c240             add      r10, 0x40
0000000142cfadae  483bcb               cmp      rcx, rbx
0000000142cfadb1  0f8c99feffff         jl       0x142cfac50
0000000142cfadb7  493bcd               cmp      rcx, r13
0000000142cfadba  7c07                 jl       0x142cfadc3
0000000142cfadbc  eb73                 jmp      0x142cfae31
0000000142cfadbe  4d85ed               test     r13, r13
0000000142cfadc1  7e71                 jle      0x142cfae34
0000000142cfadc3  488bc1               mov      rax, rcx
0000000142cfadc6  4c8d5500             lea      r10, [rbp]
0000000142cfadca  48c1e004             shl      rax, 4
0000000142cfadce  4c03d0               add      r10, rax
0000000142cfadd1  410f1022             movups   xmm4, xmmword ptr [r10]
0000000142cfadd5  0f28d4               movaps   xmm2, xmm4
0000000142cfadd8  0f59d4               mulps    xmm2, xmm4
0000000142cfaddb  0f28ca               movaps   xmm1, xmm2
0000000142cfadde  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfade2  f30f58d1             addss    xmm2, xmm1
0000000142cfade6  0f28c1               movaps   xmm0, xmm1
0000000142cfade9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfaded  f30f58d0             addss    xmm2, xmm0
0000000142cfadf1  0f2ed6               ucomiss  xmm2, xmm6
0000000142cfadf4  742d                 je       0x142cfae23
0000000142cfadf6  410f100b             movups   xmm1, xmmword ptr [r11]
0000000142cfadfa  0f59cc               mulps    xmm1, xmm4
0000000142cfadfd  0f28d1               movaps   xmm2, xmm1
0000000142cfae00  0f28c1               movaps   xmm0, xmm1
0000000142cfae03  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cfae07  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cfae0b  0f58d0               addps    xmm2, xmm0
0000000142cfae0e  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cfae12  0f58d1               addps    xmm2, xmm1
0000000142cfae15  0f2fd3               comiss   xmm2, xmm3
0000000142cfae18  7609                 jbe      0x142cfae23
0000000142cfae1a  0f28da               movaps   xmm3, xmm2
0000000142cfae1d  448bca               mov      r9d, edx
0000000142cfae20  4c8bc1               mov      r8, rcx
0000000142cfae23  ffc2                 inc      edx
0000000142cfae25  48ffc1               inc      rcx
0000000142cfae28  4983c210             add      r10, 0x10
0000000142cfae2c  493bcd               cmp      rcx, r13
0000000142cfae2f  7ca0                 jl       0x142cfadd1
0000000142cfae31  4533d2               xor      r10d, r10d
0000000142cfae34  4d03c0               add      r8, r8
0000000142cfae37  420f1044c530         movups   xmm0, xmmword ptr [rbp + r8*8 + 0x30]
0000000142cfae3d  410f5803             addps    xmm0, xmmword ptr [r11]
0000000142cfae41  420f1144c530         movups   xmmword ptr [rbp + r8*8 + 0x30], xmm0
0000000142cfae47  453b0cbe             cmp      r9d, dword ptr [r14 + rdi*4]
0000000142cfae4b  740b                 je       0x142cfae58
0000000142cfae4d  45890cbe             mov      dword ptr [r14 + rdi*4], r9d
0000000142cfae51  40b601               mov      sil, 1
0000000142cfae54  4c8b75f0             mov      r14, qword ptr [rbp - 0x10]
0000000142cfae58  48ffc7               inc      rdi
0000000142cfae5b  4981c300010000       add      r11, 0x100
0000000142cfae62  493bff               cmp      rdi, r15
0000000142cfae65  0f8cb5fdffff         jl       0x142cfac20
0000000142cfae6b  0f28258e9b2800       movaps   xmm4, xmmword ptr [rip + 0x289b8e]
0000000142cfae72  4084f6               test     sil, sil
0000000142cfae75  7470                 je       0x142cfaee7
0000000142cfae77  4d85ed               test     r13, r13
0000000142cfae7a  7e59                 jle      0x142cfaed5
0000000142cfae7c  498bc2               mov      rax, r10
0000000142cfae7f  498bcd               mov      rcx, r13
0000000142cfae82  0f105c0530           movups   xmm3, xmmword ptr [rbp + rax + 0x30]
0000000142cfae87  0f28d3               movaps   xmm2, xmm3
0000000142cfae8a  0f59d3               mulps    xmm2, xmm3
0000000142cfae8d  0f28ca               movaps   xmm1, xmm2
0000000142cfae90  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cfae94  f30f58d1             addss    xmm2, xmm1
0000000142cfae98  0f28c1               movaps   xmm0, xmm1
0000000142cfae9b  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cfae9f  f30f58d0             addss    xmm2, xmm0
0000000142cfaea3  410f2fd0             comiss   xmm2, xmm8
0000000142cfaea7  761d                 jbe      0x142cfaec6
0000000142cfaea9  0f57c9               xorps    xmm1, xmm1
0000000142cfaeac  f30f51d2             sqrtss   xmm2, xmm2
0000000142cfaeb0  f30f10cd             movss    xmm1, xmm5
0000000142cfaeb4  f30f5eca             divss    xmm1, xmm2
0000000142cfaeb8  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cfaebc  0f59cb               mulps    xmm1, xmm3
0000000142cfaebf  0f114c0500           movups   xmmword ptr [rbp + rax], xmm1
0000000142cfaec4  eb05                 jmp      0x142cfaecb
0000000142cfaec6  0f11640500           movups   xmmword ptr [rbp + rax], xmm4
0000000142cfaecb  4883c010             add      rax, 0x10
0000000142cfaecf  4883e901             sub      rcx, 1
0000000142cfaed3  75ad                 jne      0x142cfae82
0000000142cfaed5  4c8b5c2438           mov      r11, qword ptr [rsp + 0x38]
0000000142cfaeda  41ffc4               inc      r12d
0000000142cfaedd  4183fc04             cmp      r12d, 4
0000000142cfaee1  0f8cfbfcffff         jl       0x142cfabe2
0000000142cfaee7  48c7856812000040000000 mov      qword ptr [rbp + 0x1268], 0x40
0000000142cfaef2  488d8560060000       lea      rax, [rbp + 0x660]
0000000142cfaef9  48898560120000       mov      qword ptr [rbp + 0x1260], rax
0000000142cfaf00  488d8570120000       lea      rax, [rbp + 0x1270]
0000000142cfaf07  488985701e0000       mov      qword ptr [rbp + 0x1e70], rax
0000000142cfaf0e  488d85801e0000       lea      rax, [rbp + 0x1e80]
0000000142cfaf15  488985802a0000       mov      qword ptr [rbp + 0x2a80], rax
0000000142cfaf1c  48c785781e000040000000 mov      qword ptr [rbp + 0x1e78], 0x40
0000000142cfaf27  48c785882a000040000000 mov      qword ptr [rbp + 0x2a88], 0x40
0000000142cfaf32  4d85ff               test     r15, r15
0000000142cfaf35  0f8e3e010000         jle      0x142cfb079
0000000142cfaf3b  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
0000000142cfaf40  4c8d2db9fa2700       lea      r13, [rip + 0x27fab9]
0000000142cfaf47  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000142cfaf4c  4981c7f6000000       add      r15, 0xf6
0000000142cfaf53  440f298c24b02b0000   movaps   xmmword ptr [rsp + 0x2bb0], xmm9
0000000142cfaf5c  4d8be2               mov      r12, r10
0000000142cfaf5f  90                   nop      
0000000142cfaf60  418bf2               mov      esi, r10d
0000000142cfaf63  66453b17             cmp      r10w, word ptr [r15]
0000000142cfaf67  0f8de4000000         jge      0x142cfb051
0000000142cfaf6d  4b6304a6             movsxd   rax, dword ptr [r14 + r12*4]
0000000142cfaf71  488d9d60060000       lea      rbx, [rbp + 0x660]
0000000142cfaf78  4869c8100c0000       imul     rcx, rax, 0xc10
0000000142cfaf7f  498dbf0affffff       lea      rdi, [r15 - 0xf6]
0000000142cfaf86  4803d9               add      rbx, rcx
0000000142cfaf89  0f1f8000000000       nop      dword ptr [rax]
0000000142cfaf90  8b8b080c0000         mov      ecx, dword ptr [rbx + 0xc08]
0000000142cfaf96  0f103f               movups   xmm7, xmmword ptr [rdi]
0000000142cfaf99  440f104710           movups   xmm8, xmmword ptr [rdi + 0x10]
0000000142cfaf9e  440f104f20           movups   xmm9, xmmword ptr [rdi + 0x20]
0000000142cfafa3  398b0c0c0000         cmp      dword ptr [rbx + 0xc0c], ecx
0000000142cfafa9  755d                 jne      0x142cfb008
0000000142cfafab  8d0409               lea      eax, [rcx + rcx]
0000000142cfafae  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cfafb3  8d0c49               lea      ecx, [rcx + rcx*2]
0000000142cfafb6  8983080c0000         mov      dword ptr [rbx + 0xc08], eax
0000000142cfafbc  c1e105               shl      ecx, 5
0000000142cfafbf  4533c9               xor      r9d, r9d
0000000142cfafc2  4d8bc5               mov      r8, r13
0000000142cfafc5  ba10000000           mov      edx, 0x10
0000000142cfafca  e8112ffbff           call     0x142cadee0
0000000142cfafcf  48638b0c0c0000       movsxd   rcx, dword ptr [rbx + 0xc0c]
0000000142cfafd6  4c8bf0               mov      r14, rax
0000000142cfafd9  488b93000c0000       mov      rdx, qword ptr [rbx + 0xc00]
0000000142cfafe0  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142cfafe4  488bc8               mov      rcx, rax
0000000142cfafe7  49c1e004             shl      r8, 4
0000000142cfafeb  e8c0322000           call     0x142efe2b0
0000000142cfaff0  488b8b000c0000       mov      rcx, qword ptr [rbx + 0xc00]
0000000142cfaff7  483bcb               cmp      rcx, rbx
0000000142cfaffa  7405                 je       0x142cfb001
0000000142cfaffc  e8ff2efbff           call     0x142cadf00
0000000142cfb001  4c89b3000c0000       mov      qword ptr [rbx + 0xc00], r14
0000000142cfb008  4863830c0c0000       movsxd   rax, dword ptr [rbx + 0xc0c]
0000000142cfb00f  ffc6                 inc      esi
0000000142cfb011  4883c730             add      rdi, 0x30
0000000142cfb015  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfb019  488b83000c0000       mov      rax, qword ptr [rbx + 0xc00]
0000000142cfb020  4803c9               add      rcx, rcx
0000000142cfb023  0f113cc8             movups   xmmword ptr [rax + rcx*8], xmm7
0000000142cfb027  440f1144c810         movups   xmmword ptr [rax + rcx*8 + 0x10], xmm8
0000000142cfb02d  440f114cc820         movups   xmmword ptr [rax + rcx*8 + 0x20], xmm9
0000000142cfb033  ff830c0c0000         inc      dword ptr [rbx + 0xc0c]
0000000142cfb039  410fbf07             movsx    eax, word ptr [r15]
0000000142cfb03d  3bf0                 cmp      esi, eax
0000000142cfb03f  0f8c4bffffff         jl       0x142cfaf90
0000000142cfb045  4c8b75f0             mov      r14, qword ptr [rbp - 0x10]
0000000142cfb049  4533d2               xor      r10d, r10d
0000000142cfb04c  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000142cfb051  49ffc4               inc      r12
0000000142cfb054  4981c700010000       add      r15, 0x100
0000000142cfb05b  4c3be0               cmp      r12, rax
0000000142cfb05e  0f8cfcfeffff         jl       0x142cfaf60
0000000142cfb064  440f288c24b02b0000   movaps   xmm9, xmmword ptr [rsp + 0x2bb0]
0000000142cfb06d  0f28258c992800       movaps   xmm4, xmmword ptr [rip + 0x28998c]
0000000142cfb074  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
0000000142cfb079  440f288424c02b0000   movaps   xmm8, xmmword ptr [rsp + 0x2bc0]
0000000142cfb082  458bf2               mov      r14d, r10d
0000000142cfb085  0f28bc24d02b0000     movaps   xmm7, xmmword ptr [rsp + 0x2bd0]
0000000142cfb08d  4d85ed               test     r13, r13
0000000142cfb090  0f8ec9000000         jle      0x142cfb15f
0000000142cfb096  440fb77c2430         movzx    r15d, word ptr [rsp + 0x30]
0000000142cfb09c  488dbd60120000       lea      rdi, [rbp + 0x1260]
0000000142cfb0a3  488d7500             lea      rsi, [rbp]
0000000142cfb0a7  488d9d40040000       lea      rbx, [rbp + 0x440]
0000000142cfb0ae  6690                 nop      
0000000142cfb0b0  448b470c             mov      r8d, dword ptr [rdi + 0xc]
0000000142cfb0b4  4585c0               test     r8d, r8d
0000000142cfb0b7  0f848d000000         je       0x142cfb14a
0000000142cfb0bd  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cfb0c0  488d8b20ffffff       lea      rcx, [rbx - 0xe0]
0000000142cfb0c7  488b17               mov      rdx, qword ptr [rdi]
0000000142cfb0ca  41ffc6               inc      r14d
0000000142cfb0cd  0f1163f0             movups   xmmword ptr [rbx - 0x10], xmm4
0000000142cfb0d1  0f1123               movups   xmmword ptr [rbx], xmm4
0000000142cfb0d4  44895310             mov      dword ptr [rbx + 0x10], r10d
0000000142cfb0d8  6644895316           mov      word ptr [rbx + 0x16], r10w
0000000142cfb0dd  4489933cffffff       mov      dword ptr [rbx - 0xc4], r10d
0000000142cfb0e4  4c899330ffffff       mov      qword ptr [rbx - 0xd0], r10
0000000142cfb0eb  c78340ffffff00000100 mov      dword ptr [rbx - 0xc0], 0x10000
0000000142cfb0f5  4489936cffffff       mov      dword ptr [rbx - 0x94], r10d
0000000142cfb0fc  4c899360ffffff       mov      qword ptr [rbx - 0xa0], r10
0000000142cfb103  c78370ffffff00000100 mov      dword ptr [rbx - 0x90], 0x10000
0000000142cfb10d  4489539c             mov      dword ptr [rbx - 0x64], r10d
0000000142cfb111  4c895390             mov      qword ptr [rbx - 0x70], r10
0000000142cfb115  c743a000000100       mov      dword ptr [rbx - 0x60], 0x10000
0000000142cfb11c  448953cc             mov      dword ptr [rbx - 0x34], r10d
0000000142cfb120  4c8953c0             mov      qword ptr [rbx - 0x40], r10
0000000142cfb124  c743d000000100       mov      dword ptr [rbx - 0x30], 0x10000
0000000142cfb12b  0f1143e0             movups   xmmword ptr [rbx - 0x20], xmm0
0000000142cfb12f  6644897b14           mov      word ptr [rbx + 0x14], r15w
0000000142cfb134  4881c300010000       add      rbx, 0x100
0000000142cfb13b  e8205f0200           call     0x142d21060
0000000142cfb140  0f2825b9982800       movaps   xmm4, xmmword ptr [rip + 0x2898b9]
0000000142cfb147  4533d2               xor      r10d, r10d
0000000142cfb14a  4883c610             add      rsi, 0x10
0000000142cfb14e  4881c7100c0000       add      rdi, 0xc10
0000000142cfb155  4983ed01             sub      r13, 1
0000000142cfb159  0f8551ffffff         jne      0x142cfb0b0
0000000142cfb15f  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cfb164  48637c2434           movsxd   rdi, dword ptr [rsp + 0x34]
0000000142cfb169  45897538             mov      dword ptr [r13 + 0x38], r14d
0000000142cfb16d  413bfe               cmp      edi, r14d
0000000142cfb170  7441                 je       0x142cfb1b3
0000000142cfb172  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cfb177  4885db               test     rbx, rbx
0000000142cfb17a  7408                 je       0x142cfb184
0000000142cfb17c  488bcb               mov      rcx, rbx
0000000142cfb17f  e89c9a99ff           call     0x142694c20
0000000142cfb184  498b5530             mov      rdx, qword ptr [r13 + 0x30]
0000000142cfb188  448bc7               mov      r8d, edi
0000000142cfb18b  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cfb190  e8ab58fcff           call     0x142cc0a40
0000000142cfb195  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cfb19a  418bd6               mov      edx, r14d
0000000142cfb19d  e89e35fcff           call     0x142cbe740
0000000142cfb1a2  49894530             mov      qword ptr [r13 + 0x30], rax
0000000142cfb1a6  4885db               test     rbx, rbx
0000000142cfb1a9  7408                 je       0x142cfb1b3
0000000142cfb1ab  488bcb               mov      rcx, rbx
0000000142cfb1ae  e89d9a99ff           call     0x142694c50
0000000142cfb1b3  498b4d30             mov      rcx, qword ptr [r13 + 0x30]
0000000142cfb1b7  488d9560030000       lea      rdx, [rbp + 0x360]
0000000142cfb1be  4d63e6               movsxd   r12, r14d
0000000142cfb1c1  4d8bc4               mov      r8, r12
0000000142cfb1c4  49c1e008             shl      r8, 8
0000000142cfb1c8  e8e3302000           call     0x142efe2b0
0000000142cfb1cd  66c74424300000       mov      word ptr [rsp + 0x30], 0
0000000142cfb1d4  4c8bff               mov      r15, rdi
0000000142cfb1d7  c644243200           mov      byte ptr [rsp + 0x32], 0
0000000142cfb1dc  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cfb1e1  4585f6               test     r14d, r14d
0000000142cfb1e4  0f8e24020000         jle      0x142cfb40e
0000000142cfb1ea  4533c9               xor      r9d, r9d
0000000142cfb1ed  458bd9               mov      r11d, r9d
0000000142cfb1f0  49c7c0ffffffff       mov      r8, 0xffffffffffffffff
0000000142cfb1f7  498bc9               mov      rcx, r9
0000000142cfb1fa  4d85ff               test     r15, r15
0000000142cfb1fd  0f8eac000000         jle      0x142cfb2af
0000000142cfb203  488d9520010000       lea      rdx, [rbp + 0x120]
0000000142cfb20a  660f1f440000         nop      word ptr [rax + rax]
0000000142cfb210  807c0c3000           cmp      byte ptr [rsp + rcx + 0x30], 0
0000000142cfb215  757b                 jne      0x142cfb292
0000000142cfb217  498b4530             mov      rax, qword ptr [r13 + 0x30]
0000000142cfb21b  420f10ac18c0000000   movups   xmm5, xmmword ptr [rax + r11 + 0xc0]
0000000142cfb224  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cfb229  0f28cd               movaps   xmm1, xmm5
0000000142cfb22c  0fc6cdc9             shufps   xmm1, xmm5, 0xc9
0000000142cfb230  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cfb233  0f59ca               mulps    xmm1, xmm2
0000000142cfb236  0f28da               movaps   xmm3, xmm2
0000000142cfb239  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfb23d  0f28c3               movaps   xmm0, xmm3
0000000142cfb240  0f59c5               mulps    xmm0, xmm5
0000000142cfb243  0f5cc8               subps    xmm1, xmm0
0000000142cfb246  0f28c2               movaps   xmm0, xmm2
0000000142cfb249  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfb24d  0f59c5               mulps    xmm0, xmm5
0000000142cfb250  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfb254  0f58c1               addps    xmm0, xmm1
0000000142cfb257  0f28e0               movaps   xmm4, xmm0
0000000142cfb25a  0fc6e0c9             shufps   xmm4, xmm0, 0xc9
0000000142cfb25e  0f59e2               mulps    xmm4, xmm2
0000000142cfb261  0f59c3               mulps    xmm0, xmm3
0000000142cfb264  0f5ce0               subps    xmm4, xmm0
0000000142cfb267  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cfb26b  0f58e4               addps    xmm4, xmm4
0000000142cfb26e  0f58e5               addps    xmm4, xmm5
0000000142cfb271  0f5922               mulps    xmm4, xmmword ptr [rdx]
0000000142cfb274  0f28cc               movaps   xmm1, xmm4
0000000142cfb277  0f28c4               movaps   xmm0, xmm4
0000000142cfb27a  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142cfb27e  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cfb282  0f58c8               addps    xmm1, xmm0
0000000142cfb285  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142cfb289  0f58cc               addps    xmm1, xmm4
0000000142cfb28c  410f2fca             comiss   xmm1, xmm10
0000000142cfb290  7715                 ja       0x142cfb2a7
0000000142cfb292  48ffc1               inc      rcx
0000000142cfb295  4881c200010000       add      rdx, 0x100
0000000142cfb29c  493bcf               cmp      rcx, r15
0000000142cfb29f  0f8c6bffffff         jl       0x142cfb210
0000000142cfb2a5  eb08                 jmp      0x142cfb2af
0000000142cfb2a7  c6440c3001           mov      byte ptr [rsp + rcx + 0x30], 1
0000000142cfb2ac  4c8bc1               mov      r8, rcx
0000000142cfb2af  498b7d30             mov      rdi, qword ptr [r13 + 0x30]
0000000142cfb2b3  4983f8ff             cmp      r8, -1
0000000142cfb2b7  7567                 jne      0x142cfb320
0000000142cfb2b9  0f280540972800       movaps   xmm0, xmmword ptr [rip + 0x289740]
0000000142cfb2c0  b801000000           mov      eax, 1
0000000142cfb2c5  410f11843bd0000000   movups   xmmword ptr [r11 + rdi + 0xd0], xmm0
0000000142cfb2ce  0f280d2b972800       movaps   xmm1, xmmword ptr [rip + 0x28972b]
0000000142cfb2d5  410f118c3be0000000   movups   xmmword ptr [r11 + rdi + 0xe0], xmm1
0000000142cfb2de  45898c3bf0000000     mov      dword ptr [r11 + rdi + 0xf0], r9d
0000000142cfb2e6  45894c3b1c           mov      dword ptr [r11 + rdi + 0x1c], r9d
0000000142cfb2eb  664189443b22         mov      word ptr [r11 + rdi + 0x22], ax
0000000142cfb2f1  45894c3b4c           mov      dword ptr [r11 + rdi + 0x4c], r9d
0000000142cfb2f6  664189443b52         mov      word ptr [r11 + rdi + 0x52], ax
0000000142cfb2fc  45894c3b7c           mov      dword ptr [r11 + rdi + 0x7c], r9d
0000000142cfb301  664189843b82000000   mov      word ptr [r11 + rdi + 0x82], ax
0000000142cfb30a  45898c3bac000000     mov      dword ptr [r11 + rdi + 0xac], r9d
0000000142cfb312  664189843bb2000000   mov      word ptr [r11 + rdi + 0xb2], ax
0000000142cfb31b  e9dd000000           jmp      0x142cfb3fd
0000000142cfb320  49c1e008             shl      r8, 8
0000000142cfb324  4c8d7560             lea      r14, [rbp + 0x60]
0000000142cfb328  4d03f0               add      r14, r8
0000000142cfb32b  c744243400000000     mov      dword ptr [rsp + 0x34], 0
0000000142cfb333  418bf1               mov      esi, r9d
0000000142cfb336  410f1086d0000000     movups   xmm0, xmmword ptr [r14 + 0xd0]
0000000142cfb33e  410f108ee0000000     movups   xmm1, xmmword ptr [r14 + 0xe0]
0000000142cfb346  418b86f0000000       mov      eax, dword ptr [r14 + 0xf0]
0000000142cfb34d  410f11843bd0000000   movups   xmmword ptr [r11 + rdi + 0xd0], xmm0
0000000142cfb356  410f118c3be0000000   movups   xmmword ptr [r11 + rdi + 0xe0], xmm1
0000000142cfb35f  4189843bf0000000     mov      dword ptr [r11 + rdi + 0xf0], eax
0000000142cfb367  66453b8c3bf6000000   cmp      r9w, word ptr [r11 + rdi + 0xf6]
0000000142cfb370  0f8d87000000         jge      0x142cfb3fd
0000000142cfb376  450fbf96f6000000     movsx    r10d, word ptr [r14 + 0xf6]
0000000142cfb37e  4c8d4f1c             lea      r9, [rdi + 0x1c]
0000000142cfb382  4d03cb               add      r9, r11
0000000142cfb385  41bf01000000         mov      r15d, 1
0000000142cfb38b  4533ed               xor      r13d, r13d
0000000142cfb38e  6690                 nop      
0000000142cfb390  498b59f4             mov      rbx, qword ptr [r9 - 0xc]
0000000142cfb394  458bc5               mov      r8d, r13d
0000000142cfb397  498bd5               mov      rdx, r13
0000000142cfb39a  66453bea             cmp      r13w, r10w
0000000142cfb39e  7d23                 jge      0x142cfb3c3
0000000142cfb3a0  498bce               mov      rcx, r14
0000000142cfb3a3  44387c1434           cmp      byte ptr [rsp + rdx + 0x34], r15b
0000000142cfb3a8  740a                 je       0x142cfb3b4
0000000142cfb3aa  48395910             cmp      qword ptr [rcx + 0x10], rbx
0000000142cfb3ae  0f840f010000         je       0x142cfb4c3
0000000142cfb3b4  41ffc0               inc      r8d
0000000142cfb3b7  48ffc2               inc      rdx
0000000142cfb3ba  4883c130             add      rcx, 0x30
0000000142cfb3be  453bc2               cmp      r8d, r10d
0000000142cfb3c1  7ce0                 jl       0x142cfb3a3
0000000142cfb3c3  458bc7               mov      r8d, r15d
0000000142cfb3c6  0f28c6               movaps   xmm0, xmm6
0000000142cfb3c9  498bc1               mov      rax, r9
0000000142cfb3cc  498bc9               mov      rcx, r9
0000000142cfb3cf  ba06000000           mov      edx, 6
0000000142cfb3d4  ffc6                 inc      esi
0000000142cfb3d6  4983c130             add      r9, 0x30
0000000142cfb3da  f30f1100             movss    dword ptr [rax], xmm0
0000000142cfb3de  664489040a           mov      word ptr [rdx + rcx], r8w
0000000142cfb3e3  410fbf843bf6000000   movsx    eax, word ptr [r11 + rdi + 0xf6]
0000000142cfb3ec  3bf0                 cmp      esi, eax
0000000142cfb3ee  7ca0                 jl       0x142cfb390
0000000142cfb3f0  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142cfb3f5  4533c9               xor      r9d, r9d
0000000142cfb3f8  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cfb3fd  4981c300010000       add      r11, 0x100
0000000142cfb404  4983ec01             sub      r12, 1
0000000142cfb408  0f85e2fdffff         jne      0x142cfb1f0
0000000142cfb40e  488b8d802a0000       mov      rcx, qword ptr [rbp + 0x2a80]
0000000142cfb415  488d85801e0000       lea      rax, [rbp + 0x1e80]
0000000142cfb41c  440f289424a02b0000   movaps   xmm10, xmmword ptr [rsp + 0x2ba0]
0000000142cfb425  0f28b424e02b0000     movaps   xmm6, xmmword ptr [rsp + 0x2be0]
0000000142cfb42d  4c8bbc24f02b0000     mov      r15, qword ptr [rsp + 0x2bf0]
0000000142cfb435  4c8bb424f82b0000     mov      r14, qword ptr [rsp + 0x2bf8]
0000000142cfb43d  4c8bac24002c0000     mov      r13, qword ptr [rsp + 0x2c00]
0000000142cfb445  4c8ba424082c0000     mov      r12, qword ptr [rsp + 0x2c08]
0000000142cfb44d  488bb424102c0000     mov      rsi, qword ptr [rsp + 0x2c10]
0000000142cfb455  488b9c24302c0000     mov      rbx, qword ptr [rsp + 0x2c30]
0000000142cfb45d  483bc8               cmp      rcx, rax
0000000142cfb460  7405                 je       0x142cfb467
0000000142cfb462  e8992afbff           call     0x142cadf00
0000000142cfb467  488b8d701e0000       mov      rcx, qword ptr [rbp + 0x1e70]
0000000142cfb46e  488d8570120000       lea      rax, [rbp + 0x1270]
0000000142cfb475  483bc8               cmp      rcx, rax
0000000142cfb478  7405                 je       0x142cfb47f
0000000142cfb47a  e8812afbff           call     0x142cadf00
0000000142cfb47f  488b8d60120000       mov      rcx, qword ptr [rbp + 0x1260]
0000000142cfb486  488d8560060000       lea      rax, [rbp + 0x660]
0000000142cfb48d  483bc8               cmp      rcx, rax
0000000142cfb490  7405                 je       0x142cfb497
0000000142cfb492  e8692afbff           call     0x142cadf00
0000000142cfb497  488b4df0             mov      rcx, qword ptr [rbp - 0x10]
0000000142cfb49b  488d442470           lea      rax, [rsp + 0x70]
0000000142cfb4a0  483bc8               cmp      rcx, rax
0000000142cfb4a3  7405                 je       0x142cfb4aa
0000000142cfb4a5  e8562afbff           call     0x142cadf00
0000000142cfb4aa  488b8d902a0000       mov      rcx, qword ptr [rbp + 0x2a90]
0000000142cfb4b1  4833cc               xor      rcx, rsp
0000000142cfb4b4  e887889cff           call     0x1426c3d40
0000000142cfb4b9  4881c4182c0000       add      rsp, 0x2c18
0000000142cfb4c0  5f                   pop      rdi
0000000142cfb4c1  5d                   pop      rbp
0000000142cfb4c2  c3                   ret      
0000000142cfb4c3  f30f10411c           movss    xmm0, dword ptr [rcx + 0x1c]
0000000142cfb4c8  450fb7c5             movzx    r8d, r13w
0000000142cfb4cc  44887c1434           mov      byte ptr [rsp + rdx + 0x34], r15b
0000000142cfb4d1  e9f3feffff           jmp      0x142cfb3c9
