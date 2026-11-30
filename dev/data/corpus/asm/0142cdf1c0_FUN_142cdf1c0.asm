; 0x142cdf1c0..0x142cdf208 linear .pdata disassembly
0000000142cdf1c0  4053                 push     rbx
0000000142cdf1c2  4883ec20             sub      rsp, 0x20
0000000142cdf1c6  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cdf1cd  7431                 je       0x142cdf200
0000000142cdf1cf  488b9940010000       mov      rbx, qword ptr [rcx + 0x140]
0000000142cdf1d6  4885db               test     rbx, rbx
0000000142cdf1d9  741d                 je       0x142cdf1f8
0000000142cdf1db  0f1f440000           nop      dword ptr [rax + rax]
0000000142cdf1e0  488bcb               mov      rcx, rbx
0000000142cdf1e3  e8d8ffffff           call     0x142cdf1c0
0000000142cdf1e8  84c0                 test     al, al
0000000142cdf1ea  7414                 je       0x142cdf200
0000000142cdf1ec  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cdf1f3  4885db               test     rbx, rbx
0000000142cdf1f6  75e8                 jne      0x142cdf1e0
0000000142cdf1f8  b001                 mov      al, 1
0000000142cdf1fa  4883c420             add      rsp, 0x20
0000000142cdf1fe  5b                   pop      rbx
0000000142cdf1ff  c3                   ret      
0000000142cdf200  32c0                 xor      al, al
0000000142cdf202  4883c420             add      rsp, 0x20
0000000142cdf206  5b                   pop      rbx
0000000142cdf207  c3                   ret      
