; 0x140cbb260..0x140cbc050 linear .pdata disassembly
0000000140cbb260  4055                 push     rbp
0000000140cbb262  53                   push     rbx
0000000140cbb263  56                   push     rsi
0000000140cbb264  57                   push     rdi
0000000140cbb265  4156                 push     r14
0000000140cbb267  488dac249007ffff     lea      rbp, [rsp - 0xf870]
0000000140cbb26f  b870f90000           mov      eax, 0xf970
0000000140cbb274  e8678aa001           call     0x1426c3ce0
0000000140cbb279  482be0               sub      rsp, rax
0000000140cbb27c  488b05bdace002       mov      rax, qword ptr [rip + 0x2e0acbd]
0000000140cbb283  4833c4               xor      rax, rsp
0000000140cbb286  48898520f80000       mov      qword ptr [rbp + 0xf820], rax
0000000140cbb28d  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cbb295  498bd9               mov      rbx, r9
0000000140cbb298  458bf0               mov      r14d, r8d
0000000140cbb29b  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000140cbb2a0  488bfa               mov      rdi, rdx
0000000140cbb2a3  488bf1               mov      rsi, rcx
0000000140cbb2a6  0f84870d0000         je       0x140cbc033
0000000140cbb2ac  80b9771a000000       cmp      byte ptr [rcx + 0x1a77], 0
0000000140cbb2b3  0f847a0d0000         je       0x140cbc033
0000000140cbb2b9  8b8120150000         mov      eax, dword ptr [rcx + 0x1520]
0000000140cbb2bf  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbb2c4  4c89a424a8f90000     mov      qword ptr [rsp + 0xf9a8], r12
0000000140cbb2cc  4c8da1d0100000       lea      r12, [rcx + 0x10d0]
0000000140cbb2d3  894178               mov      dword ptr [rcx + 0x78], eax
0000000140cbb2d6  4d8bc4               mov      r8, r12
0000000140cbb2d9  8b8124150000         mov      eax, dword ptr [rcx + 0x1524]
0000000140cbb2df  4c89ac2468f90000     mov      qword ptr [rsp + 0xf968], r13
0000000140cbb2e7  4c89bc2460f90000     mov      qword ptr [rsp + 0xf960], r15
0000000140cbb2ef  0f29b42450f90000     movaps   xmmword ptr [rsp + 0xf950], xmm6
0000000140cbb2f7  89417c               mov      dword ptr [rcx + 0x7c], eax
0000000140cbb2fa  0f108140110000       movups   xmm0, xmmword ptr [rcx + 0x1140]
0000000140cbb301  0f29bc2440f90000     movaps   xmmword ptr [rsp + 0xf940], xmm7
0000000140cbb309  0f118180000000       movups   xmmword ptr [rcx + 0x80], xmm0
0000000140cbb310  440f29842430f90000   movaps   xmmword ptr [rsp + 0xf930], xmm8
0000000140cbb319  e892c2feff           call     0x140ca75b0
0000000140cbb31e  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
0000000140cbb328  488d4d70             lea      rcx, [rbp + 0x70]
0000000140cbb32c  49bd0d1708b33c9e37e1 movabs   r13, 0xe1379e3cb308170d
0000000140cbb336  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cbb339  0f118690000000       movups   xmmword ptr [rsi + 0x90], xmm0
0000000140cbb340  488b5608             mov      rdx, qword ptr [rsi + 8]
0000000140cbb344  4903d7               add      rdx, r15
0000000140cbb347  48c1ca22             ror      rdx, 0x22
0000000140cbb34b  4933d5               xor      rdx, r13
0000000140cbb34e  48c1ca2b             ror      rdx, 0x2b
0000000140cbb352  e8e9851200           call     0x140de3940
0000000140cbb357  488b5608             mov      rdx, qword ptr [rsi + 8]
0000000140cbb35b  4c8d4d70             lea      r9, [rbp + 0x70]
0000000140cbb35f  4903d7               add      rdx, r15
0000000140cbb362  488d8dd0060000       lea      rcx, [rbp + 0x6d0]
0000000140cbb369  48c1ca22             ror      rdx, 0x22
0000000140cbb36d  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cbb377  4933d5               xor      rdx, r13
0000000140cbb37a  4533ff               xor      r15d, r15d
0000000140cbb37d  48c1ca2b             ror      rdx, 0x2b
0000000140cbb381  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000140cbb386  4c8b4228             mov      r8, qword ptr [rdx + 0x28]
0000000140cbb38a  4c2bc0               sub      r8, rax
0000000140cbb38d  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cbb397  4c33c0               xor      r8, rax
0000000140cbb39a  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cbb3a4  4c2bc0               sub      r8, rax
0000000140cbb3a7  e804e30200           call     0x140ce96b0
0000000140cbb3ac  4c8d4570             lea      r8, [rbp + 0x70]
0000000140cbb3b0  488bd6               mov      rdx, rsi
0000000140cbb3b3  488d8dc0020000       lea      rcx, [rbp + 0x2c0]
0000000140cbb3ba  e8115effff           call     0x140cb11d0
0000000140cbb3bf  4439bd18f70000       cmp      dword ptr [rbp + 0xf718], r15d
0000000140cbb3c6  0f9fc0               setg     al
0000000140cbb3c9  8886801a0000         mov      byte ptr [rsi + 0x1a80], al
0000000140cbb3cf  8b8e581a0000         mov      ecx, dword ptr [rsi + 0x1a58]
0000000140cbb3d5  f30f103d07f72b02     movss    xmm7, dword ptr [rip + 0x22bf707]
0000000140cbb3dd  4488be7d1a0000       mov      byte ptr [rsi + 0x1a7d], r15b
0000000140cbb3e4  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000140cbb3e7  0f1186d0000000       movups   xmmword ptr [rsi + 0xd0], xmm0
0000000140cbb3ee  8b4710               mov      eax, dword ptr [rdi + 0x10]
0000000140cbb3f1  8986e0000000         mov      dword ptr [rsi + 0xe0], eax
0000000140cbb3f7  85c9                 test     ecx, ecx
0000000140cbb3f9  0f8ef2000000         jle      0x140cbb4f1
0000000140cbb3ff  4c8bbe501a0000       mov      r15, qword ptr [rsi + 0x1a50]
0000000140cbb406  33d2                 xor      edx, edx
0000000140cbb408  418bc6               mov      eax, r14d
0000000140cbb40b  f7f1                 div      ecx
0000000140cbb40d  4863fa               movsxd   rdi, edx
0000000140cbb410  48c1e705             shl      rdi, 5
0000000140cbb414  4639743f10           cmp      dword ptr [rdi + r15 + 0x10], r14d
0000000140cbb419  0f85cf000000         jne      0x140cbb4ee
0000000140cbb41f  420f102c3f           movups   xmm5, xmmword ptr [rdi + r15]
0000000140cbb424  0f28cd               movaps   xmm1, xmm5
0000000140cbb427  0f296c2450           movaps   xmmword ptr [rsp + 0x50], xmm5
0000000140cbb42c  0f59cd               mulps    xmm1, xmm5
0000000140cbb42f  0f28d1               movaps   xmm2, xmm1
0000000140cbb432  0f28c1               movaps   xmm0, xmm1
0000000140cbb435  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cbb439  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cbb43d  0f58d0               addps    xmm2, xmm0
0000000140cbb440  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cbb444  0f58d1               addps    xmm2, xmm1
0000000140cbb447  0f2f1582f62b02       comiss   xmm2, dword ptr [rip + 0x22bf682]
0000000140cbb44e  764b                 jbe      0x140cbb49b
0000000140cbb450  0f57e4               xorps    xmm4, xmm4
0000000140cbb453  f30f10e2             movss    xmm4, xmm2
0000000140cbb457  0f281582534502       movaps   xmm2, xmmword ptr [rip + 0x2455382]
0000000140cbb45e  0f28dc               movaps   xmm3, xmm4
0000000140cbb461  0f28cc               movaps   xmm1, xmm4
0000000140cbb464  f30f52dc             rsqrtss  xmm3, xmm4
0000000140cbb468  0f28c3               movaps   xmm0, xmm3
0000000140cbb46b  f30f59c3             mulss    xmm0, xmm3
0000000140cbb46f  f30f591d89534502     mulss    xmm3, dword ptr [rip + 0x2455389]
0000000140cbb477  f30f59c8             mulss    xmm1, xmm0
0000000140cbb47b  f30f5cd1             subss    xmm2, xmm1
0000000140cbb47f  f30f59d3             mulss    xmm2, xmm3
0000000140cbb483  f30f59e2             mulss    xmm4, xmm2
0000000140cbb487  0f2fe7               comiss   xmm4, xmm7
0000000140cbb48a  760f                 jbe      0x140cbb49b
0000000140cbb48c  0f28c4               movaps   xmm0, xmm4
0000000140cbb48f  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cbb493  0f5ee8               divps    xmm5, xmm0
0000000140cbb496  0f296c2450           movaps   xmmword ptr [rsp + 0x50], xmm5
0000000140cbb49b  498bcc               mov      rcx, r12
0000000140cbb49e  e88d2ffeff           call     0x140c9e430
0000000140cbb4a3  0f57c9               xorps    xmm1, xmm1
0000000140cbb4a6  f30f10c8             movss    xmm1, xmm0
0000000140cbb4aa  0f28c1               movaps   xmm0, xmm1
0000000140cbb4ad  e83e8ca001           call     0x1426c40f0
0000000140cbb4b2  460fb64c3f14         movzx    r9d, byte ptr [rdi + r15 + 0x14]
0000000140cbb4b8  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cbb4bd  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000140cbb4c3  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbb4c8  0fc6c001             shufps   xmm0, xmm0, 1
0000000140cbb4cc  488d8ed0000000       lea      rcx, [rsi + 0xd0]
0000000140cbb4d3  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000140cbb4d9  c744243400000000     mov      dword ptr [rsp + 0x34], 0
0000000140cbb4e1  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000140cbb4e9  e8727cf5ff           call     0x140c13160
0000000140cbb4ee  4533ff               xor      r15d, r15d
0000000140cbb4f1  488d96d0000000       lea      rdx, [rsi + 0xd0]
0000000140cbb4f8  488bce               mov      rcx, rsi
0000000140cbb4fb  e8c06b0000           call     0x140cc20c0
0000000140cbb500  0f1086c0000000       movups   xmm0, xmmword ptr [rsi + 0xc0]
0000000140cbb507  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbb50c  4489b6e4000000       mov      dword ptr [rsi + 0xe4], r14d
0000000140cbb513  498bcc               mov      rcx, r12
0000000140cbb516  48899ee8000000       mov      qword ptr [rsi + 0xe8], rbx
0000000140cbb51d  0f118650020000       movups   xmmword ptr [rsi + 0x250], xmm0
0000000140cbb524  4489b6d8100000       mov      dword ptr [rsi + 0x10d8], r14d
0000000140cbb52b  e8302dfeff           call     0x140c9e260
0000000140cbb530  488bce               mov      rcx, rsi
0000000140cbb533  e8a8160000           call     0x140cbcbe0
0000000140cbb538  488bce               mov      rcx, rsi
0000000140cbb53b  e890140000           call     0x140cbc9d0
0000000140cbb540  41f7042400200000     test     dword ptr [r12], 0x2000
0000000140cbb548  750b                 jne      0x140cbb555
0000000140cbb54a  80be5206000000       cmp      byte ptr [rsi + 0x652], 0
0000000140cbb551  b046                 mov      al, 0x46
0000000140cbb553  7502                 jne      0x140cbb557
0000000140cbb555  b044                 mov      al, 0x44
0000000140cbb557  488bce               mov      rcx, rsi
0000000140cbb55a  8886791a0000         mov      byte ptr [rsi + 0x1a79], al
0000000140cbb560  e86b4e0000           call     0x140cc03d0
0000000140cbb565  450f57c0             xorps    xmm8, xmm8
0000000140cbb569  458bf7               mov      r14d, r15d
0000000140cbb56c  f34c0f2ac3           cvtsi2ss xmm8, rbx
0000000140cbb571  32db                 xor      bl, bl
0000000140cbb573  83bef800000000       cmp      dword ptr [rsi + 0xf8], 0
0000000140cbb57a  f3440f5905859b2c02   mulss    xmm8, dword ptr [rip + 0x22c9b85]
0000000140cbb583  7e3a                 jle      0x140cbb5bf
0000000140cbb585  498bff               mov      rdi, r15
0000000140cbb588  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140cbb590  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbb597  410f28d0             movaps   xmm2, xmm8
0000000140cbb59b  0fb6d3               movzx    edx, bl
0000000140cbb59e  488b4c0728           mov      rcx, qword ptr [rdi + rax + 0x28]
0000000140cbb5a3  488b01               mov      rax, qword ptr [rcx]
0000000140cbb5a6  ff5038               call     qword ptr [rax + 0x38]
0000000140cbb5a9  41ffc6               inc      r14d
0000000140cbb5ac  488d7f30             lea      rdi, [rdi + 0x30]
0000000140cbb5b0  0ad8                 or       bl, al
0000000140cbb5b2  443bb6f8000000       cmp      r14d, dword ptr [rsi + 0xf8]
0000000140cbb5b9  7cd5                 jl       0x140cbb590
0000000140cbb5bb  84db                 test     bl, bl
0000000140cbb5bd  750c                 jne      0x140cbb5cb
0000000140cbb5bf  410f28c8             movaps   xmm1, xmm8
0000000140cbb5c3  488bce               mov      rcx, rsi
0000000140cbb5c6  e875120000           call     0x140cbc840
0000000140cbb5cb  83be6807000000       cmp      dword ptr [rsi + 0x768], 0
0000000140cbb5d2  458bf7               mov      r14d, r15d
0000000140cbb5d5  7e32                 jle      0x140cbb609
0000000140cbb5d7  498bff               mov      rdi, r15
0000000140cbb5da  660f1f440000         nop      word ptr [rax + rax]
0000000140cbb5e0  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbb5e7  410f28d0             movaps   xmm2, xmm8
0000000140cbb5eb  0fb6d3               movzx    edx, bl
0000000140cbb5ee  488b4c0728           mov      rcx, qword ptr [rdi + rax + 0x28]
0000000140cbb5f3  488b01               mov      rax, qword ptr [rcx]
0000000140cbb5f6  ff5038               call     qword ptr [rax + 0x38]
0000000140cbb5f9  41ffc6               inc      r14d
0000000140cbb5fc  488d7f40             lea      rdi, [rdi + 0x40]
0000000140cbb600  443bb668070000       cmp      r14d, dword ptr [rsi + 0x768]
0000000140cbb607  7cd7                 jl       0x140cbb5e0
0000000140cbb609  8b05d9ca4c03         mov      eax, dword ptr [rip + 0x34ccad9]
0000000140cbb60f  0f57c0               xorps    xmm0, xmm0
0000000140cbb612  458b2c24             mov      r13d, dword ptr [r12]
0000000140cbb616  0f57c9               xorps    xmm1, xmm1
0000000140cbb619  8945b0               mov      dword ptr [rbp - 0x50], eax
0000000140cbb61c  488b05ed514502       mov      rax, qword ptr [rip + 0x24551ed]
0000000140cbb623  488945b8             mov      qword ptr [rbp - 0x48], rax
0000000140cbb627  8b86dc000000         mov      eax, dword ptr [rsi + 0xdc]
0000000140cbb62d  448bf0               mov      r14d, eax
0000000140cbb630  41c1ee06             shr      r14d, 6
0000000140cbb634  4180e601             and      r14b, 1
0000000140cbb638  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140cbb63c  2580000000           and      eax, 0x80
0000000140cbb641  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000140cbb645  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000140cbb649  400f95c7             setne    dil
0000000140cbb64d  44897db4             mov      dword ptr [rbp - 0x4c], r15d
0000000140cbb651  c745c000000000       mov      dword ptr [rbp - 0x40], 0
0000000140cbb658  4183e502             and      r13d, 2
0000000140cbb65c  751b                 jne      0x140cbb679
0000000140cbb65e  85c0                 test     eax, eax
0000000140cbb660  7417                 je       0x140cbb679
0000000140cbb662  498bcc               mov      rcx, r12
0000000140cbb665  e8b63bfeff           call     0x140c9f220
0000000140cbb66a  0f2f052f923e02       comiss   xmm0, dword ptr [rip + 0x23e922f]
0000000140cbb671  400fb6ff             movzx    edi, dil
0000000140cbb675  410f42ff             cmovb    edi, r15d
0000000140cbb679  32db                 xor      bl, bl
0000000140cbb67b  83bef800000000       cmp      dword ptr [rsi + 0xf8], 0
0000000140cbb682  7e45                 jle      0x140cbb6c9
0000000140cbb684  4533e4               xor      r12d, r12d
0000000140cbb687  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cbb690  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbb697  4c8d4580             lea      r8, [rbp - 0x80]
0000000140cbb69b  450fb6ce             movzx    r9d, r14b
0000000140cbb69f  40887c2420           mov      byte ptr [rsp + 0x20], dil
0000000140cbb6a4  0fb6d3               movzx    edx, bl
0000000140cbb6a7  498b4c0428           mov      rcx, qword ptr [r12 + rax + 0x28]
0000000140cbb6ac  488b01               mov      rax, qword ptr [rcx]
0000000140cbb6af  ff5040               call     qword ptr [rax + 0x40]
0000000140cbb6b2  41ffc7               inc      r15d
0000000140cbb6b5  4d8d642430           lea      r12, [r12 + 0x30]
0000000140cbb6ba  0ad8                 or       bl, al
0000000140cbb6bc  443bbef8000000       cmp      r15d, dword ptr [rsi + 0xf8]
0000000140cbb6c3  7ccb                 jl       0x140cbb690
0000000140cbb6c5  84db                 test     bl, bl
0000000140cbb6c7  7514                 jne      0x140cbb6dd
0000000140cbb6c9  440fb6cf             movzx    r9d, dil
0000000140cbb6cd  488d5580             lea      rdx, [rbp - 0x80]
0000000140cbb6d1  450fb6c6             movzx    r8d, r14b
0000000140cbb6d5  488bce               mov      rcx, rsi
0000000140cbb6d8  e883590000           call     0x140cc1060
0000000140cbb6dd  4533ff               xor      r15d, r15d
0000000140cbb6e0  4439be68070000       cmp      dword ptr [rsi + 0x768], r15d
0000000140cbb6e7  7e3a                 jle      0x140cbb723
0000000140cbb6e9  4533e4               xor      r12d, r12d
0000000140cbb6ec  0f1f4000             nop      dword ptr [rax]
0000000140cbb6f0  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbb6f7  4c8d4580             lea      r8, [rbp - 0x80]
0000000140cbb6fb  450fb6ce             movzx    r9d, r14b
0000000140cbb6ff  40887c2420           mov      byte ptr [rsp + 0x20], dil
0000000140cbb704  0fb6d3               movzx    edx, bl
0000000140cbb707  498b4c0428           mov      rcx, qword ptr [r12 + rax + 0x28]
0000000140cbb70c  488b01               mov      rax, qword ptr [rcx]
0000000140cbb70f  ff5040               call     qword ptr [rax + 0x40]
0000000140cbb712  41ffc7               inc      r15d
0000000140cbb715  4d8d642440           lea      r12, [r12 + 0x40]
0000000140cbb71a  443bbe68070000       cmp      r15d, dword ptr [rsi + 0x768]
0000000140cbb721  7ccd                 jl       0x140cbb6f0
0000000140cbb723  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140cbb727  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140cbb72c  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cbb736  4c8d442464           lea      r8, [rsp + 0x64]
0000000140cbb73b  4803d8               add      rbx, rax
0000000140cbb73e  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbb743  48c1cb22             ror      rbx, 0x22
0000000140cbb747  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cbb74c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cbb756  4833d8               xor      rbx, rax
0000000140cbb759  48c1cb2b             ror      rbx, 0x2b
0000000140cbb75d  e8deee2300           call     0x140efa640
0000000140cbb762  8b542460             mov      edx, dword ptr [rsp + 0x60]
0000000140cbb766  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140cbb770  8b4c2464             mov      ecx, dword ptr [rsp + 0x64]
0000000140cbb774  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000140cbb779  488b84d310010000     mov      rax, qword ptr [rbx + rdx*8 + 0x110]
0000000140cbb781  4823f8               and      rdi, rax
0000000140cbb784  48d3ef               shr      rdi, cl
0000000140cbb787  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000140cbb78c  4823c8               and      rcx, rax
0000000140cbb78f  488bc1               mov      rax, rcx
0000000140cbb792  48d1e8               shr      rax, 1
0000000140cbb795  4923c0               and      rax, r8
0000000140cbb798  49b83333333333333333 movabs   r8, 0x3333333333333333
0000000140cbb7a2  482bc8               sub      rcx, rax
0000000140cbb7a5  488bc1               mov      rax, rcx
0000000140cbb7a8  4923c8               and      rcx, r8
0000000140cbb7ab  48c1e802             shr      rax, 2
0000000140cbb7af  4923c0               and      rax, r8
0000000140cbb7b2  4803c1               add      rax, rcx
0000000140cbb7b5  488bc8               mov      rcx, rax
0000000140cbb7b8  48c1e904             shr      rcx, 4
0000000140cbb7bc  4803c8               add      rcx, rax
0000000140cbb7bf  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cbb7c9  4823c8               and      rcx, rax
0000000140cbb7cc  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cbb7d6  480fafc8             imul     rcx, rax
0000000140cbb7da  0fb6841a30010000     movzx    eax, byte ptr [rdx + rbx + 0x130]
0000000140cbb7e2  48c1e938             shr      rcx, 0x38
0000000140cbb7e6  4803c8               add      rcx, rax
0000000140cbb7e9  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cbb7f0  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cbb7f4  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cbb7fe  48c1ca38             ror      rdx, 0x38
0000000140cbb802  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cbb807  4803d0               add      rdx, rax
0000000140cbb80a  488b0587ddeb02       mov      rax, qword ptr [rip + 0x2ebdd87]
0000000140cbb811  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cbb818  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cbb822  4833d0               xor      rdx, rax
0000000140cbb825  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cbb82f  482bd0               sub      rdx, rax
0000000140cbb832  0fb605bac8b802       movzx    eax, byte ptr [rip + 0x2b8c8ba]
0000000140cbb839  4833d0               xor      rdx, rax
0000000140cbb83c  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000140cbb841  e8fa7b88ff           call     0x140543440
0000000140cbb846  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140cbb850  7d0b                 jge      0x140cbb85d
0000000140cbb852  86e4                 xchg     ah, ah
0000000140cbb854  7c2b                 jl       0x140cbb881
0000000140cbb856  80efc4               sub      bh, 0xc4
0000000140cbb859  81c0801a7d2c         add      eax, 0x2c7d1a80
0000000140cbb85f  e855e00100           call     0x140cd98b9
0000000140cbb864  81c0a80f43d1         add      eax, 0xd1430fa8
0000000140cbb86a  50                   push     rax
0000000140cbb86b  83c7fb               add      edi, -5
0000000140cbb86e  81eb96bd7c17         sub      ebx, 0x177cbd96
0000000140cbb874  81eb52036092         sub      ebx, 0x92600352
0000000140cbb87a  81ebe74e3916         sub      ebx, 0x16394ee7
0000000140cbb880  e87cef0100           call     0x140cda801
0000000140cbb885  c1afed7bf3aa48       shr      dword ptr [rdi - 0x550c8413], 0x48
0000000140cbb88c  8b442440             mov      eax, dword ptr [rsp + 0x40]
0000000140cbb890  4c8dbed0100000       lea      r15, [rsi + 0x10d0]
0000000140cbb897  4c8bf0               mov      r14, rax
0000000140cbb89a  f7df                 neg      edi
0000000140cbb89c  48c1e815             shr      rax, 0x15
0000000140cbb8a0  49c1e62b             shl      r14, 0x2b
0000000140cbb8a4  4c0bf0               or       r14, rax
0000000140cbb8a7  4863c7               movsxd   rax, edi
0000000140cbb8aa  4c23f0               and      r14, rax
0000000140cbb8ad  7443                 je       0x140cbb8f2
0000000140cbb8af  498b06               mov      rax, qword ptr [r14]
0000000140cbb8b2  488d542440           lea      rdx, [rsp + 0x40]
0000000140cbb8b7  f30f10b64c060000     movss    xmm6, dword ptr [rsi + 0x64c]
0000000140cbb8bf  498bcf               mov      rcx, r15
0000000140cbb8c2  488b7840             mov      rdi, qword ptr [rax + 0x40]
0000000140cbb8c6  e8353afeff           call     0x140c9f300
0000000140cbb8cb  488d95a0000000       lea      rdx, [rbp + 0xa0]
0000000140cbb8d2  498bcf               mov      rcx, r15
0000000140cbb8d5  488bd8               mov      rbx, rax
0000000140cbb8d8  e8932dfeff           call     0x140c9e670
0000000140cbb8dd  4c8bcb               mov      r9, rbx
0000000140cbb8e0  f30f11742420         movss    dword ptr [rsp + 0x20], xmm6
0000000140cbb8e6  4c8bc0               mov      r8, rax
0000000140cbb8e9  488d55b8             lea      rdx, [rbp - 0x48]
0000000140cbb8ed  498bce               mov      rcx, r14
0000000140cbb8f0  ffd7                 call     rdi
0000000140cbb8f2  4585ed               test     r13d, r13d
0000000140cbb8f5  7415                 je       0x140cbb90c
0000000140cbb8f7  f686d010000002       test     byte ptr [rsi + 0x10d0], 2
0000000140cbb8fe  750c                 jne      0x140cbb90c
0000000140cbb900  8b86e4000000         mov      eax, dword ptr [rsi + 0xe4]
0000000140cbb906  8986f8100000         mov      dword ptr [rsi + 0x10f8], eax
0000000140cbb90c  f30f108eec100000     movss    xmm1, dword ptr [rsi + 0x10ec]
0000000140cbb914  0f2fcf               comiss   xmm1, xmm7
0000000140cbb917  8b86e4000000         mov      eax, dword ptr [rsi + 0xe4]
0000000140cbb91d  48c7455800000000     mov      qword ptr [rbp + 0x58], 0
0000000140cbb925  c6456801             mov      byte ptr [rbp + 0x68], 1
0000000140cbb929  66c7456a0001         mov      word ptr [rbp + 0x6a], 0x100
0000000140cbb92f  894560               mov      dword ptr [rbp + 0x60], eax
0000000140cbb932  7707                 ja       0x140cbb93b
0000000140cbb934  b814000000           mov      eax, 0x14
0000000140cbb939  eb28                 jmp      0x140cbb963
0000000140cbb93b  f30f10057dd63902     movss    xmm0, dword ptr [rip + 0x239d67d]
0000000140cbb943  f30f5ec1             divss    xmm0, xmm1
0000000140cbb947  f30f2cc8             cvttss2si ecx, xmm0
0000000140cbb94b  83f901               cmp      ecx, 1
0000000140cbb94e  7d07                 jge      0x140cbb957
0000000140cbb950  b801000000           mov      eax, 1
0000000140cbb955  eb0c                 jmp      0x140cbb963
0000000140cbb957  b814000000           mov      eax, 0x14
0000000140cbb95c  3bc8                 cmp      ecx, eax
0000000140cbb95e  0f4fc8               cmovg    ecx, eax
0000000140cbb961  8bc1                 mov      eax, ecx
0000000140cbb963  440fb6a5c0f80000     movzx    r12d, byte ptr [rbp + 0xf8c0]
0000000140cbb96b  488bce               mov      rcx, rsi
0000000140cbb96e  44886569             mov      byte ptr [rbp + 0x69], r12b
0000000140cbb972  894564               mov      dword ptr [rbp + 0x64], eax
0000000140cbb975  e836b9feff           call     0x140ca72b0
0000000140cbb97a  f30f103d8e972c02     movss    xmm7, dword ptr [rip + 0x22c978e]
0000000140cbb982  4533ed               xor      r13d, r13d
0000000140cbb985  32db                 xor      bl, bl
0000000140cbb987  0f28f0               movaps   xmm6, xmm0
0000000140cbb98a  418bfd               mov      edi, r13d
0000000140cbb98d  4439aef8000000       cmp      dword ptr [rsi + 0xf8], r13d
0000000140cbb994  7e79                 jle      0x140cbba0f
0000000140cbb996  458bf5               mov      r14d, r13d
0000000140cbb999  0f1f8000000000       nop      dword ptr [rax]
0000000140cbb9a0  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbb9a7  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000140cbb9ac  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbb9b0  0fb6d3               movzx    edx, bl
0000000140cbb9b3  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbb9b8  488b01               mov      rax, qword ptr [rcx]
0000000140cbb9bb  4c8b5048             mov      r10, qword ptr [rax + 0x48]
0000000140cbb9bf  0fbe86d8000000       movsx    eax, byte ptr [rsi + 0xd8]
0000000140cbb9c6  660f6ec0             movd     xmm0, eax
0000000140cbb9ca  0fbe86d9000000       movsx    eax, byte ptr [rsi + 0xd9]
0000000140cbb9d1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cbb9d4  660f6ec8             movd     xmm1, eax
0000000140cbb9d8  488d4580             lea      rax, [rbp - 0x80]
0000000140cbb9dc  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cbb9df  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cbb9e4  f30f59c7             mulss    xmm0, xmm7
0000000140cbb9e8  f30f59cf             mulss    xmm1, xmm7
0000000140cbb9ec  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000140cbb9f2  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000140cbb9f8  41ffd2               call     r10
0000000140cbb9fb  0ad8                 or       bl, al
0000000140cbb9fd  4d8d7630             lea      r14, [r14 + 0x30]
0000000140cbba01  ffc7                 inc      edi
0000000140cbba03  3bbef8000000         cmp      edi, dword ptr [rsi + 0xf8]
0000000140cbba09  7c95                 jl       0x140cbb9a0
0000000140cbba0b  84db                 test     bl, bl
0000000140cbba0d  7545                 jne      0x140cbba54
0000000140cbba0f  0fbe86d8000000       movsx    eax, byte ptr [rsi + 0xd8]
0000000140cbba16  4c8d4d80             lea      r9, [rbp - 0x80]
0000000140cbba1a  4c8d442440           lea      r8, [rsp + 0x40]
0000000140cbba1f  488bce               mov      rcx, rsi
0000000140cbba22  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbba26  660f6ec0             movd     xmm0, eax
0000000140cbba2a  0fbe86d9000000       movsx    eax, byte ptr [rsi + 0xd9]
0000000140cbba31  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cbba34  660f6ec8             movd     xmm1, eax
0000000140cbba38  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cbba3b  f30f59c7             mulss    xmm0, xmm7
0000000140cbba3f  f30f59cf             mulss    xmm1, xmm7
0000000140cbba43  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000140cbba49  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000140cbba4f  e8dce5ffff           call     0x140cba030
0000000140cbba54  418bfd               mov      edi, r13d
0000000140cbba57  4439ae68070000       cmp      dword ptr [rsi + 0x768], r13d
0000000140cbba5e  7e79                 jle      0x140cbbad9
0000000140cbba60  4d8bf5               mov      r14, r13
0000000140cbba63  0f1f4000             nop      dword ptr [rax]
0000000140cbba67  660f1f840000000000   nop      word ptr [rax + rax]
0000000140cbba70  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbba77  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000140cbba7c  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbba80  0fb6d3               movzx    edx, bl
0000000140cbba83  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbba88  488b01               mov      rax, qword ptr [rcx]
0000000140cbba8b  4c8b5048             mov      r10, qword ptr [rax + 0x48]
0000000140cbba8f  0fbe86d8000000       movsx    eax, byte ptr [rsi + 0xd8]
0000000140cbba96  660f6ec0             movd     xmm0, eax
0000000140cbba9a  0fbe86d9000000       movsx    eax, byte ptr [rsi + 0xd9]
0000000140cbbaa1  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cbbaa4  660f6ec8             movd     xmm1, eax
0000000140cbbaa8  488d4580             lea      rax, [rbp - 0x80]
0000000140cbbaac  0f5bc9               cvtdq2ps xmm1, xmm1
0000000140cbbaaf  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cbbab4  f30f59c7             mulss    xmm0, xmm7
0000000140cbbab8  f30f59cf             mulss    xmm1, xmm7
0000000140cbbabc  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000140cbbac2  f30f114c2444         movss    dword ptr [rsp + 0x44], xmm1
0000000140cbbac8  41ffd2               call     r10
0000000140cbbacb  ffc7                 inc      edi
0000000140cbbacd  4d8d7640             lea      r14, [r14 + 0x40]
0000000140cbbad1  3bbe68070000         cmp      edi, dword ptr [rsi + 0x768]
0000000140cbbad7  7c97                 jl       0x140cbba70
0000000140cbbad9  0f28bc2440f90000     movaps   xmm7, xmmword ptr [rsp + 0xf940]
0000000140cbbae1  32db                 xor      bl, bl
0000000140cbbae3  418bfd               mov      edi, r13d
0000000140cbbae6  4439aef8000000       cmp      dword ptr [rsi + 0xf8], r13d
0000000140cbbaed  7e33                 jle      0x140cbbb22
0000000140cbbaef  4d8bf5               mov      r14, r13
0000000140cbbaf2  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbbaf9  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbafd  0f28de               movaps   xmm3, xmm6
0000000140cbbb00  0fb6d3               movzx    edx, bl
0000000140cbbb03  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbb08  488b01               mov      rax, qword ptr [rcx]
0000000140cbbb0b  ff5050               call     qword ptr [rax + 0x50]
0000000140cbbb0e  ffc7                 inc      edi
0000000140cbbb10  4d8d7630             lea      r14, [r14 + 0x30]
0000000140cbbb14  0ad8                 or       bl, al
0000000140cbbb16  3bbef8000000         cmp      edi, dword ptr [rsi + 0xf8]
0000000140cbbb1c  7cd4                 jl       0x140cbbaf2
0000000140cbbb1e  84db                 test     bl, bl
0000000140cbbb20  750f                 jne      0x140cbbb31
0000000140cbbb22  0f28d6               movaps   xmm2, xmm6
0000000140cbbb25  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbb29  488bce               mov      rcx, rsi
0000000140cbbb2c  e88f520000           call     0x140cc0dc0
0000000140cbbb31  418bfd               mov      edi, r13d
0000000140cbbb34  4439ae68070000       cmp      dword ptr [rsi + 0x768], r13d
0000000140cbbb3b  7e2d                 jle      0x140cbbb6a
0000000140cbbb3d  4d8bf5               mov      r14, r13
0000000140cbbb40  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbbb47  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbb4b  0f28de               movaps   xmm3, xmm6
0000000140cbbb4e  0fb6d3               movzx    edx, bl
0000000140cbbb51  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbb56  488b01               mov      rax, qword ptr [rcx]
0000000140cbbb59  ff5050               call     qword ptr [rax + 0x50]
0000000140cbbb5c  ffc7                 inc      edi
0000000140cbbb5e  4d8d7640             lea      r14, [r14 + 0x40]
0000000140cbbb62  3bbe68070000         cmp      edi, dword ptr [rsi + 0x768]
0000000140cbbb68  7cd6                 jl       0x140cbbb40
0000000140cbbb6a  32db                 xor      bl, bl
0000000140cbbb6c  418bfd               mov      edi, r13d
0000000140cbbb6f  4439aef8000000       cmp      dword ptr [rsi + 0xf8], r13d
0000000140cbbb76  7e38                 jle      0x140cbbbb0
0000000140cbbb78  4d8bf5               mov      r14, r13
0000000140cbbb7b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbb80  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbbb87  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbb8b  0f28de               movaps   xmm3, xmm6
0000000140cbbb8e  0fb6d3               movzx    edx, bl
0000000140cbbb91  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbb96  488b01               mov      rax, qword ptr [rcx]
0000000140cbbb99  ff5058               call     qword ptr [rax + 0x58]
0000000140cbbb9c  ffc7                 inc      edi
0000000140cbbb9e  4d8d7630             lea      r14, [r14 + 0x30]
0000000140cbbba2  0ad8                 or       bl, al
0000000140cbbba4  3bbef8000000         cmp      edi, dword ptr [rsi + 0xf8]
0000000140cbbbaa  7cd4                 jl       0x140cbbb80
0000000140cbbbac  84db                 test     bl, bl
0000000140cbbbae  757e                 jne      0x140cbbc2e
0000000140cbbbb0  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbbb4  488bce               mov      rcx, rsi
0000000140cbbbb7  e85464ffff           call     0x140cb2010
0000000140cbbbbc  f786d01000000c008000 test     dword ptr [rsi + 0x10d0], 0x80000c
0000000140cbbbc6  752a                 jne      0x140cbbbf2
0000000140cbbbc8  f30f1086fc050000     movss    xmm0, dword ptr [rsi + 0x5fc]
0000000140cbbbd0  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbbd4  f30f109ef8050000     movss    xmm3, dword ptr [rsi + 0x5f8]
0000000140cbbbdc  488bce               mov      rcx, rsi
0000000140cbbbdf  f30f1096f4050000     movss    xmm2, dword ptr [rsi + 0x5f4]
0000000140cbbbe7  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000140cbbbed  e8fe80ffff           call     0x140cb3cf0
0000000140cbbbf2  660f6f05f6a62e02     movdqa   xmm0, xmmword ptr [rip + 0x22ea6f6]
0000000140cbbbfa  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cbbbff  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbc03  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cbbc08  488bce               mov      rcx, rsi
0000000140cbbc0b  e84085ffff           call     0x140cb4150
0000000140cbbc10  4533c0               xor      r8d, r8d
0000000140cbbc13  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbc17  488bce               mov      rcx, rsi
0000000140cbbc1a  e82193ffff           call     0x140cb4f40
0000000140cbbc1f  0f28d6               movaps   xmm2, xmm6
0000000140cbbc22  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbc26  488bce               mov      rcx, rsi
0000000140cbbc29  e8d26effff           call     0x140cb2b00
0000000140cbbc2e  418bfd               mov      edi, r13d
0000000140cbbc31  4439ae68070000       cmp      dword ptr [rsi + 0x768], r13d
0000000140cbbc38  7e30                 jle      0x140cbbc6a
0000000140cbbc3a  4d8bf5               mov      r14, r13
0000000140cbbc3d  0f1f00               nop      dword ptr [rax]
0000000140cbbc40  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbbc47  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbc4b  0f28de               movaps   xmm3, xmm6
0000000140cbbc4e  0fb6d3               movzx    edx, bl
0000000140cbbc51  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbc56  488b01               mov      rax, qword ptr [rcx]
0000000140cbbc59  ff5058               call     qword ptr [rax + 0x58]
0000000140cbbc5c  ffc7                 inc      edi
0000000140cbbc5e  4d8d7640             lea      r14, [r14 + 0x40]
0000000140cbbc62  3bbe68070000         cmp      edi, dword ptr [rsi + 0x768]
0000000140cbbc68  7cd6                 jl       0x140cbbc40
0000000140cbbc6a  32db                 xor      bl, bl
0000000140cbbc6c  418bfd               mov      edi, r13d
0000000140cbbc6f  4439aef8000000       cmp      dword ptr [rsi + 0xf8], r13d
0000000140cbbc76  7e34                 jle      0x140cbbcac
0000000140cbbc78  4d8bf5               mov      r14, r13
0000000140cbbc7b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbc80  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbbc87  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbc8b  0f28de               movaps   xmm3, xmm6
0000000140cbbc8e  0fb6d3               movzx    edx, bl
0000000140cbbc91  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbc96  488b01               mov      rax, qword ptr [rcx]
0000000140cbbc99  ff5060               call     qword ptr [rax + 0x60]
0000000140cbbc9c  ffc7                 inc      edi
0000000140cbbc9e  4d8d7630             lea      r14, [r14 + 0x30]
0000000140cbbca2  0ad8                 or       bl, al
0000000140cbbca4  3bbef8000000         cmp      edi, dword ptr [rsi + 0xf8]
0000000140cbbcaa  7cd4                 jl       0x140cbbc80
0000000140cbbcac  418bfd               mov      edi, r13d
0000000140cbbcaf  4439ae68070000       cmp      dword ptr [rsi + 0x768], r13d
0000000140cbbcb6  7e32                 jle      0x140cbbcea
0000000140cbbcb8  4d8bf5               mov      r14, r13
0000000140cbbcbb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbcc0  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbbcc7  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbccb  0f28de               movaps   xmm3, xmm6
0000000140cbbcce  0fb6d3               movzx    edx, bl
0000000140cbbcd1  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbcd6  488b01               mov      rax, qword ptr [rcx]
0000000140cbbcd9  ff5060               call     qword ptr [rax + 0x60]
0000000140cbbcdc  ffc7                 inc      edi
0000000140cbbcde  4d8d7640             lea      r14, [r14 + 0x40]
0000000140cbbce2  3bbe68070000         cmp      edi, dword ptr [rsi + 0x768]
0000000140cbbce8  7cd6                 jl       0x140cbbcc0
0000000140cbbcea  32db                 xor      bl, bl
0000000140cbbcec  418bfd               mov      edi, r13d
0000000140cbbcef  4439aef8000000       cmp      dword ptr [rsi + 0xf8], r13d
0000000140cbbcf6  7e38                 jle      0x140cbbd30
0000000140cbbcf8  4d8bf5               mov      r14, r13
0000000140cbbcfb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbd00  488b86f0000000       mov      rax, qword ptr [rsi + 0xf0]
0000000140cbbd07  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbd0b  0f28de               movaps   xmm3, xmm6
0000000140cbbd0e  0fb6d3               movzx    edx, bl
0000000140cbbd11  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbd16  488b01               mov      rax, qword ptr [rcx]
0000000140cbbd19  ff5068               call     qword ptr [rax + 0x68]
0000000140cbbd1c  ffc7                 inc      edi
0000000140cbbd1e  4d8d7630             lea      r14, [r14 + 0x30]
0000000140cbbd22  0ad8                 or       bl, al
0000000140cbbd24  3bbef8000000         cmp      edi, dword ptr [rsi + 0xf8]
0000000140cbbd2a  7cd4                 jl       0x140cbbd00
0000000140cbbd2c  84db                 test     bl, bl
0000000140cbbd2e  750f                 jne      0x140cbbd3f
0000000140cbbd30  0f28d6               movaps   xmm2, xmm6
0000000140cbbd33  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbd37  488bce               mov      rcx, rsi
0000000140cbbd3a  e8e164ffff           call     0x140cb2220
0000000140cbbd3f  418bfd               mov      edi, r13d
0000000140cbbd42  4439ae68070000       cmp      dword ptr [rsi + 0x768], r13d
0000000140cbbd49  7e2f                 jle      0x140cbbd7a
0000000140cbbd4b  4d8bf5               mov      r14, r13
0000000140cbbd4e  6690                 nop      
0000000140cbbd50  488b8660070000       mov      rax, qword ptr [rsi + 0x760]
0000000140cbbd57  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cbbd5b  0f28de               movaps   xmm3, xmm6
0000000140cbbd5e  0fb6d3               movzx    edx, bl
0000000140cbbd61  498b4c0628           mov      rcx, qword ptr [r14 + rax + 0x28]
0000000140cbbd66  488b01               mov      rax, qword ptr [rcx]
0000000140cbbd69  ff5068               call     qword ptr [rax + 0x68]
0000000140cbbd6c  ffc7                 inc      edi
0000000140cbbd6e  4d8d7640             lea      r14, [r14 + 0x40]
0000000140cbbd72  3bbe68070000         cmp      edi, dword ptr [rsi + 0x768]
0000000140cbbd78  7cd6                 jl       0x140cbbd50
0000000140cbbd7a  4533c9               xor      r9d, r9d
0000000140cbbd7d  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cbbd81  410f28d0             movaps   xmm2, xmm8
0000000140cbbd85  488bce               mov      rcx, rsi
0000000140cbbd88  e8c33b0000           call     0x140cbf950
0000000140cbbd8d  440f28842430f90000   movaps   xmm8, xmmword ptr [rsp + 0xf930]
0000000140cbbd96  4584e4               test     r12b, r12b
0000000140cbbd99  4c8ba424a8f90000     mov      r12, qword ptr [rsp + 0xf9a8]
0000000140cbbda1  0f28b42450f90000     movaps   xmm6, xmmword ptr [rsp + 0xf950]
0000000140cbbda9  7508                 jne      0x140cbbdb3
0000000140cbbdab  488bce               mov      rcx, rsi
0000000140cbbdae  e88d540000           call     0x140cc1240
0000000140cbbdb3  488d9688060000       lea      rdx, [rsi + 0x688]
0000000140cbbdba  498bcf               mov      rcx, r15
0000000140cbbdbd  e8ee3efeff           call     0x140c9fcb0
0000000140cbbdc2  0f108640110000       movups   xmm0, xmmword ptr [rsi + 0x1140]
0000000140cbbdc9  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbbdce  488bce               mov      rcx, rsi
0000000140cbbdd1  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cbbdd6  e8759efeff           call     0x140ca5c50
0000000140cbbddb  4d8bc7               mov      r8, r15
0000000140cbbdde  488d542450           lea      rdx, [rsp + 0x50]
0000000140cbbde3  488bce               mov      rcx, rsi
0000000140cbbde6  e8c5b7feff           call     0x140ca75b0
0000000140cbbdeb  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cbbdf0  488d542450           lea      rdx, [rsp + 0x50]
0000000140cbbdf5  0f58442450           addps    xmm0, xmmword ptr [rsp + 0x50]
0000000140cbbdfa  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140cbbe01  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000140cbbe06  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000140cbbe0b  e8a0130002           call     0x142cbd1b0
0000000140cbbe10  488b06               mov      rax, qword ptr [rsi]
0000000140cbbe13  488bce               mov      rcx, rsi
0000000140cbbe16  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cbbe1c  488b9ef0000000       mov      rbx, qword ptr [rsi + 0xf0]
0000000140cbbe23  486386f8000000       movsxd   rax, dword ptr [rsi + 0xf8]
0000000140cbbe2a  4c8bbc2460f90000     mov      r15, qword ptr [rsp + 0xf960]
0000000140cbbe32  488d3c40             lea      rdi, [rax + rax*2]
0000000140cbbe36  48c1e704             shl      rdi, 4
0000000140cbbe3a  4803fb               add      rdi, rbx
0000000140cbbe3d  483bdf               cmp      rbx, rdi
0000000140cbbe40  7413                 je       0x140cbbe55
0000000140cbbe42  488b03               mov      rax, qword ptr [rbx]
0000000140cbbe45  33d2                 xor      edx, edx
0000000140cbbe47  488bcb               mov      rcx, rbx
0000000140cbbe4a  ff10                 call     qword ptr [rax]
0000000140cbbe4c  4883c330             add      rbx, 0x30
0000000140cbbe50  483bdf               cmp      rbx, rdi
0000000140cbbe53  75ed                 jne      0x140cbbe42
0000000140cbbe55  488b442470           mov      rax, qword ptr [rsp + 0x70]
0000000140cbbe5a  488d0ddf0e5d02       lea      rcx, [rip + 0x25d0edf]
0000000140cbbe61  44386dc0             cmp      byte ptr [rbp - 0x40], r13b
0000000140cbbe65  440fb675c2           movzx    r14d, byte ptr [rbp - 0x3e]
0000000140cbbe6a  4489aef8000000       mov      dword ptr [rsi + 0xf8], r13d
0000000140cbbe71  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cbbe74  0f1186d0000000       movups   xmmword ptr [rsi + 0xd0], xmm0
0000000140cbbe7b  8b4010               mov      eax, dword ptr [rax + 0x10]
0000000140cbbe7e  8986e0000000         mov      dword ptr [rsi + 0xe0], eax
0000000140cbbe84  488d4590             lea      rax, [rbp - 0x70]
0000000140cbbe88  480f44c1             cmove    rax, rcx
0000000140cbbe8c  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cbbe8f  0f1186c0190000       movups   xmmword ptr [rsi + 0x19c0], xmm0
0000000140cbbe96  0f1008               movups   xmm1, xmmword ptr [rax]
0000000140cbbe99  0f118ed0190000       movups   xmmword ptr [rsi + 0x19d0], xmm1
0000000140cbbea0  4584f6               test     r14b, r14b
0000000140cbbea3  0f85b7000000         jne      0x140cbbf60
0000000140cbbea9  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140cbbeb0  4885c9               test     rcx, rcx
0000000140cbbeb3  0f84b3000000         je       0x140cbbf6c
0000000140cbbeb9  488d85b0000000       lea      rax, [rbp + 0xb0]
0000000140cbbec0  48c785b802000010000000 mov      qword ptr [rbp + 0x2b8], 0x10
0000000140cbbecb  488d95b0000000       lea      rdx, [rbp + 0xb0]
0000000140cbbed2  488985b0020000       mov      qword ptr [rbp + 0x2b0], rax
0000000140cbbed9  e8d20f0002           call     0x142cbceb0
0000000140cbbede  8b85bc020000         mov      eax, dword ptr [rbp + 0x2bc]
0000000140cbbee4  418bfd               mov      edi, r13d
0000000140cbbee7  85c0                 test     eax, eax
0000000140cbbee9  7e4f                 jle      0x140cbbf3a
0000000140cbbeeb  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbef0  488b8db0020000       mov      rcx, qword ptr [rbp + 0x2b0]
0000000140cbbef7  4863df               movsxd   rbx, edi
0000000140cbbefa  48c1e305             shl      rbx, 5
0000000140cbbefe  488b4c0b14           mov      rcx, qword ptr [rbx + rcx + 0x14]
0000000140cbbf03  e818eaff01           call     0x142cba920
0000000140cbbf08  84c0                 test     al, al
0000000140cbbf0a  7415                 je       0x140cbbf21
0000000140cbbf0c  488b8db0020000       mov      rcx, qword ptr [rbp + 0x2b0]
0000000140cbbf13  488b4c0b14           mov      rcx, qword ptr [rbx + rcx + 0x14]
0000000140cbbf18  e893dfff01           call     0x142cb9eb0
0000000140cbbf1d  a804                 test     al, 4
0000000140cbbf1f  750e                 jne      0x140cbbf2f
0000000140cbbf21  8b85bc020000         mov      eax, dword ptr [rbp + 0x2bc]
0000000140cbbf27  ffc7                 inc      edi
0000000140cbbf29  3bf8                 cmp      edi, eax
0000000140cbbf2b  7cc3                 jl       0x140cbbef0
0000000140cbbf2d  eb09                 jmp      0x140cbbf38
0000000140cbbf2f  8b85bc020000         mov      eax, dword ptr [rbp + 0x2bc]
0000000140cbbf35  41b601               mov      r14b, 1
0000000140cbbf38  85c0                 test     eax, eax
0000000140cbbf3a  488b8db0020000       mov      rcx, qword ptr [rbp + 0x2b0]
0000000140cbbf41  0f9fc0               setg     al
0000000140cbbf44  8886821a0000         mov      byte ptr [rsi + 0x1a82], al
0000000140cbbf4a  488d85b0000000       lea      rax, [rbp + 0xb0]
0000000140cbbf51  483bc8               cmp      rcx, rax
0000000140cbbf54  7405                 je       0x140cbbf5b
0000000140cbbf56  e8a51fff01           call     0x142cadf00
0000000140cbbf5b  4584f6               test     r14b, r14b
0000000140cbbf5e  740c                 je       0x140cbbf6c
0000000140cbbf60  488b06               mov      rax, qword ptr [rsi]
0000000140cbbf63  488bce               mov      rcx, rsi
0000000140cbbf66  ff9090000000         call     qword ptr [rax + 0x90]
0000000140cbbf6c  418bfd               mov      edi, r13d
0000000140cbbf6f  4439adc8020000       cmp      dword ptr [rbp + 0x2c8], r13d
0000000140cbbf76  7e35                 jle      0x140cbbfad
0000000140cbbf78  498bdd               mov      rbx, r13
0000000140cbbf7b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cbbf80  488b8dc0020000       mov      rcx, qword ptr [rbp + 0x2c0]
0000000140cbbf87  488d542470           lea      rdx, [rsp + 0x70]
0000000140cbbf8c  0f10440b10           movups   xmm0, xmmword ptr [rbx + rcx + 0x10]
0000000140cbbf91  488b0c0b             mov      rcx, qword ptr [rbx + rcx]
0000000140cbbf95  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000140cbbf9a  e811120002           call     0x142cbd1b0
0000000140cbbf9f  ffc7                 inc      edi
0000000140cbbfa1  488d5b20             lea      rbx, [rbx + 0x20]
0000000140cbbfa5  3bbdc8020000         cmp      edi, dword ptr [rbp + 0x2c8]
0000000140cbbfab  7cd3                 jl       0x140cbbf80
0000000140cbbfad  488b95c0020000       mov      rdx, qword ptr [rbp + 0x2c0]
0000000140cbbfb4  4885d2               test     rdx, rdx
0000000140cbbfb7  7426                 je       0x140cbbfdf
0000000140cbbfb9  4439adcc020000       cmp      dword ptr [rbp + 0x2cc], r13d
0000000140cbbfc0  7c1d                 jl       0x140cbbfdf
0000000140cbbfc2  488d0d4f5dd402       lea      rcx, [rip + 0x2d45d4f]
0000000140cbbfc9  e8c2c18bff           call     0x140578190
0000000140cbbfce  81a5cc02000000000080 and      dword ptr [rbp + 0x2cc], 0x80000000
0000000140cbbfd8  4c89adc0020000       mov      qword ptr [rbp + 0x2c0], r13
0000000140cbbfdf  488b9510f70000       mov      rdx, qword ptr [rbp + 0xf710]
0000000140cbbfe6  4489adc8020000       mov      dword ptr [rbp + 0x2c8], r13d
0000000140cbbfed  4885d2               test     rdx, rdx
0000000140cbbff0  7426                 je       0x140cbc018
0000000140cbbff2  4439ad1cf70000       cmp      dword ptr [rbp + 0xf71c], r13d
0000000140cbbff9  7c1d                 jl       0x140cbc018
0000000140cbbffb  488d0d165dd402       lea      rcx, [rip + 0x2d45d16]
0000000140cbc002  e889c18bff           call     0x140578190
0000000140cbc007  81a51cf7000000000080 and      dword ptr [rbp + 0xf71c], 0x80000000
0000000140cbc011  4c89ad10f70000       mov      qword ptr [rbp + 0xf710], r13
0000000140cbc018  488d8dd0060000       lea      rcx, [rbp + 0x6d0]
0000000140cbc01f  4489ad18f70000       mov      dword ptr [rbp + 0xf718], r13d
0000000140cbc026  e8d5db0200           call     0x140ce9c00
0000000140cbc02b  4c8bac2468f90000     mov      r13, qword ptr [rsp + 0xf968]
0000000140cbc033  488b8d20f80000       mov      rcx, qword ptr [rbp + 0xf820]
0000000140cbc03a  4833cc               xor      rcx, rsp
0000000140cbc03d  e8fe7ca001           call     0x1426c3d40
0000000140cbc042  4881c470f90000       add      rsp, 0xf970
0000000140cbc049  415e                 pop      r14
0000000140cbc04b  5f                   pop      rdi
0000000140cbc04c  5e                   pop      rsi
0000000140cbc04d  5b                   pop      rbx
0000000140cbc04e  5d                   pop      rbp
0000000140cbc04f  c3                   ret      
