; 0x1424db1d0..0x1424db234 linear .pdata disassembly
00000001424db1d0  4053                 push     rbx
00000001424db1d2  4883ec30             sub      rsp, 0x30
00000001424db1d6  488b442460           mov      rax, qword ptr [rsp + 0x60]
00000001424db1db  488bd9               mov      rbx, rcx
00000001424db1de  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001424db1e3  e8e891feff           call     0x1424c43d0
00000001424db1e8  488d05497ef900       lea      rax, [rip + 0xf97e49]
00000001424db1ef  488903               mov      qword ptr [rbx], rax
00000001424db1f2  488d05877ef900       lea      rax, [rip + 0xf97e87]
00000001424db1f9  48894358             mov      qword ptr [rbx + 0x58], rax
00000001424db1fd  33c0                 xor      eax, eax
00000001424db1ff  48894378             mov      qword ptr [rbx + 0x78], rax
00000001424db203  48898380000000       mov      qword ptr [rbx + 0x80], rax
00000001424db20a  48898388000000       mov      qword ptr [rbx + 0x88], rax
00000001424db211  488983a0000000       mov      qword ptr [rbx + 0xa0], rax
00000001424db218  8983f0000000         mov      dword ptr [rbx + 0xf0], eax
00000001424db21e  488983f8000000       mov      qword ptr [rbx + 0xf8], rax
00000001424db225  898300010000         mov      dword ptr [rbx + 0x100], eax
00000001424db22b  488bc3               mov      rax, rbx
00000001424db22e  4883c430             add      rsp, 0x30
00000001424db232  5b                   pop      rbx
00000001424db233  c3                   ret      
