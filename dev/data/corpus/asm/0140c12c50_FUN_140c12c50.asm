; 0x140c12c50..0x140c12ce6 linear .pdata disassembly
0000000140c12c50  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c12c55  57                   push     rdi
0000000140c12c56  4883ec20             sub      rsp, 0x20
0000000140c12c5a  488d057f134902       lea      rax, [rip + 0x249137f]
0000000140c12c61  8bfa                 mov      edi, edx
0000000140c12c63  488901               mov      qword ptr [rcx], rax
0000000140c12c66  488bd9               mov      rbx, rcx
0000000140c12c69  4883b9b000000000     cmp      qword ptr [rcx + 0xb0], 0
0000000140c12c71  7c17                 jl       0x140c12c8a
0000000140c12c73  488b89a0000000       mov      rcx, qword ptr [rcx + 0xa0]
0000000140c12c7a  e861fcf100           call     0x141b328e0
0000000140c12c7f  48c783a000000000000000 mov      qword ptr [rbx + 0xa0], 0
0000000140c12c8a  4883bb9800000000     cmp      qword ptr [rbx + 0x98], 0
0000000140c12c92  7c17                 jl       0x140c12cab
0000000140c12c94  488b8b88000000       mov      rcx, qword ptr [rbx + 0x88]
0000000140c12c9b  e840fcf100           call     0x141b328e0
0000000140c12ca0  48c7838800000000000000 mov      qword ptr [rbx + 0x88], 0
0000000140c12cab  488d4b58             lea      rcx, [rbx + 0x58]
0000000140c12caf  e81cc7b2ff           call     0x14073f3d0
0000000140c12cb4  488d4b40             lea      rcx, [rbx + 0x40]
0000000140c12cb8  e883a8bbff           call     0x1407cd540
0000000140c12cbd  488bcb               mov      rcx, rbx
0000000140c12cc0  e81b5f96ff           call     0x140578be0
0000000140c12cc5  40f6c701             test     dil, 1
0000000140c12cc9  740d                 je       0x140c12cd8
0000000140c12ccb  bab8000000           mov      edx, 0xb8
0000000140c12cd0  488bcb               mov      rcx, rbx
0000000140c12cd3  e8b8d2f900           call     0x141baff90
0000000140c12cd8  488bc3               mov      rax, rbx
0000000140c12cdb  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c12ce0  4883c420             add      rsp, 0x20
0000000140c12ce4  5f                   pop      rdi
0000000140c12ce5  c3                   ret      
