; 0x142521e70..0x142521eb3 linear .pdata disassembly
0000000142521e70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142521e75  57                   push     rdi
0000000142521e76  4883ec20             sub      rsp, 0x20
0000000142521e7a  0fb64232             movzx    eax, byte ptr [rdx + 0x32]
0000000142521e7e  488bda               mov      rbx, rdx
0000000142521e81  488bf9               mov      rdi, rcx
0000000142521e84  3c03                 cmp      al, 3
0000000142521e86  7404                 je       0x142521e8c
0000000142521e88  3c02                 cmp      al, 2
0000000142521e8a  7510                 jne      0x142521e9c
0000000142521e8c  488b4a48             mov      rcx, qword ptr [rdx + 0x48]
0000000142521e90  4883f9ff             cmp      rcx, -1
0000000142521e94  7406                 je       0x142521e9c
0000000142521e96  ff1554b7a000         call     qword ptr [rip + 0xa0b754]
0000000142521e9c  488b0f               mov      rcx, qword ptr [rdi]
0000000142521e9f  488bd3               mov      rdx, rbx
0000000142521ea2  488b01               mov      rax, qword ptr [rcx]
0000000142521ea5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142521eaa  4883c420             add      rsp, 0x20
0000000142521eae  5f                   pop      rdi
0000000142521eaf  48ff6030             jmp      qword ptr [rax + 0x30]
