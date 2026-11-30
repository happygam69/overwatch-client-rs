; 0x1424fab50..0x1424fabce linear .pdata disassembly
00000001424fab50  4057                 push     rdi
00000001424fab52  4883ec20             sub      rsp, 0x20
00000001424fab56  488b7930             mov      rdi, qword ptr [rcx + 0x30]
00000001424fab5a  4885ff               test     rdi, rdi
00000001424fab5d  7469                 je       0x1424fabc8
00000001424fab5f  488d4f10             lea      rcx, [rdi + 0x10]
00000001424fab63  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001424fab68  e8b3a01900           call     0x142694c20
00000001424fab6d  4533c0               xor      r8d, r8d
00000001424fab70  418bd0               mov      edx, r8d
00000001424fab73  395708               cmp      dword ptr [rdi + 8], edx
00000001424fab76  7642                 jbe      0x1424fabba
00000001424fab78  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424fab80  8bc2                 mov      eax, edx
00000001424fab82  486bc870             imul     rcx, rax, 0x70
00000001424fab86  488b4728             mov      rax, qword ptr [rdi + 0x28]
00000001424fab8a  443844012c           cmp      byte ptr [rcx + rax + 0x2c], r8b
00000001424fab8f  7422                 je       0x1424fabb3
00000001424fab91  443844012e           cmp      byte ptr [rcx + rax + 0x2e], r8b
00000001424fab96  7407                 je       0x1424fab9f
00000001424fab98  c644012d01           mov      byte ptr [rcx + rax + 0x2d], 1
00000001424fab9d  eb14                 jmp      0x1424fabb3
00000001424fab9f  4c89440108           mov      qword ptr [rcx + rax + 8], r8
00000001424faba4  4c89440110           mov      qword ptr [rcx + rax + 0x10], r8
00000001424faba9  4489440128           mov      dword ptr [rcx + rax + 0x28], r8d
00000001424fabae  448844012c           mov      byte ptr [rcx + rax + 0x2c], r8b
00000001424fabb3  ffc2                 inc      edx
00000001424fabb5  3b5708               cmp      edx, dword ptr [rdi + 8]
00000001424fabb8  72c6                 jb       0x1424fab80
00000001424fabba  488d4f10             lea      rcx, [rdi + 0x10]
00000001424fabbe  e88da01900           call     0x142694c50
00000001424fabc3  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424fabc8  4883c420             add      rsp, 0x20
00000001424fabcc  5f                   pop      rdi
00000001424fabcd  c3                   ret      
