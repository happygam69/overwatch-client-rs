; 0x140cbc250..0x140cbc2e0 linear .pdata disassembly
0000000140cbc250  4883ec58             sub      rsp, 0x58
0000000140cbc254  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cbc25c  4c8bc2               mov      r8, rdx
0000000140cbc25f  747a                 je       0x140cbc2db
0000000140cbc261  48895c2460           mov      qword ptr [rsp + 0x60], rbx
0000000140cbc266  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000140cbc26b  488db990060000       lea      rdi, [rcx + 0x690]
0000000140cbc272  8b5f08               mov      ebx, dword ptr [rdi + 8]
0000000140cbc275  83eb01               sub      ebx, 1
0000000140cbc278  7857                 js       0x140cbc2d1
0000000140cbc27a  448b0a               mov      r9d, dword ptr [rdx]
0000000140cbc27d  4863d3               movsxd   rdx, ebx
0000000140cbc280  488d0c52             lea      rcx, [rdx + rdx*2]
0000000140cbc284  48c1e104             shl      rcx, 4
0000000140cbc288  48030f               add      rcx, qword ptr [rdi]
0000000140cbc28b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbc290  44394908             cmp      dword ptr [rcx + 8], r9d
0000000140cbc294  750a                 jne      0x140cbc2a0
0000000140cbc296  498b4008             mov      rax, qword ptr [r8 + 8]
0000000140cbc29a  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cbc29e  741b                 je       0x140cbc2bb
0000000140cbc2a0  ffcb                 dec      ebx
0000000140cbc2a2  4883e930             sub      rcx, 0x30
0000000140cbc2a6  4883ea01             sub      rdx, 1
0000000140cbc2aa  79e4                 jns      0x140cbc290
0000000140cbc2ac  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cbc2b1  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140cbc2b6  4883c458             add      rsp, 0x58
0000000140cbc2ba  c3                   ret      
0000000140cbc2bb  488b01               mov      rax, qword ptr [rcx]
0000000140cbc2be  ff5008               call     qword ptr [rax + 8]
0000000140cbc2c1  448bc3               mov      r8d, ebx
0000000140cbc2c4  488d542420           lea      rdx, [rsp + 0x20]
0000000140cbc2c9  488bcf               mov      rcx, rdi
0000000140cbc2cc  e86fc9feff           call     0x140ca8c40
0000000140cbc2d1  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cbc2d6  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140cbc2db  4883c458             add      rsp, 0x58
0000000140cbc2df  c3                   ret      
