; 0x14248f150..0x14248f29f linear .pdata disassembly
000000014248f150  48895c2410           mov      qword ptr [rsp + 0x10], rbx
000000014248f155  57                   push     rdi
000000014248f156  4156                 push     r14
000000014248f158  4157                 push     r15
000000014248f15a  4883ec30             sub      rsp, 0x30
000000014248f15e  488bd9               mov      rbx, rcx
000000014248f161  4c8bf2               mov      r14, rdx
000000014248f164  488d4c2468           lea      rcx, [rsp + 0x68]
000000014248f169  e8f22a0900           call     0x142521c60
000000014248f16e  4533c9               xor      r9d, r9d
000000014248f171  488d4c2468           lea      rcx, [rsp + 0x68]
000000014248f176  41b804000000         mov      r8d, 4
000000014248f17c  488bd3               mov      rdx, rbx
000000014248f17f  e83cf02000           call     0x14269e1c0
000000014248f184  8bd8                 mov      ebx, eax
000000014248f186  85c0                 test     eax, eax
000000014248f188  0f85f6000000         jne      0x14248f284
000000014248f18e  488d542420           lea      rdx, [rsp + 0x20]
000000014248f193  488d4c2468           lea      rcx, [rsp + 0x68]
000000014248f198  e8e3ef2000           call     0x14269e180
000000014248f19d  33ff                 xor      edi, edi
000000014248f19f  85c0                 test     eax, eax
000000014248f1a1  480f447c2420         cmove    rdi, qword ptr [rsp + 0x20]
000000014248f1a7  4885ff               test     rdi, rdi
000000014248f1aa  7511                 jne      0x14248f1bd
000000014248f1ac  b902000000           mov      ecx, 2
000000014248f1b1  e89ae92000           call     0x14269db50
000000014248f1b6  8bd8                 mov      ebx, eax
000000014248f1b8  e9c7000000           jmp      0x14248f284
000000014248f1bd  b8ffffffff           mov      eax, 0xffffffff
000000014248f1c2  483bf8               cmp      rdi, rax
000000014248f1c5  0f87a9000000         ja       0x14248f274
000000014248f1cb  4889742450           mov      qword ptr [rsp + 0x50], rsi
000000014248f1d0  413b7e10             cmp      edi, dword ptr [r14 + 0x10]
000000014248f1d4  7264                 jb       0x14248f23a
000000014248f1d6  418b4e14             mov      ecx, dword ptr [r14 + 0x14]
000000014248f1da  3bf9                 cmp      edi, ecx
000000014248f1dc  765c                 jbe      0x14248f23a
000000014248f1de  8bd1                 mov      edx, ecx
000000014248f1e0  b808000000           mov      eax, 8
000000014248f1e5  d1ea                 shr      edx, 1
000000014248f1e7  41b901000000         mov      r9d, 1
000000014248f1ed  03d1                 add      edx, ecx
000000014248f1ef  498b0e               mov      rcx, qword ptr [r14]
000000014248f1f2  3bfa                 cmp      edi, edx
000000014248f1f4  0f47d7               cmova    edx, edi
000000014248f1f7  3bd0                 cmp      edx, eax
000000014248f1f9  0f42d0               cmovb    edx, eax
000000014248f1fc  488b01               mov      rax, qword ptr [rcx]
000000014248f1ff  448bc2               mov      r8d, edx
000000014248f202  488d542420           lea      rdx, [rsp + 0x20]
000000014248f207  ff5010               call     qword ptr [rax + 0x10]
000000014248f20a  458b4610             mov      r8d, dword ptr [r14 + 0x10]
000000014248f20e  488bc8               mov      rcx, rax
000000014248f211  498b5608             mov      rdx, qword ptr [r14 + 8]
000000014248f215  e896f0a600           call     0x142efe2b0
000000014248f21a  498b0e               mov      rcx, qword ptr [r14]
000000014248f21d  488bd8               mov      rbx, rax
000000014248f220  488b11               mov      rdx, qword ptr [rcx]
000000014248f223  4c8b4230             mov      r8, qword ptr [rdx + 0x30]
000000014248f227  498b5608             mov      rdx, qword ptr [r14 + 8]
000000014248f22b  41ffd0               call     r8
000000014248f22e  8b442420             mov      eax, dword ptr [rsp + 0x20]
000000014248f232  41894614             mov      dword ptr [r14 + 0x14], eax
000000014248f236  49895e08             mov      qword ptr [r14 + 8], rbx
000000014248f23a  498b5608             mov      rdx, qword ptr [r14 + 8]
000000014248f23e  4c8d4c2460           lea      r9, [rsp + 0x60]
000000014248f243  448bc7               mov      r8d, edi
000000014248f246  41897e10             mov      dword ptr [r14 + 0x10], edi
000000014248f24a  488d4c2468           lea      rcx, [rsp + 0x68]
000000014248f24f  c744246000000000     mov      dword ptr [rsp + 0x60], 0
000000014248f257  4d8d7e10             lea      r15, [r14 + 0x10]
000000014248f25b  e8b0f12000           call     0x14269e410
000000014248f260  488b742450           mov      rsi, qword ptr [rsp + 0x50]
000000014248f265  8bd8                 mov      ebx, eax
000000014248f267  85c0                 test     eax, eax
000000014248f269  7519                 jne      0x14248f284
000000014248f26b  418b07               mov      eax, dword ptr [r15]
000000014248f26e  39442460             cmp      dword ptr [rsp + 0x60], eax
000000014248f272  740e                 je       0x14248f282
000000014248f274  b901000000           mov      ecx, 1
000000014248f279  e8d2e82000           call     0x14269db50
000000014248f27e  8bd8                 mov      ebx, eax
000000014248f280  eb02                 jmp      0x14248f284
000000014248f282  33db                 xor      ebx, ebx
000000014248f284  488d4c2468           lea      rcx, [rsp + 0x68]
000000014248f289  e872ea2000           call     0x14269dd00
000000014248f28e  8bc3                 mov      eax, ebx
000000014248f290  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
000000014248f295  4883c430             add      rsp, 0x30
000000014248f299  415f                 pop      r15
000000014248f29b  415e                 pop      r14
000000014248f29d  5f                   pop      rdi
000000014248f29e  c3                   ret      
