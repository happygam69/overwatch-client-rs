; 0x14204a9a0..0x14204ad3f linear .pdata disassembly
000000014204a9a0  488bc4               mov      rax, rsp
000000014204a9a3  53                   push     rbx
000000014204a9a4  55                   push     rbp
000000014204a9a5  56                   push     rsi
000000014204a9a6  57                   push     rdi
000000014204a9a7  4154                 push     r12
000000014204a9a9  4155                 push     r13
000000014204a9ab  4156                 push     r14
000000014204a9ad  4157                 push     r15
000000014204a9af  4883ec38             sub      rsp, 0x38
000000014204a9b3  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204a9b7  4c8d4808             lea      r9, [rax + 8]
000000014204a9bb  488bf9               mov      rdi, rcx
000000014204a9be  4c8d4010             lea      r8, [rax + 0x10]
000000014204a9c2  49be28a398471a42e201 movabs   r14, 0x1e2421a4798a328
000000014204a9cc  488d50a8             lea      rdx, [rax - 0x58]
000000014204a9d0  4903de               add      rbx, r14
000000014204a9d3  488d4820             lea      rcx, [rax + 0x20]
000000014204a9d7  48c1cb22             ror      rbx, 0x22
000000014204a9db  49bf0d1708b33c9e37e1 movabs   r15, 0xe1379e3cb308170d
000000014204a9e5  4933df               xor      rbx, r15
000000014204a9e8  48c1cb2b             ror      rbx, 0x2b
000000014204a9ec  e88f75fbff           call     0x142001f80
000000014204a9f1  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014204a9f9  48bd3333333333333333 movabs   rbp, 0x3333333333333333
000000014204aa03  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014204aa0a  49bc5555555555555555 movabs   r12, 0x5555555555555555
000000014204aa14  49bd0f0f0f0f0f0f0f0f movabs   r13, 0xf0f0f0f0f0f0f0f
000000014204aa1e  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204aa26  488bf2               mov      rsi, rdx
000000014204aa29  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204aa2e  4823b42498000000     and      rsi, qword ptr [rsp + 0x98]
000000014204aa36  488bc2               mov      rax, rdx
000000014204aa39  48d1e8               shr      rax, 1
000000014204aa3c  4923c4               and      rax, r12
000000014204aa3f  48d3ee               shr      rsi, cl
000000014204aa42  482bd0               sub      rdx, rax
000000014204aa45  488bc2               mov      rax, rdx
000000014204aa48  4823d5               and      rdx, rbp
000000014204aa4b  48c1e802             shr      rax, 2
000000014204aa4f  4823c5               and      rax, rbp
000000014204aa52  4803c2               add      rax, rdx
000000014204aa55  488bc8               mov      rcx, rax
000000014204aa58  48c1e904             shr      rcx, 4
000000014204aa5c  4803c8               add      rcx, rax
000000014204aa5f  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204aa69  4923cd               and      rcx, r13
000000014204aa6c  480fafc8             imul     rcx, rax
000000014204aa70  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204aa79  48c1e938             shr      rcx, 0x38
000000014204aa7d  4803c8               add      rcx, rax
000000014204aa80  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204aa87  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204aa8b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204aa95  48c1ca38             ror      rdx, 0x38
000000014204aa99  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014204aaa1  4803d0               add      rdx, rax
000000014204aaa4  488b05edeab201       mov      rax, qword ptr [rip + 0x1b2eaed]
000000014204aaab  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204aab2  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204aabc  4833d0               xor      rdx, rax
000000014204aabf  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204aac9  482bd0               sub      rdx, rax
000000014204aacc  0fb60520d67f01       movzx    eax, byte ptr [rip + 0x17fd620]
000000014204aad3  4833d0               xor      rdx, rax
000000014204aad6  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014204aade  e85d894ffe           call     0x140543440
000000014204aae3  7730                 ja       0x14204ab15
000000014204aae5  86c0                 xchg     al, al
000000014204aae7  760e                 jbe      0x14204aaf7
000000014204aae9  90                   nop      
000000014204aaea  90                   nop      
000000014204aaeb  6690                 nop      
000000014204aaed  80ed2d               sub      ch, 0x2d
000000014204aaf0  e89d8a0000           call     0x142053592
000000014204aaf5  81ea86c97623         sub      edx, 0x2376c986
000000014204aafb  6877363c16           push     0x163c3677
000000014204ab00  83c0d6               add      eax, -0x2a
000000014204ab03  83c3b7               add      ebx, -0x49
000000014204ab06  57                   push     rdi
000000014204ab07  80e886               sub      al, 0x86
000000014204ab0a  e8b93a0000           call     0x14204e5c8
000000014204ab0f  5d                   pop      rbp
000000014204ab10  c6c547               mov      ch, 0x47
000000014204ab13  0f8277070100         jb       0x14205b290
000000014204ab19  4bf680f0f0488b84     test     byte ptr [r8 - 0x74b70f10], 0x84
000000014204ab21  2490                 and      al, 0x90
000000014204ab23  0000                 add      byte ptr [rax], al
000000014204ab25  00f7                 add      bh, dh
000000014204ab27  de8b97280100         fimul    word ptr [rbx + 0x12897]
000000014204ab2d  00488b               add      byte ptr [rax - 0x75], cl
000000014204ab30  d8488b               fmul     dword ptr [rax - 0x75]
000000014204ab33  8f                   .byte    0x8f
000000014204ab34  2001                 and      byte ptr [rcx], al
000000014204ab36  0000                 add      byte ptr [rax], al
000000014204ab38  83c207               add      edx, 7
000000014204ab3b  48c1e815             shr      rax, 0x15
000000014204ab3f  48c1e32b             shl      rbx, 0x2b
000000014204ab43  480bd8               or       rbx, rax
000000014204ab46  c1fa03               sar      edx, 3
000000014204ab49  4863c6               movsxd   rax, esi
000000014204ab4c  4823d8               and      rbx, rax
000000014204ab4f  e8dc88bdff           call     0x141c23430
000000014204ab54  48837f3000           cmp      qword ptr [rdi + 0x30], 0
000000014204ab59  488d4f30             lea      rcx, [rdi + 0x30]
000000014204ab5d  740d                 je       0x14204ab6c
000000014204ab5f  e80c640800           call     0x1420d0f70
000000014204ab64  488bcf               mov      rcx, rdi
000000014204ab67  e8d4030000           call     0x14204af40
000000014204ab6c  488bcf               mov      rcx, rdi
000000014204ab6f  e87cf7ffff           call     0x14204a2f0
000000014204ab74  48837f3800           cmp      qword ptr [rdi + 0x38], 0
000000014204ab79  7420                 je       0x14204ab9b
000000014204ab7b  488b9ba8020000       mov      rbx, qword ptr [rbx + 0x2a8]
000000014204ab82  4885db               test     rbx, rbx
000000014204ab85  7414                 je       0x14204ab9b
000000014204ab87  488bcb               mov      rcx, rbx
000000014204ab8a  e8214efbff           call     0x141fff9b0
000000014204ab8f  488b9ba0020000       mov      rbx, qword ptr [rbx + 0x2a0]
000000014204ab96  4885db               test     rbx, rbx
000000014204ab99  75ec                 jne      0x14204ab87
000000014204ab9b  488b4f38             mov      rcx, qword ptr [rdi + 0x38]
000000014204ab9f  33db                 xor      ebx, ebx
000000014204aba1  4885c9               test     rcx, rcx
000000014204aba4  7409                 je       0x14204abaf
000000014204aba6  e825a6adff           call     0x141b251d0
000000014204abab  48895f38             mov      qword ptr [rdi + 0x38], rbx
000000014204abaf  488b4f40             mov      rcx, qword ptr [rdi + 0x40]
000000014204abb3  4885c9               test     rcx, rcx
000000014204abb6  7409                 je       0x14204abc1
000000014204abb8  e813a6adff           call     0x141b251d0
000000014204abbd  48895f40             mov      qword ptr [rdi + 0x40], rbx
000000014204abc1  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204abc5  4c8d8c2480000000     lea      r9, [rsp + 0x80]
000000014204abcd  4903de               add      rbx, r14
000000014204abd0  4c8d842488000000     lea      r8, [rsp + 0x88]
000000014204abd8  48c1cb22             ror      rbx, 0x22
000000014204abdc  488d542420           lea      rdx, [rsp + 0x20]
000000014204abe1  4933df               xor      rbx, r15
000000014204abe4  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014204abec  48c1cb2b             ror      rbx, 0x2b
000000014204abf0  e88b73fbff           call     0x142001f80
000000014204abf5  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
000000014204abfd  8b8c2488000000       mov      ecx, dword ptr [rsp + 0x88]
000000014204ac04  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204ac0c  488bfa               mov      rdi, rdx
000000014204ac0f  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204ac14  4823bc2498000000     and      rdi, qword ptr [rsp + 0x98]
000000014204ac1c  488bc2               mov      rax, rdx
000000014204ac1f  48d1e8               shr      rax, 1
000000014204ac22  4923c4               and      rax, r12
000000014204ac25  48d3ef               shr      rdi, cl
000000014204ac28  482bd0               sub      rdx, rax
000000014204ac2b  488bc2               mov      rax, rdx
000000014204ac2e  4823d5               and      rdx, rbp
000000014204ac31  48c1e802             shr      rax, 2
000000014204ac35  4823c5               and      rax, rbp
000000014204ac38  4803c2               add      rax, rdx
000000014204ac3b  488bc8               mov      rcx, rax
000000014204ac3e  48c1e904             shr      rcx, 4
000000014204ac42  4803c8               add      rcx, rax
000000014204ac45  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204ac4f  4923cd               and      rcx, r13
000000014204ac52  480fafc8             imul     rcx, rax
000000014204ac56  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204ac5f  48c1e938             shr      rcx, 0x38
000000014204ac63  4803c8               add      rcx, rax
000000014204ac66  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204ac6d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204ac71  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204ac7b  48c1ca38             ror      rdx, 0x38
000000014204ac7f  488d8c2490000000     lea      rcx, [rsp + 0x90]
000000014204ac87  4803d0               add      rdx, rax
000000014204ac8a  488b0507e9b201       mov      rax, qword ptr [rip + 0x1b2e907]
000000014204ac91  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204ac98  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204aca2  4833d0               xor      rdx, rax
000000014204aca5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204acaf  482bd0               sub      rdx, rax
000000014204acb2  0fb6053ad47f01       movzx    eax, byte ptr [rip + 0x17fd43a]
000000014204acb9  4833d0               xor      rdx, rax
000000014204acbc  4889942490000000     mov      qword ptr [rsp + 0x90], rdx
000000014204acc4  e877874ffe           call     0x140543440
000000014204acc9  0f1f8000000000       nop      dword ptr [rax]
000000014204acd0  80e6ff               and      dh, 0xff
000000014204acd3  8af6                 mov      dh, dh
000000014204acd5  7132                 jno      0x14204ad09
000000014204acd7  90                   nop      
000000014204acd8  90                   nop      
000000014204acd9  55                   push     rbp
000000014204acda  83c0c7               add      eax, -0x39
000000014204acdd  f6da                 neg      dl
000000014204acdf  81c5a6e65de5         add      ebp, 0xe55de6a6
000000014204ace5  c7c33c6e57a4         mov      ebx, 0xa4576e3c
000000014204aceb  e8fc280000           call     0x14204d5ec
000000014204acf0  0f84767d0000         je       0x142052a6c
000000014204acf6  56                   push     rsi
000000014204acf7  81ee2b9b4a00         sub      esi, 0x4a9b2b
000000014204acfd  0f8b5a3c0100         jnp      0x14205e95d
000000014204ad03  83c555               add      ebp, 0x55
000000014204ad06  808ab17100488b       or       byte ptr [rdx + 0x480071b1], 0x8b
000000014204ad0d  842490               test     byte ptr [rax + rdx*4], ah
000000014204ad10  0000                 add      byte ptr [rax], al
000000014204ad12  00f7                 add      bh, dh
000000014204ad14  df488b               fisttp   word ptr [rax - 0x75]
000000014204ad17  c848c1e8             enter    -0x3eb8, -0x18
000000014204ad1b  1548c1e12b           adc      eax, 0x2be1c148
000000014204ad20  480bc8               or       rcx, rax
000000014204ad23  4863c7               movsxd   rax, edi
000000014204ad26  4823c8               and      rcx, rax
000000014204ad29  e8824bfbff           call     0x141fff8b0
000000014204ad2e  4883c438             add      rsp, 0x38
000000014204ad32  415f                 pop      r15
000000014204ad34  415e                 pop      r14
000000014204ad36  415d                 pop      r13
000000014204ad38  415c                 pop      r12
000000014204ad3a  5f                   pop      rdi
000000014204ad3b  5e                   pop      rsi
000000014204ad3c  5d                   pop      rbp
000000014204ad3d  5b                   pop      rbx
000000014204ad3e  c3                   ret      
