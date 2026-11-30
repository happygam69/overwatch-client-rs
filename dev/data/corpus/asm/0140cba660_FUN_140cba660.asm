; 0x140cba660..0x140cba8d8 linear .pdata disassembly
0000000140cba660  4053                 push     rbx
0000000140cba662  55                   push     rbp
0000000140cba663  56                   push     rsi
0000000140cba664  57                   push     rdi
0000000140cba665  4157                 push     r15
0000000140cba667  4883ec50             sub      rsp, 0x50
0000000140cba66b  488b7220             mov      rsi, qword ptr [rdx + 0x20]
0000000140cba66f  498bd8               mov      rbx, r8
0000000140cba672  488bfa               mov      rdi, rdx
0000000140cba675  4c8bf9               mov      r15, rcx
0000000140cba678  4885f6               test     rsi, rsi
0000000140cba67b  0f8424020000         je       0x140cba8a5
0000000140cba681  b255                 mov      dl, 0x55
0000000140cba683  488bce               mov      rcx, rsi
0000000140cba686  e8f530fa00           call     0x141c5d780
0000000140cba68b  84c0                 test     al, al
0000000140cba68d  0f8412020000         je       0x140cba8a5
0000000140cba693  b223                 mov      dl, 0x23
0000000140cba695  488bce               mov      rcx, rsi
0000000140cba698  e8e330fa00           call     0x141c5d780
0000000140cba69d  84c0                 test     al, al
0000000140cba69f  752e                 jne      0x140cba6cf
0000000140cba6a1  b22e                 mov      dl, 0x2e
0000000140cba6a3  488bce               mov      rcx, rsi
0000000140cba6a6  e8d530fa00           call     0x141c5d780
0000000140cba6ab  84c0                 test     al, al
0000000140cba6ad  7520                 jne      0x140cba6cf
0000000140cba6af  b222                 mov      dl, 0x22
0000000140cba6b1  488bce               mov      rcx, rsi
0000000140cba6b4  e8c730fa00           call     0x141c5d780
0000000140cba6b9  84c0                 test     al, al
0000000140cba6bb  7512                 jne      0x140cba6cf
0000000140cba6bd  b268                 mov      dl, 0x68
0000000140cba6bf  488bce               mov      rcx, rsi
0000000140cba6c2  e8b930fa00           call     0x141c5d780
0000000140cba6c7  84c0                 test     al, al
0000000140cba6c9  0f84d6010000         je       0x140cba8a5
0000000140cba6cf  8b8638010000         mov      eax, dword ptr [rsi + 0x138]
0000000140cba6d5  4c8d8c2498000000     lea      r9, [rsp + 0x98]
0000000140cba6dd  4c8d442420           lea      r8, [rsp + 0x20]
0000000140cba6e2  89842488000000       mov      dword ptr [rsp + 0x88], eax
0000000140cba6e9  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba6ee  4c89b42480000000     mov      qword ptr [rsp + 0x80], r14
0000000140cba6f6  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cba6fb  33ed                 xor      ebp, ebp
0000000140cba6fd  e88ee23501           call     0x142018990
0000000140cba702  448b842498000000     mov      r8d, dword ptr [rsp + 0x98]
0000000140cba70a  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
0000000140cba70e  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
0000000140cba716  4c8bf2               mov      r14, rdx
0000000140cba719  4823542440           and      rdx, qword ptr [rsp + 0x40]
0000000140cba71e  4c23742430           and      r14, qword ptr [rsp + 0x30]
0000000140cba723  488bc2               mov      rax, rdx
0000000140cba726  48d1e8               shr      rax, 1
0000000140cba729  49d3ee               shr      r14, cl
0000000140cba72c  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cba736  4823c1               and      rax, rcx
0000000140cba739  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cba743  482bd0               sub      rdx, rax
0000000140cba746  488bc2               mov      rax, rdx
0000000140cba749  4823d1               and      rdx, rcx
0000000140cba74c  48c1e802             shr      rax, 2
0000000140cba750  4823c1               and      rax, rcx
0000000140cba753  4803c2               add      rax, rdx
0000000140cba756  488bc8               mov      rcx, rax
0000000140cba759  48c1e904             shr      rcx, 4
0000000140cba75d  4803c8               add      rcx, rax
0000000140cba760  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cba76a  4823c8               and      rcx, rax
0000000140cba76d  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cba777  480fafc8             imul     rcx, rax
0000000140cba77b  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
0000000140cba784  48c1e938             shr      rcx, 0x38
0000000140cba788  4803c8               add      rcx, rax
0000000140cba78b  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
0000000140cba792  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cba796  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cba7a0  48c1ca38             ror      rdx, 0x38
0000000140cba7a4  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140cba7a9  4803d0               add      rdx, rax
0000000140cba7ac  488b05e5edeb02       mov      rax, qword ptr [rip + 0x2ebede5]
0000000140cba7b3  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cba7ba  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cba7c4  4833d0               xor      rdx, rax
0000000140cba7c7  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cba7d1  482bd0               sub      rdx, rax
0000000140cba7d4  0fb60518d9b802       movzx    eax, byte ptr [rip + 0x2b8d918]
0000000140cba7db  4833d0               xor      rdx, rax
0000000140cba7de  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000140cba7e3  e8588c88ff           call     0x140543440
0000000140cba7e8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cba7f0  f9                   stc      
0000000140cba7f1  86d2                 xchg     dl, dl
0000000140cba7f3  7218                 jb       0x140cba80d
0000000140cba7f5  5d                   pop      rbp
0000000140cba7f6  80c2a4               add      dl, 0xa4
0000000140cba7f9  81ee2d0061d7         sub      esi, 0xd761002d
0000000140cba7ff  6837518cd7           push     -0x2873aec9
0000000140cba804  81ed32772321         sub      ebp, 0x21237732
0000000140cba80a  81c2877206d2         add      edx, 0xd2067287
0000000140cba810  c6c692               mov      dh, 0x92
0000000140cba813  81c586db7212         add      ebp, 0x1272db86
0000000140cba819  c6c0a7               mov      al, 0xa7
0000000140cba81c  0f820eee0100         jb       0x140cd9630
0000000140cba822  80ee25               sub      dh, 0x25
0000000140cba825  4d698669c336488b442428 imul     r8, qword ptr [r14 + 0x4836c369], 0x2824448b
0000000140cba830  41f7de               neg      r14d
0000000140cba833  488bc8               mov      rcx, rax
0000000140cba836  48c1e815             shr      rax, 0x15
0000000140cba83a  48c1e12b             shl      rcx, 0x2b
0000000140cba83e  480bc8               or       rcx, rax
0000000140cba841  4963c6               movsxd   rax, r14d
0000000140cba844  4c8bb42480000000     mov      r14, qword ptr [rsp + 0x80]
0000000140cba84c  4823c8               and      rcx, rax
0000000140cba84f  7413                 je       0x140cba864
0000000140cba851  0fbf4738             movsx    eax, word ptr [rdi + 0x38]
0000000140cba855  6683f8ff             cmp      ax, -1
0000000140cba859  7409                 je       0x140cba864
0000000140cba85b  8bd0                 mov      edx, eax
0000000140cba85d  e8ee5a3501           call     0x142010350
0000000140cba862  8be8                 mov      ebp, eax
0000000140cba864  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140cba867  4c8d842488000000     lea      r8, [rsp + 0x88]
0000000140cba86f  448bcd               mov      r9d, ebp
0000000140cba872  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cba877  488d542440           lea      rdx, [rsp + 0x40]
0000000140cba87c  498bcf               mov      rcx, r15
0000000140cba87f  e80cb3feff           call     0x140ca5b90
0000000140cba884  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000140cba889  8b842488000000       mov      eax, dword ptr [rsp + 0x88]
0000000140cba890  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba893  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000140cba897  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000140cba89b  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000140cba89f  48894b38             mov      qword ptr [rbx + 0x38], rcx
0000000140cba8a3  eb1e                 jmp      0x140cba8c3
0000000140cba8a5  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140cba8a8  33ed                 xor      ebp, ebp
0000000140cba8aa  0f1103               movups   xmmword ptr [rbx], xmm0
0000000140cba8ad  0f104f10             movups   xmm1, xmmword ptr [rdi + 0x10]
0000000140cba8b1  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000140cba8b5  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000140cba8b9  48894338             mov      qword ptr [rbx + 0x38], rax
0000000140cba8bd  8b0525d84c03         mov      eax, dword ptr [rip + 0x34cd825]
0000000140cba8c3  894330               mov      dword ptr [rbx + 0x30], eax
0000000140cba8c6  896b34               mov      dword ptr [rbx + 0x34], ebp
0000000140cba8c9  c6434001             mov      byte ptr [rbx + 0x40], 1
0000000140cba8cd  4883c450             add      rsp, 0x50
0000000140cba8d1  415f                 pop      r15
0000000140cba8d3  5f                   pop      rdi
0000000140cba8d4  5e                   pop      rsi
0000000140cba8d5  5d                   pop      rbp
0000000140cba8d6  5b                   pop      rbx
0000000140cba8d7  c3                   ret      
