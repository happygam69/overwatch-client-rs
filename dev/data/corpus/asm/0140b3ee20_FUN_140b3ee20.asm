; 0x140b3ee20..0x140b3eea9 linear .pdata disassembly
0000000140b3ee20  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140b3ee25  57                   push     rdi
0000000140b3ee26  4883ec60             sub      rsp, 0x60
0000000140b3ee2a  488b050f71f802       mov      rax, qword ptr [rip + 0x2f8710f]
0000000140b3ee31  4833c4               xor      rax, rsp
0000000140b3ee34  4889442458           mov      qword ptr [rsp + 0x58], rax
0000000140b3ee39  488bf9               mov      rdi, rcx
0000000140b3ee3c  e87fee6001           call     0x14214dcc0
0000000140b3ee41  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140b3ee46  488bd8               mov      rbx, rax
0000000140b3ee49  e85240e000           call     0x141942ea0
0000000140b3ee4e  488b93c0000000       mov      rdx, qword ptr [rbx + 0xc0]
0000000140b3ee55  4c8d442420           lea      r8, [rsp + 0x20]
0000000140b3ee5a  488bcf               mov      rcx, rdi
0000000140b3ee5d  e88e8a0000           call     0x140b478f0
0000000140b3ee62  488b542420           mov      rdx, qword ptr [rsp + 0x20]
0000000140b3ee67  488d8fd0010000       lea      rcx, [rdi + 0x1d0]
0000000140b3ee6e  e84da30701           call     0x141bb91c0
0000000140b3ee73  85c0                 test     eax, eax
0000000140b3ee75  7410                 je       0x140b3ee87
0000000140b3ee77  488bcf               mov      rcx, rdi
0000000140b3ee7a  e861950000           call     0x140b483e0
0000000140b3ee7f  488bcf               mov      rcx, rdi
0000000140b3ee82  e859a90000           call     0x140b497e0
0000000140b3ee87  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140b3ee8c  e82f40e000           call     0x141942ec0
0000000140b3ee91  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
0000000140b3ee96  4833cc               xor      rcx, rsp
0000000140b3ee99  e8a24eb801           call     0x1426c3d40
0000000140b3ee9e  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000140b3eea3  4883c460             add      rsp, 0x60
0000000140b3eea7  5f                   pop      rdi
0000000140b3eea8  c3                   ret      
