; 0x141feab40..0x141feac8b linear .pdata disassembly
0000000141feab40  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141feab45  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000141feab4a  56                   push     rsi
0000000141feab4b  57                   push     rdi
0000000141feab4c  4154                 push     r12
0000000141feab4e  4156                 push     r14
0000000141feab50  4157                 push     r15
0000000141feab52  4883ec20             sub      rsp, 0x20
0000000141feab56  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000141feab59  488bf9               mov      rdi, rcx
0000000141feab5c  4533ff               xor      r15d, r15d
0000000141feab5f  8bda                 mov      ebx, edx
0000000141feab61  8d0c00               lea      ecx, [rax + rax]
0000000141feab64  d1f9                 sar      ecx, 1
0000000141feab66  85c0                 test     eax, eax
0000000141feab68  790c                 jns      0x141feab76
0000000141feab6a  488d770c             lea      rsi, [rdi + 0xc]
0000000141feab6e  3bd1                 cmp      edx, ecx
0000000141feab70  0f8ef7000000         jle      0x141feac6d
0000000141feab76  85c9                 test     ecx, ecx
0000000141feab78  740d                 je       0x141feab87
0000000141feab7a  8bc1                 mov      eax, ecx
0000000141feab7c  d1f8                 sar      eax, 1
0000000141feab7e  03c8                 add      ecx, eax
0000000141feab80  3bca                 cmp      ecx, edx
0000000141feab82  0f4cca               cmovl    ecx, edx
0000000141feab85  8bd9                 mov      ebx, ecx
0000000141feab87  8d14dd00000000       lea      edx, [rbx*8]
0000000141feab8e  41b801000000         mov      r8d, 1
0000000141feab94  488d0d7d71a101       lea      rcx, [rip + 0x1a1717d]
0000000141feab9b  e8f088c3ff           call     0x141c23490
0000000141feaba0  4885c0               test     rax, rax
0000000141feaba3  488d770c             lea      rsi, [rdi + 0xc]
0000000141feaba7  418bef               mov      ebp, r15d
0000000141feabaa  4c8be0               mov      r12, rax
0000000141feabad  0f45eb               cmovne   ebp, ebx
0000000141feabb0  0f84b7000000         je       0x141feac6d
0000000141feabb6  458bf7               mov      r14d, r15d
0000000141feabb9  4c8b07               mov      r8, qword ptr [rdi]
0000000141feabbc  498bd4               mov      rdx, r12
0000000141feabbf  4c896c2450           mov      qword ptr [rsp + 0x50], r13
0000000141feabc4  448b6f08             mov      r13d, dword ptr [rdi + 8]
0000000141feabc8  413bed               cmp      ebp, r13d
0000000141feabcb  440f4ced             cmovl    r13d, ebp
0000000141feabcf  4963c5               movsxd   rax, r13d
0000000141feabd2  4d8d0cc4             lea      r9, [r12 + rax*8]
0000000141feabd6  4d3be1               cmp      r12, r9
0000000141feabd9  7422                 je       0x141feabfd
0000000141feabdb  0f1f440000           nop      dword ptr [rax + rax]
0000000141feabe0  498bc8               mov      rcx, r8
0000000141feabe3  4983c008             add      r8, 8
0000000141feabe7  488b01               mov      rax, qword ptr [rcx]
0000000141feabea  4c8939               mov      qword ptr [rcx], r15
0000000141feabed  488902               mov      qword ptr [rdx], rax
0000000141feabf0  4883c208             add      rdx, 8
0000000141feabf4  493bd1               cmp      rdx, r9
0000000141feabf7  75e7                 jne      0x141feabe0
0000000141feabf9  488d770c             lea      rsi, [rdi + 0xc]
0000000141feabfd  488b1f               mov      rbx, qword ptr [rdi]
0000000141feac00  48634708             movsxd   rax, dword ptr [rdi + 8]
0000000141feac04  4c8d3cc3             lea      r15, [rbx + rax*8]
0000000141feac08  493bdf               cmp      rbx, r15
0000000141feac0b  7418                 je       0x141feac25
0000000141feac0d  0f1f00               nop      dword ptr [rax]
0000000141feac10  488bcb               mov      rcx, rbx
0000000141feac13  e878d3ffff           call     0x141fe7f90
0000000141feac18  4883c308             add      rbx, 8
0000000141feac1c  493bdf               cmp      rbx, r15
0000000141feac1f  75ef                 jne      0x141feac10
0000000141feac21  488d770c             lea      rsi, [rdi + 0xc]
0000000141feac25  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000141feac29  7c0f                 jl       0x141feac3a
0000000141feac2b  488b17               mov      rdx, qword ptr [rdi]
0000000141feac2e  488d0de370a101       lea      rcx, [rip + 0x1a170e3]
0000000141feac35  e856d558fe           call     0x140578190
0000000141feac3a  41c1e61f             shl      r14d, 0x1f
0000000141feac3e  0fbaf51f             btr      ebp, 0x1f
0000000141feac42  440bf5               or       r14d, ebp
0000000141feac45  44896f08             mov      dword ptr [rdi + 8], r13d
0000000141feac49  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000141feac4e  b001                 mov      al, 1
0000000141feac50  448936               mov      dword ptr [rsi], r14d
0000000141feac53  4c8927               mov      qword ptr [rdi], r12
0000000141feac56  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000141feac5b  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000141feac60  4883c420             add      rsp, 0x20
0000000141feac64  415f                 pop      r15
0000000141feac66  415e                 pop      r14
0000000141feac68  415c                 pop      r12
0000000141feac6a  5f                   pop      rdi
0000000141feac6b  5e                   pop      rsi
0000000141feac6c  c3                   ret      
0000000141feac6d  448b770c             mov      r14d, dword ptr [rdi + 0xc]
0000000141feac71  4c8b27               mov      r12, qword ptr [rdi]
0000000141feac74  438d2c36             lea      ebp, [r14 + r14]
0000000141feac78  41c1ee1f             shr      r14d, 0x1f
0000000141feac7c  d1fd                 sar      ebp, 1
0000000141feac7e  4d85e4               test     r12, r12
0000000141feac81  0f8532ffffff         jne      0x141feabb9
0000000141feac87  32c0                 xor      al, al
0000000141feac89  ebcb                 jmp      0x141feac56
