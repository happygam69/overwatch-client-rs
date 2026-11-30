; 0x142cd35d0..0x142cd3655 linear .pdata disassembly
0000000142cd35d0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd35d5  57                   push     rdi
0000000142cd35d6  4883ec20             sub      rsp, 0x20
0000000142cd35da  448b4130             mov      r8d, dword ptr [rcx + 0x30]
0000000142cd35de  488bda               mov      rbx, rdx
0000000142cd35e1  488b5110             mov      rdx, qword ptr [rcx + 0x10]
0000000142cd35e5  488bf9               mov      rdi, rcx
0000000142cd35e8  41c1e004             shl      r8d, 4
0000000142cd35ec  488bcb               mov      rcx, rbx
0000000142cd35ef  4533c9               xor      r9d, r9d
0000000142cd35f2  e869aa0100           call     0x142cee060
0000000142cd35f7  448b4734             mov      r8d, dword ptr [rdi + 0x34]
0000000142cd35fb  4533c9               xor      r9d, r9d
0000000142cd35fe  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142cd3602  488bcb               mov      rcx, rbx
0000000142cd3605  41c1e004             shl      r8d, 4
0000000142cd3609  e852aa0100           call     0x142cee060
0000000142cd360e  448b4734             mov      r8d, dword ptr [rdi + 0x34]
0000000142cd3612  4533c9               xor      r9d, r9d
0000000142cd3615  488b5720             mov      rdx, qword ptr [rdi + 0x20]
0000000142cd3619  488bcb               mov      rcx, rbx
0000000142cd361c  e83faa0100           call     0x142cee060
0000000142cd3621  448b4738             mov      r8d, dword ptr [rdi + 0x38]
0000000142cd3625  4533c9               xor      r9d, r9d
0000000142cd3628  488b5728             mov      rdx, qword ptr [rdi + 0x28]
0000000142cd362c  488bcb               mov      rcx, rbx
0000000142cd362f  41c1e002             shl      r8d, 2
0000000142cd3633  e828aa0100           call     0x142cee060
0000000142cd3638  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd363d  33c0                 xor      eax, eax
0000000142cd363f  48894710             mov      qword ptr [rdi + 0x10], rax
0000000142cd3643  48894718             mov      qword ptr [rdi + 0x18], rax
0000000142cd3647  48894720             mov      qword ptr [rdi + 0x20], rax
0000000142cd364b  48894728             mov      qword ptr [rdi + 0x28], rax
0000000142cd364f  4883c420             add      rsp, 0x20
0000000142cd3653  5f                   pop      rdi
0000000142cd3654  c3                   ret      
