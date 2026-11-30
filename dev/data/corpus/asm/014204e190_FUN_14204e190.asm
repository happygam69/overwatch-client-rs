; 0x14204e190..0x14204e242 linear .pdata disassembly
000000014204e190  4053                 push     rbx
000000014204e192  4883ec20             sub      rsp, 0x20
000000014204e196  488bd9               mov      rbx, rcx
000000014204e199  49c1c815             ror      r8, 0x15
000000014204e19d  33c9                 xor      ecx, ecx
000000014204e19f  488d05daf73101       lea      rax, [rip + 0x131f7da]
000000014204e1a6  488903               mov      qword ptr [rbx], rax
000000014204e1a9  488d0510f83101       lea      rax, [rip + 0x131f810]
000000014204e1b0  48894318             mov      qword ptr [rbx + 0x18], rax
000000014204e1b4  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204e1be  4c33c0               xor      r8, rax
000000014204e1c1  894b14               mov      dword ptr [rbx + 0x14], ecx
000000014204e1c4  48894b44             mov      qword ptr [rbx + 0x44], rcx
000000014204e1c8  48b8d85c67b8e5bd1dfe movabs   rax, 0xfe1dbde5b8675cd8
000000014204e1d2  48894b4c             mov      qword ptr [rbx + 0x4c], rcx
000000014204e1d6  48894b54             mov      qword ptr [rbx + 0x54], rcx
000000014204e1da  48894b5c             mov      qword ptr [rbx + 0x5c], rcx
000000014204e1de  894b64               mov      dword ptr [rbx + 0x64], ecx
000000014204e1e1  48894b20             mov      qword ptr [rbx + 0x20], rcx
000000014204e1e5  884b40               mov      byte ptr [rbx + 0x40], cl
000000014204e1e8  48894b34             mov      qword ptr [rbx + 0x34], rcx
000000014204e1ec  894b3c               mov      dword ptr [rbx + 0x3c], ecx
000000014204e1ef  488d0d9a440000       lea      rcx, [rip + 0x449a]
000000014204e1f6  c743280000803f       mov      dword ptr [rbx + 0x28], 0x3f800000
000000014204e1fd  c7432c0000803f       mov      dword ptr [rbx + 0x2c], 0x3f800000
000000014204e204  c743300000803f       mov      dword ptr [rbx + 0x30], 0x3f800000
000000014204e20b  49c1c81e             ror      r8, 0x1e
000000014204e20f  4903c0               add      rax, r8
000000014204e212  c6431006             mov      byte ptr [rbx + 0x10], 6
000000014204e216  48894308             mov      qword ptr [rbx + 8], rax
000000014204e21a  488b057ff73101       mov      rax, qword ptr [rip + 0x131f77f]
000000014204e221  483bc1               cmp      rax, rcx
000000014204e224  488bcb               mov      rcx, rbx
000000014204e227  750e                 jne      0x14204e237
000000014204e229  e862440000           call     0x142052690
000000014204e22e  488bc3               mov      rax, rbx
000000014204e231  4883c420             add      rsp, 0x20
000000014204e235  5b                   pop      rbx
000000014204e236  c3                   ret      
000000014204e237  ffd0                 call     rax
000000014204e239  488bc3               mov      rax, rbx
000000014204e23c  4883c420             add      rsp, 0x20
000000014204e240  5b                   pop      rbx
000000014204e241  c3                   ret      
