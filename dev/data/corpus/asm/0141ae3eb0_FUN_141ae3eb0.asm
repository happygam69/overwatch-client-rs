; 0x141ae3eb0..0x141ae3f59 linear .pdata disassembly
0000000141ae3eb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141ae3eb5  57                   push     rdi
0000000141ae3eb6  4883ec40             sub      rsp, 0x40
0000000141ae3eba  498bf8               mov      rdi, r8
0000000141ae3ebd  4533c9               xor      r9d, r9d
0000000141ae3ec0  4c8d442430           lea      r8, [rsp + 0x30]
0000000141ae3ec5  488bd9               mov      rbx, rcx
0000000141ae3ec8  e8f3000000           call     0x141ae3fc0
0000000141ae3ecd  f30f1093282d0000     movss    xmm2, dword ptr [rbx + 0x2d28]
0000000141ae3ed5  f30f59151bd14901     mulss    xmm2, dword ptr [rip + 0x149d11b]
0000000141ae3edd  c74424246f12833b     mov      dword ptr [rsp + 0x24], 0x3b83126f
0000000141ae3ee5  0f285c2430           movaps   xmm3, xmmword ptr [rsp + 0x30]
0000000141ae3eea  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000141ae3ef2  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000141ae3ef7  f30f10c2             movss    xmm0, xmm2
0000000141ae3efb  0fc6c0d2             shufps   xmm0, xmm0, 0xd2
0000000141ae3eff  f30f10c2             movss    xmm0, xmm2
0000000141ae3f03  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000141ae3f07  0f5cd8               subps    xmm3, xmm0
0000000141ae3f0a  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000141ae3f0f  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000141ae3f17  0f28542420           movaps   xmm2, xmmword ptr [rsp + 0x20]
0000000141ae3f1c  0f111f               movups   xmmword ptr [rdi], xmm3
0000000141ae3f1f  f30f108b282d0000     movss    xmm1, dword ptr [rbx + 0x2d28]
0000000141ae3f27  f30f10832c2d0000     movss    xmm0, dword ptr [rbx + 0x2d2c]
0000000141ae3f2f  f30f10d1             movss    xmm2, xmm1
0000000141ae3f33  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000141ae3f38  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000141ae3f3c  f30f10d0             movss    xmm2, xmm0
0000000141ae3f40  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000141ae3f44  f30f10d1             movss    xmm2, xmm1
0000000141ae3f48  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000141ae3f4c  0f58da               addps    xmm3, xmm2
0000000141ae3f4f  0f115f10             movups   xmmword ptr [rdi + 0x10], xmm3
0000000141ae3f53  4883c440             add      rsp, 0x40
0000000141ae3f57  5f                   pop      rdi
0000000141ae3f58  c3                   ret      
