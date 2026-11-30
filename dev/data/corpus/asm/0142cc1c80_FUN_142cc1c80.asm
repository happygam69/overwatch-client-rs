; 0x142cc1c80..0x142cc250b linear .pdata disassembly
0000000142cc1c80  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cc1c85  55                   push     rbp
0000000142cc1c86  56                   push     rsi
0000000142cc1c87  57                   push     rdi
0000000142cc1c88  4154                 push     r12
0000000142cc1c8a  4155                 push     r13
0000000142cc1c8c  4156                 push     r14
0000000142cc1c8e  4157                 push     r15
0000000142cc1c90  4881ec50010000       sub      rsp, 0x150
0000000142cc1c97  488b05a242e000       mov      rax, qword ptr [rip + 0xe042a2]
0000000142cc1c9e  4833c4               xor      rax, rsp
0000000142cc1ca1  4889842440010000     mov      qword ptr [rsp + 0x140], rax
0000000142cc1ca9  8b818c010000         mov      eax, dword ptr [rcx + 0x18c]
0000000142cc1caf  33ff                 xor      edi, edi
0000000142cc1cb1  48899424b0000000     mov      qword ptr [rsp + 0xb0], rdx
0000000142cc1cb9  488bd9               mov      rbx, rcx
0000000142cc1cbc  89442440             mov      dword ptr [rsp + 0x40], eax
0000000142cc1cc0  3dffffff7f           cmp      eax, 0x7fffffff
0000000142cc1cc5  720f                 jb       0x142cc1cd6
0000000142cc1cc7  e854fbffff           call     0x142cc1820
0000000142cc1ccc  89bb8c010000         mov      dword ptr [rbx + 0x18c], edi
0000000142cc1cd2  897c2440             mov      dword ptr [rsp + 0x40], edi
0000000142cc1cd6  8b9390020000         mov      edx, dword ptr [rbx + 0x290]
0000000142cc1cdc  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000142cc1ce3  c1e202               shl      edx, 2
0000000142cc1ce6  89bb88010000         mov      dword ptr [rbx + 0x188], edi
0000000142cc1cec  48897c2470           mov      qword ptr [rsp + 0x70], rdi
0000000142cc1cf1  e8eac30200           call     0x142cee0e0
0000000142cc1cf6  8bab98020000         mov      ebp, dword ptr [rbx + 0x298]
0000000142cc1cfc  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000142cc1d03  8bbb58030000         mov      edi, dword ptr [rbx + 0x358]
0000000142cc1d09  4c8bf8               mov      r15, rax
0000000142cc1d0c  8bb3a0030000         mov      esi, dword ptr [rbx + 0x3a0]
0000000142cc1d12  c1e502               shl      ebp, 2
0000000142cc1d15  8bd5                 mov      edx, ebp
0000000142cc1d17  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cc1d1c  e8bfc30200           call     0x142cee0e0
0000000142cc1d21  8d14bd00000000       lea      edx, [rdi*4]
0000000142cc1d28  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cc1d2d  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000142cc1d34  4c8bf0               mov      r14, rax
0000000142cc1d37  e8a4c30200           call     0x142cee0e0
0000000142cc1d3c  8d14b500000000       lea      edx, [rsi*4]
0000000142cc1d43  4889842498000000     mov      qword ptr [rsp + 0x98], rax
0000000142cc1d4b  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000142cc1d52  4c8be8               mov      r13, rax
0000000142cc1d55  e886c30200           call     0x142cee0e0
0000000142cc1d5a  8bd5                 mov      edx, ebp
0000000142cc1d5c  4889442478           mov      qword ptr [rsp + 0x78], rax
0000000142cc1d61  488d8b90000000       lea      rcx, [rbx + 0x90]
0000000142cc1d68  e873c30200           call     0x142cee0e0
0000000142cc1d6d  4c8be0               mov      r12, rax
0000000142cc1d70  4c8d15898c2b00       lea      r10, [rip + 0x2b8c89]
0000000142cc1d77  4863838c040000       movsxd   rax, dword ptr [rbx + 0x48c]
0000000142cc1d7e  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142cc1d86  4885c0               test     rax, rax
0000000142cc1d89  0f8e3a060000         jle      0x142cc23c9
0000000142cc1d8f  33ff                 xor      edi, edi
0000000142cc1d91  41bb02000000         mov      r11d, 2
0000000142cc1d97  448bc7               mov      r8d, edi
0000000142cc1d9a  4889bc24a0000000     mov      qword ptr [rsp + 0xa0], rdi
0000000142cc1da2  0f1f4000             nop      dword ptr [rax]
0000000142cc1da6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc1db0  488b8380040000       mov      rax, qword ptr [rbx + 0x480]
0000000142cc1db7  4e630480             movsxd   r8, dword ptr [rax + r8*4]
0000000142cc1dbb  4183f8ff             cmp      r8d, -1
0000000142cc1dbf  0f84de050000         je       0x142cc23a3
0000000142cc1dc5  8b442440             mov      eax, dword ptr [rsp + 0x40]
0000000142cc1dc9  4969d0c0010000       imul     rdx, r8, 0x1c0
0000000142cc1dd0  48039388020000       add      rdx, qword ptr [rbx + 0x288]
0000000142cc1dd7  398290010000         cmp      dword ptr [rdx + 0x190], eax
0000000142cc1ddd  0f87c0050000         ja       0x142cc23a3
0000000142cc1de3  80baaf01000000       cmp      byte ptr [rdx + 0x1af], 0
0000000142cc1dea  0f84b3050000         je       0x142cc23a3
0000000142cc1df0  80bab601000000       cmp      byte ptr [rdx + 0x1b6], 0
0000000142cc1df7  0f85a6050000         jne      0x142cc23a3
0000000142cc1dfd  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cc1e02  41bd01000000         mov      r13d, 1
0000000142cc1e08  897c2438             mov      dword ptr [rsp + 0x38], edi
0000000142cc1e0c  4889bc2488000000     mov      qword ptr [rsp + 0x88], rdi
0000000142cc1e14  897c243c             mov      dword ptr [rsp + 0x3c], edi
0000000142cc1e18  448901               mov      dword ptr [rcx], r8d
0000000142cc1e1b  458906               mov      dword ptr [r14], r8d
0000000142cc1e1e  43893c84             mov      dword ptr [r12 + r8*4], edi
0000000142cc1e22  ff838c010000         inc      dword ptr [rbx + 0x18c]
0000000142cc1e28  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc1e2e  4889bc2490000000     mov      qword ptr [rsp + 0x90], rdi
0000000142cc1e36  418bfd               mov      edi, r13d
0000000142cc1e39  448bff               mov      r15d, edi
0000000142cc1e3c  48897c2458           mov      qword ptr [rsp + 0x58], rdi
0000000142cc1e41  898290010000         mov      dword ptr [rdx + 0x190], eax
0000000142cc1e47  44896c2430           mov      dword ptr [rsp + 0x30], r13d
0000000142cc1e4c  eb0b                 jmp      0x142cc1e59
0000000142cc1e4e  6690                 nop      
0000000142cc1e50  8b7c2430             mov      edi, dword ptr [rsp + 0x30]
0000000142cc1e54  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cc1e59  418bc5               mov      eax, r13d
0000000142cc1e5c  41ffcd               dec      r13d
0000000142cc1e5f  48635481fc           movsxd   rdx, dword ptr [rcx + rax*4 - 4]
0000000142cc1e64  4869f2c0010000       imul     rsi, rdx, 0x1c0
0000000142cc1e6b  44896c2434           mov      dword ptr [rsp + 0x34], r13d
0000000142cc1e70  4c8d68ff             lea      r13, [rax - 1]
0000000142cc1e74  4803b388020000       add      rsi, qword ptr [rbx + 0x288]
0000000142cc1e7b  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000142cc1e80  4889b424a8000000     mov      qword ptr [rsp + 0xa8], rsi
0000000142cc1e88  83be94010000ff       cmp      dword ptr [rsi + 0x194], -1
0000000142cc1e8f  7540                 jne      0x142cc1ed1
0000000142cc1e91  488b8b78010000       mov      rcx, qword ptr [rbx + 0x178]
0000000142cc1e98  4885c9               test     rcx, rcx
0000000142cc1e9b  7434                 je       0x142cc1ed1
0000000142cc1e9d  0fb78698010000       movzx    eax, word ptr [rsi + 0x198]
0000000142cc1ea4  6689442464           mov      word ptr [rsp + 0x64], ax
0000000142cc1ea9  0fb78394010000       movzx    eax, word ptr [rbx + 0x194]
0000000142cc1eb0  6689442466           mov      word ptr [rsp + 0x66], ax
0000000142cc1eb5  488b01               mov      rax, qword ptr [rcx]
0000000142cc1eb8  89542460             mov      dword ptr [rsp + 0x60], edx
0000000142cc1ebc  488b542460           mov      rdx, qword ptr [rsp + 0x60]
0000000142cc1ec1  ff5008               call     qword ptr [rax + 8]
0000000142cc1ec4  4c8d15358b2b00       lea      r10, [rip + 0x2b8b35]
0000000142cc1ecb  41bb02000000         mov      r11d, 2
0000000142cc1ed1  8b8658010000         mov      eax, dword ptr [rsi + 0x158]
0000000142cc1ed7  c686ae01000000       mov      byte ptr [rsi + 0x1ae], 0
0000000142cc1ede  c78694010000ffffffff mov      dword ptr [rsi + 0x194], 0xffffffff
0000000142cc1ee8  89442444             mov      dword ptr [rsp + 0x44], eax
0000000142cc1eec  83f8ff               cmp      eax, -1
0000000142cc1eef  0f8451020000         je       0x142cc2146
0000000142cc1ef5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc1f00  4898                 cdqe     
0000000142cc1f02  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc1f06  488b83b8020000       mov      rax, qword ptr [rbx + 0x2b8]
0000000142cc1f0d  48c1e106             shl      rcx, 6
0000000142cc1f11  448b740148           mov      r14d, dword ptr [rcx + rax + 0x48]
0000000142cc1f16  4183feff             cmp      r14d, -1
0000000142cc1f1a  0f84e7010000         je       0x142cc2107
0000000142cc1f20  418bee               mov      ebp, r14d
0000000142cc1f23  4183e601             and      r14d, 1
0000000142cc1f27  d1fd                 sar      ebp, 1
0000000142cc1f29  4863c5               movsxd   rax, ebp
0000000142cc1f2c  486bf058             imul     rsi, rax, 0x58
0000000142cc1f30  4b8d0476             lea      rax, [r14 + r14*2]
0000000142cc1f34  458bfe               mov      r15d, r14d
0000000142cc1f37  4803b348030000       add      rsi, qword ptr [rbx + 0x348]
0000000142cc1f3e  448b74861c           mov      r14d, dword ptr [rsi + rax*4 + 0x1c]
0000000142cc1f43  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc1f49  394608               cmp      dword ptr [rsi + 8], eax
0000000142cc1f4c  0f849e010000         je       0x142cc20f0
0000000142cc1f52  807e5100             cmp      byte ptr [rsi + 0x51], 0
0000000142cc1f56  0f8494010000         je       0x142cc20f0
0000000142cc1f5c  837e4cff             cmp      dword ptr [rsi + 0x4c], -1
0000000142cc1f60  0f8591000000         jne      0x142cc1ff7
0000000142cc1f66  8b839c040000         mov      eax, dword ptr [rbx + 0x49c]
0000000142cc1f6c  89464c               mov      dword ptr [rsi + 0x4c], eax
0000000142cc1f6f  8b8b98040000         mov      ecx, dword ptr [rbx + 0x498]
0000000142cc1f75  398b9c040000         cmp      dword ptr [rbx + 0x49c], ecx
0000000142cc1f7b  7563                 jne      0x142cc1fe0
0000000142cc1f7d  8bc1                 mov      eax, ecx
0000000142cc1f7f  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000142cc1f84  d1f8                 sar      eax, 1
0000000142cc1f86  4d8bc2               mov      r8, r10
0000000142cc1f89  03c8                 add      ecx, eax
0000000142cc1f8b  ba10000000           mov      edx, 0x10
0000000142cc1f90  83f902               cmp      ecx, 2
0000000142cc1f93  410f4ccb             cmovl    ecx, r11d
0000000142cc1f97  4533c9               xor      r9d, r9d
0000000142cc1f9a  898b98040000         mov      dword ptr [rbx + 0x498], ecx
0000000142cc1fa0  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cc1fa7  e834bffeff           call     0x142cadee0
0000000142cc1fac  4c63839c040000       movsxd   r8, dword ptr [rbx + 0x49c]
0000000142cc1fb3  488bc8               mov      rcx, rax
0000000142cc1fb6  488b9390040000       mov      rdx, qword ptr [rbx + 0x490]
0000000142cc1fbd  488bf8               mov      rdi, rax
0000000142cc1fc0  49c1e002             shl      r8, 2
0000000142cc1fc4  e8e7c22300           call     0x142efe2b0
0000000142cc1fc9  488b8b90040000       mov      rcx, qword ptr [rbx + 0x490]
0000000142cc1fd0  e82bbffeff           call     0x142cadf00
0000000142cc1fd5  4889bb90040000       mov      qword ptr [rbx + 0x490], rdi
0000000142cc1fdc  8b7c2430             mov      edi, dword ptr [rsp + 0x30]
0000000142cc1fe0  48638b9c040000       movsxd   rcx, dword ptr [rbx + 0x49c]
0000000142cc1fe7  488b8390040000       mov      rax, qword ptr [rbx + 0x490]
0000000142cc1fee  892c88               mov      dword ptr [rax + rcx*4], ebp
0000000142cc1ff1  ff839c040000         inc      dword ptr [rbx + 0x49c]
0000000142cc1ff7  807e5200             cmp      byte ptr [rsi + 0x52], 0
0000000142cc1ffb  0f84ef000000         je       0x142cc20f0
0000000142cc2001  4c8b942488000000     mov      r10, qword ptr [rsp + 0x88]
0000000142cc2009  4b8d0c7f             lea      rcx, [r15 + r15*2]
0000000142cc200d  488b842498000000     mov      rax, qword ptr [rsp + 0x98]
0000000142cc2015  ff442438             inc      dword ptr [rsp + 0x38]
0000000142cc2019  48c1e102             shl      rcx, 2
0000000142cc201d  42892c90             mov      dword ptr [rax + r10*4], ebp
0000000142cc2021  49ffc2               inc      r10
0000000142cc2024  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc202a  894608               mov      dword ptr [rsi + 8], eax
0000000142cc202d  488bc6               mov      rax, rsi
0000000142cc2030  482bc1               sub      rax, rcx
0000000142cc2033  4c89942488000000     mov      qword ptr [rsp + 0x88], r10
0000000142cc203b  48634020             movsxd   rax, dword ptr [rax + 0x20]
0000000142cc203f  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc2043  488b83b8020000       mov      rax, qword ptr [rbx + 0x2b8]
0000000142cc204a  48c1e106             shl      rcx, 6
0000000142cc204e  4863540150           movsxd   rdx, dword ptr [rcx + rax + 0x50]
0000000142cc2053  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc2059  4c69c2c0010000       imul     r8, rdx, 0x1c0
0000000142cc2060  4c038388020000       add      r8, qword ptr [rbx + 0x288]
0000000142cc2067  41398090010000       cmp      dword ptr [r8 + 0x190], eax
0000000142cc206e  7450                 je       0x142cc20c0
0000000142cc2070  4180b8ac01000002     cmp      byte ptr [r8 + 0x1ac], 2
0000000142cc2078  7410                 je       0x142cc208a
0000000142cc207a  488b442448           mov      rax, qword ptr [rsp + 0x48]
0000000142cc207f  ff442434             inc      dword ptr [rsp + 0x34]
0000000142cc2083  428914a8             mov      dword ptr [rax + r13*4], edx
0000000142cc2087  49ffc5               inc      r13
0000000142cc208a  488b442458           mov      rax, qword ptr [rsp + 0x58]
0000000142cc208f  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000142cc2094  891481               mov      dword ptr [rcx + rax*4], edx
0000000142cc2097  488d0c9500000000     lea      rcx, [rdx*4]
0000000142cc209f  42893c21             mov      dword ptr [rcx + r12], edi
0000000142cc20a3  ffc7                 inc      edi
0000000142cc20a5  48ffc0               inc      rax
0000000142cc20a8  897c2430             mov      dword ptr [rsp + 0x30], edi
0000000142cc20ac  4889442458           mov      qword ptr [rsp + 0x58], rax
0000000142cc20b1  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc20b7  41898090010000       mov      dword ptr [r8 + 0x190], eax
0000000142cc20be  eb08                 jmp      0x142cc20c8
0000000142cc20c0  488d0c9500000000     lea      rcx, [rdx*4]
0000000142cc20c8  4585ff               test     r15d, r15d
0000000142cc20cb  7511                 jne      0x142cc20de
0000000142cc20cd  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cc20d2  418b0484             mov      eax, dword ptr [r12 + rax*4]
0000000142cc20d6  8906                 mov      dword ptr [rsi], eax
0000000142cc20d8  428b0421             mov      eax, dword ptr [rcx + r12]
0000000142cc20dc  eb0f                 jmp      0x142cc20ed
0000000142cc20de  428b0421             mov      eax, dword ptr [rcx + r12]
0000000142cc20e2  8906                 mov      dword ptr [rsi], eax
0000000142cc20e4  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cc20e9  418b0484             mov      eax, dword ptr [r12 + rax*4]
0000000142cc20ed  894604               mov      dword ptr [rsi + 4], eax
0000000142cc20f0  4c8d1509892b00       lea      r10, [rip + 0x2b8909]
0000000142cc20f7  41bb02000000         mov      r11d, 2
0000000142cc20fd  4183feff             cmp      r14d, -1
0000000142cc2101  0f8519feffff         jne      0x142cc1f20
0000000142cc2107  4863442444           movsxd   rax, dword ptr [rsp + 0x44]
0000000142cc210c  4c8d15ed882b00       lea      r10, [rip + 0x2b88ed]
0000000142cc2113  41bb02000000         mov      r11d, 2
0000000142cc2119  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc211d  488b83b8020000       mov      rax, qword ptr [rbx + 0x2b8]
0000000142cc2124  48c1e106             shl      rcx, 6
0000000142cc2128  8b440154             mov      eax, dword ptr [rcx + rax + 0x54]
0000000142cc212c  89442444             mov      dword ptr [rsp + 0x44], eax
0000000142cc2130  83f8ff               cmp      eax, -1
0000000142cc2133  0f85c7fdffff         jne      0x142cc1f00
0000000142cc2139  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000142cc213e  488bb424a8000000     mov      rsi, qword ptr [rsp + 0xa8]
0000000142cc2146  8bb660010000         mov      esi, dword ptr [rsi + 0x160]
0000000142cc214c  8b6c2430             mov      ebp, dword ptr [rsp + 0x30]
0000000142cc2150  83feff               cmp      esi, -1
0000000142cc2153  0f8447010000         je       0x142cc22a0
0000000142cc2159  4c636c2434           movsxd   r13, dword ptr [rsp + 0x34]
0000000142cc215e  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cc2163  4e8d34a9             lea      r14, [rcx + r13*4]
0000000142cc2167  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cc2170  448bde               mov      r11d, esi
0000000142cc2173  83e601               and      esi, 1
0000000142cc2176  41d1fb               sar      r11d, 1
0000000142cc2179  4963c3               movsxd   rax, r11d
0000000142cc217c  4869d0e0000000       imul     rdx, rax, 0xe0
0000000142cc2183  488d0476             lea      rax, [rsi + rsi*2]
0000000142cc2187  8bfe                 mov      edi, esi
0000000142cc2189  48039390030000       add      rdx, qword ptr [rbx + 0x390]
0000000142cc2190  8bb482b4000000       mov      esi, dword ptr [rdx + rax*4 + 0xb4]
0000000142cc2197  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc219d  3982a0000000         cmp      dword ptr [rdx + 0xa0], eax
0000000142cc21a3  0f84e3000000         je       0x142cc228c
0000000142cc21a9  488d0c7f             lea      rcx, [rdi + rdi*2]
0000000142cc21ad  488bc2               mov      rax, rdx
0000000142cc21b0  48c1e102             shl      rcx, 2
0000000142cc21b4  482bc1               sub      rax, rcx
0000000142cc21b7  4c6388bc000000       movsxd   r9, dword ptr [rax + 0xbc]
0000000142cc21be  4d69c1c0010000       imul     r8, r9, 0x1c0
0000000142cc21c5  4c038388020000       add      r8, qword ptr [rbx + 0x288]
0000000142cc21cc  4180b8af01000000     cmp      byte ptr [r8 + 0x1af], 0
0000000142cc21d4  0f84b2000000         je       0x142cc228c
0000000142cc21da  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
0000000142cc21e2  488b4c2478           mov      rcx, qword ptr [rsp + 0x78]
0000000142cc21e7  ff44243c             inc      dword ptr [rsp + 0x3c]
0000000142cc21eb  44891c81             mov      dword ptr [rcx + rax*4], r11d
0000000142cc21ef  48ffc0               inc      rax
0000000142cc21f2  4889842490000000     mov      qword ptr [rsp + 0x90], rax
0000000142cc21fa  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc2200  8982a0000000         mov      dword ptr [rdx + 0xa0], eax
0000000142cc2206  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc220c  41398090010000       cmp      dword ptr [r8 + 0x190], eax
0000000142cc2213  743d                 je       0x142cc2252
0000000142cc2215  4180b8ac01000002     cmp      byte ptr [r8 + 0x1ac], 2
0000000142cc221d  740a                 je       0x142cc2229
0000000142cc221f  41ffc5               inc      r13d
0000000142cc2222  45890e               mov      dword ptr [r14], r9d
0000000142cc2225  4983c604             add      r14, 4
0000000142cc2229  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cc222e  4a8d0c8d00000000     lea      rcx, [r9*4]
0000000142cc2236  46890cb8             mov      dword ptr [rax + r15*4], r9d
0000000142cc223a  42892c21             mov      dword ptr [rcx + r12], ebp
0000000142cc223e  ffc5                 inc      ebp
0000000142cc2240  8b838c010000         mov      eax, dword ptr [rbx + 0x18c]
0000000142cc2246  49ffc7               inc      r15
0000000142cc2249  41898090010000       mov      dword ptr [r8 + 0x190], eax
0000000142cc2250  eb08                 jmp      0x142cc225a
0000000142cc2252  4a8d0c8d00000000     lea      rcx, [r9*4]
0000000142cc225a  85ff                 test     edi, edi
0000000142cc225c  7515                 jne      0x142cc2273
0000000142cc225e  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cc2263  418b0484             mov      eax, dword ptr [r12 + rax*4]
0000000142cc2267  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000142cc226d  428b0421             mov      eax, dword ptr [rcx + r12]
0000000142cc2271  eb13                 jmp      0x142cc2286
0000000142cc2273  428b0421             mov      eax, dword ptr [rcx + r12]
0000000142cc2277  8982c8000000         mov      dword ptr [rdx + 0xc8], eax
0000000142cc227d  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cc2282  418b0484             mov      eax, dword ptr [r12 + rax*4]
0000000142cc2286  8982cc000000         mov      dword ptr [rdx + 0xcc], eax
0000000142cc228c  83feff               cmp      esi, -1
0000000142cc228f  0f85dbfeffff         jne      0x142cc2170
0000000142cc2295  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000142cc229a  896c2430             mov      dword ptr [rsp + 0x30], ebp
0000000142cc229e  eb05                 jmp      0x142cc22a5
0000000142cc22a0  448b6c2434           mov      r13d, dword ptr [rsp + 0x34]
0000000142cc22a5  4c8d1554872b00       lea      r10, [rip + 0x2b8754]
0000000142cc22ac  41bb02000000         mov      r11d, 2
0000000142cc22b2  4585ed               test     r13d, r13d
0000000142cc22b5  0f8f95fbffff         jg       0x142cc1e50
0000000142cc22bb  488b8424b0000000     mov      rax, qword ptr [rsp + 0xb0]
0000000142cc22c3  488d4b08             lea      rcx, [rbx + 8]
0000000142cc22c7  4c8b742468           mov      r14, qword ptr [rsp + 0x68]
0000000142cc22cc  4533c0               xor      r8d, r8d
0000000142cc22cf  4c8bac2498000000     mov      r13, qword ptr [rsp + 0x98]
0000000142cc22d7  bae0000000           mov      edx, 0xe0
0000000142cc22dc  48899c2400010000     mov      qword ptr [rsp + 0x100], rbx
0000000142cc22e4  0f2800               movaps   xmm0, xmmword ptr [rax]
0000000142cc22e7  0f284810             movaps   xmm1, xmmword ptr [rax + 0x10]
0000000142cc22eb  0f298424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm0
0000000142cc22f3  0f284020             movaps   xmm0, xmmword ptr [rax + 0x20]
0000000142cc22f7  0f298c24d0000000     movaps   xmmword ptr [rsp + 0xd0], xmm1
0000000142cc22ff  0f284830             movaps   xmm1, xmmword ptr [rax + 0x30]
0000000142cc2303  8b442438             mov      eax, dword ptr [rsp + 0x38]
0000000142cc2307  89842420010000       mov      dword ptr [rsp + 0x120], eax
0000000142cc230e  488b442478           mov      rax, qword ptr [rsp + 0x78]
0000000142cc2313  4889842428010000     mov      qword ptr [rsp + 0x128], rax
0000000142cc231b  8b44243c             mov      eax, dword ptr [rsp + 0x3c]
0000000142cc231f  89842430010000       mov      dword ptr [rsp + 0x130], eax
0000000142cc2326  0f298424e0000000     movaps   xmmword ptr [rsp + 0xe0], xmm0
0000000142cc232e  0f298c24f0000000     movaps   xmmword ptr [rsp + 0xf0], xmm1
0000000142cc2336  4c89b42408010000     mov      qword ptr [rsp + 0x108], r14
0000000142cc233e  89ac2410010000       mov      dword ptr [rsp + 0x110], ebp
0000000142cc2345  4c89ac2418010000     mov      qword ptr [rsp + 0x118], r13
0000000142cc234d  e8eeba0200           call     0x142cede40
0000000142cc2352  488d9424c0000000     lea      rdx, [rsp + 0xc0]
0000000142cc235a  488bc8               mov      rcx, rax
0000000142cc235d  488bf8               mov      rdi, rax
0000000142cc2360  e82b570300           call     0x142cf7a90
0000000142cc2365  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000142cc236a  488d156f6e0300       lea      rdx, [rip + 0x36e6f]
0000000142cc2371  488987d0000000       mov      qword ptr [rdi + 0xd0], rax
0000000142cc2378  4c8bc7               mov      r8, rdi
0000000142cc237b  4c8b9370010000       mov      r10, qword ptr [rbx + 0x170]
0000000142cc2382  48897c2470           mov      qword ptr [rsp + 0x70], rdi
0000000142cc2387  498b0a               mov      rcx, qword ptr [r10]
0000000142cc238a  4c8b4920             mov      r9, qword ptr [rcx + 0x20]
0000000142cc238e  498bca               mov      rcx, r10
0000000142cc2391  41ffd1               call     r9
0000000142cc2394  4c8d1565862b00       lea      r10, [rip + 0x2b8665]
0000000142cc239b  33ff                 xor      edi, edi
0000000142cc239d  41bb02000000         mov      r11d, 2
0000000142cc23a3  4c8b8424a0000000     mov      r8, qword ptr [rsp + 0xa0]
0000000142cc23ab  49ffc0               inc      r8
0000000142cc23ae  4c898424a0000000     mov      qword ptr [rsp + 0xa0], r8
0000000142cc23b6  4c3b842480000000     cmp      r8, qword ptr [rsp + 0x80]
0000000142cc23be  0f8cecf9ffff         jl       0x142cc1db0
0000000142cc23c4  4c8b7c2448           mov      r15, qword ptr [rsp + 0x48]
0000000142cc23c9  488b8b70010000       mov      rcx, qword ptr [rbx + 0x170]
0000000142cc23d0  488b01               mov      rax, qword ptr [rcx]
0000000142cc23d3  ff5030               call     qword ptr [rax + 0x30]
0000000142cc23d6  33c0                 xor      eax, eax
0000000142cc23d8  89838c040000         mov      dword ptr [rbx + 0x48c], eax
0000000142cc23de  398388040000         cmp      dword ptr [rbx + 0x488], eax
0000000142cc23e4  7d3b                 jge      0x142cc2421
0000000142cc23e6  488b8b80040000       mov      rcx, qword ptr [rbx + 0x480]
0000000142cc23ed  898388040000         mov      dword ptr [rbx + 0x488], eax
0000000142cc23f3  e808bbfeff           call     0x142cadf00
0000000142cc23f8  8b8b88040000         mov      ecx, dword ptr [rbx + 0x488]
0000000142cc23fe  4c8d05fb852b00       lea      r8, [rip + 0x2b85fb]
0000000142cc2405  c1e102               shl      ecx, 2
0000000142cc2408  4533c9               xor      r9d, r9d
0000000142cc240b  ba10000000           mov      edx, 0x10
0000000142cc2410  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc2415  e8c6bafeff           call     0x142cadee0
0000000142cc241a  48898380040000       mov      qword ptr [rbx + 0x480], rax
0000000142cc2421  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000142cc2429  e892ad0300           call     0x142cfd1c0
0000000142cc242e  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142cc2433  4885ed               test     rbp, rbp
0000000142cc2436  7444                 je       0x142cc247c
0000000142cc2438  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cc2440  488bbdd0000000       mov      rdi, qword ptr [rbp + 0xd0]
0000000142cc2447  488bcd               mov      rcx, rbp
0000000142cc244a  e831580300           call     0x142cf7c80
0000000142cc244f  488bcd               mov      rcx, rbp
0000000142cc2452  e8f9590300           call     0x142cf7e50
0000000142cc2457  488bcd               mov      rcx, rbp
0000000142cc245a  e8b1570300           call     0x142cf7c10
0000000142cc245f  4533c9               xor      r9d, r9d
0000000142cc2462  488d4b08             lea      rcx, [rbx + 8]
0000000142cc2466  41b8e0000000         mov      r8d, 0xe0
0000000142cc246c  488bd5               mov      rdx, rbp
0000000142cc246f  e8ecbb0200           call     0x142cee060
0000000142cc2474  488bef               mov      rbp, rdi
0000000142cc2477  4885ff               test     rdi, rdi
0000000142cc247a  75c4                 jne      0x142cc2440
0000000142cc247c  488dbb90000000       lea      rdi, [rbx + 0x90]
0000000142cc2483  498bd4               mov      rdx, r12
0000000142cc2486  488bcf               mov      rcx, rdi
0000000142cc2489  e872be0200           call     0x142cee300
0000000142cc248e  488b542478           mov      rdx, qword ptr [rsp + 0x78]
0000000142cc2493  488bcf               mov      rcx, rdi
0000000142cc2496  e865be0200           call     0x142cee300
0000000142cc249b  498bd5               mov      rdx, r13
0000000142cc249e  488bcf               mov      rcx, rdi
0000000142cc24a1  e85abe0200           call     0x142cee300
0000000142cc24a6  498bd6               mov      rdx, r14
0000000142cc24a9  488bcf               mov      rcx, rdi
0000000142cc24ac  e84fbe0200           call     0x142cee300
0000000142cc24b1  498bd7               mov      rdx, r15
0000000142cc24b4  488bcf               mov      rcx, rdi
0000000142cc24b7  e844be0200           call     0x142cee300
0000000142cc24bc  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000142cc24c4  e8f7ac0300           call     0x142cfd1c0
0000000142cc24c9  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000142cc24d0  488bd3               mov      rdx, rbx
0000000142cc24d3  e898d4feff           call     0x142caf970
0000000142cc24d8  488bcf               mov      rcx, rdi
0000000142cc24db  e8d0bd0200           call     0x142cee2b0
0000000142cc24e0  488b8c2440010000     mov      rcx, qword ptr [rsp + 0x140]
0000000142cc24e8  4833cc               xor      rcx, rsp
0000000142cc24eb  e85018a0ff           call     0x1426c3d40
0000000142cc24f0  488b9c24a0010000     mov      rbx, qword ptr [rsp + 0x1a0]
0000000142cc24f8  4881c450010000       add      rsp, 0x150
0000000142cc24ff  415f                 pop      r15
0000000142cc2501  415e                 pop      r14
0000000142cc2503  415d                 pop      r13
0000000142cc2505  415c                 pop      r12
0000000142cc2507  5f                   pop      rdi
0000000142cc2508  5e                   pop      rsi
0000000142cc2509  5d                   pop      rbp
0000000142cc250a  c3                   ret      
