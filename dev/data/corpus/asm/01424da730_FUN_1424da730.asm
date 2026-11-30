; 0x1424da730..0x1424da905 linear .pdata disassembly
00000001424da730  48895c2418           mov      qword ptr [rsp + 0x18], rbx
00000001424da735  4c894c2420           mov      qword ptr [rsp + 0x20], r9
00000001424da73a  4889542410           mov      qword ptr [rsp + 0x10], rdx
00000001424da73f  55                   push     rbp
00000001424da740  56                   push     rsi
00000001424da741  57                   push     rdi
00000001424da742  4154                 push     r12
00000001424da744  4155                 push     r13
00000001424da746  4156                 push     r14
00000001424da748  4157                 push     r15
00000001424da74a  4883ec20             sub      rsp, 0x20
00000001424da74e  0fb6695e             movzx    ebp, byte ptr [rcx + 0x5e]
00000001424da752  4c8bca               mov      r9, rdx
00000001424da755  448b7178             mov      r14d, dword ptr [rcx + 0x78]
00000001424da759  4c8bf9               mov      r15, rcx
00000001424da75c  450fb6e8             movzx    r13d, r8b
00000001424da760  413bed               cmp      ebp, r13d
00000001424da763  418bc5               mov      eax, r13d
00000001424da766  0f42c5               cmovb    eax, ebp
00000001424da769  33f6                 xor      esi, esi
00000001424da76b  8bfe                 mov      edi, esi
00000001424da76d  4585f6               test     r14d, r14d
00000001424da770  7448                 je       0x1424da7ba
00000001424da772  4c8ba188000000       mov      r12, qword ptr [rcx + 0x88]
00000001424da779  448bc0               mov      r8d, eax
00000001424da77c  4c89442460           mov      qword ptr [rsp + 0x60], r8
00000001424da781  418d043e             lea      eax, [r14 + rdi]
00000001424da785  99                   cdq      
00000001424da786  2bc2                 sub      eax, edx
00000001424da788  498bd1               mov      rdx, r9
00000001424da78b  d1f8                 sar      eax, 1
00000001424da78d  8bd8                 mov      ebx, eax
00000001424da78f  0fafc5               imul     eax, ebp
00000001424da792  4863c8               movsxd   rcx, eax
00000001424da795  4903cc               add      rcx, r12
00000001424da798  e85345a200           call     0x142efecf0
00000001424da79d  85c0                 test     eax, eax
00000001424da79f  7905                 jns      0x1424da7a6
00000001424da7a1  8d7b01               lea      edi, [rbx + 1]
00000001424da7a4  eb05                 jmp      0x1424da7ab
00000001424da7a6  7e14                 jle      0x1424da7bc
00000001424da7a8  448bf3               mov      r14d, ebx
00000001424da7ab  4c8b4c2468           mov      r9, qword ptr [rsp + 0x68]
00000001424da7b0  4c8b442460           mov      r8, qword ptr [rsp + 0x60]
00000001424da7b5  413bfe               cmp      edi, r14d
00000001424da7b8  75c7                 jne      0x1424da781
00000001424da7ba  8bdf                 mov      ebx, edi
00000001424da7bc  85db                 test     ebx, ebx
00000001424da7be  7873                 js       0x1424da833
00000001424da7c0  413b5f78             cmp      ebx, dword ptr [r15 + 0x78]
00000001424da7c4  746d                 je       0x1424da833
00000001424da7c6  8bd3                 mov      edx, ebx
00000001424da7c8  498bcf               mov      rcx, r15
00000001424da7cb  e8c0fdffff           call     0x1424da590
00000001424da7d0  84c0                 test     al, al
00000001424da7d2  7561                 jne      0x1424da835
00000001424da7d4  418b4f74             mov      ecx, dword ptr [r15 + 0x74]
00000001424da7d8  8bfe                 mov      edi, esi
00000001424da7da  418b6f60             mov      ebp, dword ptr [r15 + 0x60]
00000001424da7de  8bc1                 mov      eax, ecx
00000001424da7e0  0fafc3               imul     eax, ebx
00000001424da7e3  2be8                 sub      ebp, eax
00000001424da7e5  410fb6475e           movzx    eax, byte ptr [r15 + 0x5e]
00000001424da7ea  3bcd                 cmp      ecx, ebp
00000001424da7ec  0f42e9               cmovb    ebp, ecx
00000001424da7ef  413bc5               cmp      eax, r13d
00000001424da7f2  440f42e8             cmovb    r13d, eax
00000001424da7f6  85ed                 test     ebp, ebp
00000001424da7f8  7439                 je       0x1424da833
00000001424da7fa  4d8bb798000000       mov      r14, qword ptr [r15 + 0x98]
00000001424da801  458b6770             mov      r12d, dword ptr [r15 + 0x70]
00000001424da805  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001424da810  488b542468           mov      rdx, qword ptr [rsp + 0x68]
00000001424da815  418bdc               mov      ebx, r12d
00000001424da818  0fafdf               imul     ebx, edi
00000001424da81b  4d8bc5               mov      r8, r13
00000001424da81e  4903de               add      rbx, r14
00000001424da821  488bcb               mov      rcx, rbx
00000001424da824  e8c744a200           call     0x142efecf0
00000001424da829  85c0                 test     eax, eax
00000001424da82b  741d                 je       0x1424da84a
00000001424da82d  ffc7                 inc      edi
00000001424da82f  3bfd                 cmp      edi, ebp
00000001424da831  72dd                 jb       0x1424da810
00000001424da833  b006                 mov      al, 6
00000001424da835  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
00000001424da83a  4883c420             add      rsp, 0x20
00000001424da83e  415f                 pop      r15
00000001424da840  415e                 pop      r14
00000001424da842  415d                 pop      r13
00000001424da844  415c                 pop      r12
00000001424da846  5f                   pop      rdi
00000001424da847  5e                   pop      rsi
00000001424da848  5d                   pop      rbp
00000001424da849  c3                   ret      
00000001424da84a  488bac2488000000     mov      rbp, qword ptr [rsp + 0x88]
00000001424da852  4885ed               test     rbp, rbp
00000001424da855  743a                 je       0x1424da891
00000001424da857  410fb64f5e           movzx    ecx, byte ptr [r15 + 0x5e]
00000001424da85c  bf10000000           mov      edi, 0x10
00000001424da861  403acf               cmp      cl, dil
00000001424da864  8bc1                 mov      eax, ecx
00000001424da866  488bd3               mov      rdx, rbx
00000001424da869  488bcd               mov      rcx, rbp
00000001424da86c  0f47c7               cmova    eax, edi
00000001424da86f  440fb6f0             movzx    r14d, al
00000001424da873  458bc6               mov      r8d, r14d
00000001424da876  e8353aa200           call     0x142efe2b0
00000001424da87b  443af7               cmp      r14b, dil
00000001424da87e  7311                 jae      0x1424da891
00000001424da880  492bfe               sub      rdi, r14
00000001424da883  498d0c2e             lea      rcx, [r14 + rbp]
00000001424da887  4c8bc7               mov      r8, rdi
00000001424da88a  33d2                 xor      edx, edx
00000001424da88c  e8bf40a200           call     0x142efe950
00000001424da891  410fb6475e           movzx    eax, byte ptr [r15 + 0x5e]
00000001424da896  4c8b8c2480000000     mov      r9, qword ptr [rsp + 0x80]
00000001424da89e  4803d8               add      rbx, rax
00000001424da8a1  418931               mov      dword ptr [r9], esi
00000001424da8a4  410fb6575d           movzx    edx, byte ptr [r15 + 0x5d]
00000001424da8a9  80ea01               sub      dl, 1
00000001424da8ac  7820                 js       0x1424da8ce
00000001424da8ae  448bc6               mov      r8d, esi
00000001424da8b1  0fb603               movzx    eax, byte ptr [rbx]
00000001424da8b4  48ffc3               inc      rbx
00000001424da8b7  0fbeca               movsx    ecx, dl
00000001424da8ba  c1e103               shl      ecx, 3
00000001424da8bd  48d3e0               shl      rax, cl
00000001424da8c0  410bc0               or       eax, r8d
00000001424da8c3  80ea01               sub      dl, 1
00000001424da8c6  418901               mov      dword ptr [r9], eax
00000001424da8c9  448bc0               mov      r8d, eax
00000001424da8cc  79e3                 jns      0x1424da8b1
00000001424da8ce  4c8b442478           mov      r8, qword ptr [rsp + 0x78]
00000001424da8d3  498930               mov      qword ptr [r8], rsi
00000001424da8d6  410fb6575c           movzx    edx, byte ptr [r15 + 0x5c]
00000001424da8db  80ea01               sub      dl, 1
00000001424da8de  781e                 js       0x1424da8fe
00000001424da8e0  0fb603               movzx    eax, byte ptr [rbx]
00000001424da8e3  488d5b01             lea      rbx, [rbx + 1]
00000001424da8e7  0fbeca               movsx    ecx, dl
00000001424da8ea  c1e103               shl      ecx, 3
00000001424da8ed  48d3e0               shl      rax, cl
00000001424da8f0  480bc6               or       rax, rsi
00000001424da8f3  80ea01               sub      dl, 1
00000001424da8f6  498900               mov      qword ptr [r8], rax
00000001424da8f9  488bf0               mov      rsi, rax
00000001424da8fc  79e2                 jns      0x1424da8e0
00000001424da8fe  32c0                 xor      al, al
00000001424da900  e930ffffff           jmp      0x1424da835
