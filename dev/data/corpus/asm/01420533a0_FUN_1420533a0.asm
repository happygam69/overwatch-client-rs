; 0x1420533a0..0x1420533e3 linear .pdata disassembly
00000001420533a0  4053                 push     rbx
00000001420533a2  4883ec20             sub      rsp, 0x20
00000001420533a6  488bd9               mov      rbx, rcx
00000001420533a9  ba00040000           mov      edx, 0x400
00000001420533ae  33c0                 xor      eax, eax
00000001420533b0  f00fb11510751602     lock cmpxchg dword ptr [rip + 0x2167510], edx
00000001420533b8  740c                 je       0x1420533c6
00000001420533ba  488d0d07751602       lea      rcx, [rip + 0x2167507]
00000001420533c1  e80a90c0ff           call     0x141c5c3d0
00000001420533c6  488bd3               mov      rdx, rbx
00000001420533c9  488d0dd8741602       lea      rcx, [rip + 0x21674d8]
00000001420533d0  e8bb7ebfff           call     0x141c4b290
00000001420533d5  33c0                 xor      eax, eax
00000001420533d7  8705eb741602         xchg     dword ptr [rip + 0x21674eb], eax
00000001420533dd  4883c420             add      rsp, 0x20
00000001420533e1  5b                   pop      rbx
00000001420533e2  c3                   ret      
