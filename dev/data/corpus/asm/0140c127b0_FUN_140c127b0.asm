; 0x140c127b0..0x140c12830 linear .pdata disassembly
0000000140c127b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c127b5  57                   push     rdi
0000000140c127b6  4883ec20             sub      rsp, 0x20
0000000140c127ba  488d05ff174902       lea      rax, [rip + 0x24917ff]
0000000140c127c1  488bd9               mov      rbx, rcx
0000000140c127c4  488901               mov      qword ptr [rcx], rax
0000000140c127c7  8bfa                 mov      edi, edx
0000000140c127c9  488b4918             mov      rcx, qword ptr [rcx + 0x18]
0000000140c127cd  4885c9               test     rcx, rcx
0000000140c127d0  742e                 je       0x140c12800
0000000140c127d2  48635320             movsxd   rdx, dword ptr [rbx + 0x20]
0000000140c127d6  e8e5f998ff           call     0x1405a21c0
0000000140c127db  837b2400             cmp      dword ptr [rbx + 0x24], 0
0000000140c127df  7c1f                 jl       0x140c12800
0000000140c127e1  488b5318             mov      rdx, qword ptr [rbx + 0x18]
0000000140c127e5  488d0d2cf5de02       lea      rcx, [rip + 0x2def52c]
0000000140c127ec  e89f5996ff           call     0x140578190
0000000140c127f1  81632400000080       and      dword ptr [rbx + 0x24], 0x80000000
0000000140c127f8  48c7431800000000     mov      qword ptr [rbx + 0x18], 0
0000000140c12800  488bcb               mov      rcx, rbx
0000000140c12803  c7432000000000       mov      dword ptr [rbx + 0x20], 0
0000000140c1280a  e8d16396ff           call     0x140578be0
0000000140c1280f  40f6c701             test     dil, 1
0000000140c12813  740d                 je       0x140c12822
0000000140c12815  ba28000000           mov      edx, 0x28
0000000140c1281a  488bcb               mov      rcx, rbx
0000000140c1281d  e86ed7f900           call     0x141baff90
0000000140c12822  488bc3               mov      rax, rbx
0000000140c12825  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140c1282a  4883c420             add      rsp, 0x20
0000000140c1282e  5f                   pop      rdi
0000000140c1282f  c3                   ret      
