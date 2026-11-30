; 0x140caf680..0x140cafb31 linear .pdata disassembly
0000000140caf680  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caf685  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140caf68a  56                   push     rsi
0000000140caf68b  57                   push     rdi
0000000140caf68c  4155                 push     r13
0000000140caf68e  4156                 push     r14
0000000140caf690  4157                 push     r15
0000000140caf692  4883ec20             sub      rsp, 0x20
0000000140caf696  488bf9               mov      rdi, rcx
0000000140caf699  4c63ea               movsxd   r13, edx
0000000140caf69c  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140caf69f  4c8d7708             lea      r14, [rdi + 8]
0000000140caf6a3  03c9                 add      ecx, ecx
0000000140caf6a5  498bf0               mov      rsi, r8
0000000140caf6a8  4d6306               movsxd   r8, dword ptr [r14]
0000000140caf6ab  d1f9                 sar      ecx, 1
0000000140caf6ad  418d5801             lea      ebx, [r8 + 1]
0000000140caf6b1  3bd9                 cmp      ebx, ecx
0000000140caf6b3  0f8f21030000         jg       0x140caf9da
0000000140caf6b9  488b17               mov      rdx, qword ptr [rdi]
0000000140caf6bc  496bc838             imul     rcx, r8, 0x38
0000000140caf6c0  453be8               cmp      r13d, r8d
0000000140caf6c3  0f8db5020000         jge      0x140caf97e
0000000140caf6c9  8b4411d0             mov      eax, dword ptr [rcx + rdx - 0x30]
0000000140caf6cd  4d8bd5               mov      r10, r13
0000000140caf6d0  89441108             mov      dword ptr [rcx + rdx + 8], eax
0000000140caf6d4  488b4411d8           mov      rax, qword ptr [rcx + rdx - 0x28]
0000000140caf6d9  4889441110           mov      qword ptr [rcx + rdx + 0x10], rax
0000000140caf6de  8b4411e0             mov      eax, dword ptr [rcx + rdx - 0x20]
0000000140caf6e2  89441118             mov      dword ptr [rcx + rdx + 0x18], eax
0000000140caf6e6  8b4411e4             mov      eax, dword ptr [rcx + rdx - 0x1c]
0000000140caf6ea  8944111c             mov      dword ptr [rcx + rdx + 0x1c], eax
0000000140caf6ee  8b4411e8             mov      eax, dword ptr [rcx + rdx - 0x18]
0000000140caf6f2  89441120             mov      dword ptr [rcx + rdx + 0x20], eax
0000000140caf6f6  488d05230a4602       lea      rax, [rip + 0x2460a23]
0000000140caf6fd  48890411             mov      qword ptr [rcx + rdx], rax
0000000140caf701  8b4411f0             mov      eax, dword ptr [rcx + rdx - 0x10]
0000000140caf705  89441128             mov      dword ptr [rcx + rdx + 0x28], eax
0000000140caf709  8b4411f4             mov      eax, dword ptr [rcx + rdx - 0xc]
0000000140caf70d  8944112c             mov      dword ptr [rcx + rdx + 0x2c], eax
0000000140caf711  8b4411f8             mov      eax, dword ptr [rcx + rdx - 8]
0000000140caf715  89441130             mov      dword ptr [rcx + rdx + 0x30], eax
0000000140caf719  8b4411fc             mov      eax, dword ptr [rcx + rdx - 4]
0000000140caf71d  89441134             mov      dword ptr [rcx + rdx + 0x34], eax
0000000140caf721  49630e               movsxd   rcx, dword ptr [r14]
0000000140caf724  8bc1                 mov      eax, ecx
0000000140caf726  4c6bc138             imul     r8, rcx, 0x38
0000000140caf72a  412bc5               sub      eax, r13d
0000000140caf72d  4c0307               add      r8, qword ptr [rdi]
0000000140caf730  ffc8                 dec      eax
0000000140caf732  4c63c8               movsxd   r9, eax
0000000140caf735  4b8d0429             lea      rax, [r9 + r13]
0000000140caf739  486bc838             imul     rcx, rax, 0x38
0000000140caf73d  48030f               add      rcx, qword ptr [rdi]
0000000140caf740  4c3bc1               cmp      r8, rcx
0000000140caf743  0f84e4010000         je       0x140caf92d
0000000140caf749  4983f904             cmp      r9, 4
0000000140caf74d  0f8289010000         jb       0x140caf8dc
0000000140caf753  498d51fc             lea      rdx, [r9 - 4]
0000000140caf757  48c1ea02             shr      rdx, 2
0000000140caf75b  48ffc2               inc      rdx
0000000140caf75e  486bc2fc             imul     rax, rdx, -4
0000000140caf762  4c03c8               add      r9, rax
0000000140caf765  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140caf770  8b41d0               mov      eax, dword ptr [rcx - 0x30]
0000000140caf773  418940d0             mov      dword ptr [r8 - 0x30], eax
0000000140caf777  488b41d8             mov      rax, qword ptr [rcx - 0x28]
0000000140caf77b  498940d8             mov      qword ptr [r8 - 0x28], rax
0000000140caf77f  8b41e0               mov      eax, dword ptr [rcx - 0x20]
0000000140caf782  418940e0             mov      dword ptr [r8 - 0x20], eax
0000000140caf786  8b41e4               mov      eax, dword ptr [rcx - 0x1c]
0000000140caf789  418940e4             mov      dword ptr [r8 - 0x1c], eax
0000000140caf78d  8b41e8               mov      eax, dword ptr [rcx - 0x18]
0000000140caf790  418940e8             mov      dword ptr [r8 - 0x18], eax
0000000140caf794  8b41f0               mov      eax, dword ptr [rcx - 0x10]
0000000140caf797  418940f0             mov      dword ptr [r8 - 0x10], eax
0000000140caf79b  8b41f4               mov      eax, dword ptr [rcx - 0xc]
0000000140caf79e  418940f4             mov      dword ptr [r8 - 0xc], eax
0000000140caf7a2  8b41f8               mov      eax, dword ptr [rcx - 8]
0000000140caf7a5  418940f8             mov      dword ptr [r8 - 8], eax
0000000140caf7a9  8b41fc               mov      eax, dword ptr [rcx - 4]
0000000140caf7ac  418940fc             mov      dword ptr [r8 - 4], eax
0000000140caf7b0  8b4198               mov      eax, dword ptr [rcx - 0x68]
0000000140caf7b3  41894098             mov      dword ptr [r8 - 0x68], eax
0000000140caf7b7  488b41a0             mov      rax, qword ptr [rcx - 0x60]
0000000140caf7bb  498940a0             mov      qword ptr [r8 - 0x60], rax
0000000140caf7bf  8b41a8               mov      eax, dword ptr [rcx - 0x58]
0000000140caf7c2  418940a8             mov      dword ptr [r8 - 0x58], eax
0000000140caf7c6  8b41ac               mov      eax, dword ptr [rcx - 0x54]
0000000140caf7c9  418940ac             mov      dword ptr [r8 - 0x54], eax
0000000140caf7cd  8b41b0               mov      eax, dword ptr [rcx - 0x50]
0000000140caf7d0  418940b0             mov      dword ptr [r8 - 0x50], eax
0000000140caf7d4  8b41b8               mov      eax, dword ptr [rcx - 0x48]
0000000140caf7d7  418940b8             mov      dword ptr [r8 - 0x48], eax
0000000140caf7db  8b41bc               mov      eax, dword ptr [rcx - 0x44]
0000000140caf7de  418940bc             mov      dword ptr [r8 - 0x44], eax
0000000140caf7e2  8b41c0               mov      eax, dword ptr [rcx - 0x40]
0000000140caf7e5  418940c0             mov      dword ptr [r8 - 0x40], eax
0000000140caf7e9  8b41c4               mov      eax, dword ptr [rcx - 0x3c]
0000000140caf7ec  418940c4             mov      dword ptr [r8 - 0x3c], eax
0000000140caf7f0  8b8160ffffff         mov      eax, dword ptr [rcx - 0xa0]
0000000140caf7f6  41898060ffffff       mov      dword ptr [r8 - 0xa0], eax
0000000140caf7fd  488b8168ffffff       mov      rax, qword ptr [rcx - 0x98]
0000000140caf804  49898068ffffff       mov      qword ptr [r8 - 0x98], rax
0000000140caf80b  8b8170ffffff         mov      eax, dword ptr [rcx - 0x90]
0000000140caf811  41898070ffffff       mov      dword ptr [r8 - 0x90], eax
0000000140caf818  8b8174ffffff         mov      eax, dword ptr [rcx - 0x8c]
0000000140caf81e  41898074ffffff       mov      dword ptr [r8 - 0x8c], eax
0000000140caf825  8b8178ffffff         mov      eax, dword ptr [rcx - 0x88]
0000000140caf82b  41898078ffffff       mov      dword ptr [r8 - 0x88], eax
0000000140caf832  8b4180               mov      eax, dword ptr [rcx - 0x80]
0000000140caf835  41894080             mov      dword ptr [r8 - 0x80], eax
0000000140caf839  8b4184               mov      eax, dword ptr [rcx - 0x7c]
0000000140caf83c  41894084             mov      dword ptr [r8 - 0x7c], eax
0000000140caf840  8b4188               mov      eax, dword ptr [rcx - 0x78]
0000000140caf843  41894088             mov      dword ptr [r8 - 0x78], eax
0000000140caf847  8b418c               mov      eax, dword ptr [rcx - 0x74]
0000000140caf84a  4189408c             mov      dword ptr [r8 - 0x74], eax
0000000140caf84e  8b8128ffffff         mov      eax, dword ptr [rcx - 0xd8]
0000000140caf854  41898028ffffff       mov      dword ptr [r8 - 0xd8], eax
0000000140caf85b  488b8130ffffff       mov      rax, qword ptr [rcx - 0xd0]
0000000140caf862  49898030ffffff       mov      qword ptr [r8 - 0xd0], rax
0000000140caf869  8b8138ffffff         mov      eax, dword ptr [rcx - 0xc8]
0000000140caf86f  41898038ffffff       mov      dword ptr [r8 - 0xc8], eax
0000000140caf876  8b813cffffff         mov      eax, dword ptr [rcx - 0xc4]
0000000140caf87c  4189803cffffff       mov      dword ptr [r8 - 0xc4], eax
0000000140caf883  8b8140ffffff         mov      eax, dword ptr [rcx - 0xc0]
0000000140caf889  41898040ffffff       mov      dword ptr [r8 - 0xc0], eax
0000000140caf890  8b8148ffffff         mov      eax, dword ptr [rcx - 0xb8]
0000000140caf896  41898048ffffff       mov      dword ptr [r8 - 0xb8], eax
0000000140caf89d  8b814cffffff         mov      eax, dword ptr [rcx - 0xb4]
0000000140caf8a3  4189804cffffff       mov      dword ptr [r8 - 0xb4], eax
0000000140caf8aa  8b8150ffffff         mov      eax, dword ptr [rcx - 0xb0]
0000000140caf8b0  41898050ffffff       mov      dword ptr [r8 - 0xb0], eax
0000000140caf8b7  8b8154ffffff         mov      eax, dword ptr [rcx - 0xac]
0000000140caf8bd  4881e9e0000000       sub      rcx, 0xe0
0000000140caf8c4  41898054ffffff       mov      dword ptr [r8 - 0xac], eax
0000000140caf8cb  4981e8e0000000       sub      r8, 0xe0
0000000140caf8d2  4883ea01             sub      rdx, 1
0000000140caf8d6  0f8594feffff         jne      0x140caf770
0000000140caf8dc  4d85c9               test     r9, r9
0000000140caf8df  744c                 je       0x140caf92d
0000000140caf8e1  4883c110             add      rcx, 0x10
0000000140caf8e5  498d5010             lea      rdx, [r8 + 0x10]
0000000140caf8e9  8b41c0               mov      eax, dword ptr [rcx - 0x40]
0000000140caf8ec  488d49c8             lea      rcx, [rcx - 0x38]
0000000140caf8f0  8942c0               mov      dword ptr [rdx - 0x40], eax
0000000140caf8f3  488d52c8             lea      rdx, [rdx - 0x38]
0000000140caf8f7  488b01               mov      rax, qword ptr [rcx]
0000000140caf8fa  488902               mov      qword ptr [rdx], rax
0000000140caf8fd  8b4108               mov      eax, dword ptr [rcx + 8]
0000000140caf900  894208               mov      dword ptr [rdx + 8], eax
0000000140caf903  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140caf906  89420c               mov      dword ptr [rdx + 0xc], eax
0000000140caf909  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000140caf90c  894210               mov      dword ptr [rdx + 0x10], eax
0000000140caf90f  8b4118               mov      eax, dword ptr [rcx + 0x18]
0000000140caf912  894218               mov      dword ptr [rdx + 0x18], eax
0000000140caf915  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140caf918  89421c               mov      dword ptr [rdx + 0x1c], eax
0000000140caf91b  8b4120               mov      eax, dword ptr [rcx + 0x20]
0000000140caf91e  894220               mov      dword ptr [rdx + 0x20], eax
0000000140caf921  8b4124               mov      eax, dword ptr [rcx + 0x24]
0000000140caf924  894224               mov      dword ptr [rdx + 0x24], eax
0000000140caf927  4983e901             sub      r9, 1
0000000140caf92b  75bc                 jne      0x140caf8e9
0000000140caf92d  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140caf930  4c8d7708             lea      r14, [rdi + 8]
0000000140caf934  488b0f               mov      rcx, qword ptr [rdi]
0000000140caf937  496bd238             imul     rdx, r10, 0x38
0000000140caf93b  89440a08             mov      dword ptr [rdx + rcx + 8], eax
0000000140caf93f  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caf943  4889440a10           mov      qword ptr [rdx + rcx + 0x10], rax
0000000140caf948  8b4618               mov      eax, dword ptr [rsi + 0x18]
0000000140caf94b  89440a18             mov      dword ptr [rdx + rcx + 0x18], eax
0000000140caf94f  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140caf952  89440a1c             mov      dword ptr [rdx + rcx + 0x1c], eax
0000000140caf956  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caf959  89440a20             mov      dword ptr [rdx + rcx + 0x20], eax
0000000140caf95d  8b4628               mov      eax, dword ptr [rsi + 0x28]
0000000140caf960  89440a28             mov      dword ptr [rdx + rcx + 0x28], eax
0000000140caf964  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000140caf967  89440a2c             mov      dword ptr [rdx + rcx + 0x2c], eax
0000000140caf96b  8b4630               mov      eax, dword ptr [rsi + 0x30]
0000000140caf96e  89440a30             mov      dword ptr [rdx + rcx + 0x30], eax
0000000140caf972  8b4634               mov      eax, dword ptr [rsi + 0x34]
0000000140caf975  89440a34             mov      dword ptr [rdx + rcx + 0x34], eax
0000000140caf979  e997010000           jmp      0x140cafb15
0000000140caf97e  488d057b074602       lea      rax, [rip + 0x246077b]
0000000140caf985  48890411             mov      qword ptr [rcx + rdx], rax
0000000140caf989  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140caf98c  89441108             mov      dword ptr [rcx + rdx + 8], eax
0000000140caf990  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caf994  4889441110           mov      qword ptr [rcx + rdx + 0x10], rax
0000000140caf999  8b4618               mov      eax, dword ptr [rsi + 0x18]
0000000140caf99c  89441118             mov      dword ptr [rcx + rdx + 0x18], eax
0000000140caf9a0  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140caf9a3  8944111c             mov      dword ptr [rcx + rdx + 0x1c], eax
0000000140caf9a7  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caf9aa  89441120             mov      dword ptr [rcx + rdx + 0x20], eax
0000000140caf9ae  488d056b074602       lea      rax, [rip + 0x246076b]
0000000140caf9b5  48890411             mov      qword ptr [rcx + rdx], rax
0000000140caf9b9  8b4628               mov      eax, dword ptr [rsi + 0x28]
0000000140caf9bc  89441128             mov      dword ptr [rcx + rdx + 0x28], eax
0000000140caf9c0  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000140caf9c3  8944112c             mov      dword ptr [rcx + rdx + 0x2c], eax
0000000140caf9c7  8b4630               mov      eax, dword ptr [rsi + 0x30]
0000000140caf9ca  89441130             mov      dword ptr [rcx + rdx + 0x30], eax
0000000140caf9ce  8b4634               mov      eax, dword ptr [rsi + 0x34]
0000000140caf9d1  89441134             mov      dword ptr [rcx + rdx + 0x34], eax
0000000140caf9d5  e93b010000           jmp      0x140cafb15
0000000140caf9da  85c9                 test     ecx, ecx
0000000140caf9dc  740d                 je       0x140caf9eb
0000000140caf9de  8bc1                 mov      eax, ecx
0000000140caf9e0  d1f8                 sar      eax, 1
0000000140caf9e2  03c8                 add      ecx, eax
0000000140caf9e4  3bcb                 cmp      ecx, ebx
0000000140caf9e6  0f4ccb               cmovl    ecx, ebx
0000000140caf9e9  8bd9                 mov      ebx, ecx
0000000140caf9eb  6bd338               imul     edx, ebx, 0x38
0000000140caf9ee  488d0d2323d502       lea      rcx, [rip + 0x2d52323]
0000000140caf9f5  41b801000000         mov      r8d, 1
0000000140caf9fb  e8903af700           call     0x141c23490
0000000140cafa00  4533ff               xor      r15d, r15d
0000000140cafa03  4c8d7708             lea      r14, [rdi + 8]
0000000140cafa07  4885c0               test     rax, rax
0000000140cafa0a  418bef               mov      ebp, r15d
0000000140cafa0d  0f45eb               cmovne   ebp, ebx
0000000140cafa10  751a                 jne      0x140cafa2c
0000000140cafa12  448b7f0c             mov      r15d, dword ptr [rdi + 0xc]
0000000140cafa16  488b07               mov      rax, qword ptr [rdi]
0000000140cafa19  438d2c3f             lea      ebp, [r15 + r15]
0000000140cafa1d  41c1ef1f             shr      r15d, 0x1f
0000000140cafa21  d1fd                 sar      ebp, 1
0000000140cafa23  4885c0               test     rax, rax
0000000140cafa26  0f84ee000000         je       0x140cafb1a
0000000140cafa2c  488b17               mov      rdx, qword ptr [rdi]
0000000140cafa2f  4d8bc5               mov      r8, r13
0000000140cafa32  488bc8               mov      rcx, rax
0000000140cafa35  4c89642450           mov      qword ptr [rsp + 0x50], r12
0000000140cafa3a  e8e10a0000           call     0x140cb0520
0000000140cafa3f  4c8be0               mov      r12, rax
0000000140cafa42  488d05b7064602       lea      rax, [rip + 0x24606b7]
0000000140cafa49  4d6bcd38             imul     r9, r13, 0x38
0000000140cafa4d  4b890421             mov      qword ptr [r9 + r12], rax
0000000140cafa51  488d05c8064602       lea      rax, [rip + 0x24606c8]
0000000140cafa58  8b4e08               mov      ecx, dword ptr [rsi + 8]
0000000140cafa5b  43894c2108           mov      dword ptr [r9 + r12 + 8], ecx
0000000140cafa60  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
0000000140cafa64  4b894c2110           mov      qword ptr [r9 + r12 + 0x10], rcx
0000000140cafa69  8b4e18               mov      ecx, dword ptr [rsi + 0x18]
0000000140cafa6c  43894c2118           mov      dword ptr [r9 + r12 + 0x18], ecx
0000000140cafa71  8b4e1c               mov      ecx, dword ptr [rsi + 0x1c]
0000000140cafa74  43894c211c           mov      dword ptr [r9 + r12 + 0x1c], ecx
0000000140cafa79  8b4e20               mov      ecx, dword ptr [rsi + 0x20]
0000000140cafa7c  43894c2120           mov      dword ptr [r9 + r12 + 0x20], ecx
0000000140cafa81  498d4938             lea      rcx, [r9 + 0x38]
0000000140cafa85  4b890421             mov      qword ptr [r9 + r12], rax
0000000140cafa89  4903cc               add      rcx, r12
0000000140cafa8c  8b4628               mov      eax, dword ptr [rsi + 0x28]
0000000140cafa8f  4389442128           mov      dword ptr [r9 + r12 + 0x28], eax
0000000140cafa94  8b462c               mov      eax, dword ptr [rsi + 0x2c]
0000000140cafa97  438944212c           mov      dword ptr [r9 + r12 + 0x2c], eax
0000000140cafa9c  8b4630               mov      eax, dword ptr [rsi + 0x30]
0000000140cafa9f  4389442130           mov      dword ptr [r9 + r12 + 0x30], eax
0000000140cafaa4  8b4634               mov      eax, dword ptr [rsi + 0x34]
0000000140cafaa7  4389442134           mov      dword ptr [r9 + r12 + 0x34], eax
0000000140cafaac  418b06               mov      eax, dword ptr [r14]
0000000140cafaaf  488b17               mov      rdx, qword ptr [rdi]
0000000140cafab2  412bc5               sub      eax, r13d
0000000140cafab5  4c63c0               movsxd   r8, eax
0000000140cafab8  4903d1               add      rdx, r9
0000000140cafabb  e8600a0000           call     0x140cb0520
0000000140cafac0  488b1f               mov      rbx, qword ptr [rdi]
0000000140cafac3  496306               movsxd   rax, dword ptr [r14]
0000000140cafac6  486bf038             imul     rsi, rax, 0x38
0000000140cafaca  4803f3               add      rsi, rbx
0000000140cafacd  483bde               cmp      rbx, rsi
0000000140cafad0  7417                 je       0x140cafae9
0000000140cafad2  488b03               mov      rax, qword ptr [rbx]
0000000140cafad5  33d2                 xor      edx, edx
0000000140cafad7  488bcb               mov      rcx, rbx
0000000140cafada  ff10                 call     qword ptr [rax]
0000000140cafadc  4883c338             add      rbx, 0x38
0000000140cafae0  483bde               cmp      rbx, rsi
0000000140cafae3  75ed                 jne      0x140cafad2
0000000140cafae5  4c8d7708             lea      r14, [rdi + 8]
0000000140cafae9  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140cafaed  7c0f                 jl       0x140cafafe
0000000140cafaef  488b17               mov      rdx, qword ptr [rdi]
0000000140cafaf2  488d0d1f22d502       lea      rcx, [rip + 0x2d5221f]
0000000140cafaf9  e892868cff           call     0x140578190
0000000140cafafe  41c1e71f             shl      r15d, 0x1f
0000000140cafb02  0fbaf51f             btr      ebp, 0x1f
0000000140cafb06  440bfd               or       r15d, ebp
0000000140cafb09  4c8927               mov      qword ptr [rdi], r12
0000000140cafb0c  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000140cafb11  44897f0c             mov      dword ptr [rdi + 0xc], r15d
0000000140cafb15  41ff06               inc      dword ptr [r14]
0000000140cafb18  b001                 mov      al, 1
0000000140cafb1a  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140cafb1f  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140cafb24  4883c420             add      rsp, 0x20
0000000140cafb28  415f                 pop      r15
0000000140cafb2a  415e                 pop      r14
0000000140cafb2c  415d                 pop      r13
0000000140cafb2e  5f                   pop      rdi
0000000140cafb2f  5e                   pop      rsi
0000000140cafb30  c3                   ret      
