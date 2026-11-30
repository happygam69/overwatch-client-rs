; 0x140cb84e0..0x140cb8518 linear .pdata disassembly
0000000140cb84e0  4053                 push     rbx
0000000140cb84e2  4883ec30             sub      rsp, 0x30
0000000140cb84e6  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000140cb84e9  458bd1               mov      r10d, r9d
0000000140cb84ec  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000140cb84f1  4d8bd8               mov      r11, r8
0000000140cb84f4  4c8b4c2460           mov      r9, qword ptr [rsp + 0x60]
0000000140cb84f9  458bc2               mov      r8d, r10d
0000000140cb84fc  498bd3               mov      rdx, r11
0000000140cb84ff  0f1101               movups   xmmword ptr [rcx], xmm0
0000000140cb8502  488bd9               mov      rbx, rcx
0000000140cb8505  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb850a  e841ceffff           call     0x140cb5350
0000000140cb850f  488bc3               mov      rax, rbx
0000000140cb8512  4883c430             add      rsp, 0x30
0000000140cb8516  5b                   pop      rbx
0000000140cb8517  c3                   ret      
