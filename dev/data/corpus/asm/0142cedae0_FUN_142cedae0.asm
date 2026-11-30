; 0x142cedae0..0x142cedd51 linear .pdata disassembly
0000000142cedae0  4053                 push     rbx
0000000142cedae2  55                   push     rbp
0000000142cedae3  56                   push     rsi
0000000142cedae4  57                   push     rdi
0000000142cedae5  4154                 push     r12
0000000142cedae7  4155                 push     r13
0000000142cedae9  4156                 push     r14
0000000142cedaeb  4157                 push     r15
0000000142cedaed  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cedaf2  4532ed               xor      r13b, r13b
0000000142cedaf5  488b2a               mov      rbp, qword ptr [rdx]
0000000142cedaf8  4c8bf9               mov      r15, rcx
0000000142cedafb  4d8b10               mov      r10, qword ptr [r8]
0000000142cedafe  b9ffffffff           mov      ecx, 0xffffffff
0000000142cedb03  4d8b09               mov      r9, qword ptr [r9]
0000000142cedb06  49bb00000000ffffffff movabs   r11, 0xffffffff00000000
0000000142cedb10  488b18               mov      rbx, qword ptr [rax]
0000000142cedb13  4885ed               test     rbp, rbp
0000000142cedb16  7950                 jns      0x142cedb68
0000000142cedb18  498bd2               mov      rdx, r10
0000000142cedb1b  4c8bc5               mov      r8, rbp
0000000142cedb1e  49c1ea20             shr      r10, 0x20
0000000142cedb22  48f7d5               not      rbp
0000000142cedb25  4c33d1               xor      r10, rcx
0000000142cedb28  48f7d2               not      rdx
0000000142cedb2b  49f7d0               not      r8
0000000142cedb2e  8bd2                 mov      edx, edx
0000000142cedb30  48ffc2               inc      rdx
0000000142cedb33  458bc0               mov      r8d, r8d
0000000142cedb36  4923eb               and      rbp, r11
0000000142cedb39  488bc2               mov      rax, rdx
0000000142cedb3c  48c1e820             shr      rax, 0x20
0000000142cedb40  41b501               mov      r13b, 1
0000000142cedb43  4c03d0               add      r10, rax
0000000142cedb46  498bc2               mov      rax, r10
0000000142cedb49  49c1e220             shl      r10, 0x20
0000000142cedb4d  48c1e820             shr      rax, 0x20
0000000142cedb51  4c03c0               add      r8, rax
0000000142cedb54  8bc2                 mov      eax, edx
0000000142cedb56  4c0bd0               or       r10, rax
0000000142cedb59  498bc0               mov      rax, r8
0000000142cedb5c  4923c3               and      rax, r11
0000000142cedb5f  4803e8               add      rbp, rax
0000000142cedb62  418bc0               mov      eax, r8d
0000000142cedb65  480be8               or       rbp, rax
0000000142cedb68  4d85c9               test     r9, r9
0000000142cedb6b  7951                 jns      0x142cedbbe
0000000142cedb6d  488bd3               mov      rdx, rbx
0000000142cedb70  4d8bc1               mov      r8, r9
0000000142cedb73  48c1eb20             shr      rbx, 0x20
0000000142cedb77  49f7d1               not      r9
0000000142cedb7a  4833d9               xor      rbx, rcx
0000000142cedb7d  4d23cb               and      r9, r11
0000000142cedb80  48f7d2               not      rdx
0000000142cedb83  49f7d0               not      r8
0000000142cedb86  8bd2                 mov      edx, edx
0000000142cedb88  48ffc2               inc      rdx
0000000142cedb8b  458bc0               mov      r8d, r8d
0000000142cedb8e  488bc2               mov      rax, rdx
0000000142cedb91  48c1e820             shr      rax, 0x20
0000000142cedb95  4803d8               add      rbx, rax
0000000142cedb98  488bc3               mov      rax, rbx
0000000142cedb9b  48c1e320             shl      rbx, 0x20
0000000142cedb9f  48c1e820             shr      rax, 0x20
0000000142cedba3  4c03c0               add      r8, rax
0000000142cedba6  8bc2                 mov      eax, edx
0000000142cedba8  480bd8               or       rbx, rax
0000000142cedbab  498bc0               mov      rax, r8
0000000142cedbae  4923c3               and      rax, r11
0000000142cedbb1  4c03c8               add      r9, rax
0000000142cedbb4  418bc0               mov      eax, r8d
0000000142cedbb7  4c0bc8               or       r9, rax
0000000142cedbba  4180f501             xor      r13b, 1
0000000142cedbbe  488bc3               mov      rax, rbx
0000000142cedbc1  49f7e2               mul      r10
0000000142cedbc4  4c8be0               mov      r12, rax
0000000142cedbc7  4c8bda               mov      r11, rdx
0000000142cedbca  498bc1               mov      rax, r9
0000000142cedbcd  49f7e2               mul      r10
0000000142cedbd0  4c8bd0               mov      r10, rax
0000000142cedbd3  4c8bf2               mov      r14, rdx
0000000142cedbd6  488bc3               mov      rax, rbx
0000000142cedbd9  418bda               mov      ebx, r10d
0000000142cedbdc  48f7e5               mul      rbp
0000000142cedbdf  49c1ea20             shr      r10, 0x20
0000000142cedbe3  488bf8               mov      rdi, rax
0000000142cedbe6  488bf2               mov      rsi, rdx
0000000142cedbe9  498bc1               mov      rax, r9
0000000142cedbec  8bcf                 mov      ecx, edi
0000000142cedbee  4803d9               add      rbx, rcx
0000000142cedbf1  48c1ef20             shr      rdi, 0x20
0000000142cedbf5  48f7e5               mul      rbp
0000000142cedbf8  418bcb               mov      ecx, r11d
0000000142cedbfb  4e8d0417             lea      r8, [rdi + r10]
0000000142cedbff  4803d9               add      rbx, rcx
0000000142cedc02  49c1eb20             shr      r11, 0x20
0000000142cedc06  4c8bc8               mov      r9, rax
0000000142cedc09  448bd3               mov      r10d, ebx
0000000142cedc0c  488bea               mov      rbp, rdx
0000000142cedc0f  488bcb               mov      rcx, rbx
0000000142cedc12  48c1e920             shr      rcx, 0x20
0000000142cedc16  4c03c1               add      r8, rcx
0000000142cedc19  8bd6                 mov      edx, esi
0000000142cedc1b  4d03c3               add      r8, r11
0000000142cedc1e  48c1ee20             shr      rsi, 0x20
0000000142cedc22  498bc0               mov      rax, r8
0000000142cedc25  49c1e020             shl      r8, 0x20
0000000142cedc29  48c1e820             shr      rax, 0x20
0000000142cedc2d  4d0bd0               or       r10, r8
0000000142cedc30  4803d0               add      rdx, rax
0000000142cedc33  418bc1               mov      eax, r9d
0000000142cedc36  4803d0               add      rdx, rax
0000000142cedc39  418bc6               mov      eax, r14d
0000000142cedc3c  4803d0               add      rdx, rax
0000000142cedc3f  49c1ee20             shr      r14, 0x20
0000000142cedc43  488bca               mov      rcx, rdx
0000000142cedc46  8bc2                 mov      eax, edx
0000000142cedc48  48c1e920             shr      rcx, 0x20
0000000142cedc4c  4803cf               add      rcx, rdi
0000000142cedc4f  4803ce               add      rcx, rsi
0000000142cedc52  4903ce               add      rcx, r14
0000000142cedc55  4c8bc9               mov      r9, rcx
0000000142cedc58  48c1e920             shr      rcx, 0x20
0000000142cedc5c  49c1e120             shl      r9, 0x20
0000000142cedc60  4c0bc8               or       r9, rax
0000000142cedc63  488d3429             lea      rsi, [rcx + rbp]
0000000142cedc67  4584ed               test     r13b, r13b
0000000142cedc6a  0f84c5000000         je       0x142cedd35
0000000142cedc70  4d8bda               mov      r11, r10
0000000142cedc73  4d8bc1               mov      r8, r9
0000000142cedc76  49c1e920             shr      r9, 0x20
0000000142cedc7a  498bfc               mov      rdi, r12
0000000142cedc7d  49c1ea20             shr      r10, 0x20
0000000142cedc81  baffffffff           mov      edx, 0xffffffff
0000000142cedc86  4c33d2               xor      r10, rdx
0000000142cedc89  49c1ec20             shr      r12, 0x20
0000000142cedc8d  4c33e2               xor      r12, rdx
0000000142cedc90  48f7d7               not      rdi
0000000142cedc93  4933d1               xor      rdx, r9
0000000142cedc96  8bff                 mov      edi, edi
0000000142cedc98  4c8bce               mov      r9, rsi
0000000142cedc9b  48ffc7               inc      rdi
0000000142cedc9e  49f7d3               not      r11
0000000142cedca1  48f7d6               not      rsi
0000000142cedca4  49f7d0               not      r8
0000000142cedca7  458bdb               mov      r11d, r11d
0000000142cedcaa  49f7d1               not      r9
0000000142cedcad  458bc0               mov      r8d, r8d
0000000142cedcb0  488bdf               mov      rbx, rdi
0000000142cedcb3  458bc9               mov      r9d, r9d
0000000142cedcb6  48c1eb20             shr      rbx, 0x20
0000000142cedcba  48b900000000ffffffff movabs   rcx, 0xffffffff00000000
0000000142cedcc4  4903dc               add      rbx, r12
0000000142cedcc7  4823f1               and      rsi, rcx
0000000142cedcca  488bc3               mov      rax, rbx
0000000142cedccd  48c1e320             shl      rbx, 0x20
0000000142cedcd1  48c1e820             shr      rax, 0x20
0000000142cedcd5  4c03d8               add      r11, rax
0000000142cedcd8  498bc3               mov      rax, r11
0000000142cedcdb  48c1e820             shr      rax, 0x20
0000000142cedcdf  4c03d0               add      r10, rax
0000000142cedce2  498bc2               mov      rax, r10
0000000142cedce5  49c1e220             shl      r10, 0x20
0000000142cedce9  48c1e820             shr      rax, 0x20
0000000142cedced  4c03c0               add      r8, rax
0000000142cedcf0  498bc0               mov      rax, r8
0000000142cedcf3  48c1e820             shr      rax, 0x20
0000000142cedcf7  4803d0               add      rdx, rax
0000000142cedcfa  488bc2               mov      rax, rdx
0000000142cedcfd  48c1e220             shl      rdx, 0x20
0000000142cedd01  48c1e820             shr      rax, 0x20
0000000142cedd05  4c03c8               add      r9, rax
0000000142cedd08  8bc7                 mov      eax, edi
0000000142cedd0a  480bd8               or       rbx, rax
0000000142cedd0d  418bc3               mov      eax, r11d
0000000142cedd10  4c0bd0               or       r10, rax
0000000142cedd13  49891f               mov      qword ptr [r15], rbx
0000000142cedd16  418bc0               mov      eax, r8d
0000000142cedd19  480bd0               or       rdx, rax
0000000142cedd1c  4d895708             mov      qword ptr [r15 + 8], r10
0000000142cedd20  498bc1               mov      rax, r9
0000000142cedd23  49895710             mov      qword ptr [r15 + 0x10], rdx
0000000142cedd27  4823c1               and      rax, rcx
0000000142cedd2a  4803f0               add      rsi, rax
0000000142cedd2d  418bc1               mov      eax, r9d
0000000142cedd30  480bf0               or       rsi, rax
0000000142cedd33  eb0b                 jmp      0x142cedd40
0000000142cedd35  4d8927               mov      qword ptr [r15], r12
0000000142cedd38  4d895708             mov      qword ptr [r15 + 8], r10
0000000142cedd3c  4d894f10             mov      qword ptr [r15 + 0x10], r9
0000000142cedd40  49897718             mov      qword ptr [r15 + 0x18], rsi
0000000142cedd44  415f                 pop      r15
0000000142cedd46  415e                 pop      r14
0000000142cedd48  415d                 pop      r13
0000000142cedd4a  415c                 pop      r12
0000000142cedd4c  5f                   pop      rdi
0000000142cedd4d  5e                   pop      rsi
0000000142cedd4e  5d                   pop      rbp
0000000142cedd4f  5b                   pop      rbx
0000000142cedd50  c3                   ret      
