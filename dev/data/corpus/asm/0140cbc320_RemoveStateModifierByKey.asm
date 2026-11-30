; 0x140cbc320..0x140cbc3b3 linear .pdata disassembly
0000000140cbc320  4057                 push     rdi
0000000140cbc322  4883ec20             sub      rsp, 0x20
0000000140cbc326  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cbc32e  4c8bc2               mov      r8, rdx
0000000140cbc331  488bf9               mov      rdi, rcx
0000000140cbc334  7477                 je       0x140cbc3ad
0000000140cbc336  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140cbc33b  8b9978080000         mov      ebx, dword ptr [rcx + 0x878]
0000000140cbc341  83eb01               sub      ebx, 1
0000000140cbc344  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000140cbc349  784d                 js       0x140cbc398
0000000140cbc34b  448b0a               mov      r9d, dword ptr [rdx]
0000000140cbc34e  4863d3               movsxd   rdx, ebx
0000000140cbc351  486bca38             imul     rcx, rdx, 0x38
0000000140cbc355  48038f70080000       add      rcx, qword ptr [rdi + 0x870]
0000000140cbc35c  0f1f4000             nop      dword ptr [rax]
0000000140cbc360  44394908             cmp      dword ptr [rcx + 8], r9d
0000000140cbc364  750a                 jne      0x140cbc370
0000000140cbc366  498b4008             mov      rax, qword ptr [r8 + 8]
0000000140cbc36a  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cbc36e  740e                 je       0x140cbc37e
0000000140cbc370  ffcb                 dec      ebx
0000000140cbc372  4883e938             sub      rcx, 0x38
0000000140cbc376  4883ea01             sub      rdx, 1
0000000140cbc37a  79e4                 jns      0x140cbc360
0000000140cbc37c  eb1a                 jmp      0x140cbc398
0000000140cbc37e  488b01               mov      rax, qword ptr [rcx]
0000000140cbc381  ff5008               call     qword ptr [rax + 8]
0000000140cbc384  41b801000000         mov      r8d, 1
0000000140cbc38a  488d8f70080000       lea      rcx, [rdi + 0x870]
0000000140cbc391  8bd3                 mov      edx, ebx
0000000140cbc393  e878a2feff           call     0x140ca6610
0000000140cbc398  488b07               mov      rax, qword ptr [rdi]
0000000140cbc39b  b201                 mov      dl, 1
0000000140cbc39d  488bcf               mov      rcx, rdi
0000000140cbc3a0  ff5068               call     qword ptr [rax + 0x68]
0000000140cbc3a3  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cbc3a8  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cbc3ad  4883c420             add      rsp, 0x20
0000000140cbc3b1  5f                   pop      rdi
0000000140cbc3b2  c3                   ret      
