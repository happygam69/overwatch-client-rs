; 0x142cdf990..0x142cdfb3d linear .pdata disassembly
0000000142cdf990  4055                 push     rbp
0000000142cdf992  56                   push     rsi
0000000142cdf993  4881eca8000000       sub      rsp, 0xa8
0000000142cdf99a  488b059f65de00       mov      rax, qword ptr [rip + 0xde659f]
0000000142cdf9a1  4833c4               xor      rax, rsp
0000000142cdf9a4  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142cdf9ac  4c8b4978             mov      r9, qword ptr [rcx + 0x78]
0000000142cdf9b0  488bf1               mov      rsi, rcx
0000000142cdf9b3  490fbfe8             movsx    rbp, r8w
0000000142cdf9b7  490fbe0429           movsx    rax, byte ptr [r9 + rbp]
0000000142cdf9bc  84c0                 test     al, al
0000000142cdf9be  7815                 js       0x142cdf9d5
0000000142cdf9c0  488bc8               mov      rcx, rax
0000000142cdf9c3  488b4618             mov      rax, qword ptr [rsi + 0x18]
0000000142cdf9c7  48c1e106             shl      rcx, 6
0000000142cdf9cb  488b440134           mov      rax, qword ptr [rcx + rax + 0x34]
0000000142cdf9d0  e94e010000           jmp      0x142cdfb23
0000000142cdf9d5  0fb64124             movzx    eax, byte ptr [rcx + 0x24]
0000000142cdf9d9  41880429             mov      byte ptr [r9 + rbp], al
0000000142cdf9dd  0f284a10             movaps   xmm1, xmmword ptr [rdx + 0x10]
0000000142cdf9e1  0f2802               movaps   xmm0, xmmword ptr [rdx]
0000000142cdf9e4  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cdf9e9  0f284a30             movaps   xmm1, xmmword ptr [rdx + 0x30]
0000000142cdf9ed  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cdf9f2  48899c24a0000000     mov      qword ptr [rsp + 0xa0], rbx
0000000142cdf9fa  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cdf9ff  0f284220             movaps   xmm0, xmmword ptr [rdx + 0x20]
0000000142cdfa03  660f73d90e           psrldq   xmm1, 0xe
0000000142cdfa08  4889bc2498000000     mov      qword ptr [rsp + 0x98], rdi
0000000142cdfa10  660f7ec8             movd     eax, xmm1
0000000142cdfa14  4c89b42490000000     mov      qword ptr [rsp + 0x90], r14
0000000142cdfa1c  4533f6               xor      r14d, r14d
0000000142cdfa1f  4438b689000000       cmp      byte ptr [rsi + 0x89], r14b
0000000142cdfa26  0fb6c8               movzx    ecx, al
0000000142cdfa29  410f45ce             cmovne   ecx, r14d
0000000142cdfa2d  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cdfa32  0f284240             movaps   xmm0, xmmword ptr [rdx + 0x40]
0000000142cdfa36  884c246e             mov      byte ptr [rsp + 0x6e], cl
0000000142cdfa3a  8b4e20               mov      ecx, dword ptr [rsi + 0x20]
0000000142cdfa3d  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cdfa42  394e24               cmp      dword ptr [rsi + 0x24], ecx
0000000142cdfa45  7553                 jne      0x142cdfa9a
0000000142cdfa47  8bc1                 mov      eax, ecx
0000000142cdfa49  4c8d05b0af2900       lea      r8, [rip + 0x29afb0]
0000000142cdfa50  d1f8                 sar      eax, 1
0000000142cdfa52  ba10000000           mov      edx, 0x10
0000000142cdfa57  03c8                 add      ecx, eax
0000000142cdfa59  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cdfa5e  b802000000           mov      eax, 2
0000000142cdfa63  3bc8                 cmp      ecx, eax
0000000142cdfa65  0f4cc8               cmovl    ecx, eax
0000000142cdfa68  4533c9               xor      r9d, r9d
0000000142cdfa6b  894e20               mov      dword ptr [rsi + 0x20], ecx
0000000142cdfa6e  c1e106               shl      ecx, 6
0000000142cdfa71  e86ae4fcff           call     0x142cadee0
0000000142cdfa76  4c634624             movsxd   r8, dword ptr [rsi + 0x24]
0000000142cdfa7a  488bc8               mov      rcx, rax
0000000142cdfa7d  488b5618             mov      rdx, qword ptr [rsi + 0x18]
0000000142cdfa81  488bd8               mov      rbx, rax
0000000142cdfa84  49c1e006             shl      r8, 6
0000000142cdfa88  e823e82100           call     0x142efe2b0
0000000142cdfa8d  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
0000000142cdfa91  e86ae4fcff           call     0x142cadf00
0000000142cdfa96  48895e18             mov      qword ptr [rsi + 0x18], rbx
0000000142cdfa9a  48634e24             movsxd   rcx, dword ptr [rsi + 0x24]
0000000142cdfa9e  488d542430           lea      rdx, [rsp + 0x30]
0000000142cdfaa3  488b5e18             mov      rbx, qword ptr [rsi + 0x18]
0000000142cdfaa7  488bf9               mov      rdi, rcx
0000000142cdfaaa  48c1e706             shl      rdi, 6
0000000142cdfaae  8d4101               lea      eax, [rcx + 1]
0000000142cdfab1  894624               mov      dword ptr [rsi + 0x24], eax
0000000142cdfab4  0fb74e58             movzx    ecx, word ptr [rsi + 0x58]
0000000142cdfab8  e8d342feff           call     0x142cc3d90
0000000142cdfabd  4889441f34           mov      qword ptr [rdi + rbx + 0x34], rax
0000000142cdfac2  488bc8               mov      rcx, rax
0000000142cdfac5  66896c1f30           mov      word ptr [rdi + rbx + 0x30], bp
0000000142cdfaca  66c7441f2cffff       mov      word ptr [rdi + rbx + 0x2c], 0xffff
0000000142cdfad1  c6441f2eff           mov      byte ptr [rdi + rbx + 0x2e], 0xff
0000000142cdfad6  4489741f20           mov      dword ptr [rdi + rbx + 0x20], r14d
0000000142cdfadb  f30f10442454         movss    xmm0, dword ptr [rsp + 0x54]
0000000142cdfae1  f30f11441f24         movss    dword ptr [rdi + rbx + 0x24], xmm0
0000000142cdfae7  f30f104c2458         movss    xmm1, dword ptr [rsp + 0x58]
0000000142cdfaed  f30f114c1f28         movss    dword ptr [rdi + rbx + 0x28], xmm1
0000000142cdfaf3  4488741f3c           mov      byte ptr [rdi + rbx + 0x3c], r14b
0000000142cdfaf8  0fb69660010000       movzx    edx, byte ptr [rsi + 0x160]
0000000142cdfaff  ffc2                 inc      edx
0000000142cdfb01  e81a54fdff           call     0x142cb4f20
0000000142cdfb06  488b441f34           mov      rax, qword ptr [rdi + rbx + 0x34]
0000000142cdfb0b  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000142cdfb13  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
0000000142cdfb1b  4c8bb42490000000     mov      r14, qword ptr [rsp + 0x90]
0000000142cdfb23  488b8c2480000000     mov      rcx, qword ptr [rsp + 0x80]
0000000142cdfb2b  4833cc               xor      rcx, rsp
0000000142cdfb2e  e80d429eff           call     0x1426c3d40
0000000142cdfb33  4881c4a8000000       add      rsp, 0xa8
0000000142cdfb3a  5e                   pop      rsi
0000000142cdfb3b  5d                   pop      rbp
0000000142cdfb3c  c3                   ret      
