; 0x140ca8a30..0x140ca8a91 linear .pdata disassembly
0000000140ca8a30  4053                 push     rbx
0000000140ca8a32  4883ec20             sub      rsp, 0x20
0000000140ca8a36  448b91a8100000       mov      r10d, dword ptr [rcx + 0x10a8]
0000000140ca8a3d  488bd9               mov      rbx, rcx
0000000140ca8a40  458d42ff             lea      r8d, [r10 - 1]
0000000140ca8a44  4585c0               test     r8d, r8d
0000000140ca8a47  7842                 js       0x140ca8a8b
0000000140ca8a49  4c8b89a0100000       mov      r9, qword ptr [rcx + 0x10a0]
0000000140ca8a50  4963c0               movsxd   rax, r8d
0000000140ca8a53  41391481             cmp      dword ptr [r9 + rax*4], edx
0000000140ca8a57  740f                 je       0x140ca8a68
0000000140ca8a59  41ffc8               dec      r8d
0000000140ca8a5c  4883e801             sub      rax, 1
0000000140ca8a60  79f1                 jns      0x140ca8a53
0000000140ca8a62  4883c420             add      rsp, 0x20
0000000140ca8a66  5b                   pop      rbx
0000000140ca8a67  c3                   ret      
0000000140ca8a68  4963c0               movsxd   rax, r8d
0000000140ca8a6b  452bd0               sub      r10d, r8d
0000000140ca8a6e  41ffca               dec      r10d
0000000140ca8a71  4d63c2               movsxd   r8, r10d
0000000140ca8a74  49c1e002             shl      r8, 2
0000000140ca8a78  498d0c81             lea      rcx, [r9 + rax*4]
0000000140ca8a7c  488d5104             lea      rdx, [rcx + 4]
0000000140ca8a80  e82b582502           call     0x142efe2b0
0000000140ca8a85  ff8ba8100000         dec      dword ptr [rbx + 0x10a8]
0000000140ca8a8b  4883c420             add      rsp, 0x20
0000000140ca8a8f  5b                   pop      rbx
0000000140ca8a90  c3                   ret      
