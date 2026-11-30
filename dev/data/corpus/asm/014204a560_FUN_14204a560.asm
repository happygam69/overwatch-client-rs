; 0x14204a560..0x14204a5a3 linear .pdata disassembly
000000014204a560  4053                 push     rbx
000000014204a562  4883ec20             sub      rsp, 0x20
000000014204a566  488bd9               mov      rbx, rcx
000000014204a569  ba00040000           mov      edx, 0x400
000000014204a56e  33c0                 xor      eax, eax
000000014204a570  f00fb11500031702     lock cmpxchg dword ptr [rip + 0x2170300], edx
000000014204a578  740c                 je       0x14204a586
000000014204a57a  488d0df7021702       lea      rcx, [rip + 0x21702f7]
000000014204a581  e84a1ec1ff           call     0x141c5c3d0
000000014204a586  488bd3               mov      rdx, rbx
000000014204a589  488d0dc8021702       lea      rcx, [rip + 0x21702c8]
000000014204a590  e8fb0cc0ff           call     0x141c4b290
000000014204a595  33c0                 xor      eax, eax
000000014204a597  8705db021702         xchg     dword ptr [rip + 0x21702db], eax
000000014204a59d  4883c420             add      rsp, 0x20
000000014204a5a1  5b                   pop      rbx
000000014204a5a2  c3                   ret      
