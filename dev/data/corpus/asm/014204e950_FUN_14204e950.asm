; 0x14204e950..0x14204ed8a linear .pdata disassembly
000000014204e950  4056                 push     rsi
000000014204e952  57                   push     rdi
000000014204e953  4881ec88000000       sub      rsp, 0x88
000000014204e95a  f30f104128           movss    xmm0, dword ptr [rcx + 0x28]
000000014204e95f  488bf2               mov      rsi, rdx
000000014204e962  0f2e02               ucomiss  xmm0, dword ptr [rdx]
000000014204e965  488bf9               mov      rdi, rcx
000000014204e968  751a                 jne      0x14204e984
000000014204e96a  f30f10412c           movss    xmm0, dword ptr [rcx + 0x2c]
000000014204e96f  0f2e4204             ucomiss  xmm0, dword ptr [rdx + 4]
000000014204e973  750f                 jne      0x14204e984
000000014204e975  f30f104130           movss    xmm0, dword ptr [rcx + 0x30]
000000014204e97a  0f2e4208             ucomiss  xmm0, dword ptr [rdx + 8]
000000014204e97e  0f84fc030000         je       0x14204ed80
000000014204e984  48899c2480000000     mov      qword ptr [rsp + 0x80], rbx
000000014204e98c  4c8d8c24a0000000     lea      r9, [rsp + 0xa0]
000000014204e994  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204e998  4c8d8424a8000000     lea      r8, [rsp + 0xa8]
000000014204e9a0  48896c2478           mov      qword ptr [rsp + 0x78], rbp
000000014204e9a5  488d542430           lea      rdx, [rsp + 0x30]
000000014204e9aa  4c89642470           mov      qword ptr [rsp + 0x70], r12
000000014204e9af  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204e9b4  4c896c2468           mov      qword ptr [rsp + 0x68], r13
000000014204e9b9  49bc28a398471a42e201 movabs   r12, 0x1e2421a4798a328
000000014204e9c3  4903dc               add      rbx, r12
000000014204e9c6  4c89742460           mov      qword ptr [rsp + 0x60], r14
000000014204e9cb  48c1cb22             ror      rbx, 0x22
000000014204e9cf  49bd0d1708b33c9e37e1 movabs   r13, 0xe1379e3cb308170d
000000014204e9d9  4933dd               xor      rbx, r13
000000014204e9dc  4c897c2458           mov      qword ptr [rsp + 0x58], r15
000000014204e9e1  48c1cb2b             ror      rbx, 0x2b
000000014204e9e5  e89635fbff           call     0x142001f80
000000014204e9ea  448b8424a0000000     mov      r8d, dword ptr [rsp + 0xa0]
000000014204e9f2  49bf3333333333333333 movabs   r15, 0x3333333333333333
000000014204e9fc  8b8c24a8000000       mov      ecx, dword ptr [rsp + 0xa8]
000000014204ea03  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204ea0b  4c8bf2               mov      r14, rdx
000000014204ea0e  4823542430           and      rdx, qword ptr [rsp + 0x30]
000000014204ea13  4c23742428           and      r14, qword ptr [rsp + 0x28]
000000014204ea18  488bc2               mov      rax, rdx
000000014204ea1b  48d1e8               shr      rax, 1
000000014204ea1e  49d3ee               shr      r14, cl
000000014204ea21  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204ea2b  4823c1               and      rax, rcx
000000014204ea2e  482bd0               sub      rdx, rax
000000014204ea31  488bc2               mov      rax, rdx
000000014204ea34  4923d7               and      rdx, r15
000000014204ea37  48c1e802             shr      rax, 2
000000014204ea3b  4923c7               and      rax, r15
000000014204ea3e  4803c2               add      rax, rdx
000000014204ea41  488bc8               mov      rcx, rax
000000014204ea44  48c1e904             shr      rcx, 4
000000014204ea48  4803c8               add      rcx, rax
000000014204ea4b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204ea55  4823c8               and      rcx, rax
000000014204ea58  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204ea62  480fafc8             imul     rcx, rax
000000014204ea66  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ea6f  48c1e938             shr      rcx, 0x38
000000014204ea73  4803c8               add      rcx, rax
000000014204ea76  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ea7d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ea81  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ea8b  48c1ca38             ror      rdx, 0x38
000000014204ea8f  488d8c24b0000000     lea      rcx, [rsp + 0xb0]
000000014204ea97  4803d0               add      rdx, rax
000000014204ea9a  488b05f7aab201       mov      rax, qword ptr [rip + 0x1b2aaf7]
000000014204eaa1  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204eaa8  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204eab2  4833d0               xor      rdx, rax
000000014204eab5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204eabf  482bd0               sub      rdx, rax
000000014204eac2  0fb6052a967f01       movzx    eax, byte ptr [rip + 0x17f962a]
000000014204eac9  4833d0               xor      rdx, rax
000000014204eacc  48899424b0000000     mov      qword ptr [rsp + 0xb0], rdx
000000014204ead4  e867494ffe           call     0x140543440
000000014204ead9  0f1f8000000000       nop      dword ptr [rax]
000000014204eae0  7513                 jne      0x14204eaf5
000000014204eae2  86c0                 xchg     al, al
000000014204eae4  742b                 je       0x14204eb11
000000014204eae6  90                   nop      
000000014204eae7  90                   nop      
000000014204eae8  0f31                 rdtsc    
000000014204eaea  80c04a               add      al, 0x4a
000000014204eaed  c6c06d               mov      al, 0x6d
000000014204eaf0  c6c193               mov      cl, 0x93
000000014204eaf3  81c6907523c4         add      esi, 0xc4237590
000000014204eaf9  6a0e                 push     0xe
000000014204eafb  5b                   pop      rbx
000000014204eafc  80eb7a               sub      bl, 0x7a
000000014204eaff  f6df                 neg      bh
000000014204eb01  c6c048               mov      al, 0x48
000000014204eb04  e819e70100           call     0x14206d222
000000014204eb09  51                   push     rcx
000000014204eb0a  e873440100           call     0x142062f82
000000014204eb0f  0f8374080000         jae      0x14204f389
000000014204eb15  c1885057201548       ror      dword ptr [rax + 0x15205750], 0x48
000000014204eb1c  8b8424b0000000       mov      eax, dword ptr [rsp + 0xb0]
000000014204eb23  4c8d8c24b0000000     lea      r9, [rsp + 0xb0]
000000014204eb2b  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204eb2f  4c8d8424b8000000     lea      r8, [rsp + 0xb8]
000000014204eb37  488be8               mov      rbp, rax
000000014204eb3a  488d542440           lea      rdx, [rsp + 0x40]
000000014204eb3f  4903dc               add      rbx, r12
000000014204eb42  48c1e815             shr      rax, 0x15
000000014204eb46  48c1e52b             shl      rbp, 0x2b
000000014204eb4a  488d4c2438           lea      rcx, [rsp + 0x38]
000000014204eb4f  480be8               or       rbp, rax
000000014204eb52  48c1cb22             ror      rbx, 0x22
000000014204eb56  41f7de               neg      r14d
000000014204eb59  4933dd               xor      rbx, r13
000000014204eb5c  4963c6               movsxd   rax, r14d
000000014204eb5f  4823e8               and      rbp, rax
000000014204eb62  48c1cb2b             ror      rbx, 0x2b
000000014204eb66  e81534fbff           call     0x142001f80
000000014204eb6b  448b8424b0000000     mov      r8d, dword ptr [rsp + 0xb0]
000000014204eb73  8b8c24b8000000       mov      ecx, dword ptr [rsp + 0xb8]
000000014204eb7a  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204eb82  4c8bf2               mov      r14, rdx
000000014204eb85  4823542440           and      rdx, qword ptr [rsp + 0x40]
000000014204eb8a  4c23742438           and      r14, qword ptr [rsp + 0x38]
000000014204eb8f  488bc2               mov      rax, rdx
000000014204eb92  48d1e8               shr      rax, 1
000000014204eb95  49d3ee               shr      r14, cl
000000014204eb98  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204eba2  4823c1               and      rax, rcx
000000014204eba5  482bd0               sub      rdx, rax
000000014204eba8  488bc2               mov      rax, rdx
000000014204ebab  4923d7               and      rdx, r15
000000014204ebae  48c1e802             shr      rax, 2
000000014204ebb2  4923c7               and      rax, r15
000000014204ebb5  4803c2               add      rax, rdx
000000014204ebb8  488bc8               mov      rcx, rax
000000014204ebbb  48c1e904             shr      rcx, 4
000000014204ebbf  4803c8               add      rcx, rax
000000014204ebc2  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204ebcc  4823c8               and      rcx, rax
000000014204ebcf  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204ebd9  480fafc8             imul     rcx, rax
000000014204ebdd  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ebe6  48c1e938             shr      rcx, 0x38
000000014204ebea  4803c8               add      rcx, rax
000000014204ebed  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ebf4  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ebf8  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ec02  48c1ca38             ror      rdx, 0x38
000000014204ec06  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204ec0b  4803d0               add      rdx, rax
000000014204ec0e  488b0583a9b201       mov      rax, qword ptr [rip + 0x1b2a983]
000000014204ec15  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204ec1c  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204ec26  4833d0               xor      rdx, rax
000000014204ec29  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204ec33  482bd0               sub      rdx, rax
000000014204ec36  0fb605b6947f01       movzx    eax, byte ptr [rip + 0x17f94b6]
000000014204ec3d  4833d0               xor      rdx, rax
000000014204ec40  4889542420           mov      qword ptr [rsp + 0x20], rdx
000000014204ec45  e8f6474ffe           call     0x140543440
000000014204ec4a  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
000000014204ec4f  4c8b6c2468           mov      r13, qword ptr [rsp + 0x68]
000000014204ec54  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
000000014204ec59  0f1f8000000000       nop      dword ptr [rax]
000000014204ec60  80e3ff               and      bl, 0xff
000000014204ec63  86e4                 xchg     ah, ah
000000014204ec65  7134                 jno      0x14204ec9b
000000014204ec67  c6c374               mov      bl, 0x74
000000014204ec6a  80c3e0               add      bl, 0xe0
000000014204ec6d  80c544               add      ch, 0x44
000000014204ec70  5a                   pop      rdx
000000014204ec71  81c25f0cf263         add      edx, 0x63f20c5f
000000014204ec77  0f31                 rdtsc    
000000014204ec79  c6c5e8               mov      ch, 0xe8
000000014204ec7c  c7c34c935e6d         mov      ebx, 0x6d5e934c
000000014204ec82  7292                 jb       0x14204ec16
000000014204ec84  e878810000           call     0x142056e01
000000014204ec89  e8b5ec0000           call     0x14205d943
000000014204ec8e  83c297               add      edx, -0x69
000000014204ec91  58                   pop      rax
000000014204ec92  53                   push     rbx
000000014204ec93  5c                   pop      rsp
000000014204ec94  0f31                 rdtsc    
000000014204ec96  81b9e87178488b442420 cmp      dword ptr [rcx + 0x487871e8], 0x2024448b
000000014204eca0  41f7de               neg      r14d
000000014204eca3  488bc8               mov      rcx, rax
000000014204eca6  488bd5               mov      rdx, rbp
000000014204eca9  48c1e12b             shl      rcx, 0x2b
000000014204ecad  48c1e815             shr      rax, 0x15
000000014204ecb1  480bc8               or       rcx, rax
000000014204ecb4  4963c6               movsxd   rax, r14d
000000014204ecb7  4823c8               and      rcx, rax
000000014204ecba  488b8958020000       mov      rcx, qword ptr [rcx + 0x258]
000000014204ecc1  ff85e4010000         inc      dword ptr [rbp + 0x1e4]
000000014204ecc7  e8f4b7e2ff           call     0x141e7a4c0
000000014204eccc  f30f101510bef200     movss    xmm2, dword ptr [rip + 0xf2be10]
000000014204ecd4  f30f5c573c           subss    xmm2, dword ptr [rdi + 0x3c]
000000014204ecd9  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
000000014204ecde  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
000000014204ece3  0f28ca               movaps   xmm1, xmm2
000000014204ece6  0f28c2               movaps   xmm0, xmm2
000000014204ece9  f30f5916             mulss    xmm2, dword ptr [rsi]
000000014204eced  f30f594e04           mulss    xmm1, dword ptr [rsi + 4]
000000014204ecf2  f30f594608           mulss    xmm0, dword ptr [rsi + 8]
000000014204ecf7  f30f115728           movss    dword ptr [rdi + 0x28], xmm2
000000014204ecfc  f30f114f2c           movss    dword ptr [rdi + 0x2c], xmm1
000000014204ed01  f30f114730           movss    dword ptr [rdi + 0x30], xmm0
000000014204ed06  f30f105604           movss    xmm2, dword ptr [rsi + 4]
000000014204ed0b  f30f5816             addss    xmm2, dword ptr [rsi]
000000014204ed0f  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204ed13  f30f585608           addss    xmm2, dword ptr [rsi + 8]
000000014204ed18  f30f591550c00001     mulss    xmm2, dword ptr [rip + 0x100c050]
000000014204ed20  0f5415c9bdf200       andps    xmm2, xmmword ptr [rip + 0xf2bdc9]
000000014204ed27  0f2f15522af300       comiss   xmm2, dword ptr [rip + 0xf32a52]
000000014204ed2e  0f96c3               setbe    bl
000000014204ed31  4885c0               test     rax, rax
000000014204ed34  7431                 je       0x14204ed67
000000014204ed36  8b80c8000000         mov      eax, dword ptr [rax + 0xc8]
000000014204ed3c  c1e814               shr      eax, 0x14
000000014204ed3f  2401                 and      al, 1
000000014204ed41  3ac3                 cmp      al, bl
000000014204ed43  7422                 je       0x14204ed67
000000014204ed45  488bcf               mov      rcx, rdi
000000014204ed48  e8a3460000           call     0x1420533f0
000000014204ed4d  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014204ed51  0fb6c3               movzx    eax, bl
000000014204ed54  c1e014               shl      eax, 0x14
000000014204ed57  81a1c8000000ffffefff and      dword ptr [rcx + 0xc8], 0xffefffff
000000014204ed61  0981c8000000         or       dword ptr [rcx + 0xc8], eax
000000014204ed67  8b06                 mov      eax, dword ptr [rsi]
000000014204ed69  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
000000014204ed71  894744               mov      dword ptr [rdi + 0x44], eax
000000014204ed74  8b4604               mov      eax, dword ptr [rsi + 4]
000000014204ed77  894748               mov      dword ptr [rdi + 0x48], eax
000000014204ed7a  8b4608               mov      eax, dword ptr [rsi + 8]
000000014204ed7d  89474c               mov      dword ptr [rdi + 0x4c], eax
000000014204ed80  4881c488000000       add      rsp, 0x88
000000014204ed87  5f                   pop      rdi
000000014204ed88  5e                   pop      rsi
000000014204ed89  c3                   ret      
