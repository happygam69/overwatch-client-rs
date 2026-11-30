; 0x1424e90f0..0x1424e916b linear .pdata disassembly
00000001424e90f0  4053                 push     rbx
00000001424e90f2  4883ec40             sub      rsp, 0x40
00000001424e90f6  488d0513a4f800       lea      rax, [rip + 0xf8a413]
00000001424e90fd  488bd9               mov      rbx, rcx
00000001424e9100  488901               mov      qword ptr [rcx], rax
00000001424e9103  488d054ea4f800       lea      rax, [rip + 0xf8a44e]
00000001424e910a  48894158             mov      qword ptr [rcx + 0x58], rax
00000001424e910e  488b91f8000000       mov      rdx, qword ptr [rcx + 0xf8]
00000001424e9115  4885d2               test     rdx, rdx
00000001424e9118  740d                 je       0x1424e9127
00000001424e911a  488b89f0000000       mov      rcx, qword ptr [rcx + 0xf0]
00000001424e9121  488b01               mov      rax, qword ptr [rcx]
00000001424e9124  ff5030               call     qword ptr [rax + 0x30]
00000001424e9127  488d8bb8000000       lea      rcx, [rbx + 0xb8]
00000001424e912e  e83d8b0300           call     0x142521c70
00000001424e9133  33c9                 xor      ecx, ecx
00000001424e9135  488d051c75f800       lea      rax, [rip + 0xf8751c]
00000001424e913c  894c2430             mov      dword ptr [rsp + 0x30], ecx
00000001424e9140  4533c9               xor      r9d, r9d
00000001424e9143  48894c2428           mov      qword ptr [rsp + 0x28], rcx
00000001424e9148  4533c0               xor      r8d, r8d
00000001424e914b  488903               mov      qword ptr [rbx], rax
00000001424e914e  488bd3               mov      rdx, rbx
00000001424e9151  488b05706c5c01       mov      rax, qword ptr [rip + 0x15c6c70]
00000001424e9158  884c2420             mov      byte ptr [rsp + 0x20], cl
00000001424e915c  488b0d6d6c5c01       mov      rcx, qword ptr [rip + 0x15c6c6d]
00000001424e9163  ffd0                 call     rax
00000001424e9165  4883c440             add      rsp, 0x40
00000001424e9169  5b                   pop      rbx
00000001424e916a  c3                   ret      
