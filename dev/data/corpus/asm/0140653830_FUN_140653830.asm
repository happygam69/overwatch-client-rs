; 0x140653830..0x140653874 linear .pdata disassembly
0000000140653830  4883ec58             sub      rsp, 0x58
0000000140653834  33c0                 xor      eax, eax
0000000140653836  4c8d4a2c             lea      r9, [rdx + 0x2c]
000000014065383a  4889442448           mov      qword ptr [rsp + 0x48], rax
000000014065383f  4883c1f0             add      rcx, -0x10
0000000140653843  89442440             mov      dword ptr [rsp + 0x40], eax
0000000140653847  8b4228               mov      eax, dword ptr [rdx + 0x28]
000000014065384a  89442438             mov      dword ptr [rsp + 0x38], eax
000000014065384e  0fb64230             movzx    eax, byte ptr [rdx + 0x30]
0000000140653852  88442430             mov      byte ptr [rsp + 0x30], al
0000000140653856  8b4224               mov      eax, dword ptr [rdx + 0x24]
0000000140653859  4c894c2428           mov      qword ptr [rsp + 0x28], r9
000000014065385e  448b4a20             mov      r9d, dword ptr [rdx + 0x20]
0000000140653862  488b5208             mov      rdx, qword ptr [rdx + 8]
0000000140653866  89442420             mov      dword ptr [rsp + 0x20], eax
000000014065386a  e8b1150000           call     0x140654e20
000000014065386f  4883c458             add      rsp, 0x58
0000000140653873  c3                   ret      
