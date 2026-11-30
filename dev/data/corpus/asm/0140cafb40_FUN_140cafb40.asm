; 0x140cafb40..0x140caffd7 linear .pdata disassembly
0000000140cafb40  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cafb45  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140cafb4a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140cafb4f  57                   push     rdi
0000000140cafb50  4154                 push     r12
0000000140cafb52  4155                 push     r13
0000000140cafb54  4156                 push     r14
0000000140cafb56  4157                 push     r15
0000000140cafb58  4883ec20             sub      rsp, 0x20
0000000140cafb5c  488bf9               mov      rdi, rcx
0000000140cafb5f  4c63e2               movsxd   r12, edx
0000000140cafb62  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140cafb65  4c8d7708             lea      r14, [rdi + 8]
0000000140cafb69  496306               movsxd   rax, dword ptr [r14]
0000000140cafb6c  03c9                 add      ecx, ecx
0000000140cafb6e  d1f9                 sar      ecx, 1
0000000140cafb70  498bf0               mov      rsi, r8
0000000140cafb73  8d5801               lea      ebx, [rax + 1]
0000000140cafb76  3bd9                 cmp      ebx, ecx
0000000140cafb78  0f8ff8020000         jg       0x140cafe76
0000000140cafb7e  488b17               mov      rdx, qword ptr [rdi]
0000000140cafb81  488bc8               mov      rcx, rax
0000000140cafb84  48c1e106             shl      rcx, 6
0000000140cafb88  443be0               cmp      r12d, eax
0000000140cafb8b  0f8d87020000         jge      0x140cafe18
0000000140cafb91  8b4411c8             mov      eax, dword ptr [rcx + rdx - 0x38]
0000000140cafb95  4d8bcc               mov      r9, r12
0000000140cafb98  89441108             mov      dword ptr [rcx + rdx + 8], eax
0000000140cafb9c  488b4411d0           mov      rax, qword ptr [rcx + rdx - 0x30]
0000000140cafba1  4889441110           mov      qword ptr [rcx + rdx + 0x10], rax
0000000140cafba6  8b4411d8             mov      eax, dword ptr [rcx + rdx - 0x28]
0000000140cafbaa  89441118             mov      dword ptr [rcx + rdx + 0x18], eax
0000000140cafbae  8b4411dc             mov      eax, dword ptr [rcx + rdx - 0x24]
0000000140cafbb2  8944111c             mov      dword ptr [rcx + rdx + 0x1c], eax
0000000140cafbb6  8b4411e0             mov      eax, dword ptr [rcx + rdx - 0x20]
0000000140cafbba  89441120             mov      dword ptr [rcx + rdx + 0x20], eax
0000000140cafbbe  488d056b054602       lea      rax, [rip + 0x246056b]
0000000140cafbc5  48890411             mov      qword ptr [rcx + rdx], rax
0000000140cafbc9  8b4411e8             mov      eax, dword ptr [rcx + rdx - 0x18]
0000000140cafbcd  89441128             mov      dword ptr [rcx + rdx + 0x28], eax
0000000140cafbd1  8b4411ec             mov      eax, dword ptr [rcx + rdx - 0x14]
0000000140cafbd5  8944112c             mov      dword ptr [rcx + rdx + 0x2c], eax
0000000140cafbd9  0f104411f0           movups   xmm0, xmmword ptr [rcx + rdx - 0x10]
0000000140cafbde  0f11441130           movups   xmmword ptr [rcx + rdx + 0x30], xmm0
0000000140cafbe3  49630e               movsxd   rcx, dword ptr [r14]
0000000140cafbe6  8bc1                 mov      eax, ecx
0000000140cafbe8  488bd1               mov      rdx, rcx
0000000140cafbeb  412bc4               sub      eax, r12d
0000000140cafbee  48c1e206             shl      rdx, 6
0000000140cafbf2  480317               add      rdx, qword ptr [rdi]
0000000140cafbf5  ffc8                 dec      eax
0000000140cafbf7  4c63c0               movsxd   r8, eax
0000000140cafbfa  4b8d0c20             lea      rcx, [r8 + r12]
0000000140cafbfe  48c1e106             shl      rcx, 6
0000000140cafc02  48030f               add      rcx, qword ptr [rdi]
0000000140cafc05  483bd1               cmp      rdx, rcx
0000000140cafc08  0f84b7010000         je       0x140cafdc5
0000000140cafc0e  4983f804             cmp      r8, 4
0000000140cafc12  0f8260010000         jb       0x140cafd78
0000000140cafc18  4d8d50fc             lea      r10, [r8 - 4]
0000000140cafc1c  49c1ea02             shr      r10, 2
0000000140cafc20  49ffc2               inc      r10
0000000140cafc23  496bc2fc             imul     rax, r10, -4
0000000140cafc27  4c03c0               add      r8, rax
0000000140cafc2a  660f1f440000         nop      word ptr [rax + rax]
0000000140cafc30  8b41c8               mov      eax, dword ptr [rcx - 0x38]
0000000140cafc33  8942c8               mov      dword ptr [rdx - 0x38], eax
0000000140cafc36  488b41d0             mov      rax, qword ptr [rcx - 0x30]
0000000140cafc3a  488942d0             mov      qword ptr [rdx - 0x30], rax
0000000140cafc3e  8b41d8               mov      eax, dword ptr [rcx - 0x28]
0000000140cafc41  8942d8               mov      dword ptr [rdx - 0x28], eax
0000000140cafc44  8b41dc               mov      eax, dword ptr [rcx - 0x24]
0000000140cafc47  8942dc               mov      dword ptr [rdx - 0x24], eax
0000000140cafc4a  8b41e0               mov      eax, dword ptr [rcx - 0x20]
0000000140cafc4d  8942e0               mov      dword ptr [rdx - 0x20], eax
0000000140cafc50  8b41e8               mov      eax, dword ptr [rcx - 0x18]
0000000140cafc53  8942e8               mov      dword ptr [rdx - 0x18], eax
0000000140cafc56  8b41ec               mov      eax, dword ptr [rcx - 0x14]
0000000140cafc59  8942ec               mov      dword ptr [rdx - 0x14], eax
0000000140cafc5c  0f1041f0             movups   xmm0, xmmword ptr [rcx - 0x10]
0000000140cafc60  0f1142f0             movups   xmmword ptr [rdx - 0x10], xmm0
0000000140cafc64  8b4188               mov      eax, dword ptr [rcx - 0x78]
0000000140cafc67  894288               mov      dword ptr [rdx - 0x78], eax
0000000140cafc6a  488b4190             mov      rax, qword ptr [rcx - 0x70]
0000000140cafc6e  48894290             mov      qword ptr [rdx - 0x70], rax
0000000140cafc72  8b4198               mov      eax, dword ptr [rcx - 0x68]
0000000140cafc75  894298               mov      dword ptr [rdx - 0x68], eax
0000000140cafc78  8b419c               mov      eax, dword ptr [rcx - 0x64]
0000000140cafc7b  89429c               mov      dword ptr [rdx - 0x64], eax
0000000140cafc7e  8b41a0               mov      eax, dword ptr [rcx - 0x60]
0000000140cafc81  8942a0               mov      dword ptr [rdx - 0x60], eax
0000000140cafc84  8b41a8               mov      eax, dword ptr [rcx - 0x58]
0000000140cafc87  8942a8               mov      dword ptr [rdx - 0x58], eax
0000000140cafc8a  8b41ac               mov      eax, dword ptr [rcx - 0x54]
0000000140cafc8d  8942ac               mov      dword ptr [rdx - 0x54], eax
0000000140cafc90  0f1041b0             movups   xmm0, xmmword ptr [rcx - 0x50]
0000000140cafc94  0f1142b0             movups   xmmword ptr [rdx - 0x50], xmm0
0000000140cafc98  8b8148ffffff         mov      eax, dword ptr [rcx - 0xb8]
0000000140cafc9e  898248ffffff         mov      dword ptr [rdx - 0xb8], eax
0000000140cafca4  488b8150ffffff       mov      rax, qword ptr [rcx - 0xb0]
0000000140cafcab  48898250ffffff       mov      qword ptr [rdx - 0xb0], rax
0000000140cafcb2  8b8158ffffff         mov      eax, dword ptr [rcx - 0xa8]
0000000140cafcb8  898258ffffff         mov      dword ptr [rdx - 0xa8], eax
0000000140cafcbe  8b815cffffff         mov      eax, dword ptr [rcx - 0xa4]
0000000140cafcc4  89825cffffff         mov      dword ptr [rdx - 0xa4], eax
0000000140cafcca  8b8160ffffff         mov      eax, dword ptr [rcx - 0xa0]
0000000140cafcd0  898260ffffff         mov      dword ptr [rdx - 0xa0], eax
0000000140cafcd6  8b8168ffffff         mov      eax, dword ptr [rcx - 0x98]
0000000140cafcdc  898268ffffff         mov      dword ptr [rdx - 0x98], eax
0000000140cafce2  8b816cffffff         mov      eax, dword ptr [rcx - 0x94]
0000000140cafce8  89826cffffff         mov      dword ptr [rdx - 0x94], eax
0000000140cafcee  0f108170ffffff       movups   xmm0, xmmword ptr [rcx - 0x90]
0000000140cafcf5  0f118270ffffff       movups   xmmword ptr [rdx - 0x90], xmm0
0000000140cafcfc  8b8108ffffff         mov      eax, dword ptr [rcx - 0xf8]
0000000140cafd02  898208ffffff         mov      dword ptr [rdx - 0xf8], eax
0000000140cafd08  488b8110ffffff       mov      rax, qword ptr [rcx - 0xf0]
0000000140cafd0f  48898210ffffff       mov      qword ptr [rdx - 0xf0], rax
0000000140cafd16  8b8118ffffff         mov      eax, dword ptr [rcx - 0xe8]
0000000140cafd1c  898218ffffff         mov      dword ptr [rdx - 0xe8], eax
0000000140cafd22  8b811cffffff         mov      eax, dword ptr [rcx - 0xe4]
0000000140cafd28  89821cffffff         mov      dword ptr [rdx - 0xe4], eax
0000000140cafd2e  8b8120ffffff         mov      eax, dword ptr [rcx - 0xe0]
0000000140cafd34  898220ffffff         mov      dword ptr [rdx - 0xe0], eax
0000000140cafd3a  8b8128ffffff         mov      eax, dword ptr [rcx - 0xd8]
0000000140cafd40  898228ffffff         mov      dword ptr [rdx - 0xd8], eax
0000000140cafd46  8b812cffffff         mov      eax, dword ptr [rcx - 0xd4]
0000000140cafd4c  89822cffffff         mov      dword ptr [rdx - 0xd4], eax
0000000140cafd52  0f108130ffffff       movups   xmm0, xmmword ptr [rcx - 0xd0]
0000000140cafd59  4881e900010000       sub      rcx, 0x100
0000000140cafd60  0f118230ffffff       movups   xmmword ptr [rdx - 0xd0], xmm0
0000000140cafd67  4881ea00010000       sub      rdx, 0x100
0000000140cafd6e  4983ea01             sub      r10, 1
0000000140cafd72  0f85b8feffff         jne      0x140cafc30
0000000140cafd78  4d85c0               test     r8, r8
0000000140cafd7b  7448                 je       0x140cafdc5
0000000140cafd7d  4883c110             add      rcx, 0x10
0000000140cafd81  4883c210             add      rdx, 0x10
0000000140cafd85  8b41b8               mov      eax, dword ptr [rcx - 0x48]
0000000140cafd88  488d49c0             lea      rcx, [rcx - 0x40]
0000000140cafd8c  8942b8               mov      dword ptr [rdx - 0x48], eax
0000000140cafd8f  488d52c0             lea      rdx, [rdx - 0x40]
0000000140cafd93  488b01               mov      rax, qword ptr [rcx]
0000000140cafd96  488902               mov      qword ptr [rdx], rax
0000000140cafd99  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140cafd9c  894208               mov      dword ptr [rdx + 8], eax
0000000140cafd9f  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140cafda2  89420c               mov      dword ptr [rdx + 0xc], eax
0000000140cafda5  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000140cafda8  894210               mov      dword ptr [rdx + 0x10], eax
0000000140cafdab  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140cafdae  894218               mov      dword ptr [rdx + 0x18], eax
0000000140cafdb1  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cafdb4  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140cafdb7  0f104120             movups   xmm0, xmmword ptr [rcx + 0x20]
0000000140cafdbb  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000140cafdbf  4983e801             sub      r8, 1
0000000140cafdc3  75c0                 jne      0x140cafd85
0000000140cafdc5  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140cafdc8  4c8d7708             lea      r14, [rdi + 8]
0000000140cafdcc  488b0f               mov      rcx, qword ptr [rdi]
0000000140cafdcf  49c1e106             shl      r9, 6
0000000140cafdd3  4189440908           mov      dword ptr [r9 + rcx + 8], eax
0000000140cafdd8  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140cafddc  4989440910           mov      qword ptr [r9 + rcx + 0x10], rax
0000000140cafde1  8b4618               mov      eax, dword ptr [rsi + 0x18]
0000000140cafde4  4189440918           mov      dword ptr [r9 + rcx + 0x18], eax
0000000140cafde9  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140cafdec  418944091c           mov      dword ptr [r9 + rcx + 0x1c], eax
0000000140cafdf1  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140cafdf4  4189440920           mov      dword ptr [r9 + rcx + 0x20], eax
0000000140cafdf9  8b4628               mov      eax, dword ptr [rsi + 0x28]
0000000140cafdfc  4189440928           mov      dword ptr [r9 + rcx + 0x28], eax
0000000140cafe01  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000140cafe04  418944092c           mov      dword ptr [r9 + rcx + 0x2c], eax
0000000140cafe09  0f104630             movups   xmm0, xmmword ptr [rsi + 0x30]
0000000140cafe0d  410f11440930         movups   xmmword ptr [r9 + rcx + 0x30], xmm0
0000000140cafe13  e99d010000           jmp      0x140caffb5
0000000140cafe18  488d05e1024602       lea      rax, [rip + 0x24602e1]
0000000140cafe1f  48890411             mov      qword ptr [rcx + rdx], rax
0000000140cafe23  418b4008             mov      eax, dword ptr [r8 + 8]
0000000140cafe27  89441108             mov      dword ptr [rcx + rdx + 8], eax
0000000140cafe2b  498b4010             mov      rax, qword ptr [r8 + 0x10]
0000000140cafe2f  4889441110           mov      qword ptr [rcx + rdx + 0x10], rax
0000000140cafe34  418b4018             mov      eax, dword ptr [r8 + 0x18]
0000000140cafe38  89441118             mov      dword ptr [rcx + rdx + 0x18], eax
0000000140cafe3c  418b401c             mov      eax, dword ptr [r8 + 0x1c]
0000000140cafe40  8944111c             mov      dword ptr [rcx + rdx + 0x1c], eax
0000000140cafe44  418b4020             mov      eax, dword ptr [r8 + 0x20]
0000000140cafe48  89441120             mov      dword ptr [rcx + rdx + 0x20], eax
0000000140cafe4c  488d05dd024602       lea      rax, [rip + 0x24602dd]
0000000140cafe53  48890411             mov      qword ptr [rcx + rdx], rax
0000000140cafe57  418b4028             mov      eax, dword ptr [r8 + 0x28]
0000000140cafe5b  89441128             mov      dword ptr [rcx + rdx + 0x28], eax
0000000140cafe5f  418b402c             mov      eax, dword ptr [r8 + 0x2c]
0000000140cafe63  8944112c             mov      dword ptr [rcx + rdx + 0x2c], eax
0000000140cafe67  410f104030           movups   xmm0, xmmword ptr [r8 + 0x30]
0000000140cafe6c  0f11441130           movups   xmmword ptr [rcx + rdx + 0x30], xmm0
0000000140cafe71  e93f010000           jmp      0x140caffb5
0000000140cafe76  85c9                 test     ecx, ecx
0000000140cafe78  740d                 je       0x140cafe87
0000000140cafe7a  8bc1                 mov      eax, ecx
0000000140cafe7c  d1f8                 sar      eax, 1
0000000140cafe7e  03c8                 add      ecx, eax
0000000140cafe80  3bcb                 cmp      ecx, ebx
0000000140cafe82  0f4ccb               cmovl    ecx, ebx
0000000140cafe85  8bd9                 mov      ebx, ecx
0000000140cafe87  8bd3                 mov      edx, ebx
0000000140cafe89  488d0d881ed502       lea      rcx, [rip + 0x2d51e88]
0000000140cafe90  c1e206               shl      edx, 6
0000000140cafe93  41b801000000         mov      r8d, 1
0000000140cafe99  e8f235f700           call     0x141c23490
0000000140cafe9e  4533ff               xor      r15d, r15d
0000000140cafea1  4c8d7708             lea      r14, [rdi + 8]
0000000140cafea5  4885c0               test     rax, rax
0000000140cafea8  418bef               mov      ebp, r15d
0000000140cafeab  4d8bee               mov      r13, r14
0000000140cafeae  0f45eb               cmovne   ebp, ebx
0000000140cafeb1  751a                 jne      0x140cafecd
0000000140cafeb3  448b7f0c             mov      r15d, dword ptr [rdi + 0xc]
0000000140cafeb7  488b07               mov      rax, qword ptr [rdi]
0000000140cafeba  438d2c3f             lea      ebp, [r15 + r15]
0000000140cafebe  41c1ef1f             shr      r15d, 0x1f
0000000140cafec2  d1fd                 sar      ebp, 1
0000000140cafec4  4885c0               test     rax, rax
0000000140cafec7  0f84ed000000         je       0x140caffba
0000000140cafecd  488b17               mov      rdx, qword ptr [rdi]
0000000140cafed0  4d8bc4               mov      r8, r12
0000000140cafed3  488bc8               mov      rcx, rax
0000000140cafed6  498bdc               mov      rbx, r12
0000000140cafed9  e8d2060000           call     0x140cb05b0
0000000140cafede  4c8bc8               mov      r9, rax
0000000140cafee1  48c1e306             shl      rbx, 6
0000000140cafee5  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140cafeea  488d050f024602       lea      rax, [rip + 0x246020f]
0000000140cafef1  4a89040b             mov      qword ptr [rbx + r9], rax
0000000140cafef5  8b4e08               mov      ecx, dword ptr [rsi + 8]
0000000140cafef8  42894c0b08           mov      dword ptr [rbx + r9 + 8], ecx
0000000140cafefd  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
0000000140caff01  4a894c0b10           mov      qword ptr [rbx + r9 + 0x10], rcx
0000000140caff06  8b4e18               mov      ecx, dword ptr [rsi + 0x18]
0000000140caff09  42894c0b18           mov      dword ptr [rbx + r9 + 0x18], ecx
0000000140caff0e  8b4e1c               mov      ecx, dword ptr [rsi + 0x1c]
0000000140caff11  42894c0b1c           mov      dword ptr [rbx + r9 + 0x1c], ecx
0000000140caff16  488d4b40             lea      rcx, [rbx + 0x40]
0000000140caff1a  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caff1d  4903c9               add      rcx, r9
0000000140caff20  4289440b20           mov      dword ptr [rbx + r9 + 0x20], eax
0000000140caff25  488d0504024602       lea      rax, [rip + 0x2460204]
0000000140caff2c  4a89040b             mov      qword ptr [rbx + r9], rax
0000000140caff30  8b4628               mov      eax, dword ptr [rsi + 0x28]
0000000140caff33  4289440b28           mov      dword ptr [rbx + r9 + 0x28], eax
0000000140caff38  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000140caff3b  4289440b2c           mov      dword ptr [rbx + r9 + 0x2c], eax
0000000140caff40  0f104630             movups   xmm0, xmmword ptr [rsi + 0x30]
0000000140caff44  420f11440b30         movups   xmmword ptr [rbx + r9 + 0x30], xmm0
0000000140caff4a  418b4500             mov      eax, dword ptr [r13]
0000000140caff4e  488b17               mov      rdx, qword ptr [rdi]
0000000140caff51  412bc4               sub      eax, r12d
0000000140caff54  4c63c0               movsxd   r8, eax
0000000140caff57  4803d3               add      rdx, rbx
0000000140caff5a  e851060000           call     0x140cb05b0
0000000140caff5f  488b1f               mov      rbx, qword ptr [rdi]
0000000140caff62  49637500             movsxd   rsi, dword ptr [r13]
0000000140caff66  48c1e606             shl      rsi, 6
0000000140caff6a  4803f3               add      rsi, rbx
0000000140caff6d  483bde               cmp      rbx, rsi
0000000140caff70  7417                 je       0x140caff89
0000000140caff72  488b03               mov      rax, qword ptr [rbx]
0000000140caff75  33d2                 xor      edx, edx
0000000140caff77  488bcb               mov      rcx, rbx
0000000140caff7a  ff10                 call     qword ptr [rax]
0000000140caff7c  4883c340             add      rbx, 0x40
0000000140caff80  483bde               cmp      rbx, rsi
0000000140caff83  75ed                 jne      0x140caff72
0000000140caff85  4c8d7708             lea      r14, [rdi + 8]
0000000140caff89  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140caff8d  7c0f                 jl       0x140caff9e
0000000140caff8f  488b17               mov      rdx, qword ptr [rdi]
0000000140caff92  488d0d7f1dd502       lea      rcx, [rip + 0x2d51d7f]
0000000140caff99  e8f2818cff           call     0x140578190
0000000140caff9e  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000140caffa3  0fbaf51f             btr      ebp, 0x1f
0000000140caffa7  41c1e71f             shl      r15d, 0x1f
0000000140caffab  440bfd               or       r15d, ebp
0000000140caffae  488907               mov      qword ptr [rdi], rax
0000000140caffb1  44897f0c             mov      dword ptr [rdi + 0xc], r15d
0000000140caffb5  41ff06               inc      dword ptr [r14]
0000000140caffb8  b001                 mov      al, 1
0000000140caffba  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140caffbf  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140caffc4  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140caffc9  4883c420             add      rsp, 0x20
0000000140caffcd  415f                 pop      r15
0000000140caffcf  415e                 pop      r14
0000000140caffd1  415d                 pop      r13
0000000140caffd3  415c                 pop      r12
0000000140caffd5  5f                   pop      rdi
0000000140caffd6  c3                   ret      
