; 0x142033fa0..0x1420340ce linear .pdata disassembly
0000000142033fa0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142033fa5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142033faa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142033faf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142033fb4  4156                 push     r14
0000000142033fb6  4883ec20             sub      rsp, 0x20
0000000142033fba  488bf2               mov      rsi, rdx
0000000142033fbd  48bd3c5c868c8656be4b movabs   rbp, 0x4bbe56868c865c3c
0000000142033fc7  488b91a8060000       mov      rdx, qword ptr [rcx + 0x6a8]
0000000142033fce  49be8e000c5cd2fc064d movabs   r14, 0x4d06fcd25c0c008e
0000000142033fd8  482bd5               sub      rdx, rbp
0000000142033fdb  488bd9               mov      rbx, rcx
0000000142033fde  4933d6               xor      rdx, r14
0000000142033fe1  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
0000000142033feb  498bf8               mov      rdi, r8
0000000142033fee  4803d1               add      rdx, rcx
0000000142033ff1  0f84bc000000         je       0x1420340b3
0000000142033ff7  4881c2b8020000       add      rdx, 0x2b8
0000000142033ffe  0f57db               xorps    xmm3, xmm3
0000000142034001  4533c0               xor      r8d, r8d
0000000142034004  488bcb               mov      rcx, rbx
0000000142034007  e8f4030000           call     0x142034400
000000014203400c  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
0000000142034013  48b92241573863a13a6c movabs   rcx, 0x6c3aa16338574122
000000014203401d  f30f101dbf6af400     movss    xmm3, dword ptr [rip + 0xf46abf]
0000000142034025  482bc5               sub      rax, rbp
0000000142034028  4933c6               xor      rax, r14
000000014203402b  4533c0               xor      r8d, r8d
000000014203402e  48893408             mov      qword ptr [rax + rcx], rsi
0000000142034032  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
0000000142034039  482bd5               sub      rdx, rbp
000000014203403c  4933d6               xor      rdx, r14
000000014203403f  4803d1               add      rdx, rcx
0000000142034042  488bcb               mov      rcx, rbx
0000000142034045  e8b6030000           call     0x142034400
000000014203404a  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
0000000142034051  48be2a41573863a13a6c movabs   rsi, 0x6c3aa1633857412a
000000014203405b  482bd5               sub      rdx, rbp
000000014203405e  0f57db               xorps    xmm3, xmm3
0000000142034061  4933d6               xor      rdx, r14
0000000142034064  4533c0               xor      r8d, r8d
0000000142034067  4803d6               add      rdx, rsi
000000014203406a  488bcb               mov      rcx, rbx
000000014203406d  e88e030000           call     0x142034400
0000000142034072  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
0000000142034079  482bc5               sub      rax, rbp
000000014203407c  4933c6               xor      rax, r14
000000014203407f  48893c30             mov      qword ptr [rax + rsi], rdi
0000000142034083  4885ff               test     rdi, rdi
0000000142034086  7423                 je       0x1420340ab
0000000142034088  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
000000014203408f  4533c0               xor      r8d, r8d
0000000142034092  f30f101d4a6af400     movss    xmm3, dword ptr [rip + 0xf46a4a]
000000014203409a  482bd5               sub      rdx, rbp
000000014203409d  4933d6               xor      rdx, r14
00000001420340a0  488bcb               mov      rcx, rbx
00000001420340a3  4803d6               add      rdx, rsi
00000001420340a6  e855030000           call     0x142034400
00000001420340ab  488bcb               mov      rcx, rbx
00000001420340ae  e82d580000           call     0x1420398e0
00000001420340b3  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420340b8  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
00000001420340bd  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001420340c2  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
00000001420340c7  4883c420             add      rsp, 0x20
00000001420340cb  415e                 pop      r14
00000001420340cd  c3                   ret      
