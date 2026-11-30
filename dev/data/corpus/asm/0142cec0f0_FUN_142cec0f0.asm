; 0x142cec0f0..0x142cec137 linear .pdata disassembly
0000000142cec0f0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cec0f5  57                   push     rdi
0000000142cec0f6  4883ec30             sub      rsp, 0x30
0000000142cec0fa  488bf9               mov      rdi, rcx
0000000142cec0fd  4c8d05fce82800       lea      r8, [rip + 0x28e8fc]
0000000142cec104  b960030000           mov      ecx, 0x360
0000000142cec109  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cec10e  4533c9               xor      r9d, r9d
0000000142cec111  ba10000000           mov      edx, 0x10
0000000142cec116  e8c51dfcff           call     0x142cadee0
0000000142cec11b  488bd7               mov      rdx, rdi
0000000142cec11e  488bc8               mov      rcx, rax
0000000142cec121  488bd8               mov      rbx, rax
0000000142cec124  e81746ffff           call     0x142ce0740
0000000142cec129  488bc3               mov      rax, rbx
0000000142cec12c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cec131  4883c430             add      rsp, 0x30
0000000142cec135  5f                   pop      rdi
0000000142cec136  c3                   ret      
