; 0x140ca6610..0x140ca686b linear .pdata disassembly
0000000140ca6610  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca6615  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140ca661a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140ca661f  57                   push     rdi
0000000140ca6620  4883ec20             sub      rsp, 0x20
0000000140ca6624  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca6627  488bf1               mov      rsi, rcx
0000000140ca662a  2bc2                 sub      eax, edx
0000000140ca662c  4963e8               movsxd   rbp, r8d
0000000140ca662f  4863d2               movsxd   rdx, edx
0000000140ca6632  2bc5                 sub      eax, ebp
0000000140ca6634  4c63d0               movsxd   r10, eax
0000000140ca6637  488d042a             lea      rax, [rdx + rbp]
0000000140ca663b  486bc838             imul     rcx, rax, 0x38
0000000140ca663f  486bd238             imul     rdx, rdx, 0x38
0000000140ca6643  48030e               add      rcx, qword ptr [rsi]
0000000140ca6646  480316               add      rdx, qword ptr [rsi]
0000000140ca6649  483bd1               cmp      rdx, rcx
0000000140ca664c  0f84cf010000         je       0x140ca6821
0000000140ca6652  4983fa04             cmp      r10, 4
0000000140ca6656  0f8272010000         jb       0x140ca67ce
0000000140ca665c  4d8d42fc             lea      r8, [r10 - 4]
0000000140ca6660  49c1e802             shr      r8, 2
0000000140ca6664  49ffc0               inc      r8
0000000140ca6667  496bc0fc             imul     rax, r8, -4
0000000140ca666b  4c03d0               add      r10, rax
0000000140ca666e  6690                 nop      
0000000140ca6670  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140ca6673  894208               mov      dword ptr [rdx + 8], eax
0000000140ca6676  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000140ca667a  48894210             mov      qword ptr [rdx + 0x10], rax
0000000140ca667e  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140ca6681  894218               mov      dword ptr [rdx + 0x18], eax
0000000140ca6684  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140ca6687  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140ca668a  8b4120               mov      eax, dword ptr [rcx + 0x20]
0000000140ca668d  894220               mov      dword ptr [rdx + 0x20], eax
0000000140ca6690  8b4128               mov      eax, dword ptr [rcx + 0x28]
0000000140ca6693  894228               mov      dword ptr [rdx + 0x28], eax
0000000140ca6696  8b412c               mov      eax, dword ptr [rcx + 0x2c]
0000000140ca6699  89422c               mov      dword ptr [rdx + 0x2c], eax
0000000140ca669c  8b4130               mov      eax, dword ptr [rcx + 0x30]
0000000140ca669f  894230               mov      dword ptr [rdx + 0x30], eax
0000000140ca66a2  8b4134               mov      eax, dword ptr [rcx + 0x34]
0000000140ca66a5  894234               mov      dword ptr [rdx + 0x34], eax
0000000140ca66a8  8b4140               mov      eax, dword ptr [rcx + 0x40]
0000000140ca66ab  894240               mov      dword ptr [rdx + 0x40], eax
0000000140ca66ae  488b4148             mov      rax, qword ptr [rcx + 0x48]
0000000140ca66b2  48894248             mov      qword ptr [rdx + 0x48], rax
0000000140ca66b6  8b4150               mov      eax, dword ptr [rcx + 0x50]
0000000140ca66b9  894250               mov      dword ptr [rdx + 0x50], eax
0000000140ca66bc  8b4154               mov      eax, dword ptr [rcx + 0x54]
0000000140ca66bf  894254               mov      dword ptr [rdx + 0x54], eax
0000000140ca66c2  8b4158               mov      eax, dword ptr [rcx + 0x58]
0000000140ca66c5  894258               mov      dword ptr [rdx + 0x58], eax
0000000140ca66c8  8b4160               mov      eax, dword ptr [rcx + 0x60]
0000000140ca66cb  894260               mov      dword ptr [rdx + 0x60], eax
0000000140ca66ce  8b4164               mov      eax, dword ptr [rcx + 0x64]
0000000140ca66d1  894264               mov      dword ptr [rdx + 0x64], eax
0000000140ca66d4  8b4168               mov      eax, dword ptr [rcx + 0x68]
0000000140ca66d7  894268               mov      dword ptr [rdx + 0x68], eax
0000000140ca66da  8b416c               mov      eax, dword ptr [rcx + 0x6c]
0000000140ca66dd  89426c               mov      dword ptr [rdx + 0x6c], eax
0000000140ca66e0  8b4178               mov      eax, dword ptr [rcx + 0x78]
0000000140ca66e3  894278               mov      dword ptr [rdx + 0x78], eax
0000000140ca66e6  488b8180000000       mov      rax, qword ptr [rcx + 0x80]
0000000140ca66ed  48898280000000       mov      qword ptr [rdx + 0x80], rax
0000000140ca66f4  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
0000000140ca66fa  898288000000         mov      dword ptr [rdx + 0x88], eax
0000000140ca6700  8b818c000000         mov      eax, dword ptr [rcx + 0x8c]
0000000140ca6706  89828c000000         mov      dword ptr [rdx + 0x8c], eax
0000000140ca670c  8b8190000000         mov      eax, dword ptr [rcx + 0x90]
0000000140ca6712  898290000000         mov      dword ptr [rdx + 0x90], eax
0000000140ca6718  8b8198000000         mov      eax, dword ptr [rcx + 0x98]
0000000140ca671e  898298000000         mov      dword ptr [rdx + 0x98], eax
0000000140ca6724  8b819c000000         mov      eax, dword ptr [rcx + 0x9c]
0000000140ca672a  89829c000000         mov      dword ptr [rdx + 0x9c], eax
0000000140ca6730  8b81a0000000         mov      eax, dword ptr [rcx + 0xa0]
0000000140ca6736  8982a0000000         mov      dword ptr [rdx + 0xa0], eax
0000000140ca673c  8b81a4000000         mov      eax, dword ptr [rcx + 0xa4]
0000000140ca6742  8982a4000000         mov      dword ptr [rdx + 0xa4], eax
0000000140ca6748  8b81b0000000         mov      eax, dword ptr [rcx + 0xb0]
0000000140ca674e  8982b0000000         mov      dword ptr [rdx + 0xb0], eax
0000000140ca6754  488b81b8000000       mov      rax, qword ptr [rcx + 0xb8]
0000000140ca675b  488982b8000000       mov      qword ptr [rdx + 0xb8], rax
0000000140ca6762  8b81c0000000         mov      eax, dword ptr [rcx + 0xc0]
0000000140ca6768  8982c0000000         mov      dword ptr [rdx + 0xc0], eax
0000000140ca676e  8b81c4000000         mov      eax, dword ptr [rcx + 0xc4]
0000000140ca6774  8982c4000000         mov      dword ptr [rdx + 0xc4], eax
0000000140ca677a  8b81c8000000         mov      eax, dword ptr [rcx + 0xc8]
0000000140ca6780  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000140ca6786  8b81d0000000         mov      eax, dword ptr [rcx + 0xd0]
0000000140ca678c  8982d0000000         mov      dword ptr [rdx + 0xd0], eax
0000000140ca6792  8b81d4000000         mov      eax, dword ptr [rcx + 0xd4]
0000000140ca6798  8982d4000000         mov      dword ptr [rdx + 0xd4], eax
0000000140ca679e  8b81d8000000         mov      eax, dword ptr [rcx + 0xd8]
0000000140ca67a4  8982d8000000         mov      dword ptr [rdx + 0xd8], eax
0000000140ca67aa  8b81dc000000         mov      eax, dword ptr [rcx + 0xdc]
0000000140ca67b0  4881c1e0000000       add      rcx, 0xe0
0000000140ca67b7  8982dc000000         mov      dword ptr [rdx + 0xdc], eax
0000000140ca67bd  4881c2e0000000       add      rdx, 0xe0
0000000140ca67c4  4983e801             sub      r8, 1
0000000140ca67c8  0f85a2feffff         jne      0x140ca6670
0000000140ca67ce  4d85d2               test     r10, r10
0000000140ca67d1  744e                 je       0x140ca6821
0000000140ca67d3  4883c110             add      rcx, 0x10
0000000140ca67d7  4883c210             add      rdx, 0x10
0000000140ca67db  8b41f8               mov      eax, dword ptr [rcx - 8]
0000000140ca67de  488d4938             lea      rcx, [rcx + 0x38]
0000000140ca67e2  8942f8               mov      dword ptr [rdx - 8], eax
0000000140ca67e5  488d5238             lea      rdx, [rdx + 0x38]
0000000140ca67e9  488b41c8             mov      rax, qword ptr [rcx - 0x38]
0000000140ca67ed  488942c8             mov      qword ptr [rdx - 0x38], rax
0000000140ca67f1  8b41d0               mov      eax, dword ptr [rcx - 0x30]
0000000140ca67f4  8942d0               mov      dword ptr [rdx - 0x30], eax
0000000140ca67f7  8b41d4               mov      eax, dword ptr [rcx - 0x2c]
0000000140ca67fa  8942d4               mov      dword ptr [rdx - 0x2c], eax
0000000140ca67fd  8b41d8               mov      eax, dword ptr [rcx - 0x28]
0000000140ca6800  8942d8               mov      dword ptr [rdx - 0x28], eax
0000000140ca6803  8b41e0               mov      eax, dword ptr [rcx - 0x20]
0000000140ca6806  8942e0               mov      dword ptr [rdx - 0x20], eax
0000000140ca6809  8b41e4               mov      eax, dword ptr [rcx - 0x1c]
0000000140ca680c  8942e4               mov      dword ptr [rdx - 0x1c], eax
0000000140ca680f  8b41e8               mov      eax, dword ptr [rcx - 0x18]
0000000140ca6812  8942e8               mov      dword ptr [rdx - 0x18], eax
0000000140ca6815  8b41ec               mov      eax, dword ptr [rcx - 0x14]
0000000140ca6818  8942ec               mov      dword ptr [rdx - 0x14], eax
0000000140ca681b  4983ea01             sub      r10, 1
0000000140ca681f  75ba                 jne      0x140ca67db
0000000140ca6821  48634e08             movsxd   rcx, dword ptr [rsi + 8]
0000000140ca6825  486bf938             imul     rdi, rcx, 0x38
0000000140ca6829  488bc1               mov      rax, rcx
0000000140ca682c  48033e               add      rdi, qword ptr [rsi]
0000000140ca682f  482bc5               sub      rax, rbp
0000000140ca6832  486bd838             imul     rbx, rax, 0x38
0000000140ca6836  48031e               add      rbx, qword ptr [rsi]
0000000140ca6839  483bdf               cmp      rbx, rdi
0000000140ca683c  7415                 je       0x140ca6853
0000000140ca683e  6690                 nop      
0000000140ca6840  488b03               mov      rax, qword ptr [rbx]
0000000140ca6843  33d2                 xor      edx, edx
0000000140ca6845  488bcb               mov      rcx, rbx
0000000140ca6848  ff10                 call     qword ptr [rax]
0000000140ca684a  4883c338             add      rbx, 0x38
0000000140ca684e  483bdf               cmp      rbx, rdi
0000000140ca6851  75ed                 jne      0x140ca6840
0000000140ca6853  296e08               sub      dword ptr [rsi + 8], ebp
0000000140ca6856  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140ca685b  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140ca6860  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca6865  4883c420             add      rsp, 0x20
0000000140ca6869  5f                   pop      rdi
0000000140ca686a  c3                   ret      
