; 0x142cd5370..0x142cd543e linear .pdata disassembly
0000000142cd5370  4883ec48             sub      rsp, 0x48
0000000142cd5374  488bc1               mov      rax, rcx
0000000142cd5377  4c8bca               mov      r9, rdx
0000000142cd537a  48c1e830             shr      rax, 0x30
0000000142cd537e  baff3f0000           mov      edx, 0x3fff
0000000142cd5383  663bd0               cmp      dx, ax
0000000142cd5386  0f86ad000000         jbe      0x142cd5439
0000000142cd538c  83f9ff               cmp      ecx, -1
0000000142cd538f  0f84a4000000         je       0x142cd5439
0000000142cd5395  4c8bc0               mov      r8, rax
0000000142cd5398  488b0521b85c01       mov      rax, qword ptr [rip + 0x15cb821]
0000000142cd539f  4a8b14c0             mov      rdx, qword ptr [rax + r8*8]
0000000142cd53a3  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cd53ad  482bd0               sub      rdx, rax
0000000142cd53b0  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cd53ba  4833d0               xor      rdx, rax
0000000142cd53bd  747a                 je       0x142cd5439
0000000142cd53bf  85c9                 test     ecx, ecx
0000000142cd53c1  7876                 js       0x142cd5439
0000000142cd53c3  3b8aac020000         cmp      ecx, dword ptr [rdx + 0x2ac]
0000000142cd53c9  7d6e                 jge      0x142cd5439
0000000142cd53cb  4863c1               movsxd   rax, ecx
0000000142cd53ce  4c8d0480             lea      r8, [rax + rax*4]
0000000142cd53d2  488b82a0020000       mov      rax, qword ptr [rdx + 0x2a0]
0000000142cd53d9  49c1e004             shl      r8, 4
0000000142cd53dd  42394c0020           cmp      dword ptr [rax + r8 + 0x20], ecx
0000000142cd53e2  7555                 jne      0x142cd5439
0000000142cd53e4  48c1e920             shr      rcx, 0x20
0000000142cd53e8  66423b4c0034         cmp      cx, word ptr [rax + r8 + 0x34]
0000000142cd53ee  7549                 jne      0x142cd5439
0000000142cd53f0  410f1011             movups   xmm2, xmmword ptr [r9]
0000000142cd53f4  0f28ca               movaps   xmm1, xmm2
0000000142cd53f7  0f540d92de3a00       andps    xmm1, xmmword ptr [rip + 0x3ade92]
0000000142cd53fe  0fc20d8ade3a0000     cmpeqps  xmm1, xmmword ptr [rip + 0x3ade8a]
0000000142cd5406  0f50c1               movmskps eax, xmm1
0000000142cd5409  a807                 test     al, 7
0000000142cd540b  752c                 jne      0x142cd5439
0000000142cd540d  8b825c010000         mov      eax, dword ptr [rdx + 0x15c]
0000000142cd5413  90                   nop      
0000000142cd5414  85c0                 test     eax, eax
0000000142cd5416  7521                 jne      0x142cd5439
0000000142cd5418  488b8aa0020000       mov      rcx, qword ptr [rdx + 0x2a0]
0000000142cd541f  4903c8               add      rcx, r8
0000000142cd5422  0f29542420           movaps   xmmword ptr [rsp + 0x20], xmm2
0000000142cd5427  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cd542c  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cd542f  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cd5434  e887f7ffff           call     0x142cd4bc0
0000000142cd5439  4883c448             add      rsp, 0x48
0000000142cd543d  c3                   ret      
