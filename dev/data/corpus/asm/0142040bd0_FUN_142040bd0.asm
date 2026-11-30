; 0x142040bd0..0x142040c2b linear .pdata disassembly
0000000142040bd0  4053                 push     rbx
0000000142040bd2  4883ec20             sub      rsp, 0x20
0000000142040bd6  4883b96007000000     cmp      qword ptr [rcx + 0x760], 0
0000000142040bde  488bd9               mov      rbx, rcx
0000000142040be1  7411                 je       0x142040bf4
0000000142040be3  4881c168070000       add      rcx, 0x768
0000000142040bea  baffffffff           mov      edx, 0xffffffff
0000000142040bef  e8dcb8c1ff           call     0x141c5c4d0
0000000142040bf4  488b8b90070000       mov      rcx, qword ptr [rbx + 0x790]
0000000142040bfb  4885c9               test     rcx, rcx
0000000142040bfe  7407                 je       0x142040c07
0000000142040c00  33d2                 xor      edx, edx
0000000142040c02  e83984c2ff           call     0x141c69040
0000000142040c07  488b8b70070000       mov      rcx, qword ptr [rbx + 0x770]
0000000142040c0e  4885c9               test     rcx, rcx
0000000142040c11  7407                 je       0x142040c1a
0000000142040c13  33d2                 xor      edx, edx
0000000142040c15  e82684c2ff           call     0x141c69040
0000000142040c1a  48c78328070000ffffffff mov      qword ptr [rbx + 0x728], 0xffffffffffffffff
0000000142040c25  4883c420             add      rsp, 0x20
0000000142040c29  5b                   pop      rbx
0000000142040c2a  c3                   ret      
