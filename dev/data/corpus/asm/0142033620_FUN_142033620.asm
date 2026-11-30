; 0x142033620..0x1420336df linear .pdata disassembly
0000000142033620  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142033625  55                   push     rbp
0000000142033626  57                   push     rdi
0000000142033627  4154                 push     r12
0000000142033629  4156                 push     r14
000000014203362b  4157                 push     r15
000000014203362d  4883ec20             sub      rsp, 0x20
0000000142033631  4c8be2               mov      r12, rdx
0000000142033634  488be9               mov      rbp, rcx
0000000142033637  ba00040000           mov      edx, 0x400
000000014203363c  33c0                 xor      eax, eax
000000014203363e  f00fb191e8070000     lock cmpxchg dword ptr [rcx + 0x7e8], edx
0000000142033646  740c                 je       0x142033654
0000000142033648  4881c1e8070000       add      rcx, 0x7e8
000000014203364f  e87c8dc2ff           call     0x141c5c3d0
0000000142033654  488bbdf0070000       mov      rdi, qword ptr [rbp + 0x7f0]
000000014203365b  4533ff               xor      r15d, r15d
000000014203365e  458bf7               mov      r14d, r15d
0000000142033661  4885ff               test     rdi, rdi
0000000142033664  7460                 je       0x1420336c6
0000000142033666  4889742458           mov      qword ptr [rsp + 0x58], rsi
000000014203366b  0f1f440000           nop      dword ptr [rax + rax]
0000000142033670  488b07               mov      rax, qword ptr [rdi]
0000000142033673  488bcf               mov      rcx, rdi
0000000142033676  488b7708             mov      rsi, qword ptr [rdi + 8]
000000014203367a  ff5030               call     qword ptr [rax + 0x30]
000000014203367d  493bc4               cmp      rax, r12
0000000142033680  7534                 jne      0x1420336b6
0000000142033682  4839bdf0070000       cmp      qword ptr [rbp + 0x7f0], rdi
0000000142033689  7507                 jne      0x142033692
000000014203368b  4889b5f0070000       mov      qword ptr [rbp + 0x7f0], rsi
0000000142033692  4839bdf8070000       cmp      qword ptr [rbp + 0x7f8], rdi
0000000142033699  7507                 jne      0x1420336a2
000000014203369b  4c89b5f8070000       mov      qword ptr [rbp + 0x7f8], r14
00000001420336a2  4d85f6               test     r14, r14
00000001420336a5  7404                 je       0x1420336ab
00000001420336a7  49897608             mov      qword ptr [r14 + 8], rsi
00000001420336ab  488b07               mov      rax, qword ptr [rdi]
00000001420336ae  488bcf               mov      rcx, rdi
00000001420336b1  ff5020               call     qword ptr [rax + 0x20]
00000001420336b4  eb03                 jmp      0x1420336b9
00000001420336b6  4c8bf7               mov      r14, rdi
00000001420336b9  488bfe               mov      rdi, rsi
00000001420336bc  4885f6               test     rsi, rsi
00000001420336bf  75af                 jne      0x142033670
00000001420336c1  488b742458           mov      rsi, qword ptr [rsp + 0x58]
00000001420336c6  4487bde8070000       xchg     dword ptr [rbp + 0x7e8], r15d
00000001420336cd  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
00000001420336d2  4883c420             add      rsp, 0x20
00000001420336d6  415f                 pop      r15
00000001420336d8  415e                 pop      r14
00000001420336da  415c                 pop      r12
00000001420336dc  5f                   pop      rdi
00000001420336dd  5d                   pop      rbp
00000001420336de  c3                   ret      
