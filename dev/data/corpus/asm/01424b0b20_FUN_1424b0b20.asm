; 0x1424b0b20..0x1424b0bd5 linear .pdata disassembly
00000001424b0b20  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424b0b25  57                   push     rdi
00000001424b0b26  4883ec20             sub      rsp, 0x20
00000001424b0b2a  488b4118             mov      rax, qword ptr [rcx + 0x18]
00000001424b0b2e  33ff                 xor      edi, edi
00000001424b0b30  488bd9               mov      rbx, rcx
00000001424b0b33  a801                 test     al, 1
00000001424b0b35  7412                 je       0x1424b0b49
00000001424b0b37  4883c801             or       rax, 1
00000001424b0b3b  48894118             mov      qword ptr [rcx + 0x18], rax
00000001424b0b3f  40887920             mov      byte ptr [rcx + 0x20], dil
00000001424b0b43  c6413717             mov      byte ptr [rcx + 0x37], 0x17
00000001424b0b47  eb12                 jmp      0x1424b0b5b
00000001424b0b49  4883e0fe             and      rax, 0xfffffffffffffffe
00000001424b0b4d  48894118             mov      qword ptr [rcx + 0x18], rax
00000001424b0b51  488b4120             mov      rax, qword ptr [rcx + 0x20]
00000001424b0b55  408838               mov      byte ptr [rax], dil
00000001424b0b58  897928               mov      dword ptr [rcx + 0x28], edi
00000001424b0b5b  0f10056e0dfc00       movups   xmm0, xmmword ptr [rip + 0xfc0d6e]
00000001424b0b62  0f114138             movups   xmmword ptr [rcx + 0x38], xmm0
00000001424b0b66  4883c148             add      rcx, 0x48
00000001424b0b6a  e871980200           call     0x1424da3e0
00000001424b0b6f  488d8b00010000       lea      rcx, [rbx + 0x100]
00000001424b0b76  4889bbf0000000       mov      qword ptr [rbx + 0xf0], rdi
00000001424b0b7d  897910               mov      dword ptr [rcx + 0x10], edi
00000001424b0b80  89bbf8000000         mov      dword ptr [rbx + 0xf8], edi
00000001424b0b86  e805060000           call     0x1424b1190
00000001424b0b8b  488d8b18010000       lea      rcx, [rbx + 0x118]
00000001424b0b92  e849980200           call     0x1424da3e0
00000001424b0b97  488d8bd0010000       lea      rcx, [rbx + 0x1d0]
00000001424b0b9e  4889bbc0010000       mov      qword ptr [rbx + 0x1c0], rdi
00000001424b0ba5  897910               mov      dword ptr [rcx + 0x10], edi
00000001424b0ba8  89bbc8010000         mov      dword ptr [rbx + 0x1c8], edi
00000001424b0bae  e8dd050000           call     0x1424b1190
00000001424b0bb3  488d8be8010000       lea      rcx, [rbx + 0x1e8]
00000001424b0bba  e821980200           call     0x1424da3e0
00000001424b0bbf  488d8b90020000       lea      rcx, [rbx + 0x290]
00000001424b0bc6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424b0bcb  4883c420             add      rsp, 0x20
00000001424b0bcf  5f                   pop      rdi
00000001424b0bd0  e90b980200           jmp      0x1424da3e0
