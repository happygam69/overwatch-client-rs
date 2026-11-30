; 0x142052690..0x14205335a linear .pdata disassembly
0000000142052690  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142052695  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014205269a  55                   push     rbp
000000014205269b  57                   push     rdi
000000014205269c  4154                 push     r12
000000014205269e  4156                 push     r14
00000001420526a0  4157                 push     r15
00000001420526a2  488d6c24e0           lea      rbp, [rsp - 0x20]
00000001420526a7  4881ec20010000       sub      rsp, 0x120
00000001420526ae  488b058b38a701       mov      rax, qword ptr [rip + 0x1a7388b]
00000001420526b5  4833c4               xor      rax, rsp
00000001420526b8  488945d0             mov      qword ptr [rbp - 0x30], rax
00000001420526bc  488b5908             mov      rbx, qword ptr [rcx + 8]
00000001420526c0  4c8d4c2460           lea      r9, [rsp + 0x60]
00000001420526c5  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420526cf  4c8d442464           lea      r8, [rsp + 0x64]
00000001420526d4  4803d8               add      rbx, rax
00000001420526d7  4c8be2               mov      r12, rdx
00000001420526da  48c1cb22             ror      rbx, 0x22
00000001420526de  488d542470           lea      rdx, [rsp + 0x70]
00000001420526e3  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
00000001420526ed  488bf9               mov      rdi, rcx
00000001420526f0  4833d8               xor      rbx, rax
00000001420526f3  488d4c2468           lea      rcx, [rsp + 0x68]
00000001420526f8  48c1cb2b             ror      rbx, 0x2b
00000001420526fc  e87ff8faff           call     0x142001f80
0000000142052701  8b542460             mov      edx, dword ptr [rsp + 0x60]
0000000142052705  49b85555555555555555 movabs   r8, 0x5555555555555555
000000014205270f  8b4c2464             mov      ecx, dword ptr [rsp + 0x64]
0000000142052713  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000142052718  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000142052720  4823f0               and      rsi, rax
0000000142052723  48d3ee               shr      rsi, cl
0000000142052726  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
000000014205272b  4823c8               and      rcx, rax
000000014205272e  488bc1               mov      rax, rcx
0000000142052731  48d1e8               shr      rax, 1
0000000142052734  4923c0               and      rax, r8
0000000142052737  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000142052741  482bc8               sub      rcx, rax
0000000142052744  488bc1               mov      rax, rcx
0000000142052747  4923c8               and      rcx, r8
000000014205274a  48c1e802             shr      rax, 2
000000014205274e  4923c0               and      rax, r8
0000000142052751  4803c1               add      rax, rcx
0000000142052754  488bc8               mov      rcx, rax
0000000142052757  48c1e904             shr      rcx, 4
000000014205275b  4803c8               add      rcx, rax
000000014205275e  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142052768  4823c8               and      rcx, rax
000000014205276b  48b80101010101010101 movabs   rax, 0x101010101010101
0000000142052775  480fafc8             imul     rcx, rax
0000000142052779  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000142052781  48c1e938             shr      rcx, 0x38
0000000142052785  4803c8               add      rcx, rax
0000000142052788  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014205278f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142052793  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014205279d  48c1ca38             ror      rdx, 0x38
00000001420527a1  488d4c2440           lea      rcx, [rsp + 0x40]
00000001420527a6  4803d0               add      rdx, rax
00000001420527a9  488b05e86db201       mov      rax, qword ptr [rip + 0x1b26de8]
00000001420527b0  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001420527b7  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001420527c1  4833d0               xor      rdx, rax
00000001420527c4  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001420527ce  482bd0               sub      rdx, rax
00000001420527d1  0fb6051b597f01       movzx    eax, byte ptr [rip + 0x17f591b]
00000001420527d8  4833d0               xor      rdx, rax
00000001420527db  4889542440           mov      qword ptr [rsp + 0x40], rdx
00000001420527e0  e85b0c4ffe           call     0x140543440
00000001420527e5  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001420527f0  80cd00               or       ch, 0
00000001420527f3  7314                 jae      0x142052809
00000001420527f5  90                   nop      
00000001420527f6  90                   nop      
00000001420527f7  54                   push     rsp
00000001420527f8  5f                   pop      rdi
00000001420527f9  0f31                 rdtsc    
00000001420527fb  0f31                 rdtsc    
00000001420527fd  e88c480000           call     0x14205708e
0000000142052802  80ee68               sub      dh, 0x68
0000000142052805  81ed98f97320         sub      ebp, 0x2073f998
000000014205280b  80ef50               sub      bh, 0x50
000000014205280e  7080                 jo       0x142052790
0000000142052810  0f8ddbdd0000         jge      0x1420605f1
0000000142052816  e82aad0000           call     0x14205d545
000000014205281b  51                   push     rcx
000000014205281c  0f31                 rdtsc    
000000014205281e  f6df                 neg      bh
0000000142052820  83c6b5               add      esi, -0x4b
0000000142052823  0f31                 rdtsc    
0000000142052825  4d83b82e0147488b     cmp      qword ptr [r8 + 0x4847012e], -0x75
000000014205282d  442440               and      al, 0x40
0000000142052830  f7de                 neg      esi
0000000142052832  4c8bf8               mov      r15, rax
0000000142052835  0f29b42410010000     movaps   xmmword ptr [rsp + 0x110], xmm6
000000014205283d  48c1e815             shr      rax, 0x15
0000000142052841  4533f6               xor      r14d, r14d
0000000142052844  49c1e72b             shl      r15, 0x2b
0000000142052848  48ba0000000000200000 movabs   rdx, 0x200000000000
0000000142052852  4c0bf8               or       r15, rax
0000000142052855  0f29bc2400010000     movaps   xmmword ptr [rsp + 0x100], xmm7
000000014205285d  4863c6               movsxd   rax, esi
0000000142052860  4c23f8               and      r15, rax
0000000142052863  440f298424f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm8
000000014205286c  4885ff               test     rdi, rdi
000000014205286f  440f298c24e0000000   movaps   xmmword ptr [rsp + 0xe0], xmm9
0000000142052878  488d4718             lea      rax, [rdi + 0x18]
000000014205287c  498bcf               mov      rcx, r15
000000014205287f  490f44c6             cmove    rax, r14
0000000142052883  49898768020000       mov      qword ptr [r15 + 0x268], rax
000000014205288a  e8419957fe           call     0x1405cc1d0
000000014205288f  48ba0000000000000001 movabs   rdx, 0x100000000000000
0000000142052899  498bcf               mov      rcx, r15
000000014205289c  e8bf7afaff           call     0x141ffa360
00000001420528a1  48ba0000000000000400 movabs   rdx, 0x4000000000000
00000001420528ab  498bcf               mov      rcx, r15
00000001420528ae  e88df5faff           call     0x142001e40
00000001420528b3  410f108ff0000000     movups   xmm1, xmmword ptr [r15 + 0xf0]
00000001420528bb  48ba0000000001000000 movabs   rdx, 0x100000000
00000001420528c5  0f2805a4a42301       movaps   xmm0, xmmword ptr [rip + 0x123a4a4]
00000001420528cc  498bcf               mov      rcx, r15
00000001420528cf  410f1187e0000000     movups   xmmword ptr [r15 + 0xe0], xmm0
00000001420528d7  410f118ff0000000     movups   xmmword ptr [r15 + 0xf0], xmm1
00000001420528df  e8ec9857fe           call     0x1405cc1d0
00000001420528e4  ba08000000           mov      edx, 8
00000001420528e9  498bcf               mov      rcx, r15
00000001420528ec  e8df3ffbff           call     0x1420068d0
00000001420528f1  48ba0000000000020000 movabs   rdx, 0x20000000000
00000001420528fb  498bcf               mov      rcx, r15
00000001420528fe  e8cd9857fe           call     0x1405cc1d0
0000000142052903  48ba0000000000040000 movabs   rdx, 0x40000000000
000000014205290d  498bcf               mov      rcx, r15
0000000142052910  e8bb9857fe           call     0x1405cc1d0
0000000142052915  498b0424             mov      rax, qword ptr [r12]
0000000142052919  b206                 mov      dl, 6
000000014205291b  498bcc               mov      rcx, r12
000000014205291e  ff5010               call     qword ptr [rax + 0x10]
0000000142052921  488b7010             mov      rsi, qword ptr [rax + 0x10]
0000000142052925  4885f6               test     rsi, rsi
0000000142052928  0f84ca090000         je       0x1420532f8
000000014205292e  488b06               mov      rax, qword ptr [rsi]
0000000142052931  488d5580             lea      rdx, [rbp - 0x80]
0000000142052935  498bcf               mov      rcx, r15
0000000142052938  450f57c9             xorps    xmm9, xmm9
000000014205293c  0f1000               movups   xmm0, xmmword ptr [rax]
000000014205293f  0f28f0               movaps   xmm6, xmm0
0000000142052942  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142052947  0f58f0               addps    xmm6, xmm0
000000014205294a  0f28d0               movaps   xmm2, xmm0
000000014205294d  0fc6c041             shufps   xmm0, xmm0, 0x41
0000000142052951  0f28fe               movaps   xmm7, xmm6
0000000142052954  0f28ee               movaps   xmm5, xmm6
0000000142052957  0fc6ee1a             shufps   xmm5, xmm6, 0x1a
000000014205295b  0fc6fea5             shufps   xmm7, xmm6, 0xa5
000000014205295f  0f59f8               mulps    xmm7, xmm0
0000000142052962  0f28c2               movaps   xmm0, xmm2
0000000142052965  0fc6c2fe             shufps   xmm0, xmm2, 0xfe
0000000142052969  0f59e8               mulps    xmm5, xmm0
000000014205296c  0fc6f600             shufps   xmm6, xmm6, 0
0000000142052970  0f28cf               movaps   xmm1, xmm7
0000000142052973  0f570d96809c01       xorps    xmm1, xmmword ptr [rip + 0x19c8096]
000000014205297a  0f28df               movaps   xmm3, xmm7
000000014205297d  0fc6d200             shufps   xmm2, xmm2, 0
0000000142052981  0f28c5               movaps   xmm0, xmm5
0000000142052984  0f59f2               mulps    xmm6, xmm2
0000000142052987  0f570592809c01       xorps    xmm0, xmmword ptr [rip + 0x19c8092]
000000014205298e  0f5cc8               subps    xmm1, xmm0
0000000142052991  0f28c5               movaps   xmm0, xmm5
0000000142052994  0fc6c531             shufps   xmm0, xmm5, 0x31
0000000142052998  0f570591809c01       xorps    xmm0, xmmword ptr [rip + 0x19c8091]
000000014205299f  0fc6de0d             shufps   xmm3, xmm6, 0xd
00000001420529a3  0fc6db18             shufps   xmm3, xmm3, 0x18
00000001420529a7  0f571d72809c01       xorps    xmm3, xmmword ptr [rip + 0x19c8072]
00000001420529ae  0f580d0ba42301       addps    xmm1, xmmword ptr [rip + 0x123a40b]
00000001420529b5  0f5cd8               subps    xmm3, xmm0
00000001420529b8  0fc6ef0e             shufps   xmm5, xmm7, 0xe
00000001420529bc  0f572d4d809c01       xorps    xmm5, xmmword ptr [rip + 0x19c804d]
00000001420529c3  0f28c7               movaps   xmm0, xmm7
00000001420529c6  0fc6c60e             shufps   xmm0, xmm6, 0xe
00000001420529ca  0f57055f809c01       xorps    xmm0, xmmword ptr [rip + 0x19c805f]
00000001420529d1  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
00000001420529d5  0f5cc5               subps    xmm0, xmm5
00000001420529d8  0f581df1a32301       addps    xmm3, xmmword ptr [rip + 0x123a3f1]
00000001420529df  0f5805faa32301       addps    xmm0, xmmword ptr [rip + 0x123a3fa]
00000001420529e6  0f295d90             movaps   xmmword ptr [rbp - 0x70], xmm3
00000001420529ea  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
00000001420529ee  488b06               mov      rax, qword ptr [rsi]
00000001420529f1  f30f104010           movss    xmm0, dword ptr [rax + 0x10]
00000001420529f6  f30f1145b0           movss    dword ptr [rbp - 0x50], xmm0
00000001420529fb  f30f104814           movss    xmm1, dword ptr [rax + 0x14]
0000000142052a00  f30f114db4           movss    dword ptr [rbp - 0x4c], xmm1
0000000142052a05  f30f104018           movss    xmm0, dword ptr [rax + 0x18]
0000000142052a0a  f30f1145b8           movss    dword ptr [rbp - 0x48], xmm0
0000000142052a0f  448975bc             mov      dword ptr [rbp - 0x44], r14d
0000000142052a13  e848e2faff           call     0x142000c60
0000000142052a18  498b0424             mov      rax, qword ptr [r12]
0000000142052a1c  488d55c0             lea      rdx, [rbp - 0x40]
0000000142052a20  498bcc               mov      rcx, r12
0000000142052a23  ff5030               call     qword ptr [rax + 0x30]
0000000142052a26  488bcf               mov      rcx, rdi
0000000142052a29  488bd8               mov      rbx, rax
0000000142052a2c  e8bf090000           call     0x1420533f0
0000000142052a31  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052a35  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142052a38  f3440f1005f726f300   movss    xmm8, dword ptr [rip + 0xf326f7]
0000000142052a41  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000142052a45  488b16               mov      rdx, qword ptr [rsi]
0000000142052a48  8b4a24               mov      ecx, dword ptr [rdx + 0x24]
0000000142052a4b  85c9                 test     ecx, ecx
0000000142052a4d  0f84b6020000         je       0x142052d09
0000000142052a53  83e901               sub      ecx, 1
0000000142052a56  0f8447010000         je       0x142052ba3
0000000142052a5c  83f901               cmp      ecx, 1
0000000142052a5f  7407                 je       0x142052a68
0000000142052a61  32c0                 xor      al, al
0000000142052a63  e9a8080000           jmp      0x142053310
0000000142052a68  f30f108294000000     movss    xmm0, dword ptr [rdx + 0x94]
0000000142052a70  4c8d4a3c             lea      r9, [rdx + 0x3c]
0000000142052a74  f30f108a90000000     movss    xmm1, dword ptr [rdx + 0x90]
0000000142052a7c  4c8d4230             lea      r8, [rdx + 0x30]
0000000142052a80  488bcf               mov      rcx, rdi
0000000142052a83  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000142052a89  e8b2aeffff           call     0x14204d940
0000000142052a8e  488b06               mov      rax, qword ptr [rsi]
0000000142052a91  f30f103d9ffb3301     movss    xmm7, dword ptr [rip + 0x133fb9f]
0000000142052a99  448975cc             mov      dword ptr [rbp - 0x34], r14d
0000000142052a9d  f30f10405c           movss    xmm0, dword ptr [rax + 0x5c]
0000000142052aa2  f30f104860           movss    xmm1, dword ptr [rax + 0x60]
0000000142052aa7  f30f109894000000     movss    xmm3, dword ptr [rax + 0x94]
0000000142052aaf  0f2fdf               comiss   xmm3, xmm7
0000000142052ab2  f30f1145c0           movss    dword ptr [rbp - 0x40], xmm0
0000000142052ab7  f30f104064           movss    xmm0, dword ptr [rax + 0x64]
0000000142052abc  f30f114dc4           movss    dword ptr [rbp - 0x3c], xmm1
0000000142052ac1  f30f108890000000     movss    xmm1, dword ptr [rax + 0x90]
0000000142052ac9  f30f1145c8           movss    dword ptr [rbp - 0x38], xmm0
0000000142052ace  7604                 jbe      0x142052ad4
0000000142052ad0  f30f58cb             addss    xmm1, xmm3
0000000142052ad4  f30f106878           movss    xmm5, dword ptr [rax + 0x78]
0000000142052ad9  f30f10707c           movss    xmm6, dword ptr [rax + 0x7c]
0000000142052ade  0f28c5               movaps   xmm0, xmm5
0000000142052ae1  f30f10a080000000     movss    xmm4, dword ptr [rax + 0x80]
0000000142052ae9  0f28d6               movaps   xmm2, xmm6
0000000142052aec  f30f59d6             mulss    xmm2, xmm6
0000000142052af0  0fc6c900             shufps   xmm1, xmm1, 0
0000000142052af4  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142052af9  0f28cc               movaps   xmm1, xmm4
0000000142052afc  f30f59c5             mulss    xmm0, xmm5
0000000142052b00  f30f59cc             mulss    xmm1, xmm4
0000000142052b04  f30f58d0             addss    xmm2, xmm0
0000000142052b08  f30f58d1             addss    xmm2, xmm1
0000000142052b0c  0f5415dd7ff200       andps    xmm2, xmmword ptr [rip + 0xf27fdd]
0000000142052b13  0f2f1566ecf200       comiss   xmm2, dword ptr [rip + 0xf2ec66]
0000000142052b1a  7631                 jbe      0x142052b4d
0000000142052b1c  0f2fdf               comiss   xmm3, xmm7
0000000142052b1f  762c                 jbe      0x142052b4d
0000000142052b21  0f104068             movups   xmm0, xmmword ptr [rax + 0x68]
0000000142052b25  b301                 mov      bl, 1
0000000142052b27  448974244c           mov      dword ptr [rsp + 0x4c], r14d
0000000142052b2c  f30f116c2440         movss    dword ptr [rsp + 0x40], xmm5
0000000142052b32  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142052b37  f30f108098000000     movss    xmm0, dword ptr [rax + 0x98]
0000000142052b3f  f30f11742444         movss    dword ptr [rsp + 0x44], xmm6
0000000142052b45  f30f11642448         movss    dword ptr [rsp + 0x48], xmm4
0000000142052b4b  eb13                 jmp      0x142052b60
0000000142052b4d  0f2805ec7e9c01       movaps   xmm0, xmmword ptr [rip + 0x19c7eec]
0000000142052b54  32db                 xor      bl, bl
0000000142052b56  660f7f442450         movdqa   xmmword ptr [rsp + 0x50], xmm0
0000000142052b5c  410f28c0             movaps   xmm0, xmm8
0000000142052b60  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000142052b65  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000142052b6b  4c8d442450           lea      r8, [rsp + 0x50]
0000000142052b70  488bcf               mov      rcx, rdi
0000000142052b73  488d55c0             lea      rdx, [rbp - 0x40]
0000000142052b77  e884c4ffff           call     0x14204f000
0000000142052b7c  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052b80  38989c000000         cmp      byte ptr [rax + 0x9c], bl
0000000142052b86  0f8486020000         je       0x142052e12
0000000142052b8c  488bcf               mov      rcx, rdi
0000000142052b8f  e85c080000           call     0x1420533f0
0000000142052b94  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052b98  88989c000000         mov      byte ptr [rax + 0x9c], bl
0000000142052b9e  e96f020000           jmp      0x142052e12
0000000142052ba3  f30f108298000000     movss    xmm0, dword ptr [rdx + 0x98]
0000000142052bab  488d4a30             lea      rcx, [rdx + 0x30]
0000000142052baf  f30f109a9c000000     movss    xmm3, dword ptr [rdx + 0x9c]
0000000142052bb7  488d423c             lea      rax, [rdx + 0x3c]
0000000142052bbb  f30f109294000000     movss    xmm2, dword ptr [rdx + 0x94]
0000000142052bc3  f30f108a90000000     movss    xmm1, dword ptr [rdx + 0x90]
0000000142052bcb  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142052bd0  48894c2428           mov      qword ptr [rsp + 0x28], rcx
0000000142052bd5  488bcf               mov      rcx, rdi
0000000142052bd8  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000142052bde  e8dda8ffff           call     0x14204d4c0
0000000142052be3  488b06               mov      rax, qword ptr [rsi]
0000000142052be6  4c8d4dc0             lea      r9, [rbp - 0x40]
0000000142052bea  4c8d442450           lea      r8, [rsp + 0x50]
0000000142052bef  448974244c           mov      dword ptr [rsp + 0x4c], r14d
0000000142052bf4  488d542440           lea      rdx, [rsp + 0x40]
0000000142052bf9  448975cc             mov      dword ptr [rbp - 0x34], r14d
0000000142052bfd  488bcf               mov      rcx, rdi
0000000142052c00  f30f10405c           movss    xmm0, dword ptr [rax + 0x5c]
0000000142052c05  f30f104860           movss    xmm1, dword ptr [rax + 0x60]
0000000142052c0a  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000142052c10  f30f104064           movss    xmm0, dword ptr [rax + 0x64]
0000000142052c15  f30f11442448         movss    dword ptr [rsp + 0x48], xmm0
0000000142052c1b  0f104068             movups   xmm0, xmmword ptr [rax + 0x68]
0000000142052c1f  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000142052c25  f30f10487c           movss    xmm1, dword ptr [rax + 0x7c]
0000000142052c2a  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142052c2f  f30f104078           movss    xmm0, dword ptr [rax + 0x78]
0000000142052c34  f30f1145c0           movss    dword ptr [rbp - 0x40], xmm0
0000000142052c39  f30f108080000000     movss    xmm0, dword ptr [rax + 0x80]
0000000142052c41  f30f114dc4           movss    dword ptr [rbp - 0x3c], xmm1
0000000142052c46  f30f1088a0000000     movss    xmm1, dword ptr [rax + 0xa0]
0000000142052c4e  f30f1145c8           movss    dword ptr [rbp - 0x38], xmm0
0000000142052c53  f30f114c2420         movss    dword ptr [rsp + 0x20], xmm1
0000000142052c59  e8a2c3ffff           call     0x14204f000
0000000142052c5e  488b06               mov      rax, qword ptr [rsi]
0000000142052c61  488bcf               mov      rcx, rdi
0000000142052c64  488b98a8000000       mov      rbx, qword ptr [rax + 0xa8]
0000000142052c6b  e880070000           call     0x1420533f0
0000000142052c70  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052c74  41bc00800000         mov      r12d, 0x8000
0000000142052c7a  48895870             mov      qword ptr [rax + 0x70], rbx
0000000142052c7e  4c397078             cmp      qword ptr [rax + 0x78], r14
0000000142052c82  7508                 jne      0x142052c8c
0000000142052c84  418bce               mov      ecx, r14d
0000000142052c87  4885db               test     rbx, rbx
0000000142052c8a  7403                 je       0x142052c8f
0000000142052c8c  418bcc               mov      ecx, r12d
0000000142052c8f  81a0c8000000ff7fffff and      dword ptr [rax + 0xc8], 0xffff7fff
0000000142052c99  0988c8000000         or       dword ptr [rax + 0xc8], ecx
0000000142052c9f  488bcf               mov      rcx, rdi
0000000142052ca2  488b06               mov      rax, qword ptr [rsi]
0000000142052ca5  488b98b0000000       mov      rbx, qword ptr [rax + 0xb0]
0000000142052cac  e83f070000           call     0x1420533f0
0000000142052cb1  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052cb5  48895878             mov      qword ptr [rax + 0x78], rbx
0000000142052cb9  4885db               test     rbx, rbx
0000000142052cbc  7509                 jne      0x142052cc7
0000000142052cbe  4c397070             cmp      qword ptr [rax + 0x70], r14
0000000142052cc2  7503                 jne      0x142052cc7
0000000142052cc4  458be6               mov      r12d, r14d
0000000142052cc7  81a0c8000000ff7fffff and      dword ptr [rax + 0xc8], 0xffff7fff
0000000142052cd1  4409a0c8000000       or       dword ptr [rax + 0xc8], r12d
0000000142052cd8  488b06               mov      rax, qword ptr [rsi]
0000000142052cdb  0fb698b8000000       movzx    ebx, byte ptr [rax + 0xb8]
0000000142052ce2  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052ce6  3898c4000000         cmp      byte ptr [rax + 0xc4], bl
0000000142052cec  0f8420010000         je       0x142052e12
0000000142052cf2  488bcf               mov      rcx, rdi
0000000142052cf5  e8f6060000           call     0x1420533f0
0000000142052cfa  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052cfe  8898c4000000         mov      byte ptr [rax + 0xc4], bl
0000000142052d04  e909010000           jmp      0x142052e12
0000000142052d09  f30f108a90000000     movss    xmm1, dword ptr [rdx + 0x90]
0000000142052d11  4c8d4a3c             lea      r9, [rdx + 0x3c]
0000000142052d15  4c8d4230             lea      r8, [rdx + 0x30]
0000000142052d19  488bcf               mov      rcx, rdi
0000000142052d1c  e81fafffff           call     0x14204dc40
0000000142052d21  488b06               mov      rax, qword ptr [rsi]
0000000142052d24  4c8d4dc0             lea      r9, [rbp - 0x40]
0000000142052d28  4c8d05117d9c01       lea      r8, [rip + 0x19c7d11]
0000000142052d2f  f3440f11442420       movss    dword ptr [rsp + 0x20], xmm8
0000000142052d36  488d542450           lea      rdx, [rsp + 0x50]
0000000142052d3b  448974245c           mov      dword ptr [rsp + 0x5c], r14d
0000000142052d40  488bcf               mov      rcx, rdi
0000000142052d43  f30f104860           movss    xmm1, dword ptr [rax + 0x60]
0000000142052d48  f30f10405c           movss    xmm0, dword ptr [rax + 0x5c]
0000000142052d4d  f30f114c2454         movss    dword ptr [rsp + 0x54], xmm1
0000000142052d53  f30f108890000000     movss    xmm1, dword ptr [rax + 0x90]
0000000142052d5b  f30f11442450         movss    dword ptr [rsp + 0x50], xmm0
0000000142052d61  f30f104064           movss    xmm0, dword ptr [rax + 0x64]
0000000142052d66  0fc6c900             shufps   xmm1, xmm1, 0
0000000142052d6a  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142052d6e  f30f11442458         movss    dword ptr [rsp + 0x58], xmm0
0000000142052d74  e887c2ffff           call     0x14204f000
0000000142052d79  488b06               mov      rax, qword ptr [rsi]
0000000142052d7c  4439b094000000       cmp      dword ptr [rax + 0x94], r14d
0000000142052d83  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052d87  0f95c3               setne    bl
0000000142052d8a  0fb688ca000000       movzx    ecx, byte ptr [rax + 0xca]
0000000142052d91  80e101               and      cl, 1
0000000142052d94  3acb                 cmp      cl, bl
0000000142052d96  7422                 je       0x142052dba
0000000142052d98  488bcf               mov      rcx, rdi
0000000142052d9b  e850060000           call     0x1420533f0
0000000142052da0  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052da4  0fb6c3               movzx    eax, bl
0000000142052da7  c1e010               shl      eax, 0x10
0000000142052daa  81a1c8000000fffffeff and      dword ptr [rcx + 0xc8], 0xfffeffff
0000000142052db4  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052dba  488b06               mov      rax, qword ptr [rsi]
0000000142052dbd  f30f10b098000000     movss    xmm6, dword ptr [rax + 0x98]
0000000142052dc5  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052dc9  0f2eb090000000       ucomiss  xmm6, dword ptr [rax + 0x90]
0000000142052dd0  7414                 je       0x142052de6
0000000142052dd2  488bcf               mov      rcx, rdi
0000000142052dd5  e816060000           call     0x1420533f0
0000000142052dda  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052dde  f30f11b090000000     movss    dword ptr [rax + 0x90], xmm6
0000000142052de6  488b06               mov      rax, qword ptr [rsi]
0000000142052de9  f30f10b09c000000     movss    xmm6, dword ptr [rax + 0x9c]
0000000142052df1  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052df5  0f2eb094000000       ucomiss  xmm6, dword ptr [rax + 0x94]
0000000142052dfc  7414                 je       0x142052e12
0000000142052dfe  488bcf               mov      rcx, rdi
0000000142052e01  e8ea050000           call     0x1420533f0
0000000142052e06  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052e0a  f30f11b094000000     movss    dword ptr [rax + 0x94], xmm6
0000000142052e12  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052e16  488b16               mov      rdx, qword ptr [rsi]
0000000142052e19  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052e1f  0fb65a28             movzx    ebx, byte ptr [rdx + 0x28]
0000000142052e23  c1e90c               shr      ecx, 0xc
0000000142052e26  80e301               and      bl, 1
0000000142052e29  80e101               and      cl, 1
0000000142052e2c  3acb                 cmp      cl, bl
0000000142052e2e  7425                 je       0x142052e55
0000000142052e30  488bcf               mov      rcx, rdi
0000000142052e33  e8b8050000           call     0x1420533f0
0000000142052e38  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052e3c  0fb6c3               movzx    eax, bl
0000000142052e3f  c1e00c               shl      eax, 0xc
0000000142052e42  81a1c8000000ffefffff and      dword ptr [rcx + 0xc8], 0xffffefff
0000000142052e4c  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052e52  488b16               mov      rdx, qword ptr [rsi]
0000000142052e55  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052e59  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052e5f  8bc1                 mov      eax, ecx
0000000142052e61  c1e80c               shr      eax, 0xc
0000000142052e64  a801                 test     al, 1
0000000142052e66  7412                 je       0x142052e7a
0000000142052e68  8b5228               mov      edx, dword ptr [rdx + 0x28]
0000000142052e6b  488bcf               mov      rcx, rdi
0000000142052e6e  d1ea                 shr      edx, 1
0000000142052e70  80e201               and      dl, 1
0000000142052e73  e878b0ffff           call     0x14204def0
0000000142052e78  eb1e                 jmp      0x142052e98
0000000142052e7a  c1e90d               shr      ecx, 0xd
0000000142052e7d  f6c101               test     cl, 1
0000000142052e80  7416                 je       0x142052e98
0000000142052e82  488bcf               mov      rcx, rdi
0000000142052e85  e866050000           call     0x1420533f0
0000000142052e8a  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052e8e  81a0c8000000ffdfffff and      dword ptr [rax + 0xc8], 0xffffdfff
0000000142052e98  488b06               mov      rax, qword ptr [rsi]
0000000142052e9b  8b5828               mov      ebx, dword ptr [rax + 0x28]
0000000142052e9e  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052ea2  c1eb05               shr      ebx, 5
0000000142052ea5  80e301               and      bl, 1
0000000142052ea8  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052eae  c1e90e               shr      ecx, 0xe
0000000142052eb1  80e101               and      cl, 1
0000000142052eb4  3acb                 cmp      cl, bl
0000000142052eb6  7422                 je       0x142052eda
0000000142052eb8  488bcf               mov      rcx, rdi
0000000142052ebb  e830050000           call     0x1420533f0
0000000142052ec0  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052ec4  0fb6c3               movzx    eax, bl
0000000142052ec7  c1e00e               shl      eax, 0xe
0000000142052eca  81a1c8000000ffbfffff and      dword ptr [rcx + 0xc8], 0xffffbfff
0000000142052ed4  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052eda  488b06               mov      rax, qword ptr [rsi]
0000000142052edd  8b5828               mov      ebx, dword ptr [rax + 0x28]
0000000142052ee0  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052ee4  c1eb08               shr      ebx, 8
0000000142052ee7  80e301               and      bl, 1
0000000142052eea  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052ef0  c1e917               shr      ecx, 0x17
0000000142052ef3  80e101               and      cl, 1
0000000142052ef6  3acb                 cmp      cl, bl
0000000142052ef8  7422                 je       0x142052f1c
0000000142052efa  488bcf               mov      rcx, rdi
0000000142052efd  e8ee040000           call     0x1420533f0
0000000142052f02  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052f06  0fb6c3               movzx    eax, bl
0000000142052f09  c1e017               shl      eax, 0x17
0000000142052f0c  81a1c8000000ffff7fff and      dword ptr [rcx + 0xc8], 0xff7fffff
0000000142052f16  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052f1c  488b06               mov      rax, qword ptr [rsi]
0000000142052f1f  8b5828               mov      ebx, dword ptr [rax + 0x28]
0000000142052f22  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052f26  c1eb06               shr      ebx, 6
0000000142052f29  80e301               and      bl, 1
0000000142052f2c  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052f32  c1e915               shr      ecx, 0x15
0000000142052f35  80e101               and      cl, 1
0000000142052f38  3acb                 cmp      cl, bl
0000000142052f3a  7422                 je       0x142052f5e
0000000142052f3c  488bcf               mov      rcx, rdi
0000000142052f3f  e8ac040000           call     0x1420533f0
0000000142052f44  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052f48  0fb6c3               movzx    eax, bl
0000000142052f4b  c1e015               shl      eax, 0x15
0000000142052f4e  81a1c8000000ffffdfff and      dword ptr [rcx + 0xc8], 0xffdfffff
0000000142052f58  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052f5e  488b06               mov      rax, qword ptr [rsi]
0000000142052f61  8b5828               mov      ebx, dword ptr [rax + 0x28]
0000000142052f64  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142052f68  c1eb07               shr      ebx, 7
0000000142052f6b  80e301               and      bl, 1
0000000142052f6e  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142052f74  c1e916               shr      ecx, 0x16
0000000142052f77  80e101               and      cl, 1
0000000142052f7a  3acb                 cmp      cl, bl
0000000142052f7c  7422                 je       0x142052fa0
0000000142052f7e  488bcf               mov      rcx, rdi
0000000142052f81  e86a040000           call     0x1420533f0
0000000142052f86  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142052f8a  0fb6c3               movzx    eax, bl
0000000142052f8d  c1e016               shl      eax, 0x16
0000000142052f90  81a1c8000000ffffbfff and      dword ptr [rcx + 0xc8], 0xffbfffff
0000000142052f9a  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142052fa0  488b16               mov      rdx, qword ptr [rsi]
0000000142052fa3  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142052fa8  4c89742440           mov      qword ptr [rsp + 0x40], r14
0000000142052fad  4c89742448           mov      qword ptr [rsp + 0x48], r14
0000000142052fb2  8b521c               mov      edx, dword ptr [rdx + 0x1c]
0000000142052fb5  e8b6685cfe           call     0x140619870
0000000142052fba  488b06               mov      rax, qword ptr [rsi]
0000000142052fbd  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142052fc2  8b5020               mov      edx, dword ptr [rax + 0x20]
0000000142052fc5  4803d0               add      rdx, rax
0000000142052fc8  4439701c             cmp      dword ptr [rax + 0x1c], r14d
0000000142052fcc  761c                 jbe      0x142052fea
0000000142052fce  6690                 nop      
0000000142052fd0  418bc6               mov      eax, r14d
0000000142052fd3  4963ce               movsxd   rcx, r14d
0000000142052fd6  41ffc6               inc      r14d
0000000142052fd9  488b04c2             mov      rax, qword ptr [rdx + rax*8]
0000000142052fdd  498904cc             mov      qword ptr [r12 + rcx*8], rax
0000000142052fe1  488b06               mov      rax, qword ptr [rsi]
0000000142052fe4  443b701c             cmp      r14d, dword ptr [rax + 0x1c]
0000000142052fe8  72e6                 jb       0x142052fd0
0000000142052fea  488d542440           lea      rdx, [rsp + 0x40]
0000000142052fef  488bcf               mov      rcx, rdi
0000000142052ff2  e8f9c8ffff           call     0x14204f8f0
0000000142052ff7  488b06               mov      rax, qword ptr [rsi]
0000000142052ffa  8b582c               mov      ebx, dword ptr [rax + 0x2c]
0000000142052ffd  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053001  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
0000000142053007  c1e908               shr      ecx, 8
000000014205300a  83e10f               and      ecx, 0xf
000000014205300d  3bcb                 cmp      ecx, ebx
000000014205300f  7425                 je       0x142053036
0000000142053011  488bcf               mov      rcx, rdi
0000000142053014  e8d7030000           call     0x1420533f0
0000000142053019  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014205301d  c1e308               shl      ebx, 8
0000000142053020  8b81c8000000         mov      eax, dword ptr [rcx + 0xc8]
0000000142053026  33d8                 xor      ebx, eax
0000000142053028  81e3000f0000         and      ebx, 0xf00
000000014205302e  33d8                 xor      ebx, eax
0000000142053030  8999c8000000         mov      dword ptr [rcx + 0xc8], ebx
0000000142053036  488b06               mov      rax, qword ptr [rsi]
0000000142053039  8b5828               mov      ebx, dword ptr [rax + 0x28]
000000014205303c  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053040  c1eb02               shr      ebx, 2
0000000142053043  80e301               and      bl, 1
0000000142053046  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
000000014205304c  c1e911               shr      ecx, 0x11
000000014205304f  80e101               and      cl, 1
0000000142053052  3acb                 cmp      cl, bl
0000000142053054  7422                 je       0x142053078
0000000142053056  488bcf               mov      rcx, rdi
0000000142053059  e892030000           call     0x1420533f0
000000014205305e  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
0000000142053062  0fb6c3               movzx    eax, bl
0000000142053065  c1e011               shl      eax, 0x11
0000000142053068  81a1c8000000fffffdff and      dword ptr [rcx + 0xc8], 0xfffdffff
0000000142053072  0981c8000000         or       dword ptr [rcx + 0xc8], eax
0000000142053078  488b06               mov      rax, qword ptr [rsi]
000000014205307b  8b5828               mov      ebx, dword ptr [rax + 0x28]
000000014205307e  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053082  c1eb03               shr      ebx, 3
0000000142053085  80e301               and      bl, 1
0000000142053088  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
000000014205308e  c1e912               shr      ecx, 0x12
0000000142053091  80e101               and      cl, 1
0000000142053094  3acb                 cmp      cl, bl
0000000142053096  7422                 je       0x1420530ba
0000000142053098  488bcf               mov      rcx, rdi
000000014205309b  e850030000           call     0x1420533f0
00000001420530a0  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
00000001420530a4  0fb6c3               movzx    eax, bl
00000001420530a7  c1e012               shl      eax, 0x12
00000001420530aa  81a1c8000000fffffbff and      dword ptr [rcx + 0xc8], 0xfffbffff
00000001420530b4  0981c8000000         or       dword ptr [rcx + 0xc8], eax
00000001420530ba  488b06               mov      rax, qword ptr [rsi]
00000001420530bd  8b5828               mov      ebx, dword ptr [rax + 0x28]
00000001420530c0  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420530c4  c1eb04               shr      ebx, 4
00000001420530c7  80e301               and      bl, 1
00000001420530ca  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
00000001420530d0  c1e913               shr      ecx, 0x13
00000001420530d3  80e101               and      cl, 1
00000001420530d6  3acb                 cmp      cl, bl
00000001420530d8  7422                 je       0x1420530fc
00000001420530da  488bcf               mov      rcx, rdi
00000001420530dd  e80e030000           call     0x1420533f0
00000001420530e2  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
00000001420530e6  0fb6c3               movzx    eax, bl
00000001420530e9  c1e013               shl      eax, 0x13
00000001420530ec  81a1c8000000fffff7ff and      dword ptr [rcx + 0xc8], 0xfff7ffff
00000001420530f6  0981c8000000         or       dword ptr [rcx + 0xc8], eax
00000001420530fc  488b06               mov      rax, qword ptr [rsi]
00000001420530ff  f30f1035dd79f200     movss    xmm6, dword ptr [rip + 0xf279dd]
0000000142053107  f30f107848           movss    xmm7, dword ptr [rax + 0x48]
000000014205310c  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053110  0f2eb8a4000000       ucomiss  xmm7, dword ptr [rax + 0xa4]
0000000142053117  7430                 je       0x142053149
0000000142053119  488bcf               mov      rcx, rdi
000000014205311c  e8cf020000           call     0x1420533f0
0000000142053121  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053125  0f28c6               movaps   xmm0, xmm6
0000000142053128  f30f5c473c           subss    xmm0, dword ptr [rdi + 0x3c]
000000014205312d  f30f59c7             mulss    xmm0, xmm7
0000000142053131  410f2fc1             comiss   xmm0, xmm9
0000000142053135  7204                 jb       0x14205313b
0000000142053137  440f28c0             movaps   xmm8, xmm0
000000014205313b  f3440f1180a4000000   movss    dword ptr [rax + 0xa4], xmm8
0000000142053144  f30f117f5c           movss    dword ptr [rdi + 0x5c], xmm7
0000000142053149  488b06               mov      rax, qword ptr [rsi]
000000014205314c  f30f10784c           movss    xmm7, dword ptr [rax + 0x4c]
0000000142053151  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053155  0f2eb8a8000000       ucomiss  xmm7, dword ptr [rax + 0xa8]
000000014205315c  7425                 je       0x142053183
000000014205315e  488bcf               mov      rcx, rdi
0000000142053161  e88a020000           call     0x1420533f0
0000000142053166  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014205316a  0f28c6               movaps   xmm0, xmm6
000000014205316d  f30f5c473c           subss    xmm0, dword ptr [rdi + 0x3c]
0000000142053172  f30f59c7             mulss    xmm0, xmm7
0000000142053176  f30f1180a8000000     movss    dword ptr [rax + 0xa8], xmm0
000000014205317e  f30f117f60           movss    dword ptr [rdi + 0x60], xmm7
0000000142053183  488b06               mov      rax, qword ptr [rsi]
0000000142053186  450f57c0             xorps    xmm8, xmm8
000000014205318a  f3450f10c1           movss    xmm8, xmm9
000000014205318f  0f28c6               movaps   xmm0, xmm6
0000000142053192  440f28c8             movaps   xmm9, xmm0
0000000142053196  f30f10b884000000     movss    xmm7, dword ptr [rax + 0x84]
000000014205319e  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420531a2  f3410f5df9           minss    xmm7, xmm9
00000001420531a7  f3410f5ff8           maxss    xmm7, xmm8
00000001420531ac  0f2eb8b8000000       ucomiss  xmm7, dword ptr [rax + 0xb8]
00000001420531b3  7414                 je       0x1420531c9
00000001420531b5  488bcf               mov      rcx, rdi
00000001420531b8  e833020000           call     0x1420533f0
00000001420531bd  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420531c1  f30f11b8b8000000     movss    dword ptr [rax + 0xb8], xmm7
00000001420531c9  488b06               mov      rax, qword ptr [rsi]
00000001420531cc  f30f108088000000     movss    xmm0, dword ptr [rax + 0x88]
00000001420531d4  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420531d8  0f28f8               movaps   xmm7, xmm0
00000001420531db  f3410f5ff8           maxss    xmm7, xmm8
00000001420531e0  0f2eb8bc000000       ucomiss  xmm7, dword ptr [rax + 0xbc]
00000001420531e7  741f                 je       0x142053208
00000001420531e9  488bcf               mov      rcx, rdi
00000001420531ec  e8ff010000           call     0x1420533f0
00000001420531f1  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420531f5  0f28c7               movaps   xmm0, xmm7
00000001420531f8  0f28c8               movaps   xmm1, xmm0
00000001420531fb  f3410f5fc8           maxss    xmm1, xmm8
0000000142053200  f30f1188bc000000     movss    dword ptr [rax + 0xbc], xmm1
0000000142053208  488b06               mov      rax, qword ptr [rsi]
000000014205320b  f30f10808c000000     movss    xmm0, dword ptr [rax + 0x8c]
0000000142053213  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053217  0f28f8               movaps   xmm7, xmm0
000000014205321a  f3410f5df9           minss    xmm7, xmm9
000000014205321f  f3410f5ff8           maxss    xmm7, xmm8
0000000142053224  0f2eb8c0000000       ucomiss  xmm7, dword ptr [rax + 0xc0]
000000014205322b  7424                 je       0x142053251
000000014205322d  488bcf               mov      rcx, rdi
0000000142053230  e8bb010000           call     0x1420533f0
0000000142053235  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053239  0f28c7               movaps   xmm0, xmm7
000000014205323c  0f28c8               movaps   xmm1, xmm0
000000014205323f  f3410f5dc9           minss    xmm1, xmm9
0000000142053244  f3410f5fc8           maxss    xmm1, xmm8
0000000142053249  f30f1188c0000000     movss    dword ptr [rax + 0xc0], xmm1
0000000142053251  488b06               mov      rax, qword ptr [rsi]
0000000142053254  f30f107850           movss    xmm7, dword ptr [rax + 0x50]
0000000142053259  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014205325d  0f2eb8ac000000       ucomiss  xmm7, dword ptr [rax + 0xac]
0000000142053264  7422                 je       0x142053288
0000000142053266  488bcf               mov      rcx, rdi
0000000142053269  e882010000           call     0x1420533f0
000000014205326e  f30f5c773c           subss    xmm6, dword ptr [rdi + 0x3c]
0000000142053273  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053277  f30f59f7             mulss    xmm6, xmm7
000000014205327b  f30f11b0ac000000     movss    dword ptr [rax + 0xac], xmm6
0000000142053283  f30f117f64           movss    dword ptr [rdi + 0x64], xmm7
0000000142053288  488b06               mov      rax, qword ptr [rsi]
000000014205328b  f30f107054           movss    xmm6, dword ptr [rax + 0x54]
0000000142053290  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142053294  0f2eb0b0000000       ucomiss  xmm6, dword ptr [rax + 0xb0]
000000014205329b  7414                 je       0x1420532b1
000000014205329d  488bcf               mov      rcx, rdi
00000001420532a0  e84b010000           call     0x1420533f0
00000001420532a5  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420532a9  f30f11b0b0000000     movss    dword ptr [rax + 0xb0], xmm6
00000001420532b1  488b06               mov      rax, qword ptr [rsi]
00000001420532b4  f30f107058           movss    xmm6, dword ptr [rax + 0x58]
00000001420532b9  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420532bd  0f2eb0b4000000       ucomiss  xmm6, dword ptr [rax + 0xb4]
00000001420532c4  7414                 je       0x1420532da
00000001420532c6  488bcf               mov      rcx, rdi
00000001420532c9  e822010000           call     0x1420533f0
00000001420532ce  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420532d2  f30f11b0b4000000     movss    dword ptr [rax + 0xb4], xmm6
00000001420532da  4d85e4               test     r12, r12
00000001420532dd  7419                 je       0x1420532f8
00000001420532df  f744244c00000080     test     dword ptr [rsp + 0x4c], 0x80000000
00000001420532e7  750f                 jne      0x1420532f8
00000001420532e9  498bd4               mov      rdx, r12
00000001420532ec  488d0d25ea9a01       lea      rcx, [rip + 0x19aea25]
00000001420532f3  e8984e52fe           call     0x140578190
00000001420532f8  41ff87e4010000       inc      dword ptr [r15 + 0x1e4]
00000001420532ff  498bd7               mov      rdx, r15
0000000142053302  498b8f58020000       mov      rcx, qword ptr [r15 + 0x258]
0000000142053309  e8b271e2ff           call     0x141e7a4c0
000000014205330e  b001                 mov      al, 1
0000000142053310  440f288c24e0000000   movaps   xmm9, xmmword ptr [rsp + 0xe0]
0000000142053319  440f288424f0000000   movaps   xmm8, xmmword ptr [rsp + 0xf0]
0000000142053322  0f28bc2400010000     movaps   xmm7, xmmword ptr [rsp + 0x100]
000000014205332a  0f28b42410010000     movaps   xmm6, xmmword ptr [rsp + 0x110]
0000000142053332  488b4dd0             mov      rcx, qword ptr [rbp - 0x30]
0000000142053336  4833cc               xor      rcx, rsp
0000000142053339  e8020a6700           call     0x1426c3d40
000000014205333e  4c8d9c2420010000     lea      r11, [rsp + 0x120]
0000000142053346  498b5b40             mov      rbx, qword ptr [r11 + 0x40]
000000014205334a  498b7348             mov      rsi, qword ptr [r11 + 0x48]
000000014205334e  498be3               mov      rsp, r11
0000000142053351  415f                 pop      r15
0000000142053353  415e                 pop      r14
0000000142053355  415c                 pop      r12
0000000142053357  5f                   pop      rdi
0000000142053358  5d                   pop      rbp
0000000142053359  c3                   ret      
