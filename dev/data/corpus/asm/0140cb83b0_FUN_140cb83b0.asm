; 0x140cb83b0..0x140cb84d8 linear .pdata disassembly
0000000140cb83b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb83b5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cb83ba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cb83bf  57                   push     rdi
0000000140cb83c0  4883ec30             sub      rsp, 0x30
0000000140cb83c4  448b12               mov      r10d, dword ptr [rdx]
0000000140cb83c7  498bf9               mov      rdi, r9
0000000140cb83ca  443b1517fd4c03       cmp      r10d, dword ptr [rip + 0x34cfd17]
0000000140cb83d1  418bf0               mov      esi, r8d
0000000140cb83d4  488bda               mov      rbx, rdx
0000000140cb83d7  488be9               mov      rbp, rcx
0000000140cb83da  0f84e1000000         je       0x140cb84c1
0000000140cb83e0  418bc2               mov      eax, r10d
0000000140cb83e3  25ffffff1f           and      eax, 0x1fffffff
0000000140cb83e8  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cb83ed  0f84ce000000         je       0x140cb84c1
0000000140cb83f3  488b542460           mov      rdx, qword ptr [rsp + 0x60]
0000000140cb83f8  4885d2               test     rdx, rdx
0000000140cb83fb  740d                 je       0x140cb840a
0000000140cb83fd  443b9238010000       cmp      r10d, dword ptr [rdx + 0x138]
0000000140cb8404  0f84a4000000         je       0x140cb84ae
0000000140cb840a  410fb65108           movzx    edx, byte ptr [r9 + 8]
0000000140cb840f  4d8d410c             lea      r8, [r9 + 0xc]
0000000140cb8413  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb8418  e873f18aff           call     0x140567590
0000000140cb841d  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000140cb8421  48b872c09b0b3501cc73 movabs   rax, 0x73cc01350b9bc072
0000000140cb842b  448b03               mov      r8d, dword ptr [rbx]
0000000140cb842e  4833c8               xor      rcx, rax
0000000140cb8431  48b8d35b4c36bd4d4e70 movabs   rax, 0x704e4dbd364c5bd3
0000000140cb843b  48ba0c6c111d537a3118 movabs   rdx, 0x18317a531d116c0c
0000000140cb8445  4803c8               add      rcx, rax
0000000140cb8448  4533c9               xor      r9d, r9d
0000000140cb844b  418bc0               mov      eax, r8d
0000000140cb844e  48c1c926             ror      rcx, 0x26
0000000140cb8452  25ff0f0000           and      eax, 0xfff
0000000140cb8457  48c1e004             shl      rax, 4
0000000140cb845b  4803c2               add      rax, rdx
0000000140cb845e  8b540808             mov      edx, dword ptr [rax + rcx + 8]
0000000140cb8462  85d2                 test     edx, edx
0000000140cb8464  7420                 je       0x140cb8486
0000000140cb8466  488b0408             mov      rax, qword ptr [rax + rcx]
0000000140cb846a  ffca                 dec      edx
0000000140cb846c  48c1e204             shl      rdx, 4
0000000140cb8470  4803d0               add      rdx, rax
0000000140cb8473  483bc2               cmp      rax, rdx
0000000140cb8476  770e                 ja       0x140cb8486
0000000140cb8478  443900               cmp      dword ptr [rax], r8d
0000000140cb847b  743e                 je       0x140cb84bb
0000000140cb847d  4883c010             add      rax, 0x10
0000000140cb8481  483bc2               cmp      rax, rdx
0000000140cb8484  76f2                 jbe      0x140cb8478
0000000140cb8486  498bd1               mov      rdx, r9
0000000140cb8489  44384c2420           cmp      byte ptr [rsp + 0x20], r9b
0000000140cb848e  7419                 je       0x140cb84a9
0000000140cb8490  488b4c2428           mov      rcx, qword ptr [rsp + 0x28]
0000000140cb8495  8b01                 mov      eax, dword ptr [rcx]
0000000140cb8497  90                   nop      
0000000140cb8498  0500f0ffff           add      eax, 0xfffff000
0000000140cb849d  a900f0ffff           test     eax, 0xfffff000
0000000140cb84a2  440f45c8             cmovne   r9d, eax
0000000140cb84a6  448709               xchg     dword ptr [rcx], r9d
0000000140cb84a9  4885d2               test     rdx, rdx
0000000140cb84ac  7413                 je       0x140cb84c1
0000000140cb84ae  448bc6               mov      r8d, esi
0000000140cb84b1  488bcd               mov      rcx, rbp
0000000140cb84b4  e85799fbff           call     0x140c71e10
0000000140cb84b9  eb08                 jmp      0x140cb84c3
0000000140cb84bb  488b5008             mov      rdx, qword ptr [rax + 8]
0000000140cb84bf  ebc8                 jmp      0x140cb8489
0000000140cb84c1  32c0                 xor      al, al
0000000140cb84c3  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cb84c8  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140cb84cd  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cb84d2  4883c430             add      rsp, 0x30
0000000140cb84d6  5f                   pop      rdi
0000000140cb84d7  c3                   ret      
