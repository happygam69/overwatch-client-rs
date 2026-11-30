; 0x142041d20..0x142042457 linear .pdata disassembly
0000000142041d20  4053                 push     rbx
0000000142041d22  4883ec70             sub      rsp, 0x70
0000000142041d26  488b5118             mov      rdx, qword ptr [rcx + 0x18]
0000000142041d2a  488bd9               mov      rbx, rcx
0000000142041d2d  488b8a50020000       mov      rcx, qword ptr [rdx + 0x250]
0000000142041d34  4885c9               test     rcx, rcx
0000000142041d37  7408                 je       0x142041d41
0000000142041d39  4c8bc3               mov      r8, rbx
0000000142041d3c  e8cf15ffff           call     0x142033310
0000000142041d41  33c9                 xor      ecx, ecx
0000000142041d43  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000142041d48  48897c2458           mov      qword ptr [rsp + 0x58], rdi
0000000142041d4d  898c2480000000       mov      dword ptr [rsp + 0x80], ecx
0000000142041d54  398bf8020000         cmp      dword ptr [rbx + 0x2f8], ecx
0000000142041d5a  0f8e94060000         jle      0x1420423f4
0000000142041d60  48896c2468           mov      qword ptr [rsp + 0x68], rbp
0000000142041d65  33d2                 xor      edx, edx
0000000142041d67  4c89642450           mov      qword ptr [rsp + 0x50], r12
0000000142041d6c  4c896c2448           mov      qword ptr [rsp + 0x48], r13
0000000142041d71  4c89742440           mov      qword ptr [rsp + 0x40], r14
0000000142041d76  4c897c2438           mov      qword ptr [rsp + 0x38], r15
0000000142041d7b  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000142041d80  488b83f0020000       mov      rax, qword ptr [rbx + 0x2f0]
0000000142041d87  4c8b2c02             mov      r13, qword ptr [rdx + rax]
0000000142041d8b  450fb6a5b1000000     movzx    r12d, byte ptr [r13 + 0xb1]
0000000142041d93  4183fc08             cmp      r12d, 8
0000000142041d97  0f8320060000         jae      0x1420423bd
0000000142041d9d  418bec               mov      ebp, r12d
0000000142041da0  4d8db424a0000000     lea      r14, [r12 + 0xa0]
0000000142041da8  48c1e504             shl      rbp, 4
0000000142041dac  4e8d3ca580000000     lea      r15, [r12*4 + 0x80]
0000000142041db4  4903ed               add      rbp, r13
0000000142041db7  4d03f5               add      r14, r13
0000000142041dba  4d03fd               add      r15, r13
0000000142041dbd  4c89b42498000000     mov      qword ptr [rsp + 0x98], r14
0000000142041dc5  4c89bc2488000000     mov      qword ptr [rsp + 0x88], r15
0000000142041dcd  4889ac2490000000     mov      qword ptr [rsp + 0x90], rbp
0000000142041dd5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142041de0  41803e05             cmp      byte ptr [r14], 5
0000000142041de4  458b3f               mov      r15d, dword ptr [r15]
0000000142041de7  0f858c050000         jne      0x142042379
0000000142041ded  418bcf               mov      ecx, r15d
0000000142041df0  e80b35caff           call     0x141ce5300
0000000142041df5  4885c0               test     rax, rax
0000000142041df8  0f840e040000         je       0x14204220c
0000000142041dfe  80781400             cmp      byte ptr [rax + 0x14], 0
0000000142041e02  0f8404040000         je       0x14204220c
0000000142041e08  48638378020000       movsxd   rax, dword ptr [rbx + 0x278]
0000000142041e0f  33c9                 xor      ecx, ecx
0000000142041e11  85c0                 test     eax, eax
0000000142041e13  7e1c                 jle      0x142041e31
0000000142041e15  488bd0               mov      rdx, rax
0000000142041e18  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142041e1f  90                   nop      
0000000142041e20  443938               cmp      dword ptr [rax], r15d
0000000142041e23  745c                 je       0x142041e81
0000000142041e25  48ffc1               inc      rcx
0000000142041e28  4883c004             add      rax, 4
0000000142041e2c  483bca               cmp      rcx, rdx
0000000142041e2f  7cef                 jl       0x142041e20
0000000142041e31  8b8b2c020000         mov      ecx, dword ptr [rbx + 0x22c]
0000000142041e37  8bb328020000         mov      esi, dword ptr [rbx + 0x228]
0000000142041e3d  03c9                 add      ecx, ecx
0000000142041e3f  d1f9                 sar      ecx, 1
0000000142041e41  ffc6                 inc      esi
0000000142041e43  3bf1                 cmp      esi, ecx
0000000142041e45  0f8ecf000000         jle      0x142041f1a
0000000142041e4b  85c9                 test     ecx, ecx
0000000142041e4d  740d                 je       0x142041e5c
0000000142041e4f  8bc1                 mov      eax, ecx
0000000142041e51  d1f8                 sar      eax, 1
0000000142041e53  03c8                 add      ecx, eax
0000000142041e55  3bce                 cmp      ecx, esi
0000000142041e57  0f4cce               cmovl    ecx, esi
0000000142041e5a  8bf1                 mov      esi, ecx
0000000142041e5c  8bd6                 mov      edx, esi
0000000142041e5e  488d0db3fe9b01       lea      rcx, [rip + 0x19bfeb3]
0000000142041e65  c1e204               shl      edx, 4
0000000142041e68  41b801000000         mov      r8d, 1
0000000142041e6e  e81d16beff           call     0x141c23490
0000000142041e73  33ff                 xor      edi, edi
0000000142041e75  4885c0               test     rax, rax
0000000142041e78  0f45fe               cmovne   edi, esi
0000000142041e7b  741b                 je       0x142041e98
0000000142041e7d  33f6                 xor      esi, esi
0000000142041e7f  eb35                 jmp      0x142041eb6
0000000142041e81  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142041e88  4803c9               add      rcx, rcx
0000000142041e8b  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000142041e8f  0f2904c8             movaps   xmmword ptr [rax + rcx*8], xmm0
0000000142041e93  e974030000           jmp      0x14204220c
0000000142041e98  8bb32c020000         mov      esi, dword ptr [rbx + 0x22c]
0000000142041e9e  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142041ea5  8d3c36               lea      edi, [rsi + rsi]
0000000142041ea8  c1ee1f               shr      esi, 0x1f
0000000142041eab  d1ff                 sar      edi, 1
0000000142041ead  4885c0               test     rax, rax
0000000142041eb0  0f8484000000         je       0x142041f3a
0000000142041eb6  8bab28020000         mov      ebp, dword ptr [rbx + 0x228]
0000000142041ebc  488bc8               mov      rcx, rax
0000000142041ebf  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
0000000142041ec6  3bfd                 cmp      edi, ebp
0000000142041ec8  0f4cef               cmovl    ebp, edi
0000000142041ecb  4c63c5               movsxd   r8, ebp
0000000142041ece  49c1e004             shl      r8, 4
0000000142041ed2  e8d9c3eb00           call     0x142efe2b0
0000000142041ed7  83bb2c02000000       cmp      dword ptr [rbx + 0x22c], 0
0000000142041ede  4c8bf0               mov      r14, rax
0000000142041ee1  7c13                 jl       0x142041ef6
0000000142041ee3  488b9320020000       mov      rdx, qword ptr [rbx + 0x220]
0000000142041eea  488d0d27fe9b01       lea      rcx, [rip + 0x19bfe27]
0000000142041ef1  e89a6253fe           call     0x140578190
0000000142041ef6  c1e61f               shl      esi, 0x1f
0000000142041ef9  0fbaf71f             btr      edi, 0x1f
0000000142041efd  0bf7                 or       esi, edi
0000000142041eff  89ab28020000         mov      dword ptr [rbx + 0x228], ebp
0000000142041f05  488bac2490000000     mov      rbp, qword ptr [rsp + 0x90]
0000000142041f0d  89b32c020000         mov      dword ptr [rbx + 0x22c], esi
0000000142041f13  4c89b320020000       mov      qword ptr [rbx + 0x220], r14
0000000142041f1a  48638b28020000       movsxd   rcx, dword ptr [rbx + 0x228]
0000000142041f21  0f284500             movaps   xmm0, xmmword ptr [rbp]
0000000142041f25  4803c9               add      rcx, rcx
0000000142041f28  488b8320020000       mov      rax, qword ptr [rbx + 0x220]
0000000142041f2f  660f7f04c8           movdqa   xmmword ptr [rax + rcx*8], xmm0
0000000142041f34  ff8328020000         inc      dword ptr [rbx + 0x228]
0000000142041f3a  8b8b7c020000         mov      ecx, dword ptr [rbx + 0x27c]
0000000142041f40  8bbb78020000         mov      edi, dword ptr [rbx + 0x278]
0000000142041f46  03c9                 add      ecx, ecx
0000000142041f48  d1f9                 sar      ecx, 1
0000000142041f4a  ffc7                 inc      edi
0000000142041f4c  3bf9                 cmp      edi, ecx
0000000142041f4e  0f8eae000000         jle      0x142042002
0000000142041f54  85c9                 test     ecx, ecx
0000000142041f56  740d                 je       0x142041f65
0000000142041f58  8bc1                 mov      eax, ecx
0000000142041f5a  d1f8                 sar      eax, 1
0000000142041f5c  03c8                 add      ecx, eax
0000000142041f5e  3bcf                 cmp      ecx, edi
0000000142041f60  0f4ccf               cmovl    ecx, edi
0000000142041f63  8bf9                 mov      edi, ecx
0000000142041f65  8d14bd00000000       lea      edx, [rdi*4]
0000000142041f6c  41b801000000         mov      r8d, 1
0000000142041f72  488d0d9ffd9b01       lea      rcx, [rip + 0x19bfd9f]
0000000142041f79  e81215beff           call     0x141c23490
0000000142041f7e  33f6                 xor      esi, esi
0000000142041f80  4885c0               test     rax, rax
0000000142041f83  0f45f7               cmovne   esi, edi
0000000142041f86  7404                 je       0x142041f8c
0000000142041f88  33ff                 xor      edi, edi
0000000142041f8a  eb1a                 jmp      0x142041fa6
0000000142041f8c  8bbb7c020000         mov      edi, dword ptr [rbx + 0x27c]
0000000142041f92  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142041f99  8d343f               lea      esi, [rdi + rdi]
0000000142041f9c  c1ef1f               shr      edi, 0x1f
0000000142041f9f  d1fe                 sar      esi, 1
0000000142041fa1  4885c0               test     rax, rax
0000000142041fa4  7474                 je       0x14204201a
0000000142041fa6  8bab78020000         mov      ebp, dword ptr [rbx + 0x278]
0000000142041fac  488bc8               mov      rcx, rax
0000000142041faf  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
0000000142041fb6  3bf5                 cmp      esi, ebp
0000000142041fb8  0f4cee               cmovl    ebp, esi
0000000142041fbb  4c63c5               movsxd   r8, ebp
0000000142041fbe  49c1e002             shl      r8, 2
0000000142041fc2  e8e9c2eb00           call     0x142efe2b0
0000000142041fc7  83bb7c02000000       cmp      dword ptr [rbx + 0x27c], 0
0000000142041fce  4c8bf0               mov      r14, rax
0000000142041fd1  7c13                 jl       0x142041fe6
0000000142041fd3  488b9370020000       mov      rdx, qword ptr [rbx + 0x270]
0000000142041fda  488d0d37fd9b01       lea      rcx, [rip + 0x19bfd37]
0000000142041fe1  e8aa6153fe           call     0x140578190
0000000142041fe6  c1e71f               shl      edi, 0x1f
0000000142041fe9  0fbaf61f             btr      esi, 0x1f
0000000142041fed  0bfe                 or       edi, esi
0000000142041fef  4c89b370020000       mov      qword ptr [rbx + 0x270], r14
0000000142041ff6  89bb7c020000         mov      dword ptr [rbx + 0x27c], edi
0000000142041ffc  89ab78020000         mov      dword ptr [rbx + 0x278], ebp
0000000142042002  48638b78020000       movsxd   rcx, dword ptr [rbx + 0x278]
0000000142042009  488b8370020000       mov      rax, qword ptr [rbx + 0x270]
0000000142042010  44893c88             mov      dword ptr [rax + rcx*4], r15d
0000000142042014  ff8378020000         inc      dword ptr [rbx + 0x278]
000000014204201a  8b8b9c020000         mov      ecx, dword ptr [rbx + 0x29c]
0000000142042020  8bbb98020000         mov      edi, dword ptr [rbx + 0x298]
0000000142042026  03c9                 add      ecx, ecx
0000000142042028  d1f9                 sar      ecx, 1
000000014204202a  ffc7                 inc      edi
000000014204202c  3bf9                 cmp      edi, ecx
000000014204202e  0f8ea5000000         jle      0x1420420d9
0000000142042034  85c9                 test     ecx, ecx
0000000142042036  740d                 je       0x142042045
0000000142042038  8bc1                 mov      eax, ecx
000000014204203a  d1f8                 sar      eax, 1
000000014204203c  03c8                 add      ecx, eax
000000014204203e  3bcf                 cmp      ecx, edi
0000000142042040  0f4ccf               cmovl    ecx, edi
0000000142042043  8bf9                 mov      edi, ecx
0000000142042045  41b801000000         mov      r8d, 1
000000014204204b  488d0dc6fc9b01       lea      rcx, [rip + 0x19bfcc6]
0000000142042052  8bd7                 mov      edx, edi
0000000142042054  e83714beff           call     0x141c23490
0000000142042059  33f6                 xor      esi, esi
000000014204205b  4885c0               test     rax, rax
000000014204205e  0f45f7               cmovne   esi, edi
0000000142042061  7404                 je       0x142042067
0000000142042063  33ff                 xor      edi, edi
0000000142042065  eb1a                 jmp      0x142042081
0000000142042067  8bbb9c020000         mov      edi, dword ptr [rbx + 0x29c]
000000014204206d  488b8390020000       mov      rax, qword ptr [rbx + 0x290]
0000000142042074  8d343f               lea      esi, [rdi + rdi]
0000000142042077  c1ef1f               shr      edi, 0x1f
000000014204207a  d1fe                 sar      esi, 1
000000014204207c  4885c0               test     rax, rax
000000014204207f  7470                 je       0x1420420f1
0000000142042081  8bab98020000         mov      ebp, dword ptr [rbx + 0x298]
0000000142042087  488bc8               mov      rcx, rax
000000014204208a  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
0000000142042091  3bf5                 cmp      esi, ebp
0000000142042093  0f4cee               cmovl    ebp, esi
0000000142042096  4c63c5               movsxd   r8, ebp
0000000142042099  e812c2eb00           call     0x142efe2b0
000000014204209e  83bb9c02000000       cmp      dword ptr [rbx + 0x29c], 0
00000001420420a5  4c8bf0               mov      r14, rax
00000001420420a8  7c13                 jl       0x1420420bd
00000001420420aa  488b9390020000       mov      rdx, qword ptr [rbx + 0x290]
00000001420420b1  488d0d60fc9b01       lea      rcx, [rip + 0x19bfc60]
00000001420420b8  e8d36053fe           call     0x140578190
00000001420420bd  c1e71f               shl      edi, 0x1f
00000001420420c0  0fbaf61f             btr      esi, 0x1f
00000001420420c4  0bfe                 or       edi, esi
00000001420420c6  4c89b390020000       mov      qword ptr [rbx + 0x290], r14
00000001420420cd  89bb9c020000         mov      dword ptr [rbx + 0x29c], edi
00000001420420d3  89ab98020000         mov      dword ptr [rbx + 0x298], ebp
00000001420420d9  48638b98020000       movsxd   rcx, dword ptr [rbx + 0x298]
00000001420420e0  488b8390020000       mov      rax, qword ptr [rbx + 0x290]
00000001420420e7  c6040105             mov      byte ptr [rcx + rax], 5
00000001420420eb  ff8398020000         inc      dword ptr [rbx + 0x298]
00000001420420f1  8b93b0020000         mov      edx, dword ptr [rbx + 0x2b0]
00000001420420f7  488d8ba8020000       lea      rcx, [rbx + 0x2a8]
00000001420420fe  ffc2                 inc      edx
0000000142042100  e81b6051fe           call     0x140558120
0000000142042105  84c0                 test     al, al
0000000142042107  741c                 je       0x142042125
0000000142042109  48638bb0020000       movsxd   rcx, dword ptr [rbx + 0x2b0]
0000000142042110  488b83a8020000       mov      rax, qword ptr [rbx + 0x2a8]
0000000142042117  48c704c800000000     mov      qword ptr [rax + rcx*8], 0
000000014204211f  ff83b0020000         inc      dword ptr [rbx + 0x2b0]
0000000142042125  8b8be4020000         mov      ecx, dword ptr [rbx + 0x2e4]
000000014204212b  8bbbe0020000         mov      edi, dword ptr [rbx + 0x2e0]
0000000142042131  03c9                 add      ecx, ecx
0000000142042133  d1f9                 sar      ecx, 1
0000000142042135  ffc7                 inc      edi
0000000142042137  3bf9                 cmp      edi, ecx
0000000142042139  0f8ea5000000         jle      0x1420421e4
000000014204213f  85c9                 test     ecx, ecx
0000000142042141  740d                 je       0x142042150
0000000142042143  8bc1                 mov      eax, ecx
0000000142042145  d1f8                 sar      eax, 1
0000000142042147  03c8                 add      ecx, eax
0000000142042149  3bcf                 cmp      ecx, edi
000000014204214b  0f4ccf               cmovl    ecx, edi
000000014204214e  8bf9                 mov      edi, ecx
0000000142042150  41b801000000         mov      r8d, 1
0000000142042156  488d0dbbfb9b01       lea      rcx, [rip + 0x19bfbbb]
000000014204215d  8bd7                 mov      edx, edi
000000014204215f  e82c13beff           call     0x141c23490
0000000142042164  33f6                 xor      esi, esi
0000000142042166  4885c0               test     rax, rax
0000000142042169  0f45f7               cmovne   esi, edi
000000014204216c  7404                 je       0x142042172
000000014204216e  33ff                 xor      edi, edi
0000000142042170  eb1a                 jmp      0x14204218c
0000000142042172  8bbbe4020000         mov      edi, dword ptr [rbx + 0x2e4]
0000000142042178  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
000000014204217f  8d343f               lea      esi, [rdi + rdi]
0000000142042182  c1ef1f               shr      edi, 0x1f
0000000142042185  d1fe                 sar      esi, 1
0000000142042187  4885c0               test     rax, rax
000000014204218a  7470                 je       0x1420421fc
000000014204218c  8babe0020000         mov      ebp, dword ptr [rbx + 0x2e0]
0000000142042192  488bc8               mov      rcx, rax
0000000142042195  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
000000014204219c  3bf5                 cmp      esi, ebp
000000014204219e  0f4cee               cmovl    ebp, esi
00000001420421a1  4c63c5               movsxd   r8, ebp
00000001420421a4  e807c1eb00           call     0x142efe2b0
00000001420421a9  83bbe402000000       cmp      dword ptr [rbx + 0x2e4], 0
00000001420421b0  4c8bf0               mov      r14, rax
00000001420421b3  7c13                 jl       0x1420421c8
00000001420421b5  488b93d8020000       mov      rdx, qword ptr [rbx + 0x2d8]
00000001420421bc  488d0d55fb9b01       lea      rcx, [rip + 0x19bfb55]
00000001420421c3  e8c85f53fe           call     0x140578190
00000001420421c8  c1e71f               shl      edi, 0x1f
00000001420421cb  0fbaf61f             btr      esi, 0x1f
00000001420421cf  0bfe                 or       edi, esi
00000001420421d1  4c89b3d8020000       mov      qword ptr [rbx + 0x2d8], r14
00000001420421d8  89bbe4020000         mov      dword ptr [rbx + 0x2e4], edi
00000001420421de  89abe0020000         mov      dword ptr [rbx + 0x2e0], ebp
00000001420421e4  48638be0020000       movsxd   rcx, dword ptr [rbx + 0x2e0]
00000001420421eb  488b83d8020000       mov      rax, qword ptr [rbx + 0x2d8]
00000001420421f2  c6040100             mov      byte ptr [rcx + rax], 0
00000001420421f6  ff83e0020000         inc      dword ptr [rbx + 0x2e0]
00000001420421fc  4c8bb42498000000     mov      r14, qword ptr [rsp + 0x98]
0000000142042204  488bac2490000000     mov      rbp, qword ptr [rsp + 0x90]
000000014204220c  4c8d9310030000       lea      r10, [rbx + 0x310]
0000000142042213  4d85d2               test     r10, r10
0000000142042216  0f84ab000000         je       0x1420422c7
000000014204221c  418bff               mov      edi, r15d
000000014204221f  83e70f               and      edi, 0xf
0000000142042222  0f1f4000             nop      dword ptr [rax]
0000000142042226  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142042230  420fb6941780020000   movzx    edx, byte ptr [rdi + r10 + 0x280]
0000000142042239  4533c9               xor      r9d, r9d
000000014204223c  4533db               xor      r11d, r11d
000000014204223f  84d2                 test     dl, dl
0000000142042241  7474                 je       0x1420422b7
0000000142042243  488d34fd00000000     lea      rsi, [rdi*8]
000000014204224b  4d8d04b2             lea      r8, [r10 + rsi*4]
000000014204224f  90                   nop      
0000000142042250  0fb6c2               movzx    eax, dl
0000000142042253  453938               cmp      dword ptr [r8], r15d
0000000142042256  754a                 jne      0x1420422a2
0000000142042258  0fb6ca               movzx    ecx, dl
000000014204225b  8d41ff               lea      eax, [rcx - 1]
000000014204225e  443bc8               cmp      r9d, eax
0000000142042261  7d2e                 jge      0x142042291
0000000142042263  488d040e             lea      rax, [rsi + rcx]
0000000142042267  418b4482fc           mov      eax, dword ptr [r10 + rax*4 - 4]
000000014204226c  418900               mov      dword ptr [r8], eax
000000014204226f  488d04fd00020000     lea      rax, [rdi*8 + 0x200]
0000000142042277  420fb6941780020000   movzx    edx, byte ptr [rdi + r10 + 0x280]
0000000142042280  498d0c03             lea      rcx, [r11 + rax]
0000000142042284  4803d0               add      rdx, rax
0000000142042287  420fb64412ff         movzx    eax, byte ptr [rdx + r10 - 1]
000000014204228d  42880411             mov      byte ptr [rcx + r10], al
0000000142042291  42fe8c1780020000     dec      byte ptr [rdi + r10 + 0x280]
0000000142042299  420fb6841780020000   movzx    eax, byte ptr [rdi + r10 + 0x280]
00000001420422a2  41ffc1               inc      r9d
00000001420422a5  0fb6c8               movzx    ecx, al
00000001420422a8  49ffc3               inc      r11
00000001420422ab  4983c004             add      r8, 4
00000001420422af  0fb6d0               movzx    edx, al
00000001420422b2  443bc9               cmp      r9d, ecx
00000001420422b5  7c99                 jl       0x142042250
00000001420422b7  4d8b9290020000       mov      r10, qword ptr [r10 + 0x290]
00000001420422be  4d85d2               test     r10, r10
00000001420422c1  0f8569ffffff         jne      0x142042230
00000001420422c7  410fb685b0000000     movzx    eax, byte ptr [r13 + 0xb0]
00000001420422cf  443be0               cmp      r12d, eax
00000001420422d2  7354                 jae      0x142042328
00000001420422d4  fec8                 dec      al
00000001420422d6  0fb6c8               movzx    ecx, al
00000001420422d9  41888db0000000       mov      byte ptr [r13 + 0xb0], cl
00000001420422e0  443be1               cmp      r12d, ecx
00000001420422e3  0f8490000000         je       0x142042379
00000001420422e9  8bc1                 mov      eax, ecx
00000001420422eb  4803c0               add      rax, rax
00000001420422ee  410f1044c500         movups   xmm0, xmmword ptr [r13 + rax*8]
00000001420422f4  0f114500             movups   xmmword ptr [rbp], xmm0
00000001420422f8  410fb685b0000000     movzx    eax, byte ptr [r13 + 0xb0]
0000000142042300  418b8c8580000000     mov      ecx, dword ptr [r13 + rax*4 + 0x80]
0000000142042308  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000142042310  8908                 mov      dword ptr [rax], ecx
0000000142042312  410fb685b0000000     movzx    eax, byte ptr [r13 + 0xb0]
000000014204231a  420fb68c28a0000000   movzx    ecx, byte ptr [rax + r13 + 0xa0]
0000000142042323  41880e               mov      byte ptr [r14], cl
0000000142042326  eb51                 jmp      0x142042379
0000000142042328  410fb685b1000000     movzx    eax, byte ptr [r13 + 0xb1]
0000000142042330  443be0               cmp      r12d, eax
0000000142042333  7244                 jb       0x142042379
0000000142042335  743b                 je       0x142042372
0000000142042337  4803c0               add      rax, rax
000000014204233a  410f1044c500         movups   xmm0, xmmword ptr [r13 + rax*8]
0000000142042340  0f114500             movups   xmmword ptr [rbp], xmm0
0000000142042344  410fb685b1000000     movzx    eax, byte ptr [r13 + 0xb1]
000000014204234c  418b8c8580000000     mov      ecx, dword ptr [r13 + rax*4 + 0x80]
0000000142042354  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
000000014204235c  8908                 mov      dword ptr [rax], ecx
000000014204235e  410fb685b1000000     movzx    eax, byte ptr [r13 + 0xb1]
0000000142042366  420fb68c28a0000000   movzx    ecx, byte ptr [rax + r13 + 0xa0]
000000014204236f  41880e               mov      byte ptr [r14], cl
0000000142042372  41fe85b1000000       inc      byte ptr [r13 + 0xb1]
0000000142042379  4c8bbc2488000000     mov      r15, qword ptr [rsp + 0x88]
0000000142042381  4883c510             add      rbp, 0x10
0000000142042385  4983c704             add      r15, 4
0000000142042389  4889ac2490000000     mov      qword ptr [rsp + 0x90], rbp
0000000142042391  49ffc6               inc      r14
0000000142042394  4c89bc2488000000     mov      qword ptr [rsp + 0x88], r15
000000014204239c  41ffc4               inc      r12d
000000014204239f  4c89b42498000000     mov      qword ptr [rsp + 0x98], r14
00000001420423a7  4183fc08             cmp      r12d, 8
00000001420423ab  0f822ffaffff         jb       0x142041de0
00000001420423b1  8b8c2480000000       mov      ecx, dword ptr [rsp + 0x80]
00000001420423b8  488b542420           mov      rdx, qword ptr [rsp + 0x20]
00000001420423bd  ffc1                 inc      ecx
00000001420423bf  4883c208             add      rdx, 8
00000001420423c3  898c2480000000       mov      dword ptr [rsp + 0x80], ecx
00000001420423ca  4889542420           mov      qword ptr [rsp + 0x20], rdx
00000001420423cf  3b8bf8020000         cmp      ecx, dword ptr [rbx + 0x2f8]
00000001420423d5  0f8ca5f9ffff         jl       0x142041d80
00000001420423db  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
00000001420423e0  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
00000001420423e5  4c8b6c2448           mov      r13, qword ptr [rsp + 0x48]
00000001420423ea  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
00000001420423ef  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
00000001420423f4  488b4318             mov      rax, qword ptr [rbx + 0x18]
00000001420423f8  488b98a8020000       mov      rbx, qword ptr [rax + 0x2a8]
00000001420423ff  4885db               test     rbx, rbx
0000000142042402  7443                 je       0x142042447
0000000142042404  48bfee0bfad39bd6b73c movabs   rdi, 0x3cb7d69bd3fa0bee
000000014204240e  48be1dbe86fb3331be74 movabs   rsi, 0x74be3133fb86be1d
0000000142042418  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142042420  488b8b60020000       mov      rcx, qword ptr [rbx + 0x260]
0000000142042427  482bcf               sub      rcx, rdi
000000014204242a  4833ce               xor      rcx, rsi
000000014204242d  48c1c905             ror      rcx, 5
0000000142042431  4885c9               test     rcx, rcx
0000000142042434  7405                 je       0x14204243b
0000000142042436  e8e5f8ffff           call     0x142041d20
000000014204243b  488b9ba0020000       mov      rbx, qword ptr [rbx + 0x2a0]
0000000142042442  4885db               test     rbx, rbx
0000000142042445  75d9                 jne      0x142042420
0000000142042447  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
000000014204244c  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142042451  4883c470             add      rsp, 0x70
0000000142042455  5b                   pop      rbx
0000000142042456  c3                   ret      
