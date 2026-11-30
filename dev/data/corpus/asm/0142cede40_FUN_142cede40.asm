; 0x142cede40..0x142cedfd3 linear .pdata disassembly
0000000142cede40  4057                 push     rdi
0000000142cede42  4883ec40             sub      rsp, 0x40
0000000142cede46  4863c2               movsxd   rax, edx
0000000142cede49  488bf9               mov      rdi, rcx
0000000142cede4c  85d2                 test     edx, edx
0000000142cede4e  7508                 jne      0x142cede58
0000000142cede50  33c0                 xor      eax, eax
0000000142cede52  4883c440             add      rsp, 0x40
0000000142cede56  5f                   pop      rdi
0000000142cede57  c3                   ret      
0000000142cede58  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000142cede5d  3d00050000           cmp      eax, 0x500
0000000142cede62  7e2e                 jle      0x142cede92
0000000142cede64  4584c0               test     r8b, r8b
0000000142cede67  7429                 je       0x142cede92
0000000142cede69  488d3590cb2800       lea      rsi, [rip + 0x28cb90]
0000000142cede70  4533c9               xor      r9d, r9d
0000000142cede73  4c8bc6               mov      r8, rsi
0000000142cede76  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cede7b  ba10000000           mov      edx, 0x10
0000000142cede80  8bc8                 mov      ecx, eax
0000000142cede82  e85900fcff           call     0x142cadee0
0000000142cede87  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cede8c  4883c440             add      rsp, 0x40
0000000142cede90  5f                   pop      rdi
0000000142cede91  c3                   ret      
0000000142cede92  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142cede97  4c89742438           mov      qword ptr [rsp + 0x38], r14
0000000142cede9c  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142cedea1  4c8d3d582131fd       lea      r15, [rip - 0x2cedea8]
0000000142cedea8  420fb6ac3870122a04   movzx    ebp, byte ptr [rax + r15 + 0x42a1270]
0000000142cedeb1  488b44e910           mov      rax, qword ptr [rcx + rbp*8 + 0x10]
0000000142cedeb6  4c8d34e9             lea      r14, [rcx + rbp*8]
0000000142cedeba  4885c0               test     rax, rax
0000000142cedebd  740c                 je       0x142cedecb
0000000142cedebf  488b08               mov      rcx, qword ptr [rax]
0000000142cedec2  49894e10             mov      qword ptr [r14 + 0x10], rcx
0000000142cedec6  e9ee000000           jmp      0x142cedfb9
0000000142cedecb  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000142cedece  488d352bcb2800       lea      rsi, [rip + 0x28cb2b]
0000000142ceded5  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000142cededa  394f08               cmp      dword ptr [rdi + 8], ecx
0000000142cededd  7557                 jne      0x142cedf36
0000000142cededf  488b1f               mov      rbx, qword ptr [rdi]
0000000142cedee2  83e980               sub      ecx, -0x80
0000000142cedee5  894f0c               mov      dword ptr [rdi + 0xc], ecx
0000000142cedee8  4533c9               xor      r9d, r9d
0000000142cedeeb  c1e104               shl      ecx, 4
0000000142cedeee  4c8bc6               mov      r8, rsi
0000000142cedef1  ba10000000           mov      edx, 0x10
0000000142cedef6  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cedefb  e8e0fffbff           call     0x142cadee0
0000000142cedf00  4c634708             movsxd   r8, dword ptr [rdi + 8]
0000000142cedf04  488bd3               mov      rdx, rbx
0000000142cedf07  49c1e004             shl      r8, 4
0000000142cedf0b  488bc8               mov      rcx, rax
0000000142cedf0e  488907               mov      qword ptr [rdi], rax
0000000142cedf11  e89a032100           call     0x142efe2b0
0000000142cedf16  48634f08             movsxd   rcx, dword ptr [rdi + 8]
0000000142cedf1a  33d2                 xor      edx, edx
0000000142cedf1c  48c1e104             shl      rcx, 4
0000000142cedf20  41b800080000         mov      r8d, 0x800
0000000142cedf26  48030f               add      rcx, qword ptr [rdi]
0000000142cedf29  e8220a2100           call     0x142efe950
0000000142cedf2e  488bcb               mov      rcx, rbx
0000000142cedf31  e8cafffbff           call     0x142cadf00
0000000142cedf36  4963acaf40d15e03     movsxd   rbp, dword ptr [r15 + rbp*4 + 0x35ed140]
0000000142cedf3e  b800500000           mov      eax, 0x5000
0000000142cedf43  4c634708             movsxd   r8, dword ptr [rdi + 8]
0000000142cedf47  99                   cdq      
0000000142cedf48  f7fd                 idiv     ebp
0000000142cedf4a  4d8bf8               mov      r15, r8
0000000142cedf4d  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cedf52  418d4801             lea      ecx, [r8 + 1]
0000000142cedf56  49c1e704             shl      r15, 4
0000000142cedf5a  4c033f               add      r15, qword ptr [rdi]
0000000142cedf5d  4533c9               xor      r9d, r9d
0000000142cedf60  894f08               mov      dword ptr [rdi + 8], ecx
0000000142cedf63  4c8bc6               mov      r8, rsi
0000000142cedf66  8bc8                 mov      ecx, eax
0000000142cedf68  ba10000000           mov      edx, 0x10
0000000142cedf6d  0fafcd               imul     ecx, ebp
0000000142cedf70  8bd8                 mov      ebx, eax
0000000142cedf72  41896f08             mov      dword ptr [r15 + 8], ebp
0000000142cedf76  4189470c             mov      dword ptr [r15 + 0xc], eax
0000000142cedf7a  e861fffbff           call     0x142cadee0
0000000142cedf7f  ffcb                 dec      ebx
0000000142cedf81  498907               mov      qword ptr [r15], rax
0000000142cedf84  85db                 test     ebx, ebx
0000000142cedf86  7e18                 jle      0x142cedfa0
0000000142cedf88  8bd3                 mov      edx, ebx
0000000142cedf8a  660f1f440000         nop      word ptr [rax + rax]
0000000142cedf90  488d0c28             lea      rcx, [rax + rbp]
0000000142cedf94  488908               mov      qword ptr [rax], rcx
0000000142cedf97  488bc1               mov      rax, rcx
0000000142cedf9a  4883ea01             sub      rdx, 1
0000000142cedf9e  75f0                 jne      0x142cedf90
0000000142cedfa0  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cedfa5  48c70000000000       mov      qword ptr [rax], 0
0000000142cedfac  498b0f               mov      rcx, qword ptr [r15]
0000000142cedfaf  488b11               mov      rdx, qword ptr [rcx]
0000000142cedfb2  49895610             mov      qword ptr [r14 + 0x10], rdx
0000000142cedfb6  498b07               mov      rax, qword ptr [r15]
0000000142cedfb9  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cedfbe  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cedfc3  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142cedfc8  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cedfcd  4883c440             add      rsp, 0x40
0000000142cedfd1  5f                   pop      rdi
0000000142cedfd2  c3                   ret      
