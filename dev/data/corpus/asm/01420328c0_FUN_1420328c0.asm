; 0x1420328c0..0x142032938 linear .pdata disassembly
00000001420328c0  4c8bdc               mov      r11, rsp
00000001420328c3  4881eca8000000       sub      rsp, 0xa8
00000001420328ca  33c0                 xor      eax, eax
00000001420328cc  4d8943c8             mov      qword ptr [r11 - 0x38], r8
00000001420328d0  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001420328d5  49894390             mov      qword ptr [r11 - 0x70], rax
00000001420328d9  49894398             mov      qword ptr [r11 - 0x68], rax
00000001420328dd  498943a0             mov      qword ptr [r11 - 0x60], rax
00000001420328e1  c74424500000803f     mov      dword ptr [rsp + 0x50], 0x3f800000
00000001420328e9  6689442458           mov      word ptr [rsp + 0x58], ax
00000001420328ee  49895388             mov      qword ptr [r11 - 0x78], rdx
00000001420328f2  4d894380             mov      qword ptr [r11 - 0x80], r8
00000001420328f6  4d8d43b8             lea      r8, [r11 - 0x48]
00000001420328fa  498953b8             mov      qword ptr [r11 - 0x48], rdx
00000001420328fe  488d542420           lea      rdx, [rsp + 0x20]
0000000142032903  c744245401000000     mov      dword ptr [rsp + 0x54], 1
000000014203290b  498943c0             mov      qword ptr [r11 - 0x40], rax
000000014203290f  41c743ec0000803f     mov      dword ptr [r11 - 0x14], 0x3f800000
0000000142032917  418843f0             mov      byte ptr [r11 - 0x10], al
000000014203291b  498943d0             mov      qword ptr [r11 - 0x30], rax
000000014203291f  498943d8             mov      qword ptr [r11 - 0x28], rax
0000000142032923  498943e0             mov      qword ptr [r11 - 0x20], rax
0000000142032927  418943e8             mov      dword ptr [r11 - 0x18], eax
000000014203292b  e8b0b10000           call     0x14203dae0
0000000142032930  4881c4a8000000       add      rsp, 0xa8
0000000142032937  c3                   ret      
