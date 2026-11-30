; 0x14204e250..0x14204e28e linear .pdata disassembly
000000014204e250  4053                 push     rbx
000000014204e252  4883ec20             sub      rsp, 0x20
000000014204e256  488b4920             mov      rcx, qword ptr [rcx + 0x20]
000000014204e25a  488bda               mov      rbx, rdx
000000014204e25d  4885c9               test     rcx, rcx
000000014204e260  7426                 je       0x14204e288
000000014204e262  f6411c60             test     byte ptr [rcx + 0x1c], 0x60
000000014204e266  7520                 jne      0x14204e288
000000014204e268  488b01               mov      rax, qword ptr [rcx]
000000014204e26b  ff5008               call     qword ptr [rax + 8]
000000014204e26e  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
000000014204e275  488bd3               mov      rdx, rbx
000000014204e278  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
000000014204e27e  4883c420             add      rsp, 0x20
000000014204e282  5b                   pop      rbx
000000014204e283  e938c2e2ff           jmp      0x141e7a4c0
000000014204e288  4883c420             add      rsp, 0x20
000000014204e28c  5b                   pop      rbx
000000014204e28d  c3                   ret      
