; 0x142ced8a0..0x142ced8eb linear .pdata disassembly
0000000142ced8a0  4053                 push     rbx
0000000142ced8a2  4883ec20             sub      rsp, 0x20
0000000142ced8a6  488bd9               mov      rbx, rcx
0000000142ced8a9  488b09               mov      rcx, qword ptr [rcx]
0000000142ced8ac  e84f06fcff           call     0x142cadf00
0000000142ced8b1  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142ced8b5  e84606fcff           call     0x142cadf00
0000000142ced8ba  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142ced8be  e83d06fcff           call     0x142cadf00
0000000142ced8c3  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000142ced8c7  e83406fcff           call     0x142cadf00
0000000142ced8cc  33c0                 xor      eax, eax
0000000142ced8ce  488903               mov      qword ptr [rbx], rax
0000000142ced8d1  48894308             mov      qword ptr [rbx + 8], rax
0000000142ced8d5  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142ced8d9  48894318             mov      qword ptr [rbx + 0x18], rax
0000000142ced8dd  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142ced8e1  48894328             mov      qword ptr [rbx + 0x28], rax
0000000142ced8e5  4883c420             add      rsp, 0x20
0000000142ced8e9  5b                   pop      rbx
0000000142ced8ea  c3                   ret      
