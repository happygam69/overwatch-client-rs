; 0x140cc1e30..0x140cc1f52 linear .pdata disassembly
0000000140cc1e30  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc1e35  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cc1e3a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cc1e3f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cc1e44  4154                 push     r12
0000000140cc1e46  4156                 push     r14
0000000140cc1e48  4157                 push     r15
0000000140cc1e4a  4883ec20             sub      rsp, 0x20
0000000140cc1e4e  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140cc1e51  488bd9               mov      rbx, rcx
0000000140cc1e54  8bea                 mov      ebp, edx
0000000140cc1e56  8d0c00               lea      ecx, [rax + rax]
0000000140cc1e59  d1f9                 sar      ecx, 1
0000000140cc1e5b  85c0                 test     eax, eax
0000000140cc1e5d  7908                 jns      0x140cc1e67
0000000140cc1e5f  4c8d730c             lea      r14, [rbx + 0xc]
0000000140cc1e63  3bd1                 cmp      edx, ecx
0000000140cc1e65  7e3b                 jle      0x140cc1ea2
0000000140cc1e67  85c9                 test     ecx, ecx
0000000140cc1e69  740d                 je       0x140cc1e78
0000000140cc1e6b  8bc1                 mov      eax, ecx
0000000140cc1e6d  d1f8                 sar      eax, 1
0000000140cc1e6f  03c8                 add      ecx, eax
0000000140cc1e71  3bca                 cmp      ecx, edx
0000000140cc1e73  0f4cca               cmovl    ecx, edx
0000000140cc1e76  8be9                 mov      ebp, ecx
0000000140cc1e78  8bd5                 mov      edx, ebp
0000000140cc1e7a  488d0d97fed302       lea      rcx, [rip + 0x2d3fe97]
0000000140cc1e81  c1e205               shl      edx, 5
0000000140cc1e84  41b801000000         mov      r8d, 1
0000000140cc1e8a  e80116f600           call     0x141c23490
0000000140cc1e8f  33f6                 xor      esi, esi
0000000140cc1e91  4c8d730c             lea      r14, [rbx + 0xc]
0000000140cc1e95  4885c0               test     rax, rax
0000000140cc1e98  8bfe                 mov      edi, esi
0000000140cc1e9a  4c8bf8               mov      r15, rax
0000000140cc1e9d  0f45fd               cmovne   edi, ebp
0000000140cc1ea0  7517                 jne      0x140cc1eb9
0000000140cc1ea2  8b730c               mov      esi, dword ptr [rbx + 0xc]
0000000140cc1ea5  4c8b3b               mov      r15, qword ptr [rbx]
0000000140cc1ea8  8d3c36               lea      edi, [rsi + rsi]
0000000140cc1eab  c1ee1f               shr      esi, 0x1f
0000000140cc1eae  d1ff                 sar      edi, 1
0000000140cc1eb0  4d85ff               test     r15, r15
0000000140cc1eb3  7504                 jne      0x140cc1eb9
0000000140cc1eb5  32c0                 xor      al, al
0000000140cc1eb7  eb7a                 jmp      0x140cc1f33
0000000140cc1eb9  8b6b08               mov      ebp, dword ptr [rbx + 8]
0000000140cc1ebc  498bd7               mov      rdx, r15
0000000140cc1ebf  4c8b03               mov      r8, qword ptr [rbx]
0000000140cc1ec2  3bfd                 cmp      edi, ebp
0000000140cc1ec4  0f4cef               cmovl    ebp, edi
0000000140cc1ec7  4c63cd               movsxd   r9, ebp
0000000140cc1eca  49c1e105             shl      r9, 5
0000000140cc1ece  4d03cf               add      r9, r15
0000000140cc1ed1  4d3bf9               cmp      r15, r9
0000000140cc1ed4  7434                 je       0x140cc1f0a
0000000140cc1ed6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cc1ee0  498bc8               mov      rcx, r8
0000000140cc1ee3  498bc0               mov      rax, r8
0000000140cc1ee6  4983c020             add      r8, 0x20
0000000140cc1eea  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000140cc1eed  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140cc1ef0  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000140cc1ef3  894210               mov      dword ptr [rdx + 0x10], eax
0000000140cc1ef6  0fb64114             movzx    eax, byte ptr [rcx + 0x14]
0000000140cc1efa  884214               mov      byte ptr [rdx + 0x14], al
0000000140cc1efd  4883c220             add      rdx, 0x20
0000000140cc1f01  493bd1               cmp      rdx, r9
0000000140cc1f04  75da                 jne      0x140cc1ee0
0000000140cc1f06  4c8d730c             lea      r14, [rbx + 0xc]
0000000140cc1f0a  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000140cc1f0e  7c0f                 jl       0x140cc1f1f
0000000140cc1f10  488b13               mov      rdx, qword ptr [rbx]
0000000140cc1f13  488d0dfefdd302       lea      rcx, [rip + 0x2d3fdfe]
0000000140cc1f1a  e871628bff           call     0x140578190
0000000140cc1f1f  c1e61f               shl      esi, 0x1f
0000000140cc1f22  0fbaf71f             btr      edi, 0x1f
0000000140cc1f26  0bf7                 or       esi, edi
0000000140cc1f28  4c893b               mov      qword ptr [rbx], r15
0000000140cc1f2b  418936               mov      dword ptr [r14], esi
0000000140cc1f2e  b001                 mov      al, 1
0000000140cc1f30  896b08               mov      dword ptr [rbx + 8], ebp
0000000140cc1f33  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cc1f38  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140cc1f3d  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cc1f42  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000140cc1f47  4883c420             add      rsp, 0x20
0000000140cc1f4b  415f                 pop      r15
0000000140cc1f4d  415e                 pop      r14
0000000140cc1f4f  415c                 pop      r12
0000000140cc1f51  c3                   ret      
