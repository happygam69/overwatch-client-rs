; 0x141fe89a0..0x141fe8aac linear .pdata disassembly
0000000141fe89a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141fe89a5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000141fe89aa  56                   push     rsi
0000000141fe89ab  57                   push     rdi
0000000141fe89ac  4156                 push     r14
0000000141fe89ae  4883ec20             sub      rsp, 0x20
0000000141fe89b2  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000141fe89b7  4881c160010000       add      rcx, 0x160
0000000141fe89be  488d542440           lea      rdx, [rsp + 0x40]
0000000141fe89c3  418bd8               mov      ebx, r8d
0000000141fe89c6  e8b50162fe           call     0x140608b80
0000000141fe89cb  4885c0               test     rax, rax
0000000141fe89ce  0f84bd000000         je       0x141fe8a91
0000000141fe89d4  440fb75824           movzx    r11d, word ptr [rax + 0x24]
0000000141fe89d9  4c8d5028             lea      r10, [rax + 0x28]
0000000141fe89dd  33c9                 xor      ecx, ecx
0000000141fe89df  4585db               test     r11d, r11d
0000000141fe89e2  0f84a9000000         je       0x141fe8a91
0000000141fe89e8  8b442440             mov      eax, dword ptr [rsp + 0x40]
0000000141fe89ec  48bf000000000000ffff movabs   rdi, 0xffff000000000000
0000000141fe89f6  48beaaaaaaaaaaaaaaaa movabs   rsi, 0xaaaaaaaaaaaaaaaa
0000000141fe8a00  48bdcccccccccccccccc movabs   rbp, 0xcccccccccccccccc
0000000141fe8a0a  49bef0f0f0f0f0f0f0f0 movabs   r14, 0xf0f0f0f0f0f0f0f0
0000000141fe8a14  0f1f4000             nop      dword ptr [rax]
0000000141fe8a18  0f1f840000000000     nop      dword ptr [rax + rax]
0000000141fe8a20  498b12               mov      rdx, qword ptr [r10]
0000000141fe8a23  4823d7               and      rdx, rdi
0000000141fe8a26  48c1e204             shl      rdx, 4
0000000141fe8a2a  4c8bc2               mov      r8, rdx
0000000141fe8a2d  49d1e8               shr      r8, 1
0000000141fe8a30  4c8d0c12             lea      r9, [rdx + rdx]
0000000141fe8a34  4d33c8               xor      r9, r8
0000000141fe8a37  4c23ce               and      r9, rsi
0000000141fe8a3a  4d33c8               xor      r9, r8
0000000141fe8a3d  498bd1               mov      rdx, r9
0000000141fe8a40  48c1ea02             shr      rdx, 2
0000000141fe8a44  4e8d048d00000000     lea      r8, [r9*4]
0000000141fe8a4c  4c33c2               xor      r8, rdx
0000000141fe8a4f  4c23c5               and      r8, rbp
0000000141fe8a52  4c33c2               xor      r8, rdx
0000000141fe8a55  498bd0               mov      rdx, r8
0000000141fe8a58  49c1e004             shl      r8, 4
0000000141fe8a5c  48c1ea04             shr      rdx, 4
0000000141fe8a60  4c33c2               xor      r8, rdx
0000000141fe8a63  4d23c6               and      r8, r14
0000000141fe8a66  4c33c2               xor      r8, rdx
0000000141fe8a69  490fc8               bswap    r8
0000000141fe8a6c  41ffc0               inc      r8d
0000000141fe8a6f  4133c0               xor      eax, r8d
0000000141fe8a72  2500f0ffff           and      eax, 0xfffff000
0000000141fe8a77  4133c0               xor      eax, r8d
0000000141fe8a7a  8bd0                 mov      edx, eax
0000000141fe8a7c  c1e214               shl      edx, 0x14
0000000141fe8a7f  c1fa14               sar      edx, 0x14
0000000141fe8a82  3bd3                 cmp      edx, ebx
0000000141fe8a84  7420                 je       0x141fe8aa6
0000000141fe8a86  ffc1                 inc      ecx
0000000141fe8a88  4983c220             add      r10, 0x20
0000000141fe8a8c  413bcb               cmp      ecx, r11d
0000000141fe8a8f  7c8f                 jl       0x141fe8a20
0000000141fe8a91  33c0                 xor      eax, eax
0000000141fe8a93  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000141fe8a98  488b6c2450           mov      rbp, qword ptr [rsp + 0x50]
0000000141fe8a9d  4883c420             add      rsp, 0x20
0000000141fe8aa1  415e                 pop      r14
0000000141fe8aa3  5f                   pop      rdi
0000000141fe8aa4  5e                   pop      rsi
0000000141fe8aa5  c3                   ret      
0000000141fe8aa6  498b4208             mov      rax, qword ptr [r10 + 8]
0000000141fe8aaa  ebe7                 jmp      0x141fe8a93
