; 0x140689930..0x140689fdc linear .pdata disassembly
0000000140689930  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140689935  48894c2408           mov      qword ptr [rsp + 8], rcx
000000014068993a  55                   push     rbp
000000014068993b  56                   push     rsi
000000014068993c  57                   push     rdi
000000014068993d  4154                 push     r12
000000014068993f  4155                 push     r13
0000000140689941  4156                 push     r14
0000000140689943  4157                 push     r15
0000000140689945  4883ec50             sub      rsp, 0x50
0000000140689949  4c8be9               mov      r13, rcx
000000014068994c  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140689951  488b49f8             mov      rcx, qword ptr [rcx - 8]
0000000140689955  48bb1e6d2e7b32952b62 movabs   rbx, 0x622b95327b2e6d1e
000000014068995f  4803cb               add      rcx, rbx
0000000140689962  48bf8144e4d078acc0d6 movabs   rdi, 0xd6c0ac78d0e44481
000000014068996c  4833cf               xor      rcx, rdi
000000014068996f  e87c12ecff           call     0x14054abf0
0000000140689974  498b55f8             mov      rdx, qword ptr [r13 - 8]
0000000140689978  488d4c2420           lea      rcx, [rsp + 0x20]
000000014068997d  4803d3               add      rdx, rbx
0000000140689980  4833d7               xor      rdx, rdi
0000000140689983  f30f107030           movss    xmm6, dword ptr [rax + 0x30]
0000000140689988  e8d391fcff           call     0x140652b60
000000014068998d  4c8b642420           mov      r12, qword ptr [rsp + 0x20]
0000000140689992  33ed                 xor      ebp, ebp
0000000140689994  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000140689999  448bfd               mov      r15d, ebp
000000014068999c  8bfd                 mov      edi, ebp
000000014068999e  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
00000001406899a8  49b8891a91c7a9aa9440 movabs   r8, 0x4094aaa9c7911a89
00000001406899b2  49b938dd47fa90a91911 movabs   r9, 0x1119a990fa47dd38
00000001406899bc  41396c2408           cmp      dword ptr [r12 + 8], ebp
00000001406899c1  751a                 jne      0x1406899dd
00000001406899c3  41396e08             cmp      dword ptr [r14 + 8], ebp
00000001406899c7  0f8488020000         je       0x140689c55
00000001406899cd  498b06               mov      rax, qword ptr [r14]
00000001406899d0  bf01000000           mov      edi, 1
00000001406899d5  488b18               mov      rbx, qword ptr [rax]
00000001406899d8  e9e7000000           jmp      0x140689ac4
00000001406899dd  498b0424             mov      rax, qword ptr [r12]
00000001406899e1  41bf01000000         mov      r15d, 1
00000001406899e7  488b10               mov      rdx, qword ptr [rax]
00000001406899ea  4833d1               xor      rdx, rcx
00000001406899ed  4903d0               add      rdx, r8
00000001406899f0  7110                 jno      0x140689a02
00000001406899f2  86d2                 xchg     dl, dl
00000001406899f4  7029                 jo       0x140689a1f
00000001406899f6  90                   nop      
00000001406899f7  90                   nop      
00000001406899f8  c7c686ed712e         mov      esi, 0x2e71ed86
00000001406899fe  6a63                 push     0x63
0000000140689a00  0f8471090000         je       0x14068a377
0000000140689a06  80c5f0               add      ch, 0xf0
0000000140689a09  54                   push     rsp
0000000140689a0a  0f31                 rdtsc    
0000000140689a0c  e871eb0000           call     0x140698582
0000000140689a11  f6db                 neg      bl
0000000140689a13  81eb25e8dca1         sub      ebx, 0xa1dce825
0000000140689a19  80c64e               add      dh, 0x4e
0000000140689a1c  5c                   pop      rsp
0000000140689a1d  53                   push     rbx
0000000140689a1e  e870030100           call     0x140699d93
0000000140689a23  e870060000           call     0x14068a098
0000000140689a28  69a9ea280fb60598ec1b imul     ebp, dword ptr [rcx - 0x49f0d716], 0x1bec9805
0000000140689a32  03488b               add      ecx, dword ptr [rax - 0x75]
0000000140689a35  ca48c1               retf     0xc148
0000000140689a38  e138                 loope    0x140689a72
0000000140689a3a  48c1ea08             shr      rdx, 8
0000000140689a3e  480bca               or       rcx, rdx
0000000140689a41  4903c9               add      rcx, r9
0000000140689a44  4833c8               xor      rcx, rax
0000000140689a47  48898c2498000000     mov      qword ptr [rsp + 0x98], rcx
0000000140689a4f  488d8c2498000000     lea      rcx, [rsp + 0x98]
0000000140689a57  e8549aebff           call     0x1405434b0
0000000140689a5c  488b842498000000     mov      rax, qword ptr [rsp + 0x98]
0000000140689a64  488bd8               mov      rbx, rax
0000000140689a67  48c1e021             shl      rax, 0x21
0000000140689a6b  48c1eb1f             shr      rbx, 0x1f
0000000140689a6f  480bd8               or       rbx, rax
0000000140689a72  81fc00150000         cmp      esp, 0x1500
0000000140689a78  7703                 ja       0x140689a7d
0000000140689a7a  83ec7f               sub      esp, 0x7f
0000000140689a7d  7508                 jne      0x140689a87
0000000140689a7f  7406                 je       0x140689a87
0000000140689a81  e800000000           call     0x140689a86
0000000140689a86  c3                   ret      
0000000140689a87  50                   push     rax
0000000140689a88  ebff                 jmp      0x140689a89
0000000140689a8a  c0587c14             rcr      byte ptr [rax + 0x7c], 0x14
0000000140689a8e  7d21                 jge      0x140689ab1
0000000140689a90  83c339               add      ebx, 0x39
0000000140689a93  0f8a00870100         jp       0x1406a2199
0000000140689a99  80c371               add      bl, 0x71
0000000140689a9c  80c0aa               add      al, 0xaa
0000000140689a9f  81c6e790eb11         add      esi, 0x11eb90e7
0000000140689aa5  6808b27d0c           push     0xc7db208
0000000140689aaa  83c749               add      edi, 0x49
0000000140689aad  81c6818f7df5         add      esi, 0xf57d8f81
0000000140689ab3  4f0283488b05db       add      r8b, byte ptr [r11 - 0x24fa74b8]
0000000140689aba  fa                   cli      
0000000140689abb  4e034833             add      r9, qword ptr [rax + 0x33]
0000000140689abf  98                   cwde     
0000000140689ac0  ac                   lodsb    al, byte ptr [rsi]
0000000140689ac1  0000                 add      byte ptr [rax], al
0000000140689ac3  004885               add      byte ptr [rax - 0x7b], cl
0000000140689ac6  db0f                 fisttp   dword ptr [rdi]
0000000140689ac8  848801000049         test     byte ptr [rax + 0x49000001], cl
0000000140689ace  8d75f0               lea      esi, [rbp - 0x10]
0000000140689ad1  48bda9ff70a0157139ba movabs   rbp, 0xba397115a070ffa9
0000000140689adb  49bd891a91c7a9aa9440 movabs   r13, 0x4094aaa9c7911a89
0000000140689ae5  488bd3               mov      rdx, rbx
0000000140689ae8  488bce               mov      rcx, rsi
0000000140689aeb  e820340000           call     0x14068cf10
0000000140689af0  0f28d6               movaps   xmm2, xmm6
0000000140689af3  488bd3               mov      rdx, rbx
0000000140689af6  488bce               mov      rcx, rsi
0000000140689af9  e8921d0000           call     0x14068b890
0000000140689afe  488bd3               mov      rdx, rbx
0000000140689b01  488bce               mov      rcx, rsi
0000000140689b04  e8d72a0000           call     0x14068c5e0
0000000140689b09  488d9370130000       lea      rdx, [rbx + 0x1370]
0000000140689b10  0f28de               movaps   xmm3, xmm6
0000000140689b13  4c8bc3               mov      r8, rbx
0000000140689b16  488bce               mov      rcx, rsi
0000000140689b19  e8021b0000           call     0x14068b620
0000000140689b1e  453b7c2408           cmp      r15d, dword ptr [r12 + 8]
0000000140689b23  751f                 jne      0x140689b44
0000000140689b25  413b7e08             cmp      edi, dword ptr [r14 + 8]
0000000140689b29  0f841c010000         je       0x140689c4b
0000000140689b2f  4863c7               movsxd   rax, edi
0000000140689b32  488bc8               mov      rcx, rax
0000000140689b35  8d7801               lea      edi, [rax + 1]
0000000140689b38  498b06               mov      rax, qword ptr [r14]
0000000140689b3b  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
0000000140689b3f  e9fe000000           jmp      0x140689c42
0000000140689b44  4963c7               movsxd   rax, r15d
0000000140689b47  488bc8               mov      rcx, rax
0000000140689b4a  448d7801             lea      r15d, [rax + 1]
0000000140689b4e  498b0424             mov      rax, qword ptr [r12]
0000000140689b52  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140689b56  4833d5               xor      rdx, rbp
0000000140689b59  4903d5               add      rdx, r13
0000000140689b5c  0f1f4000             nop      dword ptr [rax]
0000000140689b60  80c900               or       cl, 0
0000000140689b63  86db                 xchg     bl, bl
0000000140689b65  7304                 jae      0x140689b6b
0000000140689b67  c6c2f6               mov      dl, 0xf6
0000000140689b6a  e873240000           call     0x14068bfe2
0000000140689b6f  68913c8e05           push     0x58e3c91
0000000140689b74  f6dd                 neg      ch
0000000140689b76  80ea7b               sub      dl, 0x7b
0000000140689b79  83c246               add      edx, 0x46
0000000140689b7c  81ef312dc2f9         sub      edi, 0xf9c22d31
0000000140689b82  54                   push     rsp
0000000140689b83  68775f0d55           push     0x550d5f77
0000000140689b88  83c608               add      esi, 8
0000000140689b8b  f6dd                 neg      ch
0000000140689b8d  81ef8ff77309         sub      edi, 0x973f78f
0000000140689b93  0f31                 rdtsc    
0000000140689b95  53                   push     rbx
0000000140689b96  819eed456f49488bca48 sbb      dword ptr [rsi + 0x496f45ed], 0x48ca8b48
0000000140689ba0  b838dd47fa           mov      eax, 0xfa47dd38
0000000140689ba5  90                   nop      
0000000140689ba6  a9191148c1           test     eax, 0xc1481119
0000000140689bab  e138                 loope    0x140689be5
0000000140689bad  48c1ea08             shr      rdx, 8
0000000140689bb1  480bca               or       rcx, rdx
0000000140689bb4  4803c8               add      rcx, rax
0000000140689bb7  0fb6050deb1b03       movzx    eax, byte ptr [rip + 0x31beb0d]
0000000140689bbe  4833c8               xor      rcx, rax
0000000140689bc1  48898c2498000000     mov      qword ptr [rsp + 0x98], rcx
0000000140689bc9  488d8c2498000000     lea      rcx, [rsp + 0x98]
0000000140689bd1  e8da98ebff           call     0x1405434b0
0000000140689bd6  488b842498000000     mov      rax, qword ptr [rsp + 0x98]
0000000140689bde  488bd8               mov      rbx, rax
0000000140689be1  48c1e021             shl      rax, 0x21
0000000140689be5  48c1eb1f             shr      rbx, 0x1f
0000000140689be9  480bd8               or       rbx, rax
0000000140689bec  0f1f4000             nop      dword ptr [rax]
0000000140689bf0  7042                 jo       0x140689c34
0000000140689bf2  711c                 jno      0x140689c10
0000000140689bf4  0f31                 rdtsc    
0000000140689bf6  0f31                 rdtsc    
0000000140689bf8  81ea4812c072         sub      edx, 0x72c01248
0000000140689bfe  e86ebb0100           call     0x1406a5771
0000000140689c03  e883140100           call     0x14069b08b
0000000140689c08  0f8f71280100         jg       0x14069c47f
0000000140689c0e  c7c571f81f07         mov      ebp, 0x71ff871
0000000140689c14  5e                   pop      rsi
0000000140689c15  81ed1955c133         sub      ebp, 0x33c15519
0000000140689c1b  e8a3860100           call     0x1406a22c3
0000000140689c20  80c3ae               add      bl, 0xae
0000000140689c23  0f836c8e0100         jae      0x1406a2a95
0000000140689c29  83c5b5               add      ebp, -0x4b
0000000140689c2c  0f31                 rdtsc    
0000000140689c2e  c0a150b139f748       shl      byte ptr [rcx - 0x8c64eb0], 0x48
0000000140689c35  8b055df94e03         mov      eax, dword ptr [rip + 0x34ef95d]
0000000140689c3b  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
0000000140689c42  4885db               test     rbx, rbx
0000000140689c45  0f859afeffff         jne      0x140689ae5
0000000140689c4b  4c8bac2490000000     mov      r13, qword ptr [rsp + 0x90]
0000000140689c53  33ed                 xor      ebp, ebp
0000000140689c55  498b5df8             mov      rbx, qword ptr [r13 - 8]
0000000140689c59  488d8c2490000000     lea      rcx, [rsp + 0x90]
0000000140689c61  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140689c6b  4803d8               add      rbx, rax
0000000140689c6e  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140689c78  4833d8               xor      rbx, rax
0000000140689c7b  e820665b00           call     0x140c402a0
0000000140689c80  0fb60d8ce41b03       movzx    ecx, byte ptr [rip + 0x31be48c]
0000000140689c87  0fb638               movzx    edi, byte ptr [rax]
0000000140689c8a  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000140689c91  48c1c817             ror      rax, 0x17
0000000140689c95  4833c8               xor      rcx, rax
0000000140689c98  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140689ca0  7424                 je       0x140689cc6
0000000140689ca2  8aff                 mov      bh, bh
0000000140689ca4  752e                 jne      0x140689cd4
0000000140689ca6  6690                 nop      
0000000140689ca8  6690                 nop      
0000000140689caa  c6c597               mov      ch, 0x97
0000000140689cad  80ed83               sub      ch, 0x83
0000000140689cb0  83c368               add      ebx, 0x68
0000000140689cb3  f6df                 neg      bh
0000000140689cb5  6a21                 push     0x21
0000000140689cb7  81eb71d93434         sub      ebx, 0x3434d971
0000000140689cbd  0f834f390000         jae      0x14068d612
0000000140689cc3  51                   push     rcx
0000000140689cc4  0f8f74110100         jg       0x14069ae3e
0000000140689cca  0f8a22de0100         jp       0x1406a7af2
0000000140689cd0  81c26cb27503         add      edx, 0x375b26c
0000000140689cd6  4ef6a6488b05b8       mul      byte ptr [rsi - 0x47fa74b8]
0000000140689cdd  f8                   clc      
0000000140689cde  4e034833             add      r9, qword ptr [rax + 0x33]
0000000140689ce2  484c48b816f0e4878c9f7786 movabs   rax, 0x86779f8c87e4f016
0000000140689cee  4833c8               xor      rcx, rax
0000000140689cf1  48b8d22fc62585bf9b30 movabs   rax, 0x309bbf8525c62fd2
0000000140689cfb  4803c8               add      rcx, rax
0000000140689cfe  48898c2498000000     mov      qword ptr [rsp + 0x98], rcx
0000000140689d06  488d8c2498000000     lea      rcx, [rsp + 0x98]
0000000140689d0e  e85d96ebff           call     0x140543370
0000000140689d13  488b9bf0000000       mov      rbx, qword ptr [rbx + 0xf0]
0000000140689d1a  488d8c2498000000     lea      rcx, [rsp + 0x98]
0000000140689d22  4c8bf7               mov      r14, rdi
0000000140689d25  49c1e604             shl      r14, 4
0000000140689d29  4c03b42498000000     add      r14, qword ptr [rsp + 0x98]
0000000140689d31  e86a655b00           call     0x140c402a0
0000000140689d36  8bfd                 mov      edi, ebp
0000000140689d38  0fb630               movzx    esi, byte ptr [rax]
0000000140689d3b  48c1e604             shl      rsi, 4
0000000140689d3f  4803f3               add      rsi, rbx
0000000140689d42  41837e0800           cmp      dword ptr [r14 + 8], 0
0000000140689d47  7538                 jne      0x140689d81
0000000140689d49  837e0800             cmp      dword ptr [rsi + 8], 0
0000000140689d4d  0f846c020000         je       0x140689fbf
0000000140689d53  488b06               mov      rax, qword ptr [rsi]
0000000140689d56  bf01000000           mov      edi, 1
0000000140689d5b  49bfa9ff70a0157139ba movabs   r15, 0xba397115a070ffa9
0000000140689d65  49bc891a91c7a9aa9440 movabs   r12, 0x4094aaa9c7911a89
0000000140689d6f  49bd38dd47fa90a91911 movabs   r13, 0x1119a990fa47dd38
0000000140689d79  488b18               mov      rbx, qword ptr [rax]
0000000140689d7c  e911010000           jmp      0x140689e92
0000000140689d81  498b06               mov      rax, qword ptr [r14]
0000000140689d84  49bfa9ff70a0157139ba movabs   r15, 0xba397115a070ffa9
0000000140689d8e  49bc891a91c7a9aa9440 movabs   r12, 0x4094aaa9c7911a89
0000000140689d98  bd01000000           mov      ebp, 1
0000000140689d9d  488b10               mov      rdx, qword ptr [rax]
0000000140689da0  4933d7               xor      rdx, r15
0000000140689da3  4903d4               add      rdx, r12
0000000140689da6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140689db0  7b36                 jnp      0x140689de8
0000000140689db2  8ac9                 mov      cl, cl
0000000140689db4  7a1b                 jp       0x140689dd1
0000000140689db6  80e800               sub      al, 0
0000000140689db9  81c01d7a2e46         add      eax, 0x462e7a1d
0000000140689dbf  c6c6e4               mov      dh, 0xe4
0000000140689dc2  0f847b110100         je       0x14069af43
0000000140689dc8  80eac4               sub      dl, 0xc4
0000000140689dcb  7ab6                 jp       0x140689d83
0000000140689dcd  c7c6e80cebe9         mov      esi, 0xe9eb0ce8
0000000140689dd3  58                   pop      rax
0000000140689dd4  81e816907b12         sub      eax, 0x127b9016
0000000140689dda  7f0f                 jg       0x140689deb
0000000140689ddc  c6c08a               mov      al, 0x8a
0000000140689ddf  c6c36e               mov      bl, 0x6e
0000000140689de2  83c0a4               add      eax, -0x5c
0000000140689de5  81e819ebdafc         sub      eax, 0xfcdaeb19
0000000140689deb  680fb605d8           push     -0x27fa49f1
0000000140689df0  e81b03488b           call     0xcbb0a110
0000000140689df5  ca48c1               retf     0xc148
0000000140689df8  e138                 loope    0x140689e32
0000000140689dfa  49bd38dd47fa90a91911 movabs   r13, 0x1119a990fa47dd38
0000000140689e04  48c1ea08             shr      rdx, 8
0000000140689e08  480bca               or       rcx, rdx
0000000140689e0b  4903cd               add      rcx, r13
0000000140689e0e  4833c8               xor      rcx, rax
0000000140689e11  48898c24a0000000     mov      qword ptr [rsp + 0xa0], rcx
0000000140689e19  488d8c24a0000000     lea      rcx, [rsp + 0xa0]
0000000140689e21  e88a96ebff           call     0x1405434b0
0000000140689e26  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000140689e2e  488bd8               mov      rbx, rax
0000000140689e31  48c1e021             shl      rax, 0x21
0000000140689e35  48c1eb1f             shr      rbx, 0x1f
0000000140689e39  480bd8               or       rbx, rax
0000000140689e3c  0f1f4000             nop      dword ptr [rax]
0000000140689e40  7331                 jae      0x140689e73
0000000140689e42  c0e500               shl      ch, 0
0000000140689e45  7211                 jb       0x140689e58
0000000140689e47  90                   nop      
0000000140689e48  90                   nop      
0000000140689e49  f6df                 neg      bh
0000000140689e4b  80ed65               sub      ch, 0x65
0000000140689e4e  83c1f1               add      ecx, -0xf
0000000140689e51  5f                   pop      rdi
0000000140689e52  83c371               add      ebx, 0x71
0000000140689e55  81c67e7226bd         add      esi, 0xbd26727e
0000000140689e5b  80ea40               sub      dl, 0x40
0000000140689e5e  83c221               add      edx, 0x21
0000000140689e61  0f87721f0000         ja       0x14068bdd9
0000000140689e67  e81fca0100           call     0x1406a688b
0000000140689e6c  52                   push     rdx
0000000140689e6d  80ef67               sub      bh, 0x67
0000000140689e70  81c11890730e         add      ecx, 0xe739018
0000000140689e76  f6df                 neg      bh
0000000140689e78  f6db                 neg      bl
0000000140689e7a  80e8dc               sub      al, 0xdc
0000000140689e7d  48698d86ff72df488b050d imul     rcx, qword ptr [rbp - 0x208d007a], 0xd058b48
0000000140689e88  f74e03483398ac       test     dword ptr [rsi + 3], 0xac983348
0000000140689e8f  0000                 add      byte ptr [rax], al
0000000140689e91  004885               add      byte ptr [rax - 0x7b], cl
0000000140689e94  db0f                 fisttp   dword ptr [rdi]
0000000140689e96  842401               test     byte ptr [rcx + rax], ah
0000000140689e99  0000                 add      byte ptr [rax], al
0000000140689e9b  0f1f440000           nop      dword ptr [rax + rax]
0000000140689ea0  488bcb               mov      rcx, rbx
0000000140689ea3  e8e8953500           call     0x1409e3490
0000000140689ea8  488bcb               mov      rcx, rbx
0000000140689eab  e8b0953500           call     0x1409e3460
0000000140689eb0  413b6e08             cmp      ebp, dword ptr [r14 + 8]
0000000140689eb4  751a                 jne      0x140689ed0
0000000140689eb6  3b7e08               cmp      edi, dword ptr [rsi + 8]
0000000140689eb9  0f8400010000         je       0x140689fbf
0000000140689ebf  488b06               mov      rax, qword ptr [rsi]
0000000140689ec2  4863cf               movsxd   rcx, edi
0000000140689ec5  ffc7                 inc      edi
0000000140689ec7  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
0000000140689ecb  e9e6000000           jmp      0x140689fb6
0000000140689ed0  498b06               mov      rax, qword ptr [r14]
0000000140689ed3  4863cd               movsxd   rcx, ebp
0000000140689ed6  ffc5                 inc      ebp
0000000140689ed8  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140689edc  4933d7               xor      rdx, r15
0000000140689edf  4903d4               add      rdx, r12
0000000140689ee2  7c28                 jl       0x140689f0c
0000000140689ee4  86d2                 xchg     dl, dl
0000000140689ee6  7d04                 jge      0x140689eec
0000000140689ee8  90                   nop      
0000000140689ee9  90                   nop      
0000000140689eea  0f897d270000         jns      0x14068c66d
0000000140689ef0  55                   push     rbp
0000000140689ef1  f6dd                 neg      ch
0000000140689ef3  58                   pop      rax
0000000140689ef4  c6c05b               mov      al, 0x5b
0000000140689ef7  80efcc               sub      bh, 0xcc
0000000140689efa  c6c577               mov      ch, 0x77
0000000140689efd  f6dd                 neg      ch
0000000140689eff  c7c14408ccd2         mov      ecx, 0xd2cc0844
0000000140689f05  80ed58               sub      ch, 0x58
0000000140689f08  f6df                 neg      bh
0000000140689f0a  0f867c100000         jbe      0x14068af8c
0000000140689f10  83c04b               add      eax, 0x4b
0000000140689f13  0f8f7d040100         jg       0x14069a396
0000000140689f19  f68c7d01d50fb605     test     byte ptr [rbp + rdi*2 - 0x49f02aff], 5
0000000140689f21  a6                   cmpsb    byte ptr [rsi], byte ptr [rdi]
0000000140689f22  e71b                 out      0x1b, eax
0000000140689f24  03488b               add      ecx, dword ptr [rax - 0x75]
0000000140689f27  ca48c1               retf     0xc148
0000000140689f2a  e138                 loope    0x140689f64
0000000140689f2c  48c1ea08             shr      rdx, 8
0000000140689f30  480bca               or       rcx, rdx
0000000140689f33  4903cd               add      rcx, r13
0000000140689f36  4833c8               xor      rcx, rax
0000000140689f39  48898c24a0000000     mov      qword ptr [rsp + 0xa0], rcx
0000000140689f41  488d8c24a0000000     lea      rcx, [rsp + 0xa0]
0000000140689f49  e86295ebff           call     0x1405434b0
0000000140689f4e  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000140689f56  488bd8               mov      rbx, rax
0000000140689f59  48c1e021             shl      rax, 0x21
0000000140689f5d  48c1eb1f             shr      rbx, 0x1f
0000000140689f61  480bd8               or       rbx, rax
0000000140689f64  7a40                 jp       0x140689fa6
0000000140689f66  86ed                 xchg     ch, ch
0000000140689f68  7b2d                 jnp      0x140689f97
0000000140689f6a  90                   nop      
0000000140689f6b  90                   nop      
0000000140689f6c  c6c69a               mov      dh, 0x9a
0000000140689f6f  83c662               add      esi, 0x62
0000000140689f72  c6c754               mov      bh, 0x54
0000000140689f75  77af                 ja       0x140689f26
0000000140689f77  80eb9c               sub      bl, 0x9c
0000000140689f7a  0f8a7a2a0000         jp       0x14068c9fa
0000000140689f80  51                   push     rcx
0000000140689f81  80eb81               sub      bl, 0x81
0000000140689f84  0f31                 rdtsc    
0000000140689f86  80e9e7               sub      cl, 0xe7
0000000140689f89  7216                 jb       0x140689fa1
0000000140689f8b  0f867b190000         jbe      0x14068b90c
0000000140689f91  0f31                 rdtsc    
0000000140689f93  6a7c                 push     0x7c
0000000140689f95  81e886ed7bf2         sub      eax, 0xf27bed86
0000000140689f9b  80ebb2               sub      bl, 0xb2
0000000140689f9e  7511                 jne      0x140689fb1
0000000140689fa0  80ee11               sub      dh, 0x11
0000000140689fa3  f6abf37ad448         imul     byte ptr [rbx + 0x48d47af3]
0000000140689fa9  8b05e9f54e03         mov      eax, dword ptr [rip + 0x34ef5e9]
0000000140689faf  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
0000000140689fb6  4885db               test     rbx, rbx
0000000140689fb9  0f85e1feffff         jne      0x140689ea0
0000000140689fbf  488b9c24a8000000     mov      rbx, qword ptr [rsp + 0xa8]
0000000140689fc7  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140689fcc  4883c450             add      rsp, 0x50
0000000140689fd0  415f                 pop      r15
0000000140689fd2  415e                 pop      r14
0000000140689fd4  415d                 pop      r13
0000000140689fd6  415c                 pop      r12
0000000140689fd8  5f                   pop      rdi
0000000140689fd9  5e                   pop      rsi
0000000140689fda  5d                   pop      rbp
0000000140689fdb  c3                   ret      
