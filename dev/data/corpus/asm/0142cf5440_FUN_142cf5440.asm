; 0x142cf5440..0x142cf5487 linear .pdata disassembly
0000000142cf5440  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf5445  57                   push     rdi
0000000142cf5446  4883ec30             sub      rsp, 0x30
0000000142cf544a  488bf9               mov      rdi, rcx
0000000142cf544d  4c8d05ac552800       lea      r8, [rip + 0x2855ac]
0000000142cf5454  b990050000           mov      ecx, 0x590
0000000142cf5459  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cf545e  4533c9               xor      r9d, r9d
0000000142cf5461  ba10000000           mov      edx, 0x10
0000000142cf5466  e8758afbff           call     0x142cadee0
0000000142cf546b  488bd7               mov      rdx, rdi
0000000142cf546e  488bc8               mov      rcx, rax
0000000142cf5471  488bd8               mov      rbx, rax
0000000142cf5474  e827e1ffff           call     0x142cf35a0
0000000142cf5479  488bc3               mov      rax, rbx
0000000142cf547c  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf5481  4883c430             add      rsp, 0x30
0000000142cf5485  5f                   pop      rdi
0000000142cf5486  c3                   ret      
