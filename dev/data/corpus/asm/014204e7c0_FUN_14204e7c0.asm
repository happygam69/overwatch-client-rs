; 0x14204e7c0..0x14204e7ef linear .pdata disassembly
000000014204e7c0  4053                 push     rbx
000000014204e7c2  4883ec20             sub      rsp, 0x20
000000014204e7c6  83491c01             or       dword ptr [rcx + 0x1c], 1
000000014204e7ca  488bda               mov      rbx, rdx
000000014204e7cd  488bca               mov      rcx, rdx
000000014204e7d0  e84b16fbff           call     0x141fffe20
000000014204e7d5  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
000000014204e7dc  488bd3               mov      rdx, rbx
000000014204e7df  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
000000014204e7e5  4883c420             add      rsp, 0x20
000000014204e7e9  5b                   pop      rbx
000000014204e7ea  e9d1bce2ff           jmp      0x141e7a4c0
