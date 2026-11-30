; 0x140cc11e0..0x140cc1238 linear .pdata disassembly
0000000140cc11e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc11e5  57                   push     rdi
0000000140cc11e6  4883ec30             sub      rsp, 0x30
0000000140cc11ea  807a4300             cmp      byte ptr [rdx + 0x43], 0
0000000140cc11ee  488bda               mov      rbx, rdx
0000000140cc11f1  488bf9               mov      rdi, rcx
0000000140cc11f4  7437                 je       0x140cc122d
0000000140cc11f6  4881c1d0100000       add      rcx, 0x10d0
0000000140cc11fd  488d542420           lea      rdx, [rsp + 0x20]
0000000140cc1202  e809dffdff           call     0x140c9f110
0000000140cc1207  0f57c0               xorps    xmm0, xmm0
0000000140cc120a  f3480f2a87e8000000   cvtsi2ss xmm0, qword ptr [rdi + 0xe8]
0000000140cc1213  f30f5905ed3e2c02     mulss    xmm0, dword ptr [rip + 0x22c3eed]
0000000140cc121b  0f28c8               movaps   xmm1, xmm0
0000000140cc121e  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cc1222  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cc1225  c6434300             mov      byte ptr [rbx + 0x43], 0
0000000140cc1229  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000140cc122d  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cc1232  4883c430             add      rsp, 0x30
0000000140cc1236  5f                   pop      rdi
0000000140cc1237  c3                   ret      
