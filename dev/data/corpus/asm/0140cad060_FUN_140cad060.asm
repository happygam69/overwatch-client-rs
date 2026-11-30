; 0x140cad060..0x140cad09d linear .pdata disassembly
0000000140cad060  4053                 push     rbx
0000000140cad062  4883ec20             sub      rsp, 0x20
0000000140cad066  f30f1001             movss    xmm0, dword ptr [rcx]
0000000140cad06a  440fb6da             movzx    r11d, dl
0000000140cad06e  488bd9               mov      rbx, rcx
0000000140cad071  e85affffff           call     0x140cacfd0
0000000140cad076  f30f104304           movss    xmm0, dword ptr [rbx + 4]
0000000140cad07b  448bc0               mov      r8d, eax
0000000140cad07e  410fb6d3             movzx    edx, r11b
0000000140cad082  e849ffffff           call     0x140cacfd0
0000000140cad087  f30f104308           movss    xmm0, dword ptr [rbx + 8]
0000000140cad08c  448bc0               mov      r8d, eax
0000000140cad08f  410fb6d3             movzx    edx, r11b
0000000140cad093  4883c420             add      rsp, 0x20
0000000140cad097  5b                   pop      rbx
0000000140cad098  e933ffffff           jmp      0x140cacfd0
