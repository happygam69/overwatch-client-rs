; 0x142cbd210..0x142cbd50a linear .pdata disassembly
0000000142cbd210  488bc4               mov      rax, rsp
0000000142cbd213  48895818             mov      qword ptr [rax + 0x18], rbx
0000000142cbd217  55                   push     rbp
0000000142cbd218  56                   push     rsi
0000000142cbd219  57                   push     rdi
0000000142cbd21a  4154                 push     r12
0000000142cbd21c  4155                 push     r13
0000000142cbd21e  4156                 push     r14
0000000142cbd220  4157                 push     r15
0000000142cbd222  488da838fcffff       lea      rbp, [rax - 0x3c8]
0000000142cbd229  4881ec90040000       sub      rsp, 0x490
0000000142cbd230  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cbd234  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cbd238  488b05018de000       mov      rax, qword ptr [rip + 0xe08d01]
0000000142cbd23f  4833c4               xor      rax, rsp
0000000142cbd242  48898560030000       mov      qword ptr [rbp + 0x360], rax
0000000142cbd249  498bc0               mov      rax, r8
0000000142cbd24c  44884c2430           mov      byte ptr [rsp + 0x30], r9b
0000000142cbd251  41bd04000000         mov      r13d, 4
0000000142cbd257  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cbd25c  4c896c2448           mov      qword ptr [rsp + 0x48], r13
0000000142cbd261  4c8d7144             lea      r14, [rcx + 0x44]
0000000142cbd265  450fb6f9             movzx    r15d, r9b
0000000142cbd269  488bf2               mov      rsi, rdx
0000000142cbd26c  0f1f4000             nop      dword ptr [rax]
0000000142cbd270  41f6c701             test     r15b, 1
0000000142cbd274  0f8441020000         je       0x142cbd4bb
0000000142cbd27a  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cbd27d  0f107810             movups   xmm7, xmmword ptr [rax + 0x10]
0000000142cbd281  418b06               mov      eax, dword ptr [r14]
0000000142cbd284  83f8ff               cmp      eax, -1
0000000142cbd287  0f8429020000         je       0x142cbd4b6
0000000142cbd28d  4d8b66ec             mov      r12, qword ptr [r14 - 0x14]
0000000142cbd291  488d4c2458           lea      rcx, [rsp + 0x58]
0000000142cbd296  ba00010000           mov      edx, 0x100
0000000142cbd29b  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142cbd2a0  89955c030000         mov      dword ptr [rbp + 0x35c], edx
0000000142cbd2a6  4c8d2d53d72b00       lea      r13, [rip + 0x2bd753]
0000000142cbd2ad  89442458             mov      dword ptr [rsp + 0x58], eax
0000000142cbd2b1  41bf02000000         mov      r15d, 2
0000000142cbd2b7  c7855803000001000000 mov      dword ptr [rbp + 0x358], 1
0000000142cbd2c1  448b8558030000       mov      r8d, dword ptr [rbp + 0x358]
0000000142cbd2c8  0f28c7               movaps   xmm0, xmm7
0000000142cbd2cb  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cbd2d0  41ffc8               dec      r8d
0000000142cbd2d3  44898558030000       mov      dword ptr [rbp + 0x358], r8d
0000000142cbd2da  4963c8               movsxd   rcx, r8d
0000000142cbd2dd  48631c88             movsxd   rbx, dword ptr [rax + rcx*4]
0000000142cbd2e1  48c1e306             shl      rbx, 6
0000000142cbd2e5  420f104c2310         movups   xmm1, xmmword ptr [rbx + r12 + 0x10]
0000000142cbd2eb  420f5c0423           subps    xmm0, xmmword ptr [rbx + r12]
0000000142cbd2f0  0f5cce               subps    xmm1, xmm6
0000000142cbd2f3  0f56c8               orps     xmm1, xmm0
0000000142cbd2f6  0f50c1               movmskps eax, xmm1
0000000142cbd2f9  a807                 test     al, 7
0000000142cbd2fb  0f8589010000         jne      0x142cbd48a
0000000142cbd301  42837c233400         cmp      dword ptr [rbx + r12 + 0x34], 0
0000000142cbd307  756c                 jne      0x142cbd375
0000000142cbd309  4a637c2320           movsxd   rdi, dword ptr [rbx + r12 + 0x20]
0000000142cbd30e  488d4e08             lea      rcx, [rsi + 8]
0000000142cbd312  488b06               mov      rax, qword ptr [rsi]
0000000142cbd315  488d1c7f             lea      rbx, [rdi + rdi*2]
0000000142cbd319  488b90b8020000       mov      rdx, qword ptr [rax + 0x2b8]
0000000142cbd320  4881c298000000       add      rdx, 0x98
0000000142cbd327  48c1e306             shl      rbx, 6
0000000142cbd32b  4803d3               add      rdx, rbx
0000000142cbd32e  e81de0ffff           call     0x142cbb350
0000000142cbd333  84c0                 test     al, al
0000000142cbd335  0f8449010000         je       0x142cbd484
0000000142cbd33b  488b0e               mov      rcx, qword ptr [rsi]
0000000142cbd33e  488d542438           lea      rdx, [rsp + 0x38]
0000000142cbd343  897c2438             mov      dword ptr [rsp + 0x38], edi
0000000142cbd347  0fb78194010000       movzx    eax, word ptr [rcx + 0x194]
0000000142cbd34e  668944243e           mov      word ptr [rsp + 0x3e], ax
0000000142cbd353  488b81b8020000       mov      rax, qword ptr [rcx + 0x2b8]
0000000142cbd35a  0fb78c18a8000000     movzx    ecx, word ptr [rax + rbx + 0xa8]
0000000142cbd362  66894c243c           mov      word ptr [rsp + 0x3c], cx
0000000142cbd367  488b4e28             mov      rcx, qword ptr [rsi + 0x28]
0000000142cbd36b  e820400000           call     0x142cc1390
0000000142cbd370  e90f010000           jmp      0x142cbd484
0000000142cbd375  443bc2               cmp      r8d, edx
0000000142cbd378  7561                 jne      0x142cbd3db
0000000142cbd37a  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cbd37f  8bca                 mov      ecx, edx
0000000142cbd381  d1f9                 sar      ecx, 1
0000000142cbd383  4d8bc5               mov      r8, r13
0000000142cbd386  03ca                 add      ecx, edx
0000000142cbd388  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbd38d  413bcf               cmp      ecx, r15d
0000000142cbd390  ba10000000           mov      edx, 0x10
0000000142cbd395  410f4ccf             cmovl    ecx, r15d
0000000142cbd399  4533c9               xor      r9d, r9d
0000000142cbd39c  898d5c030000         mov      dword ptr [rbp + 0x35c], ecx
0000000142cbd3a2  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cbd3a9  e8320bffff           call     0x142cadee0
0000000142cbd3ae  4c638558030000       movsxd   r8, dword ptr [rbp + 0x358]
0000000142cbd3b5  488bd7               mov      rdx, rdi
0000000142cbd3b8  49c1e002             shl      r8, 2
0000000142cbd3bc  488bc8               mov      rcx, rax
0000000142cbd3bf  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cbd3c4  e8e70e2400           call     0x142efe2b0
0000000142cbd3c9  488d442458           lea      rax, [rsp + 0x58]
0000000142cbd3ce  483bf8               cmp      rdi, rax
0000000142cbd3d1  7408                 je       0x142cbd3db
0000000142cbd3d3  488bcf               mov      rcx, rdi
0000000142cbd3d6  e8250bffff           call     0x142cadf00
0000000142cbd3db  428b4c232c           mov      ecx, dword ptr [rbx + r12 + 0x2c]
0000000142cbd3e0  48639558030000       movsxd   rdx, dword ptr [rbp + 0x358]
0000000142cbd3e7  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cbd3ec  890c90               mov      dword ptr [rax + rdx*4], ecx
0000000142cbd3ef  8b8558030000         mov      eax, dword ptr [rbp + 0x358]
0000000142cbd3f5  8b8d5c030000         mov      ecx, dword ptr [rbp + 0x35c]
0000000142cbd3fb  ffc0                 inc      eax
0000000142cbd3fd  898558030000         mov      dword ptr [rbp + 0x358], eax
0000000142cbd403  3bc1                 cmp      eax, ecx
0000000142cbd405  7567                 jne      0x142cbd46e
0000000142cbd407  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cbd40c  8bc1                 mov      eax, ecx
0000000142cbd40e  d1f8                 sar      eax, 1
0000000142cbd410  4d8bc5               mov      r8, r13
0000000142cbd413  03c8                 add      ecx, eax
0000000142cbd415  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbd41a  413bcf               cmp      ecx, r15d
0000000142cbd41d  ba10000000           mov      edx, 0x10
0000000142cbd422  410f4ccf             cmovl    ecx, r15d
0000000142cbd426  4533c9               xor      r9d, r9d
0000000142cbd429  898d5c030000         mov      dword ptr [rbp + 0x35c], ecx
0000000142cbd42f  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cbd436  e8a50affff           call     0x142cadee0
0000000142cbd43b  4c638558030000       movsxd   r8, dword ptr [rbp + 0x358]
0000000142cbd442  488bd7               mov      rdx, rdi
0000000142cbd445  49c1e002             shl      r8, 2
0000000142cbd449  488bc8               mov      rcx, rax
0000000142cbd44c  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cbd451  e85a0e2400           call     0x142efe2b0
0000000142cbd456  488d442458           lea      rax, [rsp + 0x58]
0000000142cbd45b  483bf8               cmp      rdi, rax
0000000142cbd45e  7408                 je       0x142cbd468
0000000142cbd460  488bcf               mov      rcx, rdi
0000000142cbd463  e8980affff           call     0x142cadf00
0000000142cbd468  8b8558030000         mov      eax, dword ptr [rbp + 0x358]
0000000142cbd46e  428b4c2330           mov      ecx, dword ptr [rbx + r12 + 0x30]
0000000142cbd473  4863d0               movsxd   rdx, eax
0000000142cbd476  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cbd47b  890c90               mov      dword ptr [rax + rdx*4], ecx
0000000142cbd47e  ff8558030000         inc      dword ptr [rbp + 0x358]
0000000142cbd484  8b955c030000         mov      edx, dword ptr [rbp + 0x35c]
0000000142cbd48a  83bd5803000000       cmp      dword ptr [rbp + 0x358], 0
0000000142cbd491  0f8f2afeffff         jg       0x142cbd2c1
0000000142cbd497  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000142cbd49c  488d442458           lea      rax, [rsp + 0x58]
0000000142cbd4a1  440fb67c2430         movzx    r15d, byte ptr [rsp + 0x30]
0000000142cbd4a7  4c8b6c2448           mov      r13, qword ptr [rsp + 0x48]
0000000142cbd4ac  483bc8               cmp      rcx, rax
0000000142cbd4af  7405                 je       0x142cbd4b6
0000000142cbd4b1  e84a0affff           call     0x142cadf00
0000000142cbd4b6  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cbd4bb  41d0ef               shr      r15b, 1
0000000142cbd4be  4983c628             add      r14, 0x28
0000000142cbd4c2  4983ed01             sub      r13, 1
0000000142cbd4c6  44887c2430           mov      byte ptr [rsp + 0x30], r15b
0000000142cbd4cb  4c896c2448           mov      qword ptr [rsp + 0x48], r13
0000000142cbd4d0  0f859afdffff         jne      0x142cbd270
0000000142cbd4d6  488b8d60030000       mov      rcx, qword ptr [rbp + 0x360]
0000000142cbd4dd  4833cc               xor      rcx, rsp
0000000142cbd4e0  e85b68a0ff           call     0x1426c3d40
0000000142cbd4e5  4c8d9c2490040000     lea      r11, [rsp + 0x490]
0000000142cbd4ed  498b5b50             mov      rbx, qword ptr [r11 + 0x50]
0000000142cbd4f1  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cbd4f6  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cbd4fb  498be3               mov      rsp, r11
0000000142cbd4fe  415f                 pop      r15
0000000142cbd500  415e                 pop      r14
0000000142cbd502  415d                 pop      r13
0000000142cbd504  415c                 pop      r12
0000000142cbd506  5f                   pop      rdi
0000000142cbd507  5e                   pop      rsi
0000000142cbd508  5d                   pop      rbp
0000000142cbd509  c3                   ret      
