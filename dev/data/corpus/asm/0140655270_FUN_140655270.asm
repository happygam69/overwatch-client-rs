; 0x140655270..0x140655731 linear .pdata disassembly
0000000140655270  4053                 push     rbx
0000000140655272  55                   push     rbp
0000000140655273  56                   push     rsi
0000000140655274  57                   push     rdi
0000000140655275  4154                 push     r12
0000000140655277  4155                 push     r13
0000000140655279  4156                 push     r14
000000014065527b  4157                 push     r15
000000014065527d  4883ec68             sub      rsp, 0x68
0000000140655281  488bd9               mov      rbx, rcx
0000000140655284  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000140655289  488b4908             mov      rcx, qword ptr [rcx + 8]
000000014065528d  48bf1e6d2e7b32952b62 movabs   rdi, 0x622b95327b2e6d1e
0000000140655297  4803cf               add      rcx, rdi
000000014065529a  48be8144e4d078acc0d6 movabs   rsi, 0xd6c0ac78d0e44481
00000001406552a4  4833ce               xor      rcx, rsi
00000001406552a7  e84459efff           call     0x14054abf0
00000001406552ac  488d4850             lea      rcx, [rax + 0x50]
00000001406552b0  e81b075900           call     0x140be59d0
00000001406552b5  488b5308             mov      rdx, qword ptr [rbx + 8]
00000001406552b9  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406552be  4803d7               add      rdx, rdi
00000001406552c1  0f57f6               xorps    xmm6, xmm6
00000001406552c4  4833d6               xor      rdx, rsi
00000001406552c7  f30f5af0             cvtss2sd xmm6, xmm0
00000001406552cb  e890d8ffff           call     0x140652b60
00000001406552d0  4c8b6c2438           mov      r13, qword ptr [rsp + 0x38]
00000001406552d5  4533ff               xor      r15d, r15d
00000001406552d8  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
00000001406552dd  458bf7               mov      r14d, r15d
00000001406552e0  48bfa9ff70a0157139ba movabs   rdi, 0xba397115a070ffa9
00000001406552ea  48bd891a91c7a9aa9440 movabs   rbp, 0x4094aaa9c7911a89
00000001406552f4  49b838dd47fa90a91911 movabs   r8, 0x1119a990fa47dd38
00000001406552fe  45397d08             cmp      dword ptr [r13 + 8], r15d
0000000140655302  751d                 jne      0x140655321
0000000140655304  45397c2408           cmp      dword ptr [r12 + 8], r15d
0000000140655309  0f840c040000         je       0x14065571b
000000014065530f  498b0424             mov      rax, qword ptr [r12]
0000000140655313  41be01000000         mov      r14d, 1
0000000140655319  488b18               mov      rbx, qword ptr [rax]
000000014065531c  e9f1000000           jmp      0x140655412
0000000140655321  498b4500             mov      rax, qword ptr [r13]
0000000140655325  41bf01000000         mov      r15d, 1
000000014065532b  488b10               mov      rdx, qword ptr [rax]
000000014065532e  4833d7               xor      rdx, rdi
0000000140655331  4803d5               add      rdx, rbp
0000000140655334  7721                 ja       0x140655357
0000000140655336  c0f900               sar      cl, 0
0000000140655339  7630                 jbe      0x14065536b
000000014065533b  6a13                 push     0x13
000000014065533d  c7c29690eb2d         mov      edx, 0x2deb9096
0000000140655343  0f81368b0000         jno      0x14065de7f
0000000140655349  54                   push     rsp
000000014065534a  57                   push     rdi
000000014065534b  0f85a7860000         jne      0x14065d9f8
0000000140655351  80e852               sub      al, 0x52
0000000140655354  f6d8                 neg      al
0000000140655356  e8eb170000           call     0x140656b46
000000014065535b  0f8e031d0100         jle      0x140667064
0000000140655361  77cb                 ja       0x14065532e
0000000140655363  80eefe               sub      dh, 0xfe
0000000140655366  c6c2a7               mov      dl, 0xa7
0000000140655369  0f8376d30000         jae      0x1406626e5
000000014065536f  c80fb605             enter    -0x49f1, 5
0000000140655373  54                   push     rsp
0000000140655374  331f                 xor      ebx, dword ptr [rdi]
0000000140655376  03488b               add      ecx, dword ptr [rax - 0x75]
0000000140655379  ca48c1               retf     0xc148
000000014065537c  e138                 loope    0x1406553b6
000000014065537e  48c1ea08             shr      rdx, 8
0000000140655382  480bca               or       rcx, rdx
0000000140655385  4903c8               add      rcx, r8
0000000140655388  4833c8               xor      rcx, rax
000000014065538b  48898c24b0000000     mov      qword ptr [rsp + 0xb0], rcx
0000000140655393  488d8c24b0000000     lea      rcx, [rsp + 0xb0]
000000014065539b  e810e1eeff           call     0x1405434b0
00000001406553a0  488b8424b0000000     mov      rax, qword ptr [rsp + 0xb0]
00000001406553a8  488bd8               mov      rbx, rax
00000001406553ab  48c1e021             shl      rax, 0x21
00000001406553af  48c1eb1f             shr      rbx, 0x1f
00000001406553b3  480bd8               or       rbx, rax
00000001406553b6  66660f1f840000000000 nop      word ptr [rax + rax]
00000001406553c0  80f700               xor      bh, 0
00000001406553c3  7314                 jae      0x1406553d9
00000001406553c5  f6db                 neg      bl
00000001406553c7  7d6f                 jge      0x140655438
00000001406553c9  7533                 jne      0x1406553fe
00000001406553cb  f6db                 neg      bl
00000001406553cd  57                   push     rdi
00000001406553ce  53                   push     rbx
00000001406553cf  81e8c4a3e8c2         sub      eax, 0xc2e8a3c4
00000001406553d5  81e850d67329         sub      eax, 0x2973d650
00000001406553db  c7c17fbfae73         mov      ecx, 0x73aebf7f
00000001406553e1  0f31                 rdtsc    
00000001406553e3  83c61f               add      esi, 0x1f
00000001406553e6  81e8041179f0         sub      eax, 0xf0791104
00000001406553ec  81eaa5a076af         sub      edx, 0xaf76a0a5
00000001406553f2  e809420000           call     0x140659600
00000001406553f7  57                   push     rdi
00000001406553f8  7748                 ja       0x140655442
00000001406553fa  e80e190100           call     0x140666d0d
00000001406553ff  6b8b8bbc77488b       imul     ecx, dword ptr [rbx + 0x4877bc8b], -0x75
0000000140655406  058d415203           add      eax, 0x352418d
000000014065540b  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
0000000140655412  4885db               test     rbx, rbx
0000000140655415  0f8400030000         je       0x14065571b
000000014065541b  0f1f440000           nop      dword ptr [rax + rax]
0000000140655420  488bcb               mov      rcx, rbx
0000000140655423  e8380f1300           call     0x140786360
0000000140655428  488bf0               mov      rsi, rax
000000014065542b  4885c0               test     rax, rax
000000014065542e  0f84b8010000         je       0x1406555ec
0000000140655434  4c8d8c24b0000000     lea      r9, [rsp + 0xb0]
000000014065543c  4c8d8424b8000000     lea      r8, [rsp + 0xb8]
0000000140655444  488d542430           lea      rdx, [rsp + 0x30]
0000000140655449  488d8c24c8000000     lea      rcx, [rsp + 0xc8]
0000000140655451  e82a5f6200           call     0x140c7b380
0000000140655456  448b8424b0000000     mov      r8d, dword ptr [rsp + 0xb0]
000000014065545e  8b8c24b8000000       mov      ecx, dword ptr [rsp + 0xb8]
0000000140655465  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
000000014065546d  488bea               mov      rbp, rdx
0000000140655470  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000140655475  4823ac24c8000000     and      rbp, qword ptr [rsp + 0xc8]
000000014065547d  488bc2               mov      rax, rdx
0000000140655480  48d1e8               shr      rax, 1
0000000140655483  48d3ed               shr      rbp, cl
0000000140655486  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140655490  4823c1               and      rax, rcx
0000000140655493  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014065549d  482bd0               sub      rdx, rax
00000001406554a0  488bc2               mov      rax, rdx
00000001406554a3  4823d1               and      rdx, rcx
00000001406554a6  48c1e802             shr      rax, 2
00000001406554aa  4823c1               and      rax, rcx
00000001406554ad  4803c2               add      rax, rdx
00000001406554b0  488bc8               mov      rcx, rax
00000001406554b3  48c1e904             shr      rcx, 4
00000001406554b7  4803c8               add      rcx, rax
00000001406554ba  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
00000001406554c4  4823c8               and      rcx, rax
00000001406554c7  48b80101010101010101 movabs   rax, 0x101010101010101
00000001406554d1  480fafc8             imul     rcx, rax
00000001406554d5  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
00000001406554de  48c1e938             shr      rcx, 0x38
00000001406554e2  4803c8               add      rcx, rax
00000001406554e5  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
00000001406554ec  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001406554f0  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001406554fa  48c1ca38             ror      rdx, 0x38
00000001406554fe  488d8c24c0000000     lea      rcx, [rsp + 0xc0]
0000000140655506  4803d0               add      rdx, rax
0000000140655509  488b0588405203       mov      rax, qword ptr [rip + 0x3524088]
0000000140655510  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140655517  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140655521  4833d0               xor      rdx, rax
0000000140655524  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014065552e  482bd0               sub      rdx, rax
0000000140655531  0fb605bb2b1f03       movzx    eax, byte ptr [rip + 0x31f2bbb]
0000000140655538  4833d0               xor      rdx, rax
000000014065553b  48899424c0000000     mov      qword ptr [rsp + 0xc0], rdx
0000000140655543  e8f8deeeff           call     0x140543440
0000000140655548  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140655550  80f100               xor      cl, 0
0000000140655553  c0eb00               shr      bl, 0
0000000140655556  7115                 jno      0x14065556d
0000000140655558  90                   nop      
0000000140655559  90                   nop      
000000014065555a  e8b9ea0000           call     0x140664018
000000014065555f  80c2b0               add      dl, 0xb0
0000000140655562  80c63e               add      dh, 0x3e
0000000140655565  c7c298ed170b         mov      edx, 0xb17ed98
000000014065556b  0f8171140100         jno      0x1406669e2
0000000140655571  0f84423a0000         je       0x140658fb9
0000000140655577  c6c30f               mov      bl, 0xf
000000014065557a  80ed43               sub      ch, 0x43
000000014065557d  7c21                 jl       0x1406555a0
000000014065557f  80c501               add      ch, 1
0000000140655582  e871060100           call     0x140665bf8
0000000140655587  6982e735488b8424c000 imul     eax, dword ptr [rdx - 0x74b7ca19], 0xc02484
0000000140655591  0000                 add      byte ptr [rax], al
0000000140655593  f7dd                 neg      ebp
0000000140655595  488bf8               mov      rdi, rax
0000000140655598  48c1e815             shr      rax, 0x15
000000014065559c  48c1e72b             shl      rdi, 0x2b
00000001406555a0  480bf8               or       rdi, rax
00000001406555a3  4863c5               movsxd   rax, ebp
00000001406555a6  4823f8               and      rdi, rax
00000001406555a9  742d                 je       0x1406555d8
00000001406555ab  488d4f20             lea      rcx, [rdi + 0x20]
00000001406555af  4533c0               xor      r8d, r8d
00000001406555b2  488bd6               mov      rdx, rsi
00000001406555b5  e8b6fc3700           call     0x1409d5270
00000001406555ba  488b07               mov      rax, qword ptr [rdi]
00000001406555bd  4c8d8370090000       lea      r8, [rbx + 0x970]
00000001406555c4  4533c9               xor      r9d, r9d
00000001406555c7  c744242001000000     mov      dword ptr [rsp + 0x20], 1
00000001406555cf  0f28ce               movaps   xmm1, xmm6
00000001406555d2  488bcf               mov      rcx, rdi
00000001406555d5  ff5040               call     qword ptr [rax + 0x40]
00000001406555d8  48bd891a91c7a9aa9440 movabs   rbp, 0x4094aaa9c7911a89
00000001406555e2  48bfa9ff70a0157139ba movabs   rdi, 0xba397115a070ffa9
00000001406555ec  453b7d08             cmp      r15d, dword ptr [r13 + 8]
00000001406555f0  7522                 jne      0x140655614
00000001406555f2  453b742408           cmp      r14d, dword ptr [r12 + 8]
00000001406555f7  0f841e010000         je       0x14065571b
00000001406555fd  4963c6               movsxd   rax, r14d
0000000140655600  488bc8               mov      rcx, rax
0000000140655603  448d7001             lea      r14d, [rax + 1]
0000000140655607  498b0424             mov      rax, qword ptr [r12]
000000014065560b  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
000000014065560f  e9fe000000           jmp      0x140655712
0000000140655614  4963c7               movsxd   rax, r15d
0000000140655617  488bc8               mov      rcx, rax
000000014065561a  448d7801             lea      r15d, [rax + 1]
000000014065561e  498b4500             mov      rax, qword ptr [r13]
0000000140655622  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140655626  4833d7               xor      rdx, rdi
0000000140655629  4803d5               add      rdx, rbp
000000014065562c  0f1f4000             nop      dword ptr [rax]
0000000140655630  f9                   stc      
0000000140655631  7239                 jb       0x14065566c
0000000140655633  83c30a               add      ebx, 0xa
0000000140655636  81e8b4e5e9af         sub      eax, 0xafe9e5b4
000000014065563c  81c1574af56b         add      ecx, 0x6bf54a57
0000000140655642  c6c14f               mov      cl, 0x4f
0000000140655645  80ebe3               sub      bl, 0xe3
0000000140655648  83c7be               add      edi, -0x42
000000014065564b  0f8d6d3c0100         jge      0x1406692be
0000000140655651  80e8a2               sub      al, 0xa2
0000000140655654  f6d8                 neg      al
0000000140655656  e88f560000           call     0x14065acea
000000014065565b  80c703               add      bh, 3
000000014065565e  c6c0b6               mov      al, 0xb6
0000000140655661  80ef56               sub      bh, 0x56
0000000140655664  80ef6d               sub      bh, 0x6d
0000000140655667  809f7862b1488b       sbb      byte ptr [rdi + 0x48b16278], 0x8b
000000014065566e  ca48b8               retf     0xb848
0000000140655671  38dd                 cmp      ch, bl
0000000140655673  47fa                 cli      
0000000140655675  90                   nop      
0000000140655676  a9191148c1           test     eax, 0xc1481119
000000014065567b  e138                 loope    0x1406556b5
000000014065567d  48c1ea08             shr      rdx, 8
0000000140655681  480bca               or       rcx, rdx
0000000140655684  4803c8               add      rcx, rax
0000000140655687  0fb6053d301f03       movzx    eax, byte ptr [rip + 0x31f303d]
000000014065568e  4833c8               xor      rcx, rax
0000000140655691  48898c24c0000000     mov      qword ptr [rsp + 0xc0], rcx
0000000140655699  488d8c24c0000000     lea      rcx, [rsp + 0xc0]
00000001406556a1  e80adeeeff           call     0x1405434b0
00000001406556a6  488b8424c0000000     mov      rax, qword ptr [rsp + 0xc0]
00000001406556ae  488bd8               mov      rbx, rax
00000001406556b1  48c1e021             shl      rax, 0x21
00000001406556b5  48c1eb1f             shr      rbx, 0x1f
00000001406556b9  480bd8               or       rbx, rax
00000001406556bc  0f1f4000             nop      dword ptr [rax]
00000001406556c0  7614                 jbe      0x1406556d6
00000001406556c2  8adb                 mov      bl, bl
00000001406556c4  7713                 ja       0x1406556d9
00000001406556c6  90                   nop      
00000001406556c7  90                   nop      
00000001406556c8  6690                 nop      
00000001406556ca  83c58f               add      ebp, -0x71
00000001406556cd  f6d8                 neg      al
00000001406556cf  80e8ce               sub      al, 0xce
00000001406556d2  81c6db68762c         add      esi, 0x2c7668db
00000001406556d8  68907728fe           push     -0x1d78870
00000001406556dd  c6c2c7               mov      dl, 0xc7
00000001406556e0  58                   pop      rax
00000001406556e1  0f31                 rdtsc    
00000001406556e3  83c523               add      ebp, 0x23
00000001406556e6  c7c572153de7         mov      ebp, 0xe73d1572
00000001406556ec  684bcd860c           push     0xc86cd4b
00000001406556f1  81c007ce27fc         add      eax, 0xfc27ce07
00000001406556f7  e835220000           call     0x140657931
00000001406556fc  83acdf398ed99913     sub      dword ptr [rdi + rbx*8 - 0x662671c7], 0x13
0000000140655704  488b058d3e5203       mov      rax, qword ptr [rip + 0x3523e8d]
000000014065570b  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
0000000140655712  4885db               test     rbx, rbx
0000000140655715  0f8505fdffff         jne      0x140655420
000000014065571b  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000140655720  4883c468             add      rsp, 0x68
0000000140655724  415f                 pop      r15
0000000140655726  415e                 pop      r14
0000000140655728  415d                 pop      r13
000000014065572a  415c                 pop      r12
000000014065572c  5f                   pop      rdi
000000014065572d  5e                   pop      rsi
000000014065572e  5d                   pop      rbp
000000014065572f  5b                   pop      rbx
0000000140655730  c3                   ret      
