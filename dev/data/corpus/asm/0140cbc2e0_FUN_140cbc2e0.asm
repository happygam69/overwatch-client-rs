; 0x140cbc2e0..0x140cbc316 linear .pdata disassembly
0000000140cbc2e0  4053                 push     rbx
0000000140cbc2e2  4883ec20             sub      rsp, 0x20
0000000140cbc2e6  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cbc2ee  488bd9               mov      rbx, rcx
0000000140cbc2f1  741d                 je       0x140cbc310
0000000140cbc2f3  4881c1700a0000       add      rcx, 0xa70
0000000140cbc2fa  e8e13dffff           call     0x140cb00e0
0000000140cbc2ff  488b03               mov      rax, qword ptr [rbx]
0000000140cbc302  b201                 mov      dl, 1
0000000140cbc304  488bcb               mov      rcx, rbx
0000000140cbc307  4883c420             add      rsp, 0x20
0000000140cbc30b  5b                   pop      rbx
0000000140cbc30c  48ff6068             jmp      qword ptr [rax + 0x68]
0000000140cbc310  4883c420             add      rsp, 0x20
0000000140cbc314  5b                   pop      rbx
0000000140cbc315  c3                   ret      
