; 0x140cbc050..0x140cbc240 linear .pdata disassembly
0000000140cbc050  4c8bdc               mov      r11, rsp
0000000140cbc053  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140cbc057  49896b18             mov      qword ptr [r11 + 0x18], rbp
0000000140cbc05b  56                   push     rsi
0000000140cbc05c  57                   push     rdi
0000000140cbc05d  4156                 push     r14
0000000140cbc05f  4883ec60             sub      rsp, 0x60
0000000140cbc063  488b7908             mov      rdi, qword ptr [rcx + 8]
0000000140cbc067  4d8d4b08             lea      r9, [r11 + 8]
0000000140cbc06b  33c0                 xor      eax, eax
0000000140cbc06d  66c74424580001       mov      word ptr [rsp + 0x58], 0x100
0000000140cbc074  89442448             mov      dword ptr [rsp + 0x48], eax
0000000140cbc078  498bd8               mov      rbx, r8
0000000140cbc07b  8944244e             mov      dword ptr [rsp + 0x4e], eax
0000000140cbc07f  4d8d4320             lea      r8, [r11 + 0x20]
0000000140cbc083  89442454             mov      dword ptr [rsp + 0x54], eax
0000000140cbc087  448bf2               mov      r14d, edx
0000000140cbc08a  668944244c           mov      word ptr [rsp + 0x4c], ax
0000000140cbc08f  498d53c8             lea      rdx, [r11 - 0x38]
0000000140cbc093  6689442452           mov      word ptr [rsp + 0x52], ax
0000000140cbc098  488be9               mov      rbp, rcx
0000000140cbc09b  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cbc0a5  498d4bc0             lea      rcx, [r11 - 0x40]
0000000140cbc0a9  4803f8               add      rdi, rax
0000000140cbc0ac  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cbc0b6  48c1cf22             ror      rdi, 0x22
0000000140cbc0ba  4833f8               xor      rdi, rax
0000000140cbc0bd  48c1cf2b             ror      rdi, 0x2b
0000000140cbc0c1  e84a0f0900           call     0x140d4d010
0000000140cbc0c6  448b842480000000     mov      r8d, dword ptr [rsp + 0x80]
0000000140cbc0ce  8b8c2498000000       mov      ecx, dword ptr [rsp + 0x98]
0000000140cbc0d5  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cbc0dd  488bf2               mov      rsi, rdx
0000000140cbc0e0  4823542440           and      rdx, qword ptr [rsp + 0x40]
0000000140cbc0e5  4823742438           and      rsi, qword ptr [rsp + 0x38]
0000000140cbc0ea  488bc2               mov      rax, rdx
0000000140cbc0ed  48d1e8               shr      rax, 1
0000000140cbc0f0  48d3ee               shr      rsi, cl
0000000140cbc0f3  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cbc0fd  4823c1               and      rax, rcx
0000000140cbc100  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cbc10a  482bd0               sub      rdx, rax
0000000140cbc10d  488bc2               mov      rax, rdx
0000000140cbc110  4823d1               and      rdx, rcx
0000000140cbc113  48c1e802             shr      rax, 2
0000000140cbc117  4823c1               and      rax, rcx
0000000140cbc11a  4803c2               add      rax, rdx
0000000140cbc11d  488bc8               mov      rcx, rax
0000000140cbc120  48c1e904             shr      rcx, 4
0000000140cbc124  4803c8               add      rcx, rax
0000000140cbc127  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cbc131  4823c8               and      rcx, rax
0000000140cbc134  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cbc13e  480fafc8             imul     rcx, rax
0000000140cbc142  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cbc14b  48c1e938             shr      rcx, 0x38
0000000140cbc14f  4803c8               add      rcx, rax
0000000140cbc152  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cbc159  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cbc15d  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cbc167  48c1ca38             ror      rdx, 0x38
0000000140cbc16b  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cbc170  4803d0               add      rdx, rax
0000000140cbc173  488b051ed4eb02       mov      rax, qword ptr [rip + 0x2ebd41e]
0000000140cbc17a  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cbc181  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cbc18b  4833d0               xor      rdx, rax
0000000140cbc18e  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cbc198  482bd0               sub      rdx, rax
0000000140cbc19b  0fb60551bfb802       movzx    eax, byte ptr [rip + 0x2b8bf51]
0000000140cbc1a2  4833d0               xor      rdx, rax
0000000140cbc1a5  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000140cbc1aa  e8917288ff           call     0x140543440
0000000140cbc1af  90                   nop      
0000000140cbc1b0  f6c056               test     al, 0x56
0000000140cbc1b3  86f6                 xchg     dh, dh
0000000140cbc1b5  730c                 jae      0x140cbc1c3
0000000140cbc1b7  90                   nop      
0000000140cbc1b8  90                   nop      
0000000140cbc1b9  0f8f99bb0100         jg       0x140cd7d58
0000000140cbc1bf  81ef6fe67326         sub      edi, 0x2673e66f
0000000140cbc1c5  80c30f               add      bl, 0xf
0000000140cbc1c8  7cff                 jl       0x140cbc1c9
0000000140cbc1ca  80c094               add      al, 0x94
0000000140cbc1cd  c7c7bf390746         mov      edi, 0x460739bf
0000000140cbc1d3  7ce7                 jl       0x140cbc1bc
0000000140cbc1d5  83c75c               add      edi, 0x5c
0000000140cbc1d8  81e9d1e9134e         sub      ecx, 0x4e13e9d1
0000000140cbc1de  e809050000           call     0x140cbc6ec
0000000140cbc1e3  f6df                 neg      bh
0000000140cbc1e5  4b6ba552bee5488b     imul     rsp, qword ptr [r13 + 0x48e5be52], -0x75
0000000140cbc1ed  442430               and      al, 0x30
0000000140cbc1f0  f7de                 neg      esi
0000000140cbc1f2  488bc8               mov      rcx, rax
0000000140cbc1f5  48c1e815             shr      rax, 0x15
0000000140cbc1f9  48c1e12b             shl      rcx, 0x2b
0000000140cbc1fd  480bc8               or       rcx, rax
0000000140cbc200  4863c6               movsxd   rax, esi
0000000140cbc203  4823c8               and      rcx, rax
0000000140cbc206  740b                 je       0x140cbc213
0000000140cbc208  488b01               mov      rax, qword ptr [rcx]
0000000140cbc20b  488d542448           lea      rdx, [rsp + 0x48]
0000000140cbc210  ff5050               call     qword ptr [rax + 0x50]
0000000140cbc213  4c8bcb               mov      r9, rbx
0000000140cbc216  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cbc21b  458bc6               mov      r8d, r14d
0000000140cbc21e  488d542448           lea      rdx, [rsp + 0x48]
0000000140cbc223  488bcd               mov      rcx, rbp
0000000140cbc226  e835f0ffff           call     0x140cbb260
0000000140cbc22b  4c8d5c2460           lea      r11, [rsp + 0x60]
0000000140cbc230  498b5b28             mov      rbx, qword ptr [r11 + 0x28]
0000000140cbc234  498b6b30             mov      rbp, qword ptr [r11 + 0x30]
0000000140cbc238  498be3               mov      rsp, r11
0000000140cbc23b  415e                 pop      r14
0000000140cbc23d  5f                   pop      rdi
0000000140cbc23e  5e                   pop      rsi
0000000140cbc23f  c3                   ret      
