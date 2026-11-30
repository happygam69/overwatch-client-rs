; 0x140c13740..0x140c1387c linear .pdata disassembly
0000000140c13740  4053                 push     rbx
0000000140c13742  4883ec40             sub      rsp, 0x40
0000000140c13746  0fbe4108             movsx    eax, byte ptr [rcx + 8]
0000000140c1374a  0f57d2               xorps    xmm2, xmm2
0000000140c1374d  0f57c0               xorps    xmm0, xmm0
0000000140c13750  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140c13755  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140c1375a  0f28e9               movaps   xmm5, xmm1
0000000140c1375d  488bd9               mov      rbx, rcx
0000000140c13760  0f57ff               xorps    xmm7, xmm7
0000000140c13763  f30f2ac0             cvtsi2ss xmm0, eax
0000000140c13767  0fbe4109             movsx    eax, byte ptr [rcx + 9]
0000000140c1376b  f30f2ad0             cvtsi2ss xmm2, eax
0000000140c1376f  f30f59c0             mulss    xmm0, xmm0
0000000140c13773  f30f59d2             mulss    xmm2, xmm2
0000000140c13777  f30f58d0             addss    xmm2, xmm0
0000000140c1377b  f30f5915610f4902     mulss    xmm2, dword ptr [rip + 0x2490f61]
0000000140c13783  0f2f1546733602       comiss   xmm2, dword ptr [rip + 0x2367346]
0000000140c1378a  7705                 ja       0x140c13791
0000000140c1378c  0f57e4               xorps    xmm4, xmm4
0000000140c1378f  eb36                 jmp      0x140c137c7
0000000140c13791  0f28c2               movaps   xmm0, xmm2
0000000140c13794  0f2815050f4902       movaps   xmm2, xmmword ptr [rip + 0x2490f05]
0000000140c1379b  0f28e0               movaps   xmm4, xmm0
0000000140c1379e  0f28d8               movaps   xmm3, xmm0
0000000140c137a1  f30f52dc             rsqrtss  xmm3, xmm4
0000000140c137a5  0f28cc               movaps   xmm1, xmm4
0000000140c137a8  0f28c3               movaps   xmm0, xmm3
0000000140c137ab  f30f59c3             mulss    xmm0, xmm3
0000000140c137af  f30f591d090f4902     mulss    xmm3, dword ptr [rip + 0x2490f09]
0000000140c137b7  f30f59c8             mulss    xmm1, xmm0
0000000140c137bb  f30f5cd1             subss    xmm2, xmm1
0000000140c137bf  f30f59d3             mulss    xmm2, xmm3
0000000140c137c3  f30f59e2             mulss    xmm4, xmm2
0000000140c137c7  f30f103515733602     movss    xmm6, dword ptr [rip + 0x2367315]
0000000140c137cf  0f28c4               movaps   xmm0, xmm4
0000000140c137d2  0f57c0               xorps    xmm0, xmm0
0000000140c137d5  f30f5df4             minss    xmm6, xmm4
0000000140c137d9  f30f10c5             movss    xmm0, xmm5
0000000140c137dd  e80e09ab01           call     0x1426c40f0
0000000140c137e2  f30f101d46193702     movss    xmm3, dword ptr [rip + 0x2371946]
0000000140c137ea  0f28c8               movaps   xmm1, xmm0
0000000140c137ed  f30f101503d83602     movss    xmm2, dword ptr [rip + 0x236d803]
0000000140c137f5  0fc6c801             shufps   xmm1, xmm0, 1
0000000140c137f9  f30f59c6             mulss    xmm0, xmm6
0000000140c137fd  f30f59ce             mulss    xmm1, xmm6
0000000140c13801  f30f59c3             mulss    xmm0, xmm3
0000000140c13805  0f2fc7               comiss   xmm0, xmm7
0000000140c13808  7306                 jae      0x140c13810
0000000140c1380a  f30f5cc2             subss    xmm0, xmm2
0000000140c1380e  eb04                 jmp      0x140c13814
0000000140c13810  f30f58c2             addss    xmm0, xmm2
0000000140c13814  f30f2cc8             cvttss2si ecx, xmm0
0000000140c13818  ba7f000000           mov      edx, 0x7f
0000000140c1381d  83f981               cmp      ecx, -0x7f
0000000140c13820  7d04                 jge      0x140c13826
0000000140c13822  b081                 mov      al, 0x81
0000000140c13824  eb08                 jmp      0x140c1382e
0000000140c13826  3bca                 cmp      ecx, edx
0000000140c13828  0fb6c1               movzx    eax, cl
0000000140c1382b  0f4fc2               cmovg    eax, edx
0000000140c1382e  f30f59cb             mulss    xmm1, xmm3
0000000140c13832  884308               mov      byte ptr [rbx + 8], al
0000000140c13835  0f2fcf               comiss   xmm1, xmm7
0000000140c13838  7306                 jae      0x140c13840
0000000140c1383a  f30f5cca             subss    xmm1, xmm2
0000000140c1383e  eb04                 jmp      0x140c13844
0000000140c13840  f30f58ca             addss    xmm1, xmm2
0000000140c13844  f30f2cc9             cvttss2si ecx, xmm1
0000000140c13848  83f981               cmp      ecx, -0x7f
0000000140c1384b  7d14                 jge      0x140c13861
0000000140c1384d  c6430981             mov      byte ptr [rbx + 9], 0x81
0000000140c13851  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140c13856  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140c1385b  4883c440             add      rsp, 0x40
0000000140c1385f  5b                   pop      rbx
0000000140c13860  c3                   ret      
0000000140c13861  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140c13866  3bca                 cmp      ecx, edx
0000000140c13868  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140c1386d  0fb6c1               movzx    eax, cl
0000000140c13870  0f4fc2               cmovg    eax, edx
0000000140c13873  884309               mov      byte ptr [rbx + 9], al
0000000140c13876  4883c440             add      rsp, 0x40
0000000140c1387a  5b                   pop      rbx
0000000140c1387b  c3                   ret      
