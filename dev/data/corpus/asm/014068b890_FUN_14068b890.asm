; 0x14068b890..0x14068c306 linear .pdata disassembly
000000014068b890  4055                 push     rbp
000000014068b892  4155                 push     r13
000000014068b894  4156                 push     r14
000000014068b896  488dac24800fffff     lea      rbp, [rsp - 0xf080]
000000014068b89e  b880f10000           mov      eax, 0xf180
000000014068b8a3  e838840302           call     0x1426c3ce0
000000014068b8a8  482be0               sub      rsp, rax
000000014068b8ab  440f298c2430f10000   movaps   xmmword ptr [rsp + 0xf130], xmm9
000000014068b8b4  488b0585a64303       mov      rax, qword ptr [rip + 0x343a685]
000000014068b8bb  4833c4               xor      rax, rsp
000000014068b8be  48898520f00000       mov      qword ptr [rbp + 0xf020], rax
000000014068b8c5  48894c2450           mov      qword ptr [rsp + 0x50], rcx
000000014068b8ca  440f28ca             movaps   xmm9, xmm2
000000014068b8ce  488bca               mov      rcx, rdx
000000014068b8d1  4c8bf2               mov      r14, rdx
000000014068b8d4  e887aa0f00           call     0x140786360
000000014068b8d9  4c8be8               mov      r13, rax
000000014068b8dc  4885c0               test     rax, rax
000000014068b8df  0f84fc090000         je       0x14068c2e1
000000014068b8e5  48899c24b8f10000     mov      qword ptr [rsp + 0xf1b8], rbx
000000014068b8ed  4c8d4c2460           lea      r9, [rsp + 0x60]
000000014068b8f2  4889b42478f10000     mov      qword ptr [rsp + 0xf178], rsi
000000014068b8fa  4c8d442464           lea      r8, [rsp + 0x64]
000000014068b8ff  4c89a42468f10000     mov      qword ptr [rsp + 0xf168], r12
000000014068b907  488d55b8             lea      rdx, [rbp - 0x48]
000000014068b90b  488d4db0             lea      rcx, [rbp - 0x50]
000000014068b90f  4c89bc2460f10000     mov      qword ptr [rsp + 0xf160], r15
000000014068b917  e864fa5e00           call     0x140c7b380
000000014068b91c  448b442460           mov      r8d, dword ptr [rsp + 0x60]
000000014068b921  49bf3333333333333333 movabs   r15, 0x3333333333333333
000000014068b92b  8b4c2464             mov      ecx, dword ptr [rsp + 0x64]
000000014068b92f  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014068b939  4b8b94c510010000     mov      rdx, qword ptr [r13 + r8*8 + 0x110]
000000014068b941  488bda               mov      rbx, rdx
000000014068b944  482355b8             and      rdx, qword ptr [rbp - 0x48]
000000014068b948  48235db0             and      rbx, qword ptr [rbp - 0x50]
000000014068b94c  488bc2               mov      rax, rdx
000000014068b94f  48d1e8               shr      rax, 1
000000014068b952  4923c4               and      rax, r12
000000014068b955  48d3eb               shr      rbx, cl
000000014068b958  482bd0               sub      rdx, rax
000000014068b95b  488bc2               mov      rax, rdx
000000014068b95e  4923d7               and      rdx, r15
000000014068b961  48c1e802             shr      rax, 2
000000014068b965  4923c7               and      rax, r15
000000014068b968  4803c2               add      rax, rdx
000000014068b96b  488bc8               mov      rcx, rax
000000014068b96e  48c1e904             shr      rcx, 4
000000014068b972  4803c8               add      rcx, rax
000000014068b975  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068b97f  4823c8               and      rcx, rax
000000014068b982  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068b98c  480fafc8             imul     rcx, rax
000000014068b990  430fb6842830010000   movzx    eax, byte ptr [r8 + r13 + 0x130]
000000014068b999  48c1e938             shr      rcx, 0x38
000000014068b99d  4803c8               add      rcx, rax
000000014068b9a0  498b8580000000       mov      rax, qword ptr [r13 + 0x80]
000000014068b9a7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068b9ab  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068b9b5  48c1ca38             ror      rdx, 0x38
000000014068b9b9  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068b9be  4803d0               add      rdx, rax
000000014068b9c1  488b05d0db4e03       mov      rax, qword ptr [rip + 0x34edbd0]
000000014068b9c8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068b9cf  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068b9d9  4833d0               xor      rdx, rax
000000014068b9dc  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068b9e6  482bd0               sub      rdx, rax
000000014068b9e9  0fb60503c71b03       movzx    eax, byte ptr [rip + 0x31bc703]
000000014068b9f0  4833d0               xor      rdx, rax
000000014068b9f3  4889542438           mov      qword ptr [rsp + 0x38], rdx
000000014068b9f8  e8437aebff           call     0x140543440
000000014068b9fd  0f1f00               nop      dword ptr [rax]
000000014068ba00  f8                   clc      
000000014068ba01  8aed                 mov      ch, ch
000000014068ba03  731d                 jae      0x14068ba22
000000014068ba05  6690                 nop      
000000014068ba07  6690                 nop      
000000014068ba09  c7c3932d04e4         mov      ebx, 0xe4042d93
000000014068ba0f  81eee761f5d9         sub      esi, 0xd9f561e7
000000014068ba15  c6c2fe               mov      dl, 0xfe
000000014068ba18  e8cd810000           call     0x140693bea
000000014068ba1d  c6c636               mov      dh, 0x36
000000014068ba20  81c190731604         add      ecx, 0x4167390
000000014068ba26  80c78a               add      bh, 0x8a
000000014068ba29  80c2f7               add      dl, 0xf7
000000014068ba2c  81e8036e55b7         sub      eax, 0xb7556e03
000000014068ba32  7b7d                 jnp      0x14068bab1
000000014068ba34  6994a3a5361eb1488b4424 imul     edx, dword ptr [rbx + riz*4 - 0x4ee1c95b], 0x24448b48
000000014068ba3f  38f7                 cmp      bh, dh
000000014068ba41  db488b               fisttp   dword ptr [rax - 0x75]
000000014068ba44  f0                   .byte    0xf0
000000014068ba45  48c1e815             shr      rax, 0x15
000000014068ba49  48c1e62b             shl      rsi, 0x2b
000000014068ba4d  480bf0               or       rsi, rax
000000014068ba50  4863c3               movsxd   rax, ebx
000000014068ba53  4823f0               and      rsi, rax
000000014068ba56  0f8465080000         je       0x14068c2c1
000000014068ba5c  4c8d4c2440           lea      r9, [rsp + 0x40]
000000014068ba61  4889bc2470f10000     mov      qword ptr [rsp + 0xf170], rdi
000000014068ba69  4c8d442438           lea      r8, [rsp + 0x38]
000000014068ba6e  488d542458           lea      rdx, [rsp + 0x58]
000000014068ba73  488d4c2468           lea      rcx, [rsp + 0x68]
000000014068ba78  e8a3d76100           call     0x140ca9220
000000014068ba7d  448b442440           mov      r8d, dword ptr [rsp + 0x40]
000000014068ba82  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
000000014068ba86  4b8b94c510010000     mov      rdx, qword ptr [r13 + r8*8 + 0x110]
000000014068ba8e  488bfa               mov      rdi, rdx
000000014068ba91  4823542458           and      rdx, qword ptr [rsp + 0x58]
000000014068ba96  48237c2468           and      rdi, qword ptr [rsp + 0x68]
000000014068ba9b  488bc2               mov      rax, rdx
000000014068ba9e  48d1e8               shr      rax, 1
000000014068baa1  4923c4               and      rax, r12
000000014068baa4  48d3ef               shr      rdi, cl
000000014068baa7  482bd0               sub      rdx, rax
000000014068baaa  488bc2               mov      rax, rdx
000000014068baad  4923d7               and      rdx, r15
000000014068bab0  48c1e802             shr      rax, 2
000000014068bab4  4923c7               and      rax, r15
000000014068bab7  4803c2               add      rax, rdx
000000014068baba  488bc8               mov      rcx, rax
000000014068babd  48c1e904             shr      rcx, 4
000000014068bac1  4803c8               add      rcx, rax
000000014068bac4  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068bace  4823c8               and      rcx, rax
000000014068bad1  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068badb  480fafc8             imul     rcx, rax
000000014068badf  430fb6842830010000   movzx    eax, byte ptr [r8 + r13 + 0x130]
000000014068bae8  48c1e938             shr      rcx, 0x38
000000014068baec  4803c8               add      rcx, rax
000000014068baef  498b8580000000       mov      rax, qword ptr [r13 + 0x80]
000000014068baf6  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068bafa  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068bb04  48c1ca38             ror      rdx, 0x38
000000014068bb08  488d4c2448           lea      rcx, [rsp + 0x48]
000000014068bb0d  4803d0               add      rdx, rax
000000014068bb10  488b0581da4e03       mov      rax, qword ptr [rip + 0x34eda81]
000000014068bb17  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068bb1e  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068bb28  4833d0               xor      rdx, rax
000000014068bb2b  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068bb35  482bd0               sub      rdx, rax
000000014068bb38  0fb605b4c51b03       movzx    eax, byte ptr [rip + 0x31bc5b4]
000000014068bb3f  4833d0               xor      rdx, rax
000000014068bb42  4889542448           mov      qword ptr [rsp + 0x48], rdx
000000014068bb47  e8f478ebff           call     0x140543440
000000014068bb4c  0f1f4000             nop      dword ptr [rax]
000000014068bb50  f6c753               test     bh, 0x53
000000014068bb53  c0f300               sal      bl, 0
000000014068bb56  7133                 jno      0x14068bb8b
000000014068bb58  90                   nop      
000000014068bb59  90                   nop      
000000014068bb5a  6690                 nop      
000000014068bb5c  79a6                 jns      0x14068bb04
000000014068bb5e  81e941cced98         sub      ecx, 0x98edcc41
000000014068bb64  0f8a6de10100         jp       0x1406a9cd7
000000014068bb6a  c6c390               mov      bl, 0x90
000000014068bb6d  80ebf8               sub      bl, 0xf8
000000014068bb70  81e8c77c19af         sub      eax, 0xaf197cc7
000000014068bb76  7b44                 jnp      0x14068bbbc
000000014068bb78  55                   push     rbp
000000014068bb79  80c2d5               add      dl, 0xd5
000000014068bb7c  e840e00000           call     0x140699bc1
000000014068bb81  83c28e               add      edx, -0x72
000000014068bb84  83b80fcb37b202       cmp      dword ptr [rax - 0x4dc834f1], 2
000000014068bb8b  488b442448           mov      rax, qword ptr [rsp + 0x48]
000000014068bb90  f7df                 neg      edi
000000014068bb92  488bd8               mov      rbx, rax
000000014068bb95  48c1e815             shr      rax, 0x15
000000014068bb99  48c1e32b             shl      rbx, 0x2b
000000014068bb9d  480bd8               or       rbx, rax
000000014068bba0  4863c7               movsxd   rax, edi
000000014068bba3  4823d8               and      rbx, rax
000000014068bba6  0f840d070000         je       0x14068c2b9
000000014068bbac  498bce               mov      rcx, r14
000000014068bbaf  0f29bc2440f10000     movaps   xmmword ptr [rsp + 0xf140], xmm7
000000014068bbb7  e824ba0f00           call     0x1407875e0
000000014068bbbc  4c8bf8               mov      r15, rax
000000014068bbbf  4885c0               test     rax, rax
000000014068bbc2  740a                 je       0x14068bbce
000000014068bbc4  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068bbc8  7e04                 jle      0x14068bbce
000000014068bbca  b001                 mov      al, 1
000000014068bbcc  eb07                 jmp      0x14068bbd5
000000014068bbce  32c0                 xor      al, al
000000014068bbd0  4d85ff               test     r15, r15
000000014068bbd3  740c                 je       0x14068bbe1
000000014068bbd5  41837f2000           cmp      dword ptr [r15 + 0x20], 0
000000014068bbda  c644243001           mov      byte ptr [rsp + 0x30], 1
000000014068bbdf  7f05                 jg       0x14068bbe6
000000014068bbe1  c644243000           mov      byte ptr [rsp + 0x30], 0
000000014068bbe6  448b6620             mov      r12d, dword ptr [rsi + 0x20]
000000014068bbea  41c1ec0d             shr      r12d, 0xd
000000014068bbee  4183e401             and      r12d, 1
000000014068bbf2  84c0                 test     al, al
000000014068bbf4  0f84a2020000         je       0x14068be9c
000000014068bbfa  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bbfe  0f29b42450f10000     movaps   xmmword ptr [rsp + 0xf150], xmm6
000000014068bc06  498d8e70090000       lea      rcx, [r14 + 0x970]
000000014068bc0d  e86ee56000           call     0x140c9a180
000000014068bc12  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bc16  498d8e70090000       lea      rcx, [r14 + 0x970]
000000014068bc1d  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bc20  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
000000014068bc24  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bc28  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
000000014068bc2c  e87fe36000           call     0x140c99fb0
000000014068bc31  498d8e70090000       lea      rcx, [r14 + 0x970]
000000014068bc38  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bc3b  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
000000014068bc40  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bc44  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
000000014068bc48  e823236100           call     0x140c9df70
000000014068bc4d  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014068bc52  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068bc5c  0f28f8               movaps   xmm7, xmm0
000000014068bc5f  488b5b08             mov      rbx, qword ptr [rbx + 8]
000000014068bc63  4803d8               add      rbx, rax
000000014068bc66  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068bc70  4833d8               xor      rbx, rax
000000014068bc73  488bcb               mov      rcx, rbx
000000014068bc76  48895c2458           mov      qword ptr [rsp + 0x58], rbx
000000014068bc7b  e870efebff           call     0x14054abf0
000000014068bc80  488bcb               mov      rcx, rbx
000000014068bc83  8b4060               mov      eax, dword ptr [rax + 0x60]
000000014068bc86  89442438             mov      dword ptr [rsp + 0x38], eax
000000014068bc8a  e861efebff           call     0x14054abf0
000000014068bc8f  488d4850             lea      rcx, [rax + 0x50]
000000014068bc93  e8389d5500           call     0x140be59d0
000000014068bc98  0f57f6               xorps    xmm6, xmm6
000000014068bc9b  488bce               mov      rcx, rsi
000000014068bc9e  f30f5af0             cvtss2sd xmm6, xmm0
000000014068bca2  e8a92e1700           call     0x1407feb50
000000014068bca7  488bd8               mov      rbx, rax
000000014068bcaa  488d055f6b5703       lea      rax, [rip + 0x3576b5f]
000000014068bcb1  483bd8               cmp      rbx, rax
000000014068bcb4  0f84e8000000         je       0x14068bda2
000000014068bcba  f30f105b54           movss    xmm3, dword ptr [rbx + 0x54]
000000014068bcbf  f30f104b5c           movss    xmm1, dword ptr [rbx + 0x5c]
000000014068bcc4  f30f105358           movss    xmm2, dword ptr [rbx + 0x58]
000000014068bcc9  f30f104350           movss    xmm0, dword ptr [rbx + 0x50]
000000014068bcce  f30f59db             mulss    xmm3, xmm3
000000014068bcd2  f30f59c0             mulss    xmm0, xmm0
000000014068bcd6  f30f59d2             mulss    xmm2, xmm2
000000014068bcda  f30f58d8             addss    xmm3, xmm0
000000014068bcde  f30f59c9             mulss    xmm1, xmm1
000000014068bce2  f30f58d1             addss    xmm2, xmm1
000000014068bce6  f30f58da             addss    xmm3, xmm2
000000014068bcea  f30f5c1df2ed8e02     subss    xmm3, dword ptr [rip + 0x28eedf2]
000000014068bcf2  0f541df7ed8e02       andps    xmm3, xmmword ptr [rip + 0x28eedf7]
000000014068bcf9  0f2f1df4d08f02       comiss   xmm3, dword ptr [rip + 0x28fd0f4]
000000014068bd00  0f839c000000         jae      0x14068bda2
000000014068bd06  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
000000014068bd0b  e8e0eeebff           call     0x14054abf0
000000014068bd10  b201                 mov      dl, 1
000000014068bd12  488d4850             lea      rcx, [rax + 0x50]
000000014068bd16  e8c55a5e00           call     0x140c717e0
000000014068bd1b  49634738             movsxd   rax, dword ptr [r15 + 0x38]
000000014068bd1f  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bd23  480faf05dd601e03     imul     rax, qword ptr [rip + 0x31e60dd]
000000014068bd2b  0f57c9               xorps    xmm1, xmm1
000000014068bd2e  0f28d0               movaps   xmm2, xmm0
000000014068bd31  488bcb               mov      rcx, rbx
000000014068bd34  f3480f2ac8           cvtsi2ss xmm1, rax
000000014068bd39  f30f590dc7938f02     mulss    xmm1, dword ptr [rip + 0x28f93c7]
000000014068bd41  f30f5cd1             subss    xmm2, xmm1
000000014068bd45  660f5ace             cvtpd2ps xmm1, xmm6
000000014068bd49  0f57f6               xorps    xmm6, xmm6
000000014068bd4c  f30f5cc1             subss    xmm0, xmm1
000000014068bd50  f30f5ed0             divss    xmm2, xmm0
000000014068bd54  0f57c0               xorps    xmm0, xmm0
000000014068bd57  f30f10f2             movss    xmm6, xmm2
000000014068bd5b  f30f5d3581ed8e02     minss    xmm6, dword ptr [rip + 0x28eed81]
000000014068bd63  f30f5ff0             maxss    xmm6, xmm0
000000014068bd67  e814e46000           call     0x140c9a180
000000014068bd6c  0f2845a0             movaps   xmm0, xmmword ptr [rbp - 0x60]
000000014068bd70  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bd74  0fc6f600             shufps   xmm6, xmm6, 0
000000014068bd78  488bcb               mov      rcx, rbx
000000014068bd7b  0f5c4010             subps    xmm0, xmmword ptr [rax + 0x10]
000000014068bd7f  0f59c6               mulps    xmm0, xmm6
000000014068bd82  0f584010             addps    xmm0, xmmword ptr [rax + 0x10]
000000014068bd86  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
000000014068bd8a  e821e26000           call     0x140c99fb0
000000014068bd8f  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
000000014068bd93  0f5c4810             subps    xmm1, xmmword ptr [rax + 0x10]
000000014068bd97  0f59ce               mulps    xmm1, xmm6
000000014068bd9a  0f584810             addps    xmm1, xmmword ptr [rax + 0x10]
000000014068bd9e  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
000000014068bda2  807c243000           cmp      byte ptr [rsp + 0x30], 0
000000014068bda7  0f28b42450f10000     movaps   xmm6, xmmword ptr [rsp + 0xf150]
000000014068bdaf  0f84da000000         je       0x14068be8f
000000014068bdb5  8b542438             mov      edx, dword ptr [rsp + 0x38]
000000014068bdb9  498d9e300e0000       lea      rbx, [r14 + 0xe30]
000000014068bdc0  488bcb               mov      rcx, rbx
000000014068bdc3  41b8ffffffff         mov      r8d, 0xffffffff
000000014068bdc9  e8f2765800           call     0x140c134c0
000000014068bdce  8b8bc8030000         mov      ecx, dword ptr [rbx + 0x3c8]
000000014068bdd4  3bc1                 cmp      eax, ecx
000000014068bdd6  8d51ff               lea      edx, [rcx - 1]
000000014068bdd9  0f4cd0               cmovl    edx, eax
000000014068bddc  83fa01               cmp      edx, 1
000000014068bddf  7c38                 jl       0x14068be19
000000014068bde1  488d4b20             lea      rcx, [rbx + 0x20]
000000014068bde5  448b8194030000       mov      r8d, dword ptr [rcx + 0x394]
000000014068bdec  4585c0               test     r8d, r8d
000000014068bdef  7504                 jne      0x14068bdf5
000000014068bdf1  33db                 xor      ebx, ebx
000000014068bdf3  eb24                 jmp      0x14068be19
000000014068bdf5  8b8190030000         mov      eax, dword ptr [rcx + 0x390]
000000014068bdfb  2bc2                 sub      eax, edx
000000014068bdfd  7911                 jns      0x14068be10
000000014068bdff  8b9180030000         mov      edx, dword ptr [rcx + 0x380]
000000014068be05  443bc2               cmp      r8d, edx
000000014068be08  7d04                 jge      0x14068be0e
000000014068be0a  33db                 xor      ebx, ebx
000000014068be0c  eb0b                 jmp      0x14068be19
000000014068be0e  03c2                 add      eax, edx
000000014068be10  4898                 cdqe     
000000014068be12  486bd81c             imul     rbx, rax, 0x1c
000000014068be16  4803d9               add      rbx, rcx
000000014068be19  0fbf4308             movsx    eax, word ptr [rbx + 8]
000000014068be1d  660f6ec8             movd     xmm1, eax
000000014068be21  0f5bc9               cvtdq2ps xmm1, xmm1
000000014068be24  f30f590dc4cf8f02     mulss    xmm1, dword ptr [rip + 0x28fcfc4]
000000014068be2c  0f28c1               movaps   xmm0, xmm1
000000014068be2f  e8bc820302           call     0x1426c40f0
000000014068be34  0fbf430a             movsx    eax, word ptr [rbx + 0xa]
000000014068be38  488d5304             lea      rdx, [rbx + 4]
000000014068be3c  0f28c8               movaps   xmm1, xmm0
000000014068be3f  f30f114594           movss    dword ptr [rbp - 0x6c], xmm0
000000014068be44  0fc6c801             shufps   xmm1, xmm0, 1
000000014068be48  488d4e20             lea      rcx, [rsi + 0x20]
000000014068be4c  f30f114d9c           movss    dword ptr [rbp - 0x64], xmm1
000000014068be51  660f6ef8             movd     xmm7, eax
000000014068be55  0f5bff               cvtdq2ps xmm7, xmm7
000000014068be58  c7459000000000       mov      dword ptr [rbp - 0x70], 0
000000014068be5f  c7459800000000       mov      dword ptr [rbp - 0x68], 0
000000014068be66  c744247000000000     mov      dword ptr [rsp + 0x70], 0
000000014068be6e  c744247800000000     mov      dword ptr [rsp + 0x78], 0
000000014068be76  f30f11442474         movss    dword ptr [rsp + 0x74], xmm0
000000014068be7c  f30f593d88928f02     mulss    xmm7, dword ptr [rip + 0x28f9288]
000000014068be84  f30f114c247c         movss    dword ptr [rsp + 0x7c], xmm1
000000014068be8a  e8c1d76000           call     0x140c99650
000000014068be8f  41c7465000000000     mov      dword ptr [r14 + 0x50], 0
000000014068be97  e940010000           jmp      0x14068bfdc
000000014068be9c  f30f100d80fc1c03     movss    xmm1, dword ptr [rip + 0x31cfc80]
000000014068bea4  498d4e30             lea      rcx, [r14 + 0x30]
000000014068bea8  410f28d1             movaps   xmm2, xmm9
000000014068beac  e88f696100           call     0x140ca2840
000000014068beb1  803d98c04f0300       cmp      byte ptr [rip + 0x34fc098], 0
000000014068beb8  0f85d9000000         jne      0x14068bf97
000000014068bebe  f7462000400000       test     dword ptr [rsi + 0x20], 0x4000
000000014068bec5  0f85cc000000         jne      0x14068bf97
000000014068becb  488d93d0100000       lea      rdx, [rbx + 0x10d0]
000000014068bed2  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bed6  e8956ffcff           call     0x140652e70
000000014068bedb  488d5620             lea      rdx, [rsi + 0x20]
000000014068bedf  498d4e30             lea      rcx, [r14 + 0x30]
000000014068bee3  e8a8d56000           call     0x140c99490
000000014068bee8  c783781b000002000000 mov      dword ptr [rbx + 0x1b78], 2
000000014068bef2  4c8d4e20             lea      r9, [rsi + 0x20]
000000014068bef6  4d8b4528             mov      r8, qword ptr [r13 + 0x28]
000000014068befa  488d4de0             lea      rcx, [rbp - 0x20]
000000014068befe  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
000000014068bf08  0f57c0               xorps    xmm0, xmm0
000000014068bf0b  4c2bc0               sub      r8, rax
000000014068bf0e  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
000000014068bf14  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
000000014068bf1e  498bd5               mov      rdx, r13
000000014068bf21  4c33c0               xor      r8, rax
000000014068bf24  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
000000014068bf2e  4c2bc0               sub      r8, rax
000000014068bf31  8b4628               mov      eax, dword ptr [rsi + 0x28]
000000014068bf34  89442420             mov      dword ptr [rsp + 0x20], eax
000000014068bf38  e8a3d86500           call     0x140ce97e0
000000014068bf3d  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bf41  c783781b000000000000 mov      dword ptr [rbx + 0x1b78], 0
000000014068bf4b  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bf4f  e82ce26000           call     0x140c9a180
000000014068bf54  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bf58  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bf5c  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bf5f  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
000000014068bf63  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bf67  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
000000014068bf6b  e840e06000           call     0x140c99fb0
000000014068bf70  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bf74  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bf77  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
000000014068bf7c  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bf80  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
000000014068bf84  e8e71f6100           call     0x140c9df70
000000014068bf89  488d4de0             lea      rcx, [rbp - 0x20]
000000014068bf8d  0f28f8               movaps   xmm7, xmm0
000000014068bf90  e86bdc6500           call     0x140ce9c00
000000014068bf95  eb45                 jmp      0x14068bfdc
000000014068bf97  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bf9b  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bf9f  e8dce16000           call     0x140c9a180
000000014068bfa4  488d55c0             lea      rdx, [rbp - 0x40]
000000014068bfa8  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bfac  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bfaf  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
000000014068bfb3  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bfb7  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
000000014068bfbb  e8f0df6000           call     0x140c99fb0
000000014068bfc0  488d4e20             lea      rcx, [rsi + 0x20]
000000014068bfc4  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068bfc7  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
000000014068bfcc  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
000000014068bfd0  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
000000014068bfd4  e8971f6100           call     0x140c9df70
000000014068bfd9  0f28f8               movaps   xmm7, xmm0
000000014068bfdc  498bce               mov      rcx, r14
000000014068bfdf  e8fcb50f00           call     0x1407875e0
000000014068bfe4  4885c0               test     rax, rax
000000014068bfe7  7406                 je       0x14068bfef
000000014068bfe9  83783000             cmp      dword ptr [rax + 0x30], 0
000000014068bfed  7f08                 jg       0x14068bff7
000000014068bfef  488bce               mov      rcx, rsi
000000014068bff2  e8f9963400           call     0x1409d56f0
000000014068bff7  8b4620               mov      eax, dword ptr [rsi + 0x20]
000000014068bffa  c1e80d               shr      eax, 0xd
000000014068bffd  83e001               and      eax, 1
000000014068c000  443be0               cmp      r12d, eax
000000014068c003  7408                 je       0x14068c00d
000000014068c005  498bcd               mov      rcx, r13
000000014068c008  e893190f00           call     0x14077d9a0
000000014068c00d  498b5e08             mov      rbx, qword ptr [r14 + 8]
000000014068c011  4c8d4c2438           lea      r9, [rsp + 0x38]
000000014068c016  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068c020  4c8d442440           lea      r8, [rsp + 0x40]
000000014068c025  4803d8               add      rbx, rax
000000014068c028  488d542468           lea      rdx, [rsp + 0x68]
000000014068c02d  48c1cb22             ror      rbx, 0x22
000000014068c031  488d4c2458           lea      rcx, [rsp + 0x58]
000000014068c036  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068c040  4833d8               xor      rbx, rax
000000014068c043  48c1cb2b             ror      rbx, 0x2b
000000014068c047  e804f85c00           call     0x140c5b850
000000014068c04c  448b442438           mov      r8d, dword ptr [rsp + 0x38]
000000014068c051  8b4c2440             mov      ecx, dword ptr [rsp + 0x40]
000000014068c055  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068c05d  488bfa               mov      rdi, rdx
000000014068c060  4823542468           and      rdx, qword ptr [rsp + 0x68]
000000014068c065  48237c2458           and      rdi, qword ptr [rsp + 0x58]
000000014068c06a  488bc2               mov      rax, rdx
000000014068c06d  48d1e8               shr      rax, 1
000000014068c070  48d3ef               shr      rdi, cl
000000014068c073  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068c07d  4823c1               and      rax, rcx
000000014068c080  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068c08a  482bd0               sub      rdx, rax
000000014068c08d  488bc2               mov      rax, rdx
000000014068c090  4823d1               and      rdx, rcx
000000014068c093  48c1e802             shr      rax, 2
000000014068c097  4823c1               and      rax, rcx
000000014068c09a  4803c2               add      rax, rdx
000000014068c09d  488bc8               mov      rcx, rax
000000014068c0a0  48c1e904             shr      rcx, 4
000000014068c0a4  4803c8               add      rcx, rax
000000014068c0a7  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068c0b1  4823c8               and      rcx, rax
000000014068c0b4  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068c0be  480fafc8             imul     rcx, rax
000000014068c0c2  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068c0cb  48c1e938             shr      rcx, 0x38
000000014068c0cf  4803c8               add      rcx, rax
000000014068c0d2  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068c0d9  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068c0dd  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068c0e7  48c1ca38             ror      rdx, 0x38
000000014068c0eb  488d4c2448           lea      rcx, [rsp + 0x48]
000000014068c0f0  4803d0               add      rdx, rax
000000014068c0f3  488b059ed44e03       mov      rax, qword ptr [rip + 0x34ed49e]
000000014068c0fa  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068c101  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068c10b  4833d0               xor      rdx, rax
000000014068c10e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068c118  482bd0               sub      rdx, rax
000000014068c11b  0fb605d1bf1b03       movzx    eax, byte ptr [rip + 0x31bbfd1]
000000014068c122  4833d0               xor      rdx, rax
000000014068c125  4889542448           mov      qword ptr [rsp + 0x48], rdx
000000014068c12a  e81173ebff           call     0x140543440
000000014068c12f  90                   nop      
000000014068c130  7516                 jne      0x14068c148
000000014068c132  8aff                 mov      bh, bh
000000014068c134  742d                 je       0x14068c163
000000014068c136  6690                 nop      
000000014068c138  6690                 nop      
000000014068c13a  c7c5c33f0e93         mov      ebp, 0x930e3fc3
000000014068c140  0f869c880000         jbe      0x1406949e2
000000014068c146  55                   push     rbp
000000014068c147  e875210000           call     0x14068e2c1
000000014068c14c  80e883               sub      al, 0x83
000000014068c14f  700c                 jo       0x14068c15d
000000014068c151  83c357               add      ebx, 0x57
000000014068c154  f6da                 neg      dl
000000014068c156  c6c761               mov      bh, 0x61
000000014068c159  e8eb0f0100           call     0x14069d149
000000014068c15e  755f                 jne      0x14068c1bf
000000014068c160  54                   push     rsp
000000014068c161  81c19074f4e7         add      ecx, 0xe7f47490
000000014068c167  f6bcfe70488b44       idiv     byte ptr [rsi + rdi*8 + 0x448b4870]
000000014068c16e  2448                 and      al, 0x48
000000014068c170  498d8ef00d0000       lea      rcx, [r14 + 0xdf0]
000000014068c177  4c8bc0               mov      r8, rax
000000014068c17a  f7df                 neg      edi
000000014068c17c  48c1e815             shr      rax, 0x15
000000014068c180  0f28df               movaps   xmm3, xmm7
000000014068c183  49c1e02b             shl      r8, 0x2b
000000014068c187  498bd5               mov      rdx, r13
000000014068c18a  4c0bc0               or       r8, rax
000000014068c18d  4863c7               movsxd   rax, edi
000000014068c190  4c23c0               and      r8, rax
000000014068c193  488d442470           lea      rax, [rsp + 0x70]
000000014068c198  4889442428           mov      qword ptr [rsp + 0x28], rax
000000014068c19d  488d4590             lea      rax, [rbp - 0x70]
000000014068c1a1  4889442420           mov      qword ptr [rsp + 0x20], rax
000000014068c1a6  e805683500           call     0x1409e29b0
000000014068c1ab  498bd6               mov      rdx, r14
000000014068c1ae  498d8ef00d0000       lea      rcx, [r14 + 0xdf0]
000000014068c1b5  e866e2eaff           call     0x14053a420
000000014068c1ba  488b442450           mov      rax, qword ptr [rsp + 0x50]
000000014068c1bf  488b5808             mov      rbx, qword ptr [rax + 8]
000000014068c1c3  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014068c1cd  4803d8               add      rbx, rax
000000014068c1d0  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014068c1da  4833d8               xor      rbx, rax
000000014068c1dd  488bcb               mov      rcx, rbx
000000014068c1e0  e80beaebff           call     0x14054abf0
000000014068c1e5  8b4848               mov      ecx, dword ptr [rax + 0x48]
000000014068c1e8  898ea0040000         mov      dword ptr [rsi + 0x4a0], ecx
000000014068c1ee  488b05a3d34e03       mov      rax, qword ptr [rip + 0x34ed3a3]
000000014068c1f5  488b8b70020000       mov      rcx, qword ptr [rbx + 0x270]
000000014068c1fc  48c1c911             ror      rcx, 0x11
000000014068c200  4833482b             xor      rcx, qword ptr [rax + 0x2b]
000000014068c204  48b8077d221cb7602048 movabs   rax, 0x482060b71c227d07
000000014068c20e  482bc8               sub      rcx, rax
000000014068c211  0fb6055dbb1b03       movzx    eax, byte ptr [rip + 0x31bbb5d]
000000014068c218  4833c8               xor      rcx, rax
000000014068c21b  48b8186a88f8a4083f15 movabs   rax, 0x153f08a4f8886a18
000000014068c225  4833c8               xor      rcx, rax
000000014068c228  48b8ff616276273f4f3e movabs   rax, 0x3e4f3f27766261ff
000000014068c232  4803c8               add      rcx, rax
000000014068c235  48c1c906             ror      rcx, 6
000000014068c239  48894c2450           mov      qword ptr [rsp + 0x50], rcx
000000014068c23e  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068c243  e8289dffff           call     0x140685f70
000000014068c248  0f28bc2440f10000     movaps   xmm7, xmmword ptr [rsp + 0xf140]
000000014068c250  7814                 js       0x14068c266
000000014068c252  c0ef00               shr      bh, 0
000000014068c255  7953                 jns      0x14068c2aa
000000014068c257  c7c53741b3e5         mov      ebp, 0xe5b34137
000000014068c25d  80ee4b               sub      dh, 0x4b
000000014068c260  c6c550               mov      ch, 0x50
000000014068c263  81eebc7842a0         sub      esi, 0xa04278bc
000000014068c269  80e932               sub      cl, 0x32
000000014068c26c  80c706               add      bh, 6
000000014068c26f  56                   push     rsi
000000014068c270  c6c628               mov      dh, 0x28
000000014068c273  c7c2c785615a         mov      edx, 0x5a6185c7
000000014068c279  83c350               add      ebx, 0x50
000000014068c27c  81c66c893db9         add      esi, 0xb93d896c
000000014068c282  0f31                 rdtsc    
000000014068c284  80e8d5               sub      al, 0xd5
000000014068c287  f6d9                 neg      cl
000000014068c289  c6c033               mov      al, 0x33
000000014068c28c  80ea85               sub      dl, 0x85
000000014068c28f  c6c1f2               mov      cl, 0xf2
000000014068c292  0f31                 rdtsc    
000000014068c294  c7c0f74ebe0d         mov      eax, 0xdbe4ef7
000000014068c29a  0f82533d0100         jb       0x14069fff3
000000014068c2a0  81c27bddb2dc         add      edx, 0xdcb2dd7b
000000014068c2a6  4f39b512488b4c       cmp      qword ptr [r13 + 0x4c8b4812], r14
000000014068c2ad  2450                 and      al, 0x50
000000014068c2af  410f28c9             movaps   xmm1, xmm9
000000014068c2b3  488b01               mov      rax, qword ptr [rcx]
000000014068c2b6  ff5008               call     qword ptr [rax + 8]
000000014068c2b9  488bbc2470f10000     mov      rdi, qword ptr [rsp + 0xf170]
000000014068c2c1  4c8ba42468f10000     mov      r12, qword ptr [rsp + 0xf168]
000000014068c2c9  488bb42478f10000     mov      rsi, qword ptr [rsp + 0xf178]
000000014068c2d1  488b9c24b8f10000     mov      rbx, qword ptr [rsp + 0xf1b8]
000000014068c2d9  4c8bbc2460f10000     mov      r15, qword ptr [rsp + 0xf160]
000000014068c2e1  488b8d20f00000       mov      rcx, qword ptr [rbp + 0xf020]
000000014068c2e8  4833cc               xor      rcx, rsp
000000014068c2eb  e8507a0302           call     0x1426c3d40
000000014068c2f0  440f288c2430f10000   movaps   xmm9, xmmword ptr [rsp + 0xf130]
000000014068c2f9  4881c480f10000       add      rsp, 0xf180
000000014068c300  415e                 pop      r14
000000014068c302  415d                 pop      r13
000000014068c304  5d                   pop      rbp
000000014068c305  c3                   ret      
