; 0x1420468b0..0x1420468db linear .pdata disassembly
00000001420468b0  4053                 push     rbx
00000001420468b2  4883ec20             sub      rsp, 0x20
00000001420468b6  488d5910             lea      rbx, [rcx + 0x10]
00000001420468ba  488bcb               mov      rcx, rbx
00000001420468bd  e8ae49c0ff           call     0x141c4b270
00000001420468c2  f6431810             test     byte ptr [rbx + 0x18], 0x10
00000001420468c6  740d                 je       0x1420468d5
00000001420468c8  488bc8               mov      rcx, rax
00000001420468cb  4883c420             add      rsp, 0x20
00000001420468cf  5b                   pop      rbx
00000001420468d0  e98b000000           jmp      0x142046960
00000001420468d5  4883c420             add      rsp, 0x20
00000001420468d9  5b                   pop      rbx
00000001420468da  c3                   ret      
