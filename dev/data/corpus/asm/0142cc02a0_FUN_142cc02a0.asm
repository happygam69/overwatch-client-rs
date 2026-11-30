; 0x142cc02a0..0x142cc04e2 linear .pdata disassembly
0000000142cc02a0  4055                 push     rbp
0000000142cc02a2  56                   push     rsi
0000000142cc02a3  4883ec38             sub      rsp, 0x38
0000000142cc02a7  0fb78194010000       movzx    eax, word ptr [rcx + 0x194]
0000000142cc02ae  488bf2               mov      rsi, rdx
0000000142cc02b1  488be9               mov      rbp, rcx
0000000142cc02b4  6639420a             cmp      word ptr [rdx + 0xa], ax
0000000142cc02b8  0f8518020000         jne      0x142cc04d6
0000000142cc02be  66394212             cmp      word ptr [rdx + 0x12], ax
0000000142cc02c2  0f850e020000         jne      0x142cc04d6
0000000142cc02c8  4c634204             movsxd   r8, dword ptr [rdx + 4]
0000000142cc02cc  4863520c             movsxd   rdx, dword ptr [rdx + 0xc]
0000000142cc02d0  4585c0               test     r8d, r8d
0000000142cc02d3  0f88fd010000         js       0x142cc04d6
0000000142cc02d9  448b8994020000       mov      r9d, dword ptr [rcx + 0x294]
0000000142cc02e0  453bc1               cmp      r8d, r9d
0000000142cc02e3  0f8ded010000         jge      0x142cc04d6
0000000142cc02e9  4c8b9988020000       mov      r11, qword ptr [rcx + 0x288]
0000000142cc02f0  4d69d0c0010000       imul     r10, r8, 0x1c0
0000000142cc02f7  4739041a             cmp      dword ptr [r10 + r11], r8d
0000000142cc02fb  0f85d5010000         jne      0x142cc04d6
0000000142cc0301  85d2                 test     edx, edx
0000000142cc0303  0f88cd010000         js       0x142cc04d6
0000000142cc0309  413bd1               cmp      edx, r9d
0000000142cc030c  0f8dc4010000         jge      0x142cc04d6
0000000142cc0312  4869cac0010000       imul     rcx, rdx, 0x1c0
0000000142cc0319  42391419             cmp      dword ptr [rcx + r11], edx
0000000142cc031d  0f85b3010000         jne      0x142cc04d6
0000000142cc0323  0fb74608             movzx    eax, word ptr [rsi + 8]
0000000142cc0327  664339841a98010000   cmp      word ptr [r10 + r11 + 0x198], ax
0000000142cc0330  0f85a0010000         jne      0x142cc04d6
0000000142cc0336  0fb74610             movzx    eax, word ptr [rsi + 0x10]
0000000142cc033a  664239841998010000   cmp      word ptr [rcx + r11 + 0x198], ax
0000000142cc0343  0f858d010000         jne      0x142cc04d6
0000000142cc0349  48895c2458           mov      qword ptr [rsp + 0x58], rbx
0000000142cc034e  488d9d90030000       lea      rbx, [rbp + 0x390]
0000000142cc0355  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cc0359  4c89742468           mov      qword ptr [rsp + 0x68], r14
0000000142cc035e  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142cc0363  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000142cc0368  0f85de000000         jne      0x142cc044c
0000000142cc036e  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cc0371  4c8d0588a62b00       lea      r8, [rip + 0x2ba688]
0000000142cc0378  8bc1                 mov      eax, ecx
0000000142cc037a  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc037f  99                   cdq      
0000000142cc0380  2bc2                 sub      eax, edx
0000000142cc0382  ba10000000           mov      edx, 0x10
0000000142cc0387  d1f8                 sar      eax, 1
0000000142cc0389  448d3c08             lea      r15d, [rax + rcx]
0000000142cc038d  b802000000           mov      eax, 2
0000000142cc0392  443bf8               cmp      r15d, eax
0000000142cc0395  440f4cf8             cmovl    r15d, eax
0000000142cc0399  4533c9               xor      r9d, r9d
0000000142cc039c  4169cfe0000000       imul     ecx, r15d, 0xe0
0000000142cc03a3  e838dbfeff           call     0x142cadee0
0000000142cc03a8  4963ff               movsxd   rdi, r15d
0000000142cc03ab  33d2                 xor      edx, edx
0000000142cc03ad  4c69c7e0000000       imul     r8, rdi, 0xe0
0000000142cc03b4  488bc8               mov      rcx, rax
0000000142cc03b7  4c8bf0               mov      r14, rax
0000000142cc03ba  e891e52300           call     0x142efe950
0000000142cc03bf  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cc03c3  488b13               mov      rdx, qword ptr [rbx]
0000000142cc03c6  4c69c1e0000000       imul     r8, rcx, 0xe0
0000000142cc03cd  498bce               mov      rcx, r14
0000000142cc03d0  e8dbde2300           call     0x142efe2b0
0000000142cc03d5  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cc03d9  4c8d4fff             lea      r9, [rdi - 1]
0000000142cc03dd  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cc03e0  4c8bc1               mov      r8, rcx
0000000142cc03e3  488bfb               mov      rdi, rbx
0000000142cc03e6  493bc9               cmp      rcx, r9
0000000142cc03e9  7d3d                 jge      0x142cc0428
0000000142cc03eb  4969d0e0000000       imul     rdx, r8, 0xe0
0000000142cc03f2  ffc1                 inc      ecx
0000000142cc03f4  498bc1               mov      rax, r9
0000000142cc03f7  4881c2ac000000       add      rdx, 0xac
0000000142cc03fe  4903d6               add      rdx, r14
0000000142cc0401  492bc0               sub      rax, r8
0000000142cc0404  0f1f4000             nop      dword ptr [rax]
0000000142cc0408  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cc0410  890a                 mov      dword ptr [rdx], ecx
0000000142cc0412  488d92e0000000       lea      rdx, [rdx + 0xe0]
0000000142cc0419  ffc1                 inc      ecx
0000000142cc041b  4883e801             sub      rax, 1
0000000142cc041f  75ef                 jne      0x142cc0410
0000000142cc0421  488dbd90030000       lea      rdi, [rbp + 0x390]
0000000142cc0428  4969c1e0000000       imul     rax, r9, 0xe0
0000000142cc042f  42c78430ac000000ffffffff mov      dword ptr [rax + r14 + 0xac], 0xffffffff
0000000142cc043b  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc043e  e8bddafeff           call     0x142cadf00
0000000142cc0443  4c8933               mov      qword ptr [rbx], r14
0000000142cc0446  44897b0c             mov      dword ptr [rbx + 0xc], r15d
0000000142cc044a  eb03                 jmp      0x142cc044f
0000000142cc044c  488bfb               mov      rdi, rbx
0000000142cc044f  4c637314             movsxd   r14, dword ptr [rbx + 0x14]
0000000142cc0453  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc0456  4d69fee0000000       imul     r15, r14, 0xe0
0000000142cc045d  428b8439ac000000     mov      eax, dword ptr [rcx + r15 + 0xac]
0000000142cc0465  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cc0468  4689b439ac000000     mov      dword ptr [rcx + r15 + 0xac], r14d
0000000142cc0470  418d4e01             lea      ecx, [r14 + 1]
0000000142cc0474  ff4308               inc      dword ptr [rbx + 8]
0000000142cc0477  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cc047a  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cc047e  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cc0481  4183feff             cmp      r14d, -1
0000000142cc0485  744a                 je       0x142cc04d1
0000000142cc0487  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc048a  4c8bc6               mov      r8, rsi
0000000142cc048d  4903cf               add      rcx, r15
0000000142cc0490  488bd5               mov      rdx, rbp
0000000142cc0493  e8c8860100           call     0x142cd8b60
0000000142cc0498  84c0                 test     al, al
0000000142cc049a  7535                 jne      0x142cc04d1
0000000142cc049c  8b4f14               mov      ecx, dword ptr [rdi + 0x14]
0000000142cc049f  b8ffffffff           mov      eax, 0xffffffff
0000000142cc04a4  488b17               mov      rdx, qword ptr [rdi]
0000000142cc04a7  41898c17ac000000     mov      dword ptr [r15 + rdx + 0xac], ecx
0000000142cc04af  ff4b08               dec      dword ptr [rbx + 8]
0000000142cc04b2  44897714             mov      dword ptr [rdi + 0x14], r14d
0000000142cc04b6  488b7c2460           mov      rdi, qword ptr [rsp + 0x60]
0000000142cc04bb  4c8b742468           mov      r14, qword ptr [rsp + 0x68]
0000000142cc04c0  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142cc04c5  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142cc04ca  4883c438             add      rsp, 0x38
0000000142cc04ce  5e                   pop      rsi
0000000142cc04cf  5d                   pop      rbp
0000000142cc04d0  c3                   ret      
0000000142cc04d1  418bc6               mov      eax, r14d
0000000142cc04d4  ebe0                 jmp      0x142cc04b6
0000000142cc04d6  b8ffffffff           mov      eax, 0xffffffff
0000000142cc04db  4883c438             add      rsp, 0x38
0000000142cc04df  5e                   pop      rsi
0000000142cc04e0  5d                   pop      rbp
0000000142cc04e1  c3                   ret      
