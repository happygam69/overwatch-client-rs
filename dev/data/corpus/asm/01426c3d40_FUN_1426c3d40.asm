; 0x1426c3d40..0x1426c3d5e linear .pdata disassembly
00000001426c3d40  483b0df9214001       cmp      rcx, qword ptr [rip + 0x14021f9]
00000001426c3d47  7510                 jne      0x1426c3d59
00000001426c3d49  48c1c110             rol      rcx, 0x10
00000001426c3d4d  66f7c1ffff           test     cx, 0xffff
00000001426c3d52  7501                 jne      0x1426c3d55
00000001426c3d54  c3                   ret      
00000001426c3d55  48c1c910             ror      rcx, 0x10
00000001426c3d59  e916040000           jmp      0x1426c4174
