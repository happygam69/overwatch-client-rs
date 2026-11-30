; 0x140654420..0x14065452c linear .pdata disassembly
0000000140654420  4883ec28             sub      rsp, 0x28
0000000140654424  488b5108             mov      rdx, qword ptr [rcx + 8]
0000000140654428  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140654432  4803d0               add      rdx, rax
0000000140654435  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014065443f  4833d0               xor      rdx, rax
0000000140654442  488b054f515203       mov      rax, qword ptr [rip + 0x352514f]
0000000140654449  488b8a60020000       mov      rcx, qword ptr [rdx + 0x260]
0000000140654450  483388b4010000       xor      rcx, qword ptr [rax + 0x1b4]
0000000140654457  660f1f840000000000   nop      word ptr [rax + rax]
0000000140654460  7664                 jbe      0x1406544c6
0000000140654462  86c0                 xchg     al, al
0000000140654464  7762                 ja       0x1406544c8
0000000140654466  6690                 nop      
0000000140654468  6690                 nop      
000000014065446a  80e952               sub      cl, 0x52
000000014065446d  56                   push     rsi
000000014065446e  f6de                 neg      dh
0000000140654470  c6c379               mov      bl, 0x79
0000000140654473  7ae9                 jp       0x14065445e
0000000140654475  6888034561           push     0x61450388
000000014065447a  0f31                 rdtsc    
000000014065447c  83c0d0               add      eax, -0x30
000000014065447f  e805cb0000           call     0x140660f89
0000000140654484  80c243               add      dl, 0x43
0000000140654487  0f8d763d0100         jge      0x140668203
000000014065448d  81c62e7b1884         add      esi, 0x84187b2e
0000000140654493  e862770100           call     0x14066bbfa
0000000140654498  7c51                 jl       0x1406544eb
000000014065449a  c6c5d4               mov      ch, 0xd4
000000014065449d  6a2f                 push     0x2f
000000014065449f  5a                   pop      rdx
00000001406544a0  e8e7800000           call     0x14065c58c
00000001406544a5  81efbac3c10a         sub      edi, 0xac1c3ba
00000001406544ab  e87b860000           call     0x14065cb2b
00000001406544b0  83c12b               add      ecx, 0x2b
00000001406544b3  7b61                 jnp      0x140654516
00000001406544b5  81c39f35b7e8         add      ebx, 0xe8b7359f
00000001406544bb  81c35295ddda         add      ebx, 0xdadd9552
00000001406544c1  4c8199df9e76c10fb6053d sbb      qword ptr [rcx - 0x3e896121], 0x3d05b60f
00000001406544cc  42                   .byte    0x42
00000001406544cd  1f                   .byte    0x1f
00000001406544ce  034833               add      ecx, dword ptr [rax + 0x33]
00000001406544d1  c148b9cc             ror      dword ptr [rax - 0x47], 0xcc
00000001406544d5  90                   nop      
00000001406544d6  e440                 in       al, 0x40
00000001406544d8  8469d0               test     byte ptr [rcx - 0x30], ch
00000001406544db  68482bc148           push     0x48c12b48
00000001406544e0  8d4c2430             lea      ecx, [rsp + 0x30]
00000001406544e4  4889442430           mov      qword ptr [rsp + 0x30], rax
00000001406544e9  e802f0eeff           call     0x1405434f0
00000001406544ee  488b442430           mov      rax, qword ptr [rsp + 0x30]
00000001406544f3  488d15660d0000       lea      rdx, [rip + 0xd66]
00000001406544fa  488bc8               mov      rcx, rax
00000001406544fd  4533c9               xor      r9d, r9d
0000000140654500  48c1e12c             shl      rcx, 0x2c
0000000140654504  41b026               mov      r8b, 0x26
0000000140654507  48c1e814             shr      rax, 0x14
000000014065450b  480bc8               or       rcx, rax
000000014065450e  48b80b8f0a175f50b0e5 movabs   rax, 0xe5b0505f170a8f0b
0000000140654518  4833c8               xor      rcx, rax
000000014065451b  48c1c93b             ror      rcx, 0x3b
000000014065451f  488b01               mov      rax, qword ptr [rcx]
0000000140654522  ff5010               call     qword ptr [rax + 0x10]
0000000140654525  b001                 mov      al, 1
0000000140654527  4883c428             add      rsp, 0x28
000000014065452b  c3                   ret      
