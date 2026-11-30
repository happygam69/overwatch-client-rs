; 0x140ca6ac0..0x140ca6e1a linear .pdata disassembly
0000000140ca6ac0  4c8bdc               mov      r11, rsp
0000000140ca6ac3  56                   push     rsi
0000000140ca6ac4  4881ec10020000       sub      rsp, 0x210
0000000140ca6acb  488b056ef4e102       mov      rax, qword ptr [rip + 0x2e1f46e]
0000000140ca6ad2  4833c4               xor      rax, rsp
0000000140ca6ad5  48898424e0010000     mov      qword ptr [rsp + 0x1e0], rax
0000000140ca6add  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140ca6ae1  488bf1               mov      rsi, rcx
0000000140ca6ae4  8b9998060000         mov      ebx, dword ptr [rcx + 0x698]
0000000140ca6aea  83eb01               sub      ebx, 1
0000000140ca6aed  49897b20             mov      qword ptr [r11 + 0x20], rdi
0000000140ca6af1  4d8973e0             mov      qword ptr [r11 - 0x20], r14
0000000140ca6af5  89542424             mov      dword ptr [rsp + 0x24], edx
0000000140ca6af9  784d                 js       0x140ca6b48
0000000140ca6afb  4863c3               movsxd   rax, ebx
0000000140ca6afe  488d3c40             lea      rdi, [rax + rax*2]
0000000140ca6b02  48c1e704             shl      rdi, 4
0000000140ca6b06  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140ca6b10  488b8e90060000       mov      rcx, qword ptr [rsi + 0x690]
0000000140ca6b17  39540f20             cmp      dword ptr [rdi + rcx + 0x20], edx
0000000140ca6b1b  7322                 jae      0x140ca6b3f
0000000140ca6b1d  488b4c0f28           mov      rcx, qword ptr [rdi + rcx + 0x28]
0000000140ca6b22  e8798c8dff           call     0x14057f7a0
0000000140ca6b27  448bc3               mov      r8d, ebx
0000000140ca6b2a  488d542428           lea      rdx, [rsp + 0x28]
0000000140ca6b2f  488d8e90060000       lea      rcx, [rsi + 0x690]
0000000140ca6b36  e805210000           call     0x140ca8c40
0000000140ca6b3b  8b542424             mov      edx, dword ptr [rsp + 0x24]
0000000140ca6b3f  4883ef30             sub      rdi, 0x30
0000000140ca6b43  83eb01               sub      ebx, 1
0000000140ca6b46  79c8                 jns      0x140ca6b10
0000000140ca6b48  8b9e78080000         mov      ebx, dword ptr [rsi + 0x878]
0000000140ca6b4e  32c0                 xor      al, al
0000000140ca6b50  83eb01               sub      ebx, 1
0000000140ca6b53  88442420             mov      byte ptr [rsp + 0x20], al
0000000140ca6b57  783f                 js       0x140ca6b98
0000000140ca6b59  4863c3               movsxd   rax, ebx
0000000140ca6b5c  486bf838             imul     rdi, rax, 0x38
0000000140ca6b60  488b8670080000       mov      rax, qword ptr [rsi + 0x870]
0000000140ca6b67  39540720             cmp      dword ptr [rdi + rax + 0x20], edx
0000000140ca6b6b  731d                 jae      0x140ca6b8a
0000000140ca6b6d  41b801000000         mov      r8d, 1
0000000140ca6b73  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140ca6b78  8bd3                 mov      edx, ebx
0000000140ca6b7a  488d8e70080000       lea      rcx, [rsi + 0x870]
0000000140ca6b81  e88afaffff           call     0x140ca6610
0000000140ca6b86  8b542424             mov      edx, dword ptr [rsp + 0x24]
0000000140ca6b8a  4883ef38             sub      rdi, 0x38
0000000140ca6b8e  83eb01               sub      ebx, 1
0000000140ca6b91  79cd                 jns      0x140ca6b60
0000000140ca6b93  0fb6442420           movzx    eax, byte ptr [rsp + 0x20]
0000000140ca6b98  8b9e68090000         mov      ebx, dword ptr [rsi + 0x968]
0000000140ca6b9e  83eb01               sub      ebx, 1
0000000140ca6ba1  7845                 js       0x140ca6be8
0000000140ca6ba3  4863fb               movsxd   rdi, ebx
0000000140ca6ba6  48c1e706             shl      rdi, 6
0000000140ca6baa  660f1f440000         nop      word ptr [rax + rax]
0000000140ca6bb0  488b8660090000       mov      rax, qword ptr [rsi + 0x960]
0000000140ca6bb7  39540720             cmp      dword ptr [rdi + rax + 0x20], edx
0000000140ca6bbb  731d                 jae      0x140ca6bda
0000000140ca6bbd  41b801000000         mov      r8d, 1
0000000140ca6bc3  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140ca6bc8  8bd3                 mov      edx, ebx
0000000140ca6bca  488d8e60090000       lea      rcx, [rsi + 0x960]
0000000140ca6bd1  e89afcffff           call     0x140ca6870
0000000140ca6bd6  8b542424             mov      edx, dword ptr [rsp + 0x24]
0000000140ca6bda  4883ef40             sub      rdi, 0x40
0000000140ca6bde  83eb01               sub      ebx, 1
0000000140ca6be1  79cd                 jns      0x140ca6bb0
0000000140ca6be3  0fb6442420           movzx    eax, byte ptr [rsp + 0x20]
0000000140ca6be8  448bb6780a0000       mov      r14d, dword ptr [rsi + 0xa78]
0000000140ca6bef  4183ee01             sub      r14d, 1
0000000140ca6bf3  0f88e1010000         js       0x140ca6dda
0000000140ca6bf9  4889ac2430020000     mov      qword ptr [rsp + 0x230], rbp
0000000140ca6c01  4c89a42408020000     mov      qword ptr [rsp + 0x208], r12
0000000140ca6c09  4c89ac2400020000     mov      qword ptr [rsp + 0x200], r13
0000000140ca6c11  4963c6               movsxd   rax, r14d
0000000140ca6c14  4c89bc24f0010000     mov      qword ptr [rsp + 0x1f0], r15
0000000140ca6c1c  4c69e888010000       imul     r13, rax, 0x188
0000000140ca6c23  488b8e700a0000       mov      rcx, qword ptr [rsi + 0xa70]
0000000140ca6c2a  4903cd               add      rcx, r13
0000000140ca6c2d  395120               cmp      dword ptr [rcx + 0x20], edx
0000000140ca6c30  0f836e010000         jae      0x140ca6da4
0000000140ca6c36  488bd1               mov      rdx, rcx
0000000140ca6c39  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140ca6c3e  488d4c2458           lea      rcx, [rsp + 0x58]
0000000140ca6c43  e8c8d0ffff           call     0x140ca3d10
0000000140ca6c48  488bae700a0000       mov      rbp, qword ptr [rsi + 0xa70]
0000000140ca6c4f  8b86780a0000         mov      eax, dword ptr [rsi + 0xa78]
0000000140ca6c55  4903ed               add      rbp, r13
0000000140ca6c58  412bc6               sub      eax, r14d
0000000140ca6c5b  ffc8                 dec      eax
0000000140ca6c5d  4c63e0               movsxd   r12, eax
0000000140ca6c60  4c8dbd88010000       lea      r15, [rbp + 0x188]
0000000140ca6c67  493bef               cmp      rbp, r15
0000000140ca6c6a  0f84f3000000         je       0x140ca6d63
0000000140ca6c70  85c0                 test     eax, eax
0000000140ca6c72  0f84eb000000         je       0x140ca6d63
0000000140ca6c78  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140ca6c80  498bd7               mov      rdx, r15
0000000140ca6c83  488bcd               mov      rcx, rbp
0000000140ca6c86  498bdf               mov      rbx, r15
0000000140ca6c89  488bfd               mov      rdi, rbp
0000000140ca6c8c  4981c788010000       add      r15, 0x188
0000000140ca6c93  4881c588010000       add      rbp, 0x188
0000000140ca6c9a  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140ca6c9d  488d5228             lea      rdx, [rdx + 0x28]
0000000140ca6ca1  894108               mov      dword ptr [rcx + 8], eax
0000000140ca6ca4  488d4928             lea      rcx, [rcx + 0x28]
0000000140ca6ca8  488b42e8             mov      rax, qword ptr [rdx - 0x18]
0000000140ca6cac  488941e8             mov      qword ptr [rcx - 0x18], rax
0000000140ca6cb0  8b42f0               mov      eax, dword ptr [rdx - 0x10]
0000000140ca6cb3  8941f0               mov      dword ptr [rcx - 0x10], eax
0000000140ca6cb6  8b42f4               mov      eax, dword ptr [rdx - 0xc]
0000000140ca6cb9  8941f4               mov      dword ptr [rcx - 0xc], eax
0000000140ca6cbc  8b42f8               mov      eax, dword ptr [rdx - 8]
0000000140ca6cbf  8941f8               mov      dword ptr [rcx - 8], eax
0000000140ca6cc2  e8b9d9ffff           call     0x140ca4680
0000000140ca6cc7  0fb68358010000       movzx    eax, byte ptr [rbx + 0x158]
0000000140ca6cce  888758010000         mov      byte ptr [rdi + 0x158], al
0000000140ca6cd4  0fb68359010000       movzx    eax, byte ptr [rbx + 0x159]
0000000140ca6cdb  888759010000         mov      byte ptr [rdi + 0x159], al
0000000140ca6ce1  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000140ca6ce7  89875c010000         mov      dword ptr [rdi + 0x15c], eax
0000000140ca6ced  8b8360010000         mov      eax, dword ptr [rbx + 0x160]
0000000140ca6cf3  898760010000         mov      dword ptr [rdi + 0x160], eax
0000000140ca6cf9  8b8364010000         mov      eax, dword ptr [rbx + 0x164]
0000000140ca6cff  898764010000         mov      dword ptr [rdi + 0x164], eax
0000000140ca6d05  8b8368010000         mov      eax, dword ptr [rbx + 0x168]
0000000140ca6d0b  898768010000         mov      dword ptr [rdi + 0x168], eax
0000000140ca6d11  8b836c010000         mov      eax, dword ptr [rbx + 0x16c]
0000000140ca6d17  89876c010000         mov      dword ptr [rdi + 0x16c], eax
0000000140ca6d1d  8b8370010000         mov      eax, dword ptr [rbx + 0x170]
0000000140ca6d23  898770010000         mov      dword ptr [rdi + 0x170], eax
0000000140ca6d29  8b8374010000         mov      eax, dword ptr [rbx + 0x174]
0000000140ca6d2f  898774010000         mov      dword ptr [rdi + 0x174], eax
0000000140ca6d35  8b8378010000         mov      eax, dword ptr [rbx + 0x178]
0000000140ca6d3b  898778010000         mov      dword ptr [rdi + 0x178], eax
0000000140ca6d41  8b837c010000         mov      eax, dword ptr [rbx + 0x17c]
0000000140ca6d47  89877c010000         mov      dword ptr [rdi + 0x17c], eax
0000000140ca6d4d  8b8380010000         mov      eax, dword ptr [rbx + 0x180]
0000000140ca6d53  898780010000         mov      dword ptr [rdi + 0x180], eax
0000000140ca6d59  4983ec01             sub      r12, 1
0000000140ca6d5d  0f851dffffff         jne      0x140ca6c80
0000000140ca6d63  486386780a0000       movsxd   rax, dword ptr [rsi + 0xa78]
0000000140ca6d6a  4869f888010000       imul     rdi, rax, 0x188
0000000140ca6d71  4803be700a0000       add      rdi, qword ptr [rsi + 0xa70]
0000000140ca6d78  488d9f78feffff       lea      rbx, [rdi - 0x188]
0000000140ca6d7f  483bdf               cmp      rbx, rdi
0000000140ca6d82  7416                 je       0x140ca6d9a
0000000140ca6d84  488b03               mov      rax, qword ptr [rbx]
0000000140ca6d87  33d2                 xor      edx, edx
0000000140ca6d89  488bcb               mov      rcx, rbx
0000000140ca6d8c  ff10                 call     qword ptr [rax]
0000000140ca6d8e  4881c388010000       add      rbx, 0x188
0000000140ca6d95  483bdf               cmp      rbx, rdi
0000000140ca6d98  75ea                 jne      0x140ca6d84
0000000140ca6d9a  ff8e780a0000         dec      dword ptr [rsi + 0xa78]
0000000140ca6da0  8b542424             mov      edx, dword ptr [rsp + 0x24]
0000000140ca6da4  4981ed88010000       sub      r13, 0x188
0000000140ca6dab  4183ee01             sub      r14d, 1
0000000140ca6daf  0f896efeffff         jns      0x140ca6c23
0000000140ca6db5  4c8bbc24f0010000     mov      r15, qword ptr [rsp + 0x1f0]
0000000140ca6dbd  4c8bac2400020000     mov      r13, qword ptr [rsp + 0x200]
0000000140ca6dc5  4c8ba42408020000     mov      r12, qword ptr [rsp + 0x208]
0000000140ca6dcd  488bac2430020000     mov      rbp, qword ptr [rsp + 0x230]
0000000140ca6dd5  0fb6442420           movzx    eax, byte ptr [rsp + 0x20]
0000000140ca6dda  4c8bb424f8010000     mov      r14, qword ptr [rsp + 0x1f8]
0000000140ca6de2  488bbc2438020000     mov      rdi, qword ptr [rsp + 0x238]
0000000140ca6dea  488b9c2428020000     mov      rbx, qword ptr [rsp + 0x228]
0000000140ca6df2  84c0                 test     al, al
0000000140ca6df4  740b                 je       0x140ca6e01
0000000140ca6df6  488b06               mov      rax, qword ptr [rsi]
0000000140ca6df9  b201                 mov      dl, 1
0000000140ca6dfb  488bce               mov      rcx, rsi
0000000140ca6dfe  ff5068               call     qword ptr [rax + 0x68]
0000000140ca6e01  488b8c24e0010000     mov      rcx, qword ptr [rsp + 0x1e0]
0000000140ca6e09  4833cc               xor      rcx, rsp
0000000140ca6e0c  e82fcfa101           call     0x1426c3d40
0000000140ca6e11  4881c410020000       add      rsp, 0x210
0000000140ca6e18  5e                   pop      rsi
0000000140ca6e19  c3                   ret      
