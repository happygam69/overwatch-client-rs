; 0x1426c3ce0..0x1426c3d2e linear .pdata disassembly
00000001426c3ce0  4883ec10             sub      rsp, 0x10
00000001426c3ce4  4c891424             mov      qword ptr [rsp], r10
00000001426c3ce8  4c895c2408           mov      qword ptr [rsp + 8], r11
00000001426c3ced  4d33db               xor      r11, r11
00000001426c3cf0  4c8d542418           lea      r10, [rsp + 0x18]
00000001426c3cf5  4c2bd0               sub      r10, rax
00000001426c3cf8  4d0f42d3             cmovb    r10, r11
00000001426c3cfc  654c8b1c2510000000   mov      r11, qword ptr gs:[0x10]
00000001426c3d05  4d3bd3               cmp      r10, r11
00000001426c3d08  7316                 jae      0x1426c3d20
00000001426c3d0a  664181e200f0         and      r10w, 0xf000
00000001426c3d10  4d8d9b00f0ffff       lea      r11, [r11 - 0x1000]
00000001426c3d17  41c60300             mov      byte ptr [r11], 0
00000001426c3d1b  4d3bd3               cmp      r10, r11
00000001426c3d1e  75f0                 jne      0x1426c3d10
00000001426c3d20  4c8b1424             mov      r10, qword ptr [rsp]
00000001426c3d24  4c8b5c2408           mov      r11, qword ptr [rsp + 8]
00000001426c3d29  4883c410             add      rsp, 0x10
00000001426c3d2d  c3                   ret      
