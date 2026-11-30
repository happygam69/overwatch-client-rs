; 0x1424e9430..0x1424e951e linear .pdata disassembly
00000001424e9430  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001424e9435  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424e943a  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424e943f  57                   push     rdi
00000001424e9440  4154                 push     r12
00000001424e9442  4155                 push     r13
00000001424e9444  4156                 push     r14
00000001424e9446  4157                 push     r15
00000001424e9448  4883ec20             sub      rsp, 0x20
00000001424e944c  488bf1               mov      rsi, rcx
00000001424e944f  458be1               mov      r12d, r9d
00000001424e9452  8bda                 mov      ebx, edx
00000001424e9454  4883c138             add      rcx, 0x38
00000001424e9458  488bd6               mov      rdx, rsi
00000001424e945b  4d8be8               mov      r13, r8
00000001424e945e  e86d35faff           call     0x14248c9d0
00000001424e9463  4c8bf8               mov      r15, rax
00000001424e9466  4885f6               test     rsi, rsi
00000001424e9469  7404                 je       0x1424e946f
00000001424e946b  f0ff4608             lock inc dword ptr [rsi + 8]
00000001424e946f  837c247000           cmp      dword ptr [rsp + 0x70], 0
00000001424e9474  750a                 jne      0x1424e9480
00000001424e9476  c7860001000000000000 mov      dword ptr [rsi + 0x100], 0
00000001424e9480  4c8db6f0000000       lea      r14, [rsi + 0xf0]
00000001424e9487  899e08010000         mov      dword ptr [rsi + 0x108], ebx
00000001424e948d  418b5e10             mov      ebx, dword ptr [r14 + 0x10]
00000001424e9491  428d1423             lea      edx, [rbx + r12]
00000001424e9495  413b5614             cmp      edx, dword ptr [r14 + 0x14]
00000001424e9499  7608                 jbe      0x1424e94a3
00000001424e949b  498bce               mov      rcx, r14
00000001424e949e  e80d3378ff           call     0x141c6c7b0
00000001424e94a3  418b4e10             mov      ecx, dword ptr [r14 + 0x10]
00000001424e94a7  498b4608             mov      rax, qword ptr [r14 + 8]
00000001424e94ab  448bc1               mov      r8d, ecx
00000001424e94ae  442bc3               sub      r8d, ebx
00000001424e94b1  492bc8               sub      rcx, r8
00000001424e94b4  4803c8               add      rcx, rax
00000001424e94b7  4903cc               add      rcx, r12
00000001424e94ba  488d1418             lea      rdx, [rax + rbx]
00000001424e94be  e8ed4da100           call     0x142efe2b0
00000001424e94c3  498b4e08             mov      rcx, qword ptr [r14 + 8]
00000001424e94c7  4d8bc4               mov      r8, r12
00000001424e94ca  4803cb               add      rcx, rbx
00000001424e94cd  498bd5               mov      rdx, r13
00000001424e94d0  e8db4da100           call     0x142efe2b0
00000001424e94d5  45016610             add      dword ptr [r14 + 0x10], r12d
00000001424e94d9  4d85ff               test     r15, r15
00000001424e94dc  7408                 je       0x1424e94e6
00000001424e94de  90                   nop      
00000001424e94df  49c70700000000       mov      qword ptr [r15], 0
00000001424e94e6  b8ffffffff           mov      eax, 0xffffffff
00000001424e94eb  f00fc14608           lock xadd dword ptr [rsi + 8], eax
00000001424e94f0  83f801               cmp      eax, 1
00000001424e94f3  750a                 jne      0x1424e94ff
00000001424e94f5  90                   nop      
00000001424e94f6  488bce               mov      rcx, rsi
00000001424e94f9  488b06               mov      rax, qword ptr [rsi]
00000001424e94fc  ff5008               call     qword ptr [rax + 8]
00000001424e94ff  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
00000001424e9504  b001                 mov      al, 1
00000001424e9506  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
00000001424e950b  488b742468           mov      rsi, qword ptr [rsp + 0x68]
00000001424e9510  4883c420             add      rsp, 0x20
00000001424e9514  415f                 pop      r15
00000001424e9516  415e                 pop      r14
00000001424e9518  415d                 pop      r13
00000001424e951a  415c                 pop      r12
00000001424e951c  5f                   pop      rdi
00000001424e951d  c3                   ret      
