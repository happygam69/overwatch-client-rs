; 0x1424dad20..0x1424dae3d linear .pdata disassembly
00000001424dad20  4053                 push     rbx
00000001424dad22  4883ec60             sub      rsp, 0x60
00000001424dad26  488b0513b25e01       mov      rax, qword ptr [rip + 0x15eb213]
00000001424dad2d  4833c4               xor      rax, rsp
00000001424dad30  4889442450           mov      qword ptr [rsp + 0x50], rax
00000001424dad35  803a00               cmp      byte ptr [rdx], 0
00000001424dad38  488bd9               mov      rbx, rcx
00000001424dad3b  7418                 je       0x1424dad55
00000001424dad3d  e8fe000000           call     0x1424dae40
00000001424dad42  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
00000001424dad47  4833cc               xor      rcx, rsp
00000001424dad4a  e8f18f1e00           call     0x1426c3d40
00000001424dad4f  4883c460             add      rsp, 0x60
00000001424dad53  5b                   pop      rbx
00000001424dad54  c3                   ret      
00000001424dad55  448b4148             mov      r8d, dword ptr [rcx + 0x48]
00000001424dad59  4c8d4958             lea      r9, [rcx + 0x58]
00000001424dad5d  488b5150             mov      rdx, qword ptr [rcx + 0x50]
00000001424dad61  4883c108             add      rcx, 8
00000001424dad65  4889bc2488000000     mov      qword ptr [rsp + 0x88], rdi
00000001424dad6d  e81eefffff           call     0x1424d9c90
00000001424dad72  88442420             mov      byte ptr [rsp + 0x20], al
00000001424dad76  84c0                 test     al, al
00000001424dad78  7425                 je       0x1424dad9f
00000001424dad7a  4c8d4308             lea      r8, [rbx + 8]
00000001424dad7e  ba21000000           mov      edx, 0x21
00000001424dad83  488d4c2428           lea      rcx, [rsp + 0x28]
00000001424dad88  e82343fbff           call     0x14248f0b0
00000001424dad8d  488d542420           lea      rdx, [rsp + 0x20]
00000001424dad92  488bcb               mov      rcx, rbx
00000001424dad95  e8a6000000           call     0x1424dae40
00000001424dad9a  e983000000           jmp      0x1424dae22
00000001424dad9f  488b7b28             mov      rdi, qword ptr [rbx + 0x28]
00000001424dada3  33c0                 xor      eax, eax
00000001424dada5  4889b42480000000     mov      qword ptr [rsp + 0x80], rsi
00000001424dadad  488b7330             mov      rsi, qword ptr [rbx + 0x30]
00000001424dadb1  c644242100           mov      byte ptr [rsp + 0x21], 0
00000001424dadb6  48894320             mov      qword ptr [rbx + 0x20], rax
00000001424dadba  48894328             mov      qword ptr [rbx + 0x28], rax
00000001424dadbe  48894330             mov      qword ptr [rbx + 0x30], rax
00000001424dadc2  384338               cmp      byte ptr [rbx + 0x38], al
00000001424dadc5  7424                 je       0x1424dadeb
00000001424dadc7  488b4b50             mov      rcx, qword ptr [rbx + 0x50]
00000001424dadcb  48898b88000000       mov      qword ptr [rbx + 0x88], rcx
00000001424dadd2  0fb6435f             movzx    eax, byte ptr [rbx + 0x5f]
00000001424dadd6  038380000000         add      eax, dword ptr [rbx + 0x80]
00000001424daddc  03437c               add      eax, dword ptr [rbx + 0x7c]
00000001424daddf  4803c1               add      rax, rcx
00000001424dade2  48898398000000       mov      qword ptr [rbx + 0x98], rax
00000001424dade9  eb1e                 jmp      0x1424dae09
00000001424dadeb  488d4b40             lea      rcx, [rbx + 0x40]
00000001424dadef  488903               mov      qword ptr [rbx], rax
00000001424dadf2  e8796e0400           call     0x142521c70
00000001424dadf7  8b5378               mov      edx, dword ptr [rbx + 0x78]
00000001424dadfa  0faf536c             imul     edx, dword ptr [rbx + 0x6c]
00000001424dadfe  48035350             add      rdx, qword ptr [rbx + 0x50]
00000001424dae02  48899388000000       mov      qword ptr [rbx + 0x88], rdx
00000001424dae09  488d542421           lea      rdx, [rsp + 0x21]
00000001424dae0e  c6839000000001       mov      byte ptr [rbx + 0x90], 1
00000001424dae15  488bce               mov      rcx, rsi
00000001424dae18  ffd7                 call     rdi
00000001424dae1a  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
00000001424dae22  488bbc2488000000     mov      rdi, qword ptr [rsp + 0x88]
00000001424dae2a  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
00000001424dae2f  4833cc               xor      rcx, rsp
00000001424dae32  e8098f1e00           call     0x1426c3d40
00000001424dae37  4883c460             add      rsp, 0x60
00000001424dae3b  5b                   pop      rbx
00000001424dae3c  c3                   ret      
