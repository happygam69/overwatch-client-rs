; 0x14204e160..0x14204e18e linear .pdata disassembly
000000014204e160  4053                 push     rbx
000000014204e162  4883ec20             sub      rsp, 0x20
000000014204e166  488bd9               mov      rbx, rcx
000000014204e169  4883c1e8             add      rcx, -0x18
000000014204e16d  e89e540000           call     0x142053610
000000014204e172  488b4b08             mov      rcx, qword ptr [rbx + 8]
000000014204e176  4885c9               test     rcx, rcx
000000014204e179  740d                 je       0x14204e188
000000014204e17b  e85070adff           call     0x141b251d0
000000014204e180  48c7430800000000     mov      qword ptr [rbx + 8], 0
000000014204e188  4883c420             add      rsp, 0x20
000000014204e18c  5b                   pop      rbx
000000014204e18d  c3                   ret      
