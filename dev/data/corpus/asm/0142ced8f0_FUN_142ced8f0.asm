; 0x142ced8f0..0x142ced924 linear .pdata disassembly
0000000142ced8f0  4053                 push     rbx
0000000142ced8f2  4883ec20             sub      rsp, 0x20
0000000142ced8f6  488bd9               mov      rbx, rcx
0000000142ced8f9  488b09               mov      rcx, qword ptr [rcx]
0000000142ced8fc  e8ff05fcff           call     0x142cadf00
0000000142ced901  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142ced905  e8f605fcff           call     0x142cadf00
0000000142ced90a  33c0                 xor      eax, eax
0000000142ced90c  c74318ffffffff       mov      dword ptr [rbx + 0x18], 0xffffffff
0000000142ced913  488903               mov      qword ptr [rbx], rax
0000000142ced916  48894308             mov      qword ptr [rbx + 8], rax
0000000142ced91a  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142ced91e  4883c420             add      rsp, 0x20
0000000142ced922  5b                   pop      rbx
0000000142ced923  c3                   ret      
