; 0x140cbc3c0..0x140cbc453 linear .pdata disassembly
0000000140cbc3c0  4057                 push     rdi
0000000140cbc3c2  4883ec20             sub      rsp, 0x20
0000000140cbc3c6  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cbc3ce  4c8bc2               mov      r8, rdx
0000000140cbc3d1  488bf9               mov      rdi, rcx
0000000140cbc3d4  7477                 je       0x140cbc44d
0000000140cbc3d6  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140cbc3db  8b9968090000         mov      ebx, dword ptr [rcx + 0x968]
0000000140cbc3e1  83eb01               sub      ebx, 1
0000000140cbc3e4  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000140cbc3e9  784d                 js       0x140cbc438
0000000140cbc3eb  448b0a               mov      r9d, dword ptr [rdx]
0000000140cbc3ee  4863d3               movsxd   rdx, ebx
0000000140cbc3f1  488bca               mov      rcx, rdx
0000000140cbc3f4  48c1e106             shl      rcx, 6
0000000140cbc3f8  48038f60090000       add      rcx, qword ptr [rdi + 0x960]
0000000140cbc3ff  90                   nop      
0000000140cbc400  44394908             cmp      dword ptr [rcx + 8], r9d
0000000140cbc404  750a                 jne      0x140cbc410
0000000140cbc406  498b4008             mov      rax, qword ptr [r8 + 8]
0000000140cbc40a  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cbc40e  740e                 je       0x140cbc41e
0000000140cbc410  ffcb                 dec      ebx
0000000140cbc412  4883e940             sub      rcx, 0x40
0000000140cbc416  4883ea01             sub      rdx, 1
0000000140cbc41a  79e4                 jns      0x140cbc400
0000000140cbc41c  eb1a                 jmp      0x140cbc438
0000000140cbc41e  488b01               mov      rax, qword ptr [rcx]
0000000140cbc421  ff5008               call     qword ptr [rax + 8]
0000000140cbc424  41b801000000         mov      r8d, 1
0000000140cbc42a  488d8f60090000       lea      rcx, [rdi + 0x960]
0000000140cbc431  8bd3                 mov      edx, ebx
0000000140cbc433  e838a4feff           call     0x140ca6870
0000000140cbc438  488b07               mov      rax, qword ptr [rdi]
0000000140cbc43b  b201                 mov      dl, 1
0000000140cbc43d  488bcf               mov      rcx, rdi
0000000140cbc440  ff5068               call     qword ptr [rax + 0x68]
0000000140cbc443  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cbc448  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cbc44d  4883c420             add      rsp, 0x20
0000000140cbc451  5f                   pop      rdi
0000000140cbc452  c3                   ret      
