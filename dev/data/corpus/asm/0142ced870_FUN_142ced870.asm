; 0x142ced870..0x142ced89c linear .pdata disassembly
0000000142ced870  4053                 push     rbx
0000000142ced872  4883ec20             sub      rsp, 0x20
0000000142ced876  488bd9               mov      rbx, rcx
0000000142ced879  488b09               mov      rcx, qword ptr [rcx]
0000000142ced87c  e87f06fcff           call     0x142cadf00
0000000142ced881  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142ced885  e87606fcff           call     0x142cadf00
0000000142ced88a  33c0                 xor      eax, eax
0000000142ced88c  488903               mov      qword ptr [rbx], rax
0000000142ced88f  48894308             mov      qword ptr [rbx + 8], rax
0000000142ced893  894310               mov      dword ptr [rbx + 0x10], eax
0000000142ced896  4883c420             add      rsp, 0x20
0000000142ced89a  5b                   pop      rbx
0000000142ced89b  c3                   ret      
