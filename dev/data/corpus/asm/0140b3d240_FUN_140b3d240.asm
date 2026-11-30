; 0x140b3d240..0x140b3d288 linear .pdata disassembly
0000000140b3d240  4053                 push     rbx
0000000140b3d242  4883ec20             sub      rsp, 0x20
0000000140b3d246  488bd9               mov      rbx, rcx
0000000140b3d249  e8220a6101           call     0x14214dc70
0000000140b3d24e  80b89413000000       cmp      byte ptr [rax + 0x1394], 0
0000000140b3d255  742b                 je       0x140b3d282
0000000140b3d257  488bcb               mov      rcx, rbx
0000000140b3d25a  e8610a6101           call     0x14214dcc0
0000000140b3d25f  4533c0               xor      r8d, r8d
0000000140b3d262  488bcb               mov      rcx, rbx
0000000140b3d265  488b9008010000       mov      rdx, qword ptr [rax + 0x108]
0000000140b3d26c  e8dfcae6ff           call     0x1409a9d50
0000000140b3d271  84c0                 test     al, al
0000000140b3d273  740d                 je       0x140b3d282
0000000140b3d275  488bcb               mov      rcx, rbx
0000000140b3d278  4883c420             add      rsp, 0x20
0000000140b3d27c  5b                   pop      rbx
0000000140b3d27d  e91e843600           jmp      0x140ea56a0
0000000140b3d282  4883c420             add      rsp, 0x20
0000000140b3d286  5b                   pop      rbx
0000000140b3d287  c3                   ret      
