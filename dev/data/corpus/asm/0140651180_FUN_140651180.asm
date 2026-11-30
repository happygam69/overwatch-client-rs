; 0x140651180..0x1406511b6 linear .pdata disassembly
0000000140651180  4053                 push     rbx
0000000140651182  4883ec20             sub      rsp, 0x20
0000000140651186  488b051b855203       mov      rax, qword ptr [rip + 0x352851b]
000000014065118d  488bda               mov      rbx, rdx
0000000140651190  4883b8e000000000     cmp      qword ptr [rax + 0xe0], 0
0000000140651198  740e                 je       0x1406511a8
000000014065119a  e821000000           call     0x1406511c0
000000014065119f  488bc3               mov      rax, rbx
00000001406511a2  4883c420             add      rsp, 0x20
00000001406511a6  5b                   pop      rbx
00000001406511a7  c3                   ret      
00000001406511a8  e823d45800           call     0x140bde5d0
00000001406511ad  488bc3               mov      rax, rbx
00000001406511b0  4883c420             add      rsp, 0x20
00000001406511b4  5b                   pop      rbx
00000001406511b5  c3                   ret      
