; 0x142ced5b0..0x142ced5f5 linear .pdata disassembly
0000000142ced5b0  4053                 push     rbx
0000000142ced5b2  4883ec30             sub      rsp, 0x30
0000000142ced5b6  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142ced5bb  488bd9               mov      rbx, rcx
0000000142ced5be  660f6f356afb8f00     movdqa   xmm6, xmmword ptr [rip + 0x8ffb6a]
0000000142ced5c6  0f5932               mulps    xmm6, xmmword ptr [rdx]
0000000142ced5c9  0f28c6               movaps   xmm0, xmm6
0000000142ced5cc  e85b1c9fff           call     0x1426df22c
0000000142ced5d1  f30f2cc0             cvttss2si eax, xmm0
0000000142ced5d5  0fc6f655             shufps   xmm6, xmm6, 0x55
0000000142ced5d9  0f28c6               movaps   xmm0, xmm6
0000000142ced5dc  8903                 mov      dword ptr [rbx], eax
0000000142ced5de  e8491c9fff           call     0x1426df22c
0000000142ced5e3  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142ced5e8  f30f2cc0             cvttss2si eax, xmm0
0000000142ced5ec  894304               mov      dword ptr [rbx + 4], eax
0000000142ced5ef  4883c430             add      rsp, 0x30
0000000142ced5f3  5b                   pop      rbx
0000000142ced5f4  c3                   ret      
