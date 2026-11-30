; 0x14068ca90..0x14068cc34 linear .pdata disassembly
000000014068ca90  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068ca95  56                   push     rsi
000000014068ca96  57                   push     rdi
000000014068ca97  4156                 push     r14
000000014068ca99  4883ec20             sub      rsp, 0x20
000000014068ca9d  488bfa               mov      rdi, rdx
000000014068caa0  4c8bf1               mov      r14, rcx
000000014068caa3  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068caa6  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068caa9  85d2                 test     edx, edx
000000014068caab  0f8929010000         jns      0x14068cbda
000000014068cab1  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068cab5  4585c0               test     r8d, r8d
000000014068cab8  790a                 jns      0x14068cac4
000000014068caba  438d0400             lea      eax, [r8 + r8]
000000014068cabe  d1f8                 sar      eax, 1
000000014068cac0  3bf0                 cmp      esi, eax
000000014068cac2  7e30                 jle      0x14068caf4
000000014068cac4  8d1476               lea      edx, [rsi + rsi*2]
000000014068cac7  41b801000000         mov      r8d, 1
000000014068cacd  c1e204               shl      edx, 4
000000014068cad0  488d0d41523703       lea      rcx, [rip + 0x3375241]
000000014068cad7  e8b4695901           call     0x141c23490
000000014068cadc  4533c9               xor      r9d, r9d
000000014068cadf  4c8bd8               mov      r11, rax
000000014068cae2  4885c0               test     rax, rax
000000014068cae5  440f45ce             cmovne   r9d, esi
000000014068cae9  7405                 je       0x14068caf0
000000014068caeb  4533c0               xor      r8d, r8d
000000014068caee  eb15                 jmp      0x14068cb05
000000014068caf0  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068caf4  4d8b1e               mov      r11, qword ptr [r14]
000000014068caf7  478d0c00             lea      r9d, [r8 + r8]
000000014068cafb  41d1f9               sar      r9d, 1
000000014068cafe  4181e000000080       and      r8d, 0x80000000
000000014068cb05  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068cb09  488b37               mov      rsi, qword ptr [rdi]
000000014068cb0c  4c8d1440             lea      r10, [rax + rax*2]
000000014068cb10  49c1e204             shl      r10, 4
000000014068cb14  4d03d3               add      r10, r11
000000014068cb17  4d3bda               cmp      r11, r10
000000014068cb1a  0f8478000000         je       0x14068cb98
000000014068cb20  4c89642440           mov      qword ptr [rsp + 0x40], r12
000000014068cb25  498d5310             lea      rdx, [r11 + 0x10]
000000014068cb29  4c897c2448           mov      qword ptr [rsp + 0x48], r15
000000014068cb2e  4c8d25cbc18f02       lea      r12, [rip + 0x28fc1cb]
000000014068cb35  4c8d3db4c18f02       lea      r15, [rip + 0x28fc1b4]
000000014068cb3c  0f1f4000             nop      dword ptr [rax]
000000014068cb40  4c897af0             mov      qword ptr [rdx - 0x10], r15
000000014068cb44  488d5230             lea      rdx, [rdx + 0x30]
000000014068cb48  488bce               mov      rcx, rsi
000000014068cb4b  4883c630             add      rsi, 0x30
000000014068cb4f  8b4108               mov      eax, dword ptr [rcx + 8]
000000014068cb52  8942c8               mov      dword ptr [rdx - 0x38], eax
000000014068cb55  488b4110             mov      rax, qword ptr [rcx + 0x10]
000000014068cb59  488942d0             mov      qword ptr [rdx - 0x30], rax
000000014068cb5d  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068cb60  8942d8               mov      dword ptr [rdx - 0x28], eax
000000014068cb63  8b411c               mov      eax, dword ptr [rcx + 0x1c]
000000014068cb66  8942dc               mov      dword ptr [rdx - 0x24], eax
000000014068cb69  4c8962c0             mov      qword ptr [rdx - 0x40], r12
000000014068cb6d  8b4120               mov      eax, dword ptr [rcx + 0x20]
000000014068cb70  8942e0               mov      dword ptr [rdx - 0x20], eax
000000014068cb73  8b4124               mov      eax, dword ptr [rcx + 0x24]
000000014068cb76  8942e4               mov      dword ptr [rdx - 0x1c], eax
000000014068cb79  8b4128               mov      eax, dword ptr [rcx + 0x28]
000000014068cb7c  8942e8               mov      dword ptr [rdx - 0x18], eax
000000014068cb7f  8b412c               mov      eax, dword ptr [rcx + 0x2c]
000000014068cb82  8942ec               mov      dword ptr [rdx - 0x14], eax
000000014068cb85  488d42f0             lea      rax, [rdx - 0x10]
000000014068cb89  493bc2               cmp      rax, r10
000000014068cb8c  75b2                 jne      0x14068cb40
000000014068cb8e  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
000000014068cb93  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
000000014068cb98  4d891e               mov      qword ptr [r14], r11
000000014068cb9b  410fbaf11f           btr      r9d, 0x1f
000000014068cba0  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068cba3  450bc8               or       r9d, r8d
000000014068cba6  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068cbaa  41894608             mov      dword ptr [r14 + 8], eax
000000014068cbae  488b1f               mov      rbx, qword ptr [rdi]
000000014068cbb1  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068cbb5  488d3440             lea      rsi, [rax + rax*2]
000000014068cbb9  48c1e604             shl      rsi, 4
000000014068cbbd  4803f3               add      rsi, rbx
000000014068cbc0  483bde               cmp      rbx, rsi
000000014068cbc3  745a                 je       0x14068cc1f
000000014068cbc5  488b03               mov      rax, qword ptr [rbx]
000000014068cbc8  33d2                 xor      edx, edx
000000014068cbca  488bcb               mov      rcx, rbx
000000014068cbcd  ff10                 call     qword ptr [rax]
000000014068cbcf  4883c330             add      rbx, 0x30
000000014068cbd3  483bde               cmp      rbx, rsi
000000014068cbd6  75ed                 jne      0x14068cbc5
000000014068cbd8  eb45                 jmp      0x14068cc1f
000000014068cbda  85f6                 test     esi, esi
000000014068cbdc  7f0d                 jg       0x14068cbeb
000000014068cbde  418b460c             mov      eax, dword ptr [r14 + 0xc]
000000014068cbe2  8d0c12               lea      ecx, [rdx + rdx]
000000014068cbe5  03c0                 add      eax, eax
000000014068cbe7  3bc8                 cmp      ecx, eax
000000014068cbe9  7e3b                 jle      0x14068cc26
000000014068cbeb  8bc2                 mov      eax, edx
000000014068cbed  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068cbf1  2500000080           and      eax, 0x80000000
000000014068cbf6  33c2                 xor      eax, edx
000000014068cbf8  0fbaf21f             btr      edx, 0x1f
000000014068cbfc  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068cc00  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068cc03  41894608             mov      dword ptr [r14 + 8], eax
000000014068cc07  488b07               mov      rax, qword ptr [rdi]
000000014068cc0a  498906               mov      qword ptr [r14], rax
000000014068cc0d  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068cc11  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068cc18  48c70700000000       mov      qword ptr [rdi], 0
000000014068cc1f  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068cc26  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014068cc2b  4883c420             add      rsp, 0x20
000000014068cc2f  415e                 pop      r14
000000014068cc31  5f                   pop      rdi
000000014068cc32  5e                   pop      rsi
000000014068cc33  c3                   ret      
