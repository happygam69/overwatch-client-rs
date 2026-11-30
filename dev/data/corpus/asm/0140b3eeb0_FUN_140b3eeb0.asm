; 0x140b3eeb0..0x140b3eef3 linear .pdata disassembly
0000000140b3eeb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3eeb5  57                   push     rdi
0000000140b3eeb6  4883ec20             sub      rsp, 0x20
0000000140b3eeba  488bf9               mov      rdi, rcx
0000000140b3eebd  8bda                 mov      ebx, edx
0000000140b3eebf  4881c1d0010000       add      rcx, 0x1d0
0000000140b3eec6  e8d59f0701           call     0x141bb8ea0
0000000140b3eecb  488bcf               mov      rcx, rdi
0000000140b3eece  e82dc96001           call     0x14214b800
0000000140b3eed3  f6c301               test     bl, 1
0000000140b3eed6  740d                 je       0x140b3eee5
0000000140b3eed8  ba08020000           mov      edx, 0x208
0000000140b3eedd  488bcf               mov      rcx, rdi
0000000140b3eee0  e8ab100701           call     0x141baff90
0000000140b3eee5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3eeea  488bc7               mov      rax, rdi
0000000140b3eeed  4883c420             add      rsp, 0x20
0000000140b3eef1  5f                   pop      rdi
0000000140b3eef2  c3                   ret      
