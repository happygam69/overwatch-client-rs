; 0x142cc4530..0x142cc459c linear .pdata disassembly
0000000142cc4530  4883ec48             sub      rsp, 0x48
0000000142cc4534  b8ff3f0000           mov      eax, 0x3fff
0000000142cc4539  663bc1               cmp      ax, cx
0000000142cc453c  7659                 jbe      0x142cc4597
0000000142cc453e  488b057bc65d01       mov      rax, qword ptr [rip + 0x15dc67b]
0000000142cc4545  440fb7d1             movzx    r10d, cx
0000000142cc4549  4a8b0cd0             mov      rcx, qword ptr [rax + r10*8]
0000000142cc454d  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4557  483bc8               cmp      rcx, rax
0000000142cc455a  743b                 je       0x142cc4597
0000000142cc455c  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cc4560  48b8b25f4dd4889b26b3 movabs   rax, 0xb3269b88d44d5fb2
0000000142cc456a  410f1009             movups   xmm1, xmmword ptr [r9]
0000000142cc456e  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cc4573  4c8b4c2470           mov      r9, qword ptr [rsp + 0x70]
0000000142cc4578  4803c8               add      rcx, rax
0000000142cc457b  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4585  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cc458a  4833c8               xor      rcx, rax
0000000142cc458d  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cc4592  e8a9cfffff           call     0x142cc1540
0000000142cc4597  4883c448             add      rsp, 0x48
0000000142cc459b  c3                   ret      
