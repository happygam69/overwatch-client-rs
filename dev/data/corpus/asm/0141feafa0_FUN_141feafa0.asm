; 0x141feafa0..0x141feb18e linear .pdata disassembly
0000000141feafa0  4053                 push     rbx
0000000141feafa2  57                   push     rdi
0000000141feafa3  4154                 push     r12
0000000141feafa5  4883ec20             sub      rsp, 0x20
0000000141feafa9  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000141feafac  4533e4               xor      r12d, r12d
0000000141feafaf  4c8bca               mov      r9, rdx
0000000141feafb2  488bd9               mov      rbx, rcx
0000000141feafb5  85c0                 test     eax, eax
0000000141feafb7  7407                 je       0x141feafc0
0000000141feafb9  ffc8                 dec      eax
0000000141feafbb  234210               and      eax, dword ptr [rdx + 0x10]
0000000141feafbe  eb03                 jmp      0x141feafc3
0000000141feafc0  418bc4               mov      eax, r12d
0000000141feafc3  4898                 cdqe     
0000000141feafc5  4d8bd4               mov      r10, r12
0000000141feafc8  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000141feafcd  418bd4               mov      edx, r12d
0000000141feafd0  4c89742450           mov      qword ptr [rsp + 0x50], r14
0000000141feafd5  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000141feafda  488d3cc500000000     lea      rdi, [rax*8]
0000000141feafe2  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000141feafe6  488b0c07             mov      rcx, qword ptr [rdi + rax]
0000000141feafea  4885c9               test     rcx, rcx
0000000141feafed  0f85d2000000         jne      0x141feb0c5
0000000141feaff3  4d8921               mov      qword ptr [r9], r12
0000000141feaff6  488b4318             mov      rax, qword ptr [rbx + 0x18]
0000000141feaffa  4c890c07             mov      qword ptr [rdi + rax], r9
0000000141feaffe  8b4314               mov      eax, dword ptr [rbx + 0x14]
0000000141feb001  ffc0                 inc      eax
0000000141feb003  894314               mov      dword ptr [rbx + 0x14], eax
0000000141feb006  44386309             cmp      byte ptr [rbx + 9], r12b
0000000141feb00a  0f845d010000         je       0x141feb16d
0000000141feb010  8b4b10               mov      ecx, dword ptr [rbx + 0x10]
0000000141feb013  81f9dc3f0000         cmp      ecx, 0x3fdc
0000000141feb019  0f8d4e010000         jge      0x141feb16d
0000000141feb01f  440fb64308           movzx    r8d, byte ptr [rbx + 8]
0000000141feb024  413bd0               cmp      edx, r8d
0000000141feb027  730d                 jae      0x141feb036
0000000141feb029  33d2                 xor      edx, edx
0000000141feb02b  f7f1                 div      ecx
0000000141feb02d  413bc0               cmp      eax, r8d
0000000141feb030  0f8237010000         jb       0x141feb16d
0000000141feb036  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000141feb03a  448d3c09             lea      r15d, [rcx + rcx]
0000000141feb03e  428d3cfd00000000     lea      edi, [r15*8]
0000000141feb046  41b801000000         mov      r8d, 1
0000000141feb04c  8bd7                 mov      edx, edi
0000000141feb04e  488d4b20             lea      rcx, [rbx + 0x20]
0000000141feb052  ff5030               call     qword ptr [rax + 0x30]
0000000141feb055  488bf0               mov      rsi, rax
0000000141feb058  4885c0               test     rax, rax
0000000141feb05b  0f8413010000         je       0x141feb174
0000000141feb061  8bd7                 mov      edx, edi
0000000141feb063  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000141feb068  488bc8               mov      rcx, rax
0000000141feb06b  e8c083c3ff           call     0x141c23430
0000000141feb070  418d6fff             lea      ebp, [r15 - 1]
0000000141feb074  458bdc               mov      r11d, r12d
0000000141feb077  44396310             cmp      dword ptr [rbx + 0x10], r12d
0000000141feb07b  0f8ecc000000         jle      0x141feb14d
0000000141feb081  4d8bd4               mov      r10, r12
0000000141feb084  0f1f4000             nop      dword ptr [rax]
0000000141feb088  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141feb090  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000141feb094  4d39240a             cmp      qword ptr [r10 + rcx], r12
0000000141feb098  0f849e000000         je       0x141feb13c
0000000141feb09e  4863fd               movsxd   rdi, ebp
0000000141feb0a1  4d8b040a             mov      r8, qword ptr [r10 + rcx]
0000000141feb0a5  498b00               mov      rax, qword ptr [r8]
0000000141feb0a8  4989040a             mov      qword ptr [r10 + rcx], rax
0000000141feb0ac  49634010             movsxd   rax, dword ptr [r8 + 0x10]
0000000141feb0b0  4823c7               and      rax, rdi
0000000141feb0b3  488b14c6             mov      rdx, qword ptr [rsi + rax*8]
0000000141feb0b7  4885d2               test     rdx, rdx
0000000141feb0ba  7549                 jne      0x141feb105
0000000141feb0bc  4c8904c6             mov      qword ptr [rsi + rax*8], r8
0000000141feb0c0  4d8920               mov      qword ptr [r8], r12
0000000141feb0c3  eb69                 jmp      0x141feb12e
0000000141feb0c5  4d8b5918             mov      r11, qword ptr [r9 + 0x18]
0000000141feb0c9  0f1f8000000000       nop      dword ptr [rax]
0000000141feb0d0  4c395918             cmp      qword ptr [rcx + 0x18], r11
0000000141feb0d4  0f849a000000         je       0x141feb174
0000000141feb0da  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000141feb0de  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000141feb0e2  7c0d                 jl       0x141feb0f1
0000000141feb0e4  4c8bd1               mov      r10, rcx
0000000141feb0e7  ffc2                 inc      edx
0000000141feb0e9  488b09               mov      rcx, qword ptr [rcx]
0000000141feb0ec  4885c9               test     rcx, rcx
0000000141feb0ef  75df                 jne      0x141feb0d0
0000000141feb0f1  498909               mov      qword ptr [r9], rcx
0000000141feb0f4  4d85d2               test     r10, r10
0000000141feb0f7  0f84f9feffff         je       0x141feaff6
0000000141feb0fd  4d890a               mov      qword ptr [r10], r9
0000000141feb100  e9f9feffff           jmp      0x141feaffe
0000000141feb105  488b02               mov      rax, qword ptr [rdx]
0000000141feb108  4885c0               test     rax, rax
0000000141feb10b  7418                 je       0x141feb125
0000000141feb10d  4d8b4810             mov      r9, qword ptr [r8 + 0x10]
0000000141feb111  4c394810             cmp      qword ptr [rax + 0x10], r9
0000000141feb115  7c0e                 jl       0x141feb125
0000000141feb117  488b08               mov      rcx, qword ptr [rax]
0000000141feb11a  488bd0               mov      rdx, rax
0000000141feb11d  488bc1               mov      rax, rcx
0000000141feb120  4885c9               test     rcx, rcx
0000000141feb123  75ec                 jne      0x141feb111
0000000141feb125  488b02               mov      rax, qword ptr [rdx]
0000000141feb128  498900               mov      qword ptr [r8], rax
0000000141feb12b  4c8902               mov      qword ptr [rdx], r8
0000000141feb12e  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000141feb132  4d39240a             cmp      qword ptr [r10 + rcx], r12
0000000141feb136  0f8565ffffff         jne      0x141feb0a1
0000000141feb13c  41ffc3               inc      r11d
0000000141feb13f  4983c208             add      r10, 8
0000000141feb143  443b5b10             cmp      r11d, dword ptr [rbx + 0x10]
0000000141feb147  0f8c43ffffff         jl       0x141feb090
0000000141feb14d  488b5320             mov      rdx, qword ptr [rbx + 0x20]
0000000141feb151  488d4b20             lea      rcx, [rbx + 0x20]
0000000141feb155  4c8b4240             mov      r8, qword ptr [rdx + 0x40]
0000000141feb159  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000141feb15d  41ffd0               call     r8
0000000141feb160  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000141feb165  48897318             mov      qword ptr [rbx + 0x18], rsi
0000000141feb169  44897b10             mov      dword ptr [rbx + 0x10], r15d
0000000141feb16d  b801000000           mov      eax, 1
0000000141feb172  eb02                 jmp      0x141feb176
0000000141feb174  33c0                 xor      eax, eax
0000000141feb176  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000141feb17b  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000141feb180  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000141feb185  4883c420             add      rsp, 0x20
0000000141feb189  415c                 pop      r12
0000000141feb18b  5f                   pop      rdi
0000000141feb18c  5b                   pop      rbx
0000000141feb18d  c3                   ret      
