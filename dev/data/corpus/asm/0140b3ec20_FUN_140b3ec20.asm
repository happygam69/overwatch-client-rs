; 0x140b3ec20..0x140b3ec9b linear .pdata disassembly
0000000140b3ec20  4053                 push     rbx
0000000140b3ec22  4883ec20             sub      rsp, 0x20
0000000140b3ec26  488bd9               mov      rbx, rcx
0000000140b3ec29  e892f06001           call     0x14214dcc0
0000000140b3ec2e  488b8ba0010000       mov      rcx, qword ptr [rbx + 0x1a0]
0000000140b3ec35  4533c9               xor      r9d, r9d
0000000140b3ec38  488bd3               mov      rdx, rbx
0000000140b3ec3b  4c8b80c8000000       mov      r8, qword ptr [rax + 0xc8]
0000000140b3ec42  e8a9f2e4ff           call     0x14098def0
0000000140b3ec47  4885c0               test     rax, rax
0000000140b3ec4a  743c                 je       0x140b3ec88
0000000140b3ec4c  f683b401000001       test     byte ptr [rbx + 0x1b4], 1
0000000140b3ec53  7433                 je       0x140b3ec88
0000000140b3ec55  488bd0               mov      rdx, rax
0000000140b3ec58  b90000ffff           mov      ecx, 0xffff0000
0000000140b3ec5d  48c1ea10             shr      rdx, 0x10
0000000140b3ec61  4823d1               and      rdx, rcx
0000000140b3ec64  0fb7c0               movzx    eax, ax
0000000140b3ec67  480bd0               or       rdx, rax
0000000140b3ec6a  488d8bd8010000       lea      rcx, [rbx + 0x1d8]
0000000140b3ec71  48b8000000000000800d movabs   rax, 0xd80000000000000
0000000140b3ec7b  480bd0               or       rdx, rax
0000000140b3ec7e  4883c420             add      rsp, 0x20
0000000140b3ec82  5b                   pop      rbx
0000000140b3ec83  e9f8900000           jmp      0x140b47d80
0000000140b3ec88  33d2                 xor      edx, edx
0000000140b3ec8a  488d8bd8010000       lea      rcx, [rbx + 0x1d8]
0000000140b3ec91  4883c420             add      rsp, 0x20
0000000140b3ec95  5b                   pop      rbx
0000000140b3ec96  e9e5900000           jmp      0x140b47d80
