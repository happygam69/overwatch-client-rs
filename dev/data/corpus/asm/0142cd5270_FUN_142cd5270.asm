; 0x142cd5270..0x142cd536d linear .pdata disassembly
0000000142cd5270  4883ec48             sub      rsp, 0x48
0000000142cd5274  488bc1               mov      rax, rcx
0000000142cd5277  41b8ff3f0000         mov      r8d, 0x3fff
0000000142cd527d  48c1e830             shr      rax, 0x30
0000000142cd5281  66443bc0             cmp      r8w, ax
0000000142cd5285  0f86da000000         jbe      0x142cd5365
0000000142cd528b  83f9ff               cmp      ecx, -1
0000000142cd528e  0f84d1000000         je       0x142cd5365
0000000142cd5294  4c8bc0               mov      r8, rax
0000000142cd5297  488b0522b95c01       mov      rax, qword ptr [rip + 0x15cb922]
0000000142cd529e  4e8b04c0             mov      r8, qword ptr [rax + r8*8]
0000000142cd52a2  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cd52ac  4c2bc0               sub      r8, rax
0000000142cd52af  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cd52b9  4c33c0               xor      r8, rax
0000000142cd52bc  0f84a3000000         je       0x142cd5365
0000000142cd52c2  85c9                 test     ecx, ecx
0000000142cd52c4  0f889b000000         js       0x142cd5365
0000000142cd52ca  413b88ac020000       cmp      ecx, dword ptr [r8 + 0x2ac]
0000000142cd52d1  0f8d8e000000         jge      0x142cd5365
0000000142cd52d7  4863c1               movsxd   rax, ecx
0000000142cd52da  4c8d0c80             lea      r9, [rax + rax*4]
0000000142cd52de  498b80a0020000       mov      rax, qword ptr [r8 + 0x2a0]
0000000142cd52e5  49c1e104             shl      r9, 4
0000000142cd52e9  41394c0120           cmp      dword ptr [r9 + rax + 0x20], ecx
0000000142cd52ee  7575                 jne      0x142cd5365
0000000142cd52f0  48c1e920             shr      rcx, 0x20
0000000142cd52f4  66413b4c0134         cmp      cx, word ptr [r9 + rax + 0x34]
0000000142cd52fa  7569                 jne      0x142cd5365
0000000142cd52fc  418b805c010000       mov      eax, dword ptr [r8 + 0x15c]
0000000142cd5303  90                   nop      
0000000142cd5304  85c0                 test     eax, eax
0000000142cd5306  7412                 je       0x142cd531a
0000000142cd5308  498b80a0020000       mov      rax, qword ptr [r8 + 0x2a0]
0000000142cd530f  410f10440110         movups   xmm0, xmmword ptr [r9 + rax + 0x10]
0000000142cd5315  4883c448             add      rsp, 0x48
0000000142cd5319  c3                   ret      
0000000142cd531a  0f101a               movups   xmm3, xmmword ptr [rdx]
0000000142cd531d  498b88a0020000       mov      rcx, qword ptr [r8 + 0x2a0]
0000000142cd5324  0f28d3               movaps   xmm2, xmm3
0000000142cd5327  0f541562df3a00       andps    xmm2, xmmword ptr [rip + 0x3adf62]
0000000142cd532e  4903c9               add      rcx, r9
0000000142cd5331  0fc21557df3a0000     cmpeqps  xmm2, xmmword ptr [rip + 0x3adf57]
0000000142cd5339  0f50c2               movmskps eax, xmm2
0000000142cd533c  a807                 test     al, 7
0000000142cd533e  7409                 je       0x142cd5349
0000000142cd5340  0f104110             movups   xmm0, xmmword ptr [rcx + 0x10]
0000000142cd5344  4883c448             add      rsp, 0x48
0000000142cd5348  c3                   ret      
0000000142cd5349  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000142cd534e  0f295c2420           movaps   xmmword ptr [rsp + 0x20], xmm3
0000000142cd5353  488d542430           lea      rdx, [rsp + 0x30]
0000000142cd5358  e8b3f2ffff           call     0x142cd4610
0000000142cd535d  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cd5360  4883c448             add      rsp, 0x48
0000000142cd5364  c3                   ret      
0000000142cd5365  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cd5368  4883c448             add      rsp, 0x48
0000000142cd536c  c3                   ret      
