; 0x142cdf8e0..0x142cdf929 linear .pdata disassembly
0000000142cdf8e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cdf8e5  57                   push     rdi
0000000142cdf8e6  4883ec30             sub      rsp, 0x30
0000000142cdf8ea  488bf9               mov      rdi, rcx
0000000142cdf8ed  4c8d050cb12900       lea      r8, [rip + 0x29b10c]
0000000142cdf8f4  b970010000           mov      ecx, 0x170
0000000142cdf8f9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cdf8fe  4533c9               xor      r9d, r9d
0000000142cdf901  ba10000000           mov      edx, 0x10
0000000142cdf906  e8d5e5fcff           call     0x142cadee0
0000000142cdf90b  4c8bc7               mov      r8, rdi
0000000142cdf90e  33d2                 xor      edx, edx
0000000142cdf910  488bc8               mov      rcx, rax
0000000142cdf913  488bd8               mov      rbx, rax
0000000142cdf916  e835eaffff           call     0x142cde350
0000000142cdf91b  488bc3               mov      rax, rbx
0000000142cdf91e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cdf923  4883c430             add      rsp, 0x30
0000000142cdf927  5f                   pop      rdi
0000000142cdf928  c3                   ret      
