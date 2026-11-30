; 0x142cc18c0..0x142cc1c77 linear .pdata disassembly
0000000142cc18c0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cc18c5  55                   push     rbp
0000000142cc18c6  56                   push     rsi
0000000142cc18c7  57                   push     rdi
0000000142cc18c8  4154                 push     r12
0000000142cc18ca  4155                 push     r13
0000000142cc18cc  4156                 push     r14
0000000142cc18ce  4157                 push     r15
0000000142cc18d0  4881ecc0010000       sub      rsp, 0x1c0
0000000142cc18d7  488b056246e000       mov      rax, qword ptr [rip + 0xe04662]
0000000142cc18de  4833c4               xor      rax, rsp
0000000142cc18e1  48898424b0010000     mov      qword ptr [rsp + 0x1b0], rax
0000000142cc18e9  4863b198020000       movsxd   rsi, dword ptr [rcx + 0x298]
0000000142cc18f0  488bf9               mov      rdi, rcx
0000000142cc18f3  4c63a958030000       movsxd   r13, dword ptr [rcx + 0x358]
0000000142cc18fa  33ed                 xor      ebp, ebp
0000000142cc18fc  4c63b1a0030000       movsxd   r14, dword ptr [rcx + 0x3a0]
0000000142cc1903  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142cc1908  89a988010000         mov      dword ptr [rcx + 0x188], ebp
0000000142cc190e  8d1cb500000000       lea      ebx, [rsi*4]
0000000142cc1915  8bd3                 mov      edx, ebx
0000000142cc1917  4881c190000000       add      rcx, 0x90
0000000142cc191e  e8bdc70200           call     0x142cee0e0
0000000142cc1923  428d14ad00000000     lea      edx, [r13*4]
0000000142cc192b  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cc1930  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1937  e8a4c70200           call     0x142cee0e0
0000000142cc193c  428d14b500000000     lea      edx, [r14*4]
0000000142cc1944  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cc1949  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1950  e88bc70200           call     0x142cee0e0
0000000142cc1955  8bd3                 mov      edx, ebx
0000000142cc1957  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cc195c  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1963  e878c70200           call     0x142cee0e0
0000000142cc1968  488bd8               mov      rbx, rax
0000000142cc196b  448bfd               mov      r15d, ebp
0000000142cc196e  448be5               mov      r12d, ebp
0000000142cc1971  89af8c040000         mov      dword ptr [rdi + 0x48c], ebp
0000000142cc1977  39af88040000         cmp      dword ptr [rdi + 0x488], ebp
0000000142cc197d  7d3b                 jge      0x142cc19ba
0000000142cc197f  488b8f80040000       mov      rcx, qword ptr [rdi + 0x480]
0000000142cc1986  89af88040000         mov      dword ptr [rdi + 0x488], ebp
0000000142cc198c  e86fc5feff           call     0x142cadf00
0000000142cc1991  8b8f88040000         mov      ecx, dword ptr [rdi + 0x488]
0000000142cc1997  4c8d0562902b00       lea      r8, [rip + 0x2b9062]
0000000142cc199e  c1e102               shl      ecx, 2
0000000142cc19a1  4533c9               xor      r9d, r9d
0000000142cc19a4  ba10000000           mov      edx, 0x10
0000000142cc19a9  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc19ae  e82dc5feff           call     0x142cadee0
0000000142cc19b3  48898780040000       mov      qword ptr [rdi + 0x480], rax
0000000142cc19ba  8bd5                 mov      edx, ebp
0000000142cc19bc  85f6                 test     esi, esi
0000000142cc19be  7e52                 jle      0x142cc1a12
0000000142cc19c0  4c8b4c2440           mov      r9, qword ptr [rsp + 0x40]
0000000142cc19c5  488bcd               mov      rcx, rbp
0000000142cc19c8  4c8bc5               mov      r8, rbp
0000000142cc19cb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc19d0  488b8788020000       mov      rax, qword ptr [rdi + 0x288]
0000000142cc19d7  41391400             cmp      dword ptr [r8 + rax], edx
0000000142cc19db  7524                 jne      0x142cc1a01
0000000142cc19dd  4138ac00af010000     cmp      byte ptr [r8 + rax + 0x1af], bpl
0000000142cc19e5  741a                 je       0x142cc1a01
0000000142cc19e7  41c7840094010000ffffffff mov      dword ptr [r8 + rax + 0x194], 0xffffffff
0000000142cc19f3  418911               mov      dword ptr [r9], edx
0000000142cc19f6  44893c8b             mov      dword ptr [rbx + rcx*4], r15d
0000000142cc19fa  41ffc7               inc      r15d
0000000142cc19fd  4983c104             add      r9, 4
0000000142cc1a01  ffc2                 inc      edx
0000000142cc1a03  48ffc1               inc      rcx
0000000142cc1a06  4981c0c0010000       add      r8, 0x1c0
0000000142cc1a0d  483bce               cmp      rcx, rsi
0000000142cc1a10  7cbe                 jl       0x142cc19d0
0000000142cc1a12  8bd5                 mov      edx, ebp
0000000142cc1a14  4d85f6               test     r14, r14
0000000142cc1a17  0f8e88000000         jle      0x142cc1aa5
0000000142cc1a1d  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cc1a22  4c8bc5               mov      r8, rbp
0000000142cc1a25  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc1a30  488b8f90030000       mov      rcx, qword ptr [rdi + 0x390]
0000000142cc1a37  4903c8               add      rcx, r8
0000000142cc1a3a  3991ac000000         cmp      dword ptr [rcx + 0xac], edx
0000000142cc1a40  7554                 jne      0x142cc1a96
0000000142cc1a42  4c6399b0000000       movsxd   r11, dword ptr [rcx + 0xb0]
0000000142cc1a49  4c8b9788020000       mov      r10, qword ptr [rdi + 0x288]
0000000142cc1a50  4969c3c0010000       imul     rax, r11, 0x1c0
0000000142cc1a57  4238ac10af010000     cmp      byte ptr [rax + r10 + 0x1af], bpl
0000000142cc1a5f  7435                 je       0x142cc1a96
0000000142cc1a61  4c6389bc000000       movsxd   r9, dword ptr [rcx + 0xbc]
0000000142cc1a68  4969c1c0010000       imul     rax, r9, 0x1c0
0000000142cc1a6f  4238ac10af010000     cmp      byte ptr [rax + r10 + 0x1af], bpl
0000000142cc1a77  741d                 je       0x142cc1a96
0000000142cc1a79  8916                 mov      dword ptr [rsi], edx
0000000142cc1a7b  41ffc4               inc      r12d
0000000142cc1a7e  428b049b             mov      eax, dword ptr [rbx + r11*4]
0000000142cc1a82  4883c604             add      rsi, 4
0000000142cc1a86  8981c8000000         mov      dword ptr [rcx + 0xc8], eax
0000000142cc1a8c  428b048b             mov      eax, dword ptr [rbx + r9*4]
0000000142cc1a90  8981cc000000         mov      dword ptr [rcx + 0xcc], eax
0000000142cc1a96  ffc2                 inc      edx
0000000142cc1a98  4981c0e0000000       add      r8, 0xe0
0000000142cc1a9f  4983ee01             sub      r14, 1
0000000142cc1aa3  758b                 jne      0x142cc1a30
0000000142cc1aa5  498bf5               mov      rsi, r13
0000000142cc1aa8  4585ed               test     r13d, r13d
0000000142cc1aab  4c8b6c2438           mov      r13, qword ptr [rsp + 0x38]
0000000142cc1ab0  448bd5               mov      r10d, ebp
0000000142cc1ab3  7e7a                 jle      0x142cc1b2f
0000000142cc1ab5  4c8bdd               mov      r11, rbp
0000000142cc1ab8  4d8bf5               mov      r14, r13
0000000142cc1abb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cc1ac0  488b8748030000       mov      rax, qword ptr [rdi + 0x348]
0000000142cc1ac7  453954030c           cmp      dword ptr [r11 + rax + 0xc], r10d
0000000142cc1acc  7554                 jne      0x142cc1b22
0000000142cc1ace  41807c035200         cmp      byte ptr [r11 + rax + 0x52], 0
0000000142cc1ad4  744c                 je       0x142cc1b22
0000000142cc1ad6  41807c035100         cmp      byte ptr [r11 + rax + 0x51], 0
0000000142cc1adc  7444                 je       0x142cc1b22
0000000142cc1ade  458916               mov      dword ptr [r14], r10d
0000000142cc1ae1  ffc5                 inc      ebp
0000000142cc1ae3  4c8b8fb8020000       mov      r9, qword ptr [rdi + 0x2b8]
0000000142cc1aea  4983c604             add      r14, 4
0000000142cc1aee  49634c0320           movsxd   rcx, dword ptr [r11 + rax + 0x20]
0000000142cc1af3  488d1449             lea      rdx, [rcx + rcx*2]
0000000142cc1af7  49634c0314           movsxd   rcx, dword ptr [r11 + rax + 0x14]
0000000142cc1afc  48c1e206             shl      rdx, 6
0000000142cc1b00  4e63440a50           movsxd   r8, dword ptr [rdx + r9 + 0x50]
0000000142cc1b05  488d1449             lea      rdx, [rcx + rcx*2]
0000000142cc1b09  48c1e206             shl      rdx, 6
0000000142cc1b0d  4a634c0a50           movsxd   rcx, dword ptr [rdx + r9 + 0x50]
0000000142cc1b12  8b148b               mov      edx, dword ptr [rbx + rcx*4]
0000000142cc1b15  41891403             mov      dword ptr [r11 + rax], edx
0000000142cc1b19  428b1483             mov      edx, dword ptr [rbx + r8*4]
0000000142cc1b1d  4189540304           mov      dword ptr [r11 + rax + 4], edx
0000000142cc1b22  41ffc2               inc      r10d
0000000142cc1b25  4983c358             add      r11, 0x58
0000000142cc1b29  4883ee01             sub      rsi, 1
0000000142cc1b2d  7591                 jne      0x142cc1ac0
0000000142cc1b2f  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cc1b34  488d542450           lea      rdx, [rsp + 0x50]
0000000142cc1b39  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000142cc1b3e  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000142cc1b46  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cc1b4b  4889bc2490000000     mov      qword ptr [rsp + 0x90], rdi
0000000142cc1b53  0f2800               movaps   xmm0, xmmword ptr [rax]
0000000142cc1b56  0f284810             movaps   xmm1, xmmword ptr [rax + 0x10]
0000000142cc1b5a  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cc1b5f  0f284020             movaps   xmm0, xmmword ptr [rax + 0x20]
0000000142cc1b63  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cc1b68  0f284830             movaps   xmm1, xmmword ptr [rax + 0x30]
0000000142cc1b6c  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc1b71  0f298c2480000000     movaps   xmmword ptr [rsp + 0x80], xmm1
0000000142cc1b79  4c89b42498000000     mov      qword ptr [rsp + 0x98], r14
0000000142cc1b81  4489bc24a0000000     mov      dword ptr [rsp + 0xa0], r15d
0000000142cc1b89  4c89ac24a8000000     mov      qword ptr [rsp + 0xa8], r13
0000000142cc1b91  89ac24b0000000       mov      dword ptr [rsp + 0xb0], ebp
0000000142cc1b98  4889b424b8000000     mov      qword ptr [rsp + 0xb8], rsi
0000000142cc1ba0  4489a424c0000000     mov      dword ptr [rsp + 0xc0], r12d
0000000142cc1ba8  e8e35e0300           call     0x142cf7a90
0000000142cc1bad  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000142cc1bb5  e826760300           call     0x142cf91e0
0000000142cc1bba  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cc1bbf  e8fcb50300           call     0x142cfd1c0
0000000142cc1bc4  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000142cc1bcc  e8af600300           call     0x142cf7c80
0000000142cc1bd1  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000142cc1bd9  e872620300           call     0x142cf7e50
0000000142cc1bde  488d8c24d0000000     lea      rcx, [rsp + 0xd0]
0000000142cc1be6  e825600300           call     0x142cf7c10
0000000142cc1beb  488bd3               mov      rdx, rbx
0000000142cc1bee  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1bf5  e806c70200           call     0x142cee300
0000000142cc1bfa  488bd6               mov      rdx, rsi
0000000142cc1bfd  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1c04  e8f7c60200           call     0x142cee300
0000000142cc1c09  498bd5               mov      rdx, r13
0000000142cc1c0c  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1c13  e8e8c60200           call     0x142cee300
0000000142cc1c18  498bd6               mov      rdx, r14
0000000142cc1c1b  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1c22  e8d9c60200           call     0x142cee300
0000000142cc1c27  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cc1c2c  e88fb50300           call     0x142cfd1c0
0000000142cc1c31  488d8fb0010000       lea      rcx, [rdi + 0x1b0]
0000000142cc1c38  488bd7               mov      rdx, rdi
0000000142cc1c3b  e830ddfeff           call     0x142caf970
0000000142cc1c40  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cc1c47  e864c60200           call     0x142cee2b0
0000000142cc1c4c  488b8c24b0010000     mov      rcx, qword ptr [rsp + 0x1b0]
0000000142cc1c54  4833cc               xor      rcx, rsp
0000000142cc1c57  e8e420a0ff           call     0x1426c3d40
0000000142cc1c5c  488b9c2410020000     mov      rbx, qword ptr [rsp + 0x210]
0000000142cc1c64  4881c4c0010000       add      rsp, 0x1c0
0000000142cc1c6b  415f                 pop      r15
0000000142cc1c6d  415e                 pop      r14
0000000142cc1c6f  415d                 pop      r13
0000000142cc1c71  415c                 pop      r12
0000000142cc1c73  5f                   pop      rdi
0000000142cc1c74  5e                   pop      rsi
0000000142cc1c75  5d                   pop      rbp
0000000142cc1c76  c3                   ret      
