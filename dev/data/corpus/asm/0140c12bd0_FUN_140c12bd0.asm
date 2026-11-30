; 0x140c12bd0..0x140c12c44 linear .pdata disassembly
0000000140c12bd0  4053                 push     rbx
0000000140c12bd2  4883ec20             sub      rsp, 0x20
0000000140c12bd6  488d0503144902       lea      rax, [rip + 0x2491403]
0000000140c12bdd  488bd9               mov      rbx, rcx
0000000140c12be0  488901               mov      qword ptr [rcx], rax
0000000140c12be3  4883b9b000000000     cmp      qword ptr [rcx + 0xb0], 0
0000000140c12beb  7c17                 jl       0x140c12c04
0000000140c12bed  488b89a0000000       mov      rcx, qword ptr [rcx + 0xa0]
0000000140c12bf4  e8e7fcf100           call     0x141b328e0
0000000140c12bf9  48c783a000000000000000 mov      qword ptr [rbx + 0xa0], 0
0000000140c12c04  4883bb9800000000     cmp      qword ptr [rbx + 0x98], 0
0000000140c12c0c  7c17                 jl       0x140c12c25
0000000140c12c0e  488b8b88000000       mov      rcx, qword ptr [rbx + 0x88]
0000000140c12c15  e8c6fcf100           call     0x141b328e0
0000000140c12c1a  48c7838800000000000000 mov      qword ptr [rbx + 0x88], 0
0000000140c12c25  488d4b58             lea      rcx, [rbx + 0x58]
0000000140c12c29  e8a2c7b2ff           call     0x14073f3d0
0000000140c12c2e  488d4b40             lea      rcx, [rbx + 0x40]
0000000140c12c32  e809a9bbff           call     0x1407cd540
0000000140c12c37  488bcb               mov      rcx, rbx
0000000140c12c3a  4883c420             add      rsp, 0x20
0000000140c12c3e  5b                   pop      rbx
0000000140c12c3f  e99c5f96ff           jmp      0x140578be0
