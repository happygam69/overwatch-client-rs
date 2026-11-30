; 0x1424da340..0x1424da3bd linear .pdata disassembly
00000001424da340  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424da345  57                   push     rdi
00000001424da346  4883ec20             sub      rsp, 0x20
00000001424da34a  33ff                 xor      edi, edi
00000001424da34c  0f57c0               xorps    xmm0, xmm0
00000001424da34f  488939               mov      qword ptr [rcx], rdi
00000001424da352  488bd9               mov      rbx, rcx
00000001424da355  0f114108             movups   xmmword ptr [rcx + 8], xmm0
00000001424da359  48897918             mov      qword ptr [rcx + 0x18], rdi
00000001424da35d  48897920             mov      qword ptr [rcx + 0x20], rdi
00000001424da361  48897928             mov      qword ptr [rcx + 0x28], rdi
00000001424da365  48897930             mov      qword ptr [rcx + 0x30], rdi
00000001424da369  40887938             mov      byte ptr [rcx + 0x38], dil
00000001424da36d  4883c140             add      rcx, 0x40
00000001424da371  e8ea780400           call     0x142521c60
00000001424da376  488bc3               mov      rax, rbx
00000001424da379  897b48               mov      dword ptr [rbx + 0x48], edi
00000001424da37c  48897b50             mov      qword ptr [rbx + 0x50], rdi
00000001424da380  897b58               mov      dword ptr [rbx + 0x58], edi
00000001424da383  48897b5c             mov      qword ptr [rbx + 0x5c], rdi
00000001424da387  48897b6c             mov      qword ptr [rbx + 0x6c], rdi
00000001424da38b  48897b74             mov      qword ptr [rbx + 0x74], rdi
00000001424da38f  48897b7c             mov      qword ptr [rbx + 0x7c], rdi
00000001424da393  4889bb88000000       mov      qword ptr [rbx + 0x88], rdi
00000001424da39a  4088bb90000000       mov      byte ptr [rbx + 0x90], dil
00000001424da3a1  4889bb98000000       mov      qword ptr [rbx + 0x98], rdi
00000001424da3a8  c783a0000000ffffffff mov      dword ptr [rbx + 0xa0], 0xffffffff
00000001424da3b2  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424da3b7  4883c420             add      rsp, 0x20
00000001424da3bb  5f                   pop      rdi
00000001424da3bc  c3                   ret      
