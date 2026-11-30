; 0x141fe8350..0x141fe8721 linear .pdata disassembly
0000000141fe8350  4055                 push     rbp
0000000141fe8352  53                   push     rbx
0000000141fe8353  56                   push     rsi
0000000141fe8354  57                   push     rdi
0000000141fe8355  4156                 push     r14
0000000141fe8357  488d6c24c9           lea      rbp, [rsp - 0x37]
0000000141fe835c  4881ece0000000       sub      rsp, 0xe0
0000000141fe8363  488b05d6dbad01       mov      rax, qword ptr [rip + 0x1addbd6]
0000000141fe836a  4833c4               xor      rax, rsp
0000000141fe836d  48894507             mov      qword ptr [rbp + 7], rax
0000000141fe8371  4d8bf1               mov      r14, r9
0000000141fe8374  498bf0               mov      rsi, r8
0000000141fe8377  488bfa               mov      rdi, rdx
0000000141fe837a  488bd9               mov      rbx, rcx
0000000141fe837d  4983f858             cmp      r8, 0x58
0000000141fe8381  7368                 jae      0x141fe83eb
0000000141fe8383  803db169a90100       cmp      byte ptr [rip + 0x1a969b1], 0
0000000141fe838a  7446                 je       0x141fe83d2
0000000141fe838c  33db                 xor      ebx, ebx
0000000141fe838e  f705a069a901ffffff00 test     dword ptr [rip + 0x1a969a0], 0xffffff
0000000141fe8398  7631                 jbe      0x141fe83cb
0000000141fe839a  4c8d055f7c01fe       lea      r8, [rip - 0x1fe83a1]
0000000141fe83a1  8bc3                 mov      eax, ebx
0000000141fe83a3  ffc3                 inc      ebx
0000000141fe83a5  488d883ceda703       lea      rcx, [rax + 0x3a7ed3c]
0000000141fe83ac  83e007               and      eax, 7
0000000141fe83af  420fb6840030eda703   movzx    eax, byte ptr [rax + r8 + 0x3a7ed30]
0000000141fe83b8  42300401             xor      byte ptr [rcx + r8], al
0000000141fe83bc  8b057669a901         mov      eax, dword ptr [rip + 0x1a96976]
0000000141fe83c2  25ffffff00           and      eax, 0xffffff
0000000141fe83c7  3bd8                 cmp      ebx, eax
0000000141fe83c9  72d6                 jb       0x141fe83a1
0000000141fe83cb  c6056969a90100       mov      byte ptr [rip + 0x1a96969], 0
0000000141fe83d2  488bd6               mov      rdx, rsi
0000000141fe83d5  488d0d6069a901       lea      rcx, [rip + 0x1a96960]
0000000141fe83dc  e88faaffff           call     0x141fe2e70
0000000141fe83e1  b805000000           mov      eax, 5
0000000141fe83e6  e91c030000           jmp      0x141fe8707
0000000141fe83eb  498931               mov      qword ptr [r9], rsi
0000000141fe83ee  8b5250               mov      edx, dword ptr [rdx + 0x50]
0000000141fe83f1  8bc2                 mov      eax, edx
0000000141fe83f3  25ffffff00           and      eax, 0xffffff
0000000141fe83f8  3d67727400           cmp      eax, 0x747267
0000000141fe83fd  7507                 jne      0x141fe8406
0000000141fe83ff  33c0                 xor      eax, eax
0000000141fe8401  e901030000           jmp      0x141fe8707
0000000141fe8406  0fca                 bswap    edx
0000000141fe8408  448bca               mov      r9d, edx
0000000141fe840b  895750               mov      dword ptr [rdi + 0x50], edx
0000000141fe840e  8bc2                 mov      eax, edx
0000000141fe8410  41c1e918             shr      r9d, 0x18
0000000141fe8414  25ffffff00           and      eax, 0xffffff
0000000141fe8419  3d67727400           cmp      eax, 0x747267
0000000141fe841e  7467                 je       0x141fe8487
0000000141fe8420  803d5469a90100       cmp      byte ptr [rip + 0x1a96954], 0
0000000141fe8427  7448                 je       0x141fe8471
0000000141fe8429  33db                 xor      ebx, ebx
0000000141fe842b  f7054369a901ffffff00 test     dword ptr [rip + 0x1a96943], 0xffffff
0000000141fe8435  7633                 jbe      0x141fe846a
0000000141fe8437  4c8d05c27b01fe       lea      r8, [rip - 0x1fe843e]
0000000141fe843e  6690                 nop      
0000000141fe8440  8bc3                 mov      eax, ebx
0000000141fe8442  ffc3                 inc      ebx
0000000141fe8444  488d887ceda703       lea      rcx, [rax + 0x3a7ed7c]
0000000141fe844b  83e007               and      eax, 7
0000000141fe844e  420fb6840070eda703   movzx    eax, byte ptr [rax + r8 + 0x3a7ed70]
0000000141fe8457  42300401             xor      byte ptr [rcx + r8], al
0000000141fe845b  8b051769a901         mov      eax, dword ptr [rip + 0x1a96917]
0000000141fe8461  25ffffff00           and      eax, 0xffffff
0000000141fe8466  3bd8                 cmp      ebx, eax
0000000141fe8468  72d6                 jb       0x141fe8440
0000000141fe846a  c6050a69a90100       mov      byte ptr [rip + 0x1a9690a], 0
0000000141fe8471  488d0d0469a901       lea      rcx, [rip + 0x1a96904]
0000000141fe8478  e8f3a9ffff           call     0x141fe2e70
0000000141fe847d  b805000000           mov      eax, 5
0000000141fe8482  e980020000           jmp      0x141fe8707
0000000141fe8487  4183f90e             cmp      r9d, 0xe
0000000141fe848b  746d                 je       0x141fe84fa
0000000141fe848d  803d1769a90100       cmp      byte ptr [rip + 0x1a96917], 0
0000000141fe8494  744b                 je       0x141fe84e1
0000000141fe8496  33db                 xor      ebx, ebx
0000000141fe8498  f7050669a901ffffff00 test     dword ptr [rip + 0x1a96906], 0xffffff
0000000141fe84a2  7636                 jbe      0x141fe84da
0000000141fe84a4  4c8d05557b01fe       lea      r8, [rip - 0x1fe84ab]
0000000141fe84ab  0f1f440000           nop      dword ptr [rax + rax]
0000000141fe84b0  8bc3                 mov      eax, ebx
0000000141fe84b2  ffc3                 inc      ebx
0000000141fe84b4  488d88aceda703       lea      rcx, [rax + 0x3a7edac]
0000000141fe84bb  83e007               and      eax, 7
0000000141fe84be  420fb68400a0eda703   movzx    eax, byte ptr [rax + r8 + 0x3a7eda0]
0000000141fe84c7  42300401             xor      byte ptr [rcx + r8], al
0000000141fe84cb  8b05d768a901         mov      eax, dword ptr [rip + 0x1a968d7]
0000000141fe84d1  25ffffff00           and      eax, 0xffffff
0000000141fe84d6  3bd8                 cmp      ebx, eax
0000000141fe84d8  72d6                 jb       0x141fe84b0
0000000141fe84da  c605ca68a90100       mov      byte ptr [rip + 0x1a968ca], 0
0000000141fe84e1  418bd1               mov      edx, r9d
0000000141fe84e4  488d0dc168a901       lea      rcx, [rip + 0x1a968c1]
0000000141fe84eb  e880a9ffff           call     0x141fe2e70
0000000141fe84f0  b805000000           mov      eax, 5
0000000141fe84f5  e90d020000           jmp      0x141fe8707
0000000141fe84fa  41b820000000         mov      r8d, 0x20
0000000141fe8500  c745c74b44424d       mov      dword ptr [rbp - 0x39], 0x4d42444b
0000000141fe8507  488d55d3             lea      rdx, [rbp - 0x2d]
0000000141fe850b  c745cb01000000       mov      dword ptr [rbp - 0x35], 1
0000000141fe8512  488bcf               mov      rcx, rdi
0000000141fe8515  c745cf20000000       mov      dword ptr [rbp - 0x31], 0x20
0000000141fe851c  e81f00e600           call     0x142e48540
0000000141fe8521  41b910000000         mov      r9d, 0x10
0000000141fe8527  4c8d45f7             lea      r8, [rbp - 9]
0000000141fe852b  488bd7               mov      rdx, rdi
0000000141fe852e  488bcb               mov      rcx, rbx
0000000141fe8531  e8eafce500           call     0x142e48220
0000000141fe8536  33db                 xor      ebx, ebx
0000000141fe8538  488d1521883701       lea      rdx, [rip + 0x1378821]
0000000141fe853f  4533c9               xor      r9d, r9d
0000000141fe8542  48895da7             mov      qword ptr [rbp - 0x59], rbx
0000000141fe8546  4533c0               xor      r8d, r8d
0000000141fe8549  488d4da7             lea      rcx, [rbp - 0x59]
0000000141fe854d  e8abf66d00           call     0x1426c7bfd
0000000141fe8552  85c0                 test     eax, eax
0000000141fe8554  0f8887feffff         js       0x141fe83e1
0000000141fe855a  488b4da7             mov      rcx, qword ptr [rbp - 0x59]
0000000141fe855e  4c8d0503883701       lea      r8, [rip + 0x1378803]
0000000141fe8565  41b920000000         mov      r9d, 0x20
0000000141fe856b  895c2420             mov      dword ptr [rsp + 0x20], ebx
0000000141fe856f  488d1512883701       lea      rdx, [rip + 0x1378812]
0000000141fe8576  e88ef66d00           call     0x1426c7c09
0000000141fe857b  85c0                 test     eax, eax
0000000141fe857d  0f885efeffff         js       0x141fe83e1
0000000141fe8583  488b4da7             mov      rcx, qword ptr [rbp - 0x59]
0000000141fe8587  488d45af             lea      rax, [rbp - 0x51]
0000000141fe858b  4c89a424d8000000     mov      qword ptr [rsp + 0xd8], r12
0000000141fe8593  4c8d45b3             lea      r8, [rbp - 0x4d]
0000000141fe8597  4c89ac24d0000000     mov      qword ptr [rsp + 0xd0], r13
0000000141fe859f  488d1502883701       lea      rdx, [rip + 0x1378802]
0000000141fe85a6  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000141fe85aa  41b904000000         mov      r9d, 4
0000000141fe85b0  4c89bc24c8000000     mov      qword ptr [rsp + 0xc8], r15
0000000141fe85b8  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141fe85bd  895daf               mov      dword ptr [rbp - 0x51], ebx
0000000141fe85c0  e83ef66d00           call     0x1426c7c03
0000000141fe85c5  8b4db3               mov      ecx, dword ptr [rbp - 0x4d]
0000000141fe85c8  e83325b3ff           call     0x141b1ab00
0000000141fe85cd  488b4da7             mov      rcx, qword ptr [rbp - 0x59]
0000000141fe85d1  4c8d45bb             lea      r8, [rbp - 0x45]
0000000141fe85d5  4c8be0               mov      r12, rax
0000000141fe85d8  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000141fe85dc  488d45af             lea      rax, [rbp - 0x51]
0000000141fe85e0  41b904000000         mov      r9d, 4
0000000141fe85e6  488d15db873701       lea      rdx, [rip + 0x13787db]
0000000141fe85ed  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141fe85f2  e80cf66d00           call     0x1426c7c03
0000000141fe85f7  8b4db3               mov      ecx, dword ptr [rbp - 0x4d]
0000000141fe85fa  488d45c7             lea      rax, [rbp - 0x39]
0000000141fe85fe  895c2440             mov      dword ptr [rsp + 0x40], ebx
0000000141fe8602  4c8d4dbf             lea      r9, [rbp - 0x41]
0000000141fe8606  c74424382c000000     mov      dword ptr [rsp + 0x38], 0x2c
0000000141fe860e  4c8d05cb873701       lea      r8, [rip + 0x13787cb]
0000000141fe8615  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000141fe861a  33d2                 xor      edx, edx
0000000141fe861c  894c2428             mov      dword ptr [rsp + 0x28], ecx
0000000141fe8620  488b4da7             mov      rcx, qword ptr [rbp - 0x59]
0000000141fe8624  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000141fe8629  e8edf56d00           call     0x1426c7c1b
0000000141fe862e  8b55bb               mov      edx, dword ptr [rbp - 0x45]
0000000141fe8631  4c8d6f58             lea      r13, [rdi + 0x58]
0000000141fe8635  448d7ea8             lea      r15d, [rsi - 0x58]
0000000141fe8639  8d7aff               lea      edi, [rdx - 1]
0000000141fe863c  8d42ff               lea      eax, [rdx - 1]
0000000141fe863f  4103ff               add      edi, r15d
0000000141fe8642  f7d0                 not      eax
0000000141fe8644  23f8                 and      edi, eax
0000000141fe8646  8bcf                 mov      ecx, edi
0000000141fe8648  e8937abcff           call     0x141bb00e0
0000000141fe864d  458bc7               mov      r8d, r15d
0000000141fe8650  498bd5               mov      rdx, r13
0000000141fe8653  488bc8               mov      rcx, rax
0000000141fe8656  488bf0               mov      rsi, rax
0000000141fe8659  e892acc3ff           call     0x141c232f0
0000000141fe865e  488b4dbf             mov      rcx, qword ptr [rbp - 0x41]
0000000141fe8662  488d45b7             lea      rax, [rbp - 0x49]
0000000141fe8666  c744244801000000     mov      dword ptr [rsp + 0x48], 1
0000000141fe866e  4533c9               xor      r9d, r9d
0000000141fe8671  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000141fe8676  448bc7               mov      r8d, edi
0000000141fe8679  897c2438             mov      dword ptr [rsp + 0x38], edi
0000000141fe867d  488d45f7             lea      rax, [rbp - 9]
0000000141fe8681  4889742430           mov      qword ptr [rsp + 0x30], rsi
0000000141fe8686  488bd6               mov      rdx, rsi
0000000141fe8689  c744242810000000     mov      dword ptr [rsp + 0x28], 0x10
0000000141fe8691  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000141fe8696  895db7               mov      dword ptr [rbp - 0x49], ebx
0000000141fe8699  e877f56d00           call     0x1426c7c15
0000000141fe869e  85c0                 test     eax, eax
0000000141fe86a0  790f                 jns      0x141fe86b1
0000000141fe86a2  488bce               mov      rcx, rsi
0000000141fe86a5  e8e678bcff           call     0x141baff90
0000000141fe86aa  b805000000           mov      eax, 5
0000000141fe86af  eb3e                 jmp      0x141fe86ef
0000000141fe86b1  488b4da7             mov      rcx, qword ptr [rbp - 0x59]
0000000141fe86b5  33d2                 xor      edx, edx
0000000141fe86b7  e853f56d00           call     0x1426c7c0f
0000000141fe86bc  488b4dbf             mov      rcx, qword ptr [rbp - 0x41]
0000000141fe86c0  e85cf56d00           call     0x1426c7c21
0000000141fe86c5  498bcc               mov      rcx, r12
0000000141fe86c8  e813a2b4ff           call     0x141b328e0
0000000141fe86cd  458bc7               mov      r8d, r15d
0000000141fe86d0  488bd6               mov      rdx, rsi
0000000141fe86d3  498bcd               mov      rcx, r13
0000000141fe86d6  e815acc3ff           call     0x141c232f0
0000000141fe86db  8b45b7               mov      eax, dword ptr [rbp - 0x49]
0000000141fe86de  488bce               mov      rcx, rsi
0000000141fe86e1  4883c058             add      rax, 0x58
0000000141fe86e5  498906               mov      qword ptr [r14], rax
0000000141fe86e8  e8a378bcff           call     0x141baff90
0000000141fe86ed  33c0                 xor      eax, eax
0000000141fe86ef  4c8bac24d0000000     mov      r13, qword ptr [rsp + 0xd0]
0000000141fe86f7  4c8ba424d8000000     mov      r12, qword ptr [rsp + 0xd8]
0000000141fe86ff  4c8bbc24c8000000     mov      r15, qword ptr [rsp + 0xc8]
0000000141fe8707  488b4d07             mov      rcx, qword ptr [rbp + 7]
0000000141fe870b  4833cc               xor      rcx, rsp
0000000141fe870e  e82db66d00           call     0x1426c3d40
0000000141fe8713  4881c4e0000000       add      rsp, 0xe0
0000000141fe871a  415e                 pop      r14
0000000141fe871c  5f                   pop      rdi
0000000141fe871d  5e                   pop      rsi
0000000141fe871e  5b                   pop      rbx
0000000141fe871f  5d                   pop      rbp
0000000141fe8720  c3                   ret      
