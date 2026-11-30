; 0x142cc4150..0x142cc422b linear .pdata disassembly
0000000142cc4150  4053                 push     rbx
0000000142cc4152  4883ec20             sub      rsp, 0x20
0000000142cc4156  488bc1               mov      rax, rcx
0000000142cc4159  488bd9               mov      rbx, rcx
0000000142cc415c  48c1e830             shr      rax, 0x30
0000000142cc4160  b9ff3f0000           mov      ecx, 0x3fff
0000000142cc4165  663bc8               cmp      cx, ax
0000000142cc4168  0f86b7000000         jbe      0x142cc4225
0000000142cc416e  488bc8               mov      rcx, rax
0000000142cc4171  488b0548ca5d01       mov      rax, qword ptr [rip + 0x15dca48]
0000000142cc4178  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000142cc417c  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4186  483bd0               cmp      rdx, rax
0000000142cc4189  0f8496000000         je       0x142cc4225
0000000142cc418f  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cc4194  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc419e  48bfb25f4dd4889b26b3 movabs   rdi, 0xb3269b88d44d5fb2
0000000142cc41a8  4803fa               add      rdi, rdx
0000000142cc41ab  4833f8               xor      rdi, rax
0000000142cc41ae  8b875c010000         mov      eax, dword ptr [rdi + 0x15c]
0000000142cc41b4  90                   nop      
0000000142cc41b5  85c0                 test     eax, eax
0000000142cc41b7  7567                 jne      0x142cc4220
0000000142cc41b9  85db                 test     ebx, ebx
0000000142cc41bb  7863                 js       0x142cc4220
0000000142cc41bd  3b9f94020000         cmp      ebx, dword ptr [rdi + 0x294]
0000000142cc41c3  7d5b                 jge      0x142cc4220
0000000142cc41c5  488b8f88020000       mov      rcx, qword ptr [rdi + 0x288]
0000000142cc41cc  4863c3               movsxd   rax, ebx
0000000142cc41cf  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142cc41d4  4869f0c0010000       imul     rsi, rax, 0x1c0
0000000142cc41db  4803ce               add      rcx, rsi
0000000142cc41de  3919                 cmp      dword ptr [rcx], ebx
0000000142cc41e0  7539                 jne      0x142cc421b
0000000142cc41e2  488bc3               mov      rax, rbx
0000000142cc41e5  48c1e820             shr      rax, 0x20
0000000142cc41e9  66398198010000       cmp      word ptr [rcx + 0x198], ax
0000000142cc41f0  7529                 jne      0x142cc421b
0000000142cc41f2  83fbff               cmp      ebx, -1
0000000142cc41f5  7424                 je       0x142cc421b
0000000142cc41f7  488bd7               mov      rdx, rdi
0000000142cc41fa  e8e1c9feff           call     0x142cb0be0
0000000142cc41ff  8b879c020000         mov      eax, dword ptr [rdi + 0x29c]
0000000142cc4205  488b8f88020000       mov      rcx, qword ptr [rdi + 0x288]
0000000142cc420c  89040e               mov      dword ptr [rsi + rcx], eax
0000000142cc420f  ff8f90020000         dec      dword ptr [rdi + 0x290]
0000000142cc4215  899f9c020000         mov      dword ptr [rdi + 0x29c], ebx
0000000142cc421b  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142cc4220  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cc4225  4883c420             add      rsp, 0x20
0000000142cc4229  5b                   pop      rbx
0000000142cc422a  c3                   ret      
