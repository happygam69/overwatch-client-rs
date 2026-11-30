; 0x142032940..0x142032e71 linear .pdata disassembly
0000000142032940  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142032945  4c89442418           mov      qword ptr [rsp + 0x18], r8
000000014203294a  55                   push     rbp
000000014203294b  56                   push     rsi
000000014203294c  57                   push     rdi
000000014203294d  4154                 push     r12
000000014203294f  4155                 push     r13
0000000142032951  4156                 push     r14
0000000142032953  4157                 push     r15
0000000142032955  488bec               mov      rbp, rsp
0000000142032958  4883ec60             sub      rsp, 0x60
000000014203295c  488bf2               mov      rsi, rdx
000000014203295f  4d8be1               mov      r12, r9
0000000142032962  488b5538             mov      rdx, qword ptr [rbp + 0x38]
0000000142032966  4d8bf0               mov      r14, r8
0000000142032969  4c8be9               mov      r13, rcx
000000014203296c  0f1f4000             nop      dword ptr [rax]
0000000142032970  f9                   stc      
0000000142032971  8aff                 mov      bh, bh
0000000142032973  7657                 jbe      0x1420329cc
0000000142032975  6690                 nop      
0000000142032977  6690                 nop      
0000000142032979  0f8184d60000         jno      0x142040003
000000014203297f  e8de180100           call     0x142044262
0000000142032984  e8f6690000           call     0x14203937f
0000000142032989  56                   push     rsi
000000014203298a  81c202a9bb9b         add      edx, 0x9bbba902
0000000142032990  0f87b8d10000         ja       0x14203fb4e
0000000142032996  f6da                 neg      dl
0000000142032998  0f8d53f20000         jge      0x142041bf1
000000014203299e  81c6b60eae29         add      esi, 0x29ae0eb6
00000001420329a4  52                   push     rdx
00000001420329a5  80c624               add      dh, 0x24
00000001420329a8  72a3                 jb       0x14203294d
00000001420329aa  e854d90100           call     0x142050303
00000001420329af  e8a4800100           call     0x14204aa58
00000001420329b4  0f8f246f0100         jg       0x1420498de
00000001420329ba  83c67b               add      esi, 0x7b
00000001420329bd  81e835f729e6         sub      eax, 0xe629f735
00000001420329c3  0f8522e60000         jne      0x142040feb
00000001420329c9  c1bcd576016f488b     sar      dword ptr [rbp + rdx*8 + 0x486f0176], 0x8b
00000001420329d1  3dda6bb401           cmp      eax, 0x1b46bda
00000001420329d6  33db                 xor      ebx, ebx
00000001420329d8  41bf01000000         mov      r15d, 1
00000001420329de  4885ff               test     rdi, rdi
00000001420329e1  755e                 jne      0x142032a41
00000001420329e3  81fc00090000         cmp      esp, 0x900
00000001420329e9  7703                 ja       0x1420329ee
00000001420329eb  83ec0b               sub      esp, 0xb
00000001420329ee  7408                 je       0x1420329f8
00000001420329f0  7506                 jne      0x1420329f8
00000001420329f2  e800000000           call     0x1420329f7
00000001420329f7  c3                   ret      
00000001420329f8  50                   push     rax
00000001420329f9  ebff                 jmp      0x1420329fa
00000001420329fb  c058731f             rcr      byte ptr [rax + 0x73], 0x1f
00000001420329ff  7222                 jb       0x142032a23
0000000142032a01  6690                 nop      
0000000142032a03  6690                 nop      
0000000142032a05  c7c7db5e0748         mov      edi, 0x48075edb
0000000142032a0b  f6de                 neg      dh
0000000142032a0d  80c33a               add      bl, 0x3a
0000000142032a10  e8eb160000           call     0x142034100
0000000142032a15  80ea79               sub      dl, 0x79
0000000142032a18  70a1                 jo       0x1420329bb
0000000142032a1a  81c2bc53eb0b         add      edx, 0xbeb53bc
0000000142032a20  55                   push     rbp
0000000142032a21  81ed8af672ea         sub      ebp, 0xea72f68a
0000000142032a27  c0a17200488d4d       shl      byte ptr [rcx - 0x72b7ff8e], 0x4d
0000000142032a2e  50                   push     rax
0000000142032a2f  c6455026             mov      byte ptr [rbp + 0x50], 0x26
0000000142032a33  e858b450fe           call     0x14053de90
0000000142032a38  0fb64550             movzx    eax, byte ptr [rbp + 0x50]
0000000142032a3c  e9aa020000           jmp      0x142032ceb
0000000142032a41  488b05586bb401       mov      rax, qword ptr [rip + 0x1b46b58]
0000000142032a48  4885c0               test     rax, rax
0000000142032a4b  7564                 jne      0x142032ab1
0000000142032a4d  0f1f00               nop      dword ptr [rax]
0000000142032a50  81fc00320000         cmp      esp, 0x3200
0000000142032a56  7703                 ja       0x142032a5b
0000000142032a58  83ec11               sub      esp, 0x11
0000000142032a5b  7508                 jne      0x142032a65
0000000142032a5d  7406                 je       0x142032a65
0000000142032a5f  e800000000           call     0x142032a64
0000000142032a64  c3                   ret      
0000000142032a65  50                   push     rax
0000000142032a66  ebff                 jmp      0x142032a67
0000000142032a68  c0587c40             rcr      byte ptr [rax + 0x7c], 0x40
0000000142032a6c  c0f500               sal      ch, 0
0000000142032a6f  7d06                 jge      0x142032a77
0000000142032a71  7c30                 jl       0x142032aa3
0000000142032a73  c7c5afa87d33         mov      ebp, 0x337da8af
0000000142032a79  58                   pop      rax
0000000142032a7a  81c159b0dc4c         add      ecx, 0x4cdcb059
0000000142032a80  81c3f42f1b20         add      ebx, 0x201b2ff4
0000000142032a86  80edae               sub      ch, 0xae
0000000142032a89  0f31                 rdtsc    
0000000142032a8b  81ee9d0c9897         sub      esi, 0x97980c9d
0000000142032a91  80c174               add      cl, 0x74
0000000142032a94  0f31                 rdtsc    
0000000142032a96  c7c0d4db1c0b         mov      eax, 0xb1cdbd4
0000000142032a9c  c6c5a3               mov      ch, 0xa3
0000000142032a9f  80efa9               sub      bh, 0xa9
0000000142032aa2  81c58d8217cc         add      ebp, 0xcc17828d
0000000142032aa8  c1a501b7e97aff       shl      dword ptr [rbp + 0x7ae9b701], 0xff
0000000142032aaf  ff                   .byte    0xff
0000000142032ab0  ff2b                 jmp      ptr [rbx]
0000000142032ab2  50                   push     rax
0000000142032ab3  08488d               or       byte ptr [rax - 0x73], cl
0000000142032ab6  4d40895540           mov      dword ptr [rbp + 0x40], edx
0000000142032abb  e8200d51fe           call     0x1405437e0
0000000142032ac0  448b3f               mov      r15d, dword ptr [rdi]
0000000142032ac3  488d4d40             lea      rcx, [rbp + 0x40]
0000000142032ac7  4c8b7708             mov      r14, qword ptr [rdi + 8]
0000000142032acb  8b7d40               mov      edi, dword ptr [rbp + 0x40]
0000000142032ace  488b05c36ab401       mov      rax, qword ptr [rip + 0x1b46ac3]
0000000142032ad5  81f7eb000000         xor      edi, 0xeb
0000000142032adb  81c705771d2d         add      edi, 0x2d1d7705
0000000142032ae1  c1cf0b               ror      edi, 0xb
0000000142032ae4  33b8b5000000         xor      edi, dword ptr [rax + 0xb5]
0000000142032aea  0fb60519548101       movzx    eax, byte ptr [rip + 0x1815419]
0000000142032af1  81f739ae8f99         xor      edi, 0x998fae39
0000000142032af7  c1cf15               ror      edi, 0x15
0000000142032afa  81ef05771d2d         sub      edi, 0x2d1d7705
0000000142032b00  33f8                 xor      edi, eax
0000000142032b02  897d40               mov      dword ptr [rbp + 0x40], edi
0000000142032b05  e8260851fe           call     0x140543330
0000000142032b0a  4585ff               test     r15d, r15d
0000000142032b0d  0f8e5d010000         jle      0x142032c70
0000000142032b13  448b5540             mov      r10d, dword ptr [rbp + 0x40]
0000000142032b17  458d47ff             lea      r8d, [r15 - 1]
0000000142032b1b  448bcb               mov      r9d, ebx
0000000142032b1e  4183f801             cmp      r8d, 1
0000000142032b22  7e2c                 jle      0x142032b50
0000000142032b24  438d1408             lea      edx, [r8 + r9]
0000000142032b28  85d2                 test     edx, edx
0000000142032b2a  7902                 jns      0x142032b2e
0000000142032b2c  ffc2                 inc      edx
0000000142032b2e  d1fa                 sar      edx, 1
0000000142032b30  4863c2               movsxd   rax, edx
0000000142032b33  45391486             cmp      dword ptr [r14 + rax*4], r10d
0000000142032b37  8d4201               lea      eax, [rdx + 1]
0000000142032b3a  410f43c1             cmovae   eax, r9d
0000000142032b3e  440f43c2             cmovae   r8d, edx
0000000142032b42  448bc8               mov      r9d, eax
0000000142032b45  418bc0               mov      eax, r8d
0000000142032b48  412bc1               sub      eax, r9d
0000000142032b4b  83f801               cmp      eax, 1
0000000142032b4e  7fd4                 jg       0x142032b24
0000000142032b50  4963c1               movsxd   rax, r9d
0000000142032b53  45391486             cmp      dword ptr [r14 + rax*4], r10d
0000000142032b57  7410                 je       0x142032b69
0000000142032b59  4963c0               movsxd   rax, r8d
0000000142032b5c  45391486             cmp      dword ptr [r14 + rax*4], r10d
0000000142032b60  0f850a010000         jne      0x142032c70
0000000142032b66  458bc8               mov      r9d, r8d
0000000142032b69  4183f9ff             cmp      r9d, -1
0000000142032b6d  0f84fd000000         je       0x142032c70
0000000142032b73  488d4d40             lea      rcx, [rbp + 0x40]
0000000142032b77  897d40               mov      dword ptr [rbp + 0x40], edi
0000000142032b7a  e8b10751fe           call     0x140543330
0000000142032b7f  488b15226ab401       mov      rdx, qword ptr [rip + 0x1b46a22]
0000000142032b86  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142032b90  f9                   stc      
0000000142032b91  7216                 jb       0x142032ba9
0000000142032b93  90                   nop      
0000000142032b94  90                   nop      
0000000142032b95  6690                 nop      
0000000142032b97  80e99d               sub      cl, 0x9d
0000000142032b9a  0f84d03b0000         je       0x142036770
0000000142032ba0  0f836e7d0100         jae      0x14204a914
0000000142032ba6  5b                   pop      rbx
0000000142032ba7  0f86723f0000         jbe      0x142036b1f
0000000142032bad  81ee43cf1b3a         sub      esi, 0x3a1bcf43
0000000142032bb3  59                   pop      rcx
0000000142032bb4  7643                 jbe      0x142032bf9
0000000142032bb6  0f8b6a7e0100         jnp      0x14204aa26
0000000142032bbc  f6d8                 neg      al
0000000142032bbe  80e91d               sub      cl, 0x1d
0000000142032bc1  0f8c05510000         jl       0x142037ccc
0000000142032bc7  80eef2               sub      dh, 0xf2
0000000142032bca  80eefe               sub      dh, 0xfe
0000000142032bcd  80c3a0               add      bl, 0xa0
0000000142032bd0  f6d9                 neg      cl
0000000142032bd2  81e883b6a83c         sub      eax, 0x3ca8b683
0000000142032bd8  80c6ea               add      dh, 0xea
0000000142032bdb  0f8edb800100         jle      0x14204acbc
0000000142032be1  6a3a                 push     0x3a
0000000142032be3  809fb1756039bb       sbb      byte ptr [rdi + 0x396075b1], 0xbb
0000000142032bea  4885d2               test     rdx, rdx
0000000142032bed  7552                 jne      0x142032c41
0000000142032bef  90                   nop      
0000000142032bf0  7128                 jno      0x142032c1a
0000000142032bf2  7017                 jo       0x142032c0b
0000000142032bf4  90                   nop      
0000000142032bf5  90                   nop      
0000000142032bf6  6690                 nop      
0000000142032bf8  83c5eb               add      ebp, -0x15
0000000142032bfb  83c534               add      ebp, 0x34
0000000142032bfe  80c24d               add      dl, 0x4d
0000000142032c01  c6c3c6               mov      bl, 0xc6
0000000142032c04  59                   pop      rcx
0000000142032c05  59                   pop      rcx
0000000142032c06  80c188               add      cl, 0x88
0000000142032c09  0f84701c0100         je       0x14204487f
0000000142032c0f  83c5e4               add      ebp, -0x1c
0000000142032c12  83c1a4               add      ecx, -0x5c
0000000142032c15  c6c25d               mov      dl, 0x5d
0000000142032c18  c7c5710d0a52         mov      ebp, 0x520a0d71
0000000142032c1e  e89aee0100           call     0x142051abd
0000000142032c23  f6b207a77b6e         div      byte ptr [rdx + 0x6e7ba707]
0000000142032c29  488d4d40             lea      rcx, [rbp + 0x40]
0000000142032c2d  c6454023             mov      byte ptr [rbp + 0x40], 0x23
0000000142032c31  41bf01000000         mov      r15d, 1
0000000142032c37  e854b250fe           call     0x14053de90
0000000142032c3c  e9a2000000           jmp      0x142032ce3
0000000142032c41  41bf01000000         mov      r15d, 1
0000000142032c47  418bcf               mov      ecx, r15d
0000000142032c4a  f00fc10a             lock xadd dword ptr [rdx], ecx
0000000142032c4e  8b4540               mov      eax, dword ptr [rbp + 0x40]
0000000142032c51  81e1ff0f0000         and      ecx, 0xfff
0000000142032c57  c6454023             mov      byte ptr [rbp + 0x40], 0x23
0000000142032c5b  89448a04             mov      dword ptr [rdx + rcx*4 + 4], eax
0000000142032c5f  488d4d40             lea      rcx, [rbp + 0x40]
0000000142032c63  e828b250fe           call     0x14053de90
0000000142032c68  eb79                 jmp      0x142032ce3
0000000142032c6a  660f1f440000         nop      word ptr [rax + rax]
0000000142032c70  7144                 jno      0x142032cb6
0000000142032c72  86ed                 xchg     ch, ch
0000000142032c74  7031                 jo       0x142032ca7
0000000142032c76  f6db                 neg      bl
0000000142032c78  7d9a                 jge      0x142032c14
0000000142032c7a  c7c1b970f01e         mov      ecx, 0x1ef070b9
0000000142032c80  e827ab0000           call     0x14203d7ac
0000000142032c85  0f8eb27f0100         jle      0x14204ac3d
0000000142032c8b  f6d8                 neg      al
0000000142032c8d  7aef                 jp       0x142032c7e
0000000142032c8f  80e99d               sub      cl, 0x9d
0000000142032c92  e87b3f0100           call     0x142046c12
0000000142032c97  80c713               add      bh, 0x13
0000000142032c9a  81c0978d3cdd         add      eax, 0xdd3c8d97
0000000142032ca0  80c161               add      cl, 0x61
0000000142032ca3  80c7b4               add      bh, 0xb4
0000000142032ca6  e8eb270100           call     0x142045496
0000000142032cab  f6dd                 neg      ch
0000000142032cad  81eab402e930         sub      edx, 0x30e902b4
0000000142032cb3  81ef7c907117         sub      edi, 0x1771907c
0000000142032cb9  0f8311f50100         jae      0x1420521d0
0000000142032cbf  5b                   pop      rbx
0000000142032cc0  0f849c4e0100         je       0x142047b62
0000000142032cc6  58                   pop      rax
0000000142032cc7  c7c65a51dc3e         mov      esi, 0x3edc515a
0000000142032ccd  038c72488d4d40       add      ecx, dword ptr [rdx + rsi*2 + 0x404d8d48]
0000000142032cd4  c6454026             mov      byte ptr [rbp + 0x40], 0x26
0000000142032cd8  e8b3b150fe           call     0x14053de90
0000000142032cdd  41bf01000000         mov      r15d, 1
0000000142032ce3  4c8b7550             mov      r14, qword ptr [rbp + 0x50]
0000000142032ce7  0fb64540             movzx    eax, byte ptr [rbp + 0x40]
0000000142032ceb  2c48                 sub      al, 0x48
0000000142032ced  488d4d50             lea      rcx, [rbp + 0x50]
0000000142032cf1  0448                 add      al, 0x48
0000000142032cf3  884550               mov      byte ptr [rbp + 0x50], al
0000000142032cf6  e8159150fe           call     0x14053be10
0000000142032cfb  0fb64d50             movzx    ecx, byte ptr [rbp + 0x50]
0000000142032cff  4c8d0552a4f400       lea      r8, [rip + 0xf4a452]
0000000142032d06  8bc1                 mov      eax, ecx
0000000142032d08  83e10f               and      ecx, 0xf
0000000142032d0b  48c1e804             shr      rax, 4
0000000142032d0f  420fb61400           movzx    edx, byte ptr [rax + r8]
0000000142032d14  488b057d68b401       mov      rax, qword ptr [rip + 0x1b4687d]
0000000142032d1b  c0e204               shl      dl, 4
0000000142032d1e  420a1401             or       dl, byte ptr [rcx + r8]
0000000142032d22  c0ca04               ror      dl, 4
0000000142032d25  321511508101         xor      dl, byte ptr [rip + 0x1815011]
0000000142032d2b  c0ca05               ror      dl, 5
0000000142032d2e  3290d00d0000         xor      dl, byte ptr [rax + 0xdd0]
0000000142032d34  80fa40               cmp      dl, 0x40
0000000142032d37  7503                 jne      0x142032d3c
0000000142032d39  0fb603               movzx    eax, byte ptr [rbx]
0000000142032d3c  498b4508             mov      rax, qword ptr [r13 + 8]
0000000142032d40  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
0000000142032d4a  4803c1               add      rax, rcx
0000000142032d4d  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142032d57  48c1c822             ror      rax, 0x22
0000000142032d5b  4833c1               xor      rax, rcx
0000000142032d5e  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
0000000142032d68  48c1c82b             ror      rax, 0x2b
0000000142032d6c  488b4028             mov      rax, qword ptr [rax + 0x28]
0000000142032d70  482bc1               sub      rax, rcx
0000000142032d73  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
0000000142032d7d  4833c1               xor      rax, rcx
0000000142032d80  48b971449125fcebe8b9 movabs   rcx, 0xb9e8ebfc25914471
0000000142032d8a  488b0408             mov      rax, qword ptr [rax + rcx]
0000000142032d8e  49398528070000       cmp      qword ptr [r13 + 0x728], rax
0000000142032d95  7515                 jne      0x142032dac
0000000142032d97  b101                 mov      cl, 1
0000000142032d99  e8d2a051fe           call     0x14054ce70
0000000142032d9e  4c396820             cmp      qword ptr [rax + 0x20], r13
0000000142032da2  7408                 je       0x142032dac
0000000142032da4  498bcd               mov      rcx, r13
0000000142032da7  e824de0000           call     0x142040bd0
0000000142032dac  0f28058d9f2501       movaps   xmm0, xmmword ptr [rip + 0x1259f8d]
0000000142032db3  4032ff               xor      dil, dil
0000000142032db6  488b0553473301       mov      rax, qword ptr [rip + 0x1334753]
0000000142032dbd  0f114610             movups   xmmword ptr [rsi + 0x10], xmm0
0000000142032dc1  0f280d789f2501       movaps   xmm1, xmmword ptr [rip + 0x1259f78]
0000000142032dc8  0f110e               movups   xmmword ptr [rsi], xmm1
0000000142032dcb  48894628             mov      qword ptr [rsi + 0x28], rax
0000000142032dcf  c746300000803f       mov      dword ptr [rsi + 0x30], 0x3f800000
0000000142032dd6  48c74634ffffffff     mov      qword ptr [rsi + 0x34], 0xffffffffffffffff
0000000142032dde  48895e40             mov      qword ptr [rsi + 0x40], rbx
0000000142032de2  c7463c01000000       mov      dword ptr [rsi + 0x3c], 1
0000000142032de9  885e48               mov      byte ptr [rsi + 0x48], bl
0000000142032dec  48895e20             mov      qword ptr [rsi + 0x20], rbx
0000000142032df0  f3410f10869c040000   movss    xmm0, dword ptr [r14 + 0x49c]
0000000142032df9  488975c0             mov      qword ptr [rbp - 0x40], rsi
0000000142032dfd  4963742408           movsxd   rsi, dword ptr [r12 + 8]
0000000142032e02  f30f1145f4           movss    dword ptr [rbp - 0xc], xmm0
0000000142032e07  48895dc8             mov      qword ptr [rbp - 0x38], rbx
0000000142032e0b  48895dd8             mov      qword ptr [rbp - 0x28], rbx
0000000142032e0f  48895de0             mov      qword ptr [rbp - 0x20], rbx
0000000142032e13  48895de8             mov      qword ptr [rbp - 0x18], rbx
0000000142032e17  895df0               mov      dword ptr [rbp - 0x10], ebx
0000000142032e1a  4c8975d0             mov      qword ptr [rbp - 0x30], r14
0000000142032e1e  885df8               mov      byte ptr [rbp - 8], bl
0000000142032e21  4885f6               test     rsi, rsi
0000000142032e24  7e2f                 jle      0x142032e55
0000000142032e26  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142032e30  498b1424             mov      rdx, qword ptr [r12]
0000000142032e34  488d4dc0             lea      rcx, [rbp - 0x40]
0000000142032e38  488b14da             mov      rdx, qword ptr [rdx + rbx*8]
0000000142032e3c  e89fc90700           call     0x1420af7e0
0000000142032e41  807df800             cmp      byte ptr [rbp - 8], 0
0000000142032e45  400fb6ff             movzx    edi, dil
0000000142032e49  410f45ff             cmovne   edi, r15d
0000000142032e4d  48ffc3               inc      rbx
0000000142032e50  483bde               cmp      rbx, rsi
0000000142032e53  7cdb                 jl       0x142032e30
0000000142032e55  488b9c24a8000000     mov      rbx, qword ptr [rsp + 0xa8]
0000000142032e5d  400fb6c7             movzx    eax, dil
0000000142032e61  4883c460             add      rsp, 0x60
0000000142032e65  415f                 pop      r15
0000000142032e67  415e                 pop      r14
0000000142032e69  415d                 pop      r13
0000000142032e6b  415c                 pop      r12
0000000142032e6d  5f                   pop      rdi
0000000142032e6e  5e                   pop      rsi
0000000142032e6f  5d                   pop      rbp
0000000142032e70  c3                   ret      
