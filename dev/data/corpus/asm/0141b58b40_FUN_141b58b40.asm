; 0x141b58b40..0x141b58bbe linear .pdata disassembly
0000000141b58b40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141b58b45  57                   push     rdi
0000000141b58b46  4883ec30             sub      rsp, 0x30
0000000141b58b4a  498bf8               mov      rdi, r8
0000000141b58b4d  488bda               mov      rbx, rdx
0000000141b58b50  4c8d442420           lea      r8, [rsp + 0x20]
0000000141b58b55  e896010000           call     0x141b58cf0
0000000141b58b5a  84c0                 test     al, al
0000000141b58b5c  750b                 jne      0x141b58b69
0000000141b58b5e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141b58b63  4883c430             add      rsp, 0x30
0000000141b58b67  5f                   pop      rdi
0000000141b58b68  c3                   ret      
0000000141b58b69  0fb64b20             movzx    ecx, byte ptr [rbx + 0x20]
0000000141b58b6d  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000141b58b72  85c9                 test     ecx, ecx
0000000141b58b74  7437                 je       0x141b58bad
0000000141b58b76  83e901               sub      ecx, 1
0000000141b58b79  742e                 je       0x141b58ba9
0000000141b58b7b  83f901               cmp      ecx, 1
0000000141b58b7e  7414                 je       0x141b58b94
0000000141b58b80  0f57c0               xorps    xmm0, xmm0
0000000141b58b83  b001                 mov      al, 1
0000000141b58b85  f30f1107             movss    dword ptr [rdi], xmm0
0000000141b58b89  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141b58b8e  4883c430             add      rsp, 0x30
0000000141b58b92  5f                   pop      rdi
0000000141b58b93  c3                   ret      
0000000141b58b94  0fc6c0aa             shufps   xmm0, xmm0, 0xaa
0000000141b58b98  b001                 mov      al, 1
0000000141b58b9a  f30f1107             movss    dword ptr [rdi], xmm0
0000000141b58b9e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141b58ba3  4883c430             add      rsp, 0x30
0000000141b58ba7  5f                   pop      rdi
0000000141b58ba8  c3                   ret      
0000000141b58ba9  0fc6c055             shufps   xmm0, xmm0, 0x55
0000000141b58bad  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000141b58bb2  b001                 mov      al, 1
0000000141b58bb4  f30f1107             movss    dword ptr [rdi], xmm0
0000000141b58bb8  4883c430             add      rsp, 0x30
0000000141b58bbc  5f                   pop      rdi
0000000141b58bbd  c3                   ret      
