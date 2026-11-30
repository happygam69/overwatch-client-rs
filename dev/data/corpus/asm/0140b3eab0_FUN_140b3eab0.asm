; 0x140b3eab0..0x140b3ec17 linear .pdata disassembly
0000000140b3eab0  4056                 push     rsi
0000000140b3eab2  57                   push     rdi
0000000140b3eab3  4883ec48             sub      rsp, 0x48
0000000140b3eab7  488b05ea520403       mov      rax, qword ptr [rip + 0x30452ea]
0000000140b3eabe  488bf9               mov      rdi, rcx
0000000140b3eac1  483981c8010000       cmp      qword ptr [rcx + 0x1c8], rax
0000000140b3eac8  7514                 jne      0x140b3eade
0000000140b3eaca  488b05cf520403       mov      rax, qword ptr [rip + 0x30452cf]
0000000140b3ead1  483981c0010000       cmp      qword ptr [rcx + 0x1c0], rax
0000000140b3ead8  0f8432010000         je       0x140b3ec10
0000000140b3eade  48895c2468           mov      qword ptr [rsp + 0x68], rbx
0000000140b3eae3  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140b3eae8  488b1d21090403       mov      rbx, qword ptr [rip + 0x3040921]
0000000140b3eaef  4c89742440           mov      qword ptr [rsp + 0x40], r14
0000000140b3eaf4  e8f7d3caff           call     0x1407ebef0
0000000140b3eaf9  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
0000000140b3eb00  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140b3eb0a  4803d1               add      rdx, rcx
0000000140b3eb0d  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140b3eb17  48c1ca1f             ror      rdx, 0x1f
0000000140b3eb1b  4833d1               xor      rdx, rcx
0000000140b3eb1e  0fb608               movzx    ecx, byte ptr [rax]
0000000140b3eb21  48c1ca29             ror      rdx, 0x29
0000000140b3eb25  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140b3eb2f  4803c2               add      rax, rdx
0000000140b3eb32  4c8b34c8             mov      r14, qword ptr [rax + rcx*8]
0000000140b3eb36  4d85f6               test     r14, r14
0000000140b3eb39  0f84c7000000         je       0x140b3ec06
0000000140b3eb3f  48896c2470           mov      qword ptr [rsp + 0x70], rbp
0000000140b3eb44  33d2                 xor      edx, edx
0000000140b3eb46  488dafd8010000       lea      rbp, [rdi + 0x1d8]
0000000140b3eb4d  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140b3eb52  488bcd               mov      rcx, rbp
0000000140b3eb55  e826920000           call     0x140b47d80
0000000140b3eb5a  488b0547ab0303       mov      rax, qword ptr [rip + 0x303ab47]
0000000140b3eb61  488b4840             mov      rcx, qword ptr [rax + 0x40]
0000000140b3eb65  4885c9               test     rcx, rcx
0000000140b3eb68  740d                 je       0x140b3eb77
0000000140b3eb6a  e821c8b6ff           call     0x1406ab390
0000000140b3eb6f  84c0                 test     al, al
0000000140b3eb71  7404                 je       0x140b3eb77
0000000140b3eb73  b301                 mov      bl, 1
0000000140b3eb75  eb02                 jmp      0x140b3eb79
0000000140b3eb77  32db                 xor      bl, bl
0000000140b3eb79  488bcf               mov      rcx, rdi
0000000140b3eb7c  e83ff16001           call     0x14214dcc0
0000000140b3eb81  0f57d2               xorps    xmm2, xmm2
0000000140b3eb84  488bcf               mov      rcx, rdi
0000000140b3eb87  488b90c0000000       mov      rdx, qword ptr [rax + 0xc0]
0000000140b3eb8e  e89df1e4ff           call     0x14098dd30
0000000140b3eb93  0f28f0               movaps   xmm6, xmm0
0000000140b3eb96  e805041101           call     0x141c4efa0
0000000140b3eb9b  488bc8               mov      rcx, rax
0000000140b3eb9e  0f57c9               xorps    xmm1, xmm1
0000000140b3eba1  4885c0               test     rax, rax
0000000140b3eba4  7807                 js       0x140b3ebad
0000000140b3eba6  f2480f2ac8           cvtsi2sd xmm1, rax
0000000140b3ebab  eb12                 jmp      0x140b3ebbf
0000000140b3ebad  48d1e8               shr      rax, 1
0000000140b3ebb0  83e101               and      ecx, 1
0000000140b3ebb3  480bc1               or       rax, rcx
0000000140b3ebb6  f2480f2ac8           cvtsi2sd xmm1, rax
0000000140b3ebbb  f20f58c9             addsd    xmm1, xmm1
0000000140b3ebbf  f20f590d310c6203     mulsd    xmm1, qword ptr [rip + 0x3620c31]
0000000140b3ebc7  488d97c0010000       lea      rdx, [rdi + 0x1c0]
0000000140b3ebce  48896c2428           mov      qword ptr [rsp + 0x28], rbp
0000000140b3ebd3  440fb6c3             movzx    r8d, bl
0000000140b3ebd7  0f28de               movaps   xmm3, xmm6
0000000140b3ebda  498bce               mov      rcx, r14
0000000140b3ebdd  f20f5c0ddb0b6203     subsd    xmm1, qword ptr [rip + 0x3620bdb]
0000000140b3ebe5  f20f5c8fd0010000     subsd    xmm1, qword ptr [rdi + 0x1d0]
0000000140b3ebed  660f5ac1             cvtpd2ps xmm0, xmm1
0000000140b3ebf1  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140b3ebf7  e864c7caff           call     0x1407eb360
0000000140b3ebfc  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000140b3ec01  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140b3ec06  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140b3ec0b  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000140b3ec10  4883c448             add      rsp, 0x48
0000000140b3ec14  5f                   pop      rdi
0000000140b3ec15  5e                   pop      rsi
0000000140b3ec16  c3                   ret      
