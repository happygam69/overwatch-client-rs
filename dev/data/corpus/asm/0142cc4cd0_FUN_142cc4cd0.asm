; 0x142cc4cd0..0x142cc4d6a linear .pdata disassembly
0000000142cc4cd0  4883ec48             sub      rsp, 0x48
0000000142cc4cd4  b8ff3f0000           mov      eax, 0x3fff
0000000142cc4cd9  663bc1               cmp      ax, cx
0000000142cc4cdc  0f8683000000         jbe      0x142cc4d65
0000000142cc4ce2  488b05d7be5d01       mov      rax, qword ptr [rip + 0x15dbed7]
0000000142cc4ce9  0fb7d1               movzx    edx, cx
0000000142cc4cec  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000142cc4cf0  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4cfa  483bc8               cmp      rcx, rax
0000000142cc4cfd  7466                 je       0x142cc4d65
0000000142cc4cff  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cc4d04  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4d0e  48bbb25f4dd4889b26b3 movabs   rbx, 0xb3269b88d44d5fb2
0000000142cc4d18  4803d9               add      rbx, rcx
0000000142cc4d1b  4833d8               xor      rbx, rax
0000000142cc4d1e  b801000000           mov      eax, 1
0000000142cc4d23  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4d29  85c0                 test     eax, eax
0000000142cc4d2b  7533                 jne      0x142cc4d60
0000000142cc4d2d  488b442478           mov      rax, qword ptr [rsp + 0x78]
0000000142cc4d32  488d542430           lea      rdx, [rsp + 0x30]
0000000142cc4d37  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cc4d3c  0f28c1               movaps   xmm0, xmm1
0000000142cc4d3f  8b442470             mov      eax, dword ptr [rsp + 0x70]
0000000142cc4d43  488bcb               mov      rcx, rbx
0000000142cc4d46  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc4d4a  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cc4d4f  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142cc4d53  e8d8e8ffff           call     0x142cc3630
0000000142cc4d58  33c0                 xor      eax, eax
0000000142cc4d5a  87835c010000         xchg     dword ptr [rbx + 0x15c], eax
0000000142cc4d60  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cc4d65  4883c448             add      rsp, 0x48
0000000142cc4d69  c3                   ret      
