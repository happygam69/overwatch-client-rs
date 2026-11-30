; 0x1420406e0..0x142040a82 linear .pdata disassembly
00000001420406e0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001420406e5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001420406ea  57                   push     rdi
00000001420406eb  4154                 push     r12
00000001420406ed  4155                 push     r13
00000001420406ef  4156                 push     r14
00000001420406f1  4157                 push     r15
00000001420406f3  4883ec20             sub      rsp, 0x20
00000001420406f7  488b81a8060000       mov      rax, qword ptr [rcx + 0x6a8]
00000001420406fe  49bc3c5c868c8656be4b movabs   r12, 0x4bbe56868c865c3c
0000000142040708  492bc4               sub      rax, r12
000000014204070b  49be8e000c5cd2fc064d movabs   r14, 0x4d06fcd25c0c008e
0000000142040715  4933c6               xor      rax, r14
0000000142040718  49bf4a40573863a13a6c movabs   r15, 0x6c3aa1633857404a
0000000142040722  33ed                 xor      ebp, ebp
0000000142040724  488bd9               mov      rbx, rcx
0000000142040727  42833c3804           cmp      dword ptr [rax + r15], 4
000000014204072c  0f859d000000         jne      0x1420407cf
0000000142040732  42c7043805000000     mov      dword ptr [rax + r15], 5
000000014204073a  f20f1005b6001002     movsd    xmm0, qword ptr [rip + 0x21000b6]
0000000142040742  f20f1181b8060000     movsd    qword ptr [rcx + 0x6b8], xmm0
000000014204074a  e83103b7ff           call     0x141bb0a80
000000014204074f  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
0000000142040756  49b8da3f573863a13a6c movabs   r8, 0x6c3aa16338573fda
0000000142040760  f20f109bb8060000     movsd    xmm3, qword ptr [rbx + 0x6b8]
0000000142040768  492bc4               sub      rax, r12
000000014204076b  4933c6               xor      rax, r14
000000014204076e  40382d1e00a601       cmp      byte ptr [rip + 0x1a6001e], bpl
0000000142040775  4e8b0400             mov      r8, qword ptr [rax + r8]
0000000142040779  743e                 je       0x1420407b9
000000014204077b  f7050b00a601ffffff00 test     dword ptr [rip + 0x1a6000b], 0xffffff
0000000142040785  8bd5                 mov      edx, ebp
0000000142040787  7629                 jbe      0x1420407b2
0000000142040789  4c8d0df8ffa501       lea      r9, [rip + 0x1a5fff8]
0000000142040790  8bc2                 mov      eax, edx
0000000142040792  ffc2                 inc      edx
0000000142040794  4a8d0c08             lea      rcx, [rax + r9]
0000000142040798  83e007               and      eax, 7
000000014204079b  420fb60408           movzx    eax, byte ptr [rax + r9]
00000001420407a0  30410c               xor      byte ptr [rcx + 0xc], al
00000001420407a3  8b05e7ffa501         mov      eax, dword ptr [rip + 0x1a5ffe7]
00000001420407a9  25ffffff00           and      eax, 0xffffff
00000001420407ae  3bd0                 cmp      edx, eax
00000001420407b0  72de                 jb       0x142040790
00000001420407b2  40882ddaffa501       mov      byte ptr [rip + 0x1a5ffda], bpl
00000001420407b9  66490f7ed9           movq     r9, xmm3
00000001420407be  488d15cfffa501       lea      rdx, [rip + 0x1a5ffcf]
00000001420407c5  b901000000           mov      ecx, 1
00000001420407ca  e871f4b7ff           call     0x141bbfc40
00000001420407cf  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
00000001420407d6  492bc4               sub      rax, r12
00000001420407d9  4933c6               xor      rax, r14
00000001420407dc  42833c3805           cmp      dword ptr [rax + r15], 5
00000001420407e1  7421                 je       0x142040804
00000001420407e3  f7835404000000000800 test     dword ptr [rbx + 0x454], 0x80000
00000001420407ed  7515                 jne      0x142040804
00000001420407ef  f30f100d0508f400     movss    xmm1, dword ptr [rip + 0xf40805]
00000001420407f7  f30f1005519df400     movss    xmm0, dword ptr [rip + 0xf49d51]
00000001420407ff  e86c48aeff           call     0x141b25070
0000000142040804  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
000000014204080b  48bfc4a3797379a941b4 movabs   rdi, 0xb441a9797379a3c4
0000000142040815  4889742450           mov      qword ptr [rsp + 0x50], rsi
000000014204081a  49bd6a3e573863a13a6c movabs   r13, 0x6c3aa16338573e6a
0000000142040824  488d043a             lea      rax, [rdx + rdi]
0000000142040828  4933c6               xor      rax, r14
000000014204082b  42833c3801           cmp      dword ptr [rax + r15], 1
0000000142040830  0f85dd000000         jne      0x142040913
0000000142040836  e8b542beff           call     0x141c24af0
000000014204083b  488b8ba8060000       mov      rcx, qword ptr [rbx + 0x6a8]
0000000142040842  48be5240573863a13a6c movabs   rsi, 0x6c3aa16338574052
000000014204084c  492bcc               sub      rcx, r12
000000014204084f  4933ce               xor      rcx, r14
0000000142040852  488b0c31             mov      rcx, qword ptr [rcx + rsi]
0000000142040856  e8f56a0200           call     0x142067350
000000014204085b  488b8ba8060000       mov      rcx, qword ptr [rbx + 0x6a8]
0000000142040862  492bcc               sub      rcx, r12
0000000142040865  4933ce               xor      rcx, r14
0000000142040868  42833c3901           cmp      dword ptr [rcx + r15], 1
000000014204086d  7547                 jne      0x1420408b6
000000014204086f  488b0431             mov      rax, qword ptr [rcx + rsi]
0000000142040873  8b503c               mov      edx, dword ptr [rax + 0x3c]
0000000142040876  85d2                 test     edx, edx
0000000142040878  742a                 je       0x1420408a4
000000014204087a  8d42ff               lea      eax, [rdx - 1]
000000014204087d  a9fdffffff           test     eax, 0xfffffffd
0000000142040882  7420                 je       0x1420408a4
0000000142040884  833dd1db100202       cmp      dword ptr [rip + 0x210dbd1], 2
000000014204088b  740d                 je       0x14204089a
000000014204088d  4a8b0429             mov      rax, qword ptr [rcx + r13]
0000000142040891  80b8e002000001       cmp      byte ptr [rax + 0x2e0], 1
0000000142040898  751c                 jne      0x1420408b6
000000014204089a  42c7043902000000     mov      dword ptr [rcx + r15], 2
00000001420408a2  eb12                 jmp      0x1420408b6
00000001420408a4  83fa04               cmp      edx, 4
00000001420408a7  750d                 jne      0x1420408b6
00000001420408a9  42c7043903000000     mov      dword ptr [rcx + r15], 3
00000001420408b1  e8ca01b7ff           call     0x141bb0a80
00000001420408b6  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
00000001420408bd  488d043a             lea      rax, [rdx + rdi]
00000001420408c1  4933c6               xor      rax, r14
00000001420408c4  488b0430             mov      rax, qword ptr [rax + rsi]
00000001420408c8  8b403c               mov      eax, dword ptr [rax + 0x3c]
00000001420408cb  85c0                 test     eax, eax
00000001420408cd  7409                 je       0x1420408d8
00000001420408cf  ffc8                 dec      eax
00000001420408d1  a9fdffffff           test     eax, 0xfffffffd
00000001420408d6  753b                 jne      0x142040913
00000001420408d8  488b0d11ff0f02       mov      rcx, qword ptr [rip + 0x20fff11]
00000001420408df  0f57c0               xorps    xmm0, xmm0
00000001420408e2  4885c9               test     rcx, rcx
00000001420408e5  7807                 js       0x1420408ee
00000001420408e7  f2480f2ac1           cvtsi2sd xmm0, rcx
00000001420408ec  eb15                 jmp      0x142040903
00000001420408ee  488bc1               mov      rax, rcx
00000001420408f1  83e101               and      ecx, 1
00000001420408f4  48d1e8               shr      rax, 1
00000001420408f7  480bc1               or       rax, rcx
00000001420408fa  f2480f2ac0           cvtsi2sd xmm0, rax
00000001420408ff  f20f58c0             addsd    xmm0, xmm0
0000000142040903  f20f5905dd43f400     mulsd    xmm0, qword ptr [rip + 0xf443dd]
000000014204090b  f20f1183c0060000     movsd    qword ptr [rbx + 0x6c0], xmm0
0000000142040913  4c8d043a             lea      r8, [rdx + rdi]
0000000142040917  4d33c6               xor      r8, r14
000000014204091a  4b8d1428             lea      rdx, [r8 + r13]
000000014204091e  488b8280020000       mov      rax, qword ptr [rdx + 0x280]
0000000142040925  4885c0               test     rax, rax
0000000142040928  740a                 je       0x142040934
000000014204092a  f6401c60             test     byte ptr [rax + 0x1c], 0x60
000000014204092e  400f95c6             setne    sil
0000000142040932  eb03                 jmp      0x142040937
0000000142040934  40b601               mov      sil, 1
0000000142040937  43833c3802           cmp      dword ptr [r8 + r15], 2
000000014204093c  0f8523010000         jne      0x142040a65
0000000142040942  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
000000014204094c  48bf2c1d87cfd15a48b2 movabs   rdi, 0xb2485ad1cf871d2c
0000000142040956  48033d2be69601       add      rdi, qword ptr [rip + 0x196e62b]
000000014204095d  4833f8               xor      rdi, rax
0000000142040960  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204096a  4803f8               add      rdi, rax
000000014204096d  488b07               mov      rax, qword ptr [rdi]
0000000142040970  4885d2               test     rdx, rdx
0000000142040973  7410                 je       0x142040985
0000000142040975  48ba5241573863a13a6c movabs   rdx, 0x6c3aa16338574152
000000014204097f  498b1410             mov      rdx, qword ptr [r8 + rdx]
0000000142040983  eb07                 jmp      0x14204098c
0000000142040985  48c7c2ffffffff       mov      rdx, 0xffffffffffffffff
000000014204098c  488bcf               mov      rcx, rdi
000000014204098f  ff9028040000         call     qword ptr [rax + 0x428]
0000000142040995  3c01                 cmp      al, 1
0000000142040997  0f85c8000000         jne      0x142040a65
000000014204099d  488b93a8060000       mov      rdx, qword ptr [rbx + 0x6a8]
00000001420409a4  488b07               mov      rax, qword ptr [rdi]
00000001420409a7  492bd4               sub      rdx, r12
00000001420409aa  4933d6               xor      rdx, r14
00000001420409ad  4c8b8090070000       mov      r8, qword ptr [rax + 0x790]
00000001420409b4  4903d5               add      rdx, r13
00000001420409b7  7409                 je       0x1420409c2
00000001420409b9  488b9258020000       mov      rdx, qword ptr [rdx + 0x258]
00000001420409c0  eb03                 jmp      0x1420409c5
00000001420409c2  488bd5               mov      rdx, rbp
00000001420409c5  488bcf               mov      rcx, rdi
00000001420409c8  41ffd0               call     r8
00000001420409cb  3c01                 cmp      al, 1
00000001420409cd  0f8592000000         jne      0x142040a65
00000001420409d3  488b07               mov      rax, qword ptr [rdi]
00000001420409d6  488b8ba8060000       mov      rcx, qword ptr [rbx + 0x6a8]
00000001420409dd  492bcc               sub      rcx, r12
00000001420409e0  4933ce               xor      rcx, r14
00000001420409e3  4c8b8068010000       mov      r8, qword ptr [rax + 0x168]
00000001420409ea  4a8d0429             lea      rax, [rcx + r13]
00000001420409ee  4885c0               test     rax, rax
00000001420409f1  7410                 je       0x142040a03
00000001420409f3  48baaa40573863a13a6c movabs   rdx, 0x6c3aa163385740aa
00000001420409fd  488b1411             mov      rdx, qword ptr [rcx + rdx]
0000000142040a01  eb03                 jmp      0x142040a06
0000000142040a03  488bd5               mov      rdx, rbp
0000000142040a06  488bcf               mov      rcx, rdi
0000000142040a09  41ffd0               call     r8
0000000142040a0c  3c01                 cmp      al, 1
0000000142040a0e  7555                 jne      0x142040a65
0000000142040a10  488b07               mov      rax, qword ptr [rdi]
0000000142040a13  488b8ba8060000       mov      rcx, qword ptr [rbx + 0x6a8]
0000000142040a1a  492bcc               sub      rcx, r12
0000000142040a1d  4933ce               xor      rcx, r14
0000000142040a20  4c8b8088030000       mov      r8, qword ptr [rax + 0x388]
0000000142040a27  4a8d0429             lea      rax, [rcx + r13]
0000000142040a2b  4885c0               test     rax, rax
0000000142040a2e  740e                 je       0x142040a3e
0000000142040a30  48bdba40573863a13a6c movabs   rbp, 0x6c3aa163385740ba
0000000142040a3a  488b2c29             mov      rbp, qword ptr [rcx + rbp]
0000000142040a3e  488bd5               mov      rdx, rbp
0000000142040a41  488bcf               mov      rcx, rdi
0000000142040a44  41ffd0               call     r8
0000000142040a47  3c01                 cmp      al, 1
0000000142040a49  751a                 jne      0x142040a65
0000000142040a4b  403af0               cmp      sil, al
0000000142040a4e  7515                 jne      0x142040a65
0000000142040a50  488b83a8060000       mov      rax, qword ptr [rbx + 0x6a8]
0000000142040a57  492bc4               sub      rax, r12
0000000142040a5a  4933c6               xor      rax, r14
0000000142040a5d  42c7043804000000     mov      dword ptr [rax + r15], 4
0000000142040a65  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142040a6a  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142040a6f  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000142040a74  4883c420             add      rsp, 0x20
0000000142040a78  415f                 pop      r15
0000000142040a7a  415e                 pop      r14
0000000142040a7c  415d                 pop      r13
0000000142040a7e  415c                 pop      r12
0000000142040a80  5f                   pop      rdi
0000000142040a81  c3                   ret      
