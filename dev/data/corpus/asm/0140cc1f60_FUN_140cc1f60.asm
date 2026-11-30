; 0x140cc1f60..0x140cc20b5 linear .pdata disassembly
0000000140cc1f60  4053                 push     rbx
0000000140cc1f62  56                   push     rsi
0000000140cc1f63  57                   push     rdi
0000000140cc1f64  4156                 push     r14
0000000140cc1f66  4157                 push     r15
0000000140cc1f68  4883ec20             sub      rsp, 0x20
0000000140cc1f6c  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140cc1f6f  488bf9               mov      rdi, rcx
0000000140cc1f72  8bda                 mov      ebx, edx
0000000140cc1f74  8d0c00               lea      ecx, [rax + rax]
0000000140cc1f77  d1f9                 sar      ecx, 1
0000000140cc1f79  85c0                 test     eax, eax
0000000140cc1f7b  790c                 jns      0x140cc1f89
0000000140cc1f7d  4c8d770c             lea      r14, [rdi + 0xc]
0000000140cc1f81  3bd1                 cmp      edx, ecx
0000000140cc1f83  0f8e06010000         jle      0x140cc208f
0000000140cc1f89  85c9                 test     ecx, ecx
0000000140cc1f8b  740d                 je       0x140cc1f9a
0000000140cc1f8d  8bc1                 mov      eax, ecx
0000000140cc1f8f  d1f8                 sar      eax, 1
0000000140cc1f91  03c8                 add      ecx, eax
0000000140cc1f93  3bca                 cmp      ecx, edx
0000000140cc1f95  0f4cca               cmovl    ecx, edx
0000000140cc1f98  8bd9                 mov      ebx, ecx
0000000140cc1f9a  69d310020000         imul     edx, ebx, 0x210
0000000140cc1fa0  488d0d71fdd302       lea      rcx, [rip + 0x2d3fd71]
0000000140cc1fa7  41b801000000         mov      r8d, 1
0000000140cc1fad  e8de14f600           call     0x141c23490
0000000140cc1fb2  33f6                 xor      esi, esi
0000000140cc1fb4  4c8d770c             lea      r14, [rdi + 0xc]
0000000140cc1fb8  4885c0               test     rax, rax
0000000140cc1fbb  0f45f3               cmovne   esi, ebx
0000000140cc1fbe  0f84cb000000         je       0x140cc208f
0000000140cc1fc4  4533ff               xor      r15d, r15d
0000000140cc1fc7  488b17               mov      rdx, qword ptr [rdi]
0000000140cc1fca  488bc8               mov      rcx, rax
0000000140cc1fcd  48896c2450           mov      qword ptr [rsp + 0x50], rbp
0000000140cc1fd2  4c89642458           mov      qword ptr [rsp + 0x58], r12
0000000140cc1fd7  448b6708             mov      r12d, dword ptr [rdi + 8]
0000000140cc1fdb  413bf4               cmp      esi, r12d
0000000140cc1fde  4c896c2460           mov      qword ptr [rsp + 0x60], r13
0000000140cc1fe3  440f4ce6             cmovl    r12d, esi
0000000140cc1fe7  4d63c4               movsxd   r8, r12d
0000000140cc1fea  e851e6feff           call     0x140cb0640
0000000140cc1fef  488b1f               mov      rbx, qword ptr [rdi]
0000000140cc1ff2  4c8be8               mov      r13, rax
0000000140cc1ff5  48634f08             movsxd   rcx, dword ptr [rdi + 8]
0000000140cc1ff9  4869e910020000       imul     rbp, rcx, 0x210
0000000140cc2000  4803eb               add      rbp, rbx
0000000140cc2003  483bdd               cmp      rbx, rbp
0000000140cc2006  7440                 je       0x140cc2048
0000000140cc2008  4533f6               xor      r14d, r14d
0000000140cc200b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cc2010  488b13               mov      rdx, qword ptr [rbx]
0000000140cc2013  4885d2               test     rdx, rdx
0000000140cc2016  741c                 je       0x140cc2034
0000000140cc2018  4439730c             cmp      dword ptr [rbx + 0xc], r14d
0000000140cc201c  7c16                 jl       0x140cc2034
0000000140cc201e  488d0df3fcd302       lea      rcx, [rip + 0x2d3fcf3]
0000000140cc2025  e866618bff           call     0x140578190
0000000140cc202a  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
0000000140cc2031  4c8933               mov      qword ptr [rbx], r14
0000000140cc2034  44897308             mov      dword ptr [rbx + 8], r14d
0000000140cc2038  4881c310020000       add      rbx, 0x210
0000000140cc203f  483bdd               cmp      rbx, rbp
0000000140cc2042  75cc                 jne      0x140cc2010
0000000140cc2044  4c8d770c             lea      r14, [rdi + 0xc]
0000000140cc2048  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140cc204c  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000140cc2051  7c0f                 jl       0x140cc2062
0000000140cc2053  488b17               mov      rdx, qword ptr [rdi]
0000000140cc2056  488d0dbbfcd302       lea      rcx, [rip + 0x2d3fcbb]
0000000140cc205d  e82e618bff           call     0x140578190
0000000140cc2062  41c1e71f             shl      r15d, 0x1f
0000000140cc2066  0fbaf61f             btr      esi, 0x1f
0000000140cc206a  440bfe               or       r15d, esi
0000000140cc206d  4c892f               mov      qword ptr [rdi], r13
0000000140cc2070  4c8b6c2460           mov      r13, qword ptr [rsp + 0x60]
0000000140cc2075  b001                 mov      al, 1
0000000140cc2077  44896708             mov      dword ptr [rdi + 8], r12d
0000000140cc207b  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000140cc2080  45893e               mov      dword ptr [r14], r15d
0000000140cc2083  4883c420             add      rsp, 0x20
0000000140cc2087  415f                 pop      r15
0000000140cc2089  415e                 pop      r14
0000000140cc208b  5f                   pop      rdi
0000000140cc208c  5e                   pop      rsi
0000000140cc208d  5b                   pop      rbx
0000000140cc208e  c3                   ret      
0000000140cc208f  448b7f0c             mov      r15d, dword ptr [rdi + 0xc]
0000000140cc2093  488b07               mov      rax, qword ptr [rdi]
0000000140cc2096  438d343f             lea      esi, [r15 + r15]
0000000140cc209a  41c1ef1f             shr      r15d, 0x1f
0000000140cc209e  d1fe                 sar      esi, 1
0000000140cc20a0  4885c0               test     rax, rax
0000000140cc20a3  0f851effffff         jne      0x140cc1fc7
0000000140cc20a9  4883c420             add      rsp, 0x20
0000000140cc20ad  415f                 pop      r15
0000000140cc20af  415e                 pop      r14
0000000140cc20b1  5f                   pop      rdi
0000000140cc20b2  5e                   pop      rsi
0000000140cc20b3  5b                   pop      rbx
0000000140cc20b4  c3                   ret      
