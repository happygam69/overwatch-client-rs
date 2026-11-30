; 0x140cb0380..0x140cb051c linear .pdata disassembly
0000000140cb0380  4055                 push     rbp
0000000140cb0382  4156                 push     r14
0000000140cb0384  4883ec38             sub      rsp, 0x38
0000000140cb0388  4d69f088010000       imul     r14, r8, 0x188
0000000140cb038f  488be9               mov      rbp, rcx
0000000140cb0392  4c03f1               add      r14, rcx
0000000140cb0395  493bce               cmp      rcx, r14
0000000140cb0398  0f8473010000         je       0x140cb0511
0000000140cb039e  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140cb03a3  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140cb03a8  488db259010000       lea      rsi, [rdx + 0x159]
0000000140cb03af  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000140cb03b4  488db959010000       lea      rdi, [rcx + 0x159]
0000000140cb03bb  4c89642430           mov      qword ptr [rsp + 0x30], r12
0000000140cb03c0  4c8d2511fe4502       lea      r12, [rip + 0x245fe11]
0000000140cb03c7  4c896c2428           mov      qword ptr [rsp + 0x28], r13
0000000140cb03cc  4c8d2d6dfd4502       lea      r13, [rip + 0x245fd6d]
0000000140cb03d3  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000140cb03d8  4c8d3d21fd4502       lea      r15, [rip + 0x245fd21]
0000000140cb03df  90                   nop      
0000000140cb03e0  4c89bfa7feffff       mov      qword ptr [rdi - 0x159], r15
0000000140cb03e7  488d96cffeffff       lea      rdx, [rsi - 0x131]
0000000140cb03ee  8b86affeffff         mov      eax, dword ptr [rsi - 0x151]
0000000140cb03f4  488d8fcffeffff       lea      rcx, [rdi - 0x131]
0000000140cb03fb  8987affeffff         mov      dword ptr [rdi - 0x151], eax
0000000140cb0401  488b86b7feffff       mov      rax, qword ptr [rsi - 0x149]
0000000140cb0408  488987b7feffff       mov      qword ptr [rdi - 0x149], rax
0000000140cb040f  8b86bffeffff         mov      eax, dword ptr [rsi - 0x141]
0000000140cb0415  8987bffeffff         mov      dword ptr [rdi - 0x141], eax
0000000140cb041b  8b86c3feffff         mov      eax, dword ptr [rsi - 0x13d]
0000000140cb0421  8987c3feffff         mov      dword ptr [rdi - 0x13d], eax
0000000140cb0427  8b86c7feffff         mov      eax, dword ptr [rsi - 0x139]
0000000140cb042d  8987c7feffff         mov      dword ptr [rdi - 0x139], eax
0000000140cb0433  4c89a7a7feffff       mov      qword ptr [rdi - 0x159], r12
0000000140cb043a  e8810a0000           call     0x140cb0ec0
0000000140cb043f  4c89afcffeffff       mov      qword ptr [rdi - 0x131], r13
0000000140cb0446  488dbf88010000       lea      rdi, [rdi + 0x188]
0000000140cb044d  0fb646ff             movzx    eax, byte ptr [rsi - 1]
0000000140cb0451  488db688010000       lea      rsi, [rsi + 0x188]
0000000140cb0458  888777feffff         mov      byte ptr [rdi - 0x189], al
0000000140cb045e  0fb68678feffff       movzx    eax, byte ptr [rsi - 0x188]
0000000140cb0465  888778feffff         mov      byte ptr [rdi - 0x188], al
0000000140cb046b  8b867bfeffff         mov      eax, dword ptr [rsi - 0x185]
0000000140cb0471  89877bfeffff         mov      dword ptr [rdi - 0x185], eax
0000000140cb0477  8b867ffeffff         mov      eax, dword ptr [rsi - 0x181]
0000000140cb047d  89877ffeffff         mov      dword ptr [rdi - 0x181], eax
0000000140cb0483  8b8683feffff         mov      eax, dword ptr [rsi - 0x17d]
0000000140cb0489  898783feffff         mov      dword ptr [rdi - 0x17d], eax
0000000140cb048f  8b8687feffff         mov      eax, dword ptr [rsi - 0x179]
0000000140cb0495  898787feffff         mov      dword ptr [rdi - 0x179], eax
0000000140cb049b  8b868bfeffff         mov      eax, dword ptr [rsi - 0x175]
0000000140cb04a1  89878bfeffff         mov      dword ptr [rdi - 0x175], eax
0000000140cb04a7  8b868ffeffff         mov      eax, dword ptr [rsi - 0x171]
0000000140cb04ad  89878ffeffff         mov      dword ptr [rdi - 0x171], eax
0000000140cb04b3  8b8693feffff         mov      eax, dword ptr [rsi - 0x16d]
0000000140cb04b9  898793feffff         mov      dword ptr [rdi - 0x16d], eax
0000000140cb04bf  8b8697feffff         mov      eax, dword ptr [rsi - 0x169]
0000000140cb04c5  898797feffff         mov      dword ptr [rdi - 0x169], eax
0000000140cb04cb  8b869bfeffff         mov      eax, dword ptr [rsi - 0x165]
0000000140cb04d1  89879bfeffff         mov      dword ptr [rdi - 0x165], eax
0000000140cb04d7  8b869ffeffff         mov      eax, dword ptr [rsi - 0x161]
0000000140cb04dd  89879ffeffff         mov      dword ptr [rdi - 0x161], eax
0000000140cb04e3  488d87a7feffff       lea      rax, [rdi - 0x159]
0000000140cb04ea  493bc6               cmp      rax, r14
0000000140cb04ed  0f85edfeffff         jne      0x140cb03e0
0000000140cb04f3  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000140cb04f8  4c8b6c2428           mov      r13, qword ptr [rsp + 0x28]
0000000140cb04fd  4c8b642430           mov      r12, qword ptr [rsp + 0x30]
0000000140cb0502  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000140cb0507  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140cb050c  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cb0511  488bc5               mov      rax, rbp
0000000140cb0514  4883c438             add      rsp, 0x38
0000000140cb0518  415e                 pop      r14
0000000140cb051a  5d                   pop      rbp
0000000140cb051b  c3                   ret      
