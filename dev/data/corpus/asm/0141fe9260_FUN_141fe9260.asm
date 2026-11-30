; 0x141fe9260..0x141fe9462 linear .pdata disassembly
0000000141fe9260  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141fe9265  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000141fe926a  56                   push     rsi
0000000141fe926b  57                   push     rdi
0000000141fe926c  4156                 push     r14
0000000141fe926e  4883ec40             sub      rsp, 0x40
0000000141fe9272  448b4958             mov      r9d, dword ptr [rcx + 0x58]
0000000141fe9276  4c8bda               mov      r11, rdx
0000000141fe9279  4183e901             sub      r9d, 1
0000000141fe927d  488bf1               mov      rsi, rcx
0000000141fe9280  4d63c1               movsxd   r8, r9d
0000000141fe9283  7853                 js       0x141fe92d8
0000000141fe9285  4b8d1440             lea      rdx, [r8 + r8*2]
0000000141fe9289  48c1e203             shl      rdx, 3
0000000141fe928d  0f1f00               nop      dword ptr [rax]
0000000141fe9290  4c8b5650             mov      r10, qword ptr [rsi + 0x50]
0000000141fe9294  4a8b441208           mov      rax, qword ptr [rdx + r10 + 8]
0000000141fe9299  49394308             cmp      qword ptr [r11 + 8], rax
0000000141fe929d  752c                 jne      0x141fe92cb
0000000141fe929f  48634e58             movsxd   rcx, dword ptr [rsi + 0x58]
0000000141fe92a3  8d41ff               lea      eax, [rcx - 1]
0000000141fe92a6  443bc8               cmp      r9d, eax
0000000141fe92a9  741d                 je       0x141fe92c8
0000000141fe92ab  488d0c49             lea      rcx, [rcx + rcx*2]
0000000141fe92af  410f1044cae8         movups   xmm0, xmmword ptr [r10 + rcx*8 - 0x18]
0000000141fe92b5  420f110412           movups   xmmword ptr [rdx + r10], xmm0
0000000141fe92ba  f2410f104ccaf8       movsd    xmm1, qword ptr [r10 + rcx*8 - 8]
0000000141fe92c1  f2420f114c1210       movsd    qword ptr [rdx + r10 + 0x10], xmm1
0000000141fe92c8  ff4e58               dec      dword ptr [rsi + 0x58]
0000000141fe92cb  41ffc9               dec      r9d
0000000141fe92ce  4883ea18             sub      rdx, 0x18
0000000141fe92d2  4983e801             sub      r8, 1
0000000141fe92d6  79b8                 jns      0x141fe9290
0000000141fe92d8  450fb77310           movzx    r14d, word ptr [r11 + 0x10]
0000000141fe92dd  418b5b12             mov      ebx, dword ptr [r11 + 0x12]
0000000141fe92e1  4181e600040000       and      r14d, 0x400
0000000141fe92e8  488b2e               mov      rbp, qword ptr [rsi]
0000000141fe92eb  8bfb                 mov      edi, ebx
0000000141fe92ed  0f1f00               nop      dword ptr [rax]
0000000141fe92f0  8b4d50               mov      ecx, dword ptr [rbp + 0x50]
0000000141fe92f3  8bc7                 mov      eax, edi
0000000141fe92f5  25ffffff03           and      eax, 0x3ffffff
0000000141fe92fa  3bc1                 cmp      eax, ecx
0000000141fe92fc  730c                 jae      0x141fe930a
0000000141fe92fe  81e7ffffff03         and      edi, 0x3ffffff
0000000141fe9304  48037d58             add      rdi, qword ptr [rbp + 0x58]
0000000141fe9308  eb17                 jmp      0x141fe9321
0000000141fe930a  2bc1                 sub      eax, ecx
0000000141fe930c  488d542460           lea      rdx, [rsp + 0x60]
0000000141fe9311  488d4d10             lea      rcx, [rbp + 0x10]
0000000141fe9315  89442460             mov      dword ptr [rsp + 0x60], eax
0000000141fe9319  e842e6ffff           call     0x141fe7960
0000000141fe931e  488bf8               mov      rdi, rax
0000000141fe9321  0fb74708             movzx    eax, word ptr [rdi + 8]
0000000141fe9325  a810                 test     al, 0x10
0000000141fe9327  7404                 je       0x141fe932d
0000000141fe9329  8b3f                 mov      edi, dword ptr [rdi]
0000000141fe932b  ebc3                 jmp      0x141fe92f0
0000000141fe932d  4585f6               test     r14d, r14d
0000000141fe9330  7506                 jne      0x141fe9338
0000000141fe9332  0fbae00a             bt       eax, 0xa
0000000141fe9336  7303                 jae      0x141fe933b
0000000141fe9338  41b604               mov      r14b, 4
0000000141fe933b  a808                 test     al, 8
0000000141fe933d  0f84cf000000         je       0x141fe9412
0000000141fe9343  8b0ddf012402         mov      ecx, dword ptr [rip + 0x22401df]
0000000141fe9349  488d6f0a             lea      rbp, [rdi + 0xa]
0000000141fe934d  65488b042558000000   mov      rax, qword ptr gs:[0x58]
0000000141fe9356  ba50000000           mov      edx, 0x50
0000000141fe935b  488b04c8             mov      rax, qword ptr [rax + rcx*8]
0000000141fe935f  8b0402               mov      eax, dword ptr [rdx + rax]
0000000141fe9362  390500041d02         cmp      dword ptr [rip + 0x21d0400], eax
0000000141fe9368  0f8fb9000000         jg       0x141fe9427
0000000141fe936e  488b07               mov      rax, qword ptr [rdi]
0000000141fe9371  48b9000000000080ffff movabs   rcx, 0xffff800000000000
0000000141fe937b  4823c1               and      rax, rcx
0000000141fe937e  483b05db031d02       cmp      rax, qword ptr [rip + 0x21d03db]
0000000141fe9385  7506                 jne      0x141fe938d
0000000141fe9387  4883c508             add      rbp, 8
0000000141fe938b  eb18                 jmp      0x141fe93a5
0000000141fe938d  b800010000           mov      eax, 0x100
0000000141fe9392  66854708             test     word ptr [rdi + 8], ax
0000000141fe9396  740d                 je       0x141fe93a5
0000000141fe9398  48634500             movsxd   rax, dword ptr [rbp]
0000000141fe939c  488d6cc500           lea      rbp, [rbp + rax*8]
0000000141fe93a1  4883c504             add      rbp, 4
0000000141fe93a5  4885ed               test     rbp, rbp
0000000141fe93a8  7468                 je       0x141fe9412
0000000141fe93aa  0fb6442431           movzx    eax, byte ptr [rsp + 0x31]
0000000141fe93af  488d4e40             lea      rcx, [rsi + 0x40]
0000000141fe93b3  8b5648               mov      edx, dword ptr [rsi + 0x48]
0000000141fe93b6  24e0                 and      al, 0xe0
0000000141fe93b8  895c2428             mov      dword ptr [rsp + 0x28], ebx
0000000141fe93bc  ffc2                 inc      edx
0000000141fe93be  c1eb1d               shr      ebx, 0x1d
0000000141fe93c1  80e301               and      bl, 1
0000000141fe93c4  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000141fe93c9  410ade               or       bl, r14b
0000000141fe93cc  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000141fe93d4  02db                 add      bl, bl
0000000141fe93d6  c644243000           mov      byte ptr [rsp + 0x30], 0
0000000141fe93db  0ad8                 or       bl, al
0000000141fe93dd  885c2431             mov      byte ptr [rsp + 0x31], bl
0000000141fe93e1  e82aea85fe           call     0x140847e10
0000000141fe93e6  84c0                 test     al, al
0000000141fe93e8  7424                 je       0x141fe940e
0000000141fe93ea  48634648             movsxd   rax, dword ptr [rsi + 0x48]
0000000141fe93ee  0f10442420           movups   xmm0, xmmword ptr [rsp + 0x20]
0000000141fe93f3  f20f104c2430         movsd    xmm1, qword ptr [rsp + 0x30]
0000000141fe93f9  488d0c40             lea      rcx, [rax + rax*2]
0000000141fe93fd  488b4640             mov      rax, qword ptr [rsi + 0x40]
0000000141fe9401  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000141fe9405  f20f114cc810         movsd    qword ptr [rax + rcx*8 + 0x10], xmm1
0000000141fe940b  ff4648               inc      dword ptr [rsi + 0x48]
0000000141fe940e  b001                 mov      al, 1
0000000141fe9410  eb02                 jmp      0x141fe9414
0000000141fe9412  32c0                 xor      al, al
0000000141fe9414  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000141fe9419  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000141fe941e  4883c440             add      rsp, 0x40
0000000141fe9422  415e                 pop      r14
0000000141fe9424  5f                   pop      rdi
0000000141fe9425  5e                   pop      rsi
0000000141fe9426  c3                   ret      
0000000141fe9427  488d0d3a031d02       lea      rcx, [rip + 0x21d033a]
0000000141fe942e  e899a76d00           call     0x1426c3bcc
0000000141fe9433  833d2e031d02ff       cmp      dword ptr [rip + 0x21d032e], -1
0000000141fe943a  0f852effffff         jne      0x141fe936e
0000000141fe9440  48b8000000000000104f movabs   rax, 0x4f10000000000000
0000000141fe944a  488d0d17031d02       lea      rcx, [rip + 0x21d0317]
0000000141fe9451  48890508031d02       mov      qword ptr [rip + 0x21d0308], rax
0000000141fe9458  e803a76d00           call     0x1426c3b60
0000000141fe945d  e90cffffff           jmp      0x141fe936e
