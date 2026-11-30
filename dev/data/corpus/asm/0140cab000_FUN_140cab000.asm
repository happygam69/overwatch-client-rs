; 0x140cab000..0x140cab089 linear .pdata disassembly
0000000140cab000  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab005  57                   push     rdi
0000000140cab006  8b5918               mov      ebx, dword ptr [rcx + 0x18]
0000000140cab009  4c8d15007bbc02       lea      r10, [rip + 0x2bc7b00]
0000000140cab010  488bc1               mov      rax, rcx
0000000140cab013  4533c9               xor      r9d, r9d
0000000140cab016  8b501c               mov      edx, dword ptr [rax + 0x1c]
0000000140cab019  418b3a               mov      edi, dword ptr [r10]
0000000140cab01c  3bd3                 cmp      edx, ebx
0000000140cab01e  7339                 jae      0x140cab059
0000000140cab020  4c8b4008             mov      r8, qword ptr [rax + 8]
0000000140cab024  448d5a01             lea      r11d, [rdx + 1]
0000000140cab028  8bca                 mov      ecx, edx
0000000140cab02a  4489581c             mov      dword ptr [rax + 0x1c], r11d
0000000140cab02e  41c1eb06             shr      r11d, 6
0000000140cab032  49d3e8               shr      r8, cl
0000000140cab035  c1ea06               shr      edx, 6
0000000140cab038  413bd3               cmp      edx, r11d
0000000140cab03b  7416                 je       0x140cab053
0000000140cab03d  8d4b3f               lea      ecx, [rbx + 0x3f]
0000000140cab040  c1e906               shr      ecx, 6
0000000140cab043  443bd9               cmp      r11d, ecx
0000000140cab046  730b                 jae      0x140cab053
0000000140cab048  488b08               mov      rcx, qword ptr [rax]
0000000140cab04b  4a8b14d9             mov      rdx, qword ptr [rcx + r11*8]
0000000140cab04f  48895008             mov      qword ptr [rax + 8], rdx
0000000140cab053  41f6c001             test     r8b, 1
0000000140cab057  7520                 jne      0x140cab079
0000000140cab059  41ffc1               inc      r9d
0000000140cab05c  4983c204             add      r10, 4
0000000140cab060  4183f902             cmp      r9d, 2
0000000140cab064  72b0                 jb       0x140cab016
0000000140cab066  ba20000000           mov      edx, 0x20
0000000140cab06b  488bc8               mov      rcx, rax
0000000140cab06e  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000140cab073  5f                   pop      rdi
0000000140cab074  e9778297ff           jmp      0x1406232f0
0000000140cab079  8bd7                 mov      edx, edi
0000000140cab07b  488bc8               mov      rcx, rax
0000000140cab07e  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000140cab083  5f                   pop      rdi
0000000140cab084  e9678297ff           jmp      0x1406232f0
