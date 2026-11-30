; 0x142cc4bb0..0x142cc4c3d linear .pdata disassembly
0000000142cc4bb0  4883ec48             sub      rsp, 0x48
0000000142cc4bb4  b8ff3f0000           mov      eax, 0x3fff
0000000142cc4bb9  663bc1               cmp      ax, cx
0000000142cc4bbc  767a                 jbe      0x142cc4c38
0000000142cc4bbe  488b05fbbf5d01       mov      rax, qword ptr [rip + 0x15dbffb]
0000000142cc4bc5  0fb7d1               movzx    edx, cx
0000000142cc4bc8  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000142cc4bcc  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4bd6  483bc8               cmp      rcx, rax
0000000142cc4bd9  745d                 je       0x142cc4c38
0000000142cc4bdb  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cc4be0  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4bea  48bbb25f4dd4889b26b3 movabs   rbx, 0xb3269b88d44d5fb2
0000000142cc4bf4  4803d9               add      rbx, rcx
0000000142cc4bf7  4833d8               xor      rbx, rax
0000000142cc4bfa  b801000000           mov      eax, 1
0000000142cc4bff  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4c05  85c0                 test     eax, eax
0000000142cc4c07  752a                 jne      0x142cc4c33
0000000142cc4c09  0fb6442470           movzx    eax, byte ptr [rsp + 0x70]
0000000142cc4c0e  488d542430           lea      rdx, [rsp + 0x30]
0000000142cc4c13  0f28c1               movaps   xmm0, xmm1
0000000142cc4c16  88442420             mov      byte ptr [rsp + 0x20], al
0000000142cc4c1a  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc4c1e  488bcb               mov      rcx, rbx
0000000142cc4c21  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc4c26  e825e4ffff           call     0x142cc3050
0000000142cc4c2b  33c0                 xor      eax, eax
0000000142cc4c2d  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4c33  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cc4c38  4883c448             add      rsp, 0x48
0000000142cc4c3c  c3                   ret      
