; 0x142cee300..0x142cee35c linear .pdata disassembly
0000000142cee300  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cee305  57                   push     rdi
0000000142cee306  4883ec20             sub      rsp, 0x20
0000000142cee30a  48637920             movsxd   rdi, dword ptr [rcx + 0x20]
0000000142cee30e  488bd9               mov      rbx, rcx
0000000142cee311  48c1e704             shl      rdi, 4
0000000142cee315  48037918             add      rdi, qword ptr [rcx + 0x18]
0000000142cee319  807ffc00             cmp      byte ptr [rdi - 4], 0
0000000142cee31d  7420                 je       0x142cee33f
0000000142cee31f  488bca               mov      rcx, rdx
0000000142cee322  e8d9fbfbff           call     0x142cadf00
0000000142cee327  8b47f8               mov      eax, dword ptr [rdi - 8]
0000000142cee32a  488d4ff8             lea      rcx, [rdi - 8]
0000000142cee32e  29430c               sub      dword ptr [rbx + 0xc], eax
0000000142cee331  ff4b20               dec      dword ptr [rbx + 0x20]
0000000142cee334  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cee339  4883c420             add      rsp, 0x20
0000000142cee33d  5f                   pop      rdi
0000000142cee33e  c3                   ret      
0000000142cee33f  8b47f8               mov      eax, dword ptr [rdi - 8]
0000000142cee342  488d4ff8             lea      rcx, [rdi - 8]
0000000142cee346  294308               sub      dword ptr [rbx + 8], eax
0000000142cee349  8b01                 mov      eax, dword ptr [rcx]
0000000142cee34b  29430c               sub      dword ptr [rbx + 0xc], eax
0000000142cee34e  ff4b20               dec      dword ptr [rbx + 0x20]
0000000142cee351  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cee356  4883c420             add      rsp, 0x20
0000000142cee35a  5f                   pop      rdi
0000000142cee35b  c3                   ret      
