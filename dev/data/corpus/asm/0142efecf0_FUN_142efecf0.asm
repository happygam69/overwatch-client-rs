; 0x142efecf0..0x142efedb7 linear .pdata disassembly
0000000142efecf0  482bd1               sub      rdx, rcx
0000000142efecf3  4983f808             cmp      r8, 8
0000000142efecf7  7222                 jb       0x142efed1b
0000000142efecf9  f6c107               test     cl, 7
0000000142efecfc  7414                 je       0x142efed12
0000000142efecfe  6690                 nop      
0000000142efed00  8a01                 mov      al, byte ptr [rcx]
0000000142efed02  3a0411               cmp      al, byte ptr [rcx + rdx]
0000000142efed05  752c                 jne      0x142efed33
0000000142efed07  48ffc1               inc      rcx
0000000142efed0a  49ffc8               dec      r8
0000000142efed0d  f6c107               test     cl, 7
0000000142efed10  75ee                 jne      0x142efed00
0000000142efed12  4d8bc8               mov      r9, r8
0000000142efed15  49c1e903             shr      r9, 3
0000000142efed19  751f                 jne      0x142efed3a
0000000142efed1b  4d85c0               test     r8, r8
0000000142efed1e  740f                 je       0x142efed2f
0000000142efed20  8a01                 mov      al, byte ptr [rcx]
0000000142efed22  3a0411               cmp      al, byte ptr [rcx + rdx]
0000000142efed25  750c                 jne      0x142efed33
0000000142efed27  48ffc1               inc      rcx
0000000142efed2a  49ffc8               dec      r8
0000000142efed2d  75f1                 jne      0x142efed20
0000000142efed2f  4833c0               xor      rax, rax
0000000142efed32  c3                   ret      
0000000142efed33  1bc0                 sbb      eax, eax
0000000142efed35  83d8ff               sbb      eax, -1
0000000142efed38  c3                   ret      
0000000142efed39  90                   nop      
0000000142efed3a  49c1e902             shr      r9, 2
0000000142efed3e  7437                 je       0x142efed77
0000000142efed40  488b01               mov      rax, qword ptr [rcx]
0000000142efed43  483b0411             cmp      rax, qword ptr [rcx + rdx]
0000000142efed47  755b                 jne      0x142efeda4
0000000142efed49  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142efed4d  483b441108           cmp      rax, qword ptr [rcx + rdx + 8]
0000000142efed52  754c                 jne      0x142efeda0
0000000142efed54  488b4110             mov      rax, qword ptr [rcx + 0x10]
0000000142efed58  483b441110           cmp      rax, qword ptr [rcx + rdx + 0x10]
0000000142efed5d  753d                 jne      0x142efed9c
0000000142efed5f  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000142efed63  483b441118           cmp      rax, qword ptr [rcx + rdx + 0x18]
0000000142efed68  752e                 jne      0x142efed98
0000000142efed6a  4883c120             add      rcx, 0x20
0000000142efed6e  49ffc9               dec      r9
0000000142efed71  75cd                 jne      0x142efed40
0000000142efed73  4983e01f             and      r8, 0x1f
0000000142efed77  4d8bc8               mov      r9, r8
0000000142efed7a  49c1e903             shr      r9, 3
0000000142efed7e  749b                 je       0x142efed1b
0000000142efed80  488b01               mov      rax, qword ptr [rcx]
0000000142efed83  483b0411             cmp      rax, qword ptr [rcx + rdx]
0000000142efed87  751b                 jne      0x142efeda4
0000000142efed89  4883c108             add      rcx, 8
0000000142efed8d  49ffc9               dec      r9
0000000142efed90  75ee                 jne      0x142efed80
0000000142efed92  4983e007             and      r8, 7
0000000142efed96  eb83                 jmp      0x142efed1b
0000000142efed98  4883c108             add      rcx, 8
0000000142efed9c  4883c108             add      rcx, 8
0000000142efeda0  4883c108             add      rcx, 8
0000000142efeda4  488b0c0a             mov      rcx, qword ptr [rdx + rcx]
0000000142efeda8  480fc8               bswap    rax
0000000142efedab  480fc9               bswap    rcx
0000000142efedae  483bc1               cmp      rax, rcx
0000000142efedb1  1bc0                 sbb      eax, eax
0000000142efedb3  83d8ff               sbb      eax, -1
0000000142efedb6  c3                   ret      
