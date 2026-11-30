; 0x142cefd70..0x142cefe21 linear .pdata disassembly
0000000142cefd70  4053                 push     rbx
0000000142cefd72  56                   push     rsi
0000000142cefd73  57                   push     rdi
0000000142cefd74  4883ec50             sub      rsp, 0x50
0000000142cefd78  488b05c161dd00       mov      rax, qword ptr [rip + 0xdd61c1]
0000000142cefd7f  4833c4               xor      rax, rsp
0000000142cefd82  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cefd87  488b5950             mov      rbx, qword ptr [rcx + 0x50]
0000000142cefd8b  33ff                 xor      edi, edi
0000000142cefd8d  488bf2               mov      rsi, rdx
0000000142cefd90  4885db               test     rbx, rbx
0000000142cefd93  7474                 je       0x142cefe09
0000000142cefd95  4889ac2480000000     mov      qword ptr [rsp + 0x80], rbp
0000000142cefd9d  bd08000000           mov      ebp, 8
0000000142cefda2  488b4348             mov      rax, qword ptr [rbx + 0x48]
0000000142cefda6  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cefdab  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cefdae  488d542420           lea      rdx, [rsp + 0x20]
0000000142cefdb3  f20f104e10           movsd    xmm1, qword ptr [rsi + 0x10]
0000000142cefdb8  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142cefdbc  48894c2428           mov      qword ptr [rsp + 0x28], rcx
0000000142cefdc1  488b4348             mov      rax, qword ptr [rbx + 0x48]
0000000142cefdc5  488b08               mov      rcx, qword ptr [rax]
0000000142cefdc8  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cefdcd  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142cefdd2  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000142cefdd7  f20f114c2440         movsd    qword ptr [rsp + 0x40], xmm1
0000000142cefddd  e87ecdffff           call     0x142cecb60
0000000142cefde2  83f801               cmp      eax, 1
0000000142cefde5  488bcb               mov      rcx, rbx
0000000142cefde8  480f45cf             cmovne   rcx, rdi
0000000142cefdec  488bf9               mov      rdi, rcx
0000000142cefdef  b910000000           mov      ecx, 0x10
0000000142cefdf4  480f45cd             cmovne   rcx, rbp
0000000142cefdf8  488b1c19             mov      rbx, qword ptr [rcx + rbx]
0000000142cefdfc  4885db               test     rbx, rbx
0000000142cefdff  75a1                 jne      0x142cefda2
0000000142cefe01  488bac2480000000     mov      rbp, qword ptr [rsp + 0x80]
0000000142cefe09  488bc7               mov      rax, rdi
0000000142cefe0c  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cefe11  4833cc               xor      rcx, rsp
0000000142cefe14  e8273f9dff           call     0x1426c3d40
0000000142cefe19  4883c450             add      rsp, 0x50
0000000142cefe1d  5f                   pop      rdi
0000000142cefe1e  5e                   pop      rsi
0000000142cefe1f  5b                   pop      rbx
0000000142cefe20  c3                   ret      
