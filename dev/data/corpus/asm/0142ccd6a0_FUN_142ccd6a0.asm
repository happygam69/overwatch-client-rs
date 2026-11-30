; 0x142ccd6a0..0x142ccd723 linear .pdata disassembly
0000000142ccd6a0  4883ec18             sub      rsp, 0x18
0000000142ccd6a4  0f1029               movups   xmm5, xmmword ptr [rcx]
0000000142ccd6a7  488bc2               mov      rax, rdx
0000000142ccd6aa  0f28dd               movaps   xmm3, xmm5
0000000142ccd6ad  0f293424             movaps   xmmword ptr [rsp], xmm6
0000000142ccd6b1  f30f107110           movss    xmm6, dword ptr [rcx + 0x10]
0000000142ccd6b6  0f28d5               movaps   xmm2, xmm5
0000000142ccd6b9  0fc6ddaa             shufps   xmm3, xmm5, 0xaa
0000000142ccd6bd  0fc6d555             shufps   xmm2, xmm5, 0x55
0000000142ccd6c1  0f28cb               movaps   xmm1, xmm3
0000000142ccd6c4  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ccd6c9  0f28c2               movaps   xmm0, xmm2
0000000142ccd6cc  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ccd6d1  410f595110           mulps    xmm2, xmmword ptr [r9 + 0x10]
0000000142ccd6d6  410f595920           mulps    xmm3, xmmword ptr [r9 + 0x20]
0000000142ccd6db  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142ccd6df  0f28e5               movaps   xmm4, xmm5
0000000142ccd6e2  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ccd6e6  410f5920             mulps    xmm4, xmmword ptr [r8]
0000000142ccd6ea  410f5929             mulps    xmm5, xmmword ptr [r9]
0000000142ccd6ee  410f586030           addps    xmm4, xmmword ptr [r8 + 0x30]
0000000142ccd6f3  410f586930           addps    xmm5, xmmword ptr [r9 + 0x30]
0000000142ccd6f8  0f58e0               addps    xmm4, xmm0
0000000142ccd6fb  0f58ea               addps    xmm5, xmm2
0000000142ccd6fe  0f58e1               addps    xmm4, xmm1
0000000142ccd701  0f58eb               addps    xmm5, xmm3
0000000142ccd704  0f28c4               movaps   xmm0, xmm4
0000000142ccd707  0f5dc5               minps    xmm0, xmm5
0000000142ccd70a  0f5fe5               maxps    xmm4, xmm5
0000000142ccd70d  0f5cc6               subps    xmm0, xmm6
0000000142ccd710  0f58e6               addps    xmm4, xmm6
0000000142ccd713  0f283424             movaps   xmm6, xmmword ptr [rsp]
0000000142ccd717  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142ccd71a  0f116210             movups   xmmword ptr [rdx + 0x10], xmm4
0000000142ccd71e  4883c418             add      rsp, 0x18
0000000142ccd722  c3                   ret      
