; 0x141b507d0..0x141b509ad linear .pdata disassembly
0000000141b507d0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141b507d5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000141b507da  57                   push     rdi
0000000141b507db  4883ec60             sub      rsp, 0x60
0000000141b507df  0f29742450           movaps   xmmword ptr [rsp + 0x50], xmm6
0000000141b507e4  498bd9               mov      rbx, r9
0000000141b507e7  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000141b507ed  488bf2               mov      rsi, rdx
0000000141b507f0  488bf9               mov      rdi, rcx
0000000141b507f3  4584c0               test     r8b, r8b
0000000141b507f6  0f8442010000         je       0x141b5093e
0000000141b507fc  4885db               test     rbx, rbx
0000000141b507ff  0f84ec000000         je       0x141b508f1
0000000141b50805  4183791800           cmp      dword ptr [r9 + 0x18], 0
0000000141b5080a  7509                 jne      0x141b50815
0000000141b5080c  498b01               mov      rax, qword ptr [r9]
0000000141b5080f  488bcb               mov      rcx, rbx
0000000141b50812  ff5020               call     qword ptr [rax + 0x20]
0000000141b50815  48634318             movsxd   rax, dword ptr [rbx + 0x18]
0000000141b50819  0f57c0               xorps    xmm0, xmm0
0000000141b5081c  f30f103544394301     movss    xmm6, dword ptr [rip + 0x1433944]
0000000141b50824  488bc8               mov      rcx, rax
0000000141b50827  8d50ff               lea      edx, [rax - 1]
0000000141b5082a  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000141b5082e  895318               mov      dword ptr [rbx + 0x18], edx
0000000141b50831  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000141b50835  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000141b5083a  f30f59c6             mulss    xmm0, xmm6
0000000141b5083e  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000141b50844  85d2                 test     edx, edx
0000000141b50846  7509                 jne      0x141b50851
0000000141b50848  488b03               mov      rax, qword ptr [rbx]
0000000141b5084b  488bcb               mov      rcx, rbx
0000000141b5084e  ff5020               call     qword ptr [rax + 0x20]
0000000141b50851  48634318             movsxd   rax, dword ptr [rbx + 0x18]
0000000141b50855  0f57c0               xorps    xmm0, xmm0
0000000141b50858  488bc8               mov      rcx, rax
0000000141b5085b  8d50ff               lea      edx, [rax - 1]
0000000141b5085e  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000141b50862  895318               mov      dword ptr [rbx + 0x18], edx
0000000141b50865  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000141b50869  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000141b5086e  f30f59c6             mulss    xmm0, xmm6
0000000141b50872  f30f11442424         movss    dword ptr [rsp + 0x24], xmm0
0000000141b50878  85d2                 test     edx, edx
0000000141b5087a  7509                 jne      0x141b50885
0000000141b5087c  488b03               mov      rax, qword ptr [rbx]
0000000141b5087f  488bcb               mov      rcx, rbx
0000000141b50882  ff5020               call     qword ptr [rax + 0x20]
0000000141b50885  48634318             movsxd   rax, dword ptr [rbx + 0x18]
0000000141b50889  0f57c0               xorps    xmm0, xmm0
0000000141b5088c  488bc8               mov      rcx, rax
0000000141b5088f  8d50ff               lea      edx, [rax - 1]
0000000141b50892  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000141b50896  895318               mov      dword ptr [rbx + 0x18], edx
0000000141b50899  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000141b5089d  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000141b508a2  f30f59c6             mulss    xmm0, xmm6
0000000141b508a6  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000141b508ac  85d2                 test     edx, edx
0000000141b508ae  7509                 jne      0x141b508b9
0000000141b508b0  488b03               mov      rax, qword ptr [rbx]
0000000141b508b3  488bcb               mov      rcx, rbx
0000000141b508b6  ff5020               call     qword ptr [rax + 0x20]
0000000141b508b9  48634b18             movsxd   rcx, dword ptr [rbx + 0x18]
0000000141b508bd  0f57c0               xorps    xmm0, xmm0
0000000141b508c0  440f28442420         movaps   xmm8, xmmword ptr [rsp + 0x20]
0000000141b508c6  450fc6c093           shufps   xmm8, xmm8, 0x93
0000000141b508cb  8d41ff               lea      eax, [rcx - 1]
0000000141b508ce  894318               mov      dword ptr [rbx + 0x18], eax
0000000141b508d1  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000141b508d5  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000141b508d9  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000141b508de  f30f59c6             mulss    xmm0, xmm6
0000000141b508e2  f3440f10c0           movss    xmm8, xmm0
0000000141b508e7  450fc6c039           shufps   xmm8, xmm8, 0x39
0000000141b508ec  e994000000           jmp      0x141b50985
0000000141b508f1  0f297c2440           movaps   xmmword ptr [rsp + 0x40], xmm7
0000000141b508f6  e8e5aeecfe           call     0x140a1b7e0
0000000141b508fb  440f28c0             movaps   xmm8, xmm0
0000000141b508ff  e8dcaeecfe           call     0x140a1b7e0
0000000141b50904  0f28f0               movaps   xmm6, xmm0
0000000141b50907  e8d4aeecfe           call     0x140a1b7e0
0000000141b5090c  0f28f8               movaps   xmm7, xmm0
0000000141b5090f  e8ccaeecfe           call     0x140a1b7e0
0000000141b50914  450fc6c0e1           shufps   xmm8, xmm8, 0xe1
0000000141b50919  f3440f10c6           movss    xmm8, xmm6
0000000141b5091e  450fc6c0c6           shufps   xmm8, xmm8, 0xc6
0000000141b50923  f3440f10c7           movss    xmm8, xmm7
0000000141b50928  0f287c2440           movaps   xmm7, xmmword ptr [rsp + 0x40]
0000000141b5092d  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000141b50932  f3440f10c0           movss    xmm8, xmm0
0000000141b50937  450fc6c039           shufps   xmm8, xmm8, 0x39
0000000141b5093c  eb47                 jmp      0x141b50985
0000000141b5093e  4885db               test     rbx, rbx
0000000141b50941  7434                 je       0x141b50977
0000000141b50943  4183791800           cmp      dword ptr [r9 + 0x18], 0
0000000141b50948  7509                 jne      0x141b50953
0000000141b5094a  498b01               mov      rax, qword ptr [r9]
0000000141b5094d  488bcb               mov      rcx, rbx
0000000141b50950  ff5020               call     qword ptr [rax + 0x20]
0000000141b50953  48634b18             movsxd   rcx, dword ptr [rbx + 0x18]
0000000141b50957  0f57c0               xorps    xmm0, xmm0
0000000141b5095a  8d41ff               lea      eax, [rcx - 1]
0000000141b5095d  894318               mov      dword ptr [rbx + 0x18], eax
0000000141b50960  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000141b50964  8b4c88fc             mov      ecx, dword ptr [rax + rcx*4 - 4]
0000000141b50968  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000141b5096d  f30f5905f3374301     mulss    xmm0, dword ptr [rip + 0x14337f3]
0000000141b50975  eb05                 jmp      0x141b5097c
0000000141b50977  e864aeecfe           call     0x140a1b7e0
0000000141b5097c  440f28c0             movaps   xmm8, xmm0
0000000141b50980  450fc6c000           shufps   xmm8, xmm8, 0
0000000141b50985  440f594710           mulps    xmm8, xmmword ptr [rdi + 0x10]
0000000141b5098a  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000141b5098f  0f28742450           movaps   xmm6, xmmword ptr [rsp + 0x50]
0000000141b50994  440f5807             addps    xmm8, xmmword ptr [rdi]
0000000141b50998  440f1106             movups   xmmword ptr [rsi], xmm8
0000000141b5099c  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000141b509a1  440f28442430         movaps   xmm8, xmmword ptr [rsp + 0x30]
0000000141b509a7  4883c460             add      rsp, 0x60
0000000141b509ab  5f                   pop      rdi
0000000141b509ac  c3                   ret      
