; 0x142cc4080..0x142cc4145 linear .pdata disassembly
0000000142cc4080  4053                 push     rbx
0000000142cc4082  4883ec20             sub      rsp, 0x20
0000000142cc4086  0fb7d9               movzx    ebx, cx
0000000142cc4089  488b0d38cb5d01       mov      rcx, qword ptr [rip + 0x15dcb38]
0000000142cc4090  4885c9               test     rcx, rcx
0000000142cc4093  7405                 je       0x142cc409a
0000000142cc4095  e8860b9dff           call     0x142694c20
0000000142cc409a  b8ff3f0000           mov      eax, 0x3fff
0000000142cc409f  663bc3               cmp      ax, bx
0000000142cc40a2  0f8697000000         jbe      0x142cc413f
0000000142cc40a8  488b0511cb5d01       mov      rax, qword ptr [rip + 0x15dcb11]
0000000142cc40af  488d1cdd00000000     lea      rbx, [rbx*8]
0000000142cc40b7  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000142cc40bc  48beaac67ed91c7039c4 movabs   rsi, 0xc439701cd97ec6aa
0000000142cc40c6  488b0c03             mov      rcx, qword ptr [rbx + rax]
0000000142cc40ca  483bce               cmp      rcx, rsi
0000000142cc40cd  746b                 je       0x142cc413a
0000000142cc40cf  48b8b25f4dd4889b26b3 movabs   rax, 0xb3269b88d44d5fb2
0000000142cc40d9  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cc40de  4803c8               add      rcx, rax
0000000142cc40e1  48bf5c26ccada50b6077 movabs   rdi, 0x77600ba5adcc265c
0000000142cc40eb  4833cf               xor      rcx, rdi
0000000142cc40ee  e8fdc3ffff           call     0x142cc04f0
0000000142cc40f3  488b05c6ca5d01       mov      rax, qword ptr [rip + 0x15dcac6]
0000000142cc40fa  488b0c03             mov      rcx, qword ptr [rbx + rax]
0000000142cc40fe  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cc4108  482bc8               sub      rcx, rax
0000000142cc410b  4833cf               xor      rcx, rdi
0000000142cc410e  e8ed9dfeff           call     0x142cadf00
0000000142cc4113  488b05a6ca5d01       mov      rax, qword ptr [rip + 0x15dcaa6]
0000000142cc411a  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cc411f  48893403             mov      qword ptr [rbx + rax], rsi
0000000142cc4123  ff0da7ca5d01         dec      dword ptr [rip + 0x15dcaa7]
0000000142cc4129  488b0d98ca5d01       mov      rcx, qword ptr [rip + 0x15dca98]
0000000142cc4130  4885c9               test     rcx, rcx
0000000142cc4133  7405                 je       0x142cc413a
0000000142cc4135  e8160b9dff           call     0x142694c50
0000000142cc413a  488b742430           mov      rsi, qword ptr [rsp + 0x30]
0000000142cc413f  4883c420             add      rsp, 0x20
0000000142cc4143  5b                   pop      rbx
0000000142cc4144  c3                   ret      
