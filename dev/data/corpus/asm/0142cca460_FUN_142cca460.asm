; 0x142cca460..0x142ccad73 linear .pdata disassembly
0000000142cca460  4055                 push     rbp
0000000142cca462  53                   push     rbx
0000000142cca463  56                   push     rsi
0000000142cca464  57                   push     rdi
0000000142cca465  4154                 push     r12
0000000142cca467  4155                 push     r13
0000000142cca469  4156                 push     r14
0000000142cca46b  488dac2480dfffff     lea      rbp, [rsp - 0x2080]
0000000142cca473  b880210000           mov      eax, 0x2180
0000000142cca478  e863989fff           call     0x1426c3ce0
0000000142cca47d  482be0               sub      rsp, rax
0000000142cca480  488b05b9badf00       mov      rax, qword ptr [rip + 0xdfbab9]
0000000142cca487  4833c4               xor      rax, rsp
0000000142cca48a  488985f01f0000       mov      qword ptr [rbp + 0x1ff0], rax
0000000142cca491  458b6810             mov      r13d, dword ptr [r8 + 0x10]
0000000142cca495  4c8d3564052b00       lea      r14, [rip + 0x2b0564]
0000000142cca49c  0f57c0               xorps    xmm0, xmm0
0000000142cca49f  48894c2450           mov      qword ptr [rsp + 0x50], rcx
0000000142cca4a4  0f1102               movups   xmmword ptr [rdx], xmm0
0000000142cca4a7  488bd9               mov      rbx, rcx
0000000142cca4aa  4889542458           mov      qword ptr [rsp + 0x58], rdx
0000000142cca4af  b900000004           mov      ecx, 0x4000000
0000000142cca4b4  498bc0               mov      rax, r8
0000000142cca4b7  443be9               cmp      r13d, ecx
0000000142cca4ba  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000142cca4bf  0f114210             movups   xmmword ptr [rdx + 0x10], xmm0
0000000142cca4c3  440f4fe9             cmovg    r13d, ecx
0000000142cca4c7  488bf2               mov      rsi, rdx
0000000142cca4ca  0f114220             movups   xmmword ptr [rdx + 0x20], xmm0
0000000142cca4ce  44896c2434           mov      dword ptr [rsp + 0x34], r13d
0000000142cca4d3  44396b28             cmp      dword ptr [rbx + 0x28], r13d
0000000142cca4d7  7d34                 jge      0x142cca50d
0000000142cca4d9  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
0000000142cca4dd  44896b28             mov      dword ptr [rbx + 0x28], r13d
0000000142cca4e1  e81a3afeff           call     0x142cadf00
0000000142cca4e6  8b4328               mov      eax, dword ptr [rbx + 0x28]
0000000142cca4e9  4533c9               xor      r9d, r9d
0000000142cca4ec  4d8bc6               mov      r8, r14
0000000142cca4ef  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142cca4f4  ba10000000           mov      edx, 0x10
0000000142cca4f9  8d0c40               lea      ecx, [rax + rax*2]
0000000142cca4fc  c1e105               shl      ecx, 5
0000000142cca4ff  e8dc39feff           call     0x142cadee0
0000000142cca504  48894320             mov      qword ptr [rbx + 0x20], rax
0000000142cca508  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cca50d  33ff                 xor      edi, edi
0000000142cca50f  4c89bc24d8210000     mov      qword ptr [rsp + 0x21d8], r15
0000000142cca517  897e28               mov      dword ptr [rsi + 0x28], edi
0000000142cca51a  8bdf                 mov      ebx, edi
0000000142cca51c  895c243c             mov      dword ptr [rsp + 0x3c], ebx
0000000142cca520  4d63e5               movsxd   r12, r13d
0000000142cca523  4585ed               test     r13d, r13d
0000000142cca526  0f8ead020000         jle      0x142cca7d9
0000000142cca52c  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cca531  0f29b42470210000     movaps   xmmword ptr [rsp + 0x2170], xmm6
0000000142cca539  0f29bc2460210000     movaps   xmmword ptr [rsp + 0x2160], xmm7
0000000142cca541  440f29842450210000   movaps   xmmword ptr [rsp + 0x2150], xmm8
0000000142cca54a  440f29a42410210000   movaps   xmmword ptr [rsp + 0x2110], xmm12
0000000142cca553  66440f6f25849f2b00   movdqa   xmm12, xmmword ptr [rip + 0x2b9f84]
0000000142cca55c  440f29ac2400210000   movaps   xmmword ptr [rsp + 0x2100], xmm13
0000000142cca565  f3440f102d8a6a2b00   movss    xmm13, dword ptr [rip + 0x2b6a8a]
0000000142cca56e  440f298c2440210000   movaps   xmmword ptr [rsp + 0x2140], xmm9
0000000142cca577  440f29942430210000   movaps   xmmword ptr [rsp + 0x2130], xmm10
0000000142cca580  440f299c2420210000   movaps   xmmword ptr [rsp + 0x2120], xmm11
0000000142cca589  0f1f8000000000       nop      dword ptr [rax]
0000000142cca590  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142cca594  4c8d45d0             lea      r8, [rbp - 0x30]
0000000142cca598  488b10               mov      rdx, qword ptr [rax]
0000000142cca59b  48c74524ffffffff     mov      qword ptr [rbp + 0x24], 0xffffffffffffffff
0000000142cca5a3  c7452cffffffff       mov      dword ptr [rbp + 0x2c], 0xffffffff
0000000142cca5aa  0fb744390c           movzx    eax, word ptr [rcx + rdi + 0xc]
0000000142cca5af  48633439             movsxd   rsi, dword ptr [rcx + rdi]
0000000142cca5b3  4c63743904           movsxd   r14, dword ptr [rcx + rdi + 4]
0000000142cca5b8  4c637c3908           movsxd   r15, dword ptr [rcx + rdi + 8]
0000000142cca5bd  66894530             mov      word ptr [rbp + 0x30], ax
0000000142cca5c1  0fb744390e           movzx    eax, word ptr [rcx + rdi + 0xe]
0000000142cca5c6  66894532             mov      word ptr [rbp + 0x32], ax
0000000142cca5ca  0fb7443910           movzx    eax, word ptr [rcx + rdi + 0x10]
0000000142cca5cf  488d4db0             lea      rcx, [rbp - 0x50]
0000000142cca5d3  66894534             mov      word ptr [rbp + 0x34], ax
0000000142cca5d7  488bc6               mov      rax, rsi
0000000142cca5da  4803c0               add      rax, rax
0000000142cca5dd  897518               mov      dword ptr [rbp + 0x18], esi
0000000142cca5e0  4489751c             mov      dword ptr [rbp + 0x1c], r14d
0000000142cca5e4  44897d20             mov      dword ptr [rbp + 0x20], r15d
0000000142cca5e8  440f1004c2           movups   xmm8, xmmword ptr [rdx + rax*8]
0000000142cca5ed  498bc6               mov      rax, r14
0000000142cca5f0  4803c0               add      rax, rax
0000000142cca5f3  440f2945b0           movaps   xmmword ptr [rbp - 0x50], xmm8
0000000142cca5f8  0f103cc2             movups   xmm7, xmmword ptr [rdx + rax*8]
0000000142cca5fc  498bc7               mov      rax, r15
0000000142cca5ff  4803c0               add      rax, rax
0000000142cca602  0f297dc0             movaps   xmmword ptr [rbp - 0x40], xmm7
0000000142cca606  0f1034c2             movups   xmm6, xmmword ptr [rdx + rax*8]
0000000142cca60a  488d55c0             lea      rdx, [rbp - 0x40]
0000000142cca60e  0f2975d0             movaps   xmmword ptr [rbp - 0x30], xmm6
0000000142cca612  e8c9b00000           call     0x142cd56e0
0000000142cca617  84c0                 test     al, al
0000000142cca619  0f854e010000         jne      0x142cca76d
0000000142cca61f  418b4d28             mov      ecx, dword ptr [r13 + 0x28]
0000000142cca623  450f28c8             movaps   xmm9, xmm8
0000000142cca627  450f28d0             movaps   xmm10, xmm8
0000000142cca62b  c74510ffffffff       mov      dword ptr [rbp + 0x10], 0xffffffff
0000000142cca632  440f5dcf             minps    xmm9, xmm7
0000000142cca636  440f5fd7             maxps    xmm10, xmm7
0000000142cca63a  410f5cf8             subps    xmm7, xmm8
0000000142cca63e  440f5dce             minps    xmm9, xmm6
0000000142cca642  0f28c7               movaps   xmm0, xmm7
0000000142cca645  440f5fd6             maxps    xmm10, xmm6
0000000142cca649  410f5cf0             subps    xmm6, xmm8
0000000142cca64d  0fc6c7c9             shufps   xmm0, xmm7, 0xc9
0000000142cca651  450f28da             movaps   xmm11, xmm10
0000000142cca655  450f58d9             addps    xmm11, xmm9
0000000142cca659  0f59c6               mulps    xmm0, xmm6
0000000142cca65c  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cca660  0f59f7               mulps    xmm6, xmm7
0000000142cca663  450f59dc             mulps    xmm11, xmm12
0000000142cca667  0f5cf0               subps    xmm6, xmm0
0000000142cca66a  0fc6f6c9             shufps   xmm6, xmm6, 0xc9
0000000142cca66e  0f59f6               mulps    xmm6, xmm6
0000000142cca671  0f28ce               movaps   xmm1, xmm6
0000000142cca674  0fc6ce99             shufps   xmm1, xmm6, 0x99
0000000142cca678  f30f58f1             addss    xmm6, xmm1
0000000142cca67c  0f28c1               movaps   xmm0, xmm1
0000000142cca67f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cca683  f30f58f0             addss    xmm6, xmm0
0000000142cca687  f30f51f6             sqrtss   xmm6, xmm6
0000000142cca68b  f3410f59f5           mulss    xmm6, xmm13
0000000142cca690  f30f117514           movss    dword ptr [rbp + 0x14], xmm6
0000000142cca695  41394d2c             cmp      dword ptr [r13 + 0x2c], ecx
0000000142cca699  7563                 jne      0x142cca6fe
0000000142cca69b  8bc1                 mov      eax, ecx
0000000142cca69d  ba10000000           mov      edx, 0x10
0000000142cca6a2  d1f8                 sar      eax, 1
0000000142cca6a4  03c8                 add      ecx, eax
0000000142cca6a6  b802000000           mov      eax, 2
0000000142cca6ab  83f902               cmp      ecx, 2
0000000142cca6ae  0f4cc8               cmovl    ecx, eax
0000000142cca6b1  488d0548032b00       lea      rax, [rip + 0x2b0348]
0000000142cca6b8  41894d28             mov      dword ptr [r13 + 0x28], ecx
0000000142cca6bc  4533c9               xor      r9d, r9d
0000000142cca6bf  4c8bc0               mov      r8, rax
0000000142cca6c2  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cca6c7  8d0c49               lea      ecx, [rcx + rcx*2]
0000000142cca6ca  c1e105               shl      ecx, 5
0000000142cca6cd  e80e38feff           call     0x142cadee0
0000000142cca6d2  49634d2c             movsxd   rcx, dword ptr [r13 + 0x2c]
0000000142cca6d6  488bd8               mov      rbx, rax
0000000142cca6d9  498b5520             mov      rdx, qword ptr [r13 + 0x20]
0000000142cca6dd  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142cca6e1  488bc8               mov      rcx, rax
0000000142cca6e4  49c1e005             shl      r8, 5
0000000142cca6e8  e8c33b2300           call     0x142efe2b0
0000000142cca6ed  498b4d20             mov      rcx, qword ptr [r13 + 0x20]
0000000142cca6f1  e80a38feff           call     0x142cadf00
0000000142cca6f6  49895d20             mov      qword ptr [r13 + 0x20], rbx
0000000142cca6fa  8b5c243c             mov      ebx, dword ptr [rsp + 0x3c]
0000000142cca6fe  4963452c             movsxd   rax, dword ptr [r13 + 0x2c]
0000000142cca702  0f284510             movaps   xmm0, xmmword ptr [rbp + 0x10]
0000000142cca706  0f284d20             movaps   xmm1, xmmword ptr [rbp + 0x20]
0000000142cca70a  488d0c40             lea      rcx, [rax + rax*2]
0000000142cca70e  498b4520             mov      rax, qword ptr [r13 + 0x20]
0000000142cca712  48c1e105             shl      rcx, 5
0000000142cca716  440f110c01           movups   xmmword ptr [rcx + rax], xmm9
0000000142cca71b  440f11540110         movups   xmmword ptr [rcx + rax + 0x10], xmm10
0000000142cca721  440f115c0120         movups   xmmword ptr [rcx + rax + 0x20], xmm11
0000000142cca727  0f11440130           movups   xmmword ptr [rcx + rax + 0x30], xmm0
0000000142cca72c  0f284530             movaps   xmm0, xmmword ptr [rbp + 0x30]
0000000142cca730  0f114c0140           movups   xmmword ptr [rcx + rax + 0x40], xmm1
0000000142cca735  0f11440150           movups   xmmword ptr [rcx + rax + 0x50], xmm0
0000000142cca73a  8d4601               lea      eax, [rsi + 1]
0000000142cca73d  41ff452c             inc      dword ptr [r13 + 0x2c]
0000000142cca741  418d4e01             lea      ecx, [r14 + 1]
0000000142cca745  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000142cca74a  3bd8                 cmp      ebx, eax
0000000142cca74c  0f4fc3               cmovg    eax, ebx
0000000142cca74f  418d5f01             lea      ebx, [r15 + 1]
0000000142cca753  3bc1                 cmp      eax, ecx
0000000142cca755  f30f587628           addss    xmm6, dword ptr [rsi + 0x28]
0000000142cca75a  0f4fc8               cmovg    ecx, eax
0000000142cca75d  3bcb                 cmp      ecx, ebx
0000000142cca75f  0f4fd9               cmovg    ebx, ecx
0000000142cca762  895c243c             mov      dword ptr [rsp + 0x3c], ebx
0000000142cca766  f30f117628           movss    dword ptr [rsi + 0x28], xmm6
0000000142cca76b  eb05                 jmp      0x142cca772
0000000142cca76d  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000142cca772  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142cca777  4883c714             add      rdi, 0x14
0000000142cca77b  4983ec01             sub      r12, 1
0000000142cca77f  0f850bfeffff         jne      0x142cca590
0000000142cca785  440f28ac2400210000   movaps   xmm13, xmmword ptr [rsp + 0x2100]
0000000142cca78e  4c8d356b022b00       lea      r14, [rip + 0x2b026b]
0000000142cca795  440f28a42410210000   movaps   xmm12, xmmword ptr [rsp + 0x2110]
0000000142cca79e  33ff                 xor      edi, edi
0000000142cca7a0  440f289c2420210000   movaps   xmm11, xmmword ptr [rsp + 0x2120]
0000000142cca7a9  440f28942430210000   movaps   xmm10, xmmword ptr [rsp + 0x2130]
0000000142cca7b2  440f288c2440210000   movaps   xmm9, xmmword ptr [rsp + 0x2140]
0000000142cca7bb  440f28842450210000   movaps   xmm8, xmmword ptr [rsp + 0x2150]
0000000142cca7c4  0f28bc2460210000     movaps   xmm7, xmmword ptr [rsp + 0x2160]
0000000142cca7cc  0f28b42470210000     movaps   xmm6, xmmword ptr [rsp + 0x2170]
0000000142cca7d4  448b6c2434           mov      r13d, dword ptr [rsp + 0x34]
0000000142cca7d9  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000142cca7de  49635c242c           movsxd   rbx, dword ptr [r12 + 0x2c]
0000000142cca7e3  85db                 test     ebx, ebx
0000000142cca7e5  7529                 jne      0x142cca810
0000000142cca7e7  4585ed               test     r13d, r13d
0000000142cca7ea  48893e               mov      qword ptr [rsi], rdi
0000000142cca7ed  48897e08             mov      qword ptr [rsi + 8], rdi
0000000142cca7f1  0f9ec0               setle    al
0000000142cca7f4  48897e10             mov      qword ptr [rsi + 0x10], rdi
0000000142cca7f8  48c7461800000000     mov      qword ptr [rsi + 0x18], 0
0000000142cca800  48c7462000000000     mov      qword ptr [rsi + 0x20], 0
0000000142cca808  897e28               mov      dword ptr [rsi + 0x28], edi
0000000142cca80b  e93a050000           jmp      0x142ccad4a
0000000142cca810  660f6f05d8043800     movdqa   xmm0, xmmword ptr [rip + 0x3804d8]
0000000142cca818  8d145b               lea      edx, [rbx + rbx*2]
0000000142cca81b  488d4d80             lea      rcx, [rbp - 0x80]
0000000142cca81f  48897d80             mov      qword ptr [rbp - 0x80], rdi
0000000142cca823  f30f7f4588           movdqu   xmmword ptr [rbp - 0x78], xmm0
0000000142cca828  48897d98             mov      qword ptr [rbp - 0x68], rdi
0000000142cca82c  48c745a000000000     mov      qword ptr [rbp - 0x60], 0
0000000142cca834  e827080000           call     0x142ccb060
0000000142cca839  4c8b7d98             mov      r15, qword ptr [rbp - 0x68]
0000000142cca83d  897c2430             mov      dword ptr [rsp + 0x30], edi
0000000142cca841  48895c2478           mov      qword ptr [rsp + 0x78], rbx
0000000142cca846  85db                 test     ebx, ebx
0000000142cca848  0f8e02040000         jle      0x142ccac50
0000000142cca84e  8b45a0               mov      eax, dword ptr [rbp - 0x60]
0000000142cca851  4c8bcf               mov      r9, rdi
0000000142cca854  448b6d8c             mov      r13d, dword ptr [rbp - 0x74]
0000000142cca858  ffc8                 dec      eax
0000000142cca85a  89442438             mov      dword ptr [rsp + 0x38], eax
0000000142cca85e  8b4594               mov      eax, dword ptr [rbp - 0x6c]
0000000142cca861  48897c2470           mov      qword ptr [rsp + 0x70], rdi
0000000142cca866  488b7d80             mov      rdi, qword ptr [rbp - 0x80]
0000000142cca86a  89442440             mov      dword ptr [rsp + 0x40], eax
0000000142cca86e  44896c2448           mov      dword ptr [rsp + 0x48], r13d
0000000142cca873  0f1f4000             nop      dword ptr [rax]
0000000142cca877  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cca880  4d8b5c2420           mov      r11, qword ptr [r12 + 0x20]
0000000142cca885  b901000000           mov      ecx, 1
0000000142cca88a  4c895dc0             mov      qword ptr [rbp - 0x40], r11
0000000142cca88e  894c2434             mov      dword ptr [rsp + 0x34], ecx
0000000142cca892  498d5b38             lea      rbx, [r11 + 0x38]
0000000142cca896  4903d9               add      rbx, r9
0000000142cca899  33f6                 xor      esi, esi
0000000142cca89b  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000142cca8a0  448b14b3             mov      r10d, dword ptr [rbx + rsi*4]
0000000142cca8a4  b856555555           mov      eax, 0x55555556
0000000142cca8a9  f7e9                 imul     ecx
0000000142cca8ab  4c8955b0             mov      qword ptr [rbp - 0x50], r10
0000000142cca8af  8bc2                 mov      eax, edx
0000000142cca8b1  c1e81f               shr      eax, 0x1f
0000000142cca8b4  03d0                 add      edx, eax
0000000142cca8b6  8d0452               lea      eax, [rdx + rdx*2]
0000000142cca8b9  2bc8                 sub      ecx, eax
0000000142cca8bb  4863c1               movsxd   rax, ecx
0000000142cca8be  448b3483             mov      r14d, dword ptr [rbx + rax*4]
0000000142cca8c2  458bc6               mov      r8d, r14d
0000000142cca8c5  4c8975d0             mov      qword ptr [rbp - 0x30], r14
0000000142cca8c9  49c1e020             shl      r8, 0x20
0000000142cca8cd  4d0bc2               or       r8, r10
0000000142cca8d0  498bd0               mov      rdx, r8
0000000142cca8d3  498bc0               mov      rax, r8
0000000142cca8d6  48f7d0               not      rax
0000000142cca8d9  48c1e212             shl      rdx, 0x12
0000000142cca8dd  4803d0               add      rdx, rax
0000000142cca8e0  488bc2               mov      rax, rdx
0000000142cca8e3  48c1e81f             shr      rax, 0x1f
0000000142cca8e7  4833c2               xor      rax, rdx
0000000142cca8ea  8b542438             mov      edx, dword ptr [rsp + 0x38]
0000000142cca8ee  486bc815             imul     rcx, rax, 0x15
0000000142cca8f2  488bc1               mov      rax, rcx
0000000142cca8f5  48c1e80b             shr      rax, 0xb
0000000142cca8f9  4833c1               xor      rax, rcx
0000000142cca8fc  486bc841             imul     rcx, rax, 0x41
0000000142cca900  488bc1               mov      rax, rcx
0000000142cca903  48c1e816             shr      rax, 0x16
0000000142cca907  4833c1               xor      rax, rcx
0000000142cca90a  4823c2               and      rax, rdx
0000000142cca90d  418b0c87             mov      ecx, dword ptr [r15 + rax*4]
0000000142cca911  83f9ff               cmp      ecx, -1
0000000142cca914  7426                 je       0x142cca93c
0000000142cca916  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cca920  4863c9               movsxd   rcx, ecx
0000000142cca923  48c1e105             shl      rcx, 5
0000000142cca927  4803cf               add      rcx, rdi
0000000142cca92a  4c394108             cmp      qword ptr [rcx + 8], r8
0000000142cca92e  0f84a2000000         je       0x142cca9d6
0000000142cca934  8b4910               mov      ecx, dword ptr [rcx + 0x10]
0000000142cca937  83f9ff               cmp      ecx, -1
0000000142cca93a  75e4                 jne      0x142cca920
0000000142cca93c  498bda               mov      rbx, r10
0000000142cca93f  48c1e320             shl      rbx, 0x20
0000000142cca943  490bde               or       rbx, r14
0000000142cca946  488bd3               mov      rdx, rbx
0000000142cca949  488bc3               mov      rax, rbx
0000000142cca94c  48f7d0               not      rax
0000000142cca94f  48c1e212             shl      rdx, 0x12
0000000142cca953  4803d0               add      rdx, rax
0000000142cca956  488bc2               mov      rax, rdx
0000000142cca959  48c1e81f             shr      rax, 0x1f
0000000142cca95d  4833c2               xor      rax, rdx
0000000142cca960  486bc815             imul     rcx, rax, 0x15
0000000142cca964  488bd1               mov      rdx, rcx
0000000142cca967  48c1ea0b             shr      rdx, 0xb
0000000142cca96b  4833d1               xor      rdx, rcx
0000000142cca96e  486bc241             imul     rax, rdx, 0x41
0000000142cca972  488bc8               mov      rcx, rax
0000000142cca975  48c1e916             shr      rcx, 0x16
0000000142cca979  4833c8               xor      rcx, rax
0000000142cca97c  8b442438             mov      eax, dword ptr [rsp + 0x38]
0000000142cca980  4823c8               and      rcx, rax
0000000142cca983  448bc0               mov      r8d, eax
0000000142cca986  418b048f             mov      eax, dword ptr [r15 + rcx*4]
0000000142cca98a  83f8ff               cmp      eax, -1
0000000142cca98d  0f84e3000000         je       0x142ccaa76
0000000142cca993  0f1f4000             nop      dword ptr [rax]
0000000142cca997  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cca9a0  4863c8               movsxd   rcx, eax
0000000142cca9a3  48c1e105             shl      rcx, 5
0000000142cca9a7  4803cf               add      rcx, rdi
0000000142cca9aa  48395908             cmp      qword ptr [rcx + 8], rbx
0000000142cca9ae  0f84b9000000         je       0x142ccaa6d
0000000142cca9b4  8b4110               mov      eax, dword ptr [rcx + 0x10]
0000000142cca9b7  83f8ff               cmp      eax, -1
0000000142cca9ba  75e4                 jne      0x142cca9a0
0000000142cca9bc  486bc241             imul     rax, rdx, 0x41
0000000142cca9c0  488bc8               mov      rcx, rax
0000000142cca9c3  48c1e916             shr      rcx, 0x16
0000000142cca9c7  4833c8               xor      rcx, rax
0000000142cca9ca  4923c8               and      rcx, r8
0000000142cca9cd  418b048f             mov      eax, dword ptr [r15 + rcx*4]
0000000142cca9d1  e9ba000000           jmp      0x142ccaa90
0000000142cca9d6  4885c9               test     rcx, rcx
0000000142cca9d9  0f845dffffff         je       0x142cca93c
0000000142cca9df  837918ff             cmp      dword ptr [rcx + 0x18], -1
0000000142cca9e3  0f8523020000         jne      0x142ccac0c
0000000142cca9e9  8b442430             mov      eax, dword ptr [rsp + 0x30]
0000000142cca9ed  894118               mov      dword ptr [rcx + 0x18], eax
0000000142cca9f0  48634114             movsxd   rax, dword ptr [rcx + 0x14]
0000000142cca9f4  8b13                 mov      edx, dword ptr [rbx]
0000000142cca9f6  488d0c40             lea      rcx, [rax + rax*2]
0000000142cca9fa  48c1e105             shl      rcx, 5
0000000142cca9fe  49034c2420           add      rcx, qword ptr [r12 + 0x20]
0000000142ccaa03  443bd2               cmp      r10d, edx
0000000142ccaa06  7507                 jne      0x142ccaa0f
0000000142ccaa08  438b441940           mov      eax, dword ptr [r9 + r11 + 0x40]
0000000142ccaa0d  eb0b                 jmp      0x142ccaa1a
0000000142ccaa0f  438b44193c           mov      eax, dword ptr [r9 + r11 + 0x3c]
0000000142ccaa14  443bd0               cmp      r10d, eax
0000000142ccaa17  0f44c2               cmove    eax, edx
0000000142ccaa1a  448b4138             mov      r8d, dword ptr [rcx + 0x38]
0000000142ccaa1e  453bf0               cmp      r14d, r8d
0000000142ccaa21  7508                 jne      0x142ccaa2b
0000000142ccaa23  8b5140               mov      edx, dword ptr [rcx + 0x40]
0000000142ccaa26  894144               mov      dword ptr [rcx + 0x44], eax
0000000142ccaa29  eb18                 jmp      0x142ccaa43
0000000142ccaa2b  8b513c               mov      edx, dword ptr [rcx + 0x3c]
0000000142ccaa2e  443bf2               cmp      r14d, edx
0000000142ccaa31  410f44d0             cmove    edx, r8d
0000000142ccaa35  443b713c             cmp      r14d, dword ptr [rcx + 0x3c]
0000000142ccaa39  7505                 jne      0x142ccaa40
0000000142ccaa3b  894148               mov      dword ptr [rcx + 0x48], eax
0000000142ccaa3e  eb03                 jmp      0x142ccaa43
0000000142ccaa40  89414c               mov      dword ptr [rcx + 0x4c], eax
0000000142ccaa43  443b13               cmp      r10d, dword ptr [rbx]
0000000142ccaa46  750a                 jne      0x142ccaa52
0000000142ccaa48  4389541944           mov      dword ptr [r9 + r11 + 0x44], edx
0000000142ccaa4d  e9ba010000           jmp      0x142ccac0c
0000000142ccaa52  473b54193c           cmp      r10d, dword ptr [r9 + r11 + 0x3c]
0000000142ccaa57  750a                 jne      0x142ccaa63
0000000142ccaa59  4389541948           mov      dword ptr [r9 + r11 + 0x48], edx
0000000142ccaa5e  e9a9010000           jmp      0x142ccac0c
0000000142ccaa63  438954194c           mov      dword ptr [r9 + r11 + 0x4c], edx
0000000142ccaa68  e99f010000           jmp      0x142ccac0c
0000000142ccaa6d  4885c9               test     rcx, rcx
0000000142ccaa70  0f858f010000         jne      0x142ccac05
0000000142ccaa76  486bc241             imul     rax, rdx, 0x41
0000000142ccaa7a  488bc8               mov      rcx, rax
0000000142ccaa7d  48c1e916             shr      rcx, 0x16
0000000142ccaa81  4833c8               xor      rcx, rax
0000000142ccaa84  4923c8               and      rcx, r8
0000000142ccaa87  418b048f             mov      eax, dword ptr [r15 + rcx*4]
0000000142ccaa8b  83f8ff               cmp      eax, -1
0000000142ccaa8e  7424                 je       0x142ccaab4
0000000142ccaa90  4c63c0               movsxd   r8, eax
0000000142ccaa93  49c1e005             shl      r8, 5
0000000142ccaa97  4c03c7               add      r8, rdi
0000000142ccaa9a  49395808             cmp      qword ptr [r8 + 8], rbx
0000000142ccaa9e  740b                 je       0x142ccaaab
0000000142ccaaa0  418b4010             mov      eax, dword ptr [r8 + 0x10]
0000000142ccaaa4  83f8ff               cmp      eax, -1
0000000142ccaaa7  75e7                 jne      0x142ccaa90
0000000142ccaaa9  eb09                 jmp      0x142ccaab4
0000000142ccaaab  4d85c0               test     r8, r8
0000000142ccaaae  0f852d010000         jne      0x142ccabe1
0000000142ccaab4  486bf241             imul     rsi, rdx, 0x41
0000000142ccaab8  6bc241               imul     eax, edx, 0x41
0000000142ccaabb  8b542440             mov      edx, dword ptr [rsp + 0x40]
0000000142ccaabf  48c1ee16             shr      rsi, 0x16
0000000142ccaac3  33f0                 xor      esi, eax
0000000142ccaac5  23742438             and      esi, dword ptr [rsp + 0x38]
0000000142ccaac9  83faff               cmp      edx, -1
0000000142ccaacc  0f85dd000000         jne      0x142ccabaf
0000000142ccaad2  418bc5               mov      eax, r13d
0000000142ccaad5  4585ed               test     r13d, r13d
0000000142ccaad8  7904                 jns      0x142ccaade
0000000142ccaada  418d4501             lea      eax, [r13 + 1]
0000000142ccaade  d1f8                 sar      eax, 1
0000000142ccaae0  ba10000000           mov      edx, 0x10
0000000142ccaae5  468d3428             lea      r14d, [rax + r13]
0000000142ccaae9  b802000000           mov      eax, 2
0000000142ccaaee  4183fe02             cmp      r14d, 2
0000000142ccaaf2  440f4cf0             cmovl    r14d, eax
0000000142ccaaf6  488d0503ff2a00       lea      rax, [rip + 0x2aff03]
0000000142ccaafd  418bce               mov      ecx, r14d
0000000142ccab00  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142ccab05  c1e105               shl      ecx, 5
0000000142ccab08  4533c9               xor      r9d, r9d
0000000142ccab0b  4c8bc0               mov      r8, rax
0000000142ccab0e  e8cd33feff           call     0x142cadee0
0000000142ccab13  4d63c6               movsxd   r8, r14d
0000000142ccab16  33d2                 xor      edx, edx
0000000142ccab18  49c1e005             shl      r8, 5
0000000142ccab1c  488bc8               mov      rcx, rax
0000000142ccab1f  4c8bf8               mov      r15, rax
0000000142ccab22  e8293e2300           call     0x142efe950
0000000142ccab27  4d63ed               movsxd   r13, r13d
0000000142ccab2a  488bd7               mov      rdx, rdi
0000000142ccab2d  4d8be5               mov      r12, r13
0000000142ccab30  498bcf               mov      rcx, r15
0000000142ccab33  49c1e405             shl      r12, 5
0000000142ccab37  4d8bc4               mov      r8, r12
0000000142ccab3a  e871372300           call     0x142efe2b0
0000000142ccab3f  8b542448             mov      edx, dword ptr [rsp + 0x48]
0000000142ccab43  418d46ff             lea      eax, [r14 - 1]
0000000142ccab47  4863c8               movsxd   rcx, eax
0000000142ccab4a  89542440             mov      dword ptr [rsp + 0x40], edx
0000000142ccab4e  4c3be9               cmp      r13, rcx
0000000142ccab51  7d1b                 jge      0x142ccab6e
0000000142ccab53  8d4201               lea      eax, [rdx + 1]
0000000142ccab56  498d5710             lea      rdx, [r15 + 0x10]
0000000142ccab5a  4903d4               add      rdx, r12
0000000142ccab5d  492bcd               sub      rcx, r13
0000000142ccab60  8902                 mov      dword ptr [rdx], eax
0000000142ccab62  488d5220             lea      rdx, [rdx + 0x20]
0000000142ccab66  ffc0                 inc      eax
0000000142ccab68  4883e901             sub      rcx, 1
0000000142ccab6c  75f2                 jne      0x142ccab60
0000000142ccab6e  4963c6               movsxd   rax, r14d
0000000142ccab71  488bcf               mov      rcx, rdi
0000000142ccab74  48c1e005             shl      rax, 5
0000000142ccab78  42c74438f0ffffffff   mov      dword ptr [rax + r15 - 0x10], 0xffffffff
0000000142ccab81  e87a33feff           call     0x142cadf00
0000000142ccab86  4c8b4c2470           mov      r9, qword ptr [rsp + 0x70]
0000000142ccab8b  498bff               mov      rdi, r15
0000000142ccab8e  4c8b55b0             mov      r10, qword ptr [rbp - 0x50]
0000000142ccab92  458bee               mov      r13d, r14d
0000000142ccab95  4c8b5dc0             mov      r11, qword ptr [rbp - 0x40]
0000000142ccab99  4c8b7d98             mov      r15, qword ptr [rbp - 0x68]
0000000142ccab9d  8b542440             mov      edx, dword ptr [rsp + 0x40]
0000000142ccaba1  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000142ccaba6  4489742448           mov      dword ptr [rsp + 0x48], r14d
0000000142ccabab  4c8b75d0             mov      r14, qword ptr [rbp - 0x30]
0000000142ccabaf  4863c2               movsxd   rax, edx
0000000142ccabb2  48c1e005             shl      rax, 5
0000000142ccabb6  4c63c2               movsxd   r8, edx
0000000142ccabb9  49c1e005             shl      r8, 5
0000000142ccabbd  4c03c7               add      r8, rdi
0000000142ccabc0  8b443810             mov      eax, dword ptr [rax + rdi + 0x10]
0000000142ccabc4  89442440             mov      dword ptr [rsp + 0x40], eax
0000000142ccabc8  41895010             mov      dword ptr [r8 + 0x10], edx
0000000142ccabcc  49895808             mov      qword ptr [r8 + 8], rbx
0000000142ccabd0  418b04b7             mov      eax, dword ptr [r15 + rsi*4]
0000000142ccabd4  41894010             mov      dword ptr [r8 + 0x10], eax
0000000142ccabd8  418914b7             mov      dword ptr [r15 + rsi*4], edx
0000000142ccabdc  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000142ccabe1  8b542430             mov      edx, dword ptr [rsp + 0x30]
0000000142ccabe5  49895808             mov      qword ptr [r8 + 8], rbx
0000000142ccabe9  498d5b38             lea      rbx, [r11 + 0x38]
0000000142ccabed  4903d9               add      rbx, r9
0000000142ccabf0  458910               mov      dword ptr [r8], r10d
0000000142ccabf3  45897004             mov      dword ptr [r8 + 4], r14d
0000000142ccabf7  41895014             mov      dword ptr [r8 + 0x14], edx
0000000142ccabfb  41c74018ffffffff     mov      dword ptr [r8 + 0x18], 0xffffffff
0000000142ccac03  eb0b                 jmp      0x142ccac10
0000000142ccac05  498d5b38             lea      rbx, [r11 + 0x38]
0000000142ccac09  4903d9               add      rbx, r9
0000000142ccac0c  8b542430             mov      edx, dword ptr [rsp + 0x30]
0000000142ccac10  8b4c2434             mov      ecx, dword ptr [rsp + 0x34]
0000000142ccac14  48ffc6               inc      rsi
0000000142ccac17  ffc1                 inc      ecx
0000000142ccac19  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000142ccac1e  894c2434             mov      dword ptr [rsp + 0x34], ecx
0000000142ccac22  4883fe03             cmp      rsi, 3
0000000142ccac26  0f8c74fcffff         jl       0x142cca8a0
0000000142ccac2c  ffc2                 inc      edx
0000000142ccac2e  4983c160             add      r9, 0x60
0000000142ccac32  48836c247801         sub      qword ptr [rsp + 0x78], 1
0000000142ccac38  89542430             mov      dword ptr [rsp + 0x30], edx
0000000142ccac3c  4c894c2470           mov      qword ptr [rsp + 0x70], r9
0000000142ccac41  0f8539fcffff         jne      0x142cca880
0000000142ccac47  4c8d35b2fd2a00       lea      r14, [rip + 0x2afdb2]
0000000142ccac4e  eb04                 jmp      0x142ccac54
0000000142ccac50  488b7d80             mov      rdi, qword ptr [rbp - 0x80]
0000000142ccac54  48635c243c           movsxd   rbx, dword ptr [rsp + 0x3c]
0000000142ccac59  4533c9               xor      r9d, r9d
0000000142ccac5c  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000142ccac61  8bcb                 mov      ecx, ebx
0000000142ccac63  c1e104               shl      ecx, 4
0000000142ccac66  4d8bc6               mov      r8, r14
0000000142ccac69  ba10000000           mov      edx, 0x10
0000000142ccac6e  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142ccac73  895e1c               mov      dword ptr [rsi + 0x1c], ebx
0000000142ccac76  e86532feff           call     0x142cadee0
0000000142ccac7b  4c8bc3               mov      r8, rbx
0000000142ccac7e  48894608             mov      qword ptr [rsi + 8], rax
0000000142ccac82  49c1e004             shl      r8, 4
0000000142ccac86  33d2                 xor      edx, edx
0000000142ccac88  488bc8               mov      rcx, rax
0000000142ccac8b  e8c03c2300           call     0x142efe950
0000000142ccac90  4885db               test     rbx, rbx
0000000142ccac93  7e39                 jle      0x142ccacce
0000000142ccac95  488b542460           mov      rdx, qword ptr [rsp + 0x60]
0000000142ccac9a  33c9                 xor      ecx, ecx
0000000142ccac9c  0f1f4000             nop      dword ptr [rax]
0000000142ccaca0  488b02               mov      rax, qword ptr [rdx]
0000000142ccaca3  488d4910             lea      rcx, [rcx + 0x10]
0000000142ccaca7  0f2805529d2b00       movaps   xmm0, xmmword ptr [rip + 0x2b9d52]
0000000142ccacae  0f104c01f0           movups   xmm1, xmmword ptr [rcx + rax - 0x10]
0000000142ccacb3  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142ccacb7  0fc6c927             shufps   xmm1, xmm1, 0x27
0000000142ccacbb  f30f10c8             movss    xmm1, xmm0
0000000142ccacbf  0fc6c927             shufps   xmm1, xmm1, 0x27
0000000142ccacc3  0f114c01f0           movups   xmmword ptr [rcx + rax - 0x10], xmm1
0000000142ccacc8  4883eb01             sub      rbx, 1
0000000142ccaccc  75d2                 jne      0x142ccaca0
0000000142ccacce  418b44242c           mov      eax, dword ptr [r12 + 0x2c]
0000000142ccacd3  4533c9               xor      r9d, r9d
0000000142ccacd6  4d8bc6               mov      r8, r14
0000000142ccacd9  41c744243800000000   mov      dword ptr [r12 + 0x38], 0
0000000142ccace2  ba10000000           mov      edx, 0x10
0000000142ccace7  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142ccacec  8d0445ffffffff       lea      eax, [rax*2 - 1]
0000000142ccacf3  8d0c80               lea      ecx, [rax + rax*4]
0000000142ccacf6  418944243c           mov      dword ptr [r12 + 0x3c], eax
0000000142ccacfb  c1e104               shl      ecx, 4
0000000142ccacfe  e8dd31feff           call     0x142cadee0
0000000142ccad03  458b44242c           mov      r8d, dword ptr [r12 + 0x2c]
0000000142ccad08  4c8d4d40             lea      r9, [rbp + 0x40]
0000000142ccad0c  498b542420           mov      rdx, qword ptr [r12 + 0x20]
0000000142ccad11  498bcc               mov      rcx, r12
0000000142ccad14  4989442430           mov      qword ptr [r12 + 0x30], rax
0000000142ccad19  488d85400c0000       lea      rax, [rbp + 0xc40]
0000000142ccad20  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142ccad25  e886040000           call     0x142ccb1b0
0000000142ccad2a  448bc0               mov      r8d, eax
0000000142ccad2d  488bd6               mov      rdx, rsi
0000000142ccad30  498bcc               mov      rcx, r12
0000000142ccad33  e848000000           call     0x142ccad80
0000000142ccad38  498bcf               mov      rcx, r15
0000000142ccad3b  e8c031feff           call     0x142cadf00
0000000142ccad40  488bcf               mov      rcx, rdi
0000000142ccad43  e8b831feff           call     0x142cadf00
0000000142ccad48  b001                 mov      al, 1
0000000142ccad4a  4c8bbc24d8210000     mov      r15, qword ptr [rsp + 0x21d8]
0000000142ccad52  488b8df01f0000       mov      rcx, qword ptr [rbp + 0x1ff0]
0000000142ccad59  4833cc               xor      rcx, rsp
0000000142ccad5c  e8df8f9fff           call     0x1426c3d40
0000000142ccad61  4881c480210000       add      rsp, 0x2180
0000000142ccad68  415e                 pop      r14
0000000142ccad6a  415d                 pop      r13
0000000142ccad6c  415c                 pop      r12
0000000142ccad6e  5f                   pop      rdi
0000000142ccad6f  5e                   pop      rsi
0000000142ccad70  5b                   pop      rbx
0000000142ccad71  5d                   pop      rbp
0000000142ccad72  c3                   ret      
