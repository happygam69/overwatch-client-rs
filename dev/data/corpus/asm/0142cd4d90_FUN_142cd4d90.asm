; 0x142cd4d90..0x142cd4eee linear .pdata disassembly
0000000142cd4d90  4883ec28             sub      rsp, 0x28
0000000142cd4d94  488bc1               mov      rax, rcx
0000000142cd4d97  baff3f0000           mov      edx, 0x3fff
0000000142cd4d9c  48c1e830             shr      rax, 0x30
0000000142cd4da0  663bd0               cmp      dx, ax
0000000142cd4da3  0f8640010000         jbe      0x142cd4ee9
0000000142cd4da9  83f9ff               cmp      ecx, -1
0000000142cd4dac  0f8437010000         je       0x142cd4ee9
0000000142cd4db2  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cd4db7  488b1d02be5c01       mov      rbx, qword ptr [rip + 0x15cbe02]
0000000142cd4dbe  488b1cc3             mov      rbx, qword ptr [rbx + rax*8]
0000000142cd4dc2  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cd4dcc  482bd8               sub      rbx, rax
0000000142cd4dcf  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cd4dd9  4833d8               xor      rbx, rax
0000000142cd4ddc  0f8402010000         je       0x142cd4ee4
0000000142cd4de2  85c9                 test     ecx, ecx
0000000142cd4de4  0f88fa000000         js       0x142cd4ee4
0000000142cd4dea  3b8bac020000         cmp      ecx, dword ptr [rbx + 0x2ac]
0000000142cd4df0  0f8dee000000         jge      0x142cd4ee4
0000000142cd4df6  4863c1               movsxd   rax, ecx
0000000142cd4df9  488d1480             lea      rdx, [rax + rax*4]
0000000142cd4dfd  488b83a0020000       mov      rax, qword ptr [rbx + 0x2a0]
0000000142cd4e04  48c1e204             shl      rdx, 4
0000000142cd4e08  394c1020             cmp      dword ptr [rax + rdx + 0x20], ecx
0000000142cd4e0c  0f85d2000000         jne      0x142cd4ee4
0000000142cd4e12  48c1e920             shr      rcx, 0x20
0000000142cd4e16  663b4c1034           cmp      cx, word ptr [rax + rdx + 0x34]
0000000142cd4e1b  0f85c3000000         jne      0x142cd4ee4
0000000142cd4e21  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000142cd4e27  90                   nop      
0000000142cd4e28  85c0                 test     eax, eax
0000000142cd4e2a  0f85b4000000         jne      0x142cd4ee4
0000000142cd4e30  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cd4e35  488bbba0020000       mov      rdi, qword ptr [rbx + 0x2a0]
0000000142cd4e3c  4803fa               add      rdi, rdx
0000000142cd4e3f  388390010000         cmp      byte ptr [rbx + 0x190], al
0000000142cd4e45  7416                 je       0x142cd4e5d
0000000142cd4e47  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000142cd4e4e  488bd3               mov      rdx, rbx
0000000142cd4e51  e81aabfdff           call     0x142caf970
0000000142cd4e56  c6839001000000       mov      byte ptr [rbx + 0x190], 0
0000000142cd4e5d  8b4724               mov      eax, dword ptr [rdi + 0x24]
0000000142cd4e60  83f8ff               cmp      eax, -1
0000000142cd4e63  747a                 je       0x142cd4edf
0000000142cd4e65  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000142cd4e6a  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142cd4e6f  90                   nop      
0000000142cd4e70  4898                 cdqe     
0000000142cd4e72  488d2c40             lea      rbp, [rax + rax*2]
0000000142cd4e76  488b83b8020000       mov      rax, qword ptr [rbx + 0x2b8]
0000000142cd4e7d  48c1e506             shl      rbp, 6
0000000142cd4e81  8b4c2848             mov      ecx, dword ptr [rax + rbp + 0x48]
0000000142cd4e85  83f9ff               cmp      ecx, -1
0000000142cd4e88  743b                 je       0x142cd4ec5
0000000142cd4e8a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd4e90  4863f1               movsxd   rsi, ecx
0000000142cd4e93  4533c9               xor      r9d, r9d
0000000142cd4e96  488bc6               mov      rax, rsi
0000000142cd4e99  4533c0               xor      r8d, r8d
0000000142cd4e9c  48d1f8               sar      rax, 1
0000000142cd4e9f  488bd3               mov      rdx, rbx
0000000142cd4ea2  486bf858             imul     rdi, rax, 0x58
0000000142cd4ea6  4803bb48030000       add      rdi, qword ptr [rbx + 0x348]
0000000142cd4ead  488bcf               mov      rcx, rdi
0000000142cd4eb0  e8fb07ffff           call     0x142cc56b0
0000000142cd4eb5  83e601               and      esi, 1
0000000142cd4eb8  488d0476             lea      rax, [rsi + rsi*2]
0000000142cd4ebc  8b4c871c             mov      ecx, dword ptr [rdi + rax*4 + 0x1c]
0000000142cd4ec0  83f9ff               cmp      ecx, -1
0000000142cd4ec3  75cb                 jne      0x142cd4e90
0000000142cd4ec5  488b83b8020000       mov      rax, qword ptr [rbx + 0x2b8]
0000000142cd4ecc  8b442854             mov      eax, dword ptr [rax + rbp + 0x54]
0000000142cd4ed0  83f8ff               cmp      eax, -1
0000000142cd4ed3  759b                 jne      0x142cd4e70
0000000142cd4ed5  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cd4eda  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cd4edf  488b7c2420           mov      rdi, qword ptr [rsp + 0x20]
0000000142cd4ee4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd4ee9  4883c428             add      rsp, 0x28
0000000142cd4eed  c3                   ret      
