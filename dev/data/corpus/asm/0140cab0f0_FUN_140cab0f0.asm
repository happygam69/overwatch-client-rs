; 0x140cab0f0..0x140cab177 linear .pdata disassembly
0000000140cab0f0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cab0f5  57                   push     rdi
0000000140cab0f6  4883ec20             sub      rsp, 0x20
0000000140cab0fa  448b5218             mov      r10d, dword ptr [rdx + 0x18]
0000000140cab0fe  418bd8               mov      ebx, r8d
0000000140cab101  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140cab104  488bf9               mov      rdi, rcx
0000000140cab107  413bc2               cmp      eax, r10d
0000000140cab10a  7351                 jae      0x140cab15d
0000000140cab10c  4c8b4208             mov      r8, qword ptr [rdx + 8]
0000000140cab110  448d4801             lea      r9d, [rax + 1]
0000000140cab114  8bc8                 mov      ecx, eax
0000000140cab116  44894a1c             mov      dword ptr [rdx + 0x1c], r9d
0000000140cab11a  41c1e906             shr      r9d, 6
0000000140cab11e  49d3e8               shr      r8, cl
0000000140cab121  c1e806               shr      eax, 6
0000000140cab124  413bc1               cmp      eax, r9d
0000000140cab127  7417                 je       0x140cab140
0000000140cab129  418d423f             lea      eax, [r10 + 0x3f]
0000000140cab12d  c1e806               shr      eax, 6
0000000140cab130  443bc8               cmp      r9d, eax
0000000140cab133  730b                 jae      0x140cab140
0000000140cab135  488b02               mov      rax, qword ptr [rdx]
0000000140cab138  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000140cab13c  48894a08             mov      qword ptr [rdx + 8], rcx
0000000140cab140  41f6c001             test     r8b, 1
0000000140cab144  7417                 je       0x140cab15d
0000000140cab146  b801000000           mov      eax, 1
0000000140cab14b  03c3                 add      eax, ebx
0000000140cab14d  8907                 mov      dword ptr [rdi], eax
0000000140cab14f  488bc7               mov      rax, rdi
0000000140cab152  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140cab157  4883c420             add      rsp, 0x20
0000000140cab15b  5f                   pop      rdi
0000000140cab15c  c3                   ret      
0000000140cab15d  488bca               mov      rcx, rdx
0000000140cab160  e89bf6fb00           call     0x141c6a800
0000000140cab165  03c3                 add      eax, ebx
0000000140cab167  8907                 mov      dword ptr [rdi], eax
0000000140cab169  488bc7               mov      rax, rdi
0000000140cab16c  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140cab171  4883c420             add      rsp, 0x20
0000000140cab175  5f                   pop      rdi
0000000140cab176  c3                   ret      
