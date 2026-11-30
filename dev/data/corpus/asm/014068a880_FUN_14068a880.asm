; 0x14068a880..0x14068adfd linear .pdata disassembly
000000014068a880  4055                 push     rbp
000000014068a882  53                   push     rbx
000000014068a883  56                   push     rsi
000000014068a884  57                   push     rdi
000000014068a885  4154                 push     r12
000000014068a887  4156                 push     r14
000000014068a889  4157                 push     r15
000000014068a88b  488dac2430fcffff     lea      rbp, [rsp - 0x3d0]
000000014068a893  4881ecd0040000       sub      rsp, 0x4d0
000000014068a89a  488b059fb64303       mov      rax, qword ptr [rip + 0x343b69f]
000000014068a8a1  4833c4               xor      rax, rsp
000000014068a8a4  488985c0030000       mov      qword ptr [rbp + 0x3c0], rax
000000014068a8ab  83bae004000000       cmp      dword ptr [rdx + 0x4e0], 0
000000014068a8b2  4d8bf8               mov      r15, r8
000000014068a8b5  488bfa               mov      rdi, rdx
000000014068a8b8  0f84a2040000         je       0x14068ad60
000000014068a8be  498b5808             mov      rbx, qword ptr [r8 + 8]
000000014068a8c2  4c8d4c2424           lea      r9, [rsp + 0x24]
000000014068a8c7  4c89ac2410050000     mov      qword ptr [rsp + 0x510], r13
000000014068a8cf  4c8d442428           lea      r8, [rsp + 0x28]
000000014068a8d4  448b6a70             mov      r13d, dword ptr [rdx + 0x70]
000000014068a8d8  488d4c2438           lea      rcx, [rsp + 0x38]
000000014068a8dd  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068a8e7  41c1ed0d             shr      r13d, 0xd
000000014068a8eb  4803d8               add      rbx, rax
000000014068a8ee  488d542440           lea      rdx, [rsp + 0x40]
000000014068a8f3  48c1cb22             ror      rbx, 0x22
000000014068a8f7  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068a901  4833d8               xor      rbx, rax
000000014068a904  4180e501             and      r13b, 1
000000014068a908  48c1cb2b             ror      rbx, 0x2b
000000014068a90c  e84f365f00           call     0x140c7df60
000000014068a911  448b442424           mov      r8d, dword ptr [rsp + 0x24]
000000014068a916  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
000000014068a91a  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014068a922  488bf2               mov      rsi, rdx
000000014068a925  4823542440           and      rdx, qword ptr [rsp + 0x40]
000000014068a92a  4823742438           and      rsi, qword ptr [rsp + 0x38]
000000014068a92f  488bc2               mov      rax, rdx
000000014068a932  48d1e8               shr      rax, 1
000000014068a935  48d3ee               shr      rsi, cl
000000014068a938  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014068a942  4823c1               and      rax, rcx
000000014068a945  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014068a94f  482bd0               sub      rdx, rax
000000014068a952  488bc2               mov      rax, rdx
000000014068a955  4823d1               and      rdx, rcx
000000014068a958  48c1e802             shr      rax, 2
000000014068a95c  4823c1               and      rax, rcx
000000014068a95f  4803c2               add      rax, rdx
000000014068a962  488bc8               mov      rcx, rax
000000014068a965  48c1e904             shr      rcx, 4
000000014068a969  4803c8               add      rcx, rax
000000014068a96c  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068a976  4823c8               and      rcx, rax
000000014068a979  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068a983  480fafc8             imul     rcx, rax
000000014068a987  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014068a990  48c1e938             shr      rcx, 0x38
000000014068a994  4803c8               add      rcx, rax
000000014068a997  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068a99e  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068a9a2  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068a9ac  48c1ca38             ror      rdx, 0x38
000000014068a9b0  488d4c2430           lea      rcx, [rsp + 0x30]
000000014068a9b5  4803d0               add      rdx, rax
000000014068a9b8  488b05d9eb4e03       mov      rax, qword ptr [rip + 0x34eebd9]
000000014068a9bf  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068a9c6  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068a9d0  4833d0               xor      rdx, rax
000000014068a9d3  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068a9dd  482bd0               sub      rdx, rax
000000014068a9e0  0fb6050cd71b03       movzx    eax, byte ptr [rip + 0x31bd70c]
000000014068a9e7  4833d0               xor      rdx, rax
000000014068a9ea  4889542430           mov      qword ptr [rsp + 0x30], rdx
000000014068a9ef  e84c8aebff           call     0x140543440
000000014068a9f4  7a37                 jp       0x14068aa2d
000000014068a9f6  7b24                 jnp      0x14068aa1c
000000014068a9f8  0f877b2a0100         ja       0x14069d479
000000014068a9fe  6a35                 push     0x35
000000014068aa00  e8cba80000           call     0x1406952d0
000000014068aa05  51                   push     rcx
000000014068aa06  c7c3f638ba1c         mov      ebx, 0x1cba38f6
000000014068aa0c  e8ea040000           call     0x14068aefb
000000014068aa11  81ee4b7b19ed         sub      esi, 0xed197b4b
000000014068aa17  80c11d               add      cl, 0x1d
000000014068aa1a  81eb907bdb72         sub      ebx, 0x72db7b90
000000014068aa20  83c2e8               add      edx, -0x18
000000014068aa23  7799                 ja       0x14068a9be
000000014068aa25  e87bec0000           call     0x1406996a5
000000014068aa2a  49c1a57a00488b44     shl      qword ptr [r13 - 0x74b7ff86], 0x44
000000014068aa32  2430                 and      al, 0x30
000000014068aa34  f7de                 neg      esi
000000014068aa36  488bd8               mov      rbx, rax
000000014068aa39  41b600               mov      r14b, 0
000000014068aa3c  48c1e815             shr      rax, 0x15
000000014068aa40  48c1e32b             shl      rbx, 0x2b
000000014068aa44  480bd8               or       rbx, rax
000000014068aa47  4863c6               movsxd   rax, esi
000000014068aa4a  4823d8               and      rbx, rax
000000014068aa4d  0f84cb000000         je       0x14068ab1e
000000014068aa53  488bcb               mov      rcx, rbx
000000014068aa56  e825255f00           call     0x140c7cf80
000000014068aa5b  410ac5               or       al, r13b
000000014068aa5e  8bb358050000         mov      esi, dword ptr [rbx + 0x558]
000000014068aa64  0f84b4000000         je       0x14068ab1e
000000014068aa6a  8b8b60050000         mov      ecx, dword ptr [rbx + 0x560]
000000014068aa70  8b0572d6af03         mov      eax, dword ptr [rip + 0x3afd672]
000000014068aa76  3bc8                 cmp      ecx, eax
000000014068aa78  0f84a6000000         je       0x14068ab24
000000014068aa7e  81e1ffffff1f         and      ecx, 0x1fffffff
000000014068aa84  81f9ffffff1f         cmp      ecx, 0x1fffffff
000000014068aa8a  0f8494000000         je       0x14068ab24
000000014068aa90  85f6                 test     esi, esi
000000014068aa92  0f848c000000         je       0x14068ab24
000000014068aa98  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068aa9d  e89e62f9ff           call     0x140620d40
000000014068aaa2  498b8f701b0000       mov      rcx, qword ptr [r15 + 0x1b70]
000000014068aaa9  4c8d442450           lea      r8, [rsp + 0x50]
000000014068aaae  41b901000000         mov      r9d, 1
000000014068aab4  8bd6                 mov      edx, esi
000000014068aab6  488b01               mov      rax, qword ptr [rcx]
000000014068aab9  ff5050               call     qword ptr [rax + 0x50]
000000014068aabc  84c0                 test     al, al
000000014068aabe  7431                 je       0x14068aaf1
000000014068aac0  488bcf               mov      rcx, rdi
000000014068aac3  e818cb0f00           call     0x1407875e0
000000014068aac8  4885c0               test     rax, rax
000000014068aacb  7406                 je       0x14068aad3
000000014068aacd  83784400             cmp      dword ptr [rax + 0x44], 0
000000014068aad1  751e                 jne      0x14068aaf1
000000014068aad3  488d542440           lea      rdx, [rsp + 0x40]
000000014068aad8  41b601               mov      r14b, 1
000000014068aadb  488d4c2450           lea      rcx, [rsp + 0x50]
000000014068aae0  e88b3b6100           call     0x140c9e670
000000014068aae5  488bd0               mov      rdx, rax
000000014068aae8  488d4f70             lea      rcx, [rdi + 0x70]
000000014068aaec  e82f7a6100           call     0x140ca2520
000000014068aaf1  488d8d00010000       lea      rcx, [rbp + 0x100]
000000014068aaf8  e8e363f9ff           call     0x140620ee0
000000014068aafd  488b95b8000000       mov      rdx, qword ptr [rbp + 0xb8]
000000014068ab04  4885d2               test     rdx, rdx
000000014068ab07  7415                 je       0x14068ab1e
000000014068ab09  83bdc400000000       cmp      dword ptr [rbp + 0xc4], 0
000000014068ab10  7c0c                 jl       0x14068ab1e
000000014068ab12  488d0dff713703       lea      rcx, [rip + 0x33771ff]
000000014068ab19  e872d6eeff           call     0x140578190
000000014068ab1e  8b05c4d5af03         mov      eax, dword ptr [rip + 0x3afd5c4]
000000014068ab24  803d53831e0300       cmp      byte ptr [rip + 0x31e8353], 0
000000014068ab2b  4c8bac2410050000     mov      r13, qword ptr [rsp + 0x510]
000000014068ab33  0f8450020000         je       0x14068ad89
000000014068ab39  4584f6               test     r14b, r14b
000000014068ab3c  0f8547020000         jne      0x14068ad89
000000014068ab42  498b8f701b0000       mov      rcx, qword ptr [r15 + 0x1b70]
000000014068ab49  41b802000000         mov      r8d, 2
000000014068ab4f  8b5778               mov      edx, dword ptr [rdi + 0x78]
000000014068ab52  488b01               mov      rax, qword ptr [rcx]
000000014068ab55  ff5060               call     qword ptr [rax + 0x60]
000000014068ab58  84c0                 test     al, al
000000014068ab5a  0f8423020000         je       0x14068ad83
000000014068ab60  498b8f701b0000       mov      rcx, qword ptr [r15 + 0x1b70]
000000014068ab67  41b802000000         mov      r8d, 2
000000014068ab6d  8b5778               mov      edx, dword ptr [rdi + 0x78]
000000014068ab70  488b01               mov      rax, qword ptr [rcx]
000000014068ab73  ff5058               call     qword ptr [rax + 0x58]
000000014068ab76  4885c0               test     rax, rax
000000014068ab79  0f8404020000         je       0x14068ad83
000000014068ab7f  8b4f78               mov      ecx, dword ptr [rdi + 0x78]
000000014068ab82  394808               cmp      dword ptr [rax + 8], ecx
000000014068ab85  0f85f8010000         jne      0x14068ad83
000000014068ab8b  41b802000000         mov      r8d, 2
000000014068ab91  488d5770             lea      rdx, [rdi + 0x70]
000000014068ab95  488bc8               mov      rcx, rax
000000014068ab98  e8034a6100           call     0x140c9f5a0
000000014068ab9d  84c0                 test     al, al
000000014068ab9f  0f84de010000         je       0x14068ad83
000000014068aba5  498b5f08             mov      rbx, qword ptr [r15 + 8]
000000014068aba9  4c8d4c2428           lea      r9, [rsp + 0x28]
000000014068abae  8bb7e0040000         mov      esi, dword ptr [rdi + 0x4e0]
000000014068abb4  4c8d442424           lea      r8, [rsp + 0x24]
000000014068abb9  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014068abc3  488d542438           lea      rdx, [rsp + 0x38]
000000014068abc8  4803d8               add      rbx, rax
000000014068abcb  488d4c2440           lea      rcx, [rsp + 0x40]
000000014068abd0  48c1cb22             ror      rbx, 0x22
000000014068abd4  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014068abde  4833d8               xor      rbx, rax
000000014068abe1  48c1cb2b             ror      rbx, 0x2b
000000014068abe5  e8b66c5d00           call     0x140c618a0
000000014068abea  8b542428             mov      edx, dword ptr [rsp + 0x28]
000000014068abee  49b85555555555555555 movabs   r8, 0x5555555555555555
000000014068abf8  8b4c2424             mov      ecx, dword ptr [rsp + 0x24]
000000014068abfc  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
000000014068ac01  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
000000014068ac09  4c23f0               and      r14, rax
000000014068ac0c  49d3ee               shr      r14, cl
000000014068ac0f  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
000000014068ac14  4823c8               and      rcx, rax
000000014068ac17  488bc1               mov      rax, rcx
000000014068ac1a  48d1e8               shr      rax, 1
000000014068ac1d  4923c0               and      rax, r8
000000014068ac20  49b83333333333333333 movabs   r8, 0x3333333333333333
000000014068ac2a  482bc8               sub      rcx, rax
000000014068ac2d  488bc1               mov      rax, rcx
000000014068ac30  4923c8               and      rcx, r8
000000014068ac33  48c1e802             shr      rax, 2
000000014068ac37  4923c0               and      rax, r8
000000014068ac3a  4803c1               add      rax, rcx
000000014068ac3d  488bc8               mov      rcx, rax
000000014068ac40  48c1e904             shr      rcx, 4
000000014068ac44  4803c8               add      rcx, rax
000000014068ac47  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014068ac51  4823c8               and      rcx, rax
000000014068ac54  48b80101010101010101 movabs   rax, 0x101010101010101
000000014068ac5e  480fafc8             imul     rcx, rax
000000014068ac62  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
000000014068ac6a  48c1e938             shr      rcx, 0x38
000000014068ac6e  4803c8               add      rcx, rax
000000014068ac71  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014068ac78  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014068ac7c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014068ac86  48c1ca38             ror      rdx, 0x38
000000014068ac8a  488d4c2430           lea      rcx, [rsp + 0x30]
000000014068ac8f  4803d0               add      rdx, rax
000000014068ac92  488b05ffe84e03       mov      rax, qword ptr [rip + 0x34ee8ff]
000000014068ac99  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014068aca0  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014068acaa  4833d0               xor      rdx, rax
000000014068acad  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014068acb7  482bd0               sub      rdx, rax
000000014068acba  0fb60532d41b03       movzx    eax, byte ptr [rip + 0x31bd432]
000000014068acc1  4833d0               xor      rdx, rax
000000014068acc4  4889542430           mov      qword ptr [rsp + 0x30], rdx
000000014068acc9  e87287ebff           call     0x140543440
000000014068acce  6690                 nop      
000000014068acd0  7e0a                 jle      0x14068acdc
000000014068acd2  8af6                 mov      dh, dh
000000014068acd4  7f30                 jg       0x14068ad06
000000014068acd6  90                   nop      
000000014068acd7  90                   nop      
000000014068acd8  81e9a7017e03         sub      ecx, 0x37e01a7
000000014068acde  c7c708907e0f         mov      edi, 0xf7e9008
000000014068ace4  80efbc               sub      bh, 0xbc
000000014068ace7  5e                   pop      rsi
000000014068ace8  80ef74               sub      bh, 0x74
000000014068aceb  7d41                 jge      0x14068ad2e
000000014068aced  5e                   pop      rsi
000000014068acee  55                   push     rbp
000000014068acef  c7c0ba407e16         mov      eax, 0x167e40ba
000000014068acf5  80ebc9               sub      bl, 0xc9
000000014068acf8  0f827f0f0100         jb       0x14069bc7d
000000014068acfe  0f8161550000         jno      0x140690265
000000014068ad04  69aa86c97ff08f488b44 imul     ebp, dword ptr [rdx - 0xf80367a], 0x448b488f
000000014068ad0e  2430                 and      al, 0x30
000000014068ad10  41f7de               neg      r14d
000000014068ad13  488bc8               mov      rcx, rax
000000014068ad16  48c1e815             shr      rax, 0x15
000000014068ad1a  48c1e12b             shl      rcx, 0x2b
000000014068ad1e  480bc8               or       rcx, rax
000000014068ad21  4963c6               movsxd   rax, r14d
000000014068ad24  4823c8               and      rcx, rax
000000014068ad27  7423                 je       0x14068ad4c
000000014068ad29  448b8190160000       mov      r8d, dword ptr [rcx + 0x1690]
000000014068ad30  4183f8ff             cmp      r8d, -1
000000014068ad34  7416                 je       0x14068ad4c
000000014068ad36  8bc6                 mov      eax, esi
000000014068ad38  2b05129a1c03         sub      eax, dword ptr [rip + 0x31c9a12]
000000014068ad3e  443bc0               cmp      r8d, eax
000000014068ad41  440f4cc0             cmovl    r8d, eax
000000014068ad45  443bc6               cmp      r8d, esi
000000014068ad48  410f42f0             cmovb    esi, r8d
000000014068ad4c  8bd6                 mov      edx, esi
000000014068ad4e  498bcf               mov      rcx, r15
000000014068ad51  e86abd6100           call     0x140ca6ac0
000000014068ad56  c787e004000000000000 mov      dword ptr [rdi + 0x4e0], 0
000000014068ad60  32c0                 xor      al, al
000000014068ad62  488b8dc0030000       mov      rcx, qword ptr [rbp + 0x3c0]
000000014068ad69  4833cc               xor      rcx, rsp
000000014068ad6c  e8cf8f0302           call     0x1426c3d40
000000014068ad71  4881c4d0040000       add      rsp, 0x4d0
000000014068ad78  415f                 pop      r15
000000014068ad7a  415e                 pop      r14
000000014068ad7c  415c                 pop      r12
000000014068ad7e  5f                   pop      rdi
000000014068ad7f  5e                   pop      rsi
000000014068ad80  5b                   pop      rbx
000000014068ad81  5d                   pop      rbp
000000014068ad82  c3                   ret      
000000014068ad83  8b055fd3af03         mov      eax, dword ptr [rip + 0x3afd35f]
000000014068ad89  8b97c0040000         mov      edx, dword ptr [rdi + 0x4c0]
000000014068ad8f  3bd0                 cmp      edx, eax
000000014068ad91  7434                 je       0x14068adc7
000000014068ad93  81e2ffffff1f         and      edx, 0x1fffffff
000000014068ad99  81faffffff1f         cmp      edx, 0x1fffffff
000000014068ad9f  7426                 je       0x14068adc7
000000014068ada1  488d9fb0000000       lea      rbx, [rdi + 0xb0]
000000014068ada8  803b00               cmp      byte ptr [rbx], 0
000000014068adab  7521                 jne      0x14068adce
000000014068adad  488d9760040000       lea      rdx, [rdi + 0x460]
000000014068adb4  488d4f70             lea      rcx, [rdi + 0x70]
000000014068adb8  e883396100           call     0x140c9e740
000000014068adbd  8803                 mov      byte ptr [rbx], al
000000014068adbf  8b0523d3af03         mov      eax, dword ptr [rip + 0x3afd323]
000000014068adc5  eb07                 jmp      0x14068adce
000000014068adc7  488d9fb0000000       lea      rbx, [rdi + 0xb0]
000000014068adce  8b8fc0040000         mov      ecx, dword ptr [rdi + 0x4c0]
000000014068add4  3bc8                 cmp      ecx, eax
000000014068add6  7417                 je       0x14068adef
000000014068add8  81e1ffffff1f         and      ecx, 0x1fffffff
000000014068adde  81f9ffffff1f         cmp      ecx, 0x1fffffff
000000014068ade4  7409                 je       0x14068adef
000000014068ade6  803b00               cmp      byte ptr [rbx], 0
000000014068ade9  0f8471ffffff         je       0x14068ad60
000000014068adef  c7476001000000       mov      dword ptr [rdi + 0x60], 1
000000014068adf6  b001                 mov      al, 1
000000014068adf8  e965ffffff           jmp      0x14068ad62
