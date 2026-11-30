; 0x140ca7020..0x140ca70c5 linear .pdata disassembly
0000000140ca7020  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140ca7025  57                   push     rdi
0000000140ca7026  4883ec60             sub      rsp, 0x60
0000000140ca702a  488b050fefe102       mov      rax, qword ptr [rip + 0x2e1ef0f]
0000000140ca7031  4833c4               xor      rax, rsp
0000000140ca7034  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140ca7039  488bd9               mov      rbx, rcx
0000000140ca703c  488bfa               mov      rdi, rdx
0000000140ca703f  488b89d81a0000       mov      rcx, qword ptr [rcx + 0x1ad8]
0000000140ca7046  4885c9               test     rcx, rcx
0000000140ca7049  7504                 jne      0x140ca704f
0000000140ca704b  32c0                 xor      al, al
0000000140ca704d  eb5b                 jmp      0x140ca70aa
0000000140ca704f  0f280daad92d02       movaps   xmm1, xmmword ptr [rip + 0x22dd9aa]
0000000140ca7056  488d542420           lea      rdx, [rsp + 0x20]
0000000140ca705b  0f57c0               xorps    xmm0, xmm0
0000000140ca705e  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000140ca7063  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000140ca7068  c744244000000000     mov      dword ptr [rsp + 0x40], 0
0000000140ca7070  c7442444ffffffff     mov      dword ptr [rsp + 0x44], 0xffffffff
0000000140ca7078  e8235e0102           call     0x142cbcea0
0000000140ca707d  488b8bd81a0000       mov      rcx, qword ptr [rbx + 0x1ad8]
0000000140ca7084  e8375e0102           call     0x142cbcec0
0000000140ca7089  0f28c8               movaps   xmm1, xmm0
0000000140ca708c  b001                 mov      al, 1
0000000140ca708e  0f58442430           addps    xmm0, xmmword ptr [rsp + 0x30]
0000000140ca7093  0f584c2420           addps    xmm1, xmmword ptr [rsp + 0x20]
0000000140ca7098  0f110f               movups   xmmword ptr [rdi], xmm1
0000000140ca709b  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
0000000140ca709f  f30f10442440         movss    xmm0, dword ptr [rsp + 0x40]
0000000140ca70a5  f30f114720           movss    dword ptr [rdi + 0x20], xmm0
0000000140ca70aa  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000140ca70af  4833cc               xor      rcx, rsp
0000000140ca70b2  e889cca101           call     0x1426c3d40
0000000140ca70b7  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
0000000140ca70bf  4883c460             add      rsp, 0x60
0000000140ca70c3  5f                   pop      rdi
0000000140ca70c4  c3                   ret      
