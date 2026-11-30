; 0x1420537d0..0x1420537fb linear .pdata disassembly
00000001420537d0  4053                 push     rbx
00000001420537d2  4883ec20             sub      rsp, 0x20
00000001420537d6  488d5910             lea      rbx, [rcx + 0x10]
00000001420537da  488bcb               mov      rcx, rbx
00000001420537dd  e88e7abfff           call     0x141c4b270
00000001420537e2  f6431810             test     byte ptr [rbx + 0x18], 0x10
00000001420537e6  740d                 je       0x1420537f5
00000001420537e8  488bc8               mov      rcx, rax
00000001420537eb  4883c420             add      rsp, 0x20
00000001420537ef  5b                   pop      rbx
00000001420537f0  e90b000000           jmp      0x142053800
00000001420537f5  4883c420             add      rsp, 0x20
00000001420537f9  5b                   pop      rbx
00000001420537fa  c3                   ret      
