; 0x140cb00e0..0x140cb0300 linear .pdata disassembly
0000000140cb00e0  4056                 push     rsi
0000000140cb00e2  57                   push     rdi
0000000140cb00e3  4881ecb8010000       sub      rsp, 0x1b8
0000000140cb00ea  488b054f5ee102       mov      rax, qword ptr [rip + 0x2e15e4f]
0000000140cb00f1  4833c4               xor      rax, rsp
0000000140cb00f4  48898424a8010000     mov      qword ptr [rsp + 0x1a8], rax
0000000140cb00fc  8b7908               mov      edi, dword ptr [rcx + 8]
0000000140cb00ff  4c8bc2               mov      r8, rdx
0000000140cb0102  83ef01               sub      edi, 1
0000000140cb0105  488bf1               mov      rsi, rcx
0000000140cb0108  0f88d8010000         js       0x140cb02e6
0000000140cb010e  448b0a               mov      r9d, dword ptr [rdx]
0000000140cb0111  4863d7               movsxd   rdx, edi
0000000140cb0114  4869ca88010000       imul     rcx, rdx, 0x188
0000000140cb011b  48030e               add      rcx, qword ptr [rsi]
0000000140cb011e  6690                 nop      
0000000140cb0120  44394908             cmp      dword ptr [rcx + 8], r9d
0000000140cb0124  750a                 jne      0x140cb0130
0000000140cb0126  498b4008             mov      rax, qword ptr [r8 + 8]
0000000140cb012a  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cb012e  7414                 je       0x140cb0144
0000000140cb0130  ffcf                 dec      edi
0000000140cb0132  4881e988010000       sub      rcx, 0x188
0000000140cb0139  4883ea01             sub      rdx, 1
0000000140cb013d  79e1                 jns      0x140cb0120
0000000140cb013f  e9a2010000           jmp      0x140cb02e6
0000000140cb0144  488b01               mov      rax, qword ptr [rcx]
0000000140cb0147  48899c24d8010000     mov      qword ptr [rsp + 0x1d8], rbx
0000000140cb014f  4889ac24e0010000     mov      qword ptr [rsp + 0x1e0], rbp
0000000140cb0157  4c89b424e8010000     mov      qword ptr [rsp + 0x1e8], r14
0000000140cb015f  4c89bc24b0010000     mov      qword ptr [rsp + 0x1b0], r15
0000000140cb0167  ff5008               call     qword ptr [rax + 8]
0000000140cb016a  488b16               mov      rdx, qword ptr [rsi]
0000000140cb016d  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb0172  4863c7               movsxd   rax, edi
0000000140cb0175  4869d888010000       imul     rbx, rax, 0x188
0000000140cb017c  4803d3               add      rdx, rbx
0000000140cb017f  e88c3bffff           call     0x140ca3d10
0000000140cb0184  488b2e               mov      rbp, qword ptr [rsi]
0000000140cb0187  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140cb018a  4803eb               add      rbp, rbx
0000000140cb018d  2bc7                 sub      eax, edi
0000000140cb018f  ffc8                 dec      eax
0000000140cb0191  4c63f8               movsxd   r15, eax
0000000140cb0194  4c8db588010000       lea      r14, [rbp + 0x188]
0000000140cb019b  493bee               cmp      rbp, r14
0000000140cb019e  0f84ef000000         je       0x140cb0293
0000000140cb01a4  85c0                 test     eax, eax
0000000140cb01a6  0f84e7000000         je       0x140cb0293
0000000140cb01ac  0f1f4000             nop      dword ptr [rax]
0000000140cb01b0  498bd6               mov      rdx, r14
0000000140cb01b3  488bcd               mov      rcx, rbp
0000000140cb01b6  498bde               mov      rbx, r14
0000000140cb01b9  488bfd               mov      rdi, rbp
0000000140cb01bc  4981c688010000       add      r14, 0x188
0000000140cb01c3  4881c588010000       add      rbp, 0x188
0000000140cb01ca  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140cb01cd  488d5228             lea      rdx, [rdx + 0x28]
0000000140cb01d1  894108               mov      dword ptr [rcx + 8], eax
0000000140cb01d4  488d4928             lea      rcx, [rcx + 0x28]
0000000140cb01d8  488b42e8             mov      rax, qword ptr [rdx - 0x18]
0000000140cb01dc  488941e8             mov      qword ptr [rcx - 0x18], rax
0000000140cb01e0  8b42f0               mov      eax, dword ptr [rdx - 0x10]
0000000140cb01e3  8941f0               mov      dword ptr [rcx - 0x10], eax
0000000140cb01e6  8b42f4               mov      eax, dword ptr [rdx - 0xc]
0000000140cb01e9  8941f4               mov      dword ptr [rcx - 0xc], eax
0000000140cb01ec  8b42f8               mov      eax, dword ptr [rdx - 8]
0000000140cb01ef  8941f8               mov      dword ptr [rcx - 8], eax
0000000140cb01f2  e88944ffff           call     0x140ca4680
0000000140cb01f7  0fb68358010000       movzx    eax, byte ptr [rbx + 0x158]
0000000140cb01fe  888758010000         mov      byte ptr [rdi + 0x158], al
0000000140cb0204  0fb68359010000       movzx    eax, byte ptr [rbx + 0x159]
0000000140cb020b  888759010000         mov      byte ptr [rdi + 0x159], al
0000000140cb0211  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000140cb0217  89875c010000         mov      dword ptr [rdi + 0x15c], eax
0000000140cb021d  8b8360010000         mov      eax, dword ptr [rbx + 0x160]
0000000140cb0223  898760010000         mov      dword ptr [rdi + 0x160], eax
0000000140cb0229  8b8364010000         mov      eax, dword ptr [rbx + 0x164]
0000000140cb022f  898764010000         mov      dword ptr [rdi + 0x164], eax
0000000140cb0235  8b8368010000         mov      eax, dword ptr [rbx + 0x168]
0000000140cb023b  898768010000         mov      dword ptr [rdi + 0x168], eax
0000000140cb0241  8b836c010000         mov      eax, dword ptr [rbx + 0x16c]
0000000140cb0247  89876c010000         mov      dword ptr [rdi + 0x16c], eax
0000000140cb024d  8b8370010000         mov      eax, dword ptr [rbx + 0x170]
0000000140cb0253  898770010000         mov      dword ptr [rdi + 0x170], eax
0000000140cb0259  8b8374010000         mov      eax, dword ptr [rbx + 0x174]
0000000140cb025f  898774010000         mov      dword ptr [rdi + 0x174], eax
0000000140cb0265  8b8378010000         mov      eax, dword ptr [rbx + 0x178]
0000000140cb026b  898778010000         mov      dword ptr [rdi + 0x178], eax
0000000140cb0271  8b837c010000         mov      eax, dword ptr [rbx + 0x17c]
0000000140cb0277  89877c010000         mov      dword ptr [rdi + 0x17c], eax
0000000140cb027d  8b8380010000         mov      eax, dword ptr [rbx + 0x180]
0000000140cb0283  898780010000         mov      dword ptr [rdi + 0x180], eax
0000000140cb0289  4983ef01             sub      r15, 1
0000000140cb028d  0f851dffffff         jne      0x140cb01b0
0000000140cb0293  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140cb0297  4c8bbc24b0010000     mov      r15, qword ptr [rsp + 0x1b0]
0000000140cb029f  4c8bb424e8010000     mov      r14, qword ptr [rsp + 0x1e8]
0000000140cb02a7  488bac24e0010000     mov      rbp, qword ptr [rsp + 0x1e0]
0000000140cb02af  4869f888010000       imul     rdi, rax, 0x188
0000000140cb02b6  48033e               add      rdi, qword ptr [rsi]
0000000140cb02b9  488d9f78feffff       lea      rbx, [rdi - 0x188]
0000000140cb02c0  483bdf               cmp      rbx, rdi
0000000140cb02c3  7416                 je       0x140cb02db
0000000140cb02c5  488b03               mov      rax, qword ptr [rbx]
0000000140cb02c8  33d2                 xor      edx, edx
0000000140cb02ca  488bcb               mov      rcx, rbx
0000000140cb02cd  ff10                 call     qword ptr [rax]
0000000140cb02cf  4881c388010000       add      rbx, 0x188
0000000140cb02d6  483bdf               cmp      rbx, rdi
0000000140cb02d9  75ea                 jne      0x140cb02c5
0000000140cb02db  ff4e08               dec      dword ptr [rsi + 8]
0000000140cb02de  488b9c24d8010000     mov      rbx, qword ptr [rsp + 0x1d8]
0000000140cb02e6  488b8c24a8010000     mov      rcx, qword ptr [rsp + 0x1a8]
0000000140cb02ee  4833cc               xor      rcx, rsp
0000000140cb02f1  e84a3aa101           call     0x1426c3d40
0000000140cb02f6  4881c4b8010000       add      rsp, 0x1b8
0000000140cb02fd  5f                   pop      rdi
0000000140cb02fe  5e                   pop      rsi
0000000140cb02ff  c3                   ret      
