; 0x142040e00..0x142040e2b linear .pdata disassembly
0000000142040e00  4053                 push     rbx
0000000142040e02  4883ec20             sub      rsp, 0x20
0000000142040e06  488d5910             lea      rbx, [rcx + 0x10]
0000000142040e0a  488bcb               mov      rcx, rbx
0000000142040e0d  e85ea4c0ff           call     0x141c4b270
0000000142040e12  f6431810             test     byte ptr [rbx + 0x18], 0x10
0000000142040e16  740d                 je       0x142040e25
0000000142040e18  488bc8               mov      rcx, rax
0000000142040e1b  4883c420             add      rsp, 0x20
0000000142040e1f  5b                   pop      rbx
0000000142040e20  e93b010000           jmp      0x142040f60
0000000142040e25  4883c420             add      rsp, 0x20
0000000142040e29  5b                   pop      rbx
0000000142040e2a  c3                   ret      
