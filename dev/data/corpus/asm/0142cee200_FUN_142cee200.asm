; 0x142cee200..0x142cee279 linear .pdata disassembly
0000000142cee200  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cee205  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cee20a  57                   push     rdi
0000000142cee20b  4883ec30             sub      rsp, 0x30
0000000142cee20f  8bda                 mov      ebx, edx
0000000142cee211  488d35e8c72800       lea      rsi, [rip + 0x28c7e8]
0000000142cee218  488bf9               mov      rdi, rcx
0000000142cee21b  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cee220  4c8bc6               mov      r8, rsi
0000000142cee223  8bcb                 mov      ecx, ebx
0000000142cee225  4533c9               xor      r9d, r9d
0000000142cee228  ba10000000           mov      edx, 0x10
0000000142cee22d  e8aefcfbff           call     0x142cadee0
0000000142cee232  4533c9               xor      r9d, r9d
0000000142cee235  488907               mov      qword ptr [rdi], rax
0000000142cee238  4c8bc6               mov      r8, rsi
0000000142cee23b  c7472440000000       mov      dword ptr [rdi + 0x24], 0x40
0000000142cee242  ba10000000           mov      edx, 0x10
0000000142cee247  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cee24c  b900040000           mov      ecx, 0x400
0000000142cee251  e88afcfbff           call     0x142cadee0
0000000142cee256  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cee25b  48894718             mov      qword ptr [rdi + 0x18], rax
0000000142cee25f  33c0                 xor      eax, eax
0000000142cee261  895f14               mov      dword ptr [rdi + 0x14], ebx
0000000142cee264  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cee269  48894708             mov      qword ptr [rdi + 8], rax
0000000142cee26d  894710               mov      dword ptr [rdi + 0x10], eax
0000000142cee270  894720               mov      dword ptr [rdi + 0x20], eax
0000000142cee273  4883c430             add      rsp, 0x30
0000000142cee277  5f                   pop      rdi
0000000142cee278  c3                   ret      
