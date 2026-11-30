; 0x142cff840..0x142cffc11 linear .pdata disassembly
0000000142cff840  4056                 push     rsi
0000000142cff842  57                   push     rdi
0000000142cff843  4155                 push     r13
0000000142cff845  4883ec40             sub      rsp, 0x40
0000000142cff849  498bf0               mov      rsi, r8
0000000142cff84c  4c8bea               mov      r13, rdx
0000000142cff84f  488bf9               mov      rdi, rcx
0000000142cff852  e859050000           call     0x142cffdb0
0000000142cff857  4d8b4d48             mov      r9, qword ptr [r13 + 0x48]
0000000142cff85b  4d85c9               test     r9, r9
0000000142cff85e  744d                 je       0x142cff8ad
0000000142cff860  0f281d69db8e00       movaps   xmm3, xmmword ptr [rip + 0x8edb69]
0000000142cff867  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cff870  410f105140           movups   xmm2, xmmword ptr [r9 + 0x40]
0000000142cff875  410f595130           mulps    xmm2, xmmword ptr [r9 + 0x30]
0000000142cff87a  0f28ca               movaps   xmm1, xmm2
0000000142cff87d  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cff881  f30f58d1             addss    xmm2, xmm1
0000000142cff885  0f28c1               movaps   xmm0, xmm1
0000000142cff888  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cff88c  f30f58d0             addss    xmm2, xmm0
0000000142cff890  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cff894  0fc2d301             cmpltps  xmm2, xmm3
0000000142cff898  0f50c2               movmskps eax, xmm2
0000000142cff89b  83f80f               cmp      eax, 0xf
0000000142cff89e  0f8462030000         je       0x142cffc06
0000000142cff8a4  4d8b4920             mov      r9, qword ptr [r9 + 0x20]
0000000142cff8a8  4d85c9               test     r9, r9
0000000142cff8ab  75c3                 jne      0x142cff870
0000000142cff8ad  418b4510             mov      eax, dword ptr [r13 + 0x10]
0000000142cff8b1  894724               mov      dword ptr [rdi + 0x24], eax
0000000142cff8b4  418b5524             mov      edx, dword ptr [r13 + 0x24]
0000000142cff8b8  895710               mov      dword ptr [rdi + 0x10], edx
0000000142cff8bb  418b4d3c             mov      ecx, dword ptr [r13 + 0x3c]
0000000142cff8bf  894f3c               mov      dword ptr [rdi + 0x3c], ecx
0000000142cff8c2  83f804               cmp      eax, 4
0000000142cff8c5  0f8c3b030000         jl       0x142cffc06
0000000142cff8cb  83fa04               cmp      edx, 4
0000000142cff8ce  0f8c32030000         jl       0x142cffc06
0000000142cff8d4  894720               mov      dword ptr [rdi + 0x20], eax
0000000142cff8d7  4c8d0522b12700       lea      r8, [rip + 0x27b122]
0000000142cff8de  8d0441               lea      eax, [rcx + rax*2]
0000000142cff8e1  48895c2460           mov      qword ptr [rsp + 0x60], rbx
0000000142cff8e6  6bd838               imul     ebx, eax, 0x38
0000000142cff8e9  4533c9               xor      r9d, r9d
0000000142cff8ec  8d0492               lea      eax, [rdx + rdx*4]
0000000142cff8ef  894f38               mov      dword ptr [rdi + 0x38], ecx
0000000142cff8f2  c1e004               shl      eax, 4
0000000142cff8f5  ba10000000           mov      edx, 0x10
0000000142cff8fa  4c89642470           mov      qword ptr [rsp + 0x70], r12
0000000142cff8ff  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cff904  03d8                 add      ebx, eax
0000000142cff906  8bcb                 mov      ecx, ebx
0000000142cff908  e8d3e5faff           call     0x142cadee0
0000000142cff90d  4c63c3               movsxd   r8, ebx
0000000142cff910  33d2                 xor      edx, edx
0000000142cff912  488bc8               mov      rcx, rax
0000000142cff915  488907               mov      qword ptr [rdi], rax
0000000142cff918  e833f01f00           call     0x142efe950
0000000142cff91d  488b17               mov      rdx, qword ptr [rdi]
0000000142cff920  4533e4               xor      r12d, r12d
0000000142cff923  4c634f10             movsxd   r9, dword ptr [rdi + 0x10]
0000000142cff927  48634720             movsxd   rax, dword ptr [rdi + 0x20]
0000000142cff92b  486bc870             imul     rcx, rax, 0x70
0000000142cff92f  4f8d0489             lea      r8, [r9 + r9*4]
0000000142cff933  48895708             mov      qword ptr [rdi + 8], rdx
0000000142cff937  49c1e004             shl      r8, 4
0000000142cff93b  4c03c2               add      r8, rdx
0000000142cff93e  4903c8               add      rcx, r8
0000000142cff941  4c894718             mov      qword ptr [rdi + 0x18], r8
0000000142cff945  48894f30             mov      qword ptr [rdi + 0x30], rcx
0000000142cff949  418bcc               mov      ecx, r12d
0000000142cff94c  498b5548             mov      rdx, qword ptr [r13 + 0x48]
0000000142cff950  4585c9               test     r9d, r9d
0000000142cff953  7e6d                 jle      0x142cff9c2
0000000142cff955  0f1026               movups   xmm4, xmmword ptr [rsi]
0000000142cff958  458bc4               mov      r8d, r12d
0000000142cff95b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cff960  0f105a30             movups   xmm3, xmmword ptr [rdx + 0x30]
0000000142cff964  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142cff968  0f28d3               movaps   xmm2, xmm3
0000000142cff96b  0f595240             mulps    xmm2, xmmword ptr [rdx + 0x40]
0000000142cff96f  42894c0028           mov      dword ptr [rax + r8 + 0x28], ecx
0000000142cff974  42894c0040           mov      dword ptr [rax + r8 + 0x40], ecx
0000000142cff979  ffc1                 inc      ecx
0000000142cff97b  0f28ca               movaps   xmm1, xmm2
0000000142cff97e  4688640048           mov      byte ptr [rax + r8 + 0x48], r12b
0000000142cff983  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cff987  f30f58d1             addss    xmm2, xmm1
0000000142cff98b  4e89640018           mov      qword ptr [rax + r8 + 0x18], r12
0000000142cff990  0f28c1               movaps   xmm0, xmm1
0000000142cff993  4e89640008           mov      qword ptr [rax + r8 + 8], r12
0000000142cff998  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cff99c  4e89640010           mov      qword ptr [rax + r8 + 0x10], r12
0000000142cff9a1  f30f58d0             addss    xmm2, xmm0
0000000142cff9a5  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cff9a9  0f5eda               divps    xmm3, xmm2
0000000142cff9ac  0f58dc               addps    xmm3, xmm4
0000000142cff9af  420f115c0030         movups   xmmword ptr [rax + r8 + 0x30], xmm3
0000000142cff9b5  4983c050             add      r8, 0x50
0000000142cff9b9  488b5220             mov      rdx, qword ptr [rdx + 0x20]
0000000142cff9bd  3b4f10               cmp      ecx, dword ptr [rdi + 0x10]
0000000142cff9c0  7c9e                 jl       0x142cff960
0000000142cff9c2  8b4f24               mov      ecx, dword ptr [rdi + 0x24]
0000000142cff9c5  418bdc               mov      ebx, r12d
0000000142cff9c8  418bf4               mov      esi, r12d
0000000142cff9cb  85c9                 test     ecx, ecx
0000000142cff9cd  0f8e98010000         jle      0x142cffb6b
0000000142cff9d3  48896c2468           mov      qword ptr [rsp + 0x68], rbp
0000000142cff9d8  498bec               mov      rbp, r12
0000000142cff9db  4c89742438           mov      qword ptr [rsp + 0x38], r14
0000000142cff9e0  4d8bf4               mov      r14, r12
0000000142cff9e3  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142cff9e8  4d8bfc               mov      r15, r12
0000000142cff9eb  0f1f440000           nop      dword ptr [rax + rax]
0000000142cff9f0  4c8b4718             mov      r8, qword ptr [rdi + 0x18]
0000000142cff9f4  4d03c7               add      r8, r15
0000000142cff9f7  4863c3               movsxd   rax, ebx
0000000142cff9fa  486bc838             imul     rcx, rax, 0x38
0000000142cff9fe  418930               mov      dword ptr [r8], esi
0000000142cffa01  498d4090             lea      rax, [r8 - 0x70]
0000000142cffa05  48034f30             add      rcx, qword ptr [rdi + 0x30]
0000000142cffa09  49894808             mov      qword ptr [r8 + 8], rcx
0000000142cffa0d  85f6                 test     esi, esi
0000000142cffa0f  4d896010             mov      qword ptr [r8 + 0x10], r12
0000000142cffa13  498bcc               mov      rcx, r12
0000000142cffa16  480f45c8             cmovne   rcx, rax
0000000142cffa1a  498d4070             lea      rax, [r8 + 0x70]
0000000142cffa1e  49894818             mov      qword ptr [r8 + 0x18], rcx
0000000142cffa22  498bcc               mov      rcx, r12
0000000142cffa25  8b5724               mov      edx, dword ptr [rdi + 0x24]
0000000142cffa28  ffca                 dec      edx
0000000142cffa2a  3bf2                 cmp      esi, edx
0000000142cffa2c  480f45c8             cmovne   rcx, rax
0000000142cffa30  49894820             mov      qword ptr [r8 + 0x20], rcx
0000000142cffa34  0f2805c54f2800       movaps   xmm0, xmmword ptr [rip + 0x284fc5]
0000000142cffa3b  410f114030           movups   xmmword ptr [r8 + 0x30], xmm0
0000000142cffa40  0f280db94f2800       movaps   xmm1, xmmword ptr [rip + 0x284fb9]
0000000142cffa47  410f114840           movups   xmmword ptr [r8 + 0x40], xmm1
0000000142cffa4c  0f2805ad4f2800       movaps   xmm0, xmmword ptr [rip + 0x284fad]
0000000142cffa53  410f114050           movups   xmmword ptr [r8 + 0x50], xmm0
0000000142cffa58  4d896060             mov      qword ptr [r8 + 0x60], r12
0000000142cffa5c  498b4508             mov      rax, qword ptr [r13 + 8]
0000000142cffa60  4c6bd538             imul     r10, rbp, 0x38
0000000142cffa64  4e8b5c3020           mov      r11, qword ptr [rax + r14 + 0x20]
0000000142cffa69  4d8bcb               mov      r9, r11
0000000142cffa6c  0f1f4000             nop      dword ptr [rax]
0000000142cffa70  488b5730             mov      rdx, qword ptr [rdi + 0x30]
0000000142cffa74  48ffc5               inc      rbp
0000000142cffa77  4903d2               add      rdx, r10
0000000142cffa7a  4983c238             add      r10, 0x38
0000000142cffa7e  4c894210             mov      qword ptr [rdx + 0x10], r8
0000000142cffa82  498b4128             mov      rax, qword ptr [r9 + 0x28]
0000000142cffa86  488b4810             mov      rcx, qword ptr [rax + 0x10]
0000000142cffa8a  486301               movsxd   rax, dword ptr [rcx]
0000000142cffa8d  488d0c80             lea      rcx, [rax + rax*4]
0000000142cffa91  48c1e104             shl      rcx, 4
0000000142cffa95  48034f08             add      rcx, qword ptr [rdi + 8]
0000000142cffa99  48894a08             mov      qword ptr [rdx + 8], rcx
0000000142cffa9d  891a                 mov      dword ptr [rdx], ebx
0000000142cffa9f  ffc3                 inc      ebx
0000000142cffaa1  4c896220             mov      qword ptr [rdx + 0x20], r12
0000000142cffaa5  4c896218             mov      qword ptr [rdx + 0x18], r12
0000000142cffaa9  4c896228             mov      qword ptr [rdx + 0x28], r12
0000000142cffaad  498b4128             mov      rax, qword ptr [r9 + 0x28]
0000000142cffab1  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142cffab5  48634128             movsxd   rax, dword ptr [rcx + 0x28]
0000000142cffab9  486bc870             imul     rcx, rax, 0x70
0000000142cffabd  48034f18             add      rcx, qword ptr [rdi + 0x18]
0000000142cffac1  48894a30             mov      qword ptr [rdx + 0x30], rcx
0000000142cffac5  498b4118             mov      rax, qword ptr [r9 + 0x18]
0000000142cffac9  418b5060             mov      edx, dword ptr [r8 + 0x60]
0000000142cffacd  ffc2                 inc      edx
0000000142cffacf  4c8b4828             mov      r9, qword ptr [rax + 0x28]
0000000142cffad3  41895060             mov      dword ptr [r8 + 0x60], edx
0000000142cffad7  4d3bcb               cmp      r9, r11
0000000142cffada  7594                 jne      0x142cffa70
0000000142cffadc  458bcc               mov      r9d, r12d
0000000142cffadf  4d8bd4               mov      r10, r12
0000000142cffae2  85d2                 test     edx, edx
0000000142cffae4  7e59                 jle      0x142cffb3f
0000000142cffae6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cffaf0  4d8b5808             mov      r11, qword ptr [r8 + 8]
0000000142cffaf4  496bca38             imul     rcx, r10, 0x38
0000000142cffaf8  4903cb               add      rcx, r11
0000000142cffafb  4d85d2               test     r10, r10
0000000142cffafe  750c                 jne      0x142cffb0c
0000000142cffb00  4863c2               movsxd   rax, edx
0000000142cffb03  486bc038             imul     rax, rax, 0x38
0000000142cffb07  4903c3               add      rax, r11
0000000142cffb0a  eb03                 jmp      0x142cffb0f
0000000142cffb0c  488bc1               mov      rax, rcx
0000000142cffb0f  4883c0c8             add      rax, -0x38
0000000142cffb13  48894118             mov      qword ptr [rcx + 0x18], rax
0000000142cffb17  418b4060             mov      eax, dword ptr [r8 + 0x60]
0000000142cffb1b  ffc8                 dec      eax
0000000142cffb1d  443bc8               cmp      r9d, eax
0000000142cffb20  7506                 jne      0x142cffb28
0000000142cffb22  498b4008             mov      rax, qword ptr [r8 + 8]
0000000142cffb26  eb04                 jmp      0x142cffb2c
0000000142cffb28  488d4138             lea      rax, [rcx + 0x38]
0000000142cffb2c  48894120             mov      qword ptr [rcx + 0x20], rax
0000000142cffb30  41ffc1               inc      r9d
0000000142cffb33  418b5060             mov      edx, dword ptr [r8 + 0x60]
0000000142cffb37  49ffc2               inc      r10
0000000142cffb3a  443bca               cmp      r9d, edx
0000000142cffb3d  7cb1                 jl       0x142cffaf0
0000000142cffb3f  498bc8               mov      rcx, r8
0000000142cffb42  e839060000           call     0x142d00180
0000000142cffb47  8b4f24               mov      ecx, dword ptr [rdi + 0x24]
0000000142cffb4a  ffc6                 inc      esi
0000000142cffb4c  4983c770             add      r15, 0x70
0000000142cffb50  4983c650             add      r14, 0x50
0000000142cffb54  3bf1                 cmp      esi, ecx
0000000142cffb56  0f8c94feffff         jl       0x142cff9f0
0000000142cffb5c  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142cffb61  4c8b742438           mov      r14, qword ptr [rsp + 0x38]
0000000142cffb66  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000142cffb6b  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cffb6f  418bdc               mov      ebx, r12d
0000000142cffb72  48894748             mov      qword ptr [rdi + 0x48], rax
0000000142cffb76  85c9                 test     ecx, ecx
0000000142cffb78  7e6f                 jle      0x142cffbe9
0000000142cffb7a  498bf4               mov      rsi, r12
0000000142cffb7d  0f1f00               nop      dword ptr [rax]
0000000142cffb80  488d1430             lea      rdx, [rax + rsi]
0000000142cffb84  458bd4               mov      r10d, r12d
0000000142cffb87  44396260             cmp      dword ptr [rdx + 0x60], r12d
0000000142cffb8b  7e51                 jle      0x142cffbde
0000000142cffb8d  4d8bdc               mov      r11, r12
0000000142cffb90  4c8b4a08             mov      r9, qword ptr [rdx + 8]
0000000142cffb94  4d03cb               add      r9, r11
0000000142cffb97  4d396128             cmp      qword ptr [r9 + 0x28], r12
0000000142cffb9b  7530                 jne      0x142cffbcd
0000000142cffb9d  498b4130             mov      rax, qword ptr [r9 + 0x30]
0000000142cffba1  498bcc               mov      rcx, r12
0000000142cffba4  4c634060             movsxd   r8, dword ptr [rax + 0x60]
0000000142cffba8  4585c0               test     r8d, r8d
0000000142cffbab  7e20                 jle      0x142cffbcd
0000000142cffbad  488b4008             mov      rax, qword ptr [rax + 8]
0000000142cffbb1  48395030             cmp      qword ptr [rax + 0x30], rdx
0000000142cffbb5  740e                 je       0x142cffbc5
0000000142cffbb7  48ffc1               inc      rcx
0000000142cffbba  4883c038             add      rax, 0x38
0000000142cffbbe  493bc8               cmp      rcx, r8
0000000142cffbc1  7cee                 jl       0x142cffbb1
0000000142cffbc3  eb08                 jmp      0x142cffbcd
0000000142cffbc5  49894128             mov      qword ptr [r9 + 0x28], rax
0000000142cffbc9  4c894828             mov      qword ptr [rax + 0x28], r9
0000000142cffbcd  41ffc2               inc      r10d
0000000142cffbd0  4983c338             add      r11, 0x38
0000000142cffbd4  443b5260             cmp      r10d, dword ptr [rdx + 0x60]
0000000142cffbd8  7cb6                 jl       0x142cffb90
0000000142cffbda  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cffbde  ffc3                 inc      ebx
0000000142cffbe0  4883c670             add      rsi, 0x70
0000000142cffbe4  3b5f24               cmp      ebx, dword ptr [rdi + 0x24]
0000000142cffbe7  7c97                 jl       0x142cffb80
0000000142cffbe9  488bcf               mov      rcx, rdi
0000000142cffbec  e8df030000           call     0x142cfffd0
0000000142cffbf1  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
0000000142cffbf6  b001                 mov      al, 1
0000000142cffbf8  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cffbfd  4883c440             add      rsp, 0x40
0000000142cffc01  415d                 pop      r13
0000000142cffc03  5f                   pop      rdi
0000000142cffc04  5e                   pop      rsi
0000000142cffc05  c3                   ret      
0000000142cffc06  32c0                 xor      al, al
0000000142cffc08  4883c440             add      rsp, 0x40
0000000142cffc0c  415d                 pop      r13
0000000142cffc0e  5f                   pop      rdi
0000000142cffc0f  5e                   pop      rsi
0000000142cffc10  c3                   ret      
