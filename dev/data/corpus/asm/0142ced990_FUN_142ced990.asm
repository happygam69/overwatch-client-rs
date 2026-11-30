; 0x142ced990..0x142ced9d2 linear .pdata disassembly
0000000142ced990  4883ec58             sub      rsp, 0x58
0000000142ced994  33c0                 xor      eax, eax
0000000142ced996  0f57c0               xorps    xmm0, xmm0
0000000142ced999  488bd1               mov      rdx, rcx
0000000142ced99c  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142ced9a1  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142ced9a6  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142ced9ab  f30f7f442420         movdqu   xmmword ptr [rsp + 0x20], xmm0
0000000142ced9b1  89442438             mov      dword ptr [rsp + 0x38], eax
0000000142ced9b5  e8e6f7ffff           call     0x142ced1a0
0000000142ced9ba  488b4c2420           mov      rcx, qword ptr [rsp + 0x20]
0000000142ced9bf  e83c05fcff           call     0x142cadf00
0000000142ced9c4  488b4c2428           mov      rcx, qword ptr [rsp + 0x28]
0000000142ced9c9  4883c458             add      rsp, 0x58
0000000142ced9cd  e92e05fcff           jmp      0x142cadf00
