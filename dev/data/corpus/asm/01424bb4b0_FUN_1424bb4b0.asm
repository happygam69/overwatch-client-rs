; 0x1424bb4b0..0x1424bb59d linear .pdata disassembly
00000001424bb4b0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424bb4b5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424bb4ba  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424bb4bf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
00000001424bb4c4  4156                 push     r14
00000001424bb4c6  4883ec20             sub      rsp, 0x20
00000001424bb4ca  488d9970010000       lea      rbx, [rcx + 0x170]
00000001424bb4d1  418be8               mov      ebp, r8d
00000001424bb4d4  488bf9               mov      rdi, rcx
00000001424bb4d7  418bf1               mov      esi, r9d
00000001424bb4da  488bcb               mov      rcx, rbx
00000001424bb4dd  4c8bf2               mov      r14, rdx
00000001424bb4e0  e83b971d00           call     0x142694c20
00000001424bb4e5  4c8b4f20             mov      r9, qword ptr [rdi + 0x20]
00000001424bb4e9  8bc6                 mov      eax, esi
00000001424bb4eb  c1e810               shr      eax, 0x10
00000001424bb4ee  33c6                 xor      eax, esi
00000001424bb4f0  69c86bcaeb85         imul     ecx, eax, 0x85ebca6b
00000001424bb4f6  4d85c9               test     r9, r9
00000001424bb4f9  744e                 je       0x1424bb549
00000001424bb4fb  8bc1                 mov      eax, ecx
00000001424bb4fd  c1e80d               shr      eax, 0xd
00000001424bb500  33c1                 xor      eax, ecx
00000001424bb502  69c035aeb2c2         imul     eax, eax, 0xc2b2ae35
00000001424bb508  8bc8                 mov      ecx, eax
00000001424bb50a  8bd0                 mov      edx, eax
00000001424bb50c  48c1ea10             shr      rdx, 0x10
00000001424bb510  4833d1               xor      rdx, rcx
00000001424bb513  8b4f40               mov      ecx, dword ptr [rdi + 0x40]
00000001424bb516  ffc9                 dec      ecx
00000001424bb518  4823d1               and      rdx, rcx
00000001424bb51b  418b0c91             mov      ecx, dword ptr [r9 + rdx*4]
00000001424bb51f  83f9ff               cmp      ecx, -1
00000001424bb522  7425                 je       0x1424bb549
00000001424bb524  4c8b4728             mov      r8, qword ptr [rdi + 0x28]
00000001424bb528  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424bb530  8bc1                 mov      eax, ecx
00000001424bb532  4803c0               add      rax, rax
00000001424bb535  8bd1                 mov      edx, ecx
00000001424bb537  413934c0             cmp      dword ptr [r8 + rax*8], esi
00000001424bb53b  7434                 je       0x1424bb571
00000001424bb53d  488b4730             mov      rax, qword ptr [rdi + 0x30]
00000001424bb541  8b0c90               mov      ecx, dword ptr [rax + rdx*4]
00000001424bb544  83f9ff               cmp      ecx, -1
00000001424bb547  75e7                 jne      0x1424bb530
00000001424bb549  33ff                 xor      edi, edi
00000001424bb54b  488bcb               mov      rcx, rbx
00000001424bb54e  e8fd961d00           call     0x142694c50
00000001424bb553  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424bb558  488bc7               mov      rax, rdi
00000001424bb55b  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
00000001424bb560  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
00000001424bb565  488b742440           mov      rsi, qword ptr [rsp + 0x40]
00000001424bb56a  4883c420             add      rsp, 0x20
00000001424bb56e  415e                 pop      r14
00000001424bb570  c3                   ret      
00000001424bb571  8bc1                 mov      eax, ecx
00000001424bb573  48c1e004             shl      rax, 4
00000001424bb577  4903c0               add      rax, r8
00000001424bb57a  74cd                 je       0x1424bb549
00000001424bb57c  488b4008             mov      rax, qword ptr [rax + 8]
00000001424bb580  f6400801             test     byte ptr [rax + 8], 1
00000001424bb584  4c8d4010             lea      r8, [rax + 0x10]
00000001424bb588  7503                 jne      0x1424bb58d
00000001424bb58a  4d8b00               mov      r8, qword ptr [r8]
00000001424bb58d  488bd5               mov      rdx, rbp
00000001424bb590  498bce               mov      rcx, r14
00000001424bb593  e8d8f71d00           call     0x14269ad70
00000001424bb598  488bf8               mov      rdi, rax
00000001424bb59b  ebae                 jmp      0x1424bb54b
