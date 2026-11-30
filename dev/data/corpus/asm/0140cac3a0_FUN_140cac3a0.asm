; 0x140cac3a0..0x140cac55c linear .pdata disassembly
0000000140cac3a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cac3a5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cac3aa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cac3af  57                   push     rdi
0000000140cac3b0  4156                 push     r14
0000000140cac3b2  4157                 push     r15
0000000140cac3b4  4883ec50             sub      rsp, 0x50
0000000140cac3b8  448b8114040000       mov      r8d, dword ptr [rcx + 0x414]
0000000140cac3bf  458bf9               mov      r15d, r9d
0000000140cac3c2  448b5208             mov      r10d, dword ptr [rdx + 8]
0000000140cac3c6  4c8bf2               mov      r14, rdx
0000000140cac3c9  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cac3ce  0f28f2               movaps   xmm6, xmm2
0000000140cac3d1  488bd9               mov      rbx, rcx
0000000140cac3d4  4585c0               test     r8d, r8d
0000000140cac3d7  7e39                 jle      0x140cac412
0000000140cac3d9  33ff                 xor      edi, edi
0000000140cac3db  8bf7                 mov      esi, edi
0000000140cac3dd  0f1f00               nop      dword ptr [rax]
0000000140cac3e0  8b8310040000         mov      eax, dword ptr [rbx + 0x410]
0000000140cac3e6  2bc6                 sub      eax, esi
0000000140cac3e8  7912                 jns      0x140cac3fc
0000000140cac3ea  8b8b00040000         mov      ecx, dword ptr [rbx + 0x400]
0000000140cac3f0  443bc1               cmp      r8d, ecx
0000000140cac3f3  7d05                 jge      0x140cac3fa
0000000140cac3f5  488bc7               mov      rax, rdi
0000000140cac3f8  eb0b                 jmp      0x140cac405
0000000140cac3fa  03c1                 add      eax, ecx
0000000140cac3fc  4898                 cdqe     
0000000140cac3fe  48c1e004             shl      rax, 4
0000000140cac402  4803c3               add      rax, rbx
0000000140cac405  44395008             cmp      dword ptr [rax + 8], r10d
0000000140cac409  762d                 jbe      0x140cac438
0000000140cac40b  ffc6                 inc      esi
0000000140cac40d  413bf0               cmp      esi, r8d
0000000140cac410  7cce                 jl       0x140cac3e0
0000000140cac412  b806000000           mov      eax, 6
0000000140cac417  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000140cac41c  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
0000000140cac421  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000140cac429  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cac42e  4883c450             add      rsp, 0x50
0000000140cac432  415f                 pop      r15
0000000140cac434  415e                 pop      r14
0000000140cac436  5f                   pop      rdi
0000000140cac437  c3                   ret      
0000000140cac438  8b8b34200100         mov      ecx, dword ptr [rbx + 0x12034]
0000000140cac43e  85c9                 test     ecx, ecx
0000000140cac440  7505                 jne      0x140cac447
0000000140cac442  488bef               mov      rbp, rdi
0000000140cac445  eb2e                 jmp      0x140cac475
0000000140cac447  8b8330200100         mov      eax, dword ptr [rbx + 0x12030]
0000000140cac44d  2bc6                 sub      eax, esi
0000000140cac44f  7911                 jns      0x140cac462
0000000140cac451  8b9320200100         mov      edx, dword ptr [rbx + 0x12020]
0000000140cac457  3bca                 cmp      ecx, edx
0000000140cac459  7d05                 jge      0x140cac460
0000000140cac45b  488bef               mov      rbp, rdi
0000000140cac45e  eb15                 jmp      0x140cac475
0000000140cac460  03c2                 add      eax, edx
0000000140cac462  4898                 cdqe     
0000000140cac464  4869e870040000       imul     rbp, rax, 0x470
0000000140cac46b  4881c520040000       add      rbp, 0x420
0000000140cac472  4803eb               add      rbp, rbx
0000000140cac475  4885ed               test     rbp, rbp
0000000140cac478  7498                 je       0x140cac412
0000000140cac47a  498bd6               mov      rdx, r14
0000000140cac47d  488bcd               mov      rcx, rbp
0000000140cac480  e8eb699aff           call     0x140652e70
0000000140cac485  4584ff               test     r15b, r15b
0000000140cac488  7907                 jns      0x140cac491
0000000140cac48a  838d6004000007       or       dword ptr [rbp + 0x460], 7
0000000140cac491  8b9314040000         mov      edx, dword ptr [rbx + 0x414]
0000000140cac497  85d2                 test     edx, edx
0000000140cac499  7505                 jne      0x140cac4a0
0000000140cac49b  488bc7               mov      rax, rdi
0000000140cac49e  eb24                 jmp      0x140cac4c4
0000000140cac4a0  8b8310040000         mov      eax, dword ptr [rbx + 0x410]
0000000140cac4a6  2bc6                 sub      eax, esi
0000000140cac4a8  7911                 jns      0x140cac4bb
0000000140cac4aa  8b8b00040000         mov      ecx, dword ptr [rbx + 0x400]
0000000140cac4b0  3bd1                 cmp      edx, ecx
0000000140cac4b2  7d05                 jge      0x140cac4b9
0000000140cac4b4  488bc7               mov      rax, rdi
0000000140cac4b7  eb0b                 jmp      0x140cac4c4
0000000140cac4b9  03c1                 add      eax, ecx
0000000140cac4bb  4898                 cdqe     
0000000140cac4bd  48c1e004             shl      rax, 4
0000000140cac4c1  4803c3               add      rax, rbx
0000000140cac4c4  f20f1130             movsd    qword ptr [rax], xmm6
0000000140cac4c8  39bb402c0100         cmp      dword ptr [rbx + 0x12c40], edi
0000000140cac4ce  0f8e81000000         jle      0x140cac555
0000000140cac4d4  8b8b542c0100         mov      ecx, dword ptr [rbx + 0x12c54]
0000000140cac4da  85c9                 test     ecx, ecx
0000000140cac4dc  743c                 je       0x140cac51a
0000000140cac4de  8b83502c0100         mov      eax, dword ptr [rbx + 0x12c50]
0000000140cac4e4  2bc7                 sub      eax, edi
0000000140cac4e6  790c                 jns      0x140cac4f4
0000000140cac4e8  8b93402c0100         mov      edx, dword ptr [rbx + 0x12c40]
0000000140cac4ee  3bca                 cmp      ecx, edx
0000000140cac4f0  7c28                 jl       0x140cac51a
0000000140cac4f2  03c2                 add      eax, edx
0000000140cac4f4  4898                 cdqe     
0000000140cac4f6  488d3440             lea      rsi, [rax + rax*2]
0000000140cac4fa  48c1e604             shl      rsi, 4
0000000140cac4fe  4881c640200100       add      rsi, 0x12040
0000000140cac505  4803f3               add      rsi, rbx
0000000140cac508  7410                 je       0x140cac51a
0000000140cac50a  f20f104620           movsd    xmm0, qword ptr [rsi + 0x20]
0000000140cac50f  e83c52fcff           call     0x140c71750
0000000140cac514  413b4608             cmp      eax, dword ptr [r14 + 8]
0000000140cac518  7411                 je       0x140cac52b
0000000140cac51a  ffc7                 inc      edi
0000000140cac51c  3bbb402c0100         cmp      edi, dword ptr [rbx + 0x12c40]
0000000140cac522  7cb0                 jl       0x140cac4d4
0000000140cac524  33c0                 xor      eax, eax
0000000140cac526  e9ecfeffff           jmp      0x140cac417
0000000140cac52b  488d542420           lea      rdx, [rsp + 0x20]
0000000140cac530  498bce               mov      rcx, r14
0000000140cac533  e848dcfeff           call     0x140c9a180
0000000140cac538  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cac53d  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000140cac542  0f1106               movups   xmmword ptr [rsi], xmm0
0000000140cac545  0f114e10             movups   xmmword ptr [rsi + 0x10], xmm1
0000000140cac549  f20f117620           movsd    qword ptr [rsi + 0x20], xmm6
0000000140cac54e  418b460c             mov      eax, dword ptr [r14 + 0xc]
0000000140cac552  894628               mov      dword ptr [rsi + 0x28], eax
0000000140cac555  33c0                 xor      eax, eax
0000000140cac557  e9bbfeffff           jmp      0x140cac417
