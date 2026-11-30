; 0x142ce1d70..0x142ce1f1b linear .pdata disassembly
0000000142ce1d70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ce1d75  4c894c2420           mov      qword ptr [rsp + 0x20], r9
0000000142ce1d7a  664489442418         mov      word ptr [rsp + 0x18], r8w
0000000142ce1d80  55                   push     rbp
0000000142ce1d81  56                   push     rsi
0000000142ce1d82  57                   push     rdi
0000000142ce1d83  4154                 push     r12
0000000142ce1d85  4155                 push     r13
0000000142ce1d87  4156                 push     r14
0000000142ce1d89  4157                 push     r15
0000000142ce1d8b  4883ec30             sub      rsp, 0x30
0000000142ce1d8f  33f6                 xor      esi, esi
0000000142ce1d91  4c8d15688c2900       lea      r10, [rip + 0x298c68]
0000000142ce1d98  498bd9               mov      rbx, r9
0000000142ce1d9b  4c8bfa               mov      r15, rdx
0000000142ce1d9e  488bf9               mov      rdi, rcx
0000000142ce1da1  448be6               mov      r12d, esi
0000000142ce1da4  448bee               mov      r13d, esi
0000000142ce1da7  448bf6               mov      r14d, esi
0000000142ce1daa  0fb7ee               movzx    ebp, si
0000000142ce1dad  663bb100010000       cmp      si, word ptr [rcx + 0x100]
0000000142ce1db4  0f8df7000000         jge      0x142ce1eb1
0000000142ce1dba  41bb02000000         mov      r11d, 2
0000000142ce1dc0  488bc6               mov      rax, rsi
0000000142ce1dc3  66413bf0             cmp      si, r8w
0000000142ce1dc7  0f8dcc000000         jge      0x142ce1e99
0000000142ce1dcd  480fbfcd             movsx    rcx, bp
0000000142ce1dd1  4d0fbfc0             movsx    r8, r8w
0000000142ce1dd5  488d14c9             lea      rdx, [rcx + rcx*8]
0000000142ce1dd9  488b8f88010000       mov      rcx, qword ptr [rdi + 0x188]
0000000142ce1de0  4803d2               add      rdx, rdx
0000000142ce1de3  440fbf8cd188000000   movsx    r9d, word ptr [rcx + rdx*8 + 0x88]
0000000142ce1dec  0f1f4000             nop      dword ptr [rax]
0000000142ce1df0  490fbf0c47           movsx    rcx, word ptr [r15 + rax*2]
0000000142ce1df5  baffffffff           mov      edx, 0xffffffff
0000000142ce1dfa  6685c9               test     cx, cx
0000000142ce1dfd  7817                 js       0x142ce1e16
0000000142ce1dff  663b8ffc000000       cmp      cx, word ptr [rdi + 0xfc]
0000000142ce1e06  7d0e                 jge      0x142ce1e16
0000000142ce1e08  488bd1               mov      rdx, rcx
0000000142ce1e0b  488b8fd0000000       mov      rcx, qword ptr [rdi + 0xd0]
0000000142ce1e12  0fbf1451             movsx    edx, word ptr [rcx + rdx*2]
0000000142ce1e16  443bca               cmp      r9d, edx
0000000142ce1e19  740a                 je       0x142ce1e25
0000000142ce1e1b  48ffc0               inc      rax
0000000142ce1e1e  493bc0               cmp      rax, r8
0000000142ce1e21  7ccd                 jl       0x142ce1df0
0000000142ce1e23  eb6b                 jmp      0x142ce1e90
0000000142ce1e25  453bf5               cmp      r14d, r13d
0000000142ce1e28  755b                 jne      0x142ce1e85
0000000142ce1e2a  418bcd               mov      ecx, r13d
0000000142ce1e2d  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000142ce1e32  d1f9                 sar      ecx, 1
0000000142ce1e34  4d8bc2               mov      r8, r10
0000000142ce1e37  4103cd               add      ecx, r13d
0000000142ce1e3a  ba10000000           mov      edx, 0x10
0000000142ce1e3f  83f902               cmp      ecx, 2
0000000142ce1e42  448be9               mov      r13d, ecx
0000000142ce1e45  450f4ceb             cmovl    r13d, r11d
0000000142ce1e49  4533c9               xor      r9d, r9d
0000000142ce1e4c  428d0c6d00000000     lea      ecx, [r13*2]
0000000142ce1e54  e887c0fcff           call     0x142cadee0
0000000142ce1e59  4d63c6               movsxd   r8, r14d
0000000142ce1e5c  498bd4               mov      rdx, r12
0000000142ce1e5f  4d03c0               add      r8, r8
0000000142ce1e62  488bc8               mov      rcx, rax
0000000142ce1e65  488bd8               mov      rbx, rax
0000000142ce1e68  e843c42100           call     0x142efe2b0
0000000142ce1e6d  498bcc               mov      rcx, r12
0000000142ce1e70  e88bc0fcff           call     0x142cadf00
0000000142ce1e75  4c8d15848b2900       lea      r10, [rip + 0x298b84]
0000000142ce1e7c  41bb02000000         mov      r11d, 2
0000000142ce1e82  4c8be3               mov      r12, rbx
0000000142ce1e85  4963c6               movsxd   rax, r14d
0000000142ce1e88  41ffc6               inc      r14d
0000000142ce1e8b  6641892c44           mov      word ptr [r12 + rax*2], bp
0000000142ce1e90  440fb7842480000000   movzx    r8d, word ptr [rsp + 0x80]
0000000142ce1e99  66ffc5               inc      bp
0000000142ce1e9c  663baf00010000       cmp      bp, word ptr [rdi + 0x100]
0000000142ce1ea3  0f8c17ffffff         jl       0x142ce1dc0
0000000142ce1ea9  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
0000000142ce1eb1  438d0c36             lea      ecx, [r14 + r14]
0000000142ce1eb5  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000142ce1eba  4533c9               xor      r9d, r9d
0000000142ce1ebd  4d8bc2               mov      r8, r10
0000000142ce1ec0  ba10000000           mov      edx, 0x10
0000000142ce1ec5  e816c0fcff           call     0x142cadee0
0000000142ce1eca  488903               mov      qword ptr [rbx], rax
0000000142ce1ecd  488b842490000000     mov      rax, qword ptr [rsp + 0x90]
0000000142ce1ed5  66448930             mov      word ptr [rax], r14w
0000000142ce1ed9  4585f6               test     r14d, r14d
0000000142ce1edc  7e21                 jle      0x142ce1eff
0000000142ce1ede  6690                 nop      
0000000142ce1ee0  488b0b               mov      rcx, qword ptr [rbx]
0000000142ce1ee3  480fbfc6             movsx    rax, si
0000000142ce1ee7  66ffc6               inc      si
0000000142ce1eea  488d1400             lea      rdx, [rax + rax]
0000000142ce1eee  420fb70422           movzx    eax, word ptr [rdx + r12]
0000000142ce1ef3  6689040a             mov      word ptr [rdx + rcx], ax
0000000142ce1ef7  0fbfc6               movsx    eax, si
0000000142ce1efa  413bc6               cmp      eax, r14d
0000000142ce1efd  7ce1                 jl       0x142ce1ee0
0000000142ce1eff  498bcc               mov      rcx, r12
0000000142ce1f02  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142ce1f07  4883c430             add      rsp, 0x30
0000000142ce1f0b  415f                 pop      r15
0000000142ce1f0d  415e                 pop      r14
0000000142ce1f0f  415d                 pop      r13
0000000142ce1f11  415c                 pop      r12
0000000142ce1f13  5f                   pop      rdi
0000000142ce1f14  5e                   pop      rsi
0000000142ce1f15  5d                   pop      rbp
0000000142ce1f16  e9e5bffcff           jmp      0x142cadf00
