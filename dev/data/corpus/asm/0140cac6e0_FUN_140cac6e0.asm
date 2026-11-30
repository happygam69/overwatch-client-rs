; 0x140cac6e0..0x140cac72a linear .pdata disassembly
0000000140cac6e0  4053                 push     rbx
0000000140cac6e2  4883ec20             sub      rsp, 0x20
0000000140cac6e6  48b8cad5453d1d1a3eca movabs   rax, 0xca3e1a1d3d45d5ca
0000000140cac6f0  c7411400000000       mov      dword ptr [rcx + 0x14], 0
0000000140cac6f7  48894108             mov      qword ptr [rcx + 8], rax
0000000140cac6fb  488bd9               mov      rbx, rcx
0000000140cac6fe  488d057be42d02       lea      rax, [rip + 0x22de47b]
0000000140cac705  488901               mov      qword ptr [rcx], rax
0000000140cac708  4883c118             add      rcx, 0x18
0000000140cac70c  e8ff2d4901           call     0x14213f510
0000000140cac711  488bc3               mov      rax, rbx
0000000140cac714  48c7435800000000     mov      qword ptr [rbx + 0x58], 0
0000000140cac71c  48c7436000000000     mov      qword ptr [rbx + 0x60], 0
0000000140cac724  4883c420             add      rsp, 0x20
0000000140cac728  5b                   pop      rbx
0000000140cac729  c3                   ret      
