; 0x1424da3e0..0x1424da4b6 linear .pdata disassembly
00000001424da3e0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424da3e5  57                   push     rdi
00000001424da3e6  4883ec70             sub      rsp, 0x70
00000001424da3ea  33ff                 xor      edi, edi
00000001424da3ec  488bd9               mov      rbx, rcx
00000001424da3ef  488939               mov      qword ptr [rcx], rdi
00000001424da3f2  0f1005178cf900       movups   xmm0, xmmword ptr [rip + 0xf98c17]
00000001424da3f9  48897918             mov      qword ptr [rcx + 0x18], rdi
00000001424da3fd  48897920             mov      qword ptr [rcx + 0x20], rdi
00000001424da401  0f114108             movups   xmmword ptr [rcx + 8], xmm0
00000001424da405  48897928             mov      qword ptr [rcx + 0x28], rdi
00000001424da409  48897930             mov      qword ptr [rcx + 0x30], rdi
00000001424da40d  4883c140             add      rcx, 0x40
00000001424da411  e85a780400           call     0x142521c70
00000001424da416  488b5350             mov      rdx, qword ptr [rbx + 0x50]
00000001424da41a  897b48               mov      dword ptr [rbx + 0x48], edi
00000001424da41d  4885d2               test     rdx, rdx
00000001424da420  7428                 je       0x1424da44a
00000001424da422  488b059f595d01       mov      rax, qword ptr [rip + 0x15d599f]
00000001424da429  4533c9               xor      r9d, r9d
00000001424da42c  488b0d9d595d01       mov      rcx, qword ptr [rip + 0x15d599d]
00000001424da433  4533c0               xor      r8d, r8d
00000001424da436  897c2430             mov      dword ptr [rsp + 0x30], edi
00000001424da43a  48897c2428           mov      qword ptr [rsp + 0x28], rdi
00000001424da43f  40887c2420           mov      byte ptr [rsp + 0x20], dil
00000001424da444  ffd0                 call     rax
00000001424da446  48897b50             mov      qword ptr [rbx + 0x50], rdi
00000001424da44a  48897c244c           mov      qword ptr [rsp + 0x4c], rdi
00000001424da44f  48897c245c           mov      qword ptr [rsp + 0x5c], rdi
00000001424da454  897c2440             mov      dword ptr [rsp + 0x40], edi
00000001424da458  48897c2444           mov      qword ptr [rsp + 0x44], rdi
00000001424da45d  0f10442440           movups   xmm0, xmmword ptr [rsp + 0x40]
00000001424da462  48897c2454           mov      qword ptr [rsp + 0x54], rdi
00000001424da467  0f104c2450           movups   xmm1, xmmword ptr [rsp + 0x50]
00000001424da46c  897c2464             mov      dword ptr [rsp + 0x64], edi
00000001424da470  0f114358             movups   xmmword ptr [rbx + 0x58], xmm0
00000001424da474  4889bb88000000       mov      qword ptr [rbx + 0x88], rdi
00000001424da47b  f20f10442460         movsd    xmm0, qword ptr [rsp + 0x60]
00000001424da481  0f114b68             movups   xmmword ptr [rbx + 0x68], xmm1
00000001424da485  4088bb90000000       mov      byte ptr [rbx + 0x90], dil
00000001424da48c  f20f114378           movsd    qword ptr [rbx + 0x78], xmm0
00000001424da491  89bb80000000         mov      dword ptr [rbx + 0x80], edi
00000001424da497  4889bb98000000       mov      qword ptr [rbx + 0x98], rdi
00000001424da49e  c783a0000000ffffffff mov      dword ptr [rbx + 0xa0], 0xffffffff
00000001424da4a8  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
00000001424da4b0  4883c470             add      rsp, 0x70
00000001424da4b4  5f                   pop      rdi
00000001424da4b5  c3                   ret      
