; 0x140cc0700..0x140cc0db4 linear .pdata disassembly
0000000140cc0700  4055                 push     rbp
0000000140cc0702  53                   push     rbx
0000000140cc0703  56                   push     rsi
0000000140cc0704  57                   push     rdi
0000000140cc0705  4156                 push     r14
0000000140cc0707  488d6c24c9           lea      rbp, [rsp - 0x37]
0000000140cc070c  4881ecf0000000       sub      rsp, 0xf0
0000000140cc0713  488b052658e002       mov      rax, qword ptr [rip + 0x2e05826]
0000000140cc071a  4833c4               xor      rax, rsp
0000000140cc071d  488945e7             mov      qword ptr [rbp - 0x19], rax
0000000140cc0721  f30f10915c060000     movss    xmm2, dword ptr [rcx + 0x65c]
0000000140cc0729  488bf9               mov      rdi, rcx
0000000140cc072c  f20f100dfc0acf02     movsd    xmm1, qword ptr [rip + 0x2cf0afc]
0000000140cc0734  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cc0739  f20f10052f0bcf02     movsd    xmm0, qword ptr [rip + 0x2cf0b2f]
0000000140cc0741  660f5ac9             cvtpd2ps xmm1, xmm1
0000000140cc0745  660f5ac0             cvtpd2ps xmm0, xmm0
0000000140cc0749  f30f5dd1             minss    xmm2, xmm1
0000000140cc074d  f30f5fd0             maxss    xmm2, xmm0
0000000140cc0751  f30f11542420         movss    dword ptr [rsp + 0x20], xmm2
0000000140cc0757  e8f4d8feff           call     0x140cae050
0000000140cc075c  8bb7d0100000         mov      esi, dword ptr [rdi + 0x10d0]
0000000140cc0762  f30f10442420         movss    xmm0, dword ptr [rsp + 0x20]
0000000140cc0768  83e602               and      esi, 2
0000000140cc076b  410f95c6             setne    r14b
0000000140cc076f  0f2e87ec100000       ucomiss  xmm0, dword ptr [rdi + 0x10ec]
0000000140cc0776  0f841e060000         je       0x140cc0d9a
0000000140cc077c  80bf831a000000       cmp      byte ptr [rdi + 0x1a83], 0
0000000140cc0783  0f8411060000         je       0x140cc0d9a
0000000140cc0789  8b87b0000000         mov      eax, dword ptr [rdi + 0xb0]
0000000140cc078f  ffc0                 inc      eax
0000000140cc0791  3987e4000000         cmp      dword ptr [rdi + 0xe4], eax
0000000140cc0797  0f85fd050000         jne      0x140cc0d9a
0000000140cc079d  4c89a42428010000     mov      qword ptr [rsp + 0x128], r12
0000000140cc07a5  0f28d0               movaps   xmm2, xmm0
0000000140cc07a8  f30f5f15fc873902     maxss    xmm2, dword ptr [rip + 0x23987fc]
0000000140cc07b0  4c89ac2430010000     mov      qword ptr [rsp + 0x130], r13
0000000140cc07b8  85f6                 test     esi, esi
0000000140cc07ba  4c89bc2438010000     mov      qword ptr [rsp + 0x138], r15
0000000140cc07c2  b8b0050000           mov      eax, 0x5b0
0000000140cc07c7  0f29b424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm6
0000000140cc07cf  b9a4050000           mov      ecx, 0x5a4
0000000140cc07d4  440f298424c0000000   movaps   xmmword ptr [rsp + 0xc0], xmm8
0000000140cc07dd  0f44c1               cmove    eax, ecx
0000000140cc07e0  f3440f1005378c2c02   movss    xmm8, dword ptr [rip + 0x22c8c37]
0000000140cc07e9  0f28c2               movaps   xmm0, xmm2
0000000140cc07ec  440f298c24b0000000   movaps   xmmword ptr [rsp + 0xb0], xmm9
0000000140cc07f5  0f28ca               movaps   xmm1, xmm2
0000000140cc07f8  f30f590438           mulss    xmm0, dword ptr [rax + rdi]
0000000140cc07fd  f3440f5fc0           maxss    xmm8, xmm0
0000000140cc0802  741e                 je       0x140cc0822
0000000140cc0804  f30f1087b0050000     movss    xmm0, dword ptr [rdi + 0x5b0]
0000000140cc080c  f30f598fac050000     mulss    xmm1, dword ptr [rdi + 0x5ac]
0000000140cc0814  f30f58c0             addss    xmm0, xmm0
0000000140cc0818  f30f5887b4050000     addss    xmm0, dword ptr [rdi + 0x5b4]
0000000140cc0820  eb1c                 jmp      0x140cc083e
0000000140cc0822  f30f1087a4050000     movss    xmm0, dword ptr [rdi + 0x5a4]
0000000140cc082a  f30f598fa0050000     mulss    xmm1, dword ptr [rdi + 0x5a0]
0000000140cc0832  f30f58c0             addss    xmm0, xmm0
0000000140cc0836  f30f5887a8050000     addss    xmm0, dword ptr [rdi + 0x5a8]
0000000140cc083e  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cc0845  488d55b7             lea      rdx, [rbp - 0x49]
0000000140cc0849  f30f59c2             mulss    xmm0, xmm2
0000000140cc084d  c7458700000000       mov      dword ptr [rbp - 0x79], 0
0000000140cc0854  48c7458f00000000     mov      qword ptr [rbp - 0x71], 0
0000000140cc085c  f3440f1145d7         movss    dword ptr [rbp - 0x29], xmm8
0000000140cc0862  f30f5cc8             subss    xmm1, xmm0
0000000140cc0866  f3440f1145bb         movss    dword ptr [rbp - 0x45], xmm8
0000000140cc086c  410f28c0             movaps   xmm0, xmm8
0000000140cc0870  c745dbffffffff       mov      dword ptr [rbp - 0x25], 0xffffffff
0000000140cc0877  f30f5905d59c2c02     mulss    xmm0, dword ptr [rip + 0x22c9cd5]
0000000140cc087f  c745b700000000       mov      dword ptr [rbp - 0x49], 0
0000000140cc0886  48c745bf00000000     mov      qword ptr [rbp - 0x41], 0
0000000140cc088e  440f28c8             movaps   xmm9, xmm0
0000000140cc0892  0f28c1               movaps   xmm0, xmm1
0000000140cc0895  f3440f5fc9           maxss    xmm9, xmm1
0000000140cc089a  0f284d87             movaps   xmm1, xmmword ptr [rbp - 0x79]
0000000140cc089e  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cc08a2  410f28c1             movaps   xmm0, xmm9
0000000140cc08a6  f3410f58c0           addss    xmm0, xmm8
0000000140cc08ab  f30f10c8             movss    xmm1, xmm0
0000000140cc08af  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cc08b3  0f294d87             movaps   xmmword ptr [rbp - 0x79], xmm1
0000000140cc08b7  0f294dc7             movaps   xmmword ptr [rbp - 0x39], xmm1
0000000140cc08bb  e8a0c8ff01           call     0x142cbd160
0000000140cc08c0  410fb6d6             movzx    edx, r14b
0000000140cc08c4  488bcf               mov      rcx, rdi
0000000140cc08c7  e8546dfeff           call     0x140ca7620
0000000140cc08cc  f30f104c2420         movss    xmm1, dword ptr [rsp + 0x20]
0000000140cc08d2  488d8fec100000       lea      rcx, [rdi + 0x10ec]
0000000140cc08d9  f30f118fec100000     movss    dword ptr [rdi + 0x10ec], xmm1
0000000140cc08e1  0f28f0               movaps   xmm6, xmm0
0000000140cc08e4  e867d7feff           call     0x140cae050
0000000140cc08e9  410fb6d6             movzx    edx, r14b
0000000140cc08ed  488bcf               mov      rcx, rdi
0000000140cc08f0  e82b6dfeff           call     0x140ca7620
0000000140cc08f5  0f28e0               movaps   xmm4, xmm0
0000000140cc08f8  0f2fe6               comiss   xmm4, xmm6
0000000140cc08fb  7327                 jae      0x140cc0924
0000000140cc08fd  f30f1097fc100000     movss    xmm2, dword ptr [rdi + 0x10fc]
0000000140cc0905  0f28c8               movaps   xmm1, xmm0
0000000140cc0908  0f5725910e2c02       xorps    xmm4, xmmword ptr [rip + 0x22c0e91]
0000000140cc090f  f30f5cce             subss    xmm1, xmm6
0000000140cc0913  0f57c0               xorps    xmm0, xmm0
0000000140cc0916  f30f10c4             movss    xmm0, xmm4
0000000140cc091a  f30f5cd1             subss    xmm2, xmm1
0000000140cc091e  f30f5fc2             maxss    xmm0, xmm2
0000000140cc0922  eb27                 jmp      0x140cc094b
0000000140cc0924  762d                 jbe      0x140cc0953
0000000140cc0926  f30f5cf4             subss    xmm6, xmm4
0000000140cc092a  0f57c0               xorps    xmm0, xmm0
0000000140cc092d  0f57256c0e2c02       xorps    xmm4, xmmword ptr [rip + 0x22c0e6c]
0000000140cc0934  0f57c9               xorps    xmm1, xmm1
0000000140cc0937  f30f10c4             movss    xmm0, xmm4
0000000140cc093b  f30f58b7fc100000     addss    xmm6, dword ptr [rdi + 0x10fc]
0000000140cc0943  f30f10ce             movss    xmm1, xmm6
0000000140cc0947  f30f5fc1             maxss    xmm0, xmm1
0000000140cc094b  f30f1187fc100000     movss    dword ptr [rdi + 0x10fc], xmm0
0000000140cc0953  8b87fc100000         mov      eax, dword ptr [rdi + 0x10fc]
0000000140cc0959  488bcf               mov      rcx, rdi
0000000140cc095c  898700110000         mov      dword ptr [rdi + 0x1100], eax
0000000140cc0962  488b07               mov      rax, qword ptr [rdi]
0000000140cc0965  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cc096b  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cc096f  4c8d4c2424           lea      r9, [rsp + 0x24]
0000000140cc0974  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
0000000140cc097e  4c8d442428           lea      r8, [rsp + 0x28]
0000000140cc0983  4903df               add      rbx, r15
0000000140cc0986  488d5587             lea      rdx, [rbp - 0x79]
0000000140cc098a  48c1cb22             ror      rbx, 0x22
0000000140cc098e  488d4d97             lea      rcx, [rbp - 0x69]
0000000140cc0992  49bc0d1708b33c9e37e1 movabs   r12, 0xe1379e3cb308170d
0000000140cc099c  4933dc               xor      rbx, r12
0000000140cc099f  48c1cb2b             ror      rbx, 0x2b
0000000140cc09a3  e8e87f3501           call     0x142018990
0000000140cc09a8  448b442424           mov      r8d, dword ptr [rsp + 0x24]
0000000140cc09ad  49bd3333333333333333 movabs   r13, 0x3333333333333333
0000000140cc09b7  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
0000000140cc09bb  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cc09c3  4c8bf2               mov      r14, rdx
0000000140cc09c6  48235587             and      rdx, qword ptr [rbp - 0x79]
0000000140cc09ca  4c237597             and      r14, qword ptr [rbp - 0x69]
0000000140cc09ce  488bc2               mov      rax, rdx
0000000140cc09d1  48d1e8               shr      rax, 1
0000000140cc09d4  49d3ee               shr      r14, cl
0000000140cc09d7  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc09e1  4823c1               and      rax, rcx
0000000140cc09e4  482bd0               sub      rdx, rax
0000000140cc09e7  488bc2               mov      rax, rdx
0000000140cc09ea  4923d5               and      rdx, r13
0000000140cc09ed  48c1e802             shr      rax, 2
0000000140cc09f1  4923c5               and      rax, r13
0000000140cc09f4  4803c2               add      rax, rdx
0000000140cc09f7  488bc8               mov      rcx, rax
0000000140cc09fa  48c1e904             shr      rcx, 4
0000000140cc09fe  4803c8               add      rcx, rax
0000000140cc0a01  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc0a0b  4823c8               and      rcx, rax
0000000140cc0a0e  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc0a18  480fafc8             imul     rcx, rax
0000000140cc0a1c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cc0a25  48c1e938             shr      rcx, 0x38
0000000140cc0a29  4803c8               add      rcx, rax
0000000140cc0a2c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cc0a33  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc0a37  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc0a41  48c1ca38             ror      rdx, 0x38
0000000140cc0a45  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cc0a4a  4803d0               add      rdx, rax
0000000140cc0a4d  488b05448beb02       mov      rax, qword ptr [rip + 0x2eb8b44]
0000000140cc0a54  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc0a5b  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc0a65  4833d0               xor      rdx, rax
0000000140cc0a68  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc0a72  482bd0               sub      rdx, rax
0000000140cc0a75  0fb6057776b802       movzx    eax, byte ptr [rip + 0x2b87677]
0000000140cc0a7c  4833d0               xor      rdx, rax
0000000140cc0a7f  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000140cc0a84  e8b72988ff           call     0x140543440
0000000140cc0a89  0f1f8000000000       nop      dword ptr [rax]
0000000140cc0a90  f8                   clc      
0000000140cc0a91  7322                 jae      0x140cc0ab5
0000000140cc0a93  90                   nop      
0000000140cc0a94  90                   nop      
0000000140cc0a95  0f31                 rdtsc    
0000000140cc0a97  c7c6ba78e207         mov      esi, 0x7e278ba
0000000140cc0a9d  81ea3aa34cf1         sub      edx, 0xf14ca33a
0000000140cc0aa3  e86a1f0100           call     0x140cd2a12
0000000140cc0aa8  0f87b5a20100         ja       0x140cdad63
0000000140cc0aae  80c545               add      ch, 0x45
0000000140cc0ab1  c6c650               mov      dh, 0x50
0000000140cc0ab4  e873060100           call     0x140cd112c
0000000140cc0ab9  81c0bbc8730c         add      eax, 0xc73c8bb
0000000140cc0abf  c7c0f50d2058         mov      eax, 0x58200df5
0000000140cc0ac5  4cf6ba01cd9a48       idiv     byte ptr [rdx + 0x489acd01]
0000000140cc0acc  8b442430             mov      eax, dword ptr [rsp + 0x30]
0000000140cc0ad0  41f7de               neg      r14d
0000000140cc0ad3  488bc8               mov      rcx, rax
0000000140cc0ad6  48c1e815             shr      rax, 0x15
0000000140cc0ada  48c1e12b             shl      rcx, 0x2b
0000000140cc0ade  480bc8               or       rcx, rax
0000000140cc0ae1  4963c6               movsxd   rax, r14d
0000000140cc0ae4  4823c8               and      rcx, rax
0000000140cc0ae7  742a                 je       0x140cc0b13
0000000140cc0ae9  488b9928010000       mov      rbx, qword ptr [rcx + 0x128]
0000000140cc0af0  4885db               test     rbx, rbx
0000000140cc0af3  741e                 je       0x140cc0b13
0000000140cc0af5  488bcb               mov      rcx, rbx
0000000140cc0af8  e803643c01           call     0x142086f00
0000000140cc0afd  83f802               cmp      eax, 2
0000000140cc0b00  7511                 jne      0x140cc0b13
0000000140cc0b02  488bcb               mov      rcx, rbx
0000000140cc0b05  e876633c01           call     0x142086e80
0000000140cc0b0a  83f802               cmp      eax, 2
0000000140cc0b0d  0f85d5010000         jne      0x140cc0ce8
0000000140cc0b13  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cc0b17  4c8d4c2428           lea      r9, [rsp + 0x28]
0000000140cc0b1c  4903df               add      rbx, r15
0000000140cc0b1f  4c8d442424           lea      r8, [rsp + 0x24]
0000000140cc0b24  48c1cb22             ror      rbx, 0x22
0000000140cc0b28  488d5597             lea      rdx, [rbp - 0x69]
0000000140cc0b2c  4933dc               xor      rbx, r12
0000000140cc0b2f  488d4d87             lea      rcx, [rbp - 0x79]
0000000140cc0b33  48c1cb2b             ror      rbx, 0x2b
0000000140cc0b37  e844143401           call     0x142001f80
0000000140cc0b3c  448b442428           mov      r8d, dword ptr [rsp + 0x28]
0000000140cc0b41  8b4c2424             mov      ecx, dword ptr [rsp + 0x24]
0000000140cc0b45  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cc0b4d  4c8bf2               mov      r14, rdx
0000000140cc0b50  48235597             and      rdx, qword ptr [rbp - 0x69]
0000000140cc0b54  4c237587             and      r14, qword ptr [rbp - 0x79]
0000000140cc0b58  488bc2               mov      rax, rdx
0000000140cc0b5b  48d1e8               shr      rax, 1
0000000140cc0b5e  49d3ee               shr      r14, cl
0000000140cc0b61  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc0b6b  4823c1               and      rax, rcx
0000000140cc0b6e  482bd0               sub      rdx, rax
0000000140cc0b71  488bc2               mov      rax, rdx
0000000140cc0b74  4923d5               and      rdx, r13
0000000140cc0b77  48c1e802             shr      rax, 2
0000000140cc0b7b  4923c5               and      rax, r13
0000000140cc0b7e  4803c2               add      rax, rdx
0000000140cc0b81  488bc8               mov      rcx, rax
0000000140cc0b84  48c1e904             shr      rcx, 4
0000000140cc0b88  4803c8               add      rcx, rax
0000000140cc0b8b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc0b95  4823c8               and      rcx, rax
0000000140cc0b98  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc0ba2  480fafc8             imul     rcx, rax
0000000140cc0ba6  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cc0baf  48c1e938             shr      rcx, 0x38
0000000140cc0bb3  4803c8               add      rcx, rax
0000000140cc0bb6  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cc0bbd  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc0bc1  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc0bcb  48c1ca38             ror      rdx, 0x38
0000000140cc0bcf  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cc0bd4  4803d0               add      rdx, rax
0000000140cc0bd7  488b05ba89eb02       mov      rax, qword ptr [rip + 0x2eb89ba]
0000000140cc0bde  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc0be5  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc0bef  4833d0               xor      rdx, rax
0000000140cc0bf2  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc0bfc  482bd0               sub      rdx, rax
0000000140cc0bff  0fb605ed74b802       movzx    eax, byte ptr [rip + 0x2b874ed]
0000000140cc0c06  4833d0               xor      rdx, rax
0000000140cc0c09  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000140cc0c0e  e82d2888ff           call     0x140543440
0000000140cc0c13  7a36                 jp       0x140cc0c4b
0000000140cc0c15  86c0                 xchg     al, al
0000000140cc0c17  7b25                 jnp      0x140cc0c3e
0000000140cc0c19  57                   push     rdi
0000000140cc0c1a  80c79d               add      bh, 0x9d
0000000140cc0c1d  c7c15f127a2b         mov      ecx, 0x2b7a125f
0000000140cc0c23  0f8deec10100         jge      0x140cdce17
0000000140cc0c29  5d                   pop      rbp
0000000140cc0c2a  5f                   pop      rdi
0000000140cc0c2b  6ae3                 push     -0x1d
0000000140cc0c2d  56                   push     rsi
0000000140cc0c2e  e88b310000           call     0x140cc3dbe
0000000140cc0c33  f6da                 neg      dl
0000000140cc0c35  81c011907b13         add      eax, 0x137b9011
0000000140cc0c3b  c7c7b5907bf7         mov      edi, 0xf77b90b5
0000000140cc0c41  58                   pop      rax
0000000140cc0c42  0f8033cc0000         jo       0x140ccd87b
0000000140cc0c48  6b963c907ad3f3       imul     edx, dword ptr [rsi - 0x2c856fc4], -0xd
0000000140cc0c4f  0f10442420           movups   xmm0, xmmword ptr [rsp + 0x20]
0000000140cc0c54  488d55a7             lea      rdx, [rbp - 0x59]
0000000140cc0c58  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000140cc0c5d  41f7de               neg      r14d
0000000140cc0c60  488bc8               mov      rcx, rax
0000000140cc0c63  f30f1145a7           movss    dword ptr [rbp - 0x59], xmm0
0000000140cc0c68  48c1e12b             shl      rcx, 0x2b
0000000140cc0c6c  48c1e815             shr      rax, 0x15
0000000140cc0c70  480bc8               or       rcx, rax
0000000140cc0c73  f30f1145ab           movss    dword ptr [rbp - 0x55], xmm0
0000000140cc0c78  4963c6               movsxd   rax, r14d
0000000140cc0c7b  4823c8               and      rcx, rax
0000000140cc0c7e  f30f1145af           movss    dword ptr [rbp - 0x51], xmm0
0000000140cc0c83  c745b300000000       mov      dword ptr [rbp - 0x4d], 0
0000000140cc0c8a  e8b10d3401           call     0x142001a40
0000000140cc0c8f  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000140cc0c93  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cc0c9d  4903cf               add      rcx, r15
0000000140cc0ca0  48c1c922             ror      rcx, 0x22
0000000140cc0ca4  4933cc               xor      rcx, r12
0000000140cc0ca7  48c1c92b             ror      rcx, 0x2b
0000000140cc0cab  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140cc0caf  482bc8               sub      rcx, rax
0000000140cc0cb2  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cc0cbc  4833c8               xor      rcx, rax
0000000140cc0cbf  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cc0cc9  482bc8               sub      rcx, rax
0000000140cc0ccc  e8df81f6ff           call     0x140c28eb0
0000000140cc0cd1  4885c0               test     rax, rax
0000000140cc0cd4  7412                 je       0x140cc0ce8
0000000140cc0cd6  488b08               mov      rcx, qword ptr [rax]
0000000140cc0cd9  ba5d000000           mov      edx, 0x5d
0000000140cc0cde  4c8b4118             mov      r8, qword ptr [rcx + 0x18]
0000000140cc0ce2  488bc8               mov      rcx, rax
0000000140cc0ce5  41ffd0               call     r8
0000000140cc0ce8  80bf741a000000       cmp      byte ptr [rdi + 0x1a74], 0
0000000140cc0cef  4c8bbc2438010000     mov      r15, qword ptr [rsp + 0x138]
0000000140cc0cf7  4c8bac2430010000     mov      r13, qword ptr [rsp + 0x130]
0000000140cc0cff  4c8ba42428010000     mov      r12, qword ptr [rsp + 0x128]
0000000140cc0d07  7577                 jne      0x140cc0d80
0000000140cc0d09  488b8f681a0000       mov      rcx, qword ptr [rdi + 0x1a68]
0000000140cc0d10  488bc1               mov      rax, rcx
0000000140cc0d13  48c1e830             shr      rax, 0x30
0000000140cc0d17  3dffff0000           cmp      eax, 0xffff
0000000140cc0d1c  750e                 jne      0x140cc0d2c
0000000140cc0d1e  83f9ff               cmp      ecx, -1
0000000140cc0d21  7509                 jne      0x140cc0d2c
0000000140cc0d23  48c1e920             shr      rcx, 0x20
0000000140cc0d27  6685c9               test     cx, cx
0000000140cc0d2a  7454                 je       0x140cc0d80
0000000140cc0d2c  0f29bc24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm7
0000000140cc0d34  85f6                 test     esi, esi
0000000140cc0d36  b9a8050000           mov      ecx, 0x5a8
0000000140cc0d3b  b8b4050000           mov      eax, 0x5b4
0000000140cc0d40  0f44c1               cmove    eax, ecx
0000000140cc0d43  410f28c8             movaps   xmm1, xmm8
0000000140cc0d47  488bcf               mov      rcx, rdi
0000000140cc0d4a  f30f103438           movss    xmm6, dword ptr [rax + rdi]
0000000140cc0d4f  0f28fe               movaps   xmm7, xmm6
0000000140cc0d52  f3410f58f9           addss    xmm7, xmm9
0000000140cc0d57  0f28d7               movaps   xmm2, xmm7
0000000140cc0d5a  e85141feff           call     0x140ca4eb0
0000000140cc0d5f  f30f593d91022c02     mulss    xmm7, dword ptr [rip + 0x22c0291]
0000000140cc0d67  f3410f58f8           addss    xmm7, xmm8
0000000140cc0d6c  f30f5cfe             subss    xmm7, xmm6
0000000140cc0d70  f30f11bf701a0000     movss    dword ptr [rdi + 0x1a70], xmm7
0000000140cc0d78  0f28bc24d0000000     movaps   xmm7, xmmword ptr [rsp + 0xd0]
0000000140cc0d80  440f288424c0000000   movaps   xmm8, xmmword ptr [rsp + 0xc0]
0000000140cc0d89  0f28b424e0000000     movaps   xmm6, xmmword ptr [rsp + 0xe0]
0000000140cc0d91  440f288c24b0000000   movaps   xmm9, xmmword ptr [rsp + 0xb0]
0000000140cc0d9a  488b4de7             mov      rcx, qword ptr [rbp - 0x19]
0000000140cc0d9e  4833cc               xor      rcx, rsp
0000000140cc0da1  e89a2fa001           call     0x1426c3d40
0000000140cc0da6  4881c4f0000000       add      rsp, 0xf0
0000000140cc0dad  415e                 pop      r14
0000000140cc0daf  5f                   pop      rdi
0000000140cc0db0  5e                   pop      rsi
0000000140cc0db1  5b                   pop      rbx
0000000140cc0db2  5d                   pop      rbp
0000000140cc0db3  c3                   ret      
