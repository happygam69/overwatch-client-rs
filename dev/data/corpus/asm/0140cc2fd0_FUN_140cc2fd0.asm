; 0x140cc2fd0..0x140cc3069 linear .pdata disassembly
0000000140cc2fd0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cc2fd5  57                   push     rdi
0000000140cc2fd6  4883ec20             sub      rsp, 0x20
0000000140cc2fda  488b7910             mov      rdi, qword ptr [rcx + 0x10]
0000000140cc2fde  488d05bbd84402       lea      rax, [rip + 0x244d8bb]
0000000140cc2fe5  488901               mov      qword ptr [rcx], rax
0000000140cc2fe8  488bd9               mov      rbx, rcx
0000000140cc2feb  4885ff               test     rdi, rdi
0000000140cc2fee  741d                 je       0x140cc300d
0000000140cc2ff0  488bcf               mov      rcx, rdi
0000000140cc2ff3  e8781a6a01           call     0x142364a70
0000000140cc2ff8  bab8040000           mov      edx, 0x4b8
0000000140cc2ffd  488bcf               mov      rcx, rdi
0000000140cc3000  e88bcfee00           call     0x141baff90
0000000140cc3005  48c7431000000000     mov      qword ptr [rbx + 0x10], 0
0000000140cc300d  488b8b80000000       mov      rcx, qword ptr [rbx + 0x80]
0000000140cc3014  4885c9               test     rcx, rcx
0000000140cc3017  740a                 je       0x140cc3023
0000000140cc3019  488b01               mov      rax, qword ptr [rcx]
0000000140cc301c  ba05000000           mov      edx, 5
0000000140cc3021  ff10                 call     qword ptr [rax]
0000000140cc3023  488b5320             mov      rdx, qword ptr [rbx + 0x20]
0000000140cc3027  4885d2               test     rdx, rdx
0000000140cc302a  7421                 je       0x140cc304d
0000000140cc302c  837b2c00             cmp      dword ptr [rbx + 0x2c], 0
0000000140cc3030  7c1b                 jl       0x140cc304d
0000000140cc3032  488d0ddfecd302       lea      rcx, [rip + 0x2d3ecdf]
0000000140cc3039  e852518bff           call     0x140578190
0000000140cc303e  81632c00000080       and      dword ptr [rbx + 0x2c], 0x80000000
0000000140cc3045  48c7432000000000     mov      qword ptr [rbx + 0x20], 0
0000000140cc304d  c7432800000000       mov      dword ptr [rbx + 0x28], 0
0000000140cc3054  488d051da72b02       lea      rax, [rip + 0x22ba71d]
0000000140cc305b  488903               mov      qword ptr [rbx], rax
0000000140cc305e  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cc3063  4883c420             add      rsp, 0x20
0000000140cc3067  5f                   pop      rdi
0000000140cc3068  c3                   ret      
