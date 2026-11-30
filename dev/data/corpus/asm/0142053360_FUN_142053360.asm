; 0x142053360..0x14205339a linear .pdata disassembly
0000000142053360  4883ec28             sub      rsp, 0x28
0000000142053364  ba00040000           mov      edx, 0x400
0000000142053369  33c0                 xor      eax, eax
000000014205336b  f00fb11555751602     lock cmpxchg dword ptr [rip + 0x2167555], edx
0000000142053373  740c                 je       0x142053381
0000000142053375  488d0d4c751602       lea      rcx, [rip + 0x216754c]
000000014205337c  e84f90c0ff           call     0x141c5c3d0
0000000142053381  488d0d20751602       lea      rcx, [rip + 0x2167520]
0000000142053388  e8e37ebfff           call     0x141c4b270
000000014205338d  33c9                 xor      ecx, ecx
000000014205338f  870d33751602         xchg     dword ptr [rip + 0x2167533], ecx
0000000142053395  4883c428             add      rsp, 0x28
0000000142053399  c3                   ret      
