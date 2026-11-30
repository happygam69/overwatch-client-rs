; 0x142cef7f0..0x142cefd6e linear .pdata disassembly
0000000142cef7f0  4053                 push     rbx
0000000142cef7f2  57                   push     rdi
0000000142cef7f3  4156                 push     r14
0000000142cef7f5  4883ec30             sub      rsp, 0x30
0000000142cef7f9  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cef7fe  488bd9               mov      rbx, rcx
0000000142cef801  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000142cef806  4c896c2428           mov      qword ptr [rsp + 0x28], r13
0000000142cef80b  e8c0070000           call     0x142ceffd0
0000000142cef810  488be8               mov      rbp, rax
0000000142cef813  4c8b4828             mov      r9, qword ptr [rax + 0x28]
0000000142cef817  488b5030             mov      rdx, qword ptr [rax + 0x30]
0000000142cef81b  498bf1               mov      rsi, r9
0000000142cef81e  4c8bf2               mov      r14, rdx
0000000142cef821  4d8b4138             mov      r8, qword ptr [r9 + 0x38]
0000000142cef825  488b4a38             mov      rcx, qword ptr [rdx + 0x38]
0000000142cef829  410f1010             movups   xmm2, xmmword ptr [r8]
0000000142cef82d  0f1009               movups   xmm1, xmmword ptr [rcx]
0000000142cef830  0f28da               movaps   xmm3, xmm2
0000000142cef833  0fc6da55             shufps   xmm3, xmm2, 0x55
0000000142cef837  0f28e1               movaps   xmm4, xmm1
0000000142cef83a  0f28c3               movaps   xmm0, xmm3
0000000142cef83d  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142cef841  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cef845  0f50c0               movmskps eax, xmm0
0000000142cef848  83f80f               cmp      eax, 0xf
0000000142cef84b  7511                 jne      0x142cef85e
0000000142cef84d  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cef851  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cef855  0fc2ca01             cmpltps  xmm1, xmm2
0000000142cef859  0f50c1               movmskps eax, xmm1
0000000142cef85c  eb07                 jmp      0x142cef865
0000000142cef85e  0fc2dc01             cmpltps  xmm3, xmm4
0000000142cef862  0f50c3               movmskps eax, xmm3
0000000142cef865  83f80f               cmp      eax, 0xf
0000000142cef868  410f94c5             sete     r13b
0000000142cef86c  44886c2450           mov      byte ptr [rsp + 0x50], r13b
0000000142cef871  4584ed               test     r13b, r13b
0000000142cef874  7406                 je       0x142cef87c
0000000142cef876  4c8b7230             mov      r14, qword ptr [rdx + 0x30]
0000000142cef87a  eb04                 jmp      0x142cef880
0000000142cef87c  498b7128             mov      rsi, qword ptr [r9 + 0x28]
0000000142cef880  4584ed               test     r13b, r13b
0000000142cef883  490f44d1             cmove    rdx, r9
0000000142cef887  4c3bf6               cmp      r14, rsi
0000000142cef88a  0f84e2030000         je       0x142cefc72
0000000142cef890  4c89642468           mov      qword ptr [rsp + 0x68], r12
0000000142cef895  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cef89a  660f1f440000         nop      word ptr [rax + rax]
0000000142cef8a0  488b4638             mov      rax, qword ptr [rsi + 0x38]
0000000142cef8a4  4c8d7e38             lea      r15, [rsi + 0x38]
0000000142cef8a8  0f1018               movups   xmm3, xmmword ptr [rax]
0000000142cef8ab  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cef8af  0f28d3               movaps   xmm2, xmm3
0000000142cef8b2  0fc6d355             shufps   xmm2, xmm3, 0x55
0000000142cef8b6  0f28c2               movaps   xmm0, xmm2
0000000142cef8b9  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cef8bc  0f28e1               movaps   xmm4, xmm1
0000000142cef8bf  0fc6e155             shufps   xmm4, xmm1, 0x55
0000000142cef8c3  0fc2c400             cmpeqps  xmm0, xmm4
0000000142cef8c7  0f50c0               movmskps eax, xmm0
0000000142cef8ca  83f80f               cmp      eax, 0xf
0000000142cef8cd  7511                 jne      0x142cef8e0
0000000142cef8cf  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cef8d3  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cef8d7  0fc2cb01             cmpltps  xmm1, xmm3
0000000142cef8db  0f50c1               movmskps eax, xmm1
0000000142cef8de  eb07                 jmp      0x142cef8e7
0000000142cef8e0  0fc2d401             cmpltps  xmm2, xmm4
0000000142cef8e4  0f50c2               movmskps eax, xmm2
0000000142cef8e7  83f80f               cmp      eax, 0xf
0000000142cef8ea  0f94c0               sete     al
0000000142cef8ed  413ac5               cmp      al, r13b
0000000142cef8f0  0f847d010000         je       0x142cefa73
0000000142cef8f6  4533e4               xor      r12d, r12d
0000000142cef8f9  84c0                 test     al, al
0000000142cef8fb  0f84b9000000         je       0x142cef9ba
0000000142cef901  4c8b7a28             mov      r15, qword ptr [rdx + 0x28]
0000000142cef905  4d8bce               mov      r9, r14
0000000142cef908  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cef910  4c634334             movsxd   r8, dword ptr [rbx + 0x34]
0000000142cef914  4c8b5a30             mov      r11, qword ptr [rdx + 0x30]
0000000142cef918  418d4002             lea      eax, [r8 + 2]
0000000142cef91c  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cef91f  4b8d3c40             lea      rdi, [r8 + r8*2]
0000000142cef923  48c1e705             shl      rdi, 5
0000000142cef927  48037b08             add      rdi, qword ptr [rbx + 8]
0000000142cef92b  4c8d5760             lea      r10, [rdi + 0x60]
0000000142cef92f  4c895720             mov      qword ptr [rdi + 0x20], r10
0000000142cef933  49897a20             mov      qword ptr [r10 + 0x20], rdi
0000000142cef937  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cef93b  48894738             mov      qword ptr [rdi + 0x38], rax
0000000142cef93f  488b4238             mov      rax, qword ptr [rdx + 0x38]
0000000142cef943  4d894a30             mov      qword ptr [r10 + 0x30], r9
0000000142cef947  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cef94b  4d895128             mov      qword ptr [r9 + 0x28], r10
0000000142cef94f  4d895730             mov      qword ptr [r15 + 0x30], r10
0000000142cef953  4d897a28             mov      qword ptr [r10 + 0x28], r15
0000000142cef957  4c8bfa               mov      r15, rdx
0000000142cef95a  48895730             mov      qword ptr [rdi + 0x30], rdx
0000000142cef95e  48897a28             mov      qword ptr [rdx + 0x28], rdi
0000000142cef962  4c634338             movsxd   r8, dword ptr [rbx + 0x38]
0000000142cef966  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cef96a  4e8d0cc0             lea      r9, [rax + r8*8]
0000000142cef96e  418d4001             lea      eax, [r8 + 1]
0000000142cef972  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cef975  498939               mov      qword ptr [r9], rdi
0000000142cef978  4c894f40             mov      qword ptr [rdi + 0x40], r9
0000000142cef97c  4c894a40             mov      qword ptr [rdx + 0x40], r9
0000000142cef980  498bd3               mov      rdx, r11
0000000142cef983  4d896240             mov      qword ptr [r10 + 0x40], r12
0000000142cef987  4d8be1               mov      r12, r9
0000000142cef98a  4c8bcf               mov      r9, rdi
0000000142cef98d  4c3bdd               cmp      r11, rbp
0000000142cef990  0f857affffff         jne      0x142cef910
0000000142cef996  4c896540             mov      qword ptr [rbp + 0x40], r12
0000000142cef99a  41b501               mov      r13b, 1
0000000142cef99d  48897d30             mov      qword ptr [rbp + 0x30], rdi
0000000142cef9a1  498bd6               mov      rdx, r14
0000000142cef9a4  48896f28             mov      qword ptr [rdi + 0x28], rbp
0000000142cef9a8  498b6e28             mov      rbp, qword ptr [r14 + 0x28]
0000000142cef9ac  4d8b7630             mov      r14, qword ptr [r14 + 0x30]
0000000142cef9b0  44886c2450           mov      byte ptr [rsp + 0x50], r13b
0000000142cef9b5  e9a5020000           jmp      0x142cefc5f
0000000142cef9ba  488b4628             mov      rax, qword ptr [rsi + 0x28]
0000000142cef9be  4c8bca               mov      r9, rdx
0000000142cef9c1  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cef9c6  4c8be8               mov      r13, rax
0000000142cef9c9  0f1f8000000000       nop      dword ptr [rax]
0000000142cef9d0  4d8b5928             mov      r11, qword ptr [r9 + 0x28]
0000000142cef9d4  4c634334             movsxd   r8, dword ptr [rbx + 0x34]
0000000142cef9d8  418d4002             lea      eax, [r8 + 2]
0000000142cef9dc  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cef9df  4b8d3c40             lea      rdi, [r8 + r8*2]
0000000142cef9e3  48c1e705             shl      rdi, 5
0000000142cef9e7  48037b08             add      rdi, qword ptr [rbx + 8]
0000000142cef9eb  4c8d5760             lea      r10, [rdi + 0x60]
0000000142cef9ef  4c895720             mov      qword ptr [rdi + 0x20], r10
0000000142cef9f3  49897a20             mov      qword ptr [r10 + 0x20], rdi
0000000142cef9f7  498b4138             mov      rax, qword ptr [r9 + 0x38]
0000000142cef9fb  48894738             mov      qword ptr [rdi + 0x38], rax
0000000142cef9ff  498b07               mov      rax, qword ptr [r15]
0000000142cefa02  4d894a30             mov      qword ptr [r10 + 0x30], r9
0000000142cefa06  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cefa0a  4d895128             mov      qword ptr [r9 + 0x28], r10
0000000142cefa0e  4d895530             mov      qword ptr [r13 + 0x30], r10
0000000142cefa12  4d896a28             mov      qword ptr [r10 + 0x28], r13
0000000142cefa16  4c8bef               mov      r13, rdi
0000000142cefa19  49897b30             mov      qword ptr [r11 + 0x30], rdi
0000000142cefa1d  4c895f28             mov      qword ptr [rdi + 0x28], r11
0000000142cefa21  4c634338             movsxd   r8, dword ptr [rbx + 0x38]
0000000142cefa25  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cefa29  4e8d0cc0             lea      r9, [rax + r8*8]
0000000142cefa2d  418d4001             lea      eax, [r8 + 1]
0000000142cefa31  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cefa34  498939               mov      qword ptr [r9], rdi
0000000142cefa37  4d894b40             mov      qword ptr [r11 + 0x40], r9
0000000142cefa3b  4c894f40             mov      qword ptr [rdi + 0x40], r9
0000000142cefa3f  4d896240             mov      qword ptr [r10 + 0x40], r12
0000000142cefa43  4d8be1               mov      r12, r9
0000000142cefa46  4d8bcb               mov      r9, r11
0000000142cefa49  4c3bdd               cmp      r11, rbp
0000000142cefa4c  7582                 jne      0x142cef9d0
0000000142cefa4e  4c896640             mov      qword ptr [rsi + 0x40], r12
0000000142cefa52  4532ed               xor      r13b, r13b
0000000142cefa55  48897730             mov      qword ptr [rdi + 0x30], rsi
0000000142cefa59  488bea               mov      rbp, rdx
0000000142cefa5c  48897e28             mov      qword ptr [rsi + 0x28], rdi
0000000142cefa60  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cefa65  488b5228             mov      rdx, qword ptr [rdx + 0x28]
0000000142cefa69  44886c2450           mov      byte ptr [rsp + 0x50], r13b
0000000142cefa6e  e9ec010000           jmp      0x142cefc5f
0000000142cefa73  84c0                 test     al, al
0000000142cefa75  0f84f4000000         je       0x142cefb6f
0000000142cefa7b  4c8b6528             mov      r12, qword ptr [rbp + 0x28]
0000000142cefa7f  488bc2               mov      rax, rdx
0000000142cefa82  488b7a28             mov      rdi, qword ptr [rdx + 0x28]
0000000142cefa86  483bd5               cmp      rdx, rbp
0000000142cefa89  0f84c7000000         je       0x142cefb56
0000000142cefa8f  90                   nop      
0000000142cefa90  488b4038             mov      rax, qword ptr [rax + 0x38]
0000000142cefa94  4c8b7f28             mov      r15, qword ptr [rdi + 0x28]
0000000142cefa98  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cefa9b  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cefa9f  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cefaa2  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cefaa6  0f5cd0               subps    xmm2, xmm0
0000000142cefaa9  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cefaac  0f5cc8               subps    xmm1, xmm0
0000000142cefaaf  0f28c1               movaps   xmm0, xmm1
0000000142cefab2  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cefab6  0f59c2               mulps    xmm0, xmm2
0000000142cefab9  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cefabd  0f59d1               mulps    xmm2, xmm1
0000000142cefac0  0f5cd0               subps    xmm2, xmm0
0000000142cefac3  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cefac7  0fc215314f290002     cmpleps  xmm2, xmmword ptr [rip + 0x294f31]
0000000142cefacf  0f50c2               movmskps eax, xmm2
0000000142cefad2  83f80f               cmp      eax, 0xf
0000000142cefad5  747f                 je       0x142cefb56
0000000142cefad7  4c634334             movsxd   r8, dword ptr [rbx + 0x34]
0000000142cefadb  418d4002             lea      eax, [r8 + 2]
0000000142cefadf  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cefae2  4f8d1c40             lea      r11, [r8 + r8*2]
0000000142cefae6  49c1e305             shl      r11, 5
0000000142cefaea  4c035b08             add      r11, qword ptr [rbx + 8]
0000000142cefaee  4d8d5360             lea      r10, [r11 + 0x60]
0000000142cefaf2  4d895320             mov      qword ptr [r11 + 0x20], r10
0000000142cefaf6  4d895a20             mov      qword ptr [r10 + 0x20], r11
0000000142cefafa  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cefafe  49894338             mov      qword ptr [r11 + 0x38], rax
0000000142cefb02  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cefb06  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cefb0a  49897a30             mov      qword ptr [r10 + 0x30], rdi
0000000142cefb0e  4c895728             mov      qword ptr [rdi + 0x28], r10
0000000142cefb12  4c895230             mov      qword ptr [rdx + 0x30], r10
0000000142cefb16  49895228             mov      qword ptr [r10 + 0x28], rdx
0000000142cefb1a  4d895f30             mov      qword ptr [r15 + 0x30], r11
0000000142cefb1e  4d897b28             mov      qword ptr [r11 + 0x28], r15
0000000142cefb22  4c634338             movsxd   r8, dword ptr [rbx + 0x38]
0000000142cefb26  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cefb2a  4e8d0cc0             lea      r9, [rax + r8*8]
0000000142cefb2e  418d4001             lea      eax, [r8 + 1]
0000000142cefb32  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cefb35  488bc7               mov      rax, rdi
0000000142cefb38  4d8911               mov      qword ptr [r9], r10
0000000142cefb3b  4d894a40             mov      qword ptr [r10 + 0x40], r9
0000000142cefb3f  4c894f40             mov      qword ptr [rdi + 0x40], r9
0000000142cefb43  498bff               mov      rdi, r15
0000000142cefb46  4c894a40             mov      qword ptr [rdx + 0x40], r9
0000000142cefb4a  498bd3               mov      rdx, r11
0000000142cefb4d  483bc5               cmp      rax, rbp
0000000142cefb50  0f853affffff         jne      0x142cefa90
0000000142cefb56  4c897230             mov      qword ptr [rdx + 0x30], r14
0000000142cefb5a  49895628             mov      qword ptr [r14 + 0x28], rdx
0000000142cefb5e  498bd6               mov      rdx, r14
0000000142cefb61  4d8b7630             mov      r14, qword ptr [r14 + 0x30]
0000000142cefb65  498b6c2430           mov      rbp, qword ptr [r12 + 0x30]
0000000142cefb6a  e9f0000000           jmp      0x142cefc5f
0000000142cefb6f  4c8b6e28             mov      r13, qword ptr [rsi + 0x28]
0000000142cefb73  488b7a30             mov      rdi, qword ptr [rdx + 0x30]
0000000142cefb77  483bd5               cmp      rdx, rbp
0000000142cefb7a  0f84cb000000         je       0x142cefc4b
0000000142cefb80  488b4238             mov      rax, qword ptr [rdx + 0x38]
0000000142cefb84  4c8b6730             mov      r12, qword ptr [rdi + 0x30]
0000000142cefb88  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cefb8b  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cefb8f  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cefb92  498b07               mov      rax, qword ptr [r15]
0000000142cefb95  0f5cd0               subps    xmm2, xmm0
0000000142cefb98  0f1008               movups   xmm1, xmmword ptr [rax]
0000000142cefb9b  0f5cc8               subps    xmm1, xmm0
0000000142cefb9e  0f28c1               movaps   xmm0, xmm1
0000000142cefba1  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cefba5  0f59c2               mulps    xmm0, xmm2
0000000142cefba8  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cefbac  0f59d1               mulps    xmm2, xmm1
0000000142cefbaf  0f5cd0               subps    xmm2, xmm0
0000000142cefbb2  0f2805474e2900       movaps   xmm0, xmmword ptr [rip + 0x294e47]
0000000142cefbb9  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cefbbd  0fc2c202             cmpleps  xmm0, xmm2
0000000142cefbc1  0f50c0               movmskps eax, xmm0
0000000142cefbc4  83f80f               cmp      eax, 0xf
0000000142cefbc7  0f847e000000         je       0x142cefc4b
0000000142cefbcd  4c634334             movsxd   r8, dword ptr [rbx + 0x34]
0000000142cefbd1  418d4002             lea      eax, [r8 + 2]
0000000142cefbd5  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cefbd8  4f8d1c40             lea      r11, [r8 + r8*2]
0000000142cefbdc  49c1e305             shl      r11, 5
0000000142cefbe0  4c035b08             add      r11, qword ptr [rbx + 8]
0000000142cefbe4  4d8d5360             lea      r10, [r11 + 0x60]
0000000142cefbe8  4d895320             mov      qword ptr [r11 + 0x20], r10
0000000142cefbec  4d895a20             mov      qword ptr [r10 + 0x20], r11
0000000142cefbf0  498b07               mov      rax, qword ptr [r15]
0000000142cefbf3  49894338             mov      qword ptr [r11 + 0x38], rax
0000000142cefbf7  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cefbfb  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cefbff  49897230             mov      qword ptr [r10 + 0x30], rsi
0000000142cefc03  4c895628             mov      qword ptr [rsi + 0x28], r10
0000000142cefc07  4c895230             mov      qword ptr [rdx + 0x30], r10
0000000142cefc0b  49895228             mov      qword ptr [r10 + 0x28], rdx
0000000142cefc0f  49897b30             mov      qword ptr [r11 + 0x30], rdi
0000000142cefc13  4c895f28             mov      qword ptr [rdi + 0x28], r11
0000000142cefc17  4c634338             movsxd   r8, dword ptr [rbx + 0x38]
0000000142cefc1b  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cefc1f  4e8d0cc0             lea      r9, [rax + r8*8]
0000000142cefc23  418d4001             lea      eax, [r8 + 1]
0000000142cefc27  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cefc2a  4d8911               mov      qword ptr [r9], r10
0000000142cefc2d  4d894a40             mov      qword ptr [r10 + 0x40], r9
0000000142cefc31  4c894a40             mov      qword ptr [rdx + 0x40], r9
0000000142cefc35  488bd7               mov      rdx, rdi
0000000142cefc38  4c894e40             mov      qword ptr [rsi + 0x40], r9
0000000142cefc3c  498bf3               mov      rsi, r11
0000000142cefc3f  498bfc               mov      rdi, r12
0000000142cefc42  483bd5               cmp      rdx, rbp
0000000142cefc45  0f8535ffffff         jne      0x142cefb80
0000000142cefc4b  49897530             mov      qword ptr [r13 + 0x30], rsi
0000000142cefc4f  488bd6               mov      rdx, rsi
0000000142cefc52  4c896e28             mov      qword ptr [rsi + 0x28], r13
0000000142cefc56  498bf5               mov      rsi, r13
0000000142cefc59  440fb66c2450         movzx    r13d, byte ptr [rsp + 0x50]
0000000142cefc5f  4c3bf6               cmp      r14, rsi
0000000142cefc62  0f8538fcffff         jne      0x142cef8a0
0000000142cefc68  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000142cefc6d  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000142cefc72  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cefc77  4584ed               test     r13b, r13b
0000000142cefc7a  4c8b6c2428           mov      r13, qword ptr [rsp + 0x28]
0000000142cefc7f  488bfd               mov      rdi, rbp
0000000142cefc82  480f45fa             cmovne   rdi, rdx
0000000142cefc86  480f45d5             cmovne   rdx, rbp
0000000142cefc8a  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cefc8f  4c8b5a30             mov      r11, qword ptr [rdx + 0x30]
0000000142cefc93  4c3bdf               cmp      r11, rdi
0000000142cefc96  0f8490000000         je       0x142cefd2c
0000000142cefc9c  0f1f4000             nop      dword ptr [rax]
0000000142cefca0  4c634334             movsxd   r8, dword ptr [rbx + 0x34]
0000000142cefca4  418d4002             lea      eax, [r8 + 2]
0000000142cefca8  894334               mov      dword ptr [rbx + 0x34], eax
0000000142cefcab  4f8d0c40             lea      r9, [r8 + r8*2]
0000000142cefcaf  49c1e105             shl      r9, 5
0000000142cefcb3  4c034b08             add      r9, qword ptr [rbx + 8]
0000000142cefcb7  4d8d5160             lea      r10, [r9 + 0x60]
0000000142cefcbb  4d895120             mov      qword ptr [r9 + 0x20], r10
0000000142cefcbf  4d894a20             mov      qword ptr [r10 + 0x20], r9
0000000142cefcc3  498b4638             mov      rax, qword ptr [r14 + 0x38]
0000000142cefcc7  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cefccb  498b4338             mov      rax, qword ptr [r11 + 0x38]
0000000142cefccf  49894238             mov      qword ptr [r10 + 0x38], rax
0000000142cefcd3  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cefcd7  49894230             mov      qword ptr [r10 + 0x30], rax
0000000142cefcdb  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cefcdf  4c895028             mov      qword ptr [rax + 0x28], r10
0000000142cefce3  4d895930             mov      qword ptr [r9 + 0x30], r11
0000000142cefce7  4d894b28             mov      qword ptr [r11 + 0x28], r9
0000000142cefceb  4c895230             mov      qword ptr [rdx + 0x30], r10
0000000142cefcef  49895228             mov      qword ptr [r10 + 0x28], rdx
0000000142cefcf3  48635338             movsxd   rdx, dword ptr [rbx + 0x38]
0000000142cefcf7  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cefcfb  4c8d04d0             lea      r8, [rax + rdx*8]
0000000142cefcff  8d4201               lea      eax, [rdx + 1]
0000000142cefd02  498bd3               mov      rdx, r11
0000000142cefd05  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cefd08  4d8910               mov      qword ptr [r8], r10
0000000142cefd0b  498b4228             mov      rax, qword ptr [r10 + 0x28]
0000000142cefd0f  4d894240             mov      qword ptr [r10 + 0x40], r8
0000000142cefd13  4c894040             mov      qword ptr [rax + 0x40], r8
0000000142cefd17  498b4230             mov      rax, qword ptr [r10 + 0x30]
0000000142cefd1b  4c894040             mov      qword ptr [rax + 0x40], r8
0000000142cefd1f  4d8b5b30             mov      r11, qword ptr [r11 + 0x30]
0000000142cefd23  4c3bdf               cmp      r11, rdi
0000000142cefd26  0f8574ffffff         jne      0x142cefca0
0000000142cefd2c  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cefd30  48894730             mov      qword ptr [rdi + 0x30], rax
0000000142cefd34  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cefd38  48897828             mov      qword ptr [rax + 0x28], rdi
0000000142cefd3c  48635338             movsxd   rdx, dword ptr [rbx + 0x38]
0000000142cefd40  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cefd44  4c8d04d0             lea      r8, [rax + rdx*8]
0000000142cefd48  8d4201               lea      eax, [rdx + 1]
0000000142cefd4b  894338               mov      dword ptr [rbx + 0x38], eax
0000000142cefd4e  498938               mov      qword ptr [r8], rdi
0000000142cefd51  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000142cefd55  4c894740             mov      qword ptr [rdi + 0x40], r8
0000000142cefd59  4c894040             mov      qword ptr [rax + 0x40], r8
0000000142cefd5d  488b4730             mov      rax, qword ptr [rdi + 0x30]
0000000142cefd61  4c894040             mov      qword ptr [rax + 0x40], r8
0000000142cefd65  4883c430             add      rsp, 0x30
0000000142cefd69  415e                 pop      r14
0000000142cefd6b  5f                   pop      rdi
0000000142cefd6c  5b                   pop      rbx
0000000142cefd6d  c3                   ret      
