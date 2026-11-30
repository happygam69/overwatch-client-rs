; 0x1424daef0..0x1424db016 linear .pdata disassembly
00000001424daef0  4053                 push     rbx
00000001424daef2  4883ec60             sub      rsp, 0x60
00000001424daef6  488b0543b05e01       mov      rax, qword ptr [rip + 0x15eb043]
00000001424daefd  4833c4               xor      rax, rsp
00000001424daf00  4889442450           mov      qword ptr [rsp + 0x50], rax
00000001424daf05  803a00               cmp      byte ptr [rdx], 0
00000001424daf08  488bd9               mov      rbx, rcx
00000001424daf0b  7418                 je       0x1424daf25
00000001424daf0d  e82effffff           call     0x1424dae40
00000001424daf12  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
00000001424daf17  4833cc               xor      rcx, rsp
00000001424daf1a  e8218e1e00           call     0x1426c3d40
00000001424daf1f  4883c460             add      rsp, 0x60
00000001424daf23  5b                   pop      rbx
00000001424daf24  c3                   ret      
00000001424daf25  440fb6415f           movzx    r8d, byte ptr [rcx + 0x5f]
00000001424daf2a  4c8d4958             lea      r9, [rcx + 0x58]
00000001424daf2e  45034128             add      r8d, dword ptr [r9 + 0x28]
00000001424daf32  488b5150             mov      rdx, qword ptr [rcx + 0x50]
00000001424daf36  4883c108             add      rcx, 8
00000001424daf3a  45034124             add      r8d, dword ptr [r9 + 0x24]
00000001424daf3e  4889bc2488000000     mov      qword ptr [rsp + 0x88], rdi
00000001424daf46  e855f1ffff           call     0x1424da0a0
00000001424daf4b  88442420             mov      byte ptr [rsp + 0x20], al
00000001424daf4f  84c0                 test     al, al
00000001424daf51  7425                 je       0x1424daf78
00000001424daf53  4c8d4308             lea      r8, [rbx + 8]
00000001424daf57  ba21000000           mov      edx, 0x21
00000001424daf5c  488d4c2428           lea      rcx, [rsp + 0x28]
00000001424daf61  e84a41fbff           call     0x14248f0b0
00000001424daf66  488d542420           lea      rdx, [rsp + 0x20]
00000001424daf6b  488bcb               mov      rcx, rbx
00000001424daf6e  e8cdfeffff           call     0x1424dae40
00000001424daf73  e983000000           jmp      0x1424daffb
00000001424daf78  488b7b28             mov      rdi, qword ptr [rbx + 0x28]
00000001424daf7c  33c0                 xor      eax, eax
00000001424daf7e  4889b42480000000     mov      qword ptr [rsp + 0x80], rsi
00000001424daf86  488b7330             mov      rsi, qword ptr [rbx + 0x30]
00000001424daf8a  c644242100           mov      byte ptr [rsp + 0x21], 0
00000001424daf8f  48894320             mov      qword ptr [rbx + 0x20], rax
00000001424daf93  48894328             mov      qword ptr [rbx + 0x28], rax
00000001424daf97  48894330             mov      qword ptr [rbx + 0x30], rax
00000001424daf9b  384338               cmp      byte ptr [rbx + 0x38], al
00000001424daf9e  7424                 je       0x1424dafc4
00000001424dafa0  488b4b50             mov      rcx, qword ptr [rbx + 0x50]
00000001424dafa4  48898b88000000       mov      qword ptr [rbx + 0x88], rcx
00000001424dafab  0fb6435f             movzx    eax, byte ptr [rbx + 0x5f]
00000001424dafaf  038380000000         add      eax, dword ptr [rbx + 0x80]
00000001424dafb5  03437c               add      eax, dword ptr [rbx + 0x7c]
00000001424dafb8  4803c1               add      rax, rcx
00000001424dafbb  48898398000000       mov      qword ptr [rbx + 0x98], rax
00000001424dafc2  eb1e                 jmp      0x1424dafe2
00000001424dafc4  488d4b40             lea      rcx, [rbx + 0x40]
00000001424dafc8  488903               mov      qword ptr [rbx], rax
00000001424dafcb  e8a06c0400           call     0x142521c70
00000001424dafd0  8b5378               mov      edx, dword ptr [rbx + 0x78]
00000001424dafd3  0faf536c             imul     edx, dword ptr [rbx + 0x6c]
00000001424dafd7  48035350             add      rdx, qword ptr [rbx + 0x50]
00000001424dafdb  48899388000000       mov      qword ptr [rbx + 0x88], rdx
00000001424dafe2  488d542421           lea      rdx, [rsp + 0x21]
00000001424dafe7  c6839000000001       mov      byte ptr [rbx + 0x90], 1
00000001424dafee  488bce               mov      rcx, rsi
00000001424daff1  ffd7                 call     rdi
00000001424daff3  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
00000001424daffb  488bbc2488000000     mov      rdi, qword ptr [rsp + 0x88]
00000001424db003  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
00000001424db008  4833cc               xor      rcx, rsp
00000001424db00b  e8308d1e00           call     0x1426c3d40
00000001424db010  4883c460             add      rsp, 0x60
00000001424db014  5b                   pop      rbx
00000001424db015  c3                   ret      
