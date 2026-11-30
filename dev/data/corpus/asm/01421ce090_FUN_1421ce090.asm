; 0x1421ce090..0x1421ce143 linear .pdata disassembly
00000001421ce090  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001421ce095  57                   push     rdi
00000001421ce096  4883ec30             sub      rsp, 0x30
00000001421ce09a  488bd9               mov      rbx, rcx
00000001421ce09d  488bfa               mov      rdi, rdx
00000001421ce0a0  488b4920             mov      rcx, qword ptr [rcx + 0x20]
00000001421ce0a4  4885c9               test     rcx, rcx
00000001421ce0a7  7405                 je       0x1421ce0ae
00000001421ce0a9  e8e2ffffff           call     0x1421ce090
00000001421ce0ae  48895c2420           mov      qword ptr [rsp + 0x20], rbx
00000001421ce0b3  c644242c00           mov      byte ptr [rsp + 0x2c], 0
00000001421ce0b8  83bb9800000000       cmp      dword ptr [rbx + 0x98], 0
00000001421ce0bf  7677                 jbe      0x1421ce138
00000001421ce0c1  488b4328             mov      rax, qword ptr [rbx + 0x28]
00000001421ce0c5  c744242801000000     mov      dword ptr [rsp + 0x28], 1
00000001421ce0cd  4885c0               test     rax, rax
00000001421ce0d0  7466                 je       0x1421ce138
00000001421ce0d2  33db                 xor      ebx, ebx
00000001421ce0d4  0f1f4000             nop      dword ptr [rax]
00000001421ce0d8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001421ce0e0  8b5008               mov      edx, dword ptr [rax + 8]
00000001421ce0e3  488b4810             mov      rcx, qword ptr [rax + 0x10]
00000001421ce0e7  4803d7               add      rdx, rdi
00000001421ce0ea  488b01               mov      rax, qword ptr [rcx]
00000001421ce0ed  ff5050               call     qword ptr [rax + 0x50]
00000001421ce0f0  488b542420           mov      rdx, qword ptr [rsp + 0x20]
00000001421ce0f5  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
00000001421ce0f9  3b8a98000000         cmp      ecx, dword ptr [rdx + 0x98]
00000001421ce0ff  7310                 jae      0x1421ce111
00000001421ce101  486bc138             imul     rax, rcx, 0x38
00000001421ce105  48034228             add      rax, qword ptr [rdx + 0x28]
00000001421ce109  ffc1                 inc      ecx
00000001421ce10b  894c2428             mov      dword ptr [rsp + 0x28], ecx
00000001421ce10f  eb22                 jmp      0x1421ce133
00000001421ce111  385c242c             cmp      byte ptr [rsp + 0x2c], bl
00000001421ce115  7421                 je       0x1421ce138
00000001421ce117  488b4220             mov      rax, qword ptr [rdx + 0x20]
00000001421ce11b  4885c0               test     rax, rax
00000001421ce11e  7418                 je       0x1421ce138
00000001421ce120  488d4c2420           lea      rcx, [rsp + 0x20]
00000001421ce125  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001421ce12a  895c2428             mov      dword ptr [rsp + 0x28], ebx
00000001421ce12e  e84d000000           call     0x1421ce180
00000001421ce133  4885c0               test     rax, rax
00000001421ce136  75a8                 jne      0x1421ce0e0
00000001421ce138  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001421ce13d  4883c430             add      rsp, 0x30
00000001421ce141  5f                   pop      rdi
00000001421ce142  c3                   ret      
