; 0x142cecca0..0x142ced19a linear .pdata disassembly
0000000142cecca0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cecca5  55                   push     rbp
0000000142cecca6  56                   push     rsi
0000000142cecca7  57                   push     rdi
0000000142cecca8  4154                 push     r12
0000000142ceccaa  4155                 push     r13
0000000142ceccac  4156                 push     r14
0000000142ceccae  4157                 push     r15
0000000142ceccb0  488d6c24d9           lea      rbp, [rsp - 0x27]
0000000142ceccb5  4881ecb0000000       sub      rsp, 0xb0
0000000142ceccbc  4d8b6010             mov      r12, qword ptr [r8 + 0x10]
0000000142ceccc0  498bf8               mov      rdi, r8
0000000142ceccc3  4c8b6910             mov      r13, qword ptr [rcx + 0x10]
0000000142ceccc7  4c8bfa               mov      r15, rdx
0000000142ceccca  4c8b31               mov      r14, qword ptr [rcx]
0000000142cecccd  488bf1               mov      rsi, rcx
0000000142ceccd0  498bc5               mov      rax, r13
0000000142ceccd3  49f728               imul     qword ptr [r8]
0000000142ceccd6  4c8bc8               mov      r9, rax
0000000142ceccd9  488bda               mov      rbx, rdx
0000000142ceccdc  458bd1               mov      r10d, r9d
0000000142ceccdf  498bc4               mov      rax, r12
0000000142cecce2  49f7ee               imul     r14
0000000142cecce5  49ffc2               inc      r10
0000000142cecce8  49c1e920             shr      r9, 0x20
0000000142ceccec  4c8bc0               mov      r8, rax
0000000142ceccef  4c8bda               mov      r11, rdx
0000000142ceccf2  48c1e820             shr      rax, 0x20
0000000142ceccf6  49f7d0               not      r8
0000000142ceccf9  458bc0               mov      r8d, r8d
0000000142ceccfc  baffffffff           mov      edx, 0xffffffff
0000000142cecd01  4833d0               xor      rdx, rax
0000000142cecd04  4d03d0               add      r10, r8
0000000142cecd07  4d8bc3               mov      r8, r11
0000000142cecd0a  498bca               mov      rcx, r10
0000000142cecd0d  49f7d0               not      r8
0000000142cecd10  48c1e920             shr      rcx, 0x20
0000000142cecd14  4803d1               add      rdx, rcx
0000000142cecd17  458bc0               mov      r8d, r8d
0000000142cecd1a  4903d1               add      rdx, r9
0000000142cecd1d  49f7d3               not      r11
0000000142cecd20  488bc2               mov      rax, rdx
0000000142cecd23  48b900000000ffffffff movabs   rcx, 0xffffffff00000000
0000000142cecd2d  48c1e820             shr      rax, 0x20
0000000142cecd31  4c23d9               and      r11, rcx
0000000142cecd34  4c03c0               add      r8, rax
0000000142cecd37  48c1e220             shl      rdx, 0x20
0000000142cecd3b  8bc3                 mov      eax, ebx
0000000142cecd3d  4823d9               and      rbx, rcx
0000000142cecd40  4c03c0               add      r8, rax
0000000142cecd43  418bc2               mov      eax, r10d
0000000142cecd46  480bd0               or       rdx, rax
0000000142cecd49  498bc0               mov      rax, r8
0000000142cecd4c  4823c1               and      rax, rcx
0000000142cecd4f  488955b7             mov      qword ptr [rbp - 0x49], rdx
0000000142cecd53  4c03d8               add      r11, rax
0000000142cecd56  418bc0               mov      eax, r8d
0000000142cecd59  4c03db               add      r11, rbx
0000000142cecd5c  4c0bd8               or       r11, rax
0000000142cecd5f  498bc5               mov      rax, r13
0000000142cecd62  48f76f08             imul     qword ptr [rdi + 8]
0000000142cecd66  488b7e08             mov      rdi, qword ptr [rsi + 8]
0000000142cecd6a  4c8bc8               mov      r9, rax
0000000142cecd6d  4c895dbf             mov      qword ptr [rbp - 0x41], r11
0000000142cecd71  488bda               mov      rbx, rdx
0000000142cecd74  458bd1               mov      r10d, r9d
0000000142cecd77  49ffc2               inc      r10
0000000142cecd7a  49c1e920             shr      r9, 0x20
0000000142cecd7e  498bc4               mov      rax, r12
0000000142cecd81  48f7ef               imul     rdi
0000000142cecd84  4c8bda               mov      r11, rdx
0000000142cecd87  4c8bc0               mov      r8, rax
0000000142cecd8a  49f7d0               not      r8
0000000142cecd8d  48c1e820             shr      rax, 0x20
0000000142cecd91  458bc0               mov      r8d, r8d
0000000142cecd94  baffffffff           mov      edx, 0xffffffff
0000000142cecd99  4d03d0               add      r10, r8
0000000142cecd9c  4833d0               xor      rdx, rax
0000000142cecd9f  498bca               mov      rcx, r10
0000000142cecda2  4d8bc3               mov      r8, r11
0000000142cecda5  49f7d0               not      r8
0000000142cecda8  48c1e920             shr      rcx, 0x20
0000000142cecdac  4803d1               add      rdx, rcx
0000000142cecdaf  458bc0               mov      r8d, r8d
0000000142cecdb2  4903d1               add      rdx, r9
0000000142cecdb5  488bc2               mov      rax, rdx
0000000142cecdb8  48c1e820             shr      rax, 0x20
0000000142cecdbc  4c03c0               add      r8, rax
0000000142cecdbf  8bc3                 mov      eax, ebx
0000000142cecdc1  4c03c0               add      r8, rax
0000000142cecdc4  48c1e220             shl      rdx, 0x20
0000000142cecdc8  498b7710             mov      rsi, qword ptr [r15 + 0x10]
0000000142cecdcc  49f7d3               not      r11
0000000142cecdcf  418bc2               mov      eax, r10d
0000000142cecdd2  48b900000000ffffffff movabs   rcx, 0xffffffff00000000
0000000142cecddc  480bd0               or       rdx, rax
0000000142cecddf  4c23d9               and      r11, rcx
0000000142cecde2  488955d7             mov      qword ptr [rbp - 0x29], rdx
0000000142cecde6  498bc0               mov      rax, r8
0000000142cecde9  4823c1               and      rax, rcx
0000000142cecdec  4823d9               and      rbx, rcx
0000000142cecdef  4c03d8               add      r11, rax
0000000142cecdf2  418bc0               mov      eax, r8d
0000000142cecdf5  4c03db               add      r11, rbx
0000000142cecdf8  4c0bd8               or       r11, rax
0000000142cecdfb  498bc5               mov      rax, r13
0000000142cecdfe  49f72f               imul     qword ptr [r15]
0000000142cece01  4c895ddf             mov      qword ptr [rbp - 0x21], r11
0000000142cece05  4c8bc8               mov      r9, rax
0000000142cece08  488bda               mov      rbx, rdx
0000000142cece0b  458bd1               mov      r10d, r9d
0000000142cece0e  488bc6               mov      rax, rsi
0000000142cece11  49f7ee               imul     r14
0000000142cece14  49ffc2               inc      r10
0000000142cece17  49c1e920             shr      r9, 0x20
0000000142cece1b  4c8bc0               mov      r8, rax
0000000142cece1e  4c8bda               mov      r11, rdx
0000000142cece21  48c1e820             shr      rax, 0x20
0000000142cece25  49f7d0               not      r8
0000000142cece28  458bc0               mov      r8d, r8d
0000000142cece2b  baffffffff           mov      edx, 0xffffffff
0000000142cece30  4833d0               xor      rdx, rax
0000000142cece33  4d03d0               add      r10, r8
0000000142cece36  4d8bc3               mov      r8, r11
0000000142cece39  498bca               mov      rcx, r10
0000000142cece3c  49f7d0               not      r8
0000000142cece3f  48c1e920             shr      rcx, 0x20
0000000142cece43  4803d1               add      rdx, rcx
0000000142cece46  458bc0               mov      r8d, r8d
0000000142cece49  4903d1               add      rdx, r9
0000000142cece4c  49f7d3               not      r11
0000000142cece4f  488bc2               mov      rax, rdx
0000000142cece52  48b900000000ffffffff movabs   rcx, 0xffffffff00000000
0000000142cece5c  48c1e820             shr      rax, 0x20
0000000142cece60  4c23d9               and      r11, rcx
0000000142cece63  4c03c0               add      r8, rax
0000000142cece66  48c1e220             shl      rdx, 0x20
0000000142cece6a  8bc3                 mov      eax, ebx
0000000142cece6c  4823d9               and      rbx, rcx
0000000142cece6f  4c03c0               add      r8, rax
0000000142cece72  418bc2               mov      eax, r10d
0000000142cece75  480bd0               or       rdx, rax
0000000142cece78  498bc0               mov      rax, r8
0000000142cece7b  4823c1               and      rax, rcx
0000000142cece7e  488955c7             mov      qword ptr [rbp - 0x39], rdx
0000000142cece82  4c03d8               add      r11, rax
0000000142cece85  418bc0               mov      eax, r8d
0000000142cece88  4c03db               add      r11, rbx
0000000142cece8b  4c0bd8               or       r11, rax
0000000142cece8e  498bc5               mov      rax, r13
0000000142cece91  49f76f08             imul     qword ptr [r15 + 8]
0000000142cece95  4c895dcf             mov      qword ptr [rbp - 0x31], r11
0000000142cece99  4c8bc8               mov      r9, rax
0000000142cece9c  4c8bda               mov      r11, rdx
0000000142cece9f  458bd1               mov      r10d, r9d
0000000142cecea2  488bc6               mov      rax, rsi
0000000142cecea5  48f7ef               imul     rdi
0000000142cecea8  49ffc2               inc      r10
0000000142ceceab  49c1e920             shr      r9, 0x20
0000000142ceceaf  488bda               mov      rbx, rdx
0000000142ceceb2  4c8bc0               mov      r8, rax
0000000142ceceb5  49f7d0               not      r8
0000000142ceceb8  48c1e820             shr      rax, 0x20
0000000142cecebc  458bc0               mov      r8d, r8d
0000000142cecebf  bfffffffff           mov      edi, 0xffffffff
0000000142cecec4  4d03d0               add      r10, r8
0000000142cecec7  4833c7               xor      rax, rdi
0000000142cececa  498bd2               mov      rdx, r10
0000000142cececd  4c8bc3               mov      r8, rbx
0000000142ceced0  48c1ea20             shr      rdx, 0x20
0000000142ceced4  4803d0               add      rdx, rax
0000000142ceced7  4903d1               add      rdx, r9
0000000142ceceda  48f7d3               not      rbx
0000000142cecedd  49c1ec3f             shr      r12, 0x3f
0000000142cecee1  4823d9               and      rbx, rcx
0000000142cecee4  49c1ed3f             shr      r13, 0x3f
0000000142cecee8  49f7d0               not      r8
0000000142ceceeb  48c1ee3f             shr      rsi, 0x3f
0000000142ceceef  488bc2               mov      rax, rdx
0000000142cecef2  458bc0               mov      r8d, r8d
0000000142cecef5  48c1e820             shr      rax, 0x20
0000000142cecef9  4503e5               add      r12d, r13d
0000000142cecefc  4c03c0               add      r8, rax
0000000142ceceff  48c1e220             shl      rdx, 0x20
0000000142cecf03  418bc3               mov      eax, r11d
0000000142cecf06  4403e6               add      r12d, esi
0000000142cecf09  4c03c0               add      r8, rax
0000000142cecf0c  4c23d9               and      r11, rcx
0000000142cecf0f  418bc2               mov      eax, r10d
0000000142cecf12  4c8bf9               mov      r15, rcx
0000000142cecf15  480bd0               or       rdx, rax
0000000142cecf18  498bc0               mov      rax, r8
0000000142cecf1b  4823c1               and      rax, rcx
0000000142cecf1e  488955a7             mov      qword ptr [rbp - 0x59], rdx
0000000142cecf22  4803d8               add      rbx, rax
0000000142cecf25  418bc0               mov      eax, r8d
0000000142cecf28  4903db               add      rbx, r11
0000000142cecf2b  480bd8               or       rbx, rax
0000000142cecf2e  48895daf             mov      qword ptr [rbp - 0x51], rbx
0000000142cecf32  41f6c401             test     r12b, 1
0000000142cecf36  0f85e2000000         jne      0x142ced01e
0000000142cecf3c  488d45d7             lea      rax, [rbp - 0x29]
0000000142cecf40  4c8d4ddf             lea      r9, [rbp - 0x21]
0000000142cecf44  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cecf49  4c8d45c7             lea      r8, [rbp - 0x39]
0000000142cecf4d  488d55cf             lea      rdx, [rbp - 0x31]
0000000142cecf51  488d4d07             lea      rcx, [rbp + 7]
0000000142cecf55  e8860b0000           call     0x142cedae0
0000000142cecf5a  488d45b7             lea      rax, [rbp - 0x49]
0000000142cecf5e  4c8d4dbf             lea      r9, [rbp - 0x41]
0000000142cecf62  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cecf67  4c8d45a7             lea      r8, [rbp - 0x59]
0000000142cecf6b  488d55af             lea      rdx, [rbp - 0x51]
0000000142cecf6f  488d4de7             lea      rcx, [rbp - 0x19]
0000000142cecf73  e8680b0000           call     0x142cedae0
0000000142cecf78  4c8b45e7             mov      r8, qword ptr [rbp - 0x19]
0000000142cecf7c  488b5507             mov      rdx, qword ptr [rbp + 7]
0000000142cecf80  498bc8               mov      rcx, r8
0000000142cecf83  488b5dff             mov      rbx, qword ptr [rbp - 1]
0000000142cecf87  48f7d1               not      rcx
0000000142cecf8a  49c1e820             shr      r8, 0x20
0000000142cecf8e  4c33c7               xor      r8, rdi
0000000142cecf91  448bda               mov      r11d, edx
0000000142cecf94  48c1ea20             shr      rdx, 0x20
0000000142cecf98  49ffc3               inc      r11
0000000142cecf9b  8bc9                 mov      ecx, ecx
0000000142cecf9d  4c03d9               add      r11, rcx
0000000142cecfa0  498bc3               mov      rax, r11
0000000142cecfa3  4e8d3402             lea      r14, [rdx + r8]
0000000142cecfa7  48c1e820             shr      rax, 0x20
0000000142cecfab  4c8b45ef             mov      r8, qword ptr [rbp - 0x11]
0000000142cecfaf  4c03f0               add      r14, rax
0000000142cecfb2  488b550f             mov      rdx, qword ptr [rbp + 0xf]
0000000142cecfb6  4d8bd0               mov      r10, r8
0000000142cecfb9  8bc2                 mov      eax, edx
0000000142cecfbb  49f7d2               not      r10
0000000142cecfbe  48c1ea20             shr      rdx, 0x20
0000000142cecfc2  49c1e820             shr      r8, 0x20
0000000142cecfc6  4c33c7               xor      r8, rdi
0000000142cecfc9  458bd2               mov      r10d, r10d
0000000142cecfcc  4c03d0               add      r10, rax
0000000142cecfcf  498bc6               mov      rax, r14
0000000142cecfd2  48c1e820             shr      rax, 0x20
0000000142cecfd6  4c03d0               add      r10, rax
0000000142cecfd9  4a8d3402             lea      rsi, [rdx + r8]
0000000142cecfdd  498bc2               mov      rax, r10
0000000142cecfe0  4c8b45f7             mov      r8, qword ptr [rbp - 9]
0000000142cecfe4  488b5517             mov      rdx, qword ptr [rbp + 0x17]
0000000142cecfe8  4d8bc8               mov      r9, r8
0000000142cecfeb  48c1e820             shr      rax, 0x20
0000000142cecfef  49f7d1               not      r9
0000000142cecff2  4803f0               add      rsi, rax
0000000142cecff5  458bc9               mov      r9d, r9d
0000000142cecff8  8bc2                 mov      eax, edx
0000000142cecffa  4c03c8               add      r9, rax
0000000142cecffd  49c1e820             shr      r8, 0x20
0000000142ced001  48c1ea20             shr      rdx, 0x20
0000000142ced005  488bc6               mov      rax, rsi
0000000142ced008  48c1e820             shr      rax, 0x20
0000000142ced00c  4933f8               xor      rdi, r8
0000000142ced00f  4c03c8               add      r9, rax
0000000142ced012  4803fa               add      rdi, rdx
0000000142ced015  488b551f             mov      rdx, qword ptr [rbp + 0x1f]
0000000142ced019  e9dd000000           jmp      0x142ced0fb
0000000142ced01e  488d45a7             lea      rax, [rbp - 0x59]
0000000142ced022  4c8d4daf             lea      r9, [rbp - 0x51]
0000000142ced026  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142ced02b  4c8d45b7             lea      r8, [rbp - 0x49]
0000000142ced02f  488d55bf             lea      rdx, [rbp - 0x41]
0000000142ced033  488d4de7             lea      rcx, [rbp - 0x19]
0000000142ced037  e8a40a0000           call     0x142cedae0
0000000142ced03c  488d45c7             lea      rax, [rbp - 0x39]
0000000142ced040  4c8d4dcf             lea      r9, [rbp - 0x31]
0000000142ced044  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142ced049  4c8d45d7             lea      r8, [rbp - 0x29]
0000000142ced04d  488d55df             lea      rdx, [rbp - 0x21]
0000000142ced051  488d4d07             lea      rcx, [rbp + 7]
0000000142ced055  e8860a0000           call     0x142cedae0
0000000142ced05a  4c8b4507             mov      r8, qword ptr [rbp + 7]
0000000142ced05e  488b55e7             mov      rdx, qword ptr [rbp - 0x19]
0000000142ced062  498bc8               mov      rcx, r8
0000000142ced065  488b5d1f             mov      rbx, qword ptr [rbp + 0x1f]
0000000142ced069  48f7d1               not      rcx
0000000142ced06c  49c1e820             shr      r8, 0x20
0000000142ced070  4c33c7               xor      r8, rdi
0000000142ced073  448bda               mov      r11d, edx
0000000142ced076  48c1ea20             shr      rdx, 0x20
0000000142ced07a  49ffc3               inc      r11
0000000142ced07d  8bc9                 mov      ecx, ecx
0000000142ced07f  4c03d9               add      r11, rcx
0000000142ced082  498bc3               mov      rax, r11
0000000142ced085  4e8d3402             lea      r14, [rdx + r8]
0000000142ced089  48c1e820             shr      rax, 0x20
0000000142ced08d  4c8b450f             mov      r8, qword ptr [rbp + 0xf]
0000000142ced091  4c03f0               add      r14, rax
0000000142ced094  488b55ef             mov      rdx, qword ptr [rbp - 0x11]
0000000142ced098  4d8bd0               mov      r10, r8
0000000142ced09b  8bc2                 mov      eax, edx
0000000142ced09d  49f7d2               not      r10
0000000142ced0a0  48c1ea20             shr      rdx, 0x20
0000000142ced0a4  49c1e820             shr      r8, 0x20
0000000142ced0a8  4c33c7               xor      r8, rdi
0000000142ced0ab  458bd2               mov      r10d, r10d
0000000142ced0ae  4c03d0               add      r10, rax
0000000142ced0b1  498bc6               mov      rax, r14
0000000142ced0b4  48c1e820             shr      rax, 0x20
0000000142ced0b8  4c03d0               add      r10, rax
0000000142ced0bb  4a8d3402             lea      rsi, [rdx + r8]
0000000142ced0bf  498bc2               mov      rax, r10
0000000142ced0c2  4c8b4517             mov      r8, qword ptr [rbp + 0x17]
0000000142ced0c6  488b55f7             mov      rdx, qword ptr [rbp - 9]
0000000142ced0ca  4d8bc8               mov      r9, r8
0000000142ced0cd  48c1e820             shr      rax, 0x20
0000000142ced0d1  49f7d1               not      r9
0000000142ced0d4  4803f0               add      rsi, rax
0000000142ced0d7  458bc9               mov      r9d, r9d
0000000142ced0da  8bc2                 mov      eax, edx
0000000142ced0dc  4c03c8               add      r9, rax
0000000142ced0df  49c1e820             shr      r8, 0x20
0000000142ced0e3  48c1ea20             shr      rdx, 0x20
0000000142ced0e7  488bc6               mov      rax, rsi
0000000142ced0ea  48c1e820             shr      rax, 0x20
0000000142ced0ee  4933f8               xor      rdi, r8
0000000142ced0f1  4c03c8               add      r9, rax
0000000142ced0f4  4803fa               add      rdi, rdx
0000000142ced0f7  488b55ff             mov      rdx, qword ptr [rbp - 1]
0000000142ced0fb  4c8bc3               mov      r8, rbx
0000000142ced0fe  49c1e620             shl      r14, 0x20
0000000142ced102  48f7d3               not      rbx
0000000142ced105  48c1e620             shl      rsi, 0x20
0000000142ced109  4923df               and      rbx, r15
0000000142ced10c  49f7d0               not      r8
0000000142ced10f  458bc0               mov      r8d, r8d
0000000142ced112  498bc1               mov      rax, r9
0000000142ced115  48c1e820             shr      rax, 0x20
0000000142ced119  4803f8               add      rdi, rax
0000000142ced11c  8bc2                 mov      eax, edx
0000000142ced11e  4c03c0               add      r8, rax
0000000142ced121  4923d7               and      rdx, r15
0000000142ced124  488bc7               mov      rax, rdi
0000000142ced127  4803da               add      rbx, rdx
0000000142ced12a  48c1e820             shr      rax, 0x20
0000000142ced12e  4c03c0               add      r8, rax
0000000142ced131  48c1e720             shl      rdi, 0x20
0000000142ced135  418bc3               mov      eax, r11d
0000000142ced138  4c0bf0               or       r14, rax
0000000142ced13b  418bc2               mov      eax, r10d
0000000142ced13e  480bf0               or       rsi, rax
0000000142ced141  418bc1               mov      eax, r9d
0000000142ced144  480bf8               or       rdi, rax
0000000142ced147  498bc0               mov      rax, r8
0000000142ced14a  4923c7               and      rax, r15
0000000142ced14d  4803d8               add      rbx, rax
0000000142ced150  418bc0               mov      eax, r8d
0000000142ced153  480bd8               or       rbx, rax
0000000142ced156  4885db               test     rbx, rbx
0000000142ced159  7907                 jns      0x142ced162
0000000142ced15b  b801000000           mov      eax, 1
0000000142ced160  eb1d                 jmp      0x142ced17f
0000000142ced162  4d85f6               test     r14, r14
0000000142ced165  7513                 jne      0x142ced17a
0000000142ced167  4885f6               test     rsi, rsi
0000000142ced16a  750e                 jne      0x142ced17a
0000000142ced16c  4885ff               test     rdi, rdi
0000000142ced16f  7509                 jne      0x142ced17a
0000000142ced171  4885db               test     rbx, rbx
0000000142ced174  7504                 jne      0x142ced17a
0000000142ced176  33c0                 xor      eax, eax
0000000142ced178  eb05                 jmp      0x142ced17f
0000000142ced17a  b8ffffffff           mov      eax, 0xffffffff
0000000142ced17f  488b9c2408010000     mov      rbx, qword ptr [rsp + 0x108]
0000000142ced187  4881c4b0000000       add      rsp, 0xb0
0000000142ced18e  415f                 pop      r15
0000000142ced190  415e                 pop      r14
0000000142ced192  415d                 pop      r13
0000000142ced194  415c                 pop      r12
0000000142ced196  5f                   pop      rdi
0000000142ced197  5e                   pop      rsi
0000000142ced198  5d                   pop      rbp
0000000142ced199  c3                   ret      
