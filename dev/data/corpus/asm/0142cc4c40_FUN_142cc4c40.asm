; 0x142cc4c40..0x142cc4ccd linear .pdata disassembly
0000000142cc4c40  4883ec48             sub      rsp, 0x48
0000000142cc4c44  b8ff3f0000           mov      eax, 0x3fff
0000000142cc4c49  663bc1               cmp      ax, cx
0000000142cc4c4c  767a                 jbe      0x142cc4cc8
0000000142cc4c4e  488b056bbf5d01       mov      rax, qword ptr [rip + 0x15dbf6b]
0000000142cc4c55  0fb7d1               movzx    edx, cx
0000000142cc4c58  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000142cc4c5c  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4c66  483bc8               cmp      rcx, rax
0000000142cc4c69  745d                 je       0x142cc4cc8
0000000142cc4c6b  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cc4c70  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4c7a  48bbb25f4dd4889b26b3 movabs   rbx, 0xb3269b88d44d5fb2
0000000142cc4c84  4803d9               add      rbx, rcx
0000000142cc4c87  4833d8               xor      rbx, rax
0000000142cc4c8a  b801000000           mov      eax, 1
0000000142cc4c8f  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4c95  85c0                 test     eax, eax
0000000142cc4c97  752a                 jne      0x142cc4cc3
0000000142cc4c99  0fb6442470           movzx    eax, byte ptr [rsp + 0x70]
0000000142cc4c9e  488d542430           lea      rdx, [rsp + 0x30]
0000000142cc4ca3  0f28c1               movaps   xmm0, xmm1
0000000142cc4ca6  88442420             mov      byte ptr [rsp + 0x20], al
0000000142cc4caa  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc4cae  488bcb               mov      rcx, rbx
0000000142cc4cb1  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc4cb6  e865e5ffff           call     0x142cc3220
0000000142cc4cbb  33c0                 xor      eax, eax
0000000142cc4cbd  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4cc3  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cc4cc8  4883c448             add      rsp, 0x48
0000000142cc4ccc  c3                   ret      
