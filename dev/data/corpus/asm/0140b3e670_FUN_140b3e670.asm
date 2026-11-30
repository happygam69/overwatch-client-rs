; 0x140b3e670..0x140b3e6f9 linear .pdata disassembly
0000000140b3e670  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3e675  57                   push     rdi
0000000140b3e676  4883ec20             sub      rsp, 0x20
0000000140b3e67a  32db                 xor      bl, bl
0000000140b3e67c  498bf8               mov      rdi, r8
0000000140b3e67f  4d85c0               test     r8, r8
0000000140b3e682  7444                 je       0x140b3e6c8
0000000140b3e684  488b0d850d0403       mov      rcx, qword ptr [rip + 0x3040d85]
0000000140b3e68b  e820a80e00           call     0x140c28eb0
0000000140b3e690  4885c0               test     rax, rax
0000000140b3e693  7411                 je       0x140b3e6a6
0000000140b3e695  41b839000000         mov      r8d, 0x39
0000000140b3e69b  488bd7               mov      rdx, rdi
0000000140b3e69e  488bc8               mov      rcx, rax
0000000140b3e6a1  e8aab10e00           call     0x140c29850
0000000140b3e6a6  488b0d630d0403       mov      rcx, qword ptr [rip + 0x3040d63]
0000000140b3e6ad  e8fea70e00           call     0x140c28eb0
0000000140b3e6b2  4885c0               test     rax, rax
0000000140b3e6b5  7411                 je       0x140b3e6c8
0000000140b3e6b7  41b851000000         mov      r8d, 0x51
0000000140b3e6bd  488bd7               mov      rdx, rdi
0000000140b3e6c0  488bc8               mov      rcx, rax
0000000140b3e6c3  e888b10e00           call     0x140c29850
0000000140b3e6c8  488b05d9af0303       mov      rax, qword ptr [rip + 0x303afd9]
0000000140b3e6cf  488b4840             mov      rcx, qword ptr [rax + 0x40]
0000000140b3e6d3  4885c9               test     rcx, rcx
0000000140b3e6d6  7407                 je       0x140b3e6df
0000000140b3e6d8  0fb6994b010000       movzx    ebx, byte ptr [rcx + 0x14b]
0000000140b3e6df  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000140b3e6e4  0fb6d3               movzx    edx, bl
0000000140b3e6e7  e81425e000           call     0x141940c00
0000000140b3e6ec  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3e6f1  b001                 mov      al, 1
0000000140b3e6f3  4883c420             add      rsp, 0x20
0000000140b3e6f7  5f                   pop      rdi
0000000140b3e6f8  c3                   ret      
