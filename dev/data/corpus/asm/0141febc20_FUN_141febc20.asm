; 0x141febc20..0x141febc47 linear .pdata disassembly
0000000141febc20  4c89442418           mov      qword ptr [rsp + 0x18], r8
0000000141febc25  4c894c2420           mov      qword ptr [rsp + 0x20], r9
0000000141febc2a  4883ec38             sub      rsp, 0x38
0000000141febc2e  488d442458           lea      rax, [rsp + 0x58]
0000000141febc33  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000141febc38  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141febc3d  e82e110000           call     0x141fecd70
0000000141febc42  4883c438             add      rsp, 0x38
0000000141febc46  c3                   ret      
