; 0x140ca9040..0x140ca90bf linear .pdata disassembly
0000000140ca9040  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca9045  57                   push     rdi
0000000140ca9046  4883ec20             sub      rsp, 0x20
0000000140ca904a  488bd9               mov      rbx, rcx
0000000140ca904d  488b89b81a0000       mov      rcx, qword ptr [rcx + 0x1ab8]
0000000140ca9054  4885c9               test     rcx, rcx
0000000140ca9057  7410                 je       0x140ca9069
0000000140ca9059  e8123e0102           call     0x142cbce70
0000000140ca905e  48c783b81a000000000000 mov      qword ptr [rbx + 0x1ab8], 0
0000000140ca9069  488b43e0             mov      rax, qword ptr [rbx - 0x20]
0000000140ca906d  488d4be0             lea      rcx, [rbx - 0x20]
0000000140ca9071  ff90a0000000         call     qword ptr [rax + 0xa0]
0000000140ca9077  488b8b481a0000       mov      rcx, qword ptr [rbx + 0x1a48]
0000000140ca907e  488bc1               mov      rax, rcx
0000000140ca9081  48c1e830             shr      rax, 0x30
0000000140ca9085  3dffff0000           cmp      eax, 0xffff
0000000140ca908a  750e                 jne      0x140ca909a
0000000140ca908c  83f9ff               cmp      ecx, -1
0000000140ca908f  7509                 jne      0x140ca909a
0000000140ca9091  48c1e920             shr      rcx, 0x20
0000000140ca9095  6685c9               test     cx, cx
0000000140ca9098  741a                 je       0x140ca90b4
0000000140ca909a  488b8b481a0000       mov      rcx, qword ptr [rbx + 0x1a48]
0000000140ca90a1  e8aab00102           call     0x142cc4150
0000000140ca90a6  488b05e36d4602       mov      rax, qword ptr [rip + 0x2466de3]
0000000140ca90ad  488983481a0000       mov      qword ptr [rbx + 0x1a48], rax
0000000140ca90b4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140ca90b9  4883c420             add      rsp, 0x20
0000000140ca90bd  5f                   pop      rdi
0000000140ca90be  c3                   ret      
