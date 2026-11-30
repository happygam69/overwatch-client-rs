; 0x1406505e0..0x140650673 linear .pdata disassembly
00000001406505e0  4053                 push     rbx
00000001406505e2  4883ec60             sub      rsp, 0x60
00000001406505e6  488d4c2420           lea      rcx, [rsp + 0x20]
00000001406505eb  488bda               mov      rbx, rdx
00000001406505ee  e88d885601           call     0x141bb8e80
00000001406505f3  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
00000001406505fd  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000140650607  48030d6ae93503       add      rcx, qword ptr [rip + 0x335e96a]
000000014065060e  4833c8               xor      rcx, rax
0000000140650611  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014065061b  4803c8               add      rcx, rax
000000014065061e  7439                 je       0x140650659
0000000140650620  488b01               mov      rax, qword ptr [rcx]
0000000140650623  ff5068               call     qword ptr [rax + 0x68]
0000000140650626  84c0                 test     al, al
0000000140650628  752f                 jne      0x140650659
000000014065062a  4885db               test     rbx, rbx
000000014065062d  742a                 je       0x140650659
000000014065062f  41b801000000         mov      r8d, 1
0000000140650635  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065063a  488bd3               mov      rdx, rbx
000000014065063d  e8dec14c01           call     0x141b1c820
0000000140650642  488bd0               mov      rdx, rax
0000000140650645  488d4c2420           lea      rcx, [rsp + 0x20]
000000014065064a  e841a15601           call     0x141bba790
000000014065064f  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140650654  e847885601           call     0x141bb8ea0
0000000140650659  488d4c2420           lea      rcx, [rsp + 0x20]
000000014065065e  e8edf6ffff           call     0x14064fd50
0000000140650663  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140650668  e833885601           call     0x141bb8ea0
000000014065066d  4883c460             add      rsp, 0x60
0000000140650671  5b                   pop      rbx
0000000140650672  c3                   ret      
