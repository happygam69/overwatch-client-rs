; 0x140652d60..0x140652dfb linear .pdata disassembly
0000000140652d60  4053                 push     rbx
0000000140652d62  4883ec20             sub      rsp, 0x20
0000000140652d66  488bd9               mov      rbx, rcx
0000000140652d69  e8524b6001           call     0x141c578c0
0000000140652d6e  488d057b4c9302       lea      rax, [rip + 0x2934c7b]
0000000140652d75  c7433000002041       mov      dword ptr [rbx + 0x30], 0x41200000
0000000140652d7c  488903               mov      qword ptr [rbx], rax
0000000140652d7f  488d4b38             lea      rcx, [rbx + 0x38]
0000000140652d83  488d05de4c9302       lea      rax, [rip + 0x2934cde]
0000000140652d8a  ba01000000           mov      edx, 1
0000000140652d8f  48894310             mov      qword ptr [rbx + 0x10], rax
0000000140652d93  488d05264d9302       lea      rax, [rip + 0x2934d26]
0000000140652d9a  48894318             mov      qword ptr [rbx + 0x18], rax
0000000140652d9e  488d05334d9302       lea      rax, [rip + 0x2934d33]
0000000140652da5  48894320             mov      qword ptr [rbx + 0x20], rax
0000000140652da9  488d05b84d9302       lea      rax, [rip + 0x2934db8]
0000000140652db0  48894328             mov      qword ptr [rbx + 0x28], rax
0000000140652db4  e8b78f6001           call     0x141c5bd70
0000000140652db9  8b052953b303         mov      eax, dword ptr [rip + 0x3b35329]
0000000140652dbf  33c9                 xor      ecx, ecx
0000000140652dc1  894364               mov      dword ptr [rbx + 0x64], eax
0000000140652dc4  c6434800             mov      byte ptr [rbx + 0x48], 0
0000000140652dc8  c7434cffffffff       mov      dword ptr [rbx + 0x4c], 0xffffffff
0000000140652dcf  48894b50             mov      qword ptr [rbx + 0x50], rcx
0000000140652dd3  488b0526daae03       mov      rax, qword ptr [rip + 0x3aeda26]
0000000140652dda  48894358             mov      qword ptr [rbx + 0x58], rax
0000000140652dde  894b60               mov      dword ptr [rbx + 0x60], ecx
0000000140652de1  8b050153b303         mov      eax, dword ptr [rip + 0x3b35301]
0000000140652de7  894364               mov      dword ptr [rbx + 0x64], eax
0000000140652dea  488bc3               mov      rax, rbx
0000000140652ded  48894b70             mov      qword ptr [rbx + 0x70], rcx
0000000140652df1  48894b68             mov      qword ptr [rbx + 0x68], rcx
0000000140652df5  4883c420             add      rsp, 0x20
0000000140652df9  5b                   pop      rbx
0000000140652dfa  c3                   ret      
