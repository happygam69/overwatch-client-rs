; 0x14203f4e0..0x14203f548 linear .pdata disassembly
000000014203f4e0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014203f4e5  57                   push     rdi
000000014203f4e6  4883ec20             sub      rsp, 0x20
000000014203f4ea  488bf9               mov      rdi, rcx
000000014203f4ed  b101                 mov      cl, 1
000000014203f4ef  e87cd950fe           call     0x14054ce70
000000014203f4f4  33db                 xor      ebx, ebx
000000014203f4f6  48897820             mov      qword ptr [rax + 0x20], rdi
000000014203f4fa  399fc0050000         cmp      dword ptr [rdi + 0x5c0], ebx
000000014203f500  7e2c                 jle      0x14203f52e
000000014203f502  4863c3               movsxd   rax, ebx
000000014203f505  488d0c40             lea      rcx, [rax + rax*2]
000000014203f509  488b87b8050000       mov      rax, qword ptr [rdi + 0x5b8]
000000014203f510  48c1e104             shl      rcx, 4
000000014203f514  488d5010             lea      rdx, [rax + 0x10]
000000014203f518  4803d1               add      rdx, rcx
000000014203f51b  488b0c01             mov      rcx, qword ptr [rcx + rax]
000000014203f51f  e8bc5ec700           call     0x142cb53e0
000000014203f524  ffc3                 inc      ebx
000000014203f526  3b9fc0050000         cmp      ebx, dword ptr [rdi + 0x5c0]
000000014203f52c  7cd4                 jl       0x14203f502
000000014203f52e  b101                 mov      cl, 1
000000014203f530  e83bd950fe           call     0x14054ce70
000000014203f535  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014203f53a  48c7402000000000     mov      qword ptr [rax + 0x20], 0
000000014203f542  4883c420             add      rsp, 0x20
000000014203f546  5f                   pop      rdi
000000014203f547  c3                   ret      
