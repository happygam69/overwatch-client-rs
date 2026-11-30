; 0x142cbdc60..0x142cbe12b linear .pdata disassembly
0000000142cbdc60  488bc4               mov      rax, rsp
0000000142cbdc63  48895820             mov      qword ptr [rax + 0x20], rbx
0000000142cbdc67  55                   push     rbp
0000000142cbdc68  56                   push     rsi
0000000142cbdc69  57                   push     rdi
0000000142cbdc6a  4154                 push     r12
0000000142cbdc6c  4155                 push     r13
0000000142cbdc6e  4156                 push     r14
0000000142cbdc70  4157                 push     r15
0000000142cbdc72  488da868faffff       lea      rbp, [rax - 0x598]
0000000142cbdc79  4881ec60060000       sub      rsp, 0x660
0000000142cbdc80  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cbdc84  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cbdc88  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000142cbdc8d  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000142cbdc92  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
0000000142cbdc9a  440f299868ffffff     movaps   xmmword ptr [rax - 0x98], xmm11
0000000142cbdca2  440f29a058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm12
0000000142cbdcaa  440f29a848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm13
0000000142cbdcb2  440f29b038ffffff     movaps   xmmword ptr [rax - 0xc8], xmm14
0000000142cbdcba  440f29b828ffffff     movaps   xmmword ptr [rax - 0xd8], xmm15
0000000142cbdcc2  488b057782e000       mov      rax, qword ptr [rip + 0xe08277]
0000000142cbdcc9  4833c4               xor      rax, rsp
0000000142cbdccc  488985b0040000       mov      qword ptr [rbp + 0x4b0], rax
0000000142cbdcd3  410f107020           movups   xmm6, xmmword ptr [r8 + 0x20]
0000000142cbdcd8  4c8d7144             lea      r14, [rcx + 0x44]
0000000142cbdcdc  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142cbdce1  41bc04000000         mov      r12d, 4
0000000142cbdce7  410f105050           movups   xmm2, xmmword ptr [r8 + 0x50]
0000000142cbdcec  0f28c6               movaps   xmm0, xmm6
0000000142cbdcef  410f105860           movups   xmm3, xmmword ptr [r8 + 0x60]
0000000142cbdcf4  450fb6f9             movzx    r15d, r9b
0000000142cbdcf8  410f106070           movups   xmm4, xmmword ptr [r8 + 0x70]
0000000142cbdcfd  488bda               mov      rbx, rdx
0000000142cbdd00  450f1028             movups   xmm13, xmmword ptr [r8]
0000000142cbdd04  4533ed               xor      r13d, r13d
0000000142cbdd07  450f107010           movups   xmm14, xmmword ptr [r8 + 0x10]
0000000142cbdd0c  450f107830           movups   xmm15, xmmword ptr [r8 + 0x30]
0000000142cbdd11  66440f6f25c6672c00   movdqa   xmm12, xmmword ptr [rip + 0x2c67c6]
0000000142cbdd1a  66440f6f1dcdcd2b00   movdqa   xmm11, xmmword ptr [rip + 0x2bcdcd]
0000000142cbdd23  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cbdd28  0f295580             movaps   xmmword ptr [rbp - 0x80], xmm2
0000000142cbdd2c  0f295d90             movaps   xmmword ptr [rbp - 0x70], xmm3
0000000142cbdd30  0f2965a0             movaps   xmmword ptr [rbp - 0x60], xmm4
0000000142cbdd34  4c89642430           mov      qword ptr [rsp + 0x30], r12
0000000142cbdd39  0f1f8000000000       nop      dword ptr [rax]
0000000142cbdd40  41f6c701             test     r15b, 1
0000000142cbdd44  0f84f4010000         je       0x142cbdf3e
0000000142cbdd4a  4c8d4c2450           lea      r9, [rsp + 0x50]
0000000142cbdd4f  440f296d00           movaps   xmmword ptr [rbp], xmm13
0000000142cbdd54  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cbdd59  440f297510           movaps   xmmword ptr [rbp + 0x10], xmm14
0000000142cbdd5e  488d542460           lea      rdx, [rsp + 0x60]
0000000142cbdd63  0f294520             movaps   xmmword ptr [rbp + 0x20], xmm0
0000000142cbdd67  488d4d00             lea      rcx, [rbp]
0000000142cbdd6b  440f297d30           movaps   xmmword ptr [rbp + 0x30], xmm15
0000000142cbdd70  0f294d40             movaps   xmmword ptr [rbp + 0x40], xmm1
0000000142cbdd74  0f295550             movaps   xmmword ptr [rbp + 0x50], xmm2
0000000142cbdd78  0f295d60             movaps   xmmword ptr [rbp + 0x60], xmm3
0000000142cbdd7c  0f296570             movaps   xmmword ptr [rbp + 0x70], xmm4
0000000142cbdd80  440f296c2440         movaps   xmmword ptr [rsp + 0x40], xmm13
0000000142cbdd86  440f29742450         movaps   xmmword ptr [rsp + 0x50], xmm14
0000000142cbdd8c  e8af770100           call     0x142cd5540
0000000142cbdd91  0f28642440           movaps   xmm4, xmmword ptr [rsp + 0x40]
0000000142cbdd96  450f28d3             movaps   xmm10, xmm11
0000000142cbdd9a  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000142cbdda0  0f28fc               movaps   xmm7, xmm4
0000000142cbdda3  0f284520             movaps   xmm0, xmmword ptr [rbp + 0x20]
0000000142cbdda7  440f5ccc             subps    xmm9, xmm4
0000000142cbddab  418b06               mov      eax, dword ptr [r14]
0000000142cbddae  440f28c4             movaps   xmm8, xmm4
0000000142cbddb2  410f59c1             mulps    xmm0, xmm9
0000000142cbddb6  450f54d1             andps    xmm10, xmm9
0000000142cbddba  440f58150eed9200     addps    xmm10, xmmword ptr [rip + 0x92ed0e]
0000000142cbddc2  0f58c4               addps    xmm0, xmm4
0000000142cbddc5  0f5df8               minps    xmm7, xmm0
0000000142cbddc8  440f5fc0             maxps    xmm8, xmm0
0000000142cbddcc  83f8ff               cmp      eax, -1
0000000142cbddcf  0f8455010000         je       0x142cbdf2a
0000000142cbddd5  0f282d14ed9200       movaps   xmm5, xmmword ptr [rip + 0x92ed14]
0000000142cbdddc  488d8da8000000       lea      rcx, [rbp + 0xa8]
0000000142cbdde3  48898da0000000       mov      qword ptr [rbp + 0xa0], rcx
0000000142cbddea  ba01000000           mov      edx, 1
0000000142cbddef  c785ac04000000010000 mov      dword ptr [rbp + 0x4ac], 0x100
0000000142cbddf9  41bcffffffff         mov      r12d, 0xffffffff
0000000142cbddff  8985a8000000         mov      dword ptr [rbp + 0xa8], eax
0000000142cbde05  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbde10  488b85a0000000       mov      rax, qword ptr [rbp + 0xa0]
0000000142cbde17  ffca                 dec      edx
0000000142cbde19  498b76ec             mov      rsi, qword ptr [r14 - 0x14]
0000000142cbde1d  410f28c8             movaps   xmm1, xmm8
0000000142cbde21  8995a8040000         mov      dword ptr [rbp + 0x4a8], edx
0000000142cbde27  4863ca               movsxd   rcx, edx
0000000142cbde2a  48633c88             movsxd   rdi, dword ptr [rax + rcx*4]
0000000142cbde2e  48c1e706             shl      rdi, 6
0000000142cbde32  0f105c3710           movups   xmm3, xmmword ptr [rdi + rsi + 0x10]
0000000142cbde37  0f585c2460           addps    xmm3, xmmword ptr [rsp + 0x60]
0000000142cbde3c  0f101437             movups   xmm2, xmmword ptr [rdi + rsi]
0000000142cbde40  0f5c542460           subps    xmm2, xmmword ptr [rsp + 0x60]
0000000142cbde45  0f28c3               movaps   xmm0, xmm3
0000000142cbde48  0f5cc7               subps    xmm0, xmm7
0000000142cbde4b  0f5cca               subps    xmm1, xmm2
0000000142cbde4e  0f56c8               orps     xmm1, xmm0
0000000142cbde51  0f50c1               movmskps eax, xmm1
0000000142cbde54  a807                 test     al, 7
0000000142cbde56  0f85a9000000         jne      0x142cbdf05
0000000142cbde5c  0f28cb               movaps   xmm1, xmm3
0000000142cbde5f  410f28c2             movaps   xmm0, xmm10
0000000142cbde63  0f5cca               subps    xmm1, xmm2
0000000142cbde66  410fc6c2c9           shufps   xmm0, xmm10, 0xc9
0000000142cbde6b  0f58da               addps    xmm3, xmm2
0000000142cbde6e  0f28d4               movaps   xmm2, xmm4
0000000142cbde71  410f59cc             mulps    xmm1, xmm12
0000000142cbde75  410f59dc             mulps    xmm3, xmm12
0000000142cbde79  0f59c1               mulps    xmm0, xmm1
0000000142cbde7c  0f5cd3               subps    xmm2, xmm3
0000000142cbde7f  0f28d9               movaps   xmm3, xmm1
0000000142cbde82  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cbde86  410f28c9             movaps   xmm1, xmm9
0000000142cbde8a  410fc6c9c9           shufps   xmm1, xmm9, 0xc9
0000000142cbde8f  410f59da             mulps    xmm3, xmm10
0000000142cbde93  0f59ca               mulps    xmm1, xmm2
0000000142cbde96  0f58d8               addps    xmm3, xmm0
0000000142cbde99  0f28c2               movaps   xmm0, xmm2
0000000142cbde9c  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142cbdea0  410f59c1             mulps    xmm0, xmm9
0000000142cbdea4  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cbdea8  0f5cc8               subps    xmm1, xmm0
0000000142cbdeab  0f28c5               movaps   xmm0, xmm5
0000000142cbdeae  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cbdeb2  410f54cb             andps    xmm1, xmm11
0000000142cbdeb6  0f5ccb               subps    xmm1, xmm3
0000000142cbdeb9  0fc2c101             cmpltps  xmm0, xmm1
0000000142cbdebd  0f50c0               movmskps eax, xmm0
0000000142cbdec0  a807                 test     al, 7
0000000142cbdec2  7541                 jne      0x142cbdf05
0000000142cbdec4  488d562c             lea      rdx, [rsi + 0x2c]
0000000142cbdec8  4803d7               add      rdx, rdi
0000000142cbdecb  443922               cmp      dword ptr [rdx], r12d
0000000142cbdece  0f84e2000000         je       0x142cbdfb6
0000000142cbded4  488d8da0000000       lea      rcx, [rbp + 0xa0]
0000000142cbdedb  e8806c06fe           call     0x140d24b60
0000000142cbdee0  488d5630             lea      rdx, [rsi + 0x30]
0000000142cbdee4  4803d7               add      rdx, rdi
0000000142cbdee7  488d8da0000000       lea      rcx, [rbp + 0xa0]
0000000142cbdeee  e86d6c06fe           call     0x140d24b60
0000000142cbdef3  0f28642440           movaps   xmm4, xmmword ptr [rsp + 0x40]
0000000142cbdef8  0f282df1eb9200       movaps   xmm5, xmmword ptr [rip + 0x92ebf1]
0000000142cbdeff  8b95a8040000         mov      edx, dword ptr [rbp + 0x4a8]
0000000142cbdf05  85d2                 test     edx, edx
0000000142cbdf07  0f8f03ffffff         jg       0x142cbde10
0000000142cbdf0d  488b8da0000000       mov      rcx, qword ptr [rbp + 0xa0]
0000000142cbdf14  488d85a8000000       lea      rax, [rbp + 0xa8]
0000000142cbdf1b  4c8b642430           mov      r12, qword ptr [rsp + 0x30]
0000000142cbdf20  483bc8               cmp      rcx, rax
0000000142cbdf23  7405                 je       0x142cbdf2a
0000000142cbdf25  e8d6fffeff           call     0x142cadf00
0000000142cbdf2a  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000142cbdf2f  0f28c6               movaps   xmm0, xmm6
0000000142cbdf32  0f285580             movaps   xmm2, xmmword ptr [rbp - 0x80]
0000000142cbdf36  0f285d90             movaps   xmm3, xmmword ptr [rbp - 0x70]
0000000142cbdf3a  0f2865a0             movaps   xmm4, xmmword ptr [rbp - 0x60]
0000000142cbdf3e  41d0ef               shr      r15b, 1
0000000142cbdf41  4983c628             add      r14, 0x28
0000000142cbdf45  4983ec01             sub      r12, 1
0000000142cbdf49  4c89642430           mov      qword ptr [rsp + 0x30], r12
0000000142cbdf4e  0f85ecfdffff         jne      0x142cbdd40
0000000142cbdf54  488b8db0040000       mov      rcx, qword ptr [rbp + 0x4b0]
0000000142cbdf5b  4833cc               xor      rcx, rsp
0000000142cbdf5e  e8dd5da0ff           call     0x1426c3d40
0000000142cbdf63  4c8d9c2460060000     lea      r11, [rsp + 0x660]
0000000142cbdf6b  498b5b58             mov      rbx, qword ptr [r11 + 0x58]
0000000142cbdf6f  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cbdf74  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cbdf79  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cbdf7e  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cbdf83  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cbdf88  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cbdf8d  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cbdf92  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cbdf97  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cbdf9f  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cbdfa7  498be3               mov      rsp, r11
0000000142cbdfaa  415f                 pop      r15
0000000142cbdfac  415e                 pop      r14
0000000142cbdfae  415d                 pop      r13
0000000142cbdfb0  415c                 pop      r12
0000000142cbdfb2  5f                   pop      rdi
0000000142cbdfb3  5e                   pop      rsi
0000000142cbdfb4  5d                   pop      rbp
0000000142cbdfb5  c3                   ret      
0000000142cbdfb6  4863443720           movsxd   rax, dword ptr [rdi + rsi + 0x20]
0000000142cbdfbb  488d4b08             lea      rcx, [rbx + 8]
0000000142cbdfbf  488d3c40             lea      rdi, [rax + rax*2]
0000000142cbdfc3  488b03               mov      rax, qword ptr [rbx]
0000000142cbdfc6  48c1e706             shl      rdi, 6
0000000142cbdfca  4803b8b8020000       add      rdi, qword ptr [rax + 0x2b8]
0000000142cbdfd1  488d9798000000       lea      rdx, [rdi + 0x98]
0000000142cbdfd8  e873d3ffff           call     0x142cbb350
0000000142cbdfdd  84c0                 test     al, al
0000000142cbdfdf  0f840effffff         je       0x142cbdef3
0000000142cbdfe5  0f2805146a2c00       movaps   xmm0, xmmword ptr [rip + 0x2c6a14]
0000000142cbdfec  488d9580000000       lea      rdx, [rbp + 0x80]
0000000142cbdff3  4c8b03               mov      r8, qword ptr [rbx]
0000000142cbdff6  488bcf               mov      rcx, rdi
0000000142cbdff9  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cbdffd  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cbe001  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cbe005  448965e0             mov      dword ptr [rbp - 0x20], r12d
0000000142cbe009  44896de4             mov      dword ptr [rbp - 0x1c], r13d
0000000142cbe00d  66448965e8           mov      word ptr [rbp - 0x18], r12w
0000000142cbe012  4c896dec             mov      qword ptr [rbp - 0x14], r13
0000000142cbe016  e865abffff           call     0x142cb8b80
0000000142cbe01b  488b13               mov      rdx, qword ptr [rbx]
0000000142cbe01e  488d4500             lea      rax, [rbp]
0000000142cbe022  4c8d4db0             lea      r9, [rbp - 0x50]
0000000142cbe026  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cbe02b  4c8d8580000000       lea      r8, [rbp + 0x80]
0000000142cbe032  488bcf               mov      rcx, rdi
0000000142cbe035  e826adffff           call     0x142cb8d60
0000000142cbe03a  84c0                 test     al, al
0000000142cbe03c  0f84b1feffff         je       0x142cbdef3
0000000142cbe042  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cbe046  0f2845d0             movaps   xmm0, xmmword ptr [rbp - 0x30]
0000000142cbe04a  c6431801             mov      byte ptr [rbx + 0x18], 1
0000000142cbe04e  f30f114020           movss    dword ptr [rax + 0x20], xmm0
0000000142cbe053  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe057  8b45e0               mov      eax, dword ptr [rbp - 0x20]
0000000142cbe05a  894124               mov      dword ptr [rcx + 0x24], eax
0000000142cbe05d  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cbe061  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cbe065  0f114010             movups   xmmword ptr [rax + 0x10], xmm0
0000000142cbe069  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cbe06d  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000142cbe071  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cbe074  488b03               mov      rax, qword ptr [rbx]
0000000142cbe077  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe07b  0fb78094010000       movzx    eax, word ptr [rax + 0x194]
0000000142cbe082  66894136             mov      word ptr [rcx + 0x36], ax
0000000142cbe086  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe08a  8b87a0000000         mov      eax, dword ptr [rdi + 0xa0]
0000000142cbe090  894130               mov      dword ptr [rcx + 0x30], eax
0000000142cbe093  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe097  0fb787a8000000       movzx    eax, word ptr [rdi + 0xa8]
0000000142cbe09e  66894134             mov      word ptr [rcx + 0x34], ax
0000000142cbe0a2  0fb787ae000000       movzx    eax, word ptr [rdi + 0xae]
0000000142cbe0a9  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe0ad  6689412c             mov      word ptr [rcx + 0x2c], ax
0000000142cbe0b1  0fb64720             movzx    eax, byte ptr [rdi + 0x20]
0000000142cbe0b5  3c03                 cmp      al, 3
0000000142cbe0b7  741c                 je       0x142cbe0d5
0000000142cbe0b9  3c04                 cmp      al, 4
0000000142cbe0bb  7418                 je       0x142cbe0d5
0000000142cbe0bd  0fb787aa000000       movzx    eax, word ptr [rdi + 0xaa]
0000000142cbe0c4  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe0c8  66894128             mov      word ptr [rcx + 0x28], ax
0000000142cbe0cc  0fb787ac000000       movzx    eax, word ptr [rdi + 0xac]
0000000142cbe0d3  eb10                 jmp      0x142cbe0e5
0000000142cbe0d5  0fb745e4             movzx    eax, word ptr [rbp - 0x1c]
0000000142cbe0d9  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe0dd  66894128             mov      word ptr [rcx + 0x28], ax
0000000142cbe0e1  0fb745e6             movzx    eax, word ptr [rbp - 0x1a]
0000000142cbe0e5  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000142cbe0e9  6689412a             mov      word ptr [rcx + 0x2a], ax
0000000142cbe0ed  0f284dd0             movaps   xmm1, xmmword ptr [rbp - 0x30]
0000000142cbe0f1  0f28c1               movaps   xmm0, xmm1
0000000142cbe0f4  0fc2452001           cmpltps  xmm0, xmmword ptr [rbp + 0x20]
0000000142cbe0f9  0f50c0               movmskps eax, xmm0
0000000142cbe0fc  0f5df1               minps    xmm6, xmm1
0000000142cbe0ff  83f80f               cmp      eax, 0xf
0000000142cbe102  0f85ebfdffff         jne      0x142cbdef3
0000000142cbe108  0f28642440           movaps   xmm4, xmmword ptr [rsp + 0x40]
0000000142cbe10d  0f294d20             movaps   xmmword ptr [rbp + 0x20], xmm1
0000000142cbe111  0f28fc               movaps   xmm7, xmm4
0000000142cbe114  410f59c9             mulps    xmm1, xmm9
0000000142cbe118  440f28c4             movaps   xmm8, xmm4
0000000142cbe11c  0f58cc               addps    xmm1, xmm4
0000000142cbe11f  0f5df9               minps    xmm7, xmm1
0000000142cbe122  440f5fc1             maxps    xmm8, xmm1
0000000142cbe126  e9cdfdffff           jmp      0x142cbdef8
