; 0x141c57b40..0x141c57b9e linear .pdata disassembly
0000000141c57b40  4053                 push     rbx
0000000141c57b42  4883ec20             sub      rsp, 0x20
0000000141c57b46  488bd9               mov      rbx, rcx
0000000141c57b49  488b4940             mov      rcx, qword ptr [rcx + 0x40]
0000000141c57b4d  4885c9               test     rcx, rcx
0000000141c57b50  7405                 je       0x141c57b57
0000000141c57b52  e8e9ffffff           call     0x141c57b40
0000000141c57b57  ff4b38               dec      dword ptr [rbx + 0x38]
0000000141c57b5a  837b3800             cmp      dword ptr [rbx + 0x38], 0
0000000141c57b5e  7f38                 jg       0x141c57b98
0000000141c57b60  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000141c57b64  e82784f5ff           call     0x141baff90
0000000141c57b69  488b4b28             mov      rcx, qword ptr [rbx + 0x28]
0000000141c57b6d  48c7431000000000     mov      qword ptr [rbx + 0x10], 0
0000000141c57b75  4885c9               test     rcx, rcx
0000000141c57b78  740d                 je       0x141c57b87
0000000141c57b7a  e81184f5ff           call     0x141baff90
0000000141c57b7f  48c7432800000000     mov      qword ptr [rbx + 0x28], 0
0000000141c57b87  488b4b18             mov      rcx, qword ptr [rbx + 0x18]
0000000141c57b8b  e80084f5ff           call     0x141baff90
0000000141c57b90  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000141c57b98  4883c420             add      rsp, 0x20
0000000141c57b9c  5b                   pop      rbx
0000000141c57b9d  c3                   ret      
