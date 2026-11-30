; 0x142046ae0..0x142046bcf linear .pdata disassembly
0000000142046ae0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142046ae5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142046aea  57                   push     rdi
0000000142046aeb  4883ec20             sub      rsp, 0x20
0000000142046aef  8bfa                 mov      edi, edx
0000000142046af1  33f6                 xor      esi, esi
0000000142046af3  488b9120010000       mov      rdx, qword ptr [rcx + 0x120]
0000000142046afa  488bd9               mov      rbx, rcx
0000000142046afd  4885d2               test     rdx, rdx
0000000142046b00  7426                 je       0x142046b28
0000000142046b02  488d8130010000       lea      rax, [rcx + 0x130]
0000000142046b09  483bd0               cmp      rdx, rax
0000000142046b0c  740c                 je       0x142046b1a
0000000142046b0e  488d0d03b29b01       lea      rcx, [rip + 0x19bb203]
0000000142046b15  e8761653fe           call     0x140578190
0000000142046b1a  4889b320010000       mov      qword ptr [rbx + 0x120], rsi
0000000142046b21  4889b328010000       mov      qword ptr [rbx + 0x128], rsi
0000000142046b28  488b93c8000000       mov      rdx, qword ptr [rbx + 0xc8]
0000000142046b2f  4885d2               test     rdx, rdx
0000000142046b32  7425                 je       0x142046b59
0000000142046b34  39b3d4000000         cmp      dword ptr [rbx + 0xd4], esi
0000000142046b3a  7c1d                 jl       0x142046b59
0000000142046b3c  488d0dd5b19b01       lea      rcx, [rip + 0x19bb1d5]
0000000142046b43  e8481653fe           call     0x140578190
0000000142046b48  81a3d400000000000080 and      dword ptr [rbx + 0xd4], 0x80000000
0000000142046b52  4889b3c8000000       mov      qword ptr [rbx + 0xc8], rsi
0000000142046b59  89b3d0000000         mov      dword ptr [rbx + 0xd0], esi
0000000142046b5f  488b93b8000000       mov      rdx, qword ptr [rbx + 0xb8]
0000000142046b66  4885d2               test     rdx, rdx
0000000142046b69  7425                 je       0x142046b90
0000000142046b6b  39b3c4000000         cmp      dword ptr [rbx + 0xc4], esi
0000000142046b71  7c1d                 jl       0x142046b90
0000000142046b73  488d0d9eb19b01       lea      rcx, [rip + 0x19bb19e]
0000000142046b7a  e8111653fe           call     0x140578190
0000000142046b7f  81a3c400000000000080 and      dword ptr [rbx + 0xc4], 0x80000000
0000000142046b89  4889b3b8000000       mov      qword ptr [rbx + 0xb8], rsi
0000000142046b90  488d055969f300       lea      rax, [rip + 0xf36959]
0000000142046b97  89b3c0000000         mov      dword ptr [rbx + 0xc0], esi
0000000142046b9d  488bcb               mov      rcx, rbx
0000000142046ba0  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142046ba4  e8870f50fe           call     0x140547b30
0000000142046ba9  40f6c701             test     dil, 1
0000000142046bad  740d                 je       0x142046bbc
0000000142046baf  ba40010000           mov      edx, 0x140
0000000142046bb4  488bcb               mov      rcx, rbx
0000000142046bb7  e8d493b6ff           call     0x141baff90
0000000142046bbc  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142046bc1  488bc3               mov      rax, rbx
0000000142046bc4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142046bc9  4883c420             add      rsp, 0x20
0000000142046bcd  5f                   pop      rdi
0000000142046bce  c3                   ret      
