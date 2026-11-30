; 0x142cdeca0..0x142cdf074 linear .pdata disassembly
0000000142cdeca0  4c8bdc               mov      r11, rsp
0000000142cdeca3  57                   push     rdi
0000000142cdeca4  4155                 push     r13
0000000142cdeca6  4157                 push     r15
0000000142cdeca8  4881ecb0000000       sub      rsp, 0xb0
0000000142cdecaf  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cdecb6  4d8be8               mov      r13, r8
0000000142cdecb9  4c8bfa               mov      r15, rdx
0000000142cdecbc  488bf9               mov      rdi, rcx
0000000142cdecbf  0f84a2030000         je       0x142cdf067
0000000142cdecc5  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cdecc9  85c0                 test     eax, eax
0000000142cdeccb  0f8496030000         je       0x142cdf067
0000000142cdecd1  80b98900000000       cmp      byte ptr [rcx + 0x89], 0
0000000142cdecd8  49896b10             mov      qword ptr [r11 + 0x10], rbp
0000000142cdecdc  488be8               mov      rbp, rax
0000000142cdecdf  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cdece3  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000142cdece7  4d8963e0             mov      qword ptr [r11 - 0x20], r12
0000000142cdeceb  4d8973d8             mov      qword ptr [r11 - 0x28], r14
0000000142cdecef  c6812001000000       mov      byte ptr [rcx + 0x120], 0
0000000142cdecf6  0f84e4000000         je       0x142cdede0
0000000142cdecfc  85c0                 test     eax, eax
0000000142cdecfe  0f8e2b030000         jle      0x142cdf02f
0000000142cded04  33f6                 xor      esi, esi
0000000142cded06  448bf6               mov      r14d, esi
0000000142cded09  0f1f8000000000       nop      dword ptr [rax]
0000000142cded10  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cded14  4a8b5c3034           mov      rbx, qword ptr [rax + r14 + 0x34]
0000000142cded19  460fbf643030         movsx    r12d, word ptr [rax + r14 + 0x30]
0000000142cded1f  488bcb               mov      rcx, rbx
0000000142cded22  e8f95bfdff           call     0x142cb4920
0000000142cded27  84c0                 test     al, al
0000000142cded29  0f859e000000         jne      0x142cdedcd
0000000142cded2f  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cded34  488bcb               mov      rcx, rbx
0000000142cded37  488d542420           lea      rdx, [rsp + 0x20]
0000000142cded3c  e8af5afdff           call     0x142cb47f0
0000000142cded41  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cded46  0f588790000000       addps    xmm0, xmmword ptr [rdi + 0x90]
0000000142cded4d  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cded51  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cded56  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142cded5b  0f11443010           movups   xmmword ptr [rax + rsi + 0x10], xmm0
0000000142cded60  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cded64  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cded69  0f110406             movups   xmmword ptr [rsi + rax], xmm0
0000000142cded6d  418bc4               mov      eax, r12d
0000000142cded70  410faf4718           imul     eax, dword ptr [r15 + 0x18]
0000000142cded75  488b5738             mov      rdx, qword ptr [rdi + 0x38]
0000000142cded79  4863c8               movsxd   rcx, eax
0000000142cded7c  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cded80  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cded84  0f11443220           movups   xmmword ptr [rdx + rsi + 0x20], xmm0
0000000142cded89  4883c630             add      rsi, 0x30
0000000142cded8d  0f109f30010000       movups   xmm3, xmmword ptr [rdi + 0x130]
0000000142cded94  0f28d3               movaps   xmm2, xmm3
0000000142cded97  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cded9b  0f59542420           mulps    xmm2, xmmword ptr [rsp + 0x20]
0000000142cdeda0  0f28ca               movaps   xmm1, xmm2
0000000142cdeda3  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdeda7  f30f58d1             addss    xmm2, xmm1
0000000142cdedab  0f28c1               movaps   xmm0, xmm1
0000000142cdedae  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdedb2  f30f58d0             addss    xmm2, xmm0
0000000142cdedb6  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdedba  0fc2da01             cmpltps  xmm3, xmm2
0000000142cdedbe  0f50c3               movmskps eax, xmm3
0000000142cdedc1  83f80f               cmp      eax, 0xf
0000000142cdedc4  7507                 jne      0x142cdedcd
0000000142cdedc6  c6872001000001       mov      byte ptr [rdi + 0x120], 1
0000000142cdedcd  4983c640             add      r14, 0x40
0000000142cdedd1  4883ed01             sub      rbp, 1
0000000142cdedd5  0f8535ffffff         jne      0x142cded10
0000000142cdeddb  e94f020000           jmp      0x142cdf02f
0000000142cdede0  660f6f0508bd2900     movdqa   xmm0, xmmword ptr [rip + 0x29bd08]
0000000142cdede8  410f544020           andps    xmm0, xmmword ptr [r8 + 0x20]
0000000142cdeded  660f6f153b226b00     movdqa   xmm2, xmmword ptr [rip + 0x6b223b]
0000000142cdedf5  0f29b42490000000     movaps   xmmword ptr [rsp + 0x90], xmm6
0000000142cdedfd  660f6f35eb742c00     movdqa   xmm6, xmmword ptr [rip + 0x2c74eb]
0000000142cdee05  0f29bc2480000000     movaps   xmmword ptr [rsp + 0x80], xmm7
0000000142cdee0d  660f6f3d3b1f4300     movdqa   xmm7, xmmword ptr [rip + 0x431f3b]
0000000142cdee15  410f577810           xorps    xmm7, xmmword ptr [r8 + 0x10]
0000000142cdee1a  410f5e7020           divps    xmm6, xmmword ptr [r8 + 0x20]
0000000142cdee1f  0fc2d001             cmpltps  xmm2, xmm0
0000000142cdee23  0f54f2               andps    xmm6, xmm2
0000000142cdee26  0f5515d35b2a00       andnps   xmm2, xmmword ptr [rip + 0x2a5bd3]
0000000142cdee2d  0f56f2               orps     xmm6, xmm2
0000000142cdee30  85c0                 test     eax, eax
0000000142cdee32  0f8ee7010000         jle      0x142cdf01f
0000000142cdee38  440f29442470         movaps   xmmword ptr [rsp + 0x70], xmm8
0000000142cdee3e  33f6                 xor      esi, esi
0000000142cdee40  66440f6f0597722a00   movdqa   xmm8, xmmword ptr [rip + 0x2a7297]
0000000142cdee49  448bf6               mov      r14d, esi
0000000142cdee4c  440f294c2460         movaps   xmmword ptr [rsp + 0x60], xmm9
0000000142cdee52  66440f6f0d051f4300   movdqa   xmm9, xmmword ptr [rip + 0x431f05]
0000000142cdee5b  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000142cdee61  66440f6f15061f4300   movdqa   xmm10, xmmword ptr [rip + 0x431f06]
0000000142cdee6a  440f295c2440         movaps   xmmword ptr [rsp + 0x40], xmm11
0000000142cdee70  f3440f101d6bbc2900   movss    xmm11, dword ptr [rip + 0x29bc6b]
0000000142cdee79  0f1f8000000000       nop      dword ptr [rax]
0000000142cdee80  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cdee84  4a8b5c3034           mov      rbx, qword ptr [rax + r14 + 0x34]
0000000142cdee89  460fbf643030         movsx    r12d, word ptr [rax + r14 + 0x30]
0000000142cdee8f  488bcb               mov      rcx, rbx
0000000142cdee92  e8895afdff           call     0x142cb4920
0000000142cdee97  84c0                 test     al, al
0000000142cdee99  0f855a010000         jne      0x142cdeff9
0000000142cdee9f  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cdeea4  488bcb               mov      rcx, rbx
0000000142cdeea7  488d542420           lea      rdx, [rsp + 0x20]
0000000142cdeeac  e83f59fdff           call     0x142cb47f0
0000000142cdeeb1  0f285c2430           movaps   xmm3, xmmword ptr [rsp + 0x30]
0000000142cdeeb6  0f28e7               movaps   xmm4, xmm7
0000000142cdeeb9  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cdeebd  0f28c3               movaps   xmm0, xmm3
0000000142cdeec0  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdeec4  0f28cb               movaps   xmm1, xmm3
0000000142cdeec7  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdeecb  0f28d7               movaps   xmm2, xmm7
0000000142cdeece  0f59cf               mulps    xmm1, xmm7
0000000142cdeed1  0fc6d74e             shufps   xmm2, xmm7, 0x4e
0000000142cdeed5  410f57d1             xorps    xmm2, xmm9
0000000142cdeed9  0fc6e71b             shufps   xmm4, xmm7, 0x1b
0000000142cdeedd  410f57e2             xorps    xmm4, xmm10
0000000142cdeee1  0f59e0               mulps    xmm4, xmm0
0000000142cdeee4  0f28c3               movaps   xmm0, xmm3
0000000142cdeee7  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdeeeb  0f59d0               mulps    xmm2, xmm0
0000000142cdeeee  0f28c7               movaps   xmm0, xmm7
0000000142cdeef1  0f58e1               addps    xmm4, xmm1
0000000142cdeef4  0fc6c7b1             shufps   xmm0, xmm7, 0xb1
0000000142cdeef8  410f57c0             xorps    xmm0, xmm8
0000000142cdeefc  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdef00  0f59c3               mulps    xmm0, xmm3
0000000142cdef03  0f58e2               addps    xmm4, xmm2
0000000142cdef06  0f58e0               addps    xmm4, xmm0
0000000142cdef09  0f28c4               movaps   xmm0, xmm4
0000000142cdef0c  0f59c4               mulps    xmm0, xmm4
0000000142cdef0f  0f28c8               movaps   xmm1, xmm0
0000000142cdef12  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdef16  0f58c8               addps    xmm1, xmm0
0000000142cdef19  0f28d1               movaps   xmm2, xmm1
0000000142cdef1c  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cdef20  0f58d1               addps    xmm2, xmm1
0000000142cdef23  0f57c9               xorps    xmm1, xmm1
0000000142cdef26  f3410f10cb           movss    xmm1, xmm11
0000000142cdef2b  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdef2f  f30f5eca             divss    xmm1, xmm2
0000000142cdef33  0f28d7               movaps   xmm2, xmm7
0000000142cdef36  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cdef3a  0f59cc               mulps    xmm1, xmm4
0000000142cdef3d  0fc6d7c9             shufps   xmm2, xmm7, 0xc9
0000000142cdef41  0f28c2               movaps   xmm0, xmm2
0000000142cdef44  0f114c3010           movups   xmmword ptr [rax + rsi + 0x10], xmm1
0000000142cdef49  0f285c2420           movaps   xmm3, xmmword ptr [rsp + 0x20]
0000000142cdef4e  410f5c5d00           subps    xmm3, xmmword ptr [r13]
0000000142cdef53  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cdef57  0f59c3               mulps    xmm0, xmm3
0000000142cdef5a  0f28cb               movaps   xmm1, xmm3
0000000142cdef5d  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cdef61  0f59cf               mulps    xmm1, xmm7
0000000142cdef64  0f5cc8               subps    xmm1, xmm0
0000000142cdef67  0f28c7               movaps   xmm0, xmm7
0000000142cdef6a  0fc6c7ff             shufps   xmm0, xmm7, 0xff
0000000142cdef6e  0f59c3               mulps    xmm0, xmm3
0000000142cdef71  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdef75  0f58c1               addps    xmm0, xmm1
0000000142cdef78  0f28c8               movaps   xmm1, xmm0
0000000142cdef7b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdef7f  0f59cf               mulps    xmm1, xmm7
0000000142cdef82  0f59c2               mulps    xmm0, xmm2
0000000142cdef85  0f5cc8               subps    xmm1, xmm0
0000000142cdef88  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdef8c  0f58c9               addps    xmm1, xmm1
0000000142cdef8f  0f58cb               addps    xmm1, xmm3
0000000142cdef92  0f59ce               mulps    xmm1, xmm6
0000000142cdef95  0f110c06             movups   xmmword ptr [rsi + rax], xmm1
0000000142cdef99  418bc4               mov      eax, r12d
0000000142cdef9c  410faf4718           imul     eax, dword ptr [r15 + 0x18]
0000000142cdefa1  488b5738             mov      rdx, qword ptr [rdi + 0x38]
0000000142cdefa5  4863c8               movsxd   rcx, eax
0000000142cdefa8  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cdefac  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cdefb0  0f11443220           movups   xmmword ptr [rdx + rsi + 0x20], xmm0
0000000142cdefb5  4883c630             add      rsi, 0x30
0000000142cdefb9  0f109f30010000       movups   xmm3, xmmword ptr [rdi + 0x130]
0000000142cdefc0  0f28d3               movaps   xmm2, xmm3
0000000142cdefc3  0f59542420           mulps    xmm2, xmmword ptr [rsp + 0x20]
0000000142cdefc8  0f28ca               movaps   xmm1, xmm2
0000000142cdefcb  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cdefcf  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cdefd3  f30f58d1             addss    xmm2, xmm1
0000000142cdefd7  0f28c1               movaps   xmm0, xmm1
0000000142cdefda  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cdefde  f30f58d0             addss    xmm2, xmm0
0000000142cdefe2  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cdefe6  0fc2da01             cmpltps  xmm3, xmm2
0000000142cdefea  0f50c3               movmskps eax, xmm3
0000000142cdefed  83f80f               cmp      eax, 0xf
0000000142cdeff0  7507                 jne      0x142cdeff9
0000000142cdeff2  c6872001000001       mov      byte ptr [rdi + 0x120], 1
0000000142cdeff9  4983c640             add      r14, 0x40
0000000142cdeffd  4883ed01             sub      rbp, 1
0000000142cdf001  0f8579feffff         jne      0x142cdee80
0000000142cdf007  440f285c2440         movaps   xmm11, xmmword ptr [rsp + 0x40]
0000000142cdf00d  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000142cdf013  440f284c2460         movaps   xmm9, xmmword ptr [rsp + 0x60]
0000000142cdf019  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cdf01f  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000142cdf027  0f28bc2480000000     movaps   xmm7, xmmword ptr [rsp + 0x80]
0000000142cdf02f  4c8b4738             mov      r8, qword ptr [rdi + 0x38]
0000000142cdf033  488d4f40             lea      rcx, [rdi + 0x40]
0000000142cdf037  498bd7               mov      rdx, r15
0000000142cdf03a  e801280300           call     0x142d11840
0000000142cdf03f  4c8bb424a0000000     mov      r14, qword ptr [rsp + 0xa0]
0000000142cdf047  4c8ba424a8000000     mov      r12, qword ptr [rsp + 0xa8]
0000000142cdf04f  488bb424e0000000     mov      rsi, qword ptr [rsp + 0xe0]
0000000142cdf057  488bac24d8000000     mov      rbp, qword ptr [rsp + 0xd8]
0000000142cdf05f  488b9c24d0000000     mov      rbx, qword ptr [rsp + 0xd0]
0000000142cdf067  4881c4b0000000       add      rsp, 0xb0
0000000142cdf06e  415f                 pop      r15
0000000142cdf070  415d                 pop      r13
0000000142cdf072  5f                   pop      rdi
0000000142cdf073  c3                   ret      
