; 0x141febb00..0x141febb79 linear .pdata disassembly
0000000141febb00  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141febb05  57                   push     rdi
0000000141febb06  4883ec20             sub      rsp, 0x20
0000000141febb0a  f0ff0dcbdc1c02       lock dec dword ptr [rip + 0x21cdccb]
0000000141febb11  498bd9               mov      rbx, r9
0000000141febb14  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000141febb18  8bfa                 mov      edi, edx
0000000141febb1a  8b486c               mov      ecx, dword ptr [rax + 0x6c]
0000000141febb1d  48f7d9               neg      rcx
0000000141febb20  f048010db8dc1c02     lock add qword ptr [rip + 0x21cdcb8], rcx
0000000141febb28  85d2                 test     edx, edx
0000000141febb2a  7523                 jne      0x141febb4f
0000000141febb2c  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000141febb30  443b406c             cmp      r8d, dword ptr [rax + 0x6c]
0000000141febb34  7519                 jne      0x141febb4f
0000000141febb36  f048ff05aadc1c02     lock inc qword ptr [rip + 0x21cdcaa]
0000000141febb3e  498b4110             mov      rax, qword ptr [r9 + 0x10]
0000000141febb42  8b486c               mov      ecx, dword ptr [rax + 0x6c]
0000000141febb45  f048010da3dc1c02     lock add qword ptr [rip + 0x21cdca3], rcx
0000000141febb4d  eb16                 jmp      0x141febb65
0000000141febb4f  498b5110             mov      rdx, qword ptr [r9 + 0x10]
0000000141febb53  498b4918             mov      rcx, qword ptr [r9 + 0x18]
0000000141febb57  e8e434ffff           call     0x141fdf040
0000000141febb5c  33c0                 xor      eax, eax
0000000141febb5e  48894318             mov      qword ptr [rbx + 0x18], rax
0000000141febb62  894320               mov      dword ptr [rbx + 0x20], eax
0000000141febb65  488bd3               mov      rdx, rbx
0000000141febb68  8bcf                 mov      ecx, edi
0000000141febb6a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141febb6f  4883c420             add      rsp, 0x20
0000000141febb73  5f                   pop      rdi
0000000141febb74  e957050000           jmp      0x141fec0d0
