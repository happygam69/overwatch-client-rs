; 0x142cc5580..0x142cc55fa linear .pdata disassembly
0000000142cc5580  4883ec48             sub      rsp, 0x48
0000000142cc5584  c7424001000000       mov      dword ptr [rdx + 0x40], 1
0000000142cc558b  4d8bd9               mov      r11, r9
0000000142cc558e  0fb64150             movzx    eax, byte ptr [rcx + 0x50]
0000000142cc5592  4c8bc9               mov      r9, rcx
0000000142cc5595  84c0                 test     al, al
0000000142cc5597  752b                 jne      0x142cc55c4
0000000142cc5599  4863413c             movsxd   rax, dword ptr [rcx + 0x3c]
0000000142cc559d  4c8d1440             lea      r10, [rax + rax*2]
0000000142cc55a1  498b8060030000       mov      rax, qword ptr [r8 + 0x360]
0000000142cc55a8  4a8d0cd0             lea      rcx, [rax + r10*8]
0000000142cc55ac  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142cc55b1  4889442478           mov      qword ptr [rsp + 0x78], rax
0000000142cc55b6  4c895c2470           mov      qword ptr [rsp + 0x70], r11
0000000142cc55bb  4883c448             add      rsp, 0x48
0000000142cc55bf  e9cc860300           jmp      0x142cfdc90
0000000142cc55c4  3c01                 cmp      al, 1
0000000142cc55c6  752d                 jne      0x142cc55f5
0000000142cc55c8  4863493c             movsxd   rcx, dword ptr [rcx + 0x3c]
0000000142cc55cc  488b442478           mov      rax, qword ptr [rsp + 0x78]
0000000142cc55d1  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cc55d6  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142cc55db  48c1e106             shl      rcx, 6
0000000142cc55df  49038878030000       add      rcx, qword ptr [r8 + 0x378]
0000000142cc55e6  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc55eb  4c895c2420           mov      qword ptr [rsp + 0x20], r11
0000000142cc55f0  e8eb5e0300           call     0x142cfb4e0
0000000142cc55f5  4883c448             add      rsp, 0x48
0000000142cc55f9  c3                   ret      
