; 0x1421cdfd0..0x1421ce083 linear .pdata disassembly
00000001421cdfd0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001421cdfd5  57                   push     rdi
00000001421cdfd6  4883ec30             sub      rsp, 0x30
00000001421cdfda  488bd9               mov      rbx, rcx
00000001421cdfdd  488bfa               mov      rdi, rdx
00000001421cdfe0  488b4920             mov      rcx, qword ptr [rcx + 0x20]
00000001421cdfe4  4885c9               test     rcx, rcx
00000001421cdfe7  7405                 je       0x1421cdfee
00000001421cdfe9  e8e2ffffff           call     0x1421cdfd0
00000001421cdfee  48895c2420           mov      qword ptr [rsp + 0x20], rbx
00000001421cdff3  c644242c00           mov      byte ptr [rsp + 0x2c], 0
00000001421cdff8  83bb9800000000       cmp      dword ptr [rbx + 0x98], 0
00000001421cdfff  7677                 jbe      0x1421ce078
00000001421ce001  488b4328             mov      rax, qword ptr [rbx + 0x28]
00000001421ce005  c744242801000000     mov      dword ptr [rsp + 0x28], 1
00000001421ce00d  4885c0               test     rax, rax
00000001421ce010  7466                 je       0x1421ce078
00000001421ce012  33db                 xor      ebx, ebx
00000001421ce014  0f1f4000             nop      dword ptr [rax]
00000001421ce018  0f1f840000000000     nop      dword ptr [rax + rax]
00000001421ce020  8b5008               mov      edx, dword ptr [rax + 8]
00000001421ce023  488b4810             mov      rcx, qword ptr [rax + 0x10]
00000001421ce027  4803d7               add      rdx, rdi
00000001421ce02a  488b01               mov      rax, qword ptr [rcx]
00000001421ce02d  ff5048               call     qword ptr [rax + 0x48]
00000001421ce030  488b542420           mov      rdx, qword ptr [rsp + 0x20]
00000001421ce035  8b4c2428             mov      ecx, dword ptr [rsp + 0x28]
00000001421ce039  3b8a98000000         cmp      ecx, dword ptr [rdx + 0x98]
00000001421ce03f  7310                 jae      0x1421ce051
00000001421ce041  486bc138             imul     rax, rcx, 0x38
00000001421ce045  48034228             add      rax, qword ptr [rdx + 0x28]
00000001421ce049  ffc1                 inc      ecx
00000001421ce04b  894c2428             mov      dword ptr [rsp + 0x28], ecx
00000001421ce04f  eb22                 jmp      0x1421ce073
00000001421ce051  385c242c             cmp      byte ptr [rsp + 0x2c], bl
00000001421ce055  7421                 je       0x1421ce078
00000001421ce057  488b4220             mov      rax, qword ptr [rdx + 0x20]
00000001421ce05b  4885c0               test     rax, rax
00000001421ce05e  7418                 je       0x1421ce078
00000001421ce060  488d4c2420           lea      rcx, [rsp + 0x20]
00000001421ce065  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001421ce06a  895c2428             mov      dword ptr [rsp + 0x28], ebx
00000001421ce06e  e80d010000           call     0x1421ce180
00000001421ce073  4885c0               test     rax, rax
00000001421ce076  75a8                 jne      0x1421ce020
00000001421ce078  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001421ce07d  4883c430             add      rsp, 0x30
00000001421ce081  5f                   pop      rdi
00000001421ce082  c3                   ret      
