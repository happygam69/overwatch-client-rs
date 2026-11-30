; 0x140cc1d00..0x140cc1e2e linear .pdata disassembly
0000000140cc1d00  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cc1d05  55                   push     rbp
0000000140cc1d06  56                   push     rsi
0000000140cc1d07  57                   push     rdi
0000000140cc1d08  4156                 push     r14
0000000140cc1d0a  4157                 push     r15
0000000140cc1d0c  4883ec20             sub      rsp, 0x20
0000000140cc1d10  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140cc1d13  488bf9               mov      rdi, rcx
0000000140cc1d16  8bda                 mov      ebx, edx
0000000140cc1d18  8d0c00               lea      ecx, [rax + rax]
0000000140cc1d1b  d1f9                 sar      ecx, 1
0000000140cc1d1d  85c0                 test     eax, eax
0000000140cc1d1f  7908                 jns      0x140cc1d29
0000000140cc1d21  4c8d7f0c             lea      r15, [rdi + 0xc]
0000000140cc1d25  3bd1                 cmp      edx, ecx
0000000140cc1d27  7e3b                 jle      0x140cc1d64
0000000140cc1d29  85c9                 test     ecx, ecx
0000000140cc1d2b  740d                 je       0x140cc1d3a
0000000140cc1d2d  8bc1                 mov      eax, ecx
0000000140cc1d2f  d1f8                 sar      eax, 1
0000000140cc1d31  03c8                 add      ecx, eax
0000000140cc1d33  3bca                 cmp      ecx, edx
0000000140cc1d35  0f4cca               cmovl    ecx, edx
0000000140cc1d38  8bd9                 mov      ebx, ecx
0000000140cc1d3a  8d145b               lea      edx, [rbx + rbx*2]
0000000140cc1d3d  41b801000000         mov      r8d, 1
0000000140cc1d43  c1e204               shl      edx, 4
0000000140cc1d46  488d0dcbffd302       lea      rcx, [rip + 0x2d3ffcb]
0000000140cc1d4d  e83e17f600           call     0x141c23490
0000000140cc1d52  4533f6               xor      r14d, r14d
0000000140cc1d55  4c8d7f0c             lea      r15, [rdi + 0xc]
0000000140cc1d59  4885c0               test     rax, rax
0000000140cc1d5c  418bf6               mov      esi, r14d
0000000140cc1d5f  0f45f3               cmovne   esi, ebx
0000000140cc1d62  7527                 jne      0x140cc1d8b
0000000140cc1d64  448b770c             mov      r14d, dword ptr [rdi + 0xc]
0000000140cc1d68  488b07               mov      rax, qword ptr [rdi]
0000000140cc1d6b  438d3436             lea      esi, [r14 + r14]
0000000140cc1d6f  41c1ee1f             shr      r14d, 0x1f
0000000140cc1d73  d1fe                 sar      esi, 1
0000000140cc1d75  4885c0               test     rax, rax
0000000140cc1d78  7511                 jne      0x140cc1d8b
0000000140cc1d7a  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cc1d7f  4883c420             add      rsp, 0x20
0000000140cc1d83  415f                 pop      r15
0000000140cc1d85  415e                 pop      r14
0000000140cc1d87  5f                   pop      rdi
0000000140cc1d88  5e                   pop      rsi
0000000140cc1d89  5d                   pop      rbp
0000000140cc1d8a  c3                   ret      
0000000140cc1d8b  488b17               mov      rdx, qword ptr [rdi]
0000000140cc1d8e  488bc8               mov      rcx, rax
0000000140cc1d91  4c89642450           mov      qword ptr [rsp + 0x50], r12
0000000140cc1d96  448b6708             mov      r12d, dword ptr [rdi + 8]
0000000140cc1d9a  413bf4               cmp      esi, r12d
0000000140cc1d9d  4c896c2458           mov      qword ptr [rsp + 0x58], r13
0000000140cc1da2  440f4ce6             cmovl    r12d, esi
0000000140cc1da6  4d63c4               movsxd   r8, r12d
0000000140cc1da9  e852e5feff           call     0x140cb0300
0000000140cc1dae  488b1f               mov      rbx, qword ptr [rdi]
0000000140cc1db1  4c8be8               mov      r13, rax
0000000140cc1db4  48634f08             movsxd   rcx, dword ptr [rdi + 8]
0000000140cc1db8  488d2c49             lea      rbp, [rcx + rcx*2]
0000000140cc1dbc  48c1e504             shl      rbp, 4
0000000140cc1dc0  4803eb               add      rbp, rbx
0000000140cc1dc3  483bdd               cmp      rbx, rbp
0000000140cc1dc6  741f                 je       0x140cc1de7
0000000140cc1dc8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cc1dd0  488b03               mov      rax, qword ptr [rbx]
0000000140cc1dd3  33d2                 xor      edx, edx
0000000140cc1dd5  488bcb               mov      rcx, rbx
0000000140cc1dd8  ff10                 call     qword ptr [rax]
0000000140cc1dda  4883c330             add      rbx, 0x30
0000000140cc1dde  483bdd               cmp      rbx, rbp
0000000140cc1de1  75ed                 jne      0x140cc1dd0
0000000140cc1de3  4c8d7f0c             lea      r15, [rdi + 0xc]
0000000140cc1de7  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140cc1deb  7c0f                 jl       0x140cc1dfc
0000000140cc1ded  488b17               mov      rdx, qword ptr [rdi]
0000000140cc1df0  488d0d21ffd302       lea      rcx, [rip + 0x2d3ff21]
0000000140cc1df7  e894638bff           call     0x140578190
0000000140cc1dfc  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cc1e01  0fbaf61f             btr      esi, 0x1f
0000000140cc1e05  41c1e61f             shl      r14d, 0x1f
0000000140cc1e09  b001                 mov      al, 1
0000000140cc1e0b  440bf6               or       r14d, esi
0000000140cc1e0e  4c892f               mov      qword ptr [rdi], r13
0000000140cc1e11  4c8b6c2458           mov      r13, qword ptr [rsp + 0x58]
0000000140cc1e16  44896708             mov      dword ptr [rdi + 8], r12d
0000000140cc1e1a  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000140cc1e1f  458937               mov      dword ptr [r15], r14d
0000000140cc1e22  4883c420             add      rsp, 0x20
0000000140cc1e26  415f                 pop      r15
0000000140cc1e28  415e                 pop      r14
0000000140cc1e2a  5f                   pop      rdi
0000000140cc1e2b  5e                   pop      rsi
0000000140cc1e2c  5d                   pop      rbp
0000000140cc1e2d  c3                   ret      
