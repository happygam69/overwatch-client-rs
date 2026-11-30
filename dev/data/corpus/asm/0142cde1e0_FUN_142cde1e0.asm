; 0x142cde1e0..0x142cde238 linear .pdata disassembly
0000000142cde1e0  4053                 push     rbx
0000000142cde1e2  4883ec20             sub      rsp, 0x20
0000000142cde1e6  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cde1ed  7441                 je       0x142cde230
0000000142cde1ef  80b92101000000       cmp      byte ptr [rcx + 0x121], 0
0000000142cde1f6  7409                 je       0x142cde201
0000000142cde1f8  80b92001000000       cmp      byte ptr [rcx + 0x120], 0
0000000142cde1ff  752f                 jne      0x142cde230
0000000142cde201  488b9940010000       mov      rbx, qword ptr [rcx + 0x140]
0000000142cde208  4885db               test     rbx, rbx
0000000142cde20b  741b                 je       0x142cde228
0000000142cde20d  0f1f00               nop      dword ptr [rax]
0000000142cde210  488bcb               mov      rcx, rbx
0000000142cde213  e8c8ffffff           call     0x142cde1e0
0000000142cde218  84c0                 test     al, al
0000000142cde21a  7414                 je       0x142cde230
0000000142cde21c  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cde223  4885db               test     rbx, rbx
0000000142cde226  75e8                 jne      0x142cde210
0000000142cde228  b001                 mov      al, 1
0000000142cde22a  4883c420             add      rsp, 0x20
0000000142cde22e  5b                   pop      rbx
0000000142cde22f  c3                   ret      
0000000142cde230  32c0                 xor      al, al
0000000142cde232  4883c420             add      rsp, 0x20
0000000142cde236  5b                   pop      rbx
0000000142cde237  c3                   ret      
