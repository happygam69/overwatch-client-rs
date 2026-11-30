; 0x14068cc40..0x14068cddf linear .pdata disassembly
000000014068cc40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014068cc45  56                   push     rsi
000000014068cc46  57                   push     rdi
000000014068cc47  4156                 push     r14
000000014068cc49  4883ec20             sub      rsp, 0x20
000000014068cc4d  488bfa               mov      rdi, rdx
000000014068cc50  4c8bf1               mov      r14, rcx
000000014068cc53  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068cc56  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068cc59  85d2                 test     edx, edx
000000014068cc5b  0f8924010000         jns      0x14068cd85
000000014068cc61  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068cc65  4585c0               test     r8d, r8d
000000014068cc68  790a                 jns      0x14068cc74
000000014068cc6a  438d0400             lea      eax, [r8 + r8]
000000014068cc6e  d1f8                 sar      eax, 1
000000014068cc70  3bf0                 cmp      esi, eax
000000014068cc72  7e30                 jle      0x14068cca4
000000014068cc74  8d1476               lea      edx, [rsi + rsi*2]
000000014068cc77  41b801000000         mov      r8d, 1
000000014068cc7d  c1e204               shl      edx, 4
000000014068cc80  488d0d91503703       lea      rcx, [rip + 0x3375091]
000000014068cc87  e804685901           call     0x141c23490
000000014068cc8c  4533c9               xor      r9d, r9d
000000014068cc8f  4c8bd8               mov      r11, rax
000000014068cc92  4885c0               test     rax, rax
000000014068cc95  440f45ce             cmovne   r9d, esi
000000014068cc99  7405                 je       0x14068cca0
000000014068cc9b  4533c0               xor      r8d, r8d
000000014068cc9e  eb15                 jmp      0x14068ccb5
000000014068cca0  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068cca4  4d8b1e               mov      r11, qword ptr [r14]
000000014068cca7  478d0c00             lea      r9d, [r8 + r8]
000000014068ccab  41d1f9               sar      r9d, 1
000000014068ccae  4181e000000080       and      r8d, 0x80000000
000000014068ccb5  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068ccb9  488b37               mov      rsi, qword ptr [rdi]
000000014068ccbc  4c8d1440             lea      r10, [rax + rax*2]
000000014068ccc0  49c1e204             shl      r10, 4
000000014068ccc4  4d03d3               add      r10, r11
000000014068ccc7  4d3bda               cmp      r11, r10
000000014068ccca  7477                 je       0x14068cd43
000000014068cccc  4c89642440           mov      qword ptr [rsp + 0x40], r12
000000014068ccd1  498d5310             lea      rdx, [r11 + 0x10]
000000014068ccd5  4c897c2448           mov      qword ptr [rsp + 0x48], r15
000000014068ccda  4c8d251fc08f02       lea      r12, [rip + 0x28fc01f]
000000014068cce1  4c8d3d08c08f02       lea      r15, [rip + 0x28fc008]
000000014068cce8  0f1f840000000000     nop      dword ptr [rax + rax]
000000014068ccf0  4c897af0             mov      qword ptr [rdx - 0x10], r15
000000014068ccf4  488d5230             lea      rdx, [rdx + 0x30]
000000014068ccf8  488bce               mov      rcx, rsi
000000014068ccfb  4883c630             add      rsi, 0x30
000000014068ccff  8b4108               mov      eax, dword ptr [rcx + 8]
000000014068cd02  8942c8               mov      dword ptr [rdx - 0x38], eax
000000014068cd05  488b4110             mov      rax, qword ptr [rcx + 0x10]
000000014068cd09  488942d0             mov      qword ptr [rdx - 0x30], rax
000000014068cd0d  8b4118               mov      eax, dword ptr [rcx + 0x18]
000000014068cd10  8942d8               mov      dword ptr [rdx - 0x28], eax
000000014068cd13  8b411c               mov      eax, dword ptr [rcx + 0x1c]
000000014068cd16  8942dc               mov      dword ptr [rdx - 0x24], eax
000000014068cd19  4c8962c0             mov      qword ptr [rdx - 0x40], r12
000000014068cd1d  8b4120               mov      eax, dword ptr [rcx + 0x20]
000000014068cd20  8942e0               mov      dword ptr [rdx - 0x20], eax
000000014068cd23  8b4124               mov      eax, dword ptr [rcx + 0x24]
000000014068cd26  8942e4               mov      dword ptr [rdx - 0x1c], eax
000000014068cd29  0fb64128             movzx    eax, byte ptr [rcx + 0x28]
000000014068cd2d  8842e8               mov      byte ptr [rdx - 0x18], al
000000014068cd30  488d42f0             lea      rax, [rdx - 0x10]
000000014068cd34  493bc2               cmp      rax, r10
000000014068cd37  75b7                 jne      0x14068ccf0
000000014068cd39  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
000000014068cd3e  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
000000014068cd43  4d891e               mov      qword ptr [r14], r11
000000014068cd46  410fbaf11f           btr      r9d, 0x1f
000000014068cd4b  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068cd4e  450bc8               or       r9d, r8d
000000014068cd51  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068cd55  41894608             mov      dword ptr [r14 + 8], eax
000000014068cd59  488b1f               mov      rbx, qword ptr [rdi]
000000014068cd5c  48634708             movsxd   rax, dword ptr [rdi + 8]
000000014068cd60  488d3440             lea      rsi, [rax + rax*2]
000000014068cd64  48c1e604             shl      rsi, 4
000000014068cd68  4803f3               add      rsi, rbx
000000014068cd6b  483bde               cmp      rbx, rsi
000000014068cd6e  745a                 je       0x14068cdca
000000014068cd70  488b03               mov      rax, qword ptr [rbx]
000000014068cd73  33d2                 xor      edx, edx
000000014068cd75  488bcb               mov      rcx, rbx
000000014068cd78  ff10                 call     qword ptr [rax]
000000014068cd7a  4883c330             add      rbx, 0x30
000000014068cd7e  483bde               cmp      rbx, rsi
000000014068cd81  75ed                 jne      0x14068cd70
000000014068cd83  eb45                 jmp      0x14068cdca
000000014068cd85  85f6                 test     esi, esi
000000014068cd87  7f0d                 jg       0x14068cd96
000000014068cd89  418b460c             mov      eax, dword ptr [r14 + 0xc]
000000014068cd8d  8d0c12               lea      ecx, [rdx + rdx]
000000014068cd90  03c0                 add      eax, eax
000000014068cd92  3bc8                 cmp      ecx, eax
000000014068cd94  7e3b                 jle      0x14068cdd1
000000014068cd96  8bc2                 mov      eax, edx
000000014068cd98  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068cd9c  2500000080           and      eax, 0x80000000
000000014068cda1  33c2                 xor      eax, edx
000000014068cda3  0fbaf21f             btr      edx, 0x1f
000000014068cda7  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068cdab  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068cdae  41894608             mov      dword ptr [r14 + 8], eax
000000014068cdb2  488b07               mov      rax, qword ptr [rdi]
000000014068cdb5  498906               mov      qword ptr [r14], rax
000000014068cdb8  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068cdbc  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068cdc3  48c70700000000       mov      qword ptr [rdi], 0
000000014068cdca  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068cdd1  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014068cdd6  4883c420             add      rsp, 0x20
000000014068cdda  415e                 pop      r14
000000014068cddc  5f                   pop      rdi
000000014068cddd  5e                   pop      rsi
000000014068cdde  c3                   ret      
