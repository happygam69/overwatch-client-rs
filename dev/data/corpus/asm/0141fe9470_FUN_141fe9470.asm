; 0x141fe9470..0x141fe9a82 linear .pdata disassembly
0000000141fe9470  4055                 push     rbp
0000000141fe9472  53                   push     rbx
0000000141fe9473  56                   push     rsi
0000000141fe9474  57                   push     rdi
0000000141fe9475  4154                 push     r12
0000000141fe9477  4155                 push     r13
0000000141fe9479  4156                 push     r14
0000000141fe947b  4157                 push     r15
0000000141fe947d  488bec               mov      rbp, rsp
0000000141fe9480  4883ec78             sub      rsp, 0x78
0000000141fe9484  4c8bf1               mov      r14, rcx
0000000141fe9487  8b8960020000         mov      ecx, dword ptr [rcx + 0x260]
0000000141fe948d  85c9                 test     ecx, ecx
0000000141fe948f  0f8f2e050000         jg       0x141fe99c3
0000000141fe9495  8b158d002402         mov      edx, dword ptr [rip + 0x224008d]
0000000141fe949b  4533ed               xor      r13d, r13d
0000000141fe949e  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000141fe94a7  8b7d48               mov      edi, dword ptr [rbp + 0x48]
0000000141fe94aa  488d04d0             lea      rax, [rax + rdx*8]
0000000141fe94ae  488945d8             mov      qword ptr [rbp - 0x28], rax
0000000141fe94b2  49638658020000       movsxd   rax, dword ptr [r14 + 0x258]
0000000141fe94b9  413b4648             cmp      eax, dword ptr [r14 + 0x48]
0000000141fe94bd  0f8d37050000         jge      0x141fe99fa
0000000141fe94c3  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe94c7  498b4640             mov      rax, qword ptr [r14 + 0x40]
0000000141fe94cb  440fb664c811         movzx    r12d, byte ptr [rax + rcx*8 + 0x11]
0000000141fe94d1  488d14c8             lea      rdx, [rax + rcx*8]
0000000141fe94d5  418bc4               mov      eax, r12d
0000000141fe94d8  450fb6cc             movzx    r9d, r12b
0000000141fe94dc  c1e803               shr      eax, 3
0000000141fe94df  458bc4               mov      r8d, r12d
0000000141fe94e2  2401                 and      al, 1
0000000141fe94e4  41d1e8               shr      r8d, 1
0000000141fe94e7  8945cc               mov      dword ptr [rbp - 0x34], eax
0000000141fe94ea  4180e101             and      r9b, 1
0000000141fe94ee  488b02               mov      rax, qword ptr [rdx]
0000000141fe94f1  4183e001             and      r8d, 1
0000000141fe94f5  41c1ec04             shr      r12d, 4
0000000141fe94f9  4180e401             and      r12b, 1
0000000141fe94fd  44894dc8             mov      dword ptr [rbp - 0x38], r9d
0000000141fe9501  8b18                 mov      ebx, dword ptr [rax]
0000000141fe9503  4883c004             add      rax, 4
0000000141fe9507  ff420c               inc      dword ptr [rdx + 0xc]
0000000141fe950a  488902               mov      qword ptr [rdx], rax
0000000141fe950d  8bc3                 mov      eax, ebx
0000000141fe950f  c1e81a               shr      eax, 0x1a
0000000141fe9512  83e010               and      eax, 0x10
0000000141fe9515  895dd0               mov      dword ptr [rbp - 0x30], ebx
0000000141fe9518  0fbae31e             bt       ebx, 0x1e
0000000141fe951c  7307                 jae      0x141fe9525
0000000141fe951e  41ff8658020000       inc      dword ptr [r14 + 0x258]
0000000141fe9525  f6421104             test     byte ptr [rdx + 0x11], 4
0000000141fe9529  8bcb                 mov      ecx, ebx
0000000141fe952b  7419                 je       0x141fe9546
0000000141fe952d  0fb64a10             movzx    ecx, byte ptr [rdx + 0x10]
0000000141fe9531  0bc8                 or       ecx, eax
0000000141fe9533  8bc3                 mov      eax, ebx
0000000141fe9535  c1e11a               shl      ecx, 0x1a
0000000141fe9538  25ffffff03           and      eax, 0x3ffffff
0000000141fe953d  8bd9                 mov      ebx, ecx
0000000141fe953f  0bd8                 or       ebx, eax
0000000141fe9541  895dd0               mov      dword ptr [rbp - 0x30], ebx
0000000141fe9544  8bcb                 mov      ecx, ebx
0000000141fe9546  8bc1                 mov      eax, ecx
0000000141fe9548  2500000010           and      eax, 0x10000000
0000000141fe954d  4584c0               test     r8b, r8b
0000000141fe9550  750c                 jne      0x141fe955e
0000000141fe9552  0fbae11d             bt       ecx, 0x1d
0000000141fe9556  7206                 jb       0x141fe955e
0000000141fe9558  44884548             mov      byte ptr [rbp + 0x48], r8b
0000000141fe955c  eb0c                 jmp      0x141fe956a
0000000141fe955e  c6454801             mov      byte ptr [rbp + 0x48], 1
0000000141fe9562  85c0                 test     eax, eax
0000000141fe9564  0f844a040000         je       0x141fe99b4
0000000141fe956a  4584c9               test     r9b, r9b
0000000141fe956d  740e                 je       0x141fe957d
0000000141fe956f  85c0                 test     eax, eax
0000000141fe9571  450fb6c9             movzx    r9d, r9b
0000000141fe9575  450f44cd             cmove    r9d, r13d
0000000141fe9579  44894dc8             mov      dword ptr [rbp - 0x38], r9d
0000000141fe957d  4d8b3e               mov      r15, qword ptr [r14]
0000000141fe9580  488d75d0             lea      rsi, [rbp - 0x30]
0000000141fe9584  0f1f4000             nop      dword ptr [rax]
0000000141fe9588  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe9590  8b06                 mov      eax, dword ptr [rsi]
0000000141fe9592  8bf0                 mov      esi, eax
0000000141fe9594  418b4f50             mov      ecx, dword ptr [r15 + 0x50]
0000000141fe9598  25ffffff03           and      eax, 0x3ffffff
0000000141fe959d  3bc1                 cmp      eax, ecx
0000000141fe959f  730c                 jae      0x141fe95ad
0000000141fe95a1  81e6ffffff03         and      esi, 0x3ffffff
0000000141fe95a7  49037758             add      rsi, qword ptr [r15 + 0x58]
0000000141fe95ab  eb15                 jmp      0x141fe95c2
0000000141fe95ad  2bc1                 sub      eax, ecx
0000000141fe95af  488d55d4             lea      rdx, [rbp - 0x2c]
0000000141fe95b3  498d4f10             lea      rcx, [r15 + 0x10]
0000000141fe95b7  8945d4               mov      dword ptr [rbp - 0x2c], eax
0000000141fe95ba  e8a1e3ffff           call     0x141fe7960
0000000141fe95bf  488bf0               mov      rsi, rax
0000000141fe95c2  f6460810             test     byte ptr [rsi + 8], 0x10
0000000141fe95c6  75c8                 jne      0x141fe9590
0000000141fe95c8  4584e4               test     r12b, r12b
0000000141fe95cb  0f84e8000000         je       0x141fe96b9
0000000141fe95d1  4c8b1e               mov      r11, qword ptr [rsi]
0000000141fe95d4  48b9000000000000ffff movabs   rcx, 0xffff000000000000
0000000141fe95de  498bc3               mov      rax, r11
0000000141fe95e1  4823c1               and      rax, rcx
0000000141fe95e4  48c1e004             shl      rax, 4
0000000141fe95e8  488bc8               mov      rcx, rax
0000000141fe95eb  48d1e9               shr      rcx, 1
0000000141fe95ee  488d1400             lea      rdx, [rax + rax]
0000000141fe95f2  48b8aaaaaaaaaaaaaaaa movabs   rax, 0xaaaaaaaaaaaaaaaa
0000000141fe95fc  4833d1               xor      rdx, rcx
0000000141fe95ff  4823d0               and      rdx, rax
0000000141fe9602  4833d1               xor      rdx, rcx
0000000141fe9605  488bc2               mov      rax, rdx
0000000141fe9608  48c1e802             shr      rax, 2
0000000141fe960c  488d0c9500000000     lea      rcx, [rdx*4]
0000000141fe9614  48bacccccccccccccccc movabs   rdx, 0xcccccccccccccccc
0000000141fe961e  4833c8               xor      rcx, rax
0000000141fe9621  4823ca               and      rcx, rdx
0000000141fe9624  48baf0f0f0f0f0f0f0f0 movabs   rdx, 0xf0f0f0f0f0f0f0f0
0000000141fe962e  4833c8               xor      rcx, rax
0000000141fe9631  488bc1               mov      rax, rcx
0000000141fe9634  48c1e104             shl      rcx, 4
0000000141fe9638  48c1e804             shr      rax, 4
0000000141fe963c  4833c8               xor      rcx, rax
0000000141fe963f  4823ca               and      rcx, rdx
0000000141fe9642  4833c8               xor      rcx, rax
0000000141fe9645  480fc9               bswap    rcx
0000000141fe9648  ffc1                 inc      ecx
0000000141fe964a  33f9                 xor      edi, ecx
0000000141fe964c  81e700f0ffff         and      edi, 0xfffff000
0000000141fe9652  33f9                 xor      edi, ecx
0000000141fe9654  8bc7                 mov      eax, edi
0000000141fe9656  25ff0f0000           and      eax, 0xfff
0000000141fe965b  3d9c000000           cmp      eax, 0x9c
0000000141fe9660  7457                 je       0x141fe96b9
0000000141fe9662  4d635618             movsxd   r10, dword ptr [r14 + 0x18]
0000000141fe9666  32c0                 xor      al, al
0000000141fe9668  4d8bcd               mov      r9, r13
0000000141fe966b  4d85d2               test     r10, r10
0000000141fe966e  0f8e40030000         jle      0x141fe99b4
0000000141fe9674  4d8bc5               mov      r8, r13
0000000141fe9677  84c0                 test     al, al
0000000141fe9679  753e                 jne      0x141fe96b9
0000000141fe967b  498b4e10             mov      rcx, qword ptr [r14 + 0x10]
0000000141fe967f  4e395c0108           cmp      qword ptr [rcx + r8 + 8], r11
0000000141fe9684  751d                 jne      0x141fe96a3
0000000141fe9686  428b540118           mov      edx, dword ptr [rcx + r8 + 0x18]
0000000141fe968b  8bc2                 mov      eax, edx
0000000141fe968d  423344011c           xor      eax, dword ptr [rcx + r8 + 0x1c]
0000000141fe9692  a9ffffff03           test     eax, 0x3ffffff
0000000141fe9697  750a                 jne      0x141fe96a3
0000000141fe9699  0fbae21a             bt       edx, 0x1a
0000000141fe969d  7304                 jae      0x141fe96a3
0000000141fe969f  b001                 mov      al, 1
0000000141fe96a1  eb02                 jmp      0x141fe96a5
0000000141fe96a3  32c0                 xor      al, al
0000000141fe96a5  49ffc1               inc      r9
0000000141fe96a8  4983c020             add      r8, 0x20
0000000141fe96ac  4d3bca               cmp      r9, r10
0000000141fe96af  7cc6                 jl       0x141fe9677
0000000141fe96b1  84c0                 test     al, al
0000000141fe96b3  0f84fb020000         je       0x141fe99b4
0000000141fe96b9  41895e3a             mov      dword ptr [r14 + 0x3a], ebx
0000000141fe96bd  f20f1006             movsd    xmm0, qword ptr [rsi]
0000000141fe96c1  f2410f114630         movsd    qword ptr [r14 + 0x30], xmm0
0000000141fe96c7  0fb74608             movzx    eax, word ptr [rsi + 8]
0000000141fe96cb  6641894638           mov      word ptr [r14 + 0x38], ax
0000000141fe96d0  440fb7e8             movzx    r13d, ax
0000000141fe96d4  488b45d8             mov      rax, qword ptr [rbp - 0x28]
0000000141fe96d8  4183e504             and      r13d, 4
0000000141fe96dc  b950000000           mov      ecx, 0x50
0000000141fe96e1  488b00               mov      rax, qword ptr [rax]
0000000141fe96e4  8b0401               mov      eax, dword ptr [rcx + rax]
0000000141fe96e7  39057b001d02         cmp      dword ptr [rip + 0x21d007b], eax
0000000141fe96ed  0f8f19030000         jg       0x141fe9a0c
0000000141fe96f3  498b4630             mov      rax, qword ptr [r14 + 0x30]
0000000141fe96f7  48b9000000000080ffff movabs   rcx, 0xffff800000000000
0000000141fe9701  4823c1               and      rax, rcx
0000000141fe9704  483b0555001d02       cmp      rax, qword ptr [rip + 0x21d0055]
0000000141fe970b  410fb74638           movzx    eax, word ptr [r14 + 0x38]
0000000141fe9710  0f94c1               sete     cl
0000000141fe9713  448be0               mov      r12d, eax
0000000141fe9716  41f7463a0000000c     test     dword ptr [r14 + 0x3a], 0xc000000
0000000141fe971e  410f94c1             sete     r9b
0000000141fe9722  4183e408             and      r12d, 8
0000000141fe9726  85db                 test     ebx, ebx
0000000141fe9728  7908                 jns      0x141fe9732
0000000141fe972a  84c0                 test     al, al
0000000141fe972c  7804                 js       0x141fe9732
0000000141fe972e  b001                 mov      al, 1
0000000141fe9730  eb02                 jmp      0x141fe9734
0000000141fe9732  32c0                 xor      al, al
0000000141fe9734  4585e4               test     r12d, r12d
0000000141fe9737  7409                 je       0x141fe9742
0000000141fe9739  84c0                 test     al, al
0000000141fe973b  7505                 jne      0x141fe9742
0000000141fe973d  41b701               mov      r15b, 1
0000000141fe9740  eb03                 jmp      0x141fe9745
0000000141fe9742  4532ff               xor      r15b, r15b
0000000141fe9745  4585ed               test     r13d, r13d
0000000141fe9748  0f84b1000000         je       0x141fe97ff
0000000141fe974e  440fb64548           movzx    r8d, byte ptr [rbp + 0x48]
0000000141fe9753  488d4560             lea      rax, [rbp + 0x60]
0000000141fe9757  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000141fe975c  488bd6               mov      rdx, rsi
0000000141fe975f  488d4558             lea      rax, [rbp + 0x58]
0000000141fe9763  498bce               mov      rcx, r14
0000000141fe9766  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141fe976b  e8200f0000           call     0x141fea690
0000000141fe9770  0fb64558             movzx    eax, byte ptr [rbp + 0x58]
0000000141fe9774  84c0                 test     al, al
0000000141fe9776  7509                 jne      0x141fe9781
0000000141fe9778  384560               cmp      byte ptr [rbp + 0x60], al
0000000141fe977b  0f8430020000         je       0x141fe99b1
0000000141fe9781  4422f8               and      r15b, al
0000000141fe9784  41837e1800           cmp      dword ptr [r14 + 0x18], 0
0000000141fe9789  448b6dcc             mov      r13d, dword ptr [rbp - 0x34]
0000000141fe978d  7e4c                 jle      0x141fe97db
0000000141fe978f  41f6463802           test     byte ptr [r14 + 0x38], 2
0000000141fe9794  7445                 je       0x141fe97db
0000000141fe9796  488d4550             lea      rax, [rbp + 0x50]
0000000141fe979a  c6455000             mov      byte ptr [rbp + 0x50], 0
0000000141fe979e  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000141fe97a3  4c8d45d0             lea      r8, [rbp - 0x30]
0000000141fe97a7  8b45c8               mov      eax, dword ptr [rbp - 0x38]
0000000141fe97aa  488d55cc             lea      rdx, [rbp - 0x34]
0000000141fe97ae  88442430             mov      byte ptr [rsp + 0x30], al
0000000141fe97b2  4c8bce               mov      r9, rsi
0000000141fe97b5  0fb64548             movzx    eax, byte ptr [rbp + 0x48]
0000000141fe97b9  498bce               mov      rcx, r14
0000000141fe97bc  44886c2428           mov      byte ptr [rsp + 0x28], r13b
0000000141fe97c1  88442420             mov      byte ptr [rsp + 0x20], al
0000000141fe97c5  e8c6140000           call     0x141feac90
0000000141fe97ca  84c0                 test     al, al
0000000141fe97cc  0f8522020000         jne      0x141fe99f4
0000000141fe97d2  384550               cmp      byte ptr [rbp + 0x50], al
0000000141fe97d5  0f85d6010000         jne      0x141fe99b1
0000000141fe97db  4585e4               test     r12d, r12d
0000000141fe97de  0f84a0010000         je       0x141fe9984
0000000141fe97e4  4584ff               test     r15b, r15b
0000000141fe97e7  0f8497010000         je       0x141fe9984
0000000141fe97ed  f6460808             test     byte ptr [rsi + 8], 8
0000000141fe97f1  0f85b7000000         jne      0x141fe98ae
0000000141fe97f7  4533ff               xor      r15d, r15d
0000000141fe97fa  e903010000           jmp      0x141fe9902
0000000141fe97ff  84c9                 test     cl, cl
0000000141fe9801  7481                 je       0x141fe9784
0000000141fe9803  488b4e0a             mov      rcx, qword ptr [rsi + 0xa]
0000000141fe9807  e83427feff           call     0x141fcbf40
0000000141fe980c  84c0                 test     al, al
0000000141fe980e  7470                 je       0x141fe9880
0000000141fe9810  0fb645f1             movzx    eax, byte ptr [rbp - 0xf]
0000000141fe9814  4533ed               xor      r13d, r13d
0000000141fe9817  8b4dcc               mov      ecx, dword ptr [rbp - 0x34]
0000000141fe981a  24e0                 and      al, 0xe0
0000000141fe981c  418b5648             mov      edx, dword ptr [r14 + 0x48]
0000000141fe9820  4883c612             add      rsi, 0x12
0000000141fe9824  c0e102               shl      cl, 2
0000000141fe9827  ffc2                 inc      edx
0000000141fe9829  0a4d48               or       cl, byte ptr [rbp + 0x48]
0000000141fe982c  02c9                 add      cl, cl
0000000141fe982e  488975e0             mov      qword ptr [rbp - 0x20], rsi
0000000141fe9832  0ac8                 or       cl, al
0000000141fe9834  895de8               mov      dword ptr [rbp - 0x18], ebx
0000000141fe9837  8b45c8               mov      eax, dword ptr [rbp - 0x38]
0000000141fe983a  0ac8                 or       cl, al
0000000141fe983c  884df1               mov      byte ptr [rbp - 0xf], cl
0000000141fe983f  498d4e40             lea      rcx, [r14 + 0x40]
0000000141fe9843  44896dec             mov      dword ptr [rbp - 0x14], r13d
0000000141fe9847  44886df0             mov      byte ptr [rbp - 0x10], r13b
0000000141fe984b  e8c0e585fe           call     0x140847e10
0000000141fe9850  84c0                 test     al, al
0000000141fe9852  0f845c010000         je       0x141fe99b4
0000000141fe9858  49634648             movsxd   rax, dword ptr [r14 + 0x48]
0000000141fe985c  0f1045e0             movups   xmm0, xmmword ptr [rbp - 0x20]
0000000141fe9860  f20f104df0           movsd    xmm1, qword ptr [rbp - 0x10]
0000000141fe9865  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe9869  498b4640             mov      rax, qword ptr [r14 + 0x40]
0000000141fe986d  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141fe9871  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141fe9877  41ff4648             inc      dword ptr [r14 + 0x48]
0000000141fe987b  e934010000           jmp      0x141fe99b4
0000000141fe9880  0fb74608             movzx    eax, word ptr [rsi + 8]
0000000141fe9884  498d4e50             lea      rcx, [r14 + 0x50]
0000000141fe9888  f20f1006             movsd    xmm0, qword ptr [rsi]
0000000141fe988c  488d55e0             lea      rdx, [rbp - 0x20]
0000000141fe9890  668945f0             mov      word ptr [rbp - 0x10], ax
0000000141fe9894  488b460a             mov      rax, qword ptr [rsi + 0xa]
0000000141fe9898  488945e0             mov      qword ptr [rbp - 0x20], rax
0000000141fe989c  f20f1145e8           movsd    qword ptr [rbp - 0x18], xmm0
0000000141fe98a1  895df2               mov      dword ptr [rbp - 0xe], ebx
0000000141fe98a4  e817d16bfe           call     0x1406a69c0
0000000141fe98a9  e903010000           jmp      0x141fe99b1
0000000141fe98ae  488b45d8             mov      rax, qword ptr [rbp - 0x28]
0000000141fe98b2  4c8d7e0a             lea      r15, [rsi + 0xa]
0000000141fe98b6  b950000000           mov      ecx, 0x50
0000000141fe98bb  488b00               mov      rax, qword ptr [rax]
0000000141fe98be  8b0401               mov      eax, dword ptr [rcx + rax]
0000000141fe98c1  3905a1fe1c02         cmp      dword ptr [rip + 0x21cfea1], eax
0000000141fe98c7  0f8f7a010000         jg       0x141fe9a47
0000000141fe98cd  488b06               mov      rax, qword ptr [rsi]
0000000141fe98d0  48b9000000000080ffff movabs   rcx, 0xffff800000000000
0000000141fe98da  4823c1               and      rax, rcx
0000000141fe98dd  483b057cfe1c02       cmp      rax, qword ptr [rip + 0x21cfe7c]
0000000141fe98e4  7506                 jne      0x141fe98ec
0000000141fe98e6  4983c708             add      r15, 8
0000000141fe98ea  eb16                 jmp      0x141fe9902
0000000141fe98ec  b800010000           mov      eax, 0x100
0000000141fe98f1  66854608             test     word ptr [rsi + 8], ax
0000000141fe98f5  740b                 je       0x141fe9902
0000000141fe98f7  496307               movsxd   rax, dword ptr [r15]
0000000141fe98fa  4d8d3cc7             lea      r15, [r15 + rax*8]
0000000141fe98fe  4983c704             add      r15, 4
0000000141fe9902  0fb645f1             movzx    eax, byte ptr [rbp - 0xf]
0000000141fe9906  498d4e40             lea      rcx, [r14 + 0x40]
0000000141fe990a  418b5648             mov      edx, dword ptr [r14 + 0x48]
0000000141fe990e  24e0                 and      al, 0xe0
0000000141fe9910  4c897de0             mov      qword ptr [rbp - 0x20], r15
0000000141fe9914  4502ed               add      r13b, r13b
0000000141fe9917  450fb67e38           movzx    r15d, byte ptr [r14 + 0x38]
0000000141fe991c  ffc2                 inc      edx
0000000141fe991e  41c0ef07             shr      r15b, 7
0000000141fe9922  4180e701             and      r15b, 1
0000000141fe9926  895de8               mov      dword ptr [rbp - 0x18], ebx
0000000141fe9929  450afd               or       r15b, r13b
0000000141fe992c  c745ec00000000       mov      dword ptr [rbp - 0x14], 0
0000000141fe9933  4502ff               add      r15b, r15b
0000000141fe9936  440a7d48             or       r15b, byte ptr [rbp + 0x48]
0000000141fe993a  4502ff               add      r15b, r15b
0000000141fe993d  440af8               or       r15b, al
0000000141fe9940  8bc3                 mov      eax, ebx
0000000141fe9942  440a7dc8             or       r15b, byte ptr [rbp - 0x38]
0000000141fe9946  c1e81a               shr      eax, 0x1a
0000000141fe9949  240f                 and      al, 0xf
0000000141fe994b  44887df1             mov      byte ptr [rbp - 0xf], r15b
0000000141fe994f  8845f0               mov      byte ptr [rbp - 0x10], al
0000000141fe9952  e8b9e485fe           call     0x140847e10
0000000141fe9957  84c0                 test     al, al
0000000141fe9959  7423                 je       0x141fe997e
0000000141fe995b  49634648             movsxd   rax, dword ptr [r14 + 0x48]
0000000141fe995f  0f1045e0             movups   xmm0, xmmword ptr [rbp - 0x20]
0000000141fe9963  f20f104df0           movsd    xmm1, qword ptr [rbp - 0x10]
0000000141fe9968  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe996c  498b4640             mov      rax, qword ptr [r14 + 0x40]
0000000141fe9970  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141fe9974  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141fe997a  41ff4648             inc      dword ptr [r14 + 0x48]
0000000141fe997e  41f6c704             test     r15b, 4
0000000141fe9982  752d                 jne      0x141fe99b1
0000000141fe9984  807dc800             cmp      byte ptr [rbp - 0x38], 0
0000000141fe9988  7406                 je       0x141fe9990
0000000141fe998a  0fbae31c             bt       ebx, 0x1c
0000000141fe998e  7221                 jb       0x141fe99b1
0000000141fe9990  b800010000           mov      eax, 0x100
0000000141fe9995  6641854638           test     word ptr [r14 + 0x38], ax
0000000141fe999a  7458                 je       0x141fe99f4
0000000141fe999c  8b460a               mov      eax, dword ptr [rsi + 0xa]
0000000141fe999f  4883c60e             add      rsi, 0xe
0000000141fe99a3  4989b668020000       mov      qword ptr [r14 + 0x268], rsi
0000000141fe99aa  41898660020000       mov      dword ptr [r14 + 0x260], eax
0000000141fe99b1  4533ed               xor      r13d, r13d
0000000141fe99b4  418b8e60020000       mov      ecx, dword ptr [r14 + 0x260]
0000000141fe99bb  85c9                 test     ecx, ecx
0000000141fe99bd  0f8eeffaffff         jle      0x141fe94b2
0000000141fe99c3  8d41ff               lea      eax, [rcx - 1]
0000000141fe99c6  8bd1                 mov      edx, ecx
0000000141fe99c8  498b8e68020000       mov      rcx, qword ptr [r14 + 0x268]
0000000141fe99cf  41898660020000       mov      dword ptr [r14 + 0x260], eax
0000000141fe99d6  498d4628             lea      rax, [r14 + 0x28]
0000000141fe99da  488b54d1f8           mov      rdx, qword ptr [rcx + rdx*8 - 8]
0000000141fe99df  48895008             mov      qword ptr [rax + 8], rdx
0000000141fe99e3  4883c478             add      rsp, 0x78
0000000141fe99e7  415f                 pop      r15
0000000141fe99e9  415e                 pop      r14
0000000141fe99eb  415d                 pop      r13
0000000141fe99ed  415c                 pop      r12
0000000141fe99ef  5f                   pop      rdi
0000000141fe99f0  5e                   pop      rsi
0000000141fe99f1  5b                   pop      rbx
0000000141fe99f2  5d                   pop      rbp
0000000141fe99f3  c3                   ret      
0000000141fe99f4  498d4628             lea      rax, [r14 + 0x28]
0000000141fe99f8  ebe9                 jmp      0x141fe99e3
0000000141fe99fa  498d4e28             lea      rcx, [r14 + 0x28]
0000000141fe99fe  ba18000000           mov      edx, 0x18
0000000141fe9a03  e8289ac3ff           call     0x141c23430
0000000141fe9a08  33c0                 xor      eax, eax
0000000141fe9a0a  ebd7                 jmp      0x141fe99e3
0000000141fe9a0c  488d0d55fd1c02       lea      rcx, [rip + 0x21cfd55]
0000000141fe9a13  e8b4a16d00           call     0x1426c3bcc
0000000141fe9a18  833d49fd1c02ff       cmp      dword ptr [rip + 0x21cfd49], -1
0000000141fe9a1f  0f85cefcffff         jne      0x141fe96f3
0000000141fe9a25  48b8000000000000104f movabs   rax, 0x4f10000000000000
0000000141fe9a2f  488d0d32fd1c02       lea      rcx, [rip + 0x21cfd32]
0000000141fe9a36  48890523fd1c02       mov      qword ptr [rip + 0x21cfd23], rax
0000000141fe9a3d  e81ea16d00           call     0x1426c3b60
0000000141fe9a42  e9acfcffff           jmp      0x141fe96f3
0000000141fe9a47  488d0d1afd1c02       lea      rcx, [rip + 0x21cfd1a]
0000000141fe9a4e  e879a16d00           call     0x1426c3bcc
0000000141fe9a53  833d0efd1c02ff       cmp      dword ptr [rip + 0x21cfd0e], -1
0000000141fe9a5a  0f856dfeffff         jne      0x141fe98cd
0000000141fe9a60  48b8000000000000104f movabs   rax, 0x4f10000000000000
0000000141fe9a6a  488d0df7fc1c02       lea      rcx, [rip + 0x21cfcf7]
0000000141fe9a71  488905e8fc1c02       mov      qword ptr [rip + 0x21cfce8], rax
0000000141fe9a78  e8e3a06d00           call     0x1426c3b60
0000000141fe9a7d  e94bfeffff           jmp      0x141fe98cd
