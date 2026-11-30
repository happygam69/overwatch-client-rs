; 0x141ae3f60..0x141ae3fb1 linear .pdata disassembly
0000000141ae3f60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141ae3f65  57                   push     rdi
0000000141ae3f66  4883ec20             sub      rsp, 0x20
0000000141ae3f6a  498bc0               mov      rax, r8
0000000141ae3f6d  488bfa               mov      rdi, rdx
0000000141ae3f70  4c8bc2               mov      r8, rdx
0000000141ae3f73  4533c9               xor      r9d, r9d
0000000141ae3f76  488bd0               mov      rdx, rax
0000000141ae3f79  488bd9               mov      rbx, rcx
0000000141ae3f7c  e83f000000           call     0x141ae3fc0
0000000141ae3f81  f30f10832c2d0000     movss    xmm0, dword ptr [rbx + 0x2d2c]
0000000141ae3f89  488bc7               mov      rax, rdi
0000000141ae3f8c  f30f590564d04901     mulss    xmm0, dword ptr [rip + 0x149d064]
0000000141ae3f94  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141ae3f99  f30f584704           addss    xmm0, dword ptr [rdi + 4]
0000000141ae3f9e  f30f5c05720b4a01     subss    xmm0, dword ptr [rip + 0x14a0b72]
0000000141ae3fa6  f30f114704           movss    dword ptr [rdi + 4], xmm0
0000000141ae3fab  4883c420             add      rsp, 0x20
0000000141ae3faf  5f                   pop      rdi
0000000141ae3fb0  c3                   ret      
