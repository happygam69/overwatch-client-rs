; 0x142ceee30..0x142ceee75 linear .pdata disassembly
0000000142ceee30  4885d2               test     rdx, rdx
0000000142ceee33  743f                 je       0x142ceee74
0000000142ceee35  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ceee3a  57                   push     rdi
0000000142ceee3b  4883ec20             sub      rsp, 0x20
0000000142ceee3f  488bda               mov      rbx, rdx
0000000142ceee42  488bf9               mov      rdi, rcx
0000000142ceee45  488b5208             mov      rdx, qword ptr [rdx + 8]
0000000142ceee49  e8e2ffffff           call     0x142ceee30
0000000142ceee4e  488b5310             mov      rdx, qword ptr [rbx + 0x10]
0000000142ceee52  488bcf               mov      rcx, rdi
0000000142ceee55  e8d6ffffff           call     0x142ceee30
0000000142ceee5a  33c0                 xor      eax, eax
0000000142ceee5c  488903               mov      qword ptr [rbx], rax
0000000142ceee5f  48894308             mov      qword ptr [rbx + 8], rax
0000000142ceee63  48894310             mov      qword ptr [rbx + 0x10], rax
0000000142ceee67  894318               mov      dword ptr [rbx + 0x18], eax
0000000142ceee6a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142ceee6f  4883c420             add      rsp, 0x20
0000000142ceee73  5f                   pop      rdi
0000000142ceee74  c3                   ret      
