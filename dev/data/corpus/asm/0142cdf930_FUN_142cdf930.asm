; 0x142cdf930..0x142cdf987 linear .pdata disassembly
0000000142cdf930  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cdf935  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cdf93a  57                   push     rdi
0000000142cdf93b  4883ec30             sub      rsp, 0x30
0000000142cdf93f  488bfa               mov      rdi, rdx
0000000142cdf942  4c8d05b7b02900       lea      r8, [rip + 0x29b0b7]
0000000142cdf949  488bf1               mov      rsi, rcx
0000000142cdf94c  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cdf951  ba10000000           mov      edx, 0x10
0000000142cdf956  b970010000           mov      ecx, 0x170
0000000142cdf95b  4533c9               xor      r9d, r9d
0000000142cdf95e  e87de5fcff           call     0x142cadee0
0000000142cdf963  4c8bc7               mov      r8, rdi
0000000142cdf966  488bd6               mov      rdx, rsi
0000000142cdf969  488bc8               mov      rcx, rax
0000000142cdf96c  488bd8               mov      rbx, rax
0000000142cdf96f  e8dce9ffff           call     0x142cde350
0000000142cdf974  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cdf979  488bc3               mov      rax, rbx
0000000142cdf97c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cdf981  4883c430             add      rsp, 0x30
0000000142cdf985  5f                   pop      rdi
0000000142cdf986  c3                   ret      
