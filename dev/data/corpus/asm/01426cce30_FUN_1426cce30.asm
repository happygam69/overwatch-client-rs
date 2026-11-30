; 0x1426cce30..0x1426cced8 linear .pdata disassembly
00000001426cce30  488bc1               mov      rax, rcx
00000001426cce33  48f7d9               neg      rcx
00000001426cce36  48a907000000         test     rax, 7
00000001426cce3c  740f                 je       0x1426cce4d
00000001426cce3e  6690                 nop      
00000001426cce40  8a10                 mov      dl, byte ptr [rax]
00000001426cce42  48ffc0               inc      rax
00000001426cce45  84d2                 test     dl, dl
00000001426cce47  745f                 je       0x1426ccea8
00000001426cce49  a807                 test     al, 7
00000001426cce4b  75f3                 jne      0x1426cce40
00000001426cce4d  49b8fffefefefefefe7e movabs   r8, 0x7efefefefefefeff
00000001426cce57  49bb0001010101010181 movabs   r11, 0x8101010101010100
00000001426cce61  488b10               mov      rdx, qword ptr [rax]
00000001426cce64  4d8bc8               mov      r9, r8
00000001426cce67  4883c008             add      rax, 8
00000001426cce6b  4c03ca               add      r9, rdx
00000001426cce6e  48f7d2               not      rdx
00000001426cce71  4933d1               xor      rdx, r9
00000001426cce74  4923d3               and      rdx, r11
00000001426cce77  74e8                 je       0x1426cce61
00000001426cce79  488b50f8             mov      rdx, qword ptr [rax - 8]
00000001426cce7d  84d2                 test     dl, dl
00000001426cce7f  7451                 je       0x1426cced2
00000001426cce81  84f6                 test     dh, dh
00000001426cce83  7447                 je       0x1426ccecc
00000001426cce85  48c1ea10             shr      rdx, 0x10
00000001426cce89  84d2                 test     dl, dl
00000001426cce8b  7439                 je       0x1426ccec6
00000001426cce8d  84f6                 test     dh, dh
00000001426cce8f  742f                 je       0x1426ccec0
00000001426cce91  48c1ea10             shr      rdx, 0x10
00000001426cce95  84d2                 test     dl, dl
00000001426cce97  7421                 je       0x1426cceba
00000001426cce99  84f6                 test     dh, dh
00000001426cce9b  7417                 je       0x1426cceb4
00000001426cce9d  c1ea10               shr      edx, 0x10
00000001426ccea0  84d2                 test     dl, dl
00000001426ccea2  740a                 je       0x1426cceae
00000001426ccea4  84f6                 test     dh, dh
00000001426ccea6  75b9                 jne      0x1426cce61
00000001426ccea8  488d4408ff           lea      rax, [rax + rcx - 1]
00000001426ccead  c3                   ret      
00000001426cceae  488d4408fe           lea      rax, [rax + rcx - 2]
00000001426cceb3  c3                   ret      
00000001426cceb4  488d4408fd           lea      rax, [rax + rcx - 3]
00000001426cceb9  c3                   ret      
00000001426cceba  488d4408fc           lea      rax, [rax + rcx - 4]
00000001426ccebf  c3                   ret      
00000001426ccec0  488d4408fb           lea      rax, [rax + rcx - 5]
00000001426ccec5  c3                   ret      
00000001426ccec6  488d4408fa           lea      rax, [rax + rcx - 6]
00000001426ccecb  c3                   ret      
00000001426ccecc  488d4408f9           lea      rax, [rax + rcx - 7]
00000001426cced1  c3                   ret      
00000001426cced2  488d4408f8           lea      rax, [rax + rcx - 8]
00000001426cced7  c3                   ret      
