; 0x140caf3a0..0x140caf678 linear .pdata disassembly
0000000140caf3a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caf3a5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140caf3aa  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140caf3af  57                   push     rdi
0000000140caf3b0  4154                 push     r12
0000000140caf3b2  4155                 push     r13
0000000140caf3b4  4156                 push     r14
0000000140caf3b6  4157                 push     r15
0000000140caf3b8  4883ec20             sub      rsp, 0x20
0000000140caf3bc  488bf1               mov      rsi, rcx
0000000140caf3bf  4c63e2               movsxd   r12, edx
0000000140caf3c2  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140caf3c5  4c8d7608             lea      r14, [rsi + 8]
0000000140caf3c9  03c9                 add      ecx, ecx
0000000140caf3cb  4d8be8               mov      r13, r8
0000000140caf3ce  4d6306               movsxd   r8, dword ptr [r14]
0000000140caf3d1  d1f9                 sar      ecx, 1
0000000140caf3d3  418d5801             lea      ebx, [r8 + 1]
0000000140caf3d7  3bd9                 cmp      ebx, ecx
0000000140caf3d9  0f8f82010000         jg       0x140caf561
0000000140caf3df  4c8b0e               mov      r9, qword ptr [rsi]
0000000140caf3e2  4969c888010000       imul     rcx, r8, 0x188
0000000140caf3e9  4903c9               add      rcx, r9
0000000140caf3ec  453be0               cmp      r12d, r8d
0000000140caf3ef  0f8d5f010000         jge      0x140caf554
0000000140caf3f5  418d40ff             lea      eax, [r8 - 1]
0000000140caf3f9  4863d0               movsxd   rdx, eax
0000000140caf3fc  4869d288010000       imul     rdx, rdx, 0x188
0000000140caf403  4903d1               add      rdx, r9
0000000140caf406  e80549ffff           call     0x140ca3d10
0000000140caf40b  49630e               movsxd   rcx, dword ptr [r14]
0000000140caf40e  4d8bfc               mov      r15, r12
0000000140caf411  8bc1                 mov      eax, ecx
0000000140caf413  412bc4               sub      eax, r12d
0000000140caf416  ffc8                 dec      eax
0000000140caf418  4869d988010000       imul     rbx, rcx, 0x188
0000000140caf41f  4863e8               movsxd   rbp, eax
0000000140caf422  48031e               add      rbx, qword ptr [rsi]
0000000140caf425  498d042c             lea      rax, [r12 + rbp]
0000000140caf429  4869f888010000       imul     rdi, rax, 0x188
0000000140caf430  48033e               add      rdi, qword ptr [rsi]
0000000140caf433  483bdf               cmp      rbx, rdi
0000000140caf436  0f84cc000000         je       0x140caf508
0000000140caf43c  4885ed               test     rbp, rbp
0000000140caf43f  0f84c3000000         je       0x140caf508
0000000140caf445  4881c359010000       add      rbx, 0x159
0000000140caf44c  4881c759010000       add      rdi, 0x159
0000000140caf453  8b8727fdffff         mov      eax, dword ptr [rdi - 0x2d9]
0000000140caf459  488dbf78feffff       lea      rdi, [rdi - 0x188]
0000000140caf460  488d9b78feffff       lea      rbx, [rbx - 0x188]
0000000140caf467  8983affeffff         mov      dword ptr [rbx - 0x151], eax
0000000140caf46d  488d97cffeffff       lea      rdx, [rdi - 0x131]
0000000140caf474  488b87b7feffff       mov      rax, qword ptr [rdi - 0x149]
0000000140caf47b  488d8bcffeffff       lea      rcx, [rbx - 0x131]
0000000140caf482  488983b7feffff       mov      qword ptr [rbx - 0x149], rax
0000000140caf489  8b87bffeffff         mov      eax, dword ptr [rdi - 0x141]
0000000140caf48f  8983bffeffff         mov      dword ptr [rbx - 0x141], eax
0000000140caf495  8b87c3feffff         mov      eax, dword ptr [rdi - 0x13d]
0000000140caf49b  8983c3feffff         mov      dword ptr [rbx - 0x13d], eax
0000000140caf4a1  8b87c7feffff         mov      eax, dword ptr [rdi - 0x139]
0000000140caf4a7  8983c7feffff         mov      dword ptr [rbx - 0x139], eax
0000000140caf4ad  e8ce51ffff           call     0x140ca4680
0000000140caf4b2  0fb647ff             movzx    eax, byte ptr [rdi - 1]
0000000140caf4b6  8843ff               mov      byte ptr [rbx - 1], al
0000000140caf4b9  0fb607               movzx    eax, byte ptr [rdi]
0000000140caf4bc  8803                 mov      byte ptr [rbx], al
0000000140caf4be  8b4703               mov      eax, dword ptr [rdi + 3]
0000000140caf4c1  894303               mov      dword ptr [rbx + 3], eax
0000000140caf4c4  8b4707               mov      eax, dword ptr [rdi + 7]
0000000140caf4c7  894307               mov      dword ptr [rbx + 7], eax
0000000140caf4ca  8b470b               mov      eax, dword ptr [rdi + 0xb]
0000000140caf4cd  89430b               mov      dword ptr [rbx + 0xb], eax
0000000140caf4d0  8b470f               mov      eax, dword ptr [rdi + 0xf]
0000000140caf4d3  89430f               mov      dword ptr [rbx + 0xf], eax
0000000140caf4d6  8b4713               mov      eax, dword ptr [rdi + 0x13]
0000000140caf4d9  894313               mov      dword ptr [rbx + 0x13], eax
0000000140caf4dc  8b4717               mov      eax, dword ptr [rdi + 0x17]
0000000140caf4df  894317               mov      dword ptr [rbx + 0x17], eax
0000000140caf4e2  8b471b               mov      eax, dword ptr [rdi + 0x1b]
0000000140caf4e5  89431b               mov      dword ptr [rbx + 0x1b], eax
0000000140caf4e8  8b471f               mov      eax, dword ptr [rdi + 0x1f]
0000000140caf4eb  89431f               mov      dword ptr [rbx + 0x1f], eax
0000000140caf4ee  8b4723               mov      eax, dword ptr [rdi + 0x23]
0000000140caf4f1  894323               mov      dword ptr [rbx + 0x23], eax
0000000140caf4f4  8b4727               mov      eax, dword ptr [rdi + 0x27]
0000000140caf4f7  894327               mov      dword ptr [rbx + 0x27], eax
0000000140caf4fa  4883ed01             sub      rbp, 1
0000000140caf4fe  0f854fffffff         jne      0x140caf453
0000000140caf504  4c8d7608             lea      r14, [rsi + 8]
0000000140caf508  488b0e               mov      rcx, qword ptr [rsi]
0000000140caf50b  498d5528             lea      rdx, [r13 + 0x28]
0000000140caf50f  418b4508             mov      eax, dword ptr [r13 + 8]
0000000140caf513  4d69c788010000       imul     r8, r15, 0x188
0000000140caf51a  4189440808           mov      dword ptr [r8 + rcx + 8], eax
0000000140caf51f  498b4510             mov      rax, qword ptr [r13 + 0x10]
0000000140caf523  4989440810           mov      qword ptr [r8 + rcx + 0x10], rax
0000000140caf528  418b4518             mov      eax, dword ptr [r13 + 0x18]
0000000140caf52c  4189440818           mov      dword ptr [r8 + rcx + 0x18], eax
0000000140caf531  418b451c             mov      eax, dword ptr [r13 + 0x1c]
0000000140caf535  418944081c           mov      dword ptr [r8 + rcx + 0x1c], eax
0000000140caf53a  418b4520             mov      eax, dword ptr [r13 + 0x20]
0000000140caf53e  4189440820           mov      dword ptr [r8 + rcx + 0x20], eax
0000000140caf543  4883c128             add      rcx, 0x28
0000000140caf547  4903c8               add      rcx, r8
0000000140caf54a  e83154ffff           call     0x140ca4980
0000000140caf54f  e902010000           jmp      0x140caf656
0000000140caf554  498bd5               mov      rdx, r13
0000000140caf557  e854180000           call     0x140cb0db0
0000000140caf55c  e9f5000000           jmp      0x140caf656
0000000140caf561  85c9                 test     ecx, ecx
0000000140caf563  740d                 je       0x140caf572
0000000140caf565  8bc1                 mov      eax, ecx
0000000140caf567  d1f8                 sar      eax, 1
0000000140caf569  03c8                 add      ecx, eax
0000000140caf56b  3bcb                 cmp      ecx, ebx
0000000140caf56d  0f4ccb               cmovl    ecx, ebx
0000000140caf570  8bd9                 mov      ebx, ecx
0000000140caf572  69d388010000         imul     edx, ebx, 0x188
0000000140caf578  488d0d9927d502       lea      rcx, [rip + 0x2d52799]
0000000140caf57f  41b801000000         mov      r8d, 1
0000000140caf585  e8063ff700           call     0x141c23490
0000000140caf58a  4533ff               xor      r15d, r15d
0000000140caf58d  4c8d7608             lea      r14, [rsi + 8]
0000000140caf591  4885c0               test     rax, rax
0000000140caf594  418bef               mov      ebp, r15d
0000000140caf597  0f45eb               cmovne   ebp, ebx
0000000140caf59a  751a                 jne      0x140caf5b6
0000000140caf59c  448b7e0c             mov      r15d, dword ptr [rsi + 0xc]
0000000140caf5a0  488b06               mov      rax, qword ptr [rsi]
0000000140caf5a3  438d2c3f             lea      ebp, [r15 + r15]
0000000140caf5a7  41c1ef1f             shr      r15d, 0x1f
0000000140caf5ab  d1fd                 sar      ebp, 1
0000000140caf5ad  4885c0               test     rax, rax
0000000140caf5b0  0f84a5000000         je       0x140caf65b
0000000140caf5b6  488b16               mov      rdx, qword ptr [rsi]
0000000140caf5b9  4d8bc4               mov      r8, r12
0000000140caf5bc  488bc8               mov      rcx, rax
0000000140caf5bf  e8bc0d0000           call     0x140cb0380
0000000140caf5c4  4969dc88010000       imul     rbx, r12, 0x188
0000000140caf5cb  498bd5               mov      rdx, r13
0000000140caf5ce  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140caf5d3  488d3c03             lea      rdi, [rbx + rax]
0000000140caf5d7  488bcf               mov      rcx, rdi
0000000140caf5da  e8d1170000           call     0x140cb0db0
0000000140caf5df  418b0e               mov      ecx, dword ptr [r14]
0000000140caf5e2  488b16               mov      rdx, qword ptr [rsi]
0000000140caf5e5  412bcc               sub      ecx, r12d
0000000140caf5e8  4c63c1               movsxd   r8, ecx
0000000140caf5eb  4803d3               add      rdx, rbx
0000000140caf5ee  488d8f88010000       lea      rcx, [rdi + 0x188]
0000000140caf5f5  e8860d0000           call     0x140cb0380
0000000140caf5fa  488b1e               mov      rbx, qword ptr [rsi]
0000000140caf5fd  49630e               movsxd   rcx, dword ptr [r14]
0000000140caf600  4869f988010000       imul     rdi, rcx, 0x188
0000000140caf607  4803fb               add      rdi, rbx
0000000140caf60a  483bdf               cmp      rbx, rdi
0000000140caf60d  741b                 je       0x140caf62a
0000000140caf60f  90                   nop      
0000000140caf610  488b03               mov      rax, qword ptr [rbx]
0000000140caf613  33d2                 xor      edx, edx
0000000140caf615  488bcb               mov      rcx, rbx
0000000140caf618  ff10                 call     qword ptr [rax]
0000000140caf61a  4881c388010000       add      rbx, 0x188
0000000140caf621  483bdf               cmp      rbx, rdi
0000000140caf624  75ea                 jne      0x140caf610
0000000140caf626  4c8d7608             lea      r14, [rsi + 8]
0000000140caf62a  837e0c00             cmp      dword ptr [rsi + 0xc], 0
0000000140caf62e  7c0f                 jl       0x140caf63f
0000000140caf630  488b16               mov      rdx, qword ptr [rsi]
0000000140caf633  488d0dde26d502       lea      rcx, [rip + 0x2d526de]
0000000140caf63a  e8518b8cff           call     0x140578190
0000000140caf63f  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000140caf644  0fbaf51f             btr      ebp, 0x1f
0000000140caf648  41c1e71f             shl      r15d, 0x1f
0000000140caf64c  440bfd               or       r15d, ebp
0000000140caf64f  488906               mov      qword ptr [rsi], rax
0000000140caf652  44897e0c             mov      dword ptr [rsi + 0xc], r15d
0000000140caf656  41ff06               inc      dword ptr [r14]
0000000140caf659  b001                 mov      al, 1
0000000140caf65b  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140caf660  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140caf665  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140caf66a  4883c420             add      rsp, 0x20
0000000140caf66e  415f                 pop      r15
0000000140caf670  415e                 pop      r14
0000000140caf672  415d                 pop      r13
0000000140caf674  415c                 pop      r12
0000000140caf676  5f                   pop      rdi
0000000140caf677  c3                   ret      
