; 0x140650700..0x140650838 linear .pdata disassembly
0000000140650700  4c8bdc               mov      r11, rsp
0000000140650703  53                   push     rbx
0000000140650704  4883ec50             sub      rsp, 0x50
0000000140650708  488bc2               mov      rax, rdx
000000014065070b  488bd9               mov      rbx, rcx
000000014065070e  8b5218               mov      edx, dword ptr [rdx + 0x18]
0000000140650711  85d2                 test     edx, edx
0000000140650713  0f84ab000000         je       0x1406507c4
0000000140650719  498d4b20             lea      rcx, [r11 + 0x20]
000000014065071d  c744243804000000     mov      dword ptr [rsp + 0x38], 4
0000000140650725  49894bd8             mov      qword ptr [r11 - 0x28], rcx
0000000140650729  4d8d4b10             lea      r9, [r11 + 0x10]
000000014065072d  488b4828             mov      rcx, qword ptr [rax + 0x28]
0000000140650731  4d8d4318             lea      r8, [r11 + 0x18]
0000000140650735  49c743d000000000     mov      qword ptr [r11 - 0x30], 0
000000014065073d  49c743c800000000     mov      qword ptr [r11 - 0x38], 0
0000000140650745  498973f0             mov      qword ptr [r11 - 0x10], rsi
0000000140650749  e80278d401           call     0x142397f50
000000014065074e  488bf0               mov      rsi, rax
0000000140650751  4885c0               test     rax, rax
0000000140650754  7469                 je       0x1406507bf
0000000140650756  488b8b70070000       mov      rcx, qword ptr [rbx + 0x770]
000000014065075d  4885c9               test     rcx, rcx
0000000140650760  743b                 je       0x14065079d
0000000140650762  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000140650767  e814eeffff           call     0x14064f580
000000014065076c  488bbb70070000       mov      rdi, qword ptr [rbx + 0x770]
0000000140650773  4885ff               test     rdi, rdi
0000000140650776  7415                 je       0x14065078d
0000000140650778  488bcf               mov      rcx, rdi
000000014065077b  e800eeffff           call     0x14064f580
0000000140650780  ba10000000           mov      edx, 0x10
0000000140650785  488bcf               mov      rcx, rdi
0000000140650788  e803f85501           call     0x141baff90
000000014065078d  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000140650792  48c7837007000000000000 mov      qword ptr [rbx + 0x770], 0
000000014065079d  440fb7442468         movzx    r8d, word ptr [rsp + 0x68]
00000001406507a3  488bce               mov      rcx, rsi
00000001406507a6  0fb7542470           movzx    edx, word ptr [rsp + 0x70]
00000001406507ab  e850987501           call     0x141daa000
00000001406507b0  488bce               mov      rcx, rsi
00000001406507b3  48898370070000       mov      qword ptr [rbx + 0x770], rax
00000001406507ba  e8d1f75501           call     0x141baff90
00000001406507bf  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001406507c4  488b0d45ec5203       mov      rcx, qword ptr [rip + 0x352ec45]
00000001406507cb  48baff00000000004002 movabs   rdx, 0x2400000000000ff
00000001406507d5  e8763cf3ff           call     0x140584450
00000001406507da  488b1d2fec5203       mov      rbx, qword ptr [rip + 0x352ec2f]
00000001406507e1  488d4c2468           lea      rcx, [rsp + 0x68]
00000001406507e6  e8c5091600           call     0x1407b11b0
00000001406507eb  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
00000001406507f2  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
00000001406507fc  4803ca               add      rcx, rdx
00000001406507ff  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650809  48c1c91f             ror      rcx, 0x1f
000000014065080d  0fb600               movzx    eax, byte ptr [rax]
0000000140650810  4833ca               xor      rcx, rdx
0000000140650813  48c1c929             ror      rcx, 0x29
0000000140650817  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140650821  4803ca               add      rcx, rdx
0000000140650824  ba06000000           mov      edx, 6
0000000140650829  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
000000014065082d  e8ee015a00           call     0x140bf0a20
0000000140650832  4883c450             add      rsp, 0x50
0000000140650836  5b                   pop      rbx
0000000140650837  c3                   ret      
