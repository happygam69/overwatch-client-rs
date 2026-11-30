; 0x1424fa100..0x1424fa1b8 linear .pdata disassembly
00000001424fa100  4c8bdc               mov      r11, rsp
00000001424fa103  49895b08             mov      qword ptr [r11 + 8], rbx
00000001424fa107  57                   push     rdi
00000001424fa108  4883ec70             sub      rsp, 0x70
00000001424fa10c  488b02               mov      rax, qword ptr [rdx]
00000001424fa10f  488bda               mov      rbx, rdx
00000001424fa112  49894310             mov      qword ptr [r11 + 0x10], rax
00000001424fa116  0f57c0               xorps    xmm0, xmm0
00000001424fa119  8b8424c8000000       mov      eax, dword ptr [rsp + 0xc8]
00000001424fa120  89442458             mov      dword ptr [rsp + 0x58], eax
00000001424fa124  488b8424c0000000     mov      rax, qword ptr [rsp + 0xc0]
00000001424fa12c  498943d8             mov      qword ptr [r11 - 0x28], rax
00000001424fa130  488b8424b8000000     mov      rax, qword ptr [rsp + 0xb8]
00000001424fa138  498943d0             mov      qword ptr [r11 - 0x30], rax
00000001424fa13c  488b8424b0000000     mov      rax, qword ptr [rsp + 0xb0]
00000001424fa144  498943c8             mov      qword ptr [r11 - 0x38], rax
00000001424fa148  488b8424a8000000     mov      rax, qword ptr [rsp + 0xa8]
00000001424fa150  498943c0             mov      qword ptr [r11 - 0x40], rax
00000001424fa154  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
00000001424fa15c  498943b8             mov      qword ptr [r11 - 0x48], rax
00000001424fa160  45894bb0             mov      dword ptr [r11 - 0x50], r9d
00000001424fa164  4d8d4b10             lea      r9, [r11 + 0x10]
00000001424fa168  4d8943a8             mov      qword ptr [r11 - 0x58], r8
00000001424fa16c  4c8d050da8f700       lea      r8, [rip + 0xf7a80d]
00000001424fa173  48c70200000000       mov      qword ptr [rdx], 0
00000001424fa17a  498d53e8             lea      rdx, [r11 - 0x18]
00000001424fa17e  0f11442460           movups   xmmword ptr [rsp + 0x60], xmm0
00000001424fa183  e838180000           call     0x1424fb9c0
00000001424fa188  488b0b               mov      rcx, qword ptr [rbx]
00000001424fa18b  8bf8                 mov      edi, eax
00000001424fa18d  4885c9               test     rcx, rcx
00000001424fa190  7418                 je       0x1424fa1aa
00000001424fa192  baffffffff           mov      edx, 0xffffffff
00000001424fa197  f00fc15108           lock xadd dword ptr [rcx + 8], edx
00000001424fa19c  83fa01               cmp      edx, 1
00000001424fa19f  7509                 jne      0x1424fa1aa
00000001424fa1a1  90                   nop      
00000001424fa1a2  488b11               mov      rdx, qword ptr [rcx]
00000001424fa1a5  ff5208               call     qword ptr [rdx + 8]
00000001424fa1a8  8bc7                 mov      eax, edi
00000001424fa1aa  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
00000001424fa1b2  4883c470             add      rsp, 0x70
00000001424fa1b6  5f                   pop      rdi
00000001424fa1b7  c3                   ret      
