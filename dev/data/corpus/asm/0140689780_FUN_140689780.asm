; 0x140689780..0x1406897b4 linear .pdata disassembly
0000000140689780  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140689785  57                   push     rdi
0000000140689786  4883ec20             sub      rsp, 0x20
000000014068978a  8bda                 mov      ebx, edx
000000014068978c  488bf9               mov      rdi, rcx
000000014068978f  e8dce76500           call     0x140ce7f70
0000000140689794  f6c301               test     bl, 1
0000000140689797  740d                 je       0x1406897a6
0000000140689799  ba10040000           mov      edx, 0x410
000000014068979e  488bcf               mov      rcx, rdi
00000001406897a1  e8ea675201           call     0x141baff90
00000001406897a6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001406897ab  488bc7               mov      rax, rdi
00000001406897ae  4883c420             add      rsp, 0x20
00000001406897b2  5f                   pop      rdi
00000001406897b3  c3                   ret      
