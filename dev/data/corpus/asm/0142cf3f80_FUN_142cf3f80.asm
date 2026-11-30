; 0x142cf3f80..0x142cf4d77 linear .pdata disassembly
0000000142cf3f80  4055                 push     rbp
0000000142cf3f82  53                   push     rbx
0000000142cf3f83  56                   push     rsi
0000000142cf3f84  4156                 push     r14
0000000142cf3f86  488dac24e8fbffff     lea      rbp, [rsp - 0x418]
0000000142cf3f8e  4881ec18050000       sub      rsp, 0x518
0000000142cf3f95  488b05a41fdd00       mov      rax, qword ptr [rip + 0xdd1fa4]
0000000142cf3f9c  4833c4               xor      rax, rsp
0000000142cf3f9f  48898550030000       mov      qword ptr [rbp + 0x350], rax
0000000142cf3fa6  833901               cmp      dword ptr [rcx], 1
0000000142cf3fa9  498bf0               mov      rsi, r8
0000000142cf3fac  4c89442470           mov      qword ptr [rsp + 0x70], r8
0000000142cf3fb1  488bda               mov      rbx, rdx
0000000142cf3fb4  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000142cf3fb9  4c8bf1               mov      r14, rcx
0000000142cf3fbc  48894c2440           mov      qword ptr [rsp + 0x40], rcx
0000000142cf3fc1  0f85c7000000         jne      0x142cf408e
0000000142cf3fc7  410f104010           movups   xmm0, xmmword ptr [r8 + 0x10]
0000000142cf3fcc  488d55b0             lea      rdx, [rbp - 0x50]
0000000142cf3fd0  488b4910             mov      rcx, qword ptr [rcx + 0x10]
0000000142cf3fd4  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cf3fd8  e88312fcff           call     0x142cb5260
0000000142cf3fdd  f30f104e20           movss    xmm1, dword ptr [rsi + 0x20]
0000000142cf3fe2  488d8540020000       lea      rax, [rbp + 0x240]
0000000142cf3fe9  410fb74e04           movzx    ecx, word ptr [r14 + 4]
0000000142cf3fee  41b903000000         mov      r9d, 3
0000000142cf3ff4  48898540030000       mov      qword ptr [rbp + 0x340], rax
0000000142cf3ffb  41b808000000         mov      r8d, 8
0000000142cf4001  498b4610             mov      rax, qword ptr [r14 + 0x10]
0000000142cf4005  48898540020000       mov      qword ptr [rbp + 0x240], rax
0000000142cf400c  488d8540020000       lea      rax, [rbp + 0x240]
0000000142cf4013  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cf4018  c744242001000000     mov      dword ptr [rsp + 0x20], 1
0000000142cf4020  c7854803000020000000 mov      dword ptr [rbp + 0x348], 0x20
0000000142cf402a  c7854c03000001000000 mov      dword ptr [rbp + 0x34c], 1
0000000142cf4034  e8970cfdff           call     0x142cc4cd0
0000000142cf4039  498b4e10             mov      rcx, qword ptr [r14 + 0x10]
0000000142cf403d  488d9320060000       lea      rdx, [rbx + 0x620]
0000000142cf4044  4c8d4210             lea      r8, [rdx + 0x10]
0000000142cf4048  e8a307fcff           call     0x142cb47f0
0000000142cf404d  498b4e10             mov      rcx, qword ptr [r14 + 0x10]
0000000142cf4051  e8ea00fcff           call     0x142cb4140
0000000142cf4056  0f118340060000       movups   xmmword ptr [rbx + 0x640], xmm0
0000000142cf405d  498b4e10             mov      rcx, qword ptr [r14 + 0x10]
0000000142cf4061  e89afcfbff           call     0x142cb3d00
0000000142cf4066  488b8d40030000       mov      rcx, qword ptr [rbp + 0x340]
0000000142cf406d  488d8540020000       lea      rax, [rbp + 0x240]
0000000142cf4074  0f118350060000       movups   xmmword ptr [rbx + 0x650], xmm0
0000000142cf407b  483bc8               cmp      rcx, rax
0000000142cf407e  0f84d70c0000         je       0x142cf4d5b
0000000142cf4084  e8779efbff           call     0x142cadf00
0000000142cf4089  e9cd0c0000           jmp      0x142cf4d5b
0000000142cf408e  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000142cf4092  4889bc2458050000     mov      qword ptr [rsp + 0x558], rdi
0000000142cf409a  4c89a42410050000     mov      qword ptr [rsp + 0x510], r12
0000000142cf40a2  4c89bc2400050000     mov      qword ptr [rsp + 0x500], r15
0000000142cf40aa  0f29bc24e0040000     movaps   xmmword ptr [rsp + 0x4e0], xmm7
0000000142cf40b2  e8390ffeff           call     0x142cd4ff0
0000000142cf40b7  4533ff               xor      r15d, r15d
0000000142cf40ba  0f118320060000       movups   xmmword ptr [rbx + 0x620], xmm0
0000000142cf40c1  4c89bb60060000       mov      qword ptr [rbx + 0x660], r15
0000000142cf40c8  0f28f8               movaps   xmm7, xmm0
0000000142cf40cb  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000142cf40cf  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cf40d3  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000142cf40d8  e81310feff           call     0x142cd50f0
0000000142cf40dd  0f118330060000       movups   xmmword ptr [rbx + 0x630], xmm0
0000000142cf40e4  488d3d15692800       lea      rdi, [rip + 0x286915]
0000000142cf40eb  0f28050e092900       movaps   xmm0, xmmword ptr [rip + 0x29090e]
0000000142cf40f2  0f118340060000       movups   xmmword ptr [rbx + 0x640], xmm0
0000000142cf40f9  0f280d00092900       movaps   xmm1, xmmword ptr [rip + 0x290900]
0000000142cf4100  0f118b50060000       movups   xmmword ptr [rbx + 0x650], xmm1
0000000142cf4107  4489bb0c020000       mov      dword ptr [rbx + 0x20c], r15d
0000000142cf410e  4439bb08020000       cmp      dword ptr [rbx + 0x208], r15d
0000000142cf4115  7d3d                 jge      0x142cf4154
0000000142cf4117  488b8b00020000       mov      rcx, qword ptr [rbx + 0x200]
0000000142cf411e  4489bb08020000       mov      dword ptr [rbx + 0x208], r15d
0000000142cf4125  483bcb               cmp      rcx, rbx
0000000142cf4128  7405                 je       0x142cf412f
0000000142cf412a  e8d19dfbff           call     0x142cadf00
0000000142cf412f  8b8b08020000         mov      ecx, dword ptr [rbx + 0x208]
0000000142cf4135  4533c9               xor      r9d, r9d
0000000142cf4138  c1e105               shl      ecx, 5
0000000142cf413b  4c8bc7               mov      r8, rdi
0000000142cf413e  ba10000000           mov      edx, 0x10
0000000142cf4143  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf4148  e8939dfbff           call     0x142cadee0
0000000142cf414d  48898300020000       mov      qword ptr [rbx + 0x200], rax
0000000142cf4154  4c8da310020000       lea      r12, [rbx + 0x210]
0000000142cf415b  4c8965b0             mov      qword ptr [rbp - 0x50], r12
0000000142cf415f  4589bc240c040000     mov      dword ptr [r12 + 0x40c], r15d
0000000142cf4167  4539bc2408040000     cmp      dword ptr [r12 + 0x408], r15d
0000000142cf416f  7d42                 jge      0x142cf41b3
0000000142cf4171  498b8c2400040000     mov      rcx, qword ptr [r12 + 0x400]
0000000142cf4179  4589bc2408040000     mov      dword ptr [r12 + 0x408], r15d
0000000142cf4181  493bcc               cmp      rcx, r12
0000000142cf4184  7405                 je       0x142cf418b
0000000142cf4186  e8759dfbff           call     0x142cadf00
0000000142cf418b  418b8c2408040000     mov      ecx, dword ptr [r12 + 0x408]
0000000142cf4193  4533c9               xor      r9d, r9d
0000000142cf4196  c1e105               shl      ecx, 5
0000000142cf4199  4c8bc7               mov      r8, rdi
0000000142cf419c  ba10000000           mov      edx, 0x10
0000000142cf41a1  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf41a6  e8359dfbff           call     0x142cadee0
0000000142cf41ab  4989842400040000     mov      qword ptr [r12 + 0x400], rax
0000000142cf41b3  0f105610             movups   xmm2, xmmword ptr [rsi + 0x10]
0000000142cf41b7  0f28ca               movaps   xmm1, xmm2
0000000142cf41ba  0f540dcff03800       andps    xmm1, xmmword ptr [rip + 0x38f0cf]
0000000142cf41c1  0fc20dc7f0380000     cmpeqps  xmm1, xmmword ptr [rip + 0x38f0c7]
0000000142cf41c9  0f50c1               movmskps eax, xmm1
0000000142cf41cc  a807                 test     al, 7
0000000142cf41ce  0f85670b0000         jne      0x142cf4d3b
0000000142cf41d4  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000142cf41d8  4c89ac2408050000     mov      qword ptr [rsp + 0x508], r13
0000000142cf41e0  0f29b424f0040000     movaps   xmmword ptr [rsp + 0x4f0], xmm6
0000000142cf41e8  f30f107628           movss    xmm6, dword ptr [rsi + 0x28]
0000000142cf41ed  440f299424b0040000   movaps   xmmword ptr [rsp + 0x4b0], xmm10
0000000142cf41f6  440f299c24a0040000   movaps   xmmword ptr [rsp + 0x4a0], xmm11
0000000142cf41ff  440f29ac2480040000   movaps   xmmword ptr [rsp + 0x480], xmm13
0000000142cf4208  f3440f106e20         movss    xmm13, dword ptr [rsi + 0x20]
0000000142cf420e  450fc6ed00           shufps   xmm13, xmm13, 0
0000000142cf4213  440f59ea             mulps    xmm13, xmm2
0000000142cf4217  440f29b42470040000   movaps   xmmword ptr [rsp + 0x470], xmm14
0000000142cf4220  440f28f6             movaps   xmm14, xmm6
0000000142cf4224  450fc6f600           shufps   xmm14, xmm14, 0
0000000142cf4229  440f58ef             addps    xmm13, xmm7
0000000142cf422d  440f582e             addps    xmm13, xmmword ptr [rsi]
0000000142cf4231  e83a0ffeff           call     0x142cd5170
0000000142cf4236  f3440f105624         movss    xmm10, dword ptr [rsi + 0x24]
0000000142cf423c  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000142cf4240  450fc6d200           shufps   xmm10, xmm10, 0
0000000142cf4245  6689442432           mov      word ptr [rsp + 0x32], ax
0000000142cf424a  e8210efeff           call     0x142cd5070
0000000142cf424f  4d8d6e40             lea      r13, [r14 + 0x40]
0000000142cf4253  6689442434           mov      word ptr [rsp + 0x34], ax
0000000142cf4258  4589bd0c040000       mov      dword ptr [r13 + 0x40c], r15d
0000000142cf425f  4539bd08040000       cmp      dword ptr [r13 + 0x408], r15d
0000000142cf4266  7d3e                 jge      0x142cf42a6
0000000142cf4268  498b8d00040000       mov      rcx, qword ptr [r13 + 0x400]
0000000142cf426f  4589bd08040000       mov      dword ptr [r13 + 0x408], r15d
0000000142cf4276  493bcd               cmp      rcx, r13
0000000142cf4279  7405                 je       0x142cf4280
0000000142cf427b  e8809cfbff           call     0x142cadf00
0000000142cf4280  418b8d08040000       mov      ecx, dword ptr [r13 + 0x408]
0000000142cf4287  4533c9               xor      r9d, r9d
0000000142cf428a  c1e106               shl      ecx, 6
0000000142cf428d  4c8bc7               mov      r8, rdi
0000000142cf4290  ba10000000           mov      edx, 0x10
0000000142cf4295  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf429a  e8419cfbff           call     0x142cadee0
0000000142cf429f  49898500040000       mov      qword ptr [r13 + 0x400], rax
0000000142cf42a6  488d4530             lea      rax, [rbp + 0x30]
0000000142cf42aa  49637e34             movsxd   rdi, dword ptr [r14 + 0x34]
0000000142cf42ae  418bd7               mov      edx, r15d
0000000142cf42b1  48898530020000       mov      qword ptr [rbp + 0x230], rax
0000000142cf42b8  440f28df             movaps   xmm11, xmm7
0000000142cf42bc  89542438             mov      dword ptr [rsp + 0x38], edx
0000000142cf42c0  48897c2478           mov      qword ptr [rsp + 0x78], rdi
0000000142cf42c5  48c7853802000010000000 mov      qword ptr [rbp + 0x238], 0x10
0000000142cf42d0  44397e2c             cmp      dword ptr [rsi + 0x2c], r15d
0000000142cf42d4  0f8e47070000         jle      0x142cf4a21
0000000142cf42da  440f298424d0040000   movaps   xmmword ptr [rsp + 0x4d0], xmm8
0000000142cf42e3  440f298c24c0040000   movaps   xmmword ptr [rsp + 0x4c0], xmm9
0000000142cf42ec  440f29a42490040000   movaps   xmmword ptr [rsp + 0x490], xmm12
0000000142cf42f5  66440f6f25a2d42800   movdqa   xmm12, xmmword ptr [rip + 0x28d4a2]
0000000142cf42fe  440f29bc2460040000   movaps   xmmword ptr [rsp + 0x460], xmm15
0000000142cf4307  f30f59f6             mulss    xmm6, xmm6
0000000142cf430b  440f28fe             movaps   xmm15, xmm6
0000000142cf430f  450fc6ff00           shufps   xmm15, xmm15, 0
0000000142cf4314  0f1f4000             nop      dword ptr [rax]
0000000142cf4318  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf4320  4183bd0804000000     cmp      dword ptr [r13 + 0x408], 0
0000000142cf4328  4589bd0c040000       mov      dword ptr [r13 + 0x40c], r15d
0000000142cf432f  7d47                 jge      0x142cf4378
0000000142cf4331  498b8d00040000       mov      rcx, qword ptr [r13 + 0x400]
0000000142cf4338  4589bd08040000       mov      dword ptr [r13 + 0x408], r15d
0000000142cf433f  493bcd               cmp      rcx, r13
0000000142cf4342  7405                 je       0x142cf4349
0000000142cf4344  e8b79bfbff           call     0x142cadf00
0000000142cf4349  418b8d08040000       mov      ecx, dword ptr [r13 + 0x408]
0000000142cf4350  488d35a9662800       lea      rsi, [rip + 0x2866a9]
0000000142cf4357  c1e106               shl      ecx, 6
0000000142cf435a  4c8bc6               mov      r8, rsi
0000000142cf435d  4533c9               xor      r9d, r9d
0000000142cf4360  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf4365  ba10000000           mov      edx, 0x10
0000000142cf436a  e8719bfbff           call     0x142cadee0
0000000142cf436f  49898500040000       mov      qword ptr [r13 + 0x400], rax
0000000142cf4376  eb07                 jmp      0x142cf437f
0000000142cf4378  488d3581662800       lea      rsi, [rip + 0x286681]
0000000142cf437f  83bd3802000000       cmp      dword ptr [rbp + 0x238], 0
0000000142cf4386  4489bd3c020000       mov      dword ptr [rbp + 0x23c], r15d
0000000142cf438d  7d46                 jge      0x142cf43d5
0000000142cf438f  488b8530020000       mov      rax, qword ptr [rbp + 0x230]
0000000142cf4396  488d5530             lea      rdx, [rbp + 0x30]
0000000142cf439a  418bcf               mov      ecx, r15d
0000000142cf439d  898d38020000         mov      dword ptr [rbp + 0x238], ecx
0000000142cf43a3  483bc2               cmp      rax, rdx
0000000142cf43a6  740e                 je       0x142cf43b6
0000000142cf43a8  488bc8               mov      rcx, rax
0000000142cf43ab  e8509bfbff           call     0x142cadf00
0000000142cf43b0  8b8d38020000         mov      ecx, dword ptr [rbp + 0x238]
0000000142cf43b6  c1e105               shl      ecx, 5
0000000142cf43b9  4533c9               xor      r9d, r9d
0000000142cf43bc  4c8bc6               mov      r8, rsi
0000000142cf43bf  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cf43c4  ba10000000           mov      edx, 0x10
0000000142cf43c9  e8129bfbff           call     0x142cadee0
0000000142cf43ce  48898530020000       mov      qword ptr [rbp + 0x230], rax
0000000142cf43d5  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000142cf43d9  e8b209feff           call     0x142cd4d90
0000000142cf43de  4c897c2460           mov      qword ptr [rsp + 0x60], r15
0000000142cf43e3  498bf7               mov      rsi, r15
0000000142cf43e6  4885ff               test     rdi, rdi
0000000142cf43e9  0f8e2d040000         jle      0x142cf481c
0000000142cf43ef  90                   nop      
0000000142cf43f0  4d8b7628             mov      r14, qword ptr [r14 + 0x28]
0000000142cf43f4  4d8b34f6             mov      r14, qword ptr [r14 + rsi*8]
0000000142cf43f8  498bce               mov      rcx, r14
0000000142cf43fb  4c8975a0             mov      qword ptr [rbp - 0x60], r14
0000000142cf43ff  e85c6efcff           call     0x142cbb260
0000000142cf4404  498bce               mov      rcx, r14
0000000142cf4407  440fb6e0             movzx    r12d, al
0000000142cf440b  e85059fcff           call     0x142cb9d60
0000000142cf4410  488bc8               mov      rcx, rax
0000000142cf4413  488bf8               mov      rdi, rax
0000000142cf4416  48c1e930             shr      rcx, 0x30
0000000142cf441a  81f9ffff0000         cmp      ecx, 0xffff
0000000142cf4420  7512                 jne      0x142cf4434
0000000142cf4422  83ffff               cmp      edi, -1
0000000142cf4425  750d                 jne      0x142cf4434
0000000142cf4427  48c1e820             shr      rax, 0x20
0000000142cf442b  6685c0               test     ax, ax
0000000142cf442e  0f84c2030000         je       0x142cf47f6
0000000142cf4434  488bcf               mov      rcx, rdi
0000000142cf4437  e8f412fdff           call     0x142cc5730
0000000142cf443c  488bcf               mov      rcx, rdi
0000000142cf443f  488bd8               mov      rbx, rax
0000000142cf4442  e89913fdff           call     0x142cc57e0
0000000142cf4447  488bf0               mov      rsi, rax
0000000142cf444a  488bc3               mov      rax, rbx
0000000142cf444d  48c1e830             shr      rax, 0x30
0000000142cf4451  663945a6             cmp      word ptr [rbp - 0x5a], ax
0000000142cf4455  7520                 jne      0x142cf4477
0000000142cf4457  443bf3               cmp      r14d, ebx
0000000142cf445a  751b                 jne      0x142cf4477
0000000142cf445c  488bc3               mov      rax, rbx
0000000142cf445f  48c1e820             shr      rax, 0x20
0000000142cf4463  663945a4             cmp      word ptr [rbp - 0x5c], ax
0000000142cf4467  750e                 jne      0x142cf4477
0000000142cf4469  450f28cc             movaps   xmm9, xmm12
0000000142cf446d  440f570dab683700     xorps    xmm9, xmmword ptr [rip + 0x3768ab]
0000000142cf4475  eb0b                 jmp      0x142cf4482
0000000142cf4477  440f280da1683700     movaps   xmm9, xmmword ptr [rip + 0x3768a1]
0000000142cf447f  488bf3               mov      rsi, rbx
0000000142cf4482  488bce               mov      rcx, rsi
0000000142cf4485  e8965ffcff           call     0x142cba420
0000000142cf448a  32db                 xor      bl, bl
0000000142cf448c  885c2430             mov      byte ptr [rsp + 0x30], bl
0000000142cf4490  885c2431             mov      byte ptr [rsp + 0x31], bl
0000000142cf4494  3c02                 cmp      al, 2
0000000142cf4496  7550                 jne      0x142cf44e8
0000000142cf4498  66837c2432ff         cmp      word ptr [rsp + 0x32], -1
0000000142cf449e  c644243101           mov      byte ptr [rsp + 0x31], 1
0000000142cf44a3  741c                 je       0x142cf44c1
0000000142cf44a5  488bce               mov      rcx, rsi
0000000142cf44a8  e8b35efcff           call     0x142cba360
0000000142cf44ad  488bc8               mov      rcx, rax
0000000142cf44b0  e8bb0cfeff           call     0x142cd5170
0000000142cf44b5  663b442432           cmp      ax, word ptr [rsp + 0x32]
0000000142cf44ba  0f94c3               sete     bl
0000000142cf44bd  885c2430             mov      byte ptr [rsp + 0x30], bl
0000000142cf44c1  488bce               mov      rcx, rsi
0000000142cf44c4  e8975efcff           call     0x142cba360
0000000142cf44c9  488bc8               mov      rcx, rax
0000000142cf44cc  e89f0bfeff           call     0x142cd5070
0000000142cf44d1  663b442434           cmp      ax, word ptr [rsp + 0x34]
0000000142cf44d6  7d10                 jge      0x142cf44e8
0000000142cf44d8  488bd7               mov      rdx, rdi
0000000142cf44db  498bce               mov      rcx, r14
0000000142cf44de  e89d5cfcff           call     0x142cba180
0000000142cf44e3  e928ffffff           jmp      0x142cf4410
0000000142cf44e8  488bcf               mov      rcx, rdi
0000000142cf44eb  e83014fdff           call     0x142cc5920
0000000142cf44f0  89442448             mov      dword ptr [rsp + 0x48], eax
0000000142cf44f4  85c0                 test     eax, eax
0000000142cf44f6  0f8ee7020000         jle      0x142cf47e3
0000000142cf44fc  0f1f4000             nop      dword ptr [rax]
0000000142cf4500  418bd7               mov      edx, r15d
0000000142cf4503  488bcf               mov      rcx, rdi
0000000142cf4506  e88513fdff           call     0x142cc5890
0000000142cf450b  41b801000000         mov      r8d, 1
0000000142cf4511  4c8bc8               mov      r9, rax
0000000142cf4514  480fbf90f6000000     movsx    rdx, word ptr [rax + 0xf6]
0000000142cf451c  440f1080c0000000     movups   xmm8, xmmword ptr [rax + 0xc0]
0000000142cf4524  f30f105818           movss    xmm3, dword ptr [rax + 0x18]
0000000142cf4529  450f59c1             mulps    xmm8, xmm9
0000000142cf452d  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf4531  493bd0               cmp      rdx, r8
0000000142cf4534  0f8e91000000         jle      0x142cf45cb
0000000142cf453a  4883fa05             cmp      rdx, 5
0000000142cf453e  7c64                 jl       0x142cf45a4
0000000142cf4540  488d4afb             lea      rcx, [rdx - 5]
0000000142cf4544  4883c078             add      rax, 0x78
0000000142cf4548  48c1e902             shr      rcx, 2
0000000142cf454c  48ffc1               inc      rcx
0000000142cf454f  4c8d048d01000000     lea      r8, [rcx*4 + 1]
0000000142cf4557  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf4560  f30f1040d0           movss    xmm0, dword ptr [rax - 0x30]
0000000142cf4565  f30f1008             movss    xmm1, dword ptr [rax]
0000000142cf4569  488d80c0000000       lea      rax, [rax + 0xc0]
0000000142cf4570  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf4574  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf4578  0f5dd8               minps    xmm3, xmm0
0000000142cf457b  f30f108070ffffff     movss    xmm0, dword ptr [rax - 0x90]
0000000142cf4583  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf4587  0f5dd9               minps    xmm3, xmm1
0000000142cf458a  f30f1048a0           movss    xmm1, dword ptr [rax - 0x60]
0000000142cf458f  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cf4593  0f5dd8               minps    xmm3, xmm0
0000000142cf4596  0f5dd9               minps    xmm3, xmm1
0000000142cf4599  4883e901             sub      rcx, 1
0000000142cf459d  75c1                 jne      0x142cf4560
0000000142cf459f  4c3bc2               cmp      r8, rdx
0000000142cf45a2  7d27                 jge      0x142cf45cb
0000000142cf45a4  4b8d0c40             lea      rcx, [r8 + r8*2]
0000000142cf45a8  48c1e104             shl      rcx, 4
0000000142cf45ac  4883c118             add      rcx, 0x18
0000000142cf45b0  4903c9               add      rcx, r9
0000000142cf45b3  492bd0               sub      rdx, r8
0000000142cf45b6  f30f1001             movss    xmm0, dword ptr [rcx]
0000000142cf45ba  488d4930             lea      rcx, [rcx + 0x30]
0000000142cf45be  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf45c2  0f5dd8               minps    xmm3, xmm0
0000000142cf45c5  4883ea01             sub      rdx, 1
0000000142cf45c9  75eb                 jne      0x142cf45b6
0000000142cf45cb  410f28d0             movaps   xmm2, xmm8
0000000142cf45cf  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000142cf45d4  410f59d3             mulps    xmm2, xmm11
0000000142cf45d8  0f28ca               movaps   xmm1, xmm2
0000000142cf45db  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cf45df  f30f58d1             addss    xmm2, xmm1
0000000142cf45e3  0f28c1               movaps   xmm0, xmm1
0000000142cf45e6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cf45ea  f30f58d0             addss    xmm2, xmm0
0000000142cf45ee  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cf45f2  0f5cd3               subps    xmm2, xmm3
0000000142cf45f5  f3440f10c2           movss    xmm8, xmm2
0000000142cf45fa  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000142cf45ff  84db                 test     bl, bl
0000000142cf4601  7511                 jne      0x142cf4614
0000000142cf4603  4584e4               test     r12b, r12b
0000000142cf4606  740c                 je       0x142cf4614
0000000142cf4608  0f283df1032900       movaps   xmm7, xmmword ptr [rip + 0x2903f1]
0000000142cf460f  885d20               mov      byte ptr [rbp + 0x20], bl
0000000142cf4612  eb1d                 jmp      0x142cf4631
0000000142cf4614  0f283de5032900       movaps   xmm7, xmmword ptr [rip + 0x2903e5]
0000000142cf461b  c6452001             mov      byte ptr [rbp + 0x20], 1
0000000142cf461f  84db                 test     bl, bl
0000000142cf4621  7406                 je       0x142cf4629
0000000142cf4623  410f28f2             movaps   xmm6, xmm10
0000000142cf4627  eb17                 jmp      0x142cf4640
0000000142cf4629  498bce               mov      rcx, r14
0000000142cf462c  4584e4               test     r12b, r12b
0000000142cf462f  7403                 je       0x142cf4634
0000000142cf4631  488bce               mov      rcx, rsi
0000000142cf4634  e88753fcff           call     0x142cb99c0
0000000142cf4639  0f28f0               movaps   xmm6, xmm0
0000000142cf463c  0fc6f600             shufps   xmm6, xmm6, 0
0000000142cf4640  418b8d08040000       mov      ecx, dword ptr [r13 + 0x408]
0000000142cf4647  41398d0c040000       cmp      dword ptr [r13 + 0x40c], ecx
0000000142cf464e  7563                 jne      0x142cf46b3
0000000142cf4650  8d0409               lea      eax, [rcx + rcx]
0000000142cf4653  4533c9               xor      r9d, r9d
0000000142cf4656  41898508040000       mov      dword ptr [r13 + 0x408], eax
0000000142cf465d  ba10000000           mov      edx, 0x10
0000000142cf4662  488d0597632800       lea      rax, [rip + 0x286397]
0000000142cf4669  c1e107               shl      ecx, 7
0000000142cf466c  4c8bc0               mov      r8, rax
0000000142cf466f  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf4674  e86798fbff           call     0x142cadee0
0000000142cf4679  4d63850c040000       movsxd   r8, dword ptr [r13 + 0x40c]
0000000142cf4680  488bc8               mov      rcx, rax
0000000142cf4683  498b9500040000       mov      rdx, qword ptr [r13 + 0x400]
0000000142cf468a  488bd8               mov      rbx, rax
0000000142cf468d  49c1e006             shl      r8, 6
0000000142cf4691  e81a9c2000           call     0x142efe2b0
0000000142cf4696  498b8d00040000       mov      rcx, qword ptr [r13 + 0x400]
0000000142cf469d  493bcd               cmp      rcx, r13
0000000142cf46a0  7405                 je       0x142cf46a7
0000000142cf46a2  e85998fbff           call     0x142cadf00
0000000142cf46a7  49899d00040000       mov      qword ptr [r13 + 0x400], rbx
0000000142cf46ae  0fb65c2430           movzx    ebx, byte ptr [rsp + 0x30]
0000000142cf46b3  49638d0c040000       movsxd   rcx, dword ptr [r13 + 0x40c]
0000000142cf46ba  410f28c8             movaps   xmm1, xmm8
0000000142cf46be  498b8500040000       mov      rax, qword ptr [r13 + 0x400]
0000000142cf46c5  0f284520             movaps   xmm0, xmmword ptr [rbp + 0x20]
0000000142cf46c9  48c1e106             shl      rcx, 6
0000000142cf46cd  410fc6c8aa           shufps   xmm1, xmm8, 0xaa
0000000142cf46d2  f3440f114580         movss    dword ptr [rbp - 0x80], xmm8
0000000142cf46d8  f30f114d88           movss    dword ptr [rbp - 0x78], xmm1
0000000142cf46dd  440f110401           movups   xmmword ptr [rcx + rax], xmm8
0000000142cf46e2  0f11740110           movups   xmmword ptr [rcx + rax + 0x10], xmm6
0000000142cf46e7  0f117c0120           movups   xmmword ptr [rcx + rax + 0x20], xmm7
0000000142cf46ec  0f11440130           movups   xmmword ptr [rcx + rax + 0x30], xmm0
0000000142cf46f1  410f28c0             movaps   xmm0, xmm8
0000000142cf46f5  41ff850c040000       inc      dword ptr [r13 + 0x40c]
0000000142cf46fc  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142cf4701  450fc6c0ff           shufps   xmm8, xmm8, 0xff
0000000142cf4706  f3440f11458c         movss    dword ptr [rbp - 0x74], xmm8
0000000142cf470c  f30f114584           movss    dword ptr [rbp - 0x7c], xmm0
0000000142cf4711  c7459000000000       mov      dword ptr [rbp - 0x70], 0
0000000142cf4718  48897594             mov      qword ptr [rbp - 0x6c], rsi
0000000142cf471c  84db                 test     bl, bl
0000000142cf471e  7508                 jne      0x142cf4728
0000000142cf4720  885d9c               mov      byte ptr [rbp - 0x64], bl
0000000142cf4723  4584e4               test     r12b, r12b
0000000142cf4726  7504                 jne      0x142cf472c
0000000142cf4728  c6459c01             mov      byte ptr [rbp - 0x64], 1
0000000142cf472c  0fb6442431           movzx    eax, byte ptr [rsp + 0x31]
0000000142cf4731  8b8d38020000         mov      ecx, dword ptr [rbp + 0x238]
0000000142cf4737  88459d               mov      byte ptr [rbp - 0x63], al
0000000142cf473a  8b853c020000         mov      eax, dword ptr [rbp + 0x23c]
0000000142cf4740  3bc1                 cmp      eax, ecx
0000000142cf4742  7568                 jne      0x142cf47ac
0000000142cf4744  03c9                 add      ecx, ecx
0000000142cf4746  488d05b3622800       lea      rax, [rip + 0x2862b3]
0000000142cf474d  898d38020000         mov      dword ptr [rbp + 0x238], ecx
0000000142cf4753  4533c9               xor      r9d, r9d
0000000142cf4756  c1e105               shl      ecx, 5
0000000142cf4759  4c8bc0               mov      r8, rax
0000000142cf475c  ba10000000           mov      edx, 0x10
0000000142cf4761  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf4766  e87597fbff           call     0x142cadee0
0000000142cf476b  4c63853c020000       movsxd   r8, dword ptr [rbp + 0x23c]
0000000142cf4772  488bc8               mov      rcx, rax
0000000142cf4775  488b9530020000       mov      rdx, qword ptr [rbp + 0x230]
0000000142cf477c  488bd8               mov      rbx, rax
0000000142cf477f  49c1e005             shl      r8, 5
0000000142cf4783  e8289b2000           call     0x142efe2b0
0000000142cf4788  488b8d30020000       mov      rcx, qword ptr [rbp + 0x230]
0000000142cf478f  488d4530             lea      rax, [rbp + 0x30]
0000000142cf4793  483bc8               cmp      rcx, rax
0000000142cf4796  7405                 je       0x142cf479d
0000000142cf4798  e86397fbff           call     0x142cadf00
0000000142cf479d  8b853c020000         mov      eax, dword ptr [rbp + 0x23c]
0000000142cf47a3  48899d30020000       mov      qword ptr [rbp + 0x230], rbx
0000000142cf47aa  eb07                 jmp      0x142cf47b3
0000000142cf47ac  488b9d30020000       mov      rbx, qword ptr [rbp + 0x230]
0000000142cf47b3  0f284580             movaps   xmm0, xmmword ptr [rbp - 0x80]
0000000142cf47b7  41ffc7               inc      r15d
0000000142cf47ba  0f284d90             movaps   xmm1, xmmword ptr [rbp - 0x70]
0000000142cf47be  4898                 cdqe     
0000000142cf47c0  48c1e005             shl      rax, 5
0000000142cf47c4  0f110418             movups   xmmword ptr [rax + rbx], xmm0
0000000142cf47c8  0f114c1810           movups   xmmword ptr [rax + rbx + 0x10], xmm1
0000000142cf47cd  ff853c020000         inc      dword ptr [rbp + 0x23c]
0000000142cf47d3  0fb65c2430           movzx    ebx, byte ptr [rsp + 0x30]
0000000142cf47d8  443b7c2448           cmp      r15d, dword ptr [rsp + 0x48]
0000000142cf47dd  0f8c1dfdffff         jl       0x142cf4500
0000000142cf47e3  488bd7               mov      rdx, rdi
0000000142cf47e6  498bce               mov      rcx, r14
0000000142cf47e9  e89259fcff           call     0x142cba180
0000000142cf47ee  4533ff               xor      r15d, r15d
0000000142cf47f1  e91afcffff           jmp      0x142cf4410
0000000142cf47f6  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cf47fb  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000142cf4800  48ffc6               inc      rsi
0000000142cf4803  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000142cf4808  483b742478           cmp      rsi, qword ptr [rsp + 0x78]
0000000142cf480d  0f8cddfbffff         jl       0x142cf43f0
0000000142cf4813  4c8b65b0             mov      r12, qword ptr [rbp - 0x50]
0000000142cf4817  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cf481c  488d442460           lea      rax, [rsp + 0x60]
0000000142cf4821  440f29742460         movaps   xmmword ptr [rsp + 0x60], xmm14
0000000142cf4827  4c8d4da0             lea      r9, [rbp - 0x60]
0000000142cf482b  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf4830  4c8d44244c           lea      r8, [rsp + 0x4c]
0000000142cf4835  440f296da0           movaps   xmmword ptr [rbp - 0x60], xmm13
0000000142cf483a  488d55c0             lea      rdx, [rbp - 0x40]
0000000142cf483e  498bce               mov      rcx, r14
0000000142cf4841  e8da070000           call     0x142cf5020
0000000142cf4846  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000142cf484b  8b44244c             mov      eax, dword ptr [rsp + 0x4c]
0000000142cf484f  018360060000         add      dword ptr [rbx + 0x660], eax
0000000142cf4855  807e3000             cmp      byte ptr [rsi + 0x30], 0
0000000142cf4859  0f8436010000         je       0x142cf4995
0000000142cf485f  4183be4c04000000     cmp      dword ptr [r14 + 0x44c], 0
0000000142cf4867  418bff               mov      edi, r15d
0000000142cf486a  0f8e25010000         jle      0x142cf4995
0000000142cf4870  0f281589012900       movaps   xmm2, xmmword ptr [rip + 0x290189]
0000000142cf4877  4c8d2d82612800       lea      r13, [rip + 0x286182]
0000000142cf487e  498bdf               mov      rbx, r15
0000000142cf4881  498bf7               mov      rsi, r15
0000000142cf4884  0f1f4000             nop      dword ptr [rax]
0000000142cf4888  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf4890  498b8640040000       mov      rax, qword ptr [r14 + 0x440]
0000000142cf4897  0f28c2               movaps   xmm0, xmm2
0000000142cf489a  0f104c0620           movups   xmm1, xmmword ptr [rsi + rax + 0x20]
0000000142cf489f  0fc2c101             cmpltps  xmm0, xmm1
0000000142cf48a3  0f50c0               movmskps eax, xmm0
0000000142cf48a6  83f80f               cmp      eax, 0xf
0000000142cf48a9  0f85be000000         jne      0x142cf496d
0000000142cf48af  488b8530020000       mov      rax, qword ptr [rbp + 0x230]
0000000142cf48b6  f30f114c1810         movss    dword ptr [rax + rbx + 0x10], xmm1
0000000142cf48bc  418b8c2408040000     mov      ecx, dword ptr [r12 + 0x408]
0000000142cf48c4  4c8bb530020000       mov      r14, qword ptr [rbp + 0x230]
0000000142cf48cb  41398c240c040000     cmp      dword ptr [r12 + 0x40c], ecx
0000000142cf48d3  755c                 jne      0x142cf4931
0000000142cf48d5  8d0409               lea      eax, [rcx + rcx]
0000000142cf48d8  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cf48dd  c1e106               shl      ecx, 6
0000000142cf48e0  4533c9               xor      r9d, r9d
0000000142cf48e3  4d8bc5               mov      r8, r13
0000000142cf48e6  4189842408040000     mov      dword ptr [r12 + 0x408], eax
0000000142cf48ee  ba10000000           mov      edx, 0x10
0000000142cf48f3  e8e895fbff           call     0x142cadee0
0000000142cf48f8  4d6384240c040000     movsxd   r8, dword ptr [r12 + 0x40c]
0000000142cf4900  488bc8               mov      rcx, rax
0000000142cf4903  498b942400040000     mov      rdx, qword ptr [r12 + 0x400]
0000000142cf490b  4c8bf8               mov      r15, rax
0000000142cf490e  49c1e005             shl      r8, 5
0000000142cf4912  e899992000           call     0x142efe2b0
0000000142cf4917  498b8c2400040000     mov      rcx, qword ptr [r12 + 0x400]
0000000142cf491f  493bcc               cmp      rcx, r12
0000000142cf4922  7405                 je       0x142cf4929
0000000142cf4924  e8d795fbff           call     0x142cadf00
0000000142cf4929  4d89bc2400040000     mov      qword ptr [r12 + 0x400], r15
0000000142cf4931  49638c240c040000     movsxd   rcx, dword ptr [r12 + 0x40c]
0000000142cf4939  410f10041e           movups   xmm0, xmmword ptr [r14 + rbx]
0000000142cf493e  498b842400040000     mov      rax, qword ptr [r12 + 0x400]
0000000142cf4946  48c1e105             shl      rcx, 5
0000000142cf494a  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142cf494e  410f104c1e10         movups   xmm1, xmmword ptr [r14 + rbx + 0x10]
0000000142cf4954  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000142cf4959  0f114c0110           movups   xmmword ptr [rcx + rax + 0x10], xmm1
0000000142cf495e  41ff84240c040000     inc      dword ptr [r12 + 0x40c]
0000000142cf4966  0f281593002900       movaps   xmm2, xmmword ptr [rip + 0x290093]
0000000142cf496d  ffc7                 inc      edi
0000000142cf496f  4883c640             add      rsi, 0x40
0000000142cf4973  4883c320             add      rbx, 0x20
0000000142cf4977  413bbe4c040000       cmp      edi, dword ptr [r14 + 0x44c]
0000000142cf497e  0f8c0cffffff         jl       0x142cf4890
0000000142cf4984  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cf4989  4d8d6e40             lea      r13, [r14 + 0x40]
0000000142cf498d  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000142cf4992  4533ff               xor      r15d, r15d
0000000142cf4995  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cf4999  488d542460           lea      rdx, [rsp + 0x60]
0000000142cf499e  498b4e08             mov      rcx, qword ptr [r14 + 8]
0000000142cf49a2  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cf49a7  e8c408feff           call     0x142cd5270
0000000142cf49ac  8b542438             mov      edx, dword ptr [rsp + 0x38]
0000000142cf49b0  0f28d8               movaps   xmm3, xmm0
0000000142cf49b3  410f5cdb             subps    xmm3, xmm11
0000000142cf49b7  440f28d8             movaps   xmm11, xmm0
0000000142cf49bb  0f59db               mulps    xmm3, xmm3
0000000142cf49be  0f28d3               movaps   xmm2, xmm3
0000000142cf49c1  0fc6d399             shufps   xmm2, xmm3, 0x99
0000000142cf49c5  f30f58da             addss    xmm3, xmm2
0000000142cf49c9  0f28ca               movaps   xmm1, xmm2
0000000142cf49cc  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000142cf49d0  f30f58d9             addss    xmm3, xmm1
0000000142cf49d4  0fc6db00             shufps   xmm3, xmm3, 0
0000000142cf49d8  410fc2df01           cmpltps  xmm3, xmm15
0000000142cf49dd  0f50c3               movmskps eax, xmm3
0000000142cf49e0  83f80f               cmp      eax, 0xf
0000000142cf49e3  7414                 je       0x142cf49f9
0000000142cf49e5  488b7c2478           mov      rdi, qword ptr [rsp + 0x78]
0000000142cf49ea  ffc2                 inc      edx
0000000142cf49ec  89542438             mov      dword ptr [rsp + 0x38], edx
0000000142cf49f0  3b562c               cmp      edx, dword ptr [rsi + 0x2c]
0000000142cf49f3  0f8c27f9ffff         jl       0x142cf4320
0000000142cf49f9  0f287dd0             movaps   xmm7, xmmword ptr [rbp - 0x30]
0000000142cf49fd  440f28bc2460040000   movaps   xmm15, xmmword ptr [rsp + 0x460]
0000000142cf4a06  440f28a42490040000   movaps   xmm12, xmmword ptr [rsp + 0x490]
0000000142cf4a0f  440f288c24c0040000   movaps   xmm9, xmmword ptr [rsp + 0x4c0]
0000000142cf4a18  440f288424d0040000   movaps   xmm8, xmmword ptr [rsp + 0x4d0]
0000000142cf4a21  391585d45a01         cmp      dword ptr [rip + 0x15ad485], edx
0000000142cf4a27  8bca                 mov      ecx, edx
0000000142cf4a29  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cf4a2e  0f4f0d77d45a01       cmovg    ecx, dword ptr [rip + 0x15ad477]
0000000142cf4a35  440f28b42470040000   movaps   xmm14, xmmword ptr [rsp + 0x470]
0000000142cf4a3e  440f28ac2480040000   movaps   xmm13, xmmword ptr [rsp + 0x480]
0000000142cf4a47  440f289424b0040000   movaps   xmm10, xmmword ptr [rsp + 0x4b0]
0000000142cf4a50  0f28b424f0040000     movaps   xmm6, xmmword ptr [rsp + 0x4f0]
0000000142cf4a58  890d4ed45a01         mov      dword ptr [rip + 0x15ad44e], ecx
0000000142cf4a5e  41899564060000       mov      dword ptr [r13 + 0x664], edx
0000000142cf4a65  450f119d20060000     movups   xmmword ptr [r13 + 0x620], xmm11
0000000142cf4a6d  4183bd0802000000     cmp      dword ptr [r13 + 0x208], 0
0000000142cf4a75  4589bd0c020000       mov      dword ptr [r13 + 0x20c], r15d
0000000142cf4a7c  7d47                 jge      0x142cf4ac5
0000000142cf4a7e  498b8d00020000       mov      rcx, qword ptr [r13 + 0x200]
0000000142cf4a85  4589bd08020000       mov      dword ptr [r13 + 0x208], r15d
0000000142cf4a8c  493bcd               cmp      rcx, r13
0000000142cf4a8f  7405                 je       0x142cf4a96
0000000142cf4a91  e86a94fbff           call     0x142cadf00
0000000142cf4a96  418b8d08020000       mov      ecx, dword ptr [r13 + 0x208]
0000000142cf4a9d  488d3d5c5f2800       lea      rdi, [rip + 0x285f5c]
0000000142cf4aa4  c1e105               shl      ecx, 5
0000000142cf4aa7  4c8bc7               mov      r8, rdi
0000000142cf4aaa  4533c9               xor      r9d, r9d
0000000142cf4aad  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf4ab2  ba10000000           mov      edx, 0x10
0000000142cf4ab7  e82494fbff           call     0x142cadee0
0000000142cf4abc  49898500020000       mov      qword ptr [r13 + 0x200], rax
0000000142cf4ac3  eb07                 jmp      0x142cf4acc
0000000142cf4ac5  488d3d345f2800       lea      rdi, [rip + 0x285f34]
0000000142cf4acc  f30f104620           movss    xmm0, dword ptr [rsi + 0x20]
0000000142cf4ad1  440f5cdf             subps    xmm11, xmm7
0000000142cf4ad5  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cf4ad9  498d9e50040000       lea      rbx, [r14 + 0x450]
0000000142cf4ae0  440f5ed8             divps    xmm11, xmm0
0000000142cf4ae4  450f119d40060000     movups   xmmword ptr [r13 + 0x640], xmm11
0000000142cf4aec  83bb0801000000       cmp      dword ptr [rbx + 0x108], 0
0000000142cf4af3  440f289c24a0040000   movaps   xmm11, xmmword ptr [rsp + 0x4a0]
0000000142cf4afc  4489bb0c010000       mov      dword ptr [rbx + 0x10c], r15d
0000000142cf4b03  7d3d                 jge      0x142cf4b42
0000000142cf4b05  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cf4b0c  4489bb08010000       mov      dword ptr [rbx + 0x108], r15d
0000000142cf4b13  483bcb               cmp      rcx, rbx
0000000142cf4b16  7405                 je       0x142cf4b1d
0000000142cf4b18  e8e393fbff           call     0x142cadf00
0000000142cf4b1d  8b8b08010000         mov      ecx, dword ptr [rbx + 0x108]
0000000142cf4b23  4533c9               xor      r9d, r9d
0000000142cf4b26  c1e104               shl      ecx, 4
0000000142cf4b29  4c8bc7               mov      r8, rdi
0000000142cf4b2c  ba10000000           mov      edx, 0x10
0000000142cf4b31  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142cf4b36  e8a593fbff           call     0x142cadee0
0000000142cf4b3b  48898300010000       mov      qword ptr [rbx + 0x100], rax
0000000142cf4b42  4183be4c04000000     cmp      dword ptr [r14 + 0x44c], 0
0000000142cf4b4a  0f8ecb010000         jle      0x142cf4d1b
0000000142cf4b50  0f280da9fe2800       movaps   xmm1, xmmword ptr [rip + 0x28fea9]
0000000142cf4b57  4d8bf7               mov      r14, r15
0000000142cf4b5a  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142cf4b5f  498bff               mov      rdi, r15
0000000142cf4b62  0f1f4000             nop      dword ptr [rax]
0000000142cf4b66  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cf4b70  498bb42440040000     mov      rsi, qword ptr [r12 + 0x440]
0000000142cf4b78  0f28c1               movaps   xmm0, xmm1
0000000142cf4b7b  0f10543720           movups   xmm2, xmmword ptr [rdi + rsi + 0x20]
0000000142cf4b80  0fc2c201             cmpltps  xmm0, xmm2
0000000142cf4b84  0f50c0               movmskps eax, xmm0
0000000142cf4b87  83f80f               cmp      eax, 0xf
0000000142cf4b8a  0f856d010000         jne      0x142cf4cfd
0000000142cf4b90  488b8530020000       mov      rax, qword ptr [rbp + 0x230]
0000000142cf4b97  f3420f11543010       movss    dword ptr [rax + r14 + 0x10], xmm2
0000000142cf4b9e  418b8d08020000       mov      ecx, dword ptr [r13 + 0x208]
0000000142cf4ba5  4c8bbd30020000       mov      r15, qword ptr [rbp + 0x230]
0000000142cf4bac  41398d0c020000       cmp      dword ptr [r13 + 0x20c], ecx
0000000142cf4bb3  7563                 jne      0x142cf4c18
0000000142cf4bb5  8d0409               lea      eax, [rcx + rcx]
0000000142cf4bb8  4533c9               xor      r9d, r9d
0000000142cf4bbb  41898508020000       mov      dword ptr [r13 + 0x208], eax
0000000142cf4bc2  ba10000000           mov      edx, 0x10
0000000142cf4bc7  488d05325e2800       lea      rax, [rip + 0x285e32]
0000000142cf4bce  c1e106               shl      ecx, 6
0000000142cf4bd1  4c8bc0               mov      r8, rax
0000000142cf4bd4  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf4bd9  e80293fbff           call     0x142cadee0
0000000142cf4bde  4d63850c020000       movsxd   r8, dword ptr [r13 + 0x20c]
0000000142cf4be5  488bc8               mov      rcx, rax
0000000142cf4be8  498b9500020000       mov      rdx, qword ptr [r13 + 0x200]
0000000142cf4bef  4c8be0               mov      r12, rax
0000000142cf4bf2  49c1e005             shl      r8, 5
0000000142cf4bf6  e8b5962000           call     0x142efe2b0
0000000142cf4bfb  498b8d00020000       mov      rcx, qword ptr [r13 + 0x200]
0000000142cf4c02  493bcd               cmp      rcx, r13
0000000142cf4c05  7405                 je       0x142cf4c0c
0000000142cf4c07  e8f492fbff           call     0x142cadf00
0000000142cf4c0c  4d89a500020000       mov      qword ptr [r13 + 0x200], r12
0000000142cf4c13  4c8b642440           mov      r12, qword ptr [rsp + 0x40]
0000000142cf4c18  49638d0c020000       movsxd   rcx, dword ptr [r13 + 0x20c]
0000000142cf4c1f  430f100437           movups   xmm0, xmmword ptr [r15 + r14]
0000000142cf4c24  498b8500020000       mov      rax, qword ptr [r13 + 0x200]
0000000142cf4c2b  48c1e105             shl      rcx, 5
0000000142cf4c2f  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000142cf4c33  430f104c3710         movups   xmm1, xmmword ptr [r15 + r14 + 0x10]
0000000142cf4c39  0f114c0110           movups   xmmword ptr [rcx + rax + 0x10], xmm1
0000000142cf4c3e  41ff850c020000       inc      dword ptr [r13 + 0x20c]
0000000142cf4c45  807c373000           cmp      byte ptr [rdi + rsi + 0x30], 0
0000000142cf4c4a  0f85a1000000         jne      0x142cf4cf1
0000000142cf4c50  0f10443720           movups   xmm0, xmmword ptr [rdi + rsi + 0x20]
0000000142cf4c55  0fc244371001         cmpltps  xmm0, xmmword ptr [rdi + rsi + 0x10]
0000000142cf4c5b  0f50c0               movmskps eax, xmm0
0000000142cf4c5e  83f80f               cmp      eax, 0xf
0000000142cf4c61  0f858a000000         jne      0x142cf4cf1
0000000142cf4c67  8b8b08010000         mov      ecx, dword ptr [rbx + 0x108]
0000000142cf4c6d  398b0c010000         cmp      dword ptr [rbx + 0x10c], ecx
0000000142cf4c73  755d                 jne      0x142cf4cd2
0000000142cf4c75  8d0409               lea      eax, [rcx + rcx]
0000000142cf4c78  4533c9               xor      r9d, r9d
0000000142cf4c7b  898308010000         mov      dword ptr [rbx + 0x108], eax
0000000142cf4c81  ba10000000           mov      edx, 0x10
0000000142cf4c86  488d05735d2800       lea      rax, [rip + 0x285d73]
0000000142cf4c8d  c1e105               shl      ecx, 5
0000000142cf4c90  4c8bc0               mov      r8, rax
0000000142cf4c93  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cf4c98  e84392fbff           call     0x142cadee0
0000000142cf4c9d  4c63830c010000       movsxd   r8, dword ptr [rbx + 0x10c]
0000000142cf4ca4  488bc8               mov      rcx, rax
0000000142cf4ca7  488b9300010000       mov      rdx, qword ptr [rbx + 0x100]
0000000142cf4cae  4c8bf8               mov      r15, rax
0000000142cf4cb1  49c1e004             shl      r8, 4
0000000142cf4cb5  e8f6952000           call     0x142efe2b0
0000000142cf4cba  488b8b00010000       mov      rcx, qword ptr [rbx + 0x100]
0000000142cf4cc1  483bcb               cmp      rcx, rbx
0000000142cf4cc4  7405                 je       0x142cf4ccb
0000000142cf4cc6  e83592fbff           call     0x142cadf00
0000000142cf4ccb  4c89bb00010000       mov      qword ptr [rbx + 0x100], r15
0000000142cf4cd2  48638b0c010000       movsxd   rcx, dword ptr [rbx + 0x10c]
0000000142cf4cd9  0f100437             movups   xmm0, xmmword ptr [rdi + rsi]
0000000142cf4cdd  4803c9               add      rcx, rcx
0000000142cf4ce0  488b8300010000       mov      rax, qword ptr [rbx + 0x100]
0000000142cf4ce7  0f1104c8             movups   xmmword ptr [rax + rcx*8], xmm0
0000000142cf4ceb  ff830c010000         inc      dword ptr [rbx + 0x10c]
0000000142cf4cf1  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000142cf4cf6  0f280d03fd2800       movaps   xmm1, xmmword ptr [rip + 0x28fd03]
0000000142cf4cfd  41ffc7               inc      r15d
0000000142cf4d00  4883c740             add      rdi, 0x40
0000000142cf4d04  4983c620             add      r14, 0x20
0000000142cf4d08  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000142cf4d0d  453bbc244c040000     cmp      r15d, dword ptr [r12 + 0x44c]
0000000142cf4d15  0f8c55feffff         jl       0x142cf4b70
0000000142cf4d1b  488b8530020000       mov      rax, qword ptr [rbp + 0x230]
0000000142cf4d22  488d4d30             lea      rcx, [rbp + 0x30]
0000000142cf4d26  4c8bac2408050000     mov      r13, qword ptr [rsp + 0x508]
0000000142cf4d2e  483bc1               cmp      rax, rcx
0000000142cf4d31  7408                 je       0x142cf4d3b
0000000142cf4d33  488bc8               mov      rcx, rax
0000000142cf4d36  e8c591fbff           call     0x142cadf00
0000000142cf4d3b  4c8bbc2400050000     mov      r15, qword ptr [rsp + 0x500]
0000000142cf4d43  4c8ba42410050000     mov      r12, qword ptr [rsp + 0x510]
0000000142cf4d4b  488bbc2458050000     mov      rdi, qword ptr [rsp + 0x558]
0000000142cf4d53  0f28bc24e0040000     movaps   xmm7, xmmword ptr [rsp + 0x4e0]
0000000142cf4d5b  488b8d50030000       mov      rcx, qword ptr [rbp + 0x350]
0000000142cf4d62  4833cc               xor      rcx, rsp
0000000142cf4d65  e8d6ef9cff           call     0x1426c3d40
0000000142cf4d6a  4881c418050000       add      rsp, 0x518
0000000142cf4d71  415e                 pop      r14
0000000142cf4d73  5e                   pop      rsi
0000000142cf4d74  5b                   pop      rbx
0000000142cf4d75  5d                   pop      rbp
0000000142cf4d76  c3                   ret      
