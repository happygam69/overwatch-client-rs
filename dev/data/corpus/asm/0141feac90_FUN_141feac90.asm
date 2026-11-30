; 0x141feac90..0x141feaf95 linear .pdata disassembly
0000000141feac90  4055                 push     rbp
0000000141feac92  56                   push     rsi
0000000141feac93  4154                 push     r12
0000000141feac95  4155                 push     r13
0000000141feac97  4156                 push     r14
0000000141feac99  4883ec50             sub      rsp, 0x50
0000000141feac9d  4c8bf1               mov      r14, rcx
0000000141feaca0  4d8be8               mov      r13, r8
0000000141feaca3  488b8c24b8000000     mov      rcx, qword ptr [rsp + 0xb8]
0000000141feacab  c60100               mov      byte ptr [rcx], 0
0000000141feacae  49634618             movsxd   rax, dword ptr [r14 + 0x18]
0000000141feacb2  4d8b11               mov      r10, qword ptr [r9]
0000000141feacb5  85c0                 test     eax, eax
0000000141feacb7  7e1b                 jle      0x141feacd4
0000000141feacb9  498b6e10             mov      rbp, qword ptr [r14 + 0x10]
0000000141feacbd  488bd0               mov      rdx, rax
0000000141feacc0  33c0                 xor      eax, eax
0000000141feacc2  4c395500             cmp      qword ptr [rbp], r10
0000000141feacc6  741b                 je       0x141feace3
0000000141feacc8  48ffc0               inc      rax
0000000141feaccb  4883c520             add      rbp, 0x20
0000000141feaccf  483bc2               cmp      rax, rdx
0000000141feacd2  7cee                 jl       0x141feacc2
0000000141feacd4  32c0                 xor      al, al
0000000141feacd6  4883c450             add      rsp, 0x50
0000000141feacda  415e                 pop      r14
0000000141feacdc  415d                 pop      r13
0000000141feacde  415c                 pop      r12
0000000141feace0  5e                   pop      rsi
0000000141feace1  5d                   pop      rbp
0000000141feace2  c3                   ret      
0000000141feace3  48899c2488000000     mov      qword ptr [rsp + 0x88], rbx
0000000141feaceb  4c8d6518             lea      r12, [rbp + 0x18]
0000000141feacef  c60101               mov      byte ptr [rcx], 1
0000000141feacf2  498bf4               mov      rsi, r12
0000000141feacf5  498b1e               mov      rbx, qword ptr [r14]
0000000141feacf8  4889bc2490000000     mov      qword ptr [rsp + 0x90], rdi
0000000141fead00  8b06                 mov      eax, dword ptr [rsi]
0000000141fead02  8bf0                 mov      esi, eax
0000000141fead04  8b4b50               mov      ecx, dword ptr [rbx + 0x50]
0000000141fead07  25ffffff03           and      eax, 0x3ffffff
0000000141fead0c  3bc1                 cmp      eax, ecx
0000000141fead0e  730c                 jae      0x141fead1c
0000000141fead10  81e6ffffff03         and      esi, 0x3ffffff
0000000141fead16  48037358             add      rsi, qword ptr [rbx + 0x58]
0000000141fead1a  eb17                 jmp      0x141fead33
0000000141fead1c  2bc1                 sub      eax, ecx
0000000141fead1e  488d542430           lea      rdx, [rsp + 0x30]
0000000141fead23  488d4b10             lea      rcx, [rbx + 0x10]
0000000141fead27  89442430             mov      dword ptr [rsp + 0x30], eax
0000000141fead2b  e830ccffff           call     0x141fe7960
0000000141fead30  488bf0               mov      rsi, rax
0000000141fead33  f6460810             test     byte ptr [rsi + 8], 0x10
0000000141fead37  75c7                 jne      0x141fead00
0000000141fead39  418b1c24             mov      ebx, dword ptr [r12]
0000000141fead3d  488d842480000000     lea      rax, [rsp + 0x80]
0000000141fead45  440fb68424a0000000   movzx    r8d, byte ptr [rsp + 0xa0]
0000000141fead4e  f7c30000000c         test     ebx, 0xc000000
0000000141fead54  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000141fead59  488bd6               mov      rdx, rsi
0000000141fead5c  488d8424b8000000     lea      rax, [rsp + 0xb8]
0000000141fead64  410f94c1             sete     r9b
0000000141fead68  498bce               mov      rcx, r14
0000000141fead6b  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141fead70  488bfe               mov      rdi, rsi
0000000141fead73  e818f9ffff           call     0x141fea690
0000000141fead78  8b4d1c               mov      ecx, dword ptr [rbp + 0x1c]
0000000141fead7b  8bc1                 mov      eax, ecx
0000000141fead7d  41330424             xor      eax, dword ptr [r12]
0000000141fead81  a9ffffff03           test     eax, 0x3ffffff
0000000141fead86  7479                 je       0x141feae01
0000000141fead88  498b1e               mov      rbx, qword ptr [r14]
0000000141fead8b  0f1f440000           nop      dword ptr [rax + rax]
0000000141fead90  8b5350               mov      edx, dword ptr [rbx + 0x50]
0000000141fead93  8bc1                 mov      eax, ecx
0000000141fead95  25ffffff03           and      eax, 0x3ffffff
0000000141fead9a  3bc2                 cmp      eax, edx
0000000141fead9c  730e                 jae      0x141feadac
0000000141fead9e  8bf9                 mov      edi, ecx
0000000141feada0  81e7ffffff03         and      edi, 0x3ffffff
0000000141feada6  48037b58             add      rdi, qword ptr [rbx + 0x58]
0000000141feadaa  eb17                 jmp      0x141feadc3
0000000141feadac  2bc2                 sub      eax, edx
0000000141feadae  488d4b10             lea      rcx, [rbx + 0x10]
0000000141feadb2  488d542434           lea      rdx, [rsp + 0x34]
0000000141feadb7  89442434             mov      dword ptr [rsp + 0x34], eax
0000000141feadbb  e8a0cbffff           call     0x141fe7960
0000000141feadc0  488bf8               mov      rdi, rax
0000000141feadc3  f6470810             test     byte ptr [rdi + 8], 0x10
0000000141feadc7  7404                 je       0x141feadcd
0000000141feadc9  8b0f                 mov      ecx, dword ptr [rdi]
0000000141feadcb  ebc3                 jmp      0x141fead90
0000000141feadcd  440fb68424a0000000   movzx    r8d, byte ptr [rsp + 0xa0]
0000000141feadd6  488d842498000000     lea      rax, [rsp + 0x98]
0000000141feadde  8b5d1c               mov      ebx, dword ptr [rbp + 0x1c]
0000000141feade1  4533c9               xor      r9d, r9d
0000000141feade4  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000141feade9  488bd7               mov      rdx, rdi
0000000141feadec  488d8424b8000000     lea      rax, [rsp + 0xb8]
0000000141feadf4  498bce               mov      rcx, r14
0000000141feadf7  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141feadfc  e88ff8ffff           call     0x141fea690
0000000141feae01  80bc24b800000000     cmp      byte ptr [rsp + 0xb8], 0
0000000141feae09  0f84e2000000         je       0x141feaef1
0000000141feae0f  f6470808             test     byte ptr [rdi + 8], 8
0000000141feae13  0f84d8000000         je       0x141feaef1
0000000141feae19  8b0d09e72302         mov      ecx, dword ptr [rip + 0x223e709]
0000000141feae1f  488d6f0a             lea      rbp, [rdi + 0xa]
0000000141feae23  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000141feae2c  ba50000000           mov      edx, 0x50
0000000141feae31  488b04c8             mov      rax, qword ptr [rax + rcx*8]
0000000141feae35  8b0402               mov      eax, dword ptr [rdx + rax]
0000000141feae38  39052ae91c02         cmp      dword ptr [rip + 0x21ce92a], eax
0000000141feae3e  0f8f16010000         jg       0x141feaf5a
0000000141feae44  488b07               mov      rax, qword ptr [rdi]
0000000141feae47  48b9000000000080ffff movabs   rcx, 0xffff800000000000
0000000141feae51  4823c1               and      rax, rcx
0000000141feae54  483b0505e91c02       cmp      rax, qword ptr [rip + 0x21ce905]
0000000141feae5b  7506                 jne      0x141feae63
0000000141feae5d  4883c508             add      rbp, 8
0000000141feae61  eb18                 jmp      0x141feae7b
0000000141feae63  b800010000           mov      eax, 0x100
0000000141feae68  66854708             test     word ptr [rdi + 8], ax
0000000141feae6c  740d                 je       0x141feae7b
0000000141feae6e  48634500             movsxd   rax, dword ptr [rbp]
0000000141feae72  488d6cc500           lea      rbp, [rbp + rax*8]
0000000141feae77  4883c504             add      rbp, 4
0000000141feae7b  0fb6442449           movzx    eax, byte ptr [rsp + 0x49]
0000000141feae80  0fb68c24a8000000     movzx    ecx, byte ptr [rsp + 0xa8]
0000000141feae88  24e0                 and      al, 0xe0
0000000141feae8a  418b5648             mov      edx, dword ptr [r14 + 0x48]
0000000141feae8e  c0e102               shl      cl, 2
0000000141feae91  ffc2                 inc      edx
0000000141feae93  0a8c24a0000000       or       cl, byte ptr [rsp + 0xa0]
0000000141feae9a  02c9                 add      cl, cl
0000000141feae9c  48896c2438           mov      qword ptr [rsp + 0x38], rbp
0000000141feaea1  0ac8                 or       cl, al
0000000141feaea3  895c2440             mov      dword ptr [rsp + 0x40], ebx
0000000141feaea7  0a8c24b0000000       or       cl, byte ptr [rsp + 0xb0]
0000000141feaeae  884c2449             mov      byte ptr [rsp + 0x49], cl
0000000141feaeb2  498d4e40             lea      rcx, [r14 + 0x40]
0000000141feaeb6  c744244400000000     mov      dword ptr [rsp + 0x44], 0
0000000141feaebe  c644244800           mov      byte ptr [rsp + 0x48], 0
0000000141feaec3  e848cf85fe           call     0x140847e10
0000000141feaec8  84c0                 test     al, al
0000000141feaeca  7425                 je       0x141feaef1
0000000141feaecc  49634648             movsxd   rax, dword ptr [r14 + 0x48]
0000000141feaed0  0f10442438           movups   xmm0, xmmword ptr [rsp + 0x38]
0000000141feaed5  f20f104c2448         movsd    xmm1, qword ptr [rsp + 0x48]
0000000141feaedb  488d0c40             lea      rcx, [rax + rax*2]
0000000141feaedf  498b4640             mov      rax, qword ptr [r14 + 0x40]
0000000141feaee3  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141feaee7  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141feaeed  41ff4648             inc      dword ptr [r14 + 0x48]
0000000141feaef1  80bc248000000000     cmp      byte ptr [rsp + 0x80], 0
0000000141feaef9  488bbc2490000000     mov      rdi, qword ptr [rsp + 0x90]
0000000141feaf01  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
0000000141feaf09  0f84c5fdffff         je       0x141feacd4
0000000141feaf0f  f20f1006             movsd    xmm0, qword ptr [rsi]
0000000141feaf13  418b4e3a             mov      ecx, dword ptr [r14 + 0x3a]
0000000141feaf17  f2410f114630         movsd    qword ptr [r14 + 0x30], xmm0
0000000141feaf1d  0fb74608             movzx    eax, word ptr [rsi + 8]
0000000141feaf21  6641894638           mov      word ptr [r14 + 0x38], ax
0000000141feaf26  418b1424             mov      edx, dword ptr [r12]
0000000141feaf2a  33ca                 xor      ecx, edx
0000000141feaf2c  81e1ffffff03         and      ecx, 0x3ffffff
0000000141feaf32  81e2ffffff03         and      edx, 0x3ffffff
0000000141feaf38  41314e3a             xor      dword ptr [r14 + 0x3a], ecx
0000000141feaf3c  418b4500             mov      eax, dword ptr [r13]
0000000141feaf40  250000003c           and      eax, 0x3c000000
0000000141feaf45  0bd0                 or       edx, eax
0000000141feaf47  b001                 mov      al, 1
0000000141feaf49  4189563a             mov      dword ptr [r14 + 0x3a], edx
0000000141feaf4d  4883c450             add      rsp, 0x50
0000000141feaf51  415e                 pop      r14
0000000141feaf53  415d                 pop      r13
0000000141feaf55  415c                 pop      r12
0000000141feaf57  5e                   pop      rsi
0000000141feaf58  5d                   pop      rbp
0000000141feaf59  c3                   ret      
0000000141feaf5a  488d0d07e81c02       lea      rcx, [rip + 0x21ce807]
0000000141feaf61  e8668c6d00           call     0x1426c3bcc
0000000141feaf66  833dfbe71c02ff       cmp      dword ptr [rip + 0x21ce7fb], -1
0000000141feaf6d  0f85d1feffff         jne      0x141feae44
0000000141feaf73  48b8000000000000104f movabs   rax, 0x4f10000000000000
0000000141feaf7d  488d0de4e71c02       lea      rcx, [rip + 0x21ce7e4]
0000000141feaf84  488905d5e71c02       mov      qword ptr [rip + 0x21ce7d5], rax
0000000141feaf8b  e8d08b6d00           call     0x1426c3b60
0000000141feaf90  e9affeffff           jmp      0x141feae44
