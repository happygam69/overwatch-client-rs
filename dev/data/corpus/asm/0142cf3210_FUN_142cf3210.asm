; 0x142cf3210..0x142cf3273 linear .pdata disassembly
0000000142cf3210  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf3215  57                   push     rdi
0000000142cf3216  4883ec20             sub      rsp, 0x20
0000000142cf321a  488bf9               mov      rdi, rcx
0000000142cf321d  488b09               mov      rcx, qword ptr [rcx]
0000000142cf3220  e8dbacfbff           call     0x142cadf00
0000000142cf3225  33db                 xor      ebx, ebx
0000000142cf3227  48891f               mov      qword ptr [rdi], rbx
0000000142cf322a  48895f08             mov      qword ptr [rdi + 8], rbx
0000000142cf322e  488b4f10             mov      rcx, qword ptr [rdi + 0x10]
0000000142cf3232  e8c9acfbff           call     0x142cadf00
0000000142cf3237  488d8f80000000       lea      rcx, [rdi + 0x80]
0000000142cf323e  48895f10             mov      qword ptr [rdi + 0x10], rbx
0000000142cf3242  48895f18             mov      qword ptr [rdi + 0x18], rbx
0000000142cf3246  e8a5a120fe           call     0x140efd3f0
0000000142cf324b  488d4f58             lea      rcx, [rdi + 0x58]
0000000142cf324f  e89ca120fe           call     0x140efd3f0
0000000142cf3254  488d4f30             lea      rcx, [rdi + 0x30]
0000000142cf3258  e893a120fe           call     0x140efd3f0
0000000142cf325d  488d8fa8000000       lea      rcx, [rdi + 0xa8]
0000000142cf3264  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf3269  4883c420             add      rsp, 0x20
0000000142cf326d  5f                   pop      rdi
0000000142cf326e  e97da120fe           jmp      0x140efd3f0
