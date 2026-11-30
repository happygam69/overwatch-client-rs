; 0x1424b0a90..0x1424b0b20 linear .pdata disassembly
00000001424b0a90  4053                 push     rbx
00000001424b0a92  4883ec20             sub      rsp, 0x20
00000001424b0a96  488bd9               mov      rbx, rcx
00000001424b0a99  e8829908fe           call     0x14053a420
00000001424b0a9e  488d8b90020000       lea      rcx, [rbx + 0x290]
00000001424b0aa5  e816990200           call     0x1424da3c0
00000001424b0aaa  488d8be8010000       lea      rcx, [rbx + 0x1e8]
00000001424b0ab1  e80a990200           call     0x1424da3c0
00000001424b0ab6  488b93d8010000       mov      rdx, qword ptr [rbx + 0x1d8]
00000001424b0abd  4885d2               test     rdx, rdx
00000001424b0ac0  740d                 je       0x1424b0acf
00000001424b0ac2  488b8bd0010000       mov      rcx, qword ptr [rbx + 0x1d0]
00000001424b0ac9  488b01               mov      rax, qword ptr [rcx]
00000001424b0acc  ff5030               call     qword ptr [rax + 0x30]
00000001424b0acf  488d8b18010000       lea      rcx, [rbx + 0x118]
00000001424b0ad6  e8e5980200           call     0x1424da3c0
00000001424b0adb  488b9308010000       mov      rdx, qword ptr [rbx + 0x108]
00000001424b0ae2  4885d2               test     rdx, rdx
00000001424b0ae5  740d                 je       0x1424b0af4
00000001424b0ae7  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
00000001424b0aee  488b01               mov      rax, qword ptr [rcx]
00000001424b0af1  ff5030               call     qword ptr [rax + 0x30]
00000001424b0af4  488d4b48             lea      rcx, [rbx + 0x48]
00000001424b0af8  e8c3980200           call     0x1424da3c0
00000001424b0afd  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
00000001424b0b01  f6c101               test     cl, 1
00000001424b0b04  7514                 jne      0x1424b0b1a
00000001424b0b06  488b5320             mov      rdx, qword ptr [rbx + 0x20]
00000001424b0b0a  4883e1fe             and      rcx, 0xfffffffffffffffe
00000001424b0b0e  488b01               mov      rax, qword ptr [rcx]
00000001424b0b11  4883c420             add      rsp, 0x20
00000001424b0b15  5b                   pop      rbx
00000001424b0b16  48ff6030             jmp      qword ptr [rax + 0x30]
00000001424b0b1a  4883c420             add      rsp, 0x20
00000001424b0b1e  5b                   pop      rbx
00000001424b0b1f  c3                   ret      
