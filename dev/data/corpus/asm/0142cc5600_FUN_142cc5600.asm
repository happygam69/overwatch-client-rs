; 0x142cc5600..0x142cc56ab linear .pdata disassembly
0000000142cc5600  4883ec58             sub      rsp, 0x58
0000000142cc5604  0fb64150             movzx    eax, byte ptr [rcx + 0x50]
0000000142cc5608  4d8bd9               mov      r11, r9
0000000142cc560b  4c8bc9               mov      r9, rcx
0000000142cc560e  84c0                 test     al, al
0000000142cc5610  7549                 jne      0x142cc565b
0000000142cc5612  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000142cc561a  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cc561d  4863413c             movsxd   rax, dword ptr [rcx + 0x3c]
0000000142cc5621  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc5626  4c8d1440             lea      r10, [rax + rax*2]
0000000142cc562a  498b8060030000       mov      rax, qword ptr [r8 + 0x360]
0000000142cc5631  4a8d0cd0             lea      rcx, [rax + r10*8]
0000000142cc5635  488d442440           lea      rax, [rsp + 0x40]
0000000142cc563a  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cc563f  488b842480000000     mov      rax, qword ptr [rsp + 0x80]
0000000142cc5647  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc564c  4c895c2420           mov      qword ptr [rsp + 0x20], r11
0000000142cc5651  e89a870300           call     0x142cfddf0
0000000142cc5656  4883c458             add      rsp, 0x58
0000000142cc565a  c3                   ret      
0000000142cc565b  3c01                 cmp      al, 1
0000000142cc565d  7545                 jne      0x142cc56a4
0000000142cc565f  4863493c             movsxd   rcx, dword ptr [rcx + 0x3c]
0000000142cc5663  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000142cc566b  48c1e106             shl      rcx, 6
0000000142cc566f  49038878030000       add      rcx, qword ptr [r8 + 0x378]
0000000142cc5676  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cc5679  488d442440           lea      rax, [rsp + 0x40]
0000000142cc567e  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cc5683  488b842480000000     mov      rax, qword ptr [rsp + 0x80]
0000000142cc568b  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc5690  4c895c2420           mov      qword ptr [rsp + 0x20], r11
0000000142cc5695  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc569a  e8f1690300           call     0x142cfc090
0000000142cc569f  4883c458             add      rsp, 0x58
0000000142cc56a3  c3                   ret      
0000000142cc56a4  32c0                 xor      al, al
0000000142cc56a6  4883c458             add      rsp, 0x58
0000000142cc56aa  c3                   ret      
