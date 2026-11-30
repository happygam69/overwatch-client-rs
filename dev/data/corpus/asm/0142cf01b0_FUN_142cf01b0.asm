; 0x142cf01b0..0x142cf0355 linear .pdata disassembly
0000000142cf01b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf01b5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cf01ba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cf01bf  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf01c4  4156                 push     r14
0000000142cf01c6  4883ec20             sub      rsp, 0x20
0000000142cf01ca  488b4220             mov      rax, qword ptr [rdx + 0x20]
0000000142cf01ce  488d7108             lea      rsi, [rcx + 8]
0000000142cf01d2  4533f6               xor      r14d, r14d
0000000142cf01d5  488d7934             lea      rdi, [rcx + 0x34]
0000000142cf01d9  488bda               mov      rbx, rdx
0000000142cf01dc  488be9               mov      rbp, rcx
0000000142cf01df  4c8b5828             mov      r11, qword ptr [rax + 0x28]
0000000142cf01e3  4d8b5340             mov      r10, qword ptr [r11 + 0x40]
0000000142cf01e7  498b4238             mov      rax, qword ptr [r10 + 0x38]
0000000142cf01eb  83782805             cmp      dword ptr [rax + 0x28], 5
0000000142cf01ef  0f8585000000         jne      0x142cf027a
0000000142cf01f5  486317               movsxd   rdx, dword ptr [rdi]
0000000142cf01f8  8d4202               lea      eax, [rdx + 2]
0000000142cf01fb  8907                 mov      dword ptr [rdi], eax
0000000142cf01fd  4c8d0452             lea      r8, [rdx + rdx*2]
0000000142cf0201  498b4238             mov      rax, qword ptr [r10 + 0x38]
0000000142cf0205  49c1e005             shl      r8, 5
0000000142cf0209  4c0306               add      r8, qword ptr [rsi]
0000000142cf020c  4d8930               mov      qword ptr [r8], r14
0000000142cf020f  4d8d4860             lea      r9, [r8 + 0x60]
0000000142cf0213  4d897008             mov      qword ptr [r8 + 8], r14
0000000142cf0217  4d897010             mov      qword ptr [r8 + 0x10], r14
0000000142cf021b  45897018             mov      dword ptr [r8 + 0x18], r14d
0000000142cf021f  4d8931               mov      qword ptr [r9], r14
0000000142cf0222  4d897108             mov      qword ptr [r9 + 8], r14
0000000142cf0226  4d897110             mov      qword ptr [r9 + 0x10], r14
0000000142cf022a  45897118             mov      dword ptr [r9 + 0x18], r14d
0000000142cf022e  4d897040             mov      qword ptr [r8 + 0x40], r14
0000000142cf0232  4d897140             mov      qword ptr [r9 + 0x40], r14
0000000142cf0236  49895838             mov      qword ptr [r8 + 0x38], rbx
0000000142cf023a  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cf023e  4d897048             mov      qword ptr [r8 + 0x48], r14
0000000142cf0242  4d897148             mov      qword ptr [r9 + 0x48], r14
0000000142cf0246  4d894820             mov      qword ptr [r8 + 0x20], r9
0000000142cf024a  4d894120             mov      qword ptr [r9 + 0x20], r8
0000000142cf024e  488b5320             mov      rdx, qword ptr [rbx + 0x20]
0000000142cf0252  498b4a28             mov      rcx, qword ptr [r10 + 0x28]
0000000142cf0256  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cf025a  4d895030             mov      qword ptr [r8 + 0x30], r10
0000000142cf025e  4d894228             mov      qword ptr [r10 + 0x28], r8
0000000142cf0262  49894028             mov      qword ptr [r8 + 0x28], rax
0000000142cf0266  4c894030             mov      qword ptr [rax + 0x30], r8
0000000142cf026a  49895130             mov      qword ptr [r9 + 0x30], rdx
0000000142cf026e  4c894a28             mov      qword ptr [rdx + 0x28], r9
0000000142cf0272  49894928             mov      qword ptr [r9 + 0x28], rcx
0000000142cf0276  4c894930             mov      qword ptr [rcx + 0x30], r9
0000000142cf027a  488d4d50             lea      rcx, [rbp + 0x50]
0000000142cf027e  498bd3               mov      rdx, r11
0000000142cf0281  e83a0a0000           call     0x142cf0cc0
0000000142cf0286  488bd3               mov      rdx, rbx
0000000142cf0289  488bcd               mov      rcx, rbp
0000000142cf028c  e8dffaffff           call     0x142cefd70
0000000142cf0291  4c8bd8               mov      r11, rax
0000000142cf0294  488b6840             mov      rbp, qword ptr [rax + 0x40]
0000000142cf0298  488b4d38             mov      rcx, qword ptr [rbp + 0x38]
0000000142cf029c  83792805             cmp      dword ptr [rcx + 0x28], 5
0000000142cf02a0  0f858c000000         jne      0x142cf0332
0000000142cf02a6  4c6307               movsxd   r8, dword ptr [rdi]
0000000142cf02a9  418d4002             lea      eax, [r8 + 2]
0000000142cf02ad  8907                 mov      dword ptr [rdi], eax
0000000142cf02af  4f8d1440             lea      r10, [r8 + r8*2]
0000000142cf02b3  488b4538             mov      rax, qword ptr [rbp + 0x38]
0000000142cf02b7  49c1e205             shl      r10, 5
0000000142cf02bb  4c0316               add      r10, qword ptr [rsi]
0000000142cf02be  4d8932               mov      qword ptr [r10], r14
0000000142cf02c1  4d8d4a60             lea      r9, [r10 + 0x60]
0000000142cf02c5  4d897208             mov      qword ptr [r10 + 8], r14
0000000142cf02c9  4d897210             mov      qword ptr [r10 + 0x10], r14
0000000142cf02cd  45897218             mov      dword ptr [r10 + 0x18], r14d
0000000142cf02d1  4d8931               mov      qword ptr [r9], r14
0000000142cf02d4  4d897108             mov      qword ptr [r9 + 8], r14
0000000142cf02d8  4d897110             mov      qword ptr [r9 + 0x10], r14
0000000142cf02dc  45897118             mov      dword ptr [r9 + 0x18], r14d
0000000142cf02e0  4d897240             mov      qword ptr [r10 + 0x40], r14
0000000142cf02e4  4d897140             mov      qword ptr [r9 + 0x40], r14
0000000142cf02e8  49895a38             mov      qword ptr [r10 + 0x38], rbx
0000000142cf02ec  49894138             mov      qword ptr [r9 + 0x38], rax
0000000142cf02f0  4d897248             mov      qword ptr [r10 + 0x48], r14
0000000142cf02f4  4d897148             mov      qword ptr [r9 + 0x48], r14
0000000142cf02f8  4d894a20             mov      qword ptr [r10 + 0x20], r9
0000000142cf02fc  4d895120             mov      qword ptr [r9 + 0x20], r10
0000000142cf0300  488b5320             mov      rdx, qword ptr [rbx + 0x20]
0000000142cf0304  488b4d28             mov      rcx, qword ptr [rbp + 0x28]
0000000142cf0308  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cf030c  49896a30             mov      qword ptr [r10 + 0x30], rbp
0000000142cf0310  4c895528             mov      qword ptr [rbp + 0x28], r10
0000000142cf0314  49894228             mov      qword ptr [r10 + 0x28], rax
0000000142cf0318  4c895030             mov      qword ptr [rax + 0x30], r10
0000000142cf031c  49895130             mov      qword ptr [r9 + 0x30], rdx
0000000142cf0320  4c894a28             mov      qword ptr [rdx + 0x28], r9
0000000142cf0324  49894928             mov      qword ptr [r9 + 0x28], rcx
0000000142cf0328  4c894930             mov      qword ptr [rcx + 0x30], r9
0000000142cf032c  4d895340             mov      qword ptr [r11 + 0x40], r10
0000000142cf0330  eb08                 jmp      0x142cf033a
0000000142cf0332  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000142cf0336  49894340             mov      qword ptr [r11 + 0x40], rax
0000000142cf033a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf033f  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cf0344  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cf0349  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142cf034e  4883c420             add      rsp, 0x20
0000000142cf0352  415e                 pop      r14
0000000142cf0354  c3                   ret      
