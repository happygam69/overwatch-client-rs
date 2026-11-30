; 0x140cb4f00..0x140cb4f39 linear .pdata disassembly
0000000140cb4f00  4885c9               test     rcx, rcx
0000000140cb4f03  7433                 je       0x140cb4f38
0000000140cb4f05  53                   push     rbx
0000000140cb4f06  4883ec20             sub      rsp, 0x20
0000000140cb4f0a  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb4f12  488bd9               mov      rbx, rcx
0000000140cb4f15  741c                 je       0x140cb4f33
0000000140cb4f17  c6817c1a000001       mov      byte ptr [rcx + 0x1a7c], 1
0000000140cb4f1e  e85d47ffff           call     0x140ca9680
0000000140cb4f23  f30f108b10060000     movss    xmm1, dword ptr [rbx + 0x610]
0000000140cb4f2b  488bcb               mov      rcx, rbx
0000000140cb4f2e  e84d42ffff           call     0x140ca9180
0000000140cb4f33  4883c420             add      rsp, 0x20
0000000140cb4f37  5b                   pop      rbx
0000000140cb4f38  c3                   ret      
