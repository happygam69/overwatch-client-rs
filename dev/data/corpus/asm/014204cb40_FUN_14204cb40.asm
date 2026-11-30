; 0x14204cb40..0x14204d07c linear .pdata disassembly
000000014204cb40  4885d2               test     rdx, rdx
000000014204cb43  0f8432050000         je       0x14204d07b
000000014204cb49  56                   push     rsi
000000014204cb4a  57                   push     rdi
000000014204cb4b  4883ec58             sub      rsp, 0x58
000000014204cb4f  488b81e8000000       mov      rax, qword ptr [rcx + 0xe8]
000000014204cb56  488bf2               mov      rsi, rdx
000000014204cb59  488bf9               mov      rdi, rcx
000000014204cb5c  4885c0               test     rax, rax
000000014204cb5f  750b                 jne      0x14204cb6c
000000014204cb61  836170fe             and      dword ptr [rcx + 0x70], 0xfffffffe
000000014204cb65  4883c458             add      rsp, 0x58
000000014204cb69  5f                   pop      rdi
000000014204cb6a  5e                   pop      rsi
000000014204cb6b  c3                   ret      
000000014204cb6c  f6401c60             test     byte ptr [rax + 0x1c], 0x60
000000014204cb70  7552                 jne      0x14204cbc4
000000014204cb72  488b9250020000       mov      rdx, qword ptr [rdx + 0x250]
000000014204cb79  4885d2               test     rdx, rdx
000000014204cb7c  0f84f3040000         je       0x14204d075
000000014204cb82  488b0d673c0f02       mov      rcx, qword ptr [rip + 0x20f3c67]
000000014204cb89  0f57c0               xorps    xmm0, xmm0
000000014204cb8c  4885c9               test     rcx, rcx
000000014204cb8f  7807                 js       0x14204cb98
000000014204cb91  f2480f2ac1           cvtsi2sd xmm0, rcx
000000014204cb96  eb15                 jmp      0x14204cbad
000000014204cb98  488bc1               mov      rax, rcx
000000014204cb9b  83e101               and      ecx, 1
000000014204cb9e  48d1e8               shr      rax, 1
000000014204cba1  480bc1               or       rax, rcx
000000014204cba4  f2480f2ac0           cvtsi2sd xmm0, rax
000000014204cba9  f20f58c0             addsd    xmm0, xmm0
000000014204cbad  f20f59053381f300     mulsd    xmm0, qword ptr [rip + 0xf38133]
000000014204cbb5  f20f1182c0060000     movsd    qword ptr [rdx + 0x6c0], xmm0
000000014204cbbd  4883c458             add      rsp, 0x58
000000014204cbc1  5f                   pop      rdi
000000014204cbc2  5e                   pop      rsi
000000014204cbc3  c3                   ret      
000000014204cbc4  833d9118100202       cmp      dword ptr [rip + 0x2101891], 2
000000014204cbcb  488bce               mov      rcx, rsi
000000014204cbce  48895c2470           mov      qword ptr [rsp + 0x70], rbx
000000014204cbd3  48896c2450           mov      qword ptr [rsp + 0x50], rbp
000000014204cbd8  4c89642448           mov      qword ptr [rsp + 0x48], r12
000000014204cbdd  4c896c2440           mov      qword ptr [rsp + 0x40], r13
000000014204cbe2  4c897c2430           mov      qword ptr [rsp + 0x30], r15
000000014204cbe7  410f94c7             sete     r15b
000000014204cbeb  33d2                 xor      edx, edx
000000014204cbed  e8ee40fbff           call     0x142000ce0
000000014204cbf2  488b4f38             mov      rcx, qword ptr [rdi + 0x38]
000000014204cbf6  4533e4               xor      r12d, r12d
000000014204cbf9  4885c9               test     rcx, rcx
000000014204cbfc  7409                 je       0x14204cc07
000000014204cbfe  e8cd85adff           call     0x141b251d0
000000014204cc03  4c896738             mov      qword ptr [rdi + 0x38], r12
000000014204cc07  488b4f40             mov      rcx, qword ptr [rdi + 0x40]
000000014204cc0b  4885c9               test     rcx, rcx
000000014204cc0e  7409                 je       0x14204cc19
000000014204cc10  e8bb85adff           call     0x141b251d0
000000014204cc15  4c896740             mov      qword ptr [rdi + 0x40], r12
000000014204cc19  488b87e8000000       mov      rax, qword ptr [rdi + 0xe8]
000000014204cc20  48894738             mov      qword ptr [rdi + 0x38], rax
000000014204cc24  4c89a7e8000000       mov      qword ptr [rdi + 0xe8], r12
000000014204cc2b  f6401c40             test     byte ptr [rax + 0x1c], 0x40
000000014204cc2f  740d                 je       0x14204cc3e
000000014204cc31  ba02000000           mov      edx, 2
000000014204cc36  488bce               mov      rcx, rsi
000000014204cc39  e892f557fe           call     0x1405cc1d0
000000014204cc3e  488b9e50020000       mov      rbx, qword ptr [rsi + 0x250]
000000014204cc45  488bcf               mov      rcx, rdi
000000014204cc48  4c89742438           mov      qword ptr [rsp + 0x38], r14
000000014204cc4d  4032ed               xor      bpl, bpl
000000014204cc50  e89bd6ffff           call     0x14204a2f0
000000014204cc55  488d542478           lea      rdx, [rsp + 0x78]
000000014204cc5a  488bcb               mov      rcx, rbx
000000014204cc5d  e89e2bfeff           call     0x14202f800
000000014204cc62  b9ffff0000           mov      ecx, 0xffff
000000014204cc67  663908               cmp      word ptr [rax], cx
000000014204cc6a  0f842f010000         je       0x14204cd9f
000000014204cc70  4584ff               test     r15b, r15b
000000014204cc73  7406                 je       0x14204cc7b
000000014204cc75  40386f28             cmp      byte ptr [rdi + 0x28], bpl
000000014204cc79  7515                 jne      0x14204cc90
000000014204cc7b  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204cc7f  488b4840             mov      rcx, qword ptr [rax + 0x40]
000000014204cc83  4885c9               test     rcx, rcx
000000014204cc86  7408                 je       0x14204cc90
000000014204cc88  4c396148             cmp      qword ptr [rcx + 0x48], r12
000000014204cc8c  400f95c5             setne    bpl
000000014204cc90  488b4730             mov      rax, qword ptr [rdi + 0x30]
000000014204cc94  4084ed               test     bpl, bpl
000000014204cc97  0f84f4000000         je       0x14204cd91
000000014204cc9d  4885c0               test     rax, rax
000000014204cca0  7409                 je       0x14204ccab
000000014204cca2  488d4f30             lea      rcx, [rdi + 0x30]
000000014204cca6  e8c5420800           call     0x1420d0f70
000000014204ccab  488d5728             lea      rdx, [rdi + 0x28]
000000014204ccaf  488bcf               mov      rcx, rdi
000000014204ccb2  e839420800           call     0x1420d0ef0
000000014204ccb7  48894730             mov      qword ptr [rdi + 0x30], rax
000000014204ccbb  44386729             cmp      byte ptr [rdi + 0x29], r12b
000000014204ccbf  0f84a9000000         je       0x14204cd6e
000000014204ccc5  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204ccc9  0fbf4856             movsx    ecx, word ptr [rax + 0x56]
000000014204cccd  898fb4000000         mov      dword ptr [rdi + 0xb4], ecx
000000014204ccd3  3b8fb0000000         cmp      ecx, dword ptr [rdi + 0xb0]
000000014204ccd9  0f8e8f000000         jle      0x14204cd6e
000000014204ccdf  898fb0000000         mov      dword ptr [rdi + 0xb0], ecx
000000014204cce5  488b8fa8000000       mov      rcx, qword ptr [rdi + 0xa8]
000000014204ccec  e89f32b6ff           call     0x141baff90
000000014204ccf1  488b8f90000000       mov      rcx, qword ptr [rdi + 0x90]
000000014204ccf8  e89332b6ff           call     0x141baff90
000000014204ccfd  8b8fb0000000         mov      ecx, dword ptr [rdi + 0xb0]
000000014204cd03  ba10000000           mov      edx, 0x10
000000014204cd08  c1e105               shl      ecx, 5
000000014204cd0b  e8d033b6ff           call     0x141bb00e0
000000014204cd10  488987a8000000       mov      qword ptr [rdi + 0xa8], rax
000000014204cd17  e814feadff           call     0x141b2cb30
000000014204cd1c  8b8fb0000000         mov      ecx, dword ptr [rdi + 0xb0]
000000014204cd22  ba10000000           mov      edx, 0x10
000000014204cd27  8d0c49               lea      ecx, [rcx + rcx*2]
000000014204cd2a  84c0                 test     al, al
000000014204cd2c  7423                 je       0x14204cd51
000000014204cd2e  c1e105               shl      ecx, 5
000000014204cd31  e8aa33b6ff           call     0x141bb00e0
000000014204cd36  48638fb0000000       movsxd   rcx, dword ptr [rdi + 0xb0]
000000014204cd3d  488d1449             lea      rdx, [rcx + rcx*2]
000000014204cd41  48c1e204             shl      rdx, 4
000000014204cd45  4803d0               add      rdx, rax
000000014204cd48  48899798000000       mov      qword ptr [rdi + 0x98], rdx
000000014204cd4f  eb0f                 jmp      0x14204cd60
000000014204cd51  c1e104               shl      ecx, 4
000000014204cd54  e88733b6ff           call     0x141bb00e0
000000014204cd59  4c89a798000000       mov      qword ptr [rdi + 0x98], r12
000000014204cd60  488987a0000000       mov      qword ptr [rdi + 0xa0], rax
000000014204cd67  48898790000000       mov      qword ptr [rdi + 0x90], rax
000000014204cd6e  f6864802000004       test     byte ptr [rsi + 0x248], 4
000000014204cd75  488b4f30             mov      rcx, qword ptr [rdi + 0x30]
000000014204cd79  7407                 je       0x14204cd82
000000014204cd7b  e800430800           call     0x1420d1080
000000014204cd80  eb1d                 jmp      0x14204cd9f
000000014204cd82  e819430800           call     0x1420d10a0
000000014204cd87  488bcf               mov      rcx, rdi
000000014204cd8a  e811cbffff           call     0x1420498a0
000000014204cd8f  eb0e                 jmp      0x14204cd9f
000000014204cd91  4885c0               test     rax, rax
000000014204cd94  7409                 je       0x14204cd9f
000000014204cd96  488d4f30             lea      rcx, [rdi + 0x30]
000000014204cd9a  e8d1410800           call     0x1420d0f70
000000014204cd9f  488bcf               mov      rcx, rdi
000000014204cda2  e899e1ffff           call     0x14204af40
000000014204cda7  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
000000014204cdb1  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014204cdbb  48030dc6219601       add      rcx, qword ptr [rip + 0x19621c6]
000000014204cdc2  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
000000014204cdcc  4833c8               xor      rcx, rax
000000014204cdcf  49bd0d1708b33c9e37e1 movabs   r13, 0xe1379e3cb308170d
000000014204cdd9  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204cde3  4803c8               add      rcx, rax
000000014204cde6  0f84c9010000         je       0x14204cfb5
000000014204cdec  488b01               mov      rax, qword ptr [rcx]
000000014204cdef  ff5068               call     qword ptr [rax + 0x68]
000000014204cdf2  84c0                 test     al, al
000000014204cdf4  0f85bb010000         jne      0x14204cfb5
000000014204cdfa  4c8b4f38             mov      r9, qword ptr [rdi + 0x38]
000000014204cdfe  4d85c9               test     r9, r9
000000014204ce01  0f84ae010000         je       0x14204cfb5
000000014204ce07  4c8d87e0000000       lea      r8, [rdi + 0xe0]
000000014204ce0e  488d97d8000000       lea      rdx, [rdi + 0xd8]
000000014204ce15  488d8fdc000000       lea      rcx, [rdi + 0xdc]
000000014204ce1c  e82fceacff           call     0x141b19c50
000000014204ce21  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204ce25  4c8d4c2478           lea      r9, [rsp + 0x78]
000000014204ce2a  4903df               add      rbx, r15
000000014204ce2d  4c8d842480000000     lea      r8, [rsp + 0x80]
000000014204ce35  48c1cb22             ror      rbx, 0x22
000000014204ce39  488d542428           lea      rdx, [rsp + 0x28]
000000014204ce3e  4933dd               xor      rbx, r13
000000014204ce41  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204ce46  48c1cb2b             ror      rbx, 0x2b
000000014204ce4a  e83151fbff           call     0x142001f80
000000014204ce4f  8b542478             mov      edx, dword ptr [rsp + 0x78]
000000014204ce53  49b85555555555555555 movabs   r8, 0x5555555555555555
000000014204ce5d  8b8c2480000000       mov      ecx, dword ptr [rsp + 0x80]
000000014204ce64  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
000000014204ce69  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
000000014204ce71  4c23f0               and      r14, rax
000000014204ce74  49d3ee               shr      r14, cl
000000014204ce77  488b4c2428           mov      rcx, qword ptr [rsp + 0x28]
000000014204ce7c  4823c8               and      rcx, rax
000000014204ce7f  488bc1               mov      rax, rcx
000000014204ce82  48d1e8               shr      rax, 1
000000014204ce85  4923c0               and      rax, r8
000000014204ce88  49b83333333333333333 movabs   r8, 0x3333333333333333
000000014204ce92  482bc8               sub      rcx, rax
000000014204ce95  488bc1               mov      rax, rcx
000000014204ce98  4923c8               and      rcx, r8
000000014204ce9b  48c1e802             shr      rax, 2
000000014204ce9f  4923c0               and      rax, r8
000000014204cea2  4803c1               add      rax, rcx
000000014204cea5  488bc8               mov      rcx, rax
000000014204cea8  48c1e904             shr      rcx, 4
000000014204ceac  4803c8               add      rcx, rax
000000014204ceaf  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204ceb9  4823c8               and      rcx, rax
000000014204cebc  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204cec6  480fafc8             imul     rcx, rax
000000014204ceca  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
000000014204ced2  48c1e938             shr      rcx, 0x38
000000014204ced6  4803c8               add      rcx, rax
000000014204ced9  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204cee0  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204cee4  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ceee  48c1ca38             ror      rdx, 0x38
000000014204cef2  488d8c2488000000     lea      rcx, [rsp + 0x88]
000000014204cefa  4803d0               add      rdx, rax
000000014204cefd  488b0594c6b201       mov      rax, qword ptr [rip + 0x1b2c694]
000000014204cf04  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204cf0b  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204cf15  4833d0               xor      rdx, rax
000000014204cf18  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204cf22  482bd0               sub      rdx, rax
000000014204cf25  0fb605c7b17f01       movzx    eax, byte ptr [rip + 0x17fb1c7]
000000014204cf2c  4833d0               xor      rdx, rax
000000014204cf2f  4889942488000000     mov      qword ptr [rsp + 0x88], rdx
000000014204cf37  e804654ffe           call     0x140543440
000000014204cf3c  0f1f4000             nop      dword ptr [rax]
000000014204cf40  f8                   clc      
000000014204cf41  8ad2                 mov      dl, dl
000000014204cf43  7317                 jae      0x14204cf5c
000000014204cf45  e8eab20000           call     0x142058234
000000014204cf4a  80c23b               add      dl, 0x3b
000000014204cf4d  f6da                 neg      dl
000000014204cf4f  81ef23ebf2f6         sub      edi, 0xf6f2eb23
000000014204cf55  80c2bd               add      dl, 0xbd
000000014204cf58  80c795               add      bh, 0x95
000000014204cf5b  e8731d0100           call     0x14205ecd3
000000014204cf60  80c140               add      cl, 0x40
000000014204cf63  e8498b0100           call     0x142065ab1
000000014204cf68  68a677a27b           push     0x7ba277a6
000000014204cf6d  c7c045e9de12         mov      eax, 0x12dee945
000000014204cf73  81c64495a566         add      esi, 0x66a59544
000000014204cf79  0386ff873801         add      eax, dword ptr [rsi + 0x13887ff]
000000014204cf7f  0000                 add      byte ptr [rax], al
000000014204cf81  41f7de               neg      r14d
000000014204cf84  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
000000014204cf8c  488bc8               mov      rcx, rax
000000014204cf8f  48c1e815             shr      rax, 0x15
000000014204cf93  48c1e12b             shl      rcx, 0x2b
000000014204cf97  480bc8               or       rcx, rax
000000014204cf9a  4963c6               movsxd   rax, r14d
000000014204cf9d  4823c8               and      rcx, rax
000000014204cfa0  488bd1               mov      rdx, rcx
000000014204cfa3  ff81e4010000         inc      dword ptr [rcx + 0x1e4]
000000014204cfa9  488b8958020000       mov      rcx, qword ptr [rcx + 0x258]
000000014204cfb0  e80bd5e2ff           call     0x141e7a4c0
000000014204cfb5  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
000000014204cfba  4084ed               test     bpl, bpl
000000014204cfbd  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
000000014204cfc2  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
000000014204cfc7  740a                 je       0x14204cfd3
000000014204cfc9  b201                 mov      dl, 1
000000014204cfcb  488bce               mov      rcx, rsi
000000014204cfce  e84d31fbff           call     0x142000120
000000014204cfd3  488b4738             mov      rax, qword ptr [rdi + 0x38]
000000014204cfd7  48ba0000000000020000 movabs   rdx, 0x20000000000
000000014204cfe1  488bce               mov      rcx, rsi
000000014204cfe4  f7402000100000       test     dword ptr [rax + 0x20], 0x1000
000000014204cfeb  7407                 je       0x14204cff4
000000014204cfed  e8def157fe           call     0x1405cc1d0
000000014204cff2  eb05                 jmp      0x14204cff9
000000014204cff4  e8d78c57fe           call     0x1405c5cd0
000000014204cff9  48ba0000000000040000 movabs   rdx, 0x40000000000
000000014204d003  488bce               mov      rcx, rsi
000000014204d006  e8c5f157fe           call     0x1405cc1d0
000000014204d00b  488bcf               mov      rcx, rdi
000000014204d00e  e89da8ffff           call     0x1420478b0
000000014204d013  ba08000000           mov      edx, 8
000000014204d018  488bce               mov      rcx, rsi
000000014204d01b  e8803dfbff           call     0x142000da0
000000014204d020  488b87f0000000       mov      rax, qword ptr [rdi + 0xf0]
000000014204d027  4c8b87f8000000       mov      r8, qword ptr [rdi + 0xf8]
000000014204d02e  4c89a7f0000000       mov      qword ptr [rdi + 0xf0], r12
000000014204d035  4c89a7f8000000       mov      qword ptr [rdi + 0xf8], r12
000000014204d03c  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014204d041  4885c0               test     rax, rax
000000014204d044  7419                 je       0x14204d05f
000000014204d046  488b4f08             mov      rcx, qword ptr [rdi + 8]
000000014204d04a  ba01000000           mov      edx, 1
000000014204d04f  4903cf               add      rcx, r15
000000014204d052  48c1c922             ror      rcx, 0x22
000000014204d056  4933cd               xor      rcx, r13
000000014204d059  48c1c92b             ror      rcx, 0x2b
000000014204d05d  ffd0                 call     rax
000000014204d05f  8b4770               mov      eax, dword ptr [rdi + 0x70]
000000014204d062  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
000000014204d067  83e0fe               and      eax, 0xfffffffe
000000014204d06a  4c8b6c2440           mov      r13, qword ptr [rsp + 0x40]
000000014204d06f  83c802               or       eax, 2
000000014204d072  894770               mov      dword ptr [rdi + 0x70], eax
000000014204d075  4883c458             add      rsp, 0x58
000000014204d079  5f                   pop      rdi
000000014204d07a  5e                   pop      rsi
000000014204d07b  c3                   ret      
