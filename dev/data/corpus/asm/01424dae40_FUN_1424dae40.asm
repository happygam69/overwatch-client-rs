; 0x1424dae40..0x1424daef0 linear .pdata disassembly
00000001424dae40  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424dae45  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424dae4a  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424dae4f  57                   push     rdi
00000001424dae50  4883ec20             sub      rsp, 0x20
00000001424dae54  488b7128             mov      rsi, qword ptr [rcx + 0x28]
00000001424dae58  33c0                 xor      eax, eax
00000001424dae5a  488b6930             mov      rbp, qword ptr [rcx + 0x30]
00000001424dae5e  488bfa               mov      rdi, rdx
00000001424dae61  48894120             mov      qword ptr [rcx + 0x20], rax
00000001424dae65  488bd9               mov      rbx, rcx
00000001424dae68  48894128             mov      qword ptr [rcx + 0x28], rax
00000001424dae6c  48894130             mov      qword ptr [rcx + 0x30], rax
00000001424dae70  3802                 cmp      byte ptr [rdx], al
00000001424dae72  7557                 jne      0x1424daecb
00000001424dae74  384138               cmp      byte ptr [rcx + 0x38], al
00000001424dae77  742b                 je       0x1424daea4
00000001424dae79  488b4950             mov      rcx, qword ptr [rcx + 0x50]
00000001424dae7d  48898b88000000       mov      qword ptr [rbx + 0x88], rcx
00000001424dae84  0fb6435f             movzx    eax, byte ptr [rbx + 0x5f]
00000001424dae88  038380000000         add      eax, dword ptr [rbx + 0x80]
00000001424dae8e  03437c               add      eax, dword ptr [rbx + 0x7c]
00000001424dae91  4803c1               add      rax, rcx
00000001424dae94  c6839000000001       mov      byte ptr [rbx + 0x90], 1
00000001424dae9b  48898398000000       mov      qword ptr [rbx + 0x98], rax
00000001424daea2  eb2c                 jmp      0x1424daed0
00000001424daea4  488901               mov      qword ptr [rcx], rax
00000001424daea7  4883c140             add      rcx, 0x40
00000001424daeab  e8c06d0400           call     0x142521c70
00000001424daeb0  8b4b78               mov      ecx, dword ptr [rbx + 0x78]
00000001424daeb3  0faf4b6c             imul     ecx, dword ptr [rbx + 0x6c]
00000001424daeb7  c6839000000001       mov      byte ptr [rbx + 0x90], 1
00000001424daebe  48034b50             add      rcx, qword ptr [rbx + 0x50]
00000001424daec2  48898b88000000       mov      qword ptr [rbx + 0x88], rcx
00000001424daec9  eb05                 jmp      0x1424daed0
00000001424daecb  e810f5ffff           call     0x1424da3e0
00000001424daed0  488bd7               mov      rdx, rdi
00000001424daed3  488bcd               mov      rcx, rbp
00000001424daed6  488bc6               mov      rax, rsi
00000001424daed9  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424daede  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
00000001424daee3  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424daee8  4883c420             add      rsp, 0x20
00000001424daeec  5f                   pop      rdi
00000001424daeed  48ffe0               jmp      rax
