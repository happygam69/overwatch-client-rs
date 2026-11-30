; 0x140cab470..0x140cab518 linear .pdata disassembly
0000000140cab470  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab475  57                   push     rdi
0000000140cab476  4883ec30             sub      rsp, 0x30
0000000140cab47a  488bfa               mov      rdi, rdx
0000000140cab47d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000140cab482  ba10000000           mov      edx, 0x10
0000000140cab487  488bd9               mov      rbx, rcx
0000000140cab48a  e8617e97ff           call     0x1406232f0
0000000140cab48f  440fb7c0             movzx    r8d, ax
0000000140cab493  ba10000000           mov      edx, 0x10
0000000140cab498  4181e800800000       sub      r8d, 0x8000
0000000140cab49f  488bcb               mov      rcx, rbx
0000000140cab4a2  66410f6ef0           movd     xmm6, r8d
0000000140cab4a7  0f5bf6               cvtdq2ps xmm6, xmm6
0000000140cab4aa  f30f59355a9c2d02     mulss    xmm6, dword ptr [rip + 0x22d9c5a]
0000000140cab4b2  e8397e97ff           call     0x1406232f0
0000000140cab4b7  0fb7c8               movzx    ecx, ax
0000000140cab4ba  0f28d6               movaps   xmm2, xmm6
0000000140cab4bd  81e900800000         sub      ecx, 0x8000
0000000140cab4c3  660f6ec9             movd     xmm1, ecx
0000000140cab4c7  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cab4ca  f30f590d1ed92d02     mulss    xmm1, dword ptr [rip + 0x22dd91e]
0000000140cab4d2  0f28c1               movaps   xmm0, xmm1
0000000140cab4d5  0f28ca               movaps   xmm1, xmm2
0000000140cab4d8  e8568ca101           call     0x1426c4133
0000000140cab4dd  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cab4e2  0f28d8               movaps   xmm3, xmm0
0000000140cab4e5  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000140cab4ea  0f28d0               movaps   xmm2, xmm0
0000000140cab4ed  0fc6d80e             shufps   xmm3, xmm0, 0xe
0000000140cab4f1  0f28cb               movaps   xmm1, xmm3
0000000140cab4f4  0fc6d001             shufps   xmm2, xmm0, 1
0000000140cab4f8  0fc6db01             shufps   xmm3, xmm3, 1
0000000140cab4fc  f30f59da             mulss    xmm3, xmm2
0000000140cab500  f30f59ca             mulss    xmm1, xmm2
0000000140cab504  f30f115f08           movss    dword ptr [rdi + 8], xmm3
0000000140cab509  f30f114704           movss    dword ptr [rdi + 4], xmm0
0000000140cab50e  f30f110f             movss    dword ptr [rdi], xmm1
0000000140cab512  4883c430             add      rsp, 0x30
0000000140cab516  5f                   pop      rdi
0000000140cab517  c3                   ret      
