; 0x141fe8ec0..0x141fe8f6c linear .pdata disassembly
0000000141fe8ec0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141fe8ec5  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000141fe8eca  57                   push     rdi
0000000141fe8ecb  4883ec20             sub      rsp, 0x20
0000000141fe8ecf  33f6                 xor      esi, esi
0000000141fe8ed1  488bd9               mov      rbx, rcx
0000000141fe8ed4  33c0                 xor      eax, eax
0000000141fe8ed6  ba00040000           mov      edx, 0x400
0000000141fe8edb  f00fb19148020000     lock cmpxchg dword ptr [rcx + 0x248], edx
0000000141fe8ee3  740c                 je       0x141fe8ef1
0000000141fe8ee5  4881c148020000       add      rcx, 0x248
0000000141fe8eec  e8df34c7ff           call     0x141c5c3d0
0000000141fe8ef1  48638358020000       movsxd   rax, dword ptr [rbx + 0x258]
0000000141fe8ef8  85c0                 test     eax, eax
0000000141fe8efa  7e15                 jle      0x141fe8f11
0000000141fe8efc  488bc8               mov      rcx, rax
0000000141fe8eff  488b8350020000       mov      rax, qword ptr [rbx + 0x250]
0000000141fe8f06  488b74c8f8           mov      rsi, qword ptr [rax + rcx*8 - 8]
0000000141fe8f0b  ff8b58020000         dec      dword ptr [rbx + 0x258]
0000000141fe8f11  33c0                 xor      eax, eax
0000000141fe8f13  878348020000         xchg     dword ptr [rbx + 0x248], eax
0000000141fe8f19  4885f6               test     rsi, rsi
0000000141fe8f1c  753b                 jne      0x141fe8f59
0000000141fe8f1e  33d2                 xor      edx, edx
0000000141fe8f20  b970020000           mov      ecx, 0x270
0000000141fe8f25  e80670bcff           call     0x141baff30
0000000141fe8f2a  4885c0               test     rax, rax
0000000141fe8f2d  741a                 je       0x141fe8f49
0000000141fe8f2f  488bd3               mov      rdx, rbx
0000000141fe8f32  488bc8               mov      rcx, rax
0000000141fe8f35  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141fe8f3a  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fe8f3f  4883c420             add      rsp, 0x20
0000000141fe8f43  5f                   pop      rdi
0000000141fe8f44  e957ecffff           jmp      0x141fe7ba0
0000000141fe8f49  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141fe8f4e  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fe8f53  4883c420             add      rsp, 0x20
0000000141fe8f57  5f                   pop      rdi
0000000141fe8f58  c3                   ret      
0000000141fe8f59  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141fe8f5e  488bc6               mov      rax, rsi
0000000141fe8f61  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000141fe8f66  4883c420             add      rsp, 0x20
0000000141fe8f6a  5f                   pop      rdi
0000000141fe8f6b  c3                   ret      
