; 0x140ca72d0..0x140ca7328 linear .pdata disassembly
0000000140ca72d0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca72d5  57                   push     rdi
0000000140ca72d6  4883ec30             sub      rsp, 0x30
0000000140ca72da  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140ca72df  488bfa               mov      rdi, rdx
0000000140ca72e2  f30f10b110060000     movss    xmm6, dword ptr [rcx + 0x610]
0000000140ca72ea  488d154f5a5e02       lea      rdx, [rip + 0x25e5a4f]
0000000140ca72f1  488bd9               mov      rbx, rcx
0000000140ca72f4  488b8940020000       mov      rcx, qword ptr [rcx + 0x240]
0000000140ca72fb  e800883801           call     0x14202fb00
0000000140ca7300  f30f59c6             mulss    xmm0, xmm6
0000000140ca7304  488bc7               mov      rax, rdi
0000000140ca7307  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140ca730c  0f28c8               movaps   xmm1, xmm0
0000000140ca730f  0fc6c900             shufps   xmm1, xmm1, 0
0000000140ca7313  0f598bc0000000       mulps    xmm1, xmmword ptr [rbx + 0xc0]
0000000140ca731a  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca731f  0f110f               movups   xmmword ptr [rdi], xmm1
0000000140ca7322  4883c430             add      rsp, 0x30
0000000140ca7326  5f                   pop      rdi
0000000140ca7327  c3                   ret      
