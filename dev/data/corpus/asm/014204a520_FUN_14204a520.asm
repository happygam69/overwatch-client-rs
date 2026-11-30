; 0x14204a520..0x14204a55a linear .pdata disassembly
000000014204a520  4883ec28             sub      rsp, 0x28
000000014204a524  ba00040000           mov      edx, 0x400
000000014204a529  33c0                 xor      eax, eax
000000014204a52b  f00fb11545031702     lock cmpxchg dword ptr [rip + 0x2170345], edx
000000014204a533  740c                 je       0x14204a541
000000014204a535  488d0d3c031702       lea      rcx, [rip + 0x217033c]
000000014204a53c  e88f1ec1ff           call     0x141c5c3d0
000000014204a541  488d0d10031702       lea      rcx, [rip + 0x2170310]
000000014204a548  e8230dc0ff           call     0x141c4b270
000000014204a54d  33c9                 xor      ecx, ecx
000000014204a54f  870d23031702         xchg     dword ptr [rip + 0x2170323], ecx
000000014204a555  4883c428             add      rsp, 0x28
000000014204a559  c3                   ret      
