; 0x142cbd880..0x142cbdc5d linear .pdata disassembly
0000000142cbd880  488bc4               mov      rax, rsp
0000000142cbd883  48895820             mov      qword ptr [rax + 0x20], rbx
0000000142cbd887  55                   push     rbp
0000000142cbd888  56                   push     rsi
0000000142cbd889  57                   push     rdi
0000000142cbd88a  4154                 push     r12
0000000142cbd88c  4155                 push     r13
0000000142cbd88e  4156                 push     r14
0000000142cbd890  4157                 push     r15
0000000142cbd892  488da878faffff       lea      rbp, [rax - 0x588]
0000000142cbd899  4881ec50060000       sub      rsp, 0x650
0000000142cbd8a0  0f2970b8             movaps   xmmword ptr [rax - 0x48], xmm6
0000000142cbd8a4  0f2978a8             movaps   xmmword ptr [rax - 0x58], xmm7
0000000142cbd8a8  440f294098           movaps   xmmword ptr [rax - 0x68], xmm8
0000000142cbd8ad  440f294888           movaps   xmmword ptr [rax - 0x78], xmm9
0000000142cbd8b2  440f299078ffffff     movaps   xmmword ptr [rax - 0x88], xmm10
0000000142cbd8ba  440f299868ffffff     movaps   xmmword ptr [rax - 0x98], xmm11
0000000142cbd8c2  440f29a058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm12
0000000142cbd8ca  440f29a848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm13
0000000142cbd8d2  440f29b038ffffff     movaps   xmmword ptr [rax - 0xc8], xmm14
0000000142cbd8da  440f29b828ffffff     movaps   xmmword ptr [rax - 0xd8], xmm15
0000000142cbd8e2  488b055786e000       mov      rax, qword ptr [rip + 0xe08657]
0000000142cbd8e9  4833c4               xor      rax, rsp
0000000142cbd8ec  488985a0040000       mov      qword ptr [rbp + 0x4a0], rax
0000000142cbd8f3  450f106020           movups   xmm12, xmmword ptr [r8 + 0x20]
0000000142cbd8f8  4c8d7144             lea      r14, [rcx + 0x44]
0000000142cbd8fc  410f104840           movups   xmm1, xmmword ptr [r8 + 0x40]
0000000142cbd901  410f28c4             movaps   xmm0, xmm12
0000000142cbd905  410f105050           movups   xmm2, xmmword ptr [r8 + 0x50]
0000000142cbd90a  450fb6f9             movzx    r15d, r9b
0000000142cbd90e  410f105860           movups   xmm3, xmmword ptr [r8 + 0x60]
0000000142cbd913  488bf2               mov      rsi, rdx
0000000142cbd916  410f106070           movups   xmm4, xmmword ptr [r8 + 0x70]
0000000142cbd91b  41bc04000000         mov      r12d, 4
0000000142cbd921  450f1028             movups   xmm13, xmmword ptr [r8]
0000000142cbd925  4533ed               xor      r13d, r13d
0000000142cbd928  450f107010           movups   xmm14, xmmword ptr [r8 + 0x10]
0000000142cbd92d  450f107830           movups   xmm15, xmmword ptr [r8 + 0x30]
0000000142cbd932  66440f6f1da56b2c00   movdqa   xmm11, xmmword ptr [rip + 0x2c6ba5]
0000000142cbd93b  66440f6f15acd12b00   movdqa   xmm10, xmmword ptr [rip + 0x2bd1ac]
0000000142cbd944  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cbd949  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000142cbd94e  0f295d80             movaps   xmmword ptr [rbp - 0x80], xmm3
0000000142cbd952  0f296590             movaps   xmmword ptr [rbp - 0x70], xmm4
0000000142cbd956  41f6c701             test     r15b, 1
0000000142cbd95a  0f846a020000         je       0x142cbdbca
0000000142cbd960  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000142cbd965  440f296df0           movaps   xmmword ptr [rbp - 0x10], xmm13
0000000142cbd96a  4c8d442430           lea      r8, [rsp + 0x30]
0000000142cbd96f  440f297500           movaps   xmmword ptr [rbp], xmm14
0000000142cbd974  488d542450           lea      rdx, [rsp + 0x50]
0000000142cbd979  0f294510             movaps   xmmword ptr [rbp + 0x10], xmm0
0000000142cbd97d  488d4df0             lea      rcx, [rbp - 0x10]
0000000142cbd981  440f297d20           movaps   xmmword ptr [rbp + 0x20], xmm15
0000000142cbd986  0f294d30             movaps   xmmword ptr [rbp + 0x30], xmm1
0000000142cbd98a  0f295540             movaps   xmmword ptr [rbp + 0x40], xmm2
0000000142cbd98e  0f295d50             movaps   xmmword ptr [rbp + 0x50], xmm3
0000000142cbd992  0f296560             movaps   xmmword ptr [rbp + 0x60], xmm4
0000000142cbd996  440f296c2430         movaps   xmmword ptr [rsp + 0x30], xmm13
0000000142cbd99c  440f29742440         movaps   xmmword ptr [rsp + 0x40], xmm14
0000000142cbd9a2  e8997b0100           call     0x142cd5540
0000000142cbd9a7  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cbd9ac  450f28ca             movaps   xmm9, xmm10
0000000142cbd9b0  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
0000000142cbd9b6  0f28f4               movaps   xmm6, xmm4
0000000142cbd9b9  0f284510             movaps   xmm0, xmmword ptr [rbp + 0x10]
0000000142cbd9bd  440f5cc4             subps    xmm8, xmm4
0000000142cbd9c1  418b06               mov      eax, dword ptr [r14]
0000000142cbd9c4  0f28fc               movaps   xmm7, xmm4
0000000142cbd9c7  410f59c0             mulps    xmm0, xmm8
0000000142cbd9cb  450f54c8             andps    xmm9, xmm8
0000000142cbd9cf  440f580df9f09200     addps    xmm9, xmmword ptr [rip + 0x92f0f9]
0000000142cbd9d7  0f58c4               addps    xmm0, xmm4
0000000142cbd9da  0f5df0               minps    xmm6, xmm0
0000000142cbd9dd  0f5ff8               maxps    xmm7, xmm0
0000000142cbd9e0  83f8ff               cmp      eax, -1
0000000142cbd9e3  0f84cb010000         je       0x142cbdbb4
0000000142cbd9e9  0f282d00f19200       movaps   xmm5, xmmword ptr [rip + 0x92f100]
0000000142cbd9f0  488d9598000000       lea      rdx, [rbp + 0x98]
0000000142cbd9f7  48899590000000       mov      qword ptr [rbp + 0x90], rdx
0000000142cbd9fe  b901000000           mov      ecx, 1
0000000142cbda03  c7859c04000000010000 mov      dword ptr [rbp + 0x49c], 0x100
0000000142cbda0d  898598000000         mov      dword ptr [rbp + 0x98], eax
0000000142cbda13  0f1f4000             nop      dword ptr [rax]
0000000142cbda17  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cbda20  498b7eec             mov      rdi, qword ptr [r14 - 0x14]
0000000142cbda24  ffc9                 dec      ecx
0000000142cbda26  898d98040000         mov      dword ptr [rbp + 0x498], ecx
0000000142cbda2c  0f28c7               movaps   xmm0, xmm7
0000000142cbda2f  4863c1               movsxd   rax, ecx
0000000142cbda32  48631c82             movsxd   rbx, dword ptr [rdx + rax*4]
0000000142cbda36  48c1e306             shl      rbx, 6
0000000142cbda3a  0f105c3b10           movups   xmm3, xmmword ptr [rbx + rdi + 0x10]
0000000142cbda3f  0f585c2450           addps    xmm3, xmmword ptr [rsp + 0x50]
0000000142cbda44  0f10143b             movups   xmm2, xmmword ptr [rbx + rdi]
0000000142cbda48  0f5c542450           subps    xmm2, xmmword ptr [rsp + 0x50]
0000000142cbda4d  0f28cb               movaps   xmm1, xmm3
0000000142cbda50  0f5cce               subps    xmm1, xmm6
0000000142cbda53  0f5cc2               subps    xmm0, xmm2
0000000142cbda56  0f56c8               orps     xmm1, xmm0
0000000142cbda59  0f50c1               movmskps eax, xmm1
0000000142cbda5c  a807                 test     al, 7
0000000142cbda5e  0f8534010000         jne      0x142cbdb98
0000000142cbda64  0f28c3               movaps   xmm0, xmm3
0000000142cbda67  410f28c8             movaps   xmm1, xmm8
0000000142cbda6b  0f58da               addps    xmm3, xmm2
0000000142cbda6e  410fc6c8c9           shufps   xmm1, xmm8, 0xc9
0000000142cbda73  0f5cc2               subps    xmm0, xmm2
0000000142cbda76  0f28d4               movaps   xmm2, xmm4
0000000142cbda79  410f59db             mulps    xmm3, xmm11
0000000142cbda7d  410f59c3             mulps    xmm0, xmm11
0000000142cbda81  0f5cd3               subps    xmm2, xmm3
0000000142cbda84  410f28d9             movaps   xmm3, xmm9
0000000142cbda88  410fc6d9c9           shufps   xmm3, xmm9, 0xc9
0000000142cbda8d  0f59d8               mulps    xmm3, xmm0
0000000142cbda90  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cbda94  0f59ca               mulps    xmm1, xmm2
0000000142cbda97  410f59c1             mulps    xmm0, xmm9
0000000142cbda9b  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cbda9f  410f59d0             mulps    xmm2, xmm8
0000000142cbdaa3  0f58d8               addps    xmm3, xmm0
0000000142cbdaa6  0f28c5               movaps   xmm0, xmm5
0000000142cbdaa9  0f5cca               subps    xmm1, xmm2
0000000142cbdaac  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cbdab0  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cbdab4  410f54ca             andps    xmm1, xmm10
0000000142cbdab8  0f5ccb               subps    xmm1, xmm3
0000000142cbdabb  0fc2c101             cmpltps  xmm0, xmm1
0000000142cbdabf  0f50c0               movmskps eax, xmm0
0000000142cbdac2  a807                 test     al, 7
0000000142cbdac4  0f85ce000000         jne      0x142cbdb98
0000000142cbdaca  488d572c             lea      rdx, [rdi + 0x2c]
0000000142cbdace  4803d3               add      rdx, rbx
0000000142cbdad1  833aff               cmp      dword ptr [rdx], -1
0000000142cbdad4  7424                 je       0x142cbdafa
0000000142cbdad6  488d8d90000000       lea      rcx, [rbp + 0x90]
0000000142cbdadd  e87e7006fe           call     0x140d24b60
0000000142cbdae2  488d5730             lea      rdx, [rdi + 0x30]
0000000142cbdae6  4803d3               add      rdx, rbx
0000000142cbdae9  488d8d90000000       lea      rcx, [rbp + 0x90]
0000000142cbdaf0  e86b7006fe           call     0x140d24b60
0000000142cbdaf5  e985000000           jmp      0x142cbdb7f
0000000142cbdafa  4863443b20           movsxd   rax, dword ptr [rbx + rdi + 0x20]
0000000142cbdaff  488d4e08             lea      rcx, [rsi + 8]
0000000142cbdb03  488d1c40             lea      rbx, [rax + rax*2]
0000000142cbdb07  488b06               mov      rax, qword ptr [rsi]
0000000142cbdb0a  48c1e306             shl      rbx, 6
0000000142cbdb0e  480398b8020000       add      rbx, qword ptr [rax + 0x2b8]
0000000142cbdb15  488d9398000000       lea      rdx, [rbx + 0x98]
0000000142cbdb1c  e82fd8ffff           call     0x142cbb350
0000000142cbdb21  84c0                 test     al, al
0000000142cbdb23  745a                 je       0x142cbdb7f
0000000142cbdb25  0f2805d46e2c00       movaps   xmm0, xmmword ptr [rip + 0x2c6ed4]
0000000142cbdb2c  488d5570             lea      rdx, [rbp + 0x70]
0000000142cbdb30  4c8b06               mov      r8, qword ptr [rsi]
0000000142cbdb33  bfffffffff           mov      edi, 0xffffffff
0000000142cbdb38  488bcb               mov      rcx, rbx
0000000142cbdb3b  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cbdb3f  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cbdb43  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cbdb47  897dd0               mov      dword ptr [rbp - 0x30], edi
0000000142cbdb4a  66897dd8             mov      word ptr [rbp - 0x28], di
0000000142cbdb4e  44896dd4             mov      dword ptr [rbp - 0x2c], r13d
0000000142cbdb52  4c896ddc             mov      qword ptr [rbp - 0x24], r13
0000000142cbdb56  e825b0ffff           call     0x142cb8b80
0000000142cbdb5b  488b16               mov      rdx, qword ptr [rsi]
0000000142cbdb5e  488d45f0             lea      rax, [rbp - 0x10]
0000000142cbdb62  4c8d4da0             lea      r9, [rbp - 0x60]
0000000142cbdb66  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cbdb6b  4c8d4570             lea      r8, [rbp + 0x70]
0000000142cbdb6f  488bcb               mov      rcx, rbx
0000000142cbdb72  e8e9b1ffff           call     0x142cb8d60
0000000142cbdb77  84c0                 test     al, al
0000000142cbdb79  0f85be000000         jne      0x142cbdc3d
0000000142cbdb7f  488b9590000000       mov      rdx, qword ptr [rbp + 0x90]
0000000142cbdb86  8b8d98040000         mov      ecx, dword ptr [rbp + 0x498]
0000000142cbdb8c  0f282d5def9200       movaps   xmm5, xmmword ptr [rip + 0x92ef5d]
0000000142cbdb93  0f28642430           movaps   xmm4, xmmword ptr [rsp + 0x30]
0000000142cbdb98  85c9                 test     ecx, ecx
0000000142cbdb9a  0f8f80feffff         jg       0x142cbda20
0000000142cbdba0  488d8598000000       lea      rax, [rbp + 0x98]
0000000142cbdba7  483bd0               cmp      rdx, rax
0000000142cbdbaa  7408                 je       0x142cbdbb4
0000000142cbdbac  488bca               mov      rcx, rdx
0000000142cbdbaf  e84c03ffff           call     0x142cadf00
0000000142cbdbb4  0f284c2460           movaps   xmm1, xmmword ptr [rsp + 0x60]
0000000142cbdbb9  410f28c4             movaps   xmm0, xmm12
0000000142cbdbbd  0f28542470           movaps   xmm2, xmmword ptr [rsp + 0x70]
0000000142cbdbc2  0f285d80             movaps   xmm3, xmmword ptr [rbp - 0x80]
0000000142cbdbc6  0f286590             movaps   xmm4, xmmword ptr [rbp - 0x70]
0000000142cbdbca  41d0ef               shr      r15b, 1
0000000142cbdbcd  4983c628             add      r14, 0x28
0000000142cbdbd1  4983ec01             sub      r12, 1
0000000142cbdbd5  0f857bfdffff         jne      0x142cbd956
0000000142cbdbdb  488b8da0040000       mov      rcx, qword ptr [rbp + 0x4a0]
0000000142cbdbe2  4833cc               xor      rcx, rsp
0000000142cbdbe5  e85661a0ff           call     0x1426c3d40
0000000142cbdbea  4c8d9c2450060000     lea      r11, [rsp + 0x650]
0000000142cbdbf2  498b5b58             mov      rbx, qword ptr [r11 + 0x58]
0000000142cbdbf6  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cbdbfb  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cbdc00  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142cbdc05  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142cbdc0a  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142cbdc0f  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142cbdc14  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142cbdc19  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142cbdc1e  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142cbdc26  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142cbdc2e  498be3               mov      rsp, r11
0000000142cbdc31  415f                 pop      r15
0000000142cbdc33  415e                 pop      r14
0000000142cbdc35  415d                 pop      r13
0000000142cbdc37  415c                 pop      r12
0000000142cbdc39  5f                   pop      rdi
0000000142cbdc3a  5e                   pop      rsi
0000000142cbdc3b  5d                   pop      rbp
0000000142cbdc3c  c3                   ret      
0000000142cbdc3d  488b8d90000000       mov      rcx, qword ptr [rbp + 0x90]
0000000142cbdc44  488d8598000000       lea      rax, [rbp + 0x98]
0000000142cbdc4b  c6461001             mov      byte ptr [rsi + 0x10], 1
0000000142cbdc4f  483bc8               cmp      rcx, rax
0000000142cbdc52  0f845cffffff         je       0x142cbdbb4
0000000142cbdc58  e952ffffff           jmp      0x142cbdbaf
