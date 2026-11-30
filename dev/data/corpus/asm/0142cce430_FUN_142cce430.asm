; 0x142cce430..0x142cce82b linear .pdata disassembly
0000000142cce430  4c8bdc               mov      r11, rsp
0000000142cce433  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cce437  49897b20             mov      qword ptr [r11 + 0x20], rdi
0000000142cce43b  55                   push     rbp
0000000142cce43c  498dab48ffffff       lea      rbp, [r11 - 0xb8]
0000000142cce443  4881ecb0010000       sub      rsp, 0x1b0
0000000142cce44a  410f2973e8           movaps   xmmword ptr [r11 - 0x18], xmm6
0000000142cce44f  450f294bb8           movaps   xmmword ptr [r11 - 0x48], xmm9
0000000142cce454  450f2953a8           movaps   xmmword ptr [r11 - 0x58], xmm10
0000000142cce459  450f295b98           movaps   xmmword ptr [r11 - 0x68], xmm11
0000000142cce45e  450f296388           movaps   xmmword ptr [r11 - 0x78], xmm12
0000000142cce463  450f29ab78ffffff     movaps   xmmword ptr [r11 - 0x88], xmm13
0000000142cce46b  450f29b368ffffff     movaps   xmmword ptr [r11 - 0x98], xmm14
0000000142cce473  488b05c67adf00       mov      rax, qword ptr [rip + 0xdf7ac6]
0000000142cce47a  4833c4               xor      rax, rsp
0000000142cce47d  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142cce481  410f105850           movups   xmm3, xmmword ptr [r8 + 0x50]
0000000142cce486  488bda               mov      rbx, rdx
0000000142cce489  0f28c3               movaps   xmm0, xmm3
0000000142cce48c  0fc2050ce9910002     cmpleps  xmm0, xmmword ptr [rip + 0x91e90c]
0000000142cce494  0f50c0               movmskps eax, xmm0
0000000142cce497  83f80f               cmp      eax, 0xf
0000000142cce49a  0f8548020000         jne      0x142cce6e8
0000000142cce4a0  4183783800           cmp      dword ptr [r8 + 0x38], 0
0000000142cce4a5  0f853d020000         jne      0x142cce6e8
0000000142cce4ab  450f1030             movups   xmm14, xmmword ptr [r8]
0000000142cce4af  440f105120           movups   xmm10, xmmword ptr [rcx + 0x20]
0000000142cce4b4  440f104910           movups   xmm9, xmmword ptr [rcx + 0x10]
0000000142cce4b9  410f28da             movaps   xmm3, xmm10
0000000142cce4bd  440f1021             movups   xmm12, xmmword ptr [rcx]
0000000142cce4c1  410f5cde             subps    xmm3, xmm14
0000000142cce4c5  450f105810           movups   xmm11, xmmword ptr [r8 + 0x10]
0000000142cce4ca  410f28f1             movaps   xmm6, xmm9
0000000142cce4ce  410f297bd8           movaps   xmmword ptr [r11 - 0x28], xmm7
0000000142cce4d3  410f5cf6             subps    xmm6, xmm14
0000000142cce4d7  450f2943c8           movaps   xmmword ptr [r11 - 0x38], xmm8
0000000142cce4dc  450f5cde             subps    xmm11, xmm14
0000000142cce4e0  450f28ec             movaps   xmm13, xmm12
0000000142cce4e4  0f28d3               movaps   xmm2, xmm3
0000000142cce4e7  450f5cee             subps    xmm13, xmm14
0000000142cce4eb  0fc6d3d2             shufps   xmm2, xmm3, 0xd2
0000000142cce4ef  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cce4f3  0f28c2               movaps   xmm0, xmm2
0000000142cce4f6  0f28fb               movaps   xmm7, xmm3
0000000142cce4f9  0f28ee               movaps   xmm5, xmm6
0000000142cce4fc  0fc6eec9             shufps   xmm5, xmm6, 0xc9
0000000142cce500  0f59c5               mulps    xmm0, xmm5
0000000142cce503  450f28c5             movaps   xmm8, xmm13
0000000142cce507  450fc6c5d2           shufps   xmm8, xmm13, 0xd2
0000000142cce50c  410f28cd             movaps   xmm1, xmm13
0000000142cce510  410fc6cdc9           shufps   xmm1, xmm13, 0xc9
0000000142cce515  0f28e1               movaps   xmm4, xmm1
0000000142cce518  0fc6f6d2             shufps   xmm6, xmm6, 0xd2
0000000142cce51c  0f59e2               mulps    xmm4, xmm2
0000000142cce51f  0f59ce               mulps    xmm1, xmm6
0000000142cce522  0f59fe               mulps    xmm7, xmm6
0000000142cce525  0f5cf8               subps    xmm7, xmm0
0000000142cce528  410f28c0             movaps   xmm0, xmm8
0000000142cce52c  0f59c3               mulps    xmm0, xmm3
0000000142cce52f  440f59c5             mulps    xmm8, xmm5
0000000142cce533  0f282dc6642b00       movaps   xmm5, xmmword ptr [rip + 0x2b64c6]
0000000142cce53a  0f5ce0               subps    xmm4, xmm0
0000000142cce53d  410f59fb             mulps    xmm7, xmm11
0000000142cce541  440f5cc1             subps    xmm8, xmm1
0000000142cce545  410f59e3             mulps    xmm4, xmm11
0000000142cce549  0f28df               movaps   xmm3, xmm7
0000000142cce54c  0fc6df55             shufps   xmm3, xmm7, 0x55
0000000142cce550  0f28c7               movaps   xmm0, xmm7
0000000142cce553  0fc6c700             shufps   xmm0, xmm7, 0
0000000142cce557  0f58d8               addps    xmm3, xmm0
0000000142cce55a  450f59c3             mulps    xmm8, xmm11
0000000142cce55e  0f28cc               movaps   xmm1, xmm4
0000000142cce561  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
0000000142cce565  0fc6cc55             shufps   xmm1, xmm4, 0x55
0000000142cce569  0f28c4               movaps   xmm0, xmm4
0000000142cce56c  0fc6c400             shufps   xmm0, xmm4, 0
0000000142cce570  0f58df               addps    xmm3, xmm7
0000000142cce573  0fc6e4aa             shufps   xmm4, xmm4, 0xaa
0000000142cce577  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cce57c  0f58c8               addps    xmm1, xmm0
0000000142cce57f  410f28d0             movaps   xmm2, xmm8
0000000142cce583  410f28c0             movaps   xmm0, xmm8
0000000142cce587  410fc6d055           shufps   xmm2, xmm8, 0x55
0000000142cce58c  410fc6c000           shufps   xmm0, xmm8, 0
0000000142cce591  450fc6c0aa           shufps   xmm8, xmm8, 0xaa
0000000142cce596  0f58d0               addps    xmm2, xmm0
0000000142cce599  0f58cc               addps    xmm1, xmm4
0000000142cce59c  410f58d0             addps    xmm2, xmm8
0000000142cce5a0  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cce5a5  0f5dd9               minps    xmm3, xmm1
0000000142cce5a8  0f5dda               minps    xmm3, xmm2
0000000142cce5ab  0fc2dd01             cmpltps  xmm3, xmm5
0000000142cce5af  0f50c3               movmskps eax, xmm3
0000000142cce5b2  83f80f               cmp      eax, 0xf
0000000142cce5b5  0f8427020000         je       0x142cce7e2
0000000142cce5bb  660f6f35dd312b00     movdqa   xmm6, xmmword ptr [rip + 0x2b31dd]
0000000142cce5c3  450f5cd4             subps    xmm10, xmm12
0000000142cce5c7  450f5ccc             subps    xmm9, xmm12
0000000142cce5cb  410f28e2             movaps   xmm4, xmm10
0000000142cce5cf  410fc6e2c9           shufps   xmm4, xmm10, 0xc9
0000000142cce5d4  410f59e1             mulps    xmm4, xmm9
0000000142cce5d8  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cce5dd  450f59ca             mulps    xmm9, xmm10
0000000142cce5e1  410f5ce1             subps    xmm4, xmm9
0000000142cce5e5  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cce5e9  0f28dc               movaps   xmm3, xmm4
0000000142cce5ec  410f59db             mulps    xmm3, xmm11
0000000142cce5f0  0f28cb               movaps   xmm1, xmm3
0000000142cce5f3  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142cce5f7  f30f58d9             addss    xmm3, xmm1
0000000142cce5fb  0f28c1               movaps   xmm0, xmm1
0000000142cce5fe  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce602  f30f58d8             addss    xmm3, xmm0
0000000142cce606  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cce60a  0f57de               xorps    xmm3, xmm6
0000000142cce60d  0f28c3               movaps   xmm0, xmm3
0000000142cce610  0fc20568e7910001     cmpltps  xmm0, xmmword ptr [rip + 0x91e768]
0000000142cce618  0f50c0               movmskps eax, xmm0
0000000142cce61b  83f80f               cmp      eax, 0xf
0000000142cce61e  0f84be010000         je       0x142cce7e2
0000000142cce624  0f28d4               movaps   xmm2, xmm4
0000000142cce627  410f59d5             mulps    xmm2, xmm13
0000000142cce62b  0f28ca               movaps   xmm1, xmm2
0000000142cce62e  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce632  f30f58d1             addss    xmm2, xmm1
0000000142cce636  0f28c1               movaps   xmm0, xmm1
0000000142cce639  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce63d  f30f58d0             addss    xmm2, xmm0
0000000142cce641  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cce645  0f57d6               xorps    xmm2, xmm6
0000000142cce648  0f5ed3               divps    xmm2, xmm3
0000000142cce64b  0fc2ea02             cmpleps  xmm5, xmm2
0000000142cce64f  0f50c5               movmskps eax, xmm5
0000000142cce652  83f80f               cmp      eax, 0xf
0000000142cce655  0f8587010000         jne      0x142cce7e2
0000000142cce65b  0f28c2               movaps   xmm0, xmm2
0000000142cce65e  410fc2402002         cmpleps  xmm0, xmmword ptr [r8 + 0x20]
0000000142cce664  0f50c0               movmskps eax, xmm0
0000000142cce667  83f80f               cmp      eax, 0xf
0000000142cce66a  0f8572010000         jne      0x142cce7e2
0000000142cce670  0f115220             movups   xmmword ptr [rdx + 0x20], xmm2
0000000142cce674  0f28c2               movaps   xmm0, xmm2
0000000142cce677  410f59c3             mulps    xmm0, xmm11
0000000142cce67b  0f28d4               movaps   xmm2, xmm4
0000000142cce67e  33ff                 xor      edi, edi
0000000142cce680  0f59d4               mulps    xmm2, xmm4
0000000142cce683  410f58c6             addps    xmm0, xmm14
0000000142cce687  0f28ca               movaps   xmm1, xmm2
0000000142cce68a  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cce68e  f30f58d1             addss    xmm2, xmm1
0000000142cce692  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cce695  0f28c1               movaps   xmm0, xmm1
0000000142cce698  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cce69c  f30f100d40c42a00     movss    xmm1, dword ptr [rip + 0x2ac440]
0000000142cce6a4  f30f58d0             addss    xmm2, xmm0
0000000142cce6a8  f30f51d2             sqrtss   xmm2, xmm2
0000000142cce6ac  f30f5eca             divss    xmm1, xmm2
0000000142cce6b0  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cce6b4  0f59cc               mulps    xmm1, xmm4
0000000142cce6b7  0f114a10             movups   xmmword ptr [rdx + 0x10], xmm1
0000000142cce6bb  0fb78182000000       movzx    eax, word ptr [rcx + 0x82]
0000000142cce6c2  66894236             mov      word ptr [rdx + 0x36], ax
0000000142cce6c6  0fb78180000000       movzx    eax, word ptr [rcx + 0x80]
0000000142cce6cd  66894234             mov      word ptr [rdx + 0x34], ax
0000000142cce6d1  b8ffffffff           mov      eax, 0xffffffff
0000000142cce6d6  894230               mov      dword ptr [rdx + 0x30], eax
0000000142cce6d9  66894238             mov      word ptr [rdx + 0x38], ax
0000000142cce6dd  b001                 mov      al, 1
0000000142cce6df  48897a3c             mov      qword ptr [rdx + 0x3c], rdi
0000000142cce6e3  e9fc000000           jmp      0x142cce7e4
0000000142cce6e8  660f6f05d0f94400     movdqa   xmm0, xmmword ptr [rip + 0x44f9d0]
0000000142cce6f0  0f280da9c47c00       movaps   xmm1, xmmword ptr [rip + 0x7cc4a9]
0000000142cce6f7  0f2815b2c47c00       movaps   xmm2, xmmword ptr [rip + 0x7cc4b2]
0000000142cce6fe  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cce703  0f5fc3               maxps    xmm0, xmm3
0000000142cce706  48894c2460           mov      qword ptr [rsp + 0x60], rcx
0000000142cce70b  418b4838             mov      ecx, dword ptr [r8 + 0x38]
0000000142cce70f  c6450100             mov      byte ptr [rbp + 1], 0
0000000142cce713  c744246803000000     mov      dword ptr [rsp + 0x68], 3
0000000142cce71b  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
0000000142cce71f  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cce723  0f2955b0             movaps   xmmword ptr [rbp - 0x50], xmm2
0000000142cce727  85c9                 test     ecx, ecx
0000000142cce729  7515                 jne      0x142cce740
0000000142cce72b  4c894580             mov      qword ptr [rbp - 0x80], r8
0000000142cce72f  c7458801000000       mov      dword ptr [rbp - 0x78], 1
0000000142cce736  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142cce73a  0f2955d0             movaps   xmmword ptr [rbp - 0x30], xmm2
0000000142cce73e  eb1c                 jmp      0x142cce75c
0000000142cce740  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142cce744  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cce748  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142cce74d  48894580             mov      qword ptr [rbp - 0x80], rax
0000000142cce751  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cce755  0f294dd0             movaps   xmmword ptr [rbp - 0x30], xmm1
0000000142cce759  894d88               mov      dword ptr [rbp - 0x78], ecx
0000000142cce75c  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142cce761  488d542460           lea      rdx, [rsp + 0x60]
0000000142cce766  410f5c00             subps    xmm0, xmmword ptr [r8]
0000000142cce76a  410fb64072           movzx    eax, byte ptr [r8 + 0x72]
0000000142cce76f  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142cce774  33ff                 xor      edi, edi
0000000142cce776  884500               mov      byte ptr [rbp], al
0000000142cce779  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cce77e  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142cce782  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cce787  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cce78b  0f28056e622b00       movaps   xmm0, xmmword ptr [rip + 0x2b626e]
0000000142cce792  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cce797  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cce79c  0f28057dc53900       movaps   xmm0, xmmword ptr [rip + 0x39c57d]
0000000142cce7a3  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cce7a8  e8b3acffff           call     0x142cc9460
0000000142cce7ad  84c0                 test     al, al
0000000142cce7af  7431                 je       0x142cce7e2
0000000142cce7b1  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cce7b6  b8ffffffff           mov      eax, 0xffffffff
0000000142cce7bb  0f284c2430           movaps   xmm1, xmmword ptr [rsp + 0x30]
0000000142cce7c0  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142cce7c3  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142cce7c8  894330               mov      dword ptr [rbx + 0x30], eax
0000000142cce7cb  66894338             mov      word ptr [rbx + 0x38], ax
0000000142cce7cf  b001                 mov      al, 1
0000000142cce7d1  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142cce7d5  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142cce7d9  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142cce7dc  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142cce7e0  eb02                 jmp      0x142cce7e4
0000000142cce7e2  32c0                 xor      al, al
0000000142cce7e4  488b4d10             mov      rcx, qword ptr [rbp + 0x10]
0000000142cce7e8  4833cc               xor      rcx, rsp
0000000142cce7eb  e850559fff           call     0x1426c3d40
0000000142cce7f0  4c8d9c24b0010000     lea      r11, [rsp + 0x1b0]
0000000142cce7f8  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000142cce7fc  498b7b28             mov      rdi, qword ptr [r11 + 0x28]
0000000142cce800  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cce805  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cce80a  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cce80f  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cce814  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cce819  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cce81e  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cce826  498be3               mov      rsp, r11
0000000142cce829  5d                   pop      rbp
0000000142cce82a  c3                   ret      
