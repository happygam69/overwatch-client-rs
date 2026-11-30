; 0x140ca6870..0x140ca6aaf linear .pdata disassembly
0000000140ca6870  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca6875  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140ca687a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140ca687f  57                   push     rdi
0000000140ca6880  4883ec20             sub      rsp, 0x20
0000000140ca6884  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca6887  488bf1               mov      rsi, rcx
0000000140ca688a  2bc2                 sub      eax, edx
0000000140ca688c  4963e8               movsxd   rbp, r8d
0000000140ca688f  4863d2               movsxd   rdx, edx
0000000140ca6892  2bc5                 sub      eax, ebp
0000000140ca6894  4c63c8               movsxd   r9, eax
0000000140ca6897  488d0c2a             lea      rcx, [rdx + rbp]
0000000140ca689b  48c1e206             shl      rdx, 6
0000000140ca689f  480316               add      rdx, qword ptr [rsi]
0000000140ca68a2  48c1e106             shl      rcx, 6
0000000140ca68a6  48030e               add      rcx, qword ptr [rsi]
0000000140ca68a9  483bd1               cmp      rdx, rcx
0000000140ca68ac  0f84b5010000         je       0x140ca6a67
0000000140ca68b2  4983f904             cmp      r9, 4
0000000140ca68b6  0f825c010000         jb       0x140ca6a18
0000000140ca68bc  4d8d41fc             lea      r8, [r9 - 4]
0000000140ca68c0  49c1e802             shr      r8, 2
0000000140ca68c4  49ffc0               inc      r8
0000000140ca68c7  496bc0fc             imul     rax, r8, -4
0000000140ca68cb  4c03c8               add      r9, rax
0000000140ca68ce  6690                 nop      
0000000140ca68d0  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca68d3  894208               mov      dword ptr [rdx + 8], eax
0000000140ca68d6  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000140ca68da  48894210             mov      qword ptr [rdx + 0x10], rax
0000000140ca68de  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140ca68e1  894218               mov      dword ptr [rdx + 0x18], eax
0000000140ca68e4  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140ca68e7  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140ca68ea  8b4120               mov      eax, dword ptr [rcx + 0x20]
0000000140ca68ed  894220               mov      dword ptr [rdx + 0x20], eax
0000000140ca68f0  8b4128               mov      eax, dword ptr [rcx + 0x28]
0000000140ca68f3  894228               mov      dword ptr [rdx + 0x28], eax
0000000140ca68f6  8b412c               mov      eax, dword ptr [rcx + 0x2c]
0000000140ca68f9  89422c               mov      dword ptr [rdx + 0x2c], eax
0000000140ca68fc  0f104130             movups   xmm0, xmmword ptr [rcx + 0x30]
0000000140ca6900  0f114230             movups   xmmword ptr [rdx + 0x30], xmm0
0000000140ca6904  8b4148               mov      eax, dword ptr [rcx + 0x48]
0000000140ca6907  894248               mov      dword ptr [rdx + 0x48], eax
0000000140ca690a  488b4150             mov      rax, qword ptr [rcx + 0x50]
0000000140ca690e  48894250             mov      qword ptr [rdx + 0x50], rax
0000000140ca6912  8b4158               mov      eax, dword ptr [rcx + 0x58]
0000000140ca6915  894258               mov      dword ptr [rdx + 0x58], eax
0000000140ca6918  8b415c               mov      eax, dword ptr [rcx + 0x5c]
0000000140ca691b  89425c               mov      dword ptr [rdx + 0x5c], eax
0000000140ca691e  8b4160               mov      eax, dword ptr [rcx + 0x60]
0000000140ca6921  894260               mov      dword ptr [rdx + 0x60], eax
0000000140ca6924  8b4168               mov      eax, dword ptr [rcx + 0x68]
0000000140ca6927  894268               mov      dword ptr [rdx + 0x68], eax
0000000140ca692a  8b416c               mov      eax, dword ptr [rcx + 0x6c]
0000000140ca692d  89426c               mov      dword ptr [rdx + 0x6c], eax
0000000140ca6930  0f104170             movups   xmm0, xmmword ptr [rcx + 0x70]
0000000140ca6934  0f114270             movups   xmmword ptr [rdx + 0x70], xmm0
0000000140ca6938  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
0000000140ca693e  898288000000         mov      dword ptr [rdx + 0x88], eax
0000000140ca6944  488b8190000000       mov      rax, qword ptr [rcx + 0x90]
0000000140ca694b  48898290000000       mov      qword ptr [rdx + 0x90], rax
0000000140ca6952  8b8198000000         mov      eax, dword ptr [rcx + 0x98]
0000000140ca6958  898298000000         mov      dword ptr [rdx + 0x98], eax
0000000140ca695e  8b819c000000         mov      eax, dword ptr [rcx + 0x9c]
0000000140ca6964  89829c000000         mov      dword ptr [rdx + 0x9c], eax
0000000140ca696a  8b81a0000000         mov      eax, dword ptr [rcx + 0xa0]
0000000140ca6970  8982a0000000         mov      dword ptr [rdx + 0xa0], eax
0000000140ca6976  8b81a8000000         mov      eax, dword ptr [rcx + 0xa8]
0000000140ca697c  8982a8000000         mov      dword ptr [rdx + 0xa8], eax
0000000140ca6982  8b81ac000000         mov      eax, dword ptr [rcx + 0xac]
0000000140ca6988  8982ac000000         mov      dword ptr [rdx + 0xac], eax
0000000140ca698e  0f1081b0000000       movups   xmm0, xmmword ptr [rcx + 0xb0]
0000000140ca6995  0f1182b0000000       movups   xmmword ptr [rdx + 0xb0], xmm0
0000000140ca699c  8b81c8000000         mov      eax, dword ptr [rcx + 0xc8]
0000000140ca69a2  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000140ca69a8  488b81d0000000       mov      rax, qword ptr [rcx + 0xd0]
0000000140ca69af  488982d0000000       mov      qword ptr [rdx + 0xd0], rax
0000000140ca69b6  8b81d8000000         mov      eax, dword ptr [rcx + 0xd8]
0000000140ca69bc  8982d8000000         mov      dword ptr [rdx + 0xd8], eax
0000000140ca69c2  8b81dc000000         mov      eax, dword ptr [rcx + 0xdc]
0000000140ca69c8  8982dc000000         mov      dword ptr [rdx + 0xdc], eax
0000000140ca69ce  8b81e0000000         mov      eax, dword ptr [rcx + 0xe0]
0000000140ca69d4  8982e0000000         mov      dword ptr [rdx + 0xe0], eax
0000000140ca69da  8b81e8000000         mov      eax, dword ptr [rcx + 0xe8]
0000000140ca69e0  8982e8000000         mov      dword ptr [rdx + 0xe8], eax
0000000140ca69e6  8b81ec000000         mov      eax, dword ptr [rcx + 0xec]
0000000140ca69ec  8982ec000000         mov      dword ptr [rdx + 0xec], eax
0000000140ca69f2  0f1081f0000000       movups   xmm0, xmmword ptr [rcx + 0xf0]
0000000140ca69f9  4881c100010000       add      rcx, 0x100
0000000140ca6a00  0f1182f0000000       movups   xmmword ptr [rdx + 0xf0], xmm0
0000000140ca6a07  4881c200010000       add      rdx, 0x100
0000000140ca6a0e  4983e801             sub      r8, 1
0000000140ca6a12  0f85b8feffff         jne      0x140ca68d0
0000000140ca6a18  4d85c9               test     r9, r9
0000000140ca6a1b  744a                 je       0x140ca6a67
0000000140ca6a1d  4883c110             add      rcx, 0x10
0000000140ca6a21  4883c210             add      rdx, 0x10
0000000140ca6a25  8b41f8               mov      eax, dword ptr [rcx - 8]
0000000140ca6a28  488d4940             lea      rcx, [rcx + 0x40]
0000000140ca6a2c  8942f8               mov      dword ptr [rdx - 8], eax
0000000140ca6a2f  488d5240             lea      rdx, [rdx + 0x40]
0000000140ca6a33  488b41c0             mov      rax, qword ptr [rcx - 0x40]
0000000140ca6a37  488942c0             mov      qword ptr [rdx - 0x40], rax
0000000140ca6a3b  8b41c8               mov      eax, dword ptr [rcx - 0x38]
0000000140ca6a3e  8942c8               mov      dword ptr [rdx - 0x38], eax
0000000140ca6a41  8b41cc               mov      eax, dword ptr [rcx - 0x34]
0000000140ca6a44  8942cc               mov      dword ptr [rdx - 0x34], eax
0000000140ca6a47  8b41d0               mov      eax, dword ptr [rcx - 0x30]
0000000140ca6a4a  8942d0               mov      dword ptr [rdx - 0x30], eax
0000000140ca6a4d  8b41d8               mov      eax, dword ptr [rcx - 0x28]
0000000140ca6a50  8942d8               mov      dword ptr [rdx - 0x28], eax
0000000140ca6a53  8b41dc               mov      eax, dword ptr [rcx - 0x24]
0000000140ca6a56  8942dc               mov      dword ptr [rdx - 0x24], eax
0000000140ca6a59  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000140ca6a5d  0f1142e0             movups   xmmword ptr [rdx - 0x20], xmm0
0000000140ca6a61  4983e901             sub      r9, 1
0000000140ca6a65  75be                 jne      0x140ca6a25
0000000140ca6a67  48637e08             movsxd   rdi, dword ptr [rsi + 8]
0000000140ca6a6b  488bdf               mov      rbx, rdi
0000000140ca6a6e  48c1e706             shl      rdi, 6
0000000140ca6a72  48033e               add      rdi, qword ptr [rsi]
0000000140ca6a75  482bdd               sub      rbx, rbp
0000000140ca6a78  48c1e306             shl      rbx, 6
0000000140ca6a7c  48031e               add      rbx, qword ptr [rsi]
0000000140ca6a7f  483bdf               cmp      rbx, rdi
0000000140ca6a82  7413                 je       0x140ca6a97
0000000140ca6a84  488b03               mov      rax, qword ptr [rbx]
0000000140ca6a87  33d2                 xor      edx, edx
0000000140ca6a89  488bcb               mov      rcx, rbx
0000000140ca6a8c  ff10                 call     qword ptr [rax]
0000000140ca6a8e  4883c340             add      rbx, 0x40
0000000140ca6a92  483bdf               cmp      rbx, rdi
0000000140ca6a95  75ed                 jne      0x140ca6a84
0000000140ca6a97  296e08               sub      dword ptr [rsi + 8], ebp
0000000140ca6a9a  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140ca6a9f  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140ca6aa4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca6aa9  4883c420             add      rsp, 0x20
0000000140ca6aad  5f                   pop      rdi
0000000140ca6aae  c3                   ret      
