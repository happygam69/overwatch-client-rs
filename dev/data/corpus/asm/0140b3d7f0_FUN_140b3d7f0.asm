; 0x140b3d7f0..0x140b3e402 linear .pdata disassembly
0000000140b3d7f0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140b3d7f5  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140b3d7fa  55                   push     rbp
0000000140b3d7fb  57                   push     rdi
0000000140b3d7fc  4154                 push     r12
0000000140b3d7fe  4156                 push     r14
0000000140b3d800  4157                 push     r15
0000000140b3d802  488dac2420b5ffff     lea      rbp, [rsp - 0x4ae0]
0000000140b3d80a  b8e04b0000           mov      eax, 0x4be0
0000000140b3d80f  e8cc64b801           call     0x1426c3ce0
0000000140b3d814  482be0               sub      rsp, rax
0000000140b3d817  488b052287f802       mov      rax, qword ptr [rip + 0x2f88722]
0000000140b3d81e  4833c4               xor      rax, rsp
0000000140b3d821  488985804a0000       mov      qword ptr [rbp + 0x4a80], rax
0000000140b3d828  488bf9               mov      rdi, rcx
0000000140b3d82b  e890046101           call     0x14214dcc0
0000000140b3d830  4533e4               xor      r12d, r12d
0000000140b3d833  488bf0               mov      rsi, rax
0000000140b3d836  4c8b88c0000000       mov      r9, qword ptr [rax + 0xc0]
0000000140b3d83d  4d85c9               test     r9, r9
0000000140b3d840  750b                 jne      0x140b3d84d
0000000140b3d842  8b1da0a86403         mov      ebx, dword ptr [rip + 0x364a8a0]
0000000140b3d848  e9b3000000           jmp      0x140b3d900
0000000140b3d84d  498b4908             mov      rcx, qword ptr [r9 + 8]
0000000140b3d851  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3d856  4c89642430           mov      qword ptr [rsp + 0x30], r12
0000000140b3d85b  4c8bc7               mov      r8, rdi
0000000140b3d85e  4489642438           mov      dword ptr [rsp + 0x38], r12d
0000000140b3d863  c744243c02000000     mov      dword ptr [rsp + 0x3c], 2
0000000140b3d86b  488b01               mov      rax, qword ptr [rcx]
0000000140b3d86e  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140b3d873  488b97a0010000       mov      rdx, qword ptr [rdi + 0x1a0]
0000000140b3d87a  ff5020               call     qword ptr [rax + 0x20]
0000000140b3d87d  84c0                 test     al, al
0000000140b3d87f  7413                 je       0x140b3d894
0000000140b3d881  488d542440           lea      rdx, [rsp + 0x40]
0000000140b3d886  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140b3d88b  e85010e000           call     0x14193e8e0
0000000140b3d890  8b18                 mov      ebx, dword ptr [rax]
0000000140b3d892  eb06                 jmp      0x140b3d89a
0000000140b3d894  8b1d4ea86403         mov      ebx, dword ptr [rip + 0x364a84e]
0000000140b3d89a  8b4c243c             mov      ecx, dword ptr [rsp + 0x3c]
0000000140b3d89e  83e905               sub      ecx, 5
0000000140b3d8a1  7433                 je       0x140b3d8d6
0000000140b3d8a3  83e906               sub      ecx, 6
0000000140b3d8a6  742e                 je       0x140b3d8d6
0000000140b3d8a8  83e901               sub      ecx, 1
0000000140b3d8ab  7405                 je       0x140b3d8b2
0000000140b3d8ad  83f901               cmp      ecx, 1
0000000140b3d8b0  754e                 jne      0x140b3d900
0000000140b3d8b2  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140b3d8b7  4d85f6               test     r14, r14
0000000140b3d8ba  7444                 je       0x140b3d900
0000000140b3d8bc  f605a5995f0310       test     byte ptr [rip + 0x35f99a5], 0x10
0000000140b3d8c3  7408                 je       0x140b3d8cd
0000000140b3d8c5  498bce               mov      rcx, r14
0000000140b3d8c8  e8e370a2ff           call     0x1405649b0
0000000140b3d8cd  488d0d7c995f03       lea      rcx, [rip + 0x35f997c]
0000000140b3d8d4  eb22                 jmp      0x140b3d8f8
0000000140b3d8d6  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140b3d8db  4d85f6               test     r14, r14
0000000140b3d8de  7420                 je       0x140b3d900
0000000140b3d8e0  f60561995f0310       test     byte ptr [rip + 0x35f9961], 0x10
0000000140b3d8e7  7408                 je       0x140b3d8f1
0000000140b3d8e9  498bce               mov      rcx, r14
0000000140b3d8ec  e8cf55e000           call     0x141942ec0
0000000140b3d8f1  488d0d38995f03       lea      rcx, [rip + 0x35f9938]
0000000140b3d8f8  498bd6               mov      rdx, r14
0000000140b3d8fb  e890d91001           call     0x141c4b290
0000000140b3d900  488bcf               mov      rcx, rdi
0000000140b3d903  e878036101           call     0x14214dc80
0000000140b3d908  8bd3                 mov      edx, ebx
0000000140b3d90a  488b08               mov      rcx, qword ptr [rax]
0000000140b3d90d  4c8b8188010000       mov      r8, qword ptr [rcx + 0x188]
0000000140b3d914  488bc8               mov      rcx, rax
0000000140b3d917  41ffd0               call     r8
0000000140b3d91a  4c8bf8               mov      r15, rax
0000000140b3d91d  4885c0               test     rax, rax
0000000140b3d920  0f84b10a0000         je       0x140b3e3d7
0000000140b3d926  4c8d4c2444           lea      r9, [rsp + 0x44]
0000000140b3d92b  4c89ac24184c0000     mov      qword ptr [rsp + 0x4c18], r13
0000000140b3d933  4c8d442440           lea      r8, [rsp + 0x40]
0000000140b3d938  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3d93d  488d4c2460           lea      rcx, [rsp + 0x60]
0000000140b3d942  e839464c01           call     0x142001f80
0000000140b3d947  448b442444           mov      r8d, dword ptr [rsp + 0x44]
0000000140b3d94c  49bd3333333333333333 movabs   r13, 0x3333333333333333
0000000140b3d956  8b4c2440             mov      ecx, dword ptr [rsp + 0x40]
0000000140b3d95a  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000140b3d95f  4b8b94c710010000     mov      rdx, qword ptr [r15 + r8*8 + 0x110]
0000000140b3d967  4c23f2               and      r14, rdx
0000000140b3d96a  49d3ee               shr      r14, cl
0000000140b3d96d  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000140b3d972  4823ca               and      rcx, rdx
0000000140b3d975  48ba5555555555555555 movabs   rdx, 0x5555555555555555
0000000140b3d97f  488bc1               mov      rax, rcx
0000000140b3d982  48d1e8               shr      rax, 1
0000000140b3d985  4823c2               and      rax, rdx
0000000140b3d988  482bc8               sub      rcx, rax
0000000140b3d98b  488bc1               mov      rax, rcx
0000000140b3d98e  4923cd               and      rcx, r13
0000000140b3d991  48c1e802             shr      rax, 2
0000000140b3d995  4923c5               and      rax, r13
0000000140b3d998  4803c1               add      rax, rcx
0000000140b3d99b  488bc8               mov      rcx, rax
0000000140b3d99e  48c1e904             shr      rcx, 4
0000000140b3d9a2  4803c8               add      rcx, rax
0000000140b3d9a5  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140b3d9af  4823c8               and      rcx, rax
0000000140b3d9b2  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140b3d9bc  480fafc8             imul     rcx, rax
0000000140b3d9c0  430fb6843830010000   movzx    eax, byte ptr [r8 + r15 + 0x130]
0000000140b3d9c9  48c1e938             shr      rcx, 0x38
0000000140b3d9cd  4803c8               add      rcx, rax
0000000140b3d9d0  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140b3d9d7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140b3d9db  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140b3d9e5  48c1ca38             ror      rdx, 0x38
0000000140b3d9e9  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140b3d9ee  4803d0               add      rdx, rax
0000000140b3d9f1  488b05a0bb0303       mov      rax, qword ptr [rip + 0x303bba0]
0000000140b3d9f8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140b3d9ff  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140b3da09  4833d0               xor      rdx, rax
0000000140b3da0c  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140b3da16  482bd0               sub      rdx, rax
0000000140b3da19  0fb605d3a6d002       movzx    eax, byte ptr [rip + 0x2d0a6d3]
0000000140b3da20  4833d0               xor      rdx, rax
0000000140b3da23  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000140b3da28  e8135aa0ff           call     0x140543440
0000000140b3da2d  0f1f00               nop      dword ptr [rax]
0000000140b3da30  80cb00               or       bl, 0
0000000140b3da33  730c                 jae      0x140b3da41
0000000140b3da35  90                   nop      
0000000140b3da36  90                   nop      
0000000140b3da37  6690                 nop      
0000000140b3da39  e8eb2f0000           call     0x140b40a29
0000000140b3da3e  5c                   pop      rsp
0000000140b3da3f  0f8773f70100         ja       0x140b5d1b8
0000000140b3da45  83c102               add      ecx, 2
0000000140b3da48  0f89cc260100         jns      0x140b5011a
0000000140b3da4e  0f31                 rdtsc    
0000000140b3da50  83c7ad               add      edi, -0x53
0000000140b3da53  0f8d30fe0000         jge      0x140b4d889
0000000140b3da59  c6c298               mov      dl, 0x98
0000000140b3da5c  e890a40100           call     0x140b57ef1
0000000140b3da61  50                   push     rax
0000000140b3da62  c7c6b7e32411         mov      esi, 0x1124e3b7
0000000140b3da68  86a579488b44         xchg     byte ptr [rbp + 0x448b4879], ah
0000000140b3da6e  2450                 and      al, 0x50
0000000140b3da70  41f7de               neg      r14d
0000000140b3da73  488bd8               mov      rbx, rax
0000000140b3da76  48c1e815             shr      rax, 0x15
0000000140b3da7a  48c1e32b             shl      rbx, 0x2b
0000000140b3da7e  480bd8               or       rbx, rax
0000000140b3da81  4963c6               movsxd   rax, r14d
0000000140b3da84  4823d8               and      rbx, rax
0000000140b3da87  0f8442090000         je       0x140b3e3cf
0000000140b3da8d  0f29b424d04b0000     movaps   xmmword ptr [rsp + 0x4bd0], xmm6
0000000140b3da95  0f29bc24c04b0000     movaps   xmmword ptr [rsp + 0x4bc0], xmm7
0000000140b3da9d  440f298424b04b0000   movaps   xmmword ptr [rsp + 0x4bb0], xmm8
0000000140b3daa6  4c39a398020000       cmp      qword ptr [rbx + 0x298], r12
0000000140b3daad  7470                 je       0x140b3db1f
0000000140b3daaf  488d5580             lea      rdx, [rbp - 0x80]
0000000140b3dab3  488bcb               mov      rcx, rbx
0000000140b3dab6  e8d5d04b01           call     0x141ffab90
0000000140b3dabb  0f284d80             movaps   xmm1, xmmword ptr [rbp - 0x80]
0000000140b3dabf  0f286590             movaps   xmm4, xmmword ptr [rbp - 0x70]
0000000140b3dac3  0f28d9               movaps   xmm3, xmm1
0000000140b3dac6  0f59a3f0000000       mulps    xmm4, xmmword ptr [rbx + 0xf0]
0000000140b3dacd  0fc6d9d2             shufps   xmm3, xmm1, 0xd2
0000000140b3dad1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000140b3dad5  0f28d4               movaps   xmm2, xmm4
0000000140b3dad8  0f28c4               movaps   xmm0, xmm4
0000000140b3dadb  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000140b3dadf  0f59c3               mulps    xmm0, xmm3
0000000140b3dae2  0fc6d4d2             shufps   xmm2, xmm4, 0xd2
0000000140b3dae6  0f59d1               mulps    xmm2, xmm1
0000000140b3dae9  0f5cd0               subps    xmm2, xmm0
0000000140b3daec  f30f10458c           movss    xmm0, dword ptr [rbp - 0x74]
0000000140b3daf1  0fc6c000             shufps   xmm0, xmm0, 0
0000000140b3daf5  0f59c4               mulps    xmm0, xmm4
0000000140b3daf8  0f58d0               addps    xmm2, xmm0
0000000140b3dafb  0f28c2               movaps   xmm0, xmm2
0000000140b3dafe  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000140b3db02  0f59c1               mulps    xmm0, xmm1
0000000140b3db05  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000140b3db09  0f59d3               mulps    xmm2, xmm3
0000000140b3db0c  0f5cc2               subps    xmm0, xmm2
0000000140b3db0f  0f59056af27402       mulps    xmm0, xmmword ptr [rip + 0x274f26a]
0000000140b3db16  0f58c4               addps    xmm0, xmm4
0000000140b3db19  0f5845a0             addps    xmm0, xmmword ptr [rbp - 0x60]
0000000140b3db1d  eb07                 jmp      0x140b3db26
0000000140b3db1f  0f1083f0000000       movups   xmm0, xmmword ptr [rbx + 0xf0]
0000000140b3db26  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000140b3db2a  4c39a398020000       cmp      qword ptr [rbx + 0x298], r12
0000000140b3db31  0f8494010000         je       0x140b3dccb
0000000140b3db37  488d5580             lea      rdx, [rbp - 0x80]
0000000140b3db3b  488bcb               mov      rcx, rbx
0000000140b3db3e  e84dd04b01           call     0x141ffab90
0000000140b3db43  0f10a3d0000000       movups   xmm4, xmmword ptr [rbx + 0xd0]
0000000140b3db4a  f30f104584           movss    xmm0, dword ptr [rbp - 0x7c]
0000000140b3db4f  0f28fc               movaps   xmm7, xmm4
0000000140b3db52  f30f104d88           movss    xmm1, dword ptr [rbp - 0x78]
0000000140b3db57  0f28ec               movaps   xmm5, xmm4
0000000140b3db5a  f30f10558c           movss    xmm2, dword ptr [rbp - 0x74]
0000000140b3db5f  f30f107580           movss    xmm6, dword ptr [rbp - 0x80]
0000000140b3db64  440f28c6             movaps   xmm8, xmm6
0000000140b3db68  0fc6fcff             shufps   xmm7, xmm4, 0xff
0000000140b3db6c  450fc6c0e1           shufps   xmm8, xmm8, 0xe1
0000000140b3db71  f3440f10c0           movss    xmm8, xmm0
0000000140b3db76  0fc6f6e1             shufps   xmm6, xmm6, 0xe1
0000000140b3db7a  f30f10f0             movss    xmm6, xmm0
0000000140b3db7e  450fc6c0c6           shufps   xmm8, xmm8, 0xc6
0000000140b3db83  f3440f10c1           movss    xmm8, xmm1
0000000140b3db88  0fc6f6c6             shufps   xmm6, xmm6, 0xc6
0000000140b3db8c  f30f10f1             movss    xmm6, xmm1
0000000140b3db90  450fc6c027           shufps   xmm8, xmm8, 0x27
0000000140b3db95  f3440f10c2           movss    xmm8, xmm2
0000000140b3db9a  0fc6f627             shufps   xmm6, xmm6, 0x27
0000000140b3db9e  f30f10f2             movss    xmm6, xmm2
0000000140b3dba2  450fc6c039           shufps   xmm8, xmm8, 0x39
0000000140b3dba7  0fc6f639             shufps   xmm6, xmm6, 0x39
0000000140b3dbab  0f28c4               movaps   xmm0, xmm4
0000000140b3dbae  0fc6c4d2             shufps   xmm0, xmm4, 0xd2
0000000140b3dbb2  0f28d6               movaps   xmm2, xmm6
0000000140b3dbb5  0f59ee               mulps    xmm5, xmm6
0000000140b3dbb8  0f28ce               movaps   xmm1, xmm6
0000000140b3dbbb  0fc6ced2             shufps   xmm1, xmm6, 0xd2
0000000140b3dbbf  0fc6d6c9             shufps   xmm2, xmm6, 0xc9
0000000140b3dbc3  0f59d0               mulps    xmm2, xmm0
0000000140b3dbc6  0f28c4               movaps   xmm0, xmm4
0000000140b3dbc9  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000140b3dbcd  0f59c8               mulps    xmm1, xmm0
0000000140b3dbd0  440f29442430         movaps   xmmword ptr [rsp + 0x30], xmm8
0000000140b3dbd6  450fc6c0ff           shufps   xmm8, xmm8, 0xff
0000000140b3dbdb  410f28c0             movaps   xmm0, xmm8
0000000140b3dbdf  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000140b3dbe4  0f59c4               mulps    xmm0, xmm4
0000000140b3dbe7  0f5cd1               subps    xmm2, xmm1
0000000140b3dbea  0f2825ffcded02       movaps   xmm4, xmmword ptr [rip + 0x2edcdff]
0000000140b3dbf1  0f28cd               movaps   xmm1, xmm5
0000000140b3dbf4  0fc6cd55             shufps   xmm1, xmm5, 0x55
0000000140b3dbf8  440f59c7             mulps    xmm8, xmm7
0000000140b3dbfc  0f59f7               mulps    xmm6, xmm7
0000000140b3dbff  0f58f0               addps    xmm6, xmm0
0000000140b3dc02  0f28c5               movaps   xmm0, xmm5
0000000140b3dc05  0fc6c500             shufps   xmm0, xmm5, 0
0000000140b3dc09  0f58c8               addps    xmm1, xmm0
0000000140b3dc0c  0fc6edaa             shufps   xmm5, xmm5, 0xaa
0000000140b3dc10  0f58d6               addps    xmm2, xmm6
0000000140b3dc13  0f58cd               addps    xmm1, xmm5
0000000140b3dc16  0f55e2               andnps   xmm4, xmm2
0000000140b3dc19  440f5cc1             subps    xmm8, xmm1
0000000140b3dc1d  440f5405cbcded02     andps    xmm8, xmmword ptr [rip + 0x2edcdcb]
0000000140b3dc25  410f56e0             orps     xmm4, xmm8
0000000140b3dc29  0f28cc               movaps   xmm1, xmm4
0000000140b3dc2c  0f28c4               movaps   xmm0, xmm4
0000000140b3dc2f  0f58cc               addps    xmm1, xmm4
0000000140b3dc32  0fc6c441             shufps   xmm0, xmm4, 0x41
0000000140b3dc36  0f28ec               movaps   xmm5, xmm4
0000000140b3dc39  0fc6ecfe             shufps   xmm5, xmm4, 0xfe
0000000140b3dc3d  0fc6e400             shufps   xmm4, xmm4, 0
0000000140b3dc41  0f28f1               movaps   xmm6, xmm1
0000000140b3dc44  0fc6f1a5             shufps   xmm6, xmm1, 0xa5
0000000140b3dc48  0f59f0               mulps    xmm6, xmm0
0000000140b3dc4b  0f28c1               movaps   xmm0, xmm1
0000000140b3dc4e  0fc6c11a             shufps   xmm0, xmm1, 0x1a
0000000140b3dc52  0f59e8               mulps    xmm5, xmm0
0000000140b3dc55  0fc6c900             shufps   xmm1, xmm1, 0
0000000140b3dc59  440f28c6             movaps   xmm8, xmm6
0000000140b3dc5d  0f59cc               mulps    xmm1, xmm4
0000000140b3dc60  0f28fe               movaps   xmm7, xmm6
0000000140b3dc63  0f28c5               movaps   xmm0, xmm5
0000000140b3dc66  0fc6c60e             shufps   xmm0, xmm6, 0xe
0000000140b3dc6a  440fc6c10e           shufps   xmm8, xmm1, 0xe
0000000140b3dc6f  440f5705b9cded02     xorps    xmm8, xmmword ptr [rip + 0x2edcdb9]
0000000140b3dc77  0fc6f90d             shufps   xmm7, xmm1, 0xd
0000000140b3dc7b  0f57058ecded02       xorps    xmm0, xmmword ptr [rip + 0x2edcd8e]
0000000140b3dc82  0f573587cded02       xorps    xmm6, xmmword ptr [rip + 0x2edcd87]
0000000140b3dc89  440f5cc0             subps    xmm8, xmm0
0000000140b3dc8d  0f28c5               movaps   xmm0, xmm5
0000000140b3dc90  0fc6ff18             shufps   xmm7, xmm7, 0x18
0000000140b3dc94  0f573d85cded02       xorps    xmm7, xmmword ptr [rip + 0x2edcd85]
0000000140b3dc9b  0f57057ecded02       xorps    xmm0, xmmword ptr [rip + 0x2edcd7e]
0000000140b3dca2  0fc6ed31             shufps   xmm5, xmm5, 0x31
0000000140b3dca6  0f5cf0               subps    xmm6, xmm0
0000000140b3dca9  0f572d80cded02       xorps    xmm5, xmmword ptr [rip + 0x2edcd80]
0000000140b3dcb0  440f580528f17402     addps    xmm8, xmmword ptr [rip + 0x274f128]
0000000140b3dcb8  0f5cfd               subps    xmm7, xmm5
0000000140b3dcbb  0f5835fef07402       addps    xmm6, xmmword ptr [rip + 0x274f0fe]
0000000140b3dcc2  0f583d07f17402       addps    xmm7, xmmword ptr [rip + 0x274f107]
0000000140b3dcc9  eb10                 jmp      0x140b3dcdb
0000000140b3dccb  440f108380000000     movups   xmm8, xmmword ptr [rbx + 0x80]
0000000140b3dcd3  0f107360             movups   xmm6, xmmword ptr [rbx + 0x60]
0000000140b3dcd7  0f107b70             movups   xmm7, xmmword ptr [rbx + 0x70]
0000000140b3dcdb  4c8b86c8000000       mov      r8, qword ptr [rsi + 0xc8]
0000000140b3dce2  4c8d0d57f07402       lea      r9, [rip + 0x274f057]
0000000140b3dce9  488d542470           lea      rdx, [rsp + 0x70]
0000000140b3dcee  488bcf               mov      rcx, rdi
0000000140b3dcf1  e8ba056101           call     0x14214e2b0
0000000140b3dcf6  0f284c2470           movaps   xmm1, xmmword ptr [rsp + 0x70]
0000000140b3dcfb  4c8d4c2440           lea      r9, [rsp + 0x40]
0000000140b3dd00  0f28d1               movaps   xmm2, xmm1
0000000140b3dd03  4c8d442444           lea      r8, [rsp + 0x44]
0000000140b3dd08  0fc6d100             shufps   xmm2, xmm1, 0
0000000140b3dd0c  488d542460           lea      rdx, [rsp + 0x60]
0000000140b3dd11  0f28c1               movaps   xmm0, xmm1
0000000140b3dd14  0f59d6               mulps    xmm2, xmm6
0000000140b3dd17  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140b3dd1c  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000140b3dd20  0f59c7               mulps    xmm0, xmm7
0000000140b3dd23  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140b3dd27  410f59c8             mulps    xmm1, xmm8
0000000140b3dd2b  0f58d0               addps    xmm2, xmm0
0000000140b3dd2e  0f58d1               addps    xmm2, xmm1
0000000140b3dd31  0f29542470           movaps   xmmword ptr [rsp + 0x70], xmm2
0000000140b3dd36  e8e5b41600           call     0x140ca9220
0000000140b3dd3b  8b542440             mov      edx, dword ptr [rsp + 0x40]
0000000140b3dd3f  49b85555555555555555 movabs   r8, 0x5555555555555555
0000000140b3dd49  8b4c2444             mov      ecx, dword ptr [rsp + 0x44]
0000000140b3dd4d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3dd52  498b84d710010000     mov      rax, qword ptr [r15 + rdx*8 + 0x110]
0000000140b3dd5a  4823d8               and      rbx, rax
0000000140b3dd5d  48d3eb               shr      rbx, cl
0000000140b3dd60  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000140b3dd65  4823c8               and      rcx, rax
0000000140b3dd68  488bc1               mov      rax, rcx
0000000140b3dd6b  48d1e8               shr      rax, 1
0000000140b3dd6e  4923c0               and      rax, r8
0000000140b3dd71  482bc8               sub      rcx, rax
0000000140b3dd74  488bc1               mov      rax, rcx
0000000140b3dd77  4923cd               and      rcx, r13
0000000140b3dd7a  48c1e802             shr      rax, 2
0000000140b3dd7e  4923c5               and      rax, r13
0000000140b3dd81  4803c1               add      rax, rcx
0000000140b3dd84  488bc8               mov      rcx, rax
0000000140b3dd87  48c1e904             shr      rcx, 4
0000000140b3dd8b  4803c8               add      rcx, rax
0000000140b3dd8e  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140b3dd98  4823c8               and      rcx, rax
0000000140b3dd9b  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140b3dda5  480fafc8             imul     rcx, rax
0000000140b3dda9  420fb6843a30010000   movzx    eax, byte ptr [rdx + r15 + 0x130]
0000000140b3ddb2  48c1e938             shr      rcx, 0x38
0000000140b3ddb6  4803c8               add      rcx, rax
0000000140b3ddb9  498b8780000000       mov      rax, qword ptr [r15 + 0x80]
0000000140b3ddc0  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140b3ddc4  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140b3ddce  48c1ca38             ror      rdx, 0x38
0000000140b3ddd2  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140b3ddd7  4803d0               add      rdx, rax
0000000140b3ddda  488b05b7b70303       mov      rax, qword ptr [rip + 0x303b7b7]
0000000140b3dde1  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140b3dde8  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140b3ddf2  4833d0               xor      rdx, rax
0000000140b3ddf5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140b3ddff  482bd0               sub      rdx, rax
0000000140b3de02  0fb605eaa2d002       movzx    eax, byte ptr [rip + 0x2d0a2ea]
0000000140b3de09  4833d0               xor      rdx, rax
0000000140b3de0c  4889542450           mov      qword ptr [rsp + 0x50], rdx
0000000140b3de11  e82a56a0ff           call     0x140543440
0000000140b3de16  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140b3de20  f9                   stc      
0000000140b3de21  7610                 jbe      0x140b3de33
0000000140b3de23  f6d8                 neg      al
0000000140b3de25  81c19b5f058b         add      ecx, 0x8b055f9b
0000000140b3de2b  80c62b               add      dh, 0x2b
0000000140b3de2e  83c3bf               add      ebx, -0x41
0000000140b3de31  56                   push     rsi
0000000140b3de32  e8eb090100           call     0x140b4e822
0000000140b3de37  f6dd                 neg      ch
0000000140b3de39  80c728               add      bh, 0x28
0000000140b3de3c  81c28aff7619         add      edx, 0x1976ff8a
0000000140b3de42  7347                 jae      0x140b3de8b
0000000140b3de44  683c2a1ee9           push     -0x16e1d5c4
0000000140b3de49  81c195b597b6         add      ecx, 0xb697b595
0000000140b3de4f  72cb                 jb       0x140b3de1c
0000000140b3de51  80c579               add      ch, 0x79
0000000140b3de54  0f87b9f00100         ja       0x140b5cf13
0000000140b3de5a  b9488b4424           mov      ecx, 0x24448b48
0000000140b3de5f  50                   push     rax
0000000140b3de60  f7db                 neg      ebx
0000000140b3de62  4c8bf0               mov      r14, rax
0000000140b3de65  48c1e815             shr      rax, 0x15
0000000140b3de69  49c1e62b             shl      r14, 0x2b
0000000140b3de6d  4c0bf0               or       r14, rax
0000000140b3de70  4863c3               movsxd   rax, ebx
0000000140b3de73  4c23f0               and      r14, rax
0000000140b3de76  0f843a050000         je       0x140b3e3b6
0000000140b3de7c  4c8b86d0000000       mov      r8, qword ptr [rsi + 0xd0]
0000000140b3de83  4c8d0db6ee7402       lea      r9, [rip + 0x274eeb6]
0000000140b3de8a  0f57c0               xorps    xmm0, xmm0
0000000140b3de8d  4c8965c0             mov      qword ptr [rbp - 0x40], r12
0000000140b3de91  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000140b3de95  488d542450           lea      rdx, [rsp + 0x50]
0000000140b3de9a  0f28442470           movaps   xmm0, xmmword ptr [rsp + 0x70]
0000000140b3de9f  488bcf               mov      rcx, rdi
0000000140b3dea2  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000140b3dea6  66c745cb0100         mov      word ptr [rbp - 0x35], 1
0000000140b3deac  e8ff036101           call     0x14214e2b0
0000000140b3deb1  4c8b8e00010000       mov      r9, qword ptr [rsi + 0x100]
0000000140b3deb8  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140b3debb  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000140b3debf  4d85c9               test     r9, r9
0000000140b3dec2  750a                 jne      0x140b3dece
0000000140b3dec4  bb0a000000           mov      ebx, 0xa
0000000140b3dec9  e9b2000000           jmp      0x140b3df80
0000000140b3dece  498b4908             mov      rcx, qword ptr [r9 + 8]
0000000140b3ded2  488d542450           lea      rdx, [rsp + 0x50]
0000000140b3ded7  4c89642450           mov      qword ptr [rsp + 0x50], r12
0000000140b3dedc  4c8bc7               mov      r8, rdi
0000000140b3dedf  4489642458           mov      dword ptr [rsp + 0x58], r12d
0000000140b3dee4  c744245c02000000     mov      dword ptr [rsp + 0x5c], 2
0000000140b3deec  488b01               mov      rax, qword ptr [rcx]
0000000140b3deef  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140b3def4  488b97a0010000       mov      rdx, qword ptr [rdi + 0x1a0]
0000000140b3defb  ff5020               call     qword ptr [rax + 0x20]
0000000140b3defe  84c0                 test     al, al
0000000140b3df00  7413                 je       0x140b3df15
0000000140b3df02  ba0a000000           mov      edx, 0xa
0000000140b3df07  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140b3df0c  e86f10e000           call     0x14193ef80
0000000140b3df11  8bd8                 mov      ebx, eax
0000000140b3df13  eb05                 jmp      0x140b3df1a
0000000140b3df15  bb0a000000           mov      ebx, 0xa
0000000140b3df1a  8b4c245c             mov      ecx, dword ptr [rsp + 0x5c]
0000000140b3df1e  83e905               sub      ecx, 5
0000000140b3df21  7433                 je       0x140b3df56
0000000140b3df23  83e906               sub      ecx, 6
0000000140b3df26  742e                 je       0x140b3df56
0000000140b3df28  83e901               sub      ecx, 1
0000000140b3df2b  7405                 je       0x140b3df32
0000000140b3df2d  83f901               cmp      ecx, 1
0000000140b3df30  754e                 jne      0x140b3df80
0000000140b3df32  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000140b3df37  4d85ff               test     r15, r15
0000000140b3df3a  7444                 je       0x140b3df80
0000000140b3df3c  f60525935f0310       test     byte ptr [rip + 0x35f9325], 0x10
0000000140b3df43  7408                 je       0x140b3df4d
0000000140b3df45  498bcf               mov      rcx, r15
0000000140b3df48  e8636aa2ff           call     0x1405649b0
0000000140b3df4d  488d0dfc925f03       lea      rcx, [rip + 0x35f92fc]
0000000140b3df54  eb22                 jmp      0x140b3df78
0000000140b3df56  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000140b3df5b  4d85ff               test     r15, r15
0000000140b3df5e  7420                 je       0x140b3df80
0000000140b3df60  f605e1925f0310       test     byte ptr [rip + 0x35f92e1], 0x10
0000000140b3df67  7408                 je       0x140b3df71
0000000140b3df69  498bcf               mov      rcx, r15
0000000140b3df6c  e84f4fe000           call     0x141942ec0
0000000140b3df71  488d0db8925f03       lea      rcx, [rip + 0x35f92b8]
0000000140b3df78  498bd7               mov      rdx, r15
0000000140b3df7b  e810d31001           call     0x141c4b290
0000000140b3df80  488b96f8000000       mov      rdx, qword ptr [rsi + 0xf8]
0000000140b3df87  0f57d2               xorps    xmm2, xmm2
0000000140b3df8a  488bcf               mov      rcx, rdi
0000000140b3df8d  895db8               mov      dword ptr [rbp - 0x48], ebx
0000000140b3df90  0f57f6               xorps    xmm6, xmm6
0000000140b3df93  e898fde4ff           call     0x14098dd30
0000000140b3df98  f3440f100543cb4302   movss    xmm8, dword ptr [rip + 0x243cb43]
0000000140b3dfa1  488bcf               mov      rcx, rdi
0000000140b3dfa4  488b9608010000       mov      rdx, qword ptr [rsi + 0x108]
0000000140b3dfab  410f28d0             movaps   xmm2, xmm8
0000000140b3dfaf  f30f1145b0           movss    dword ptr [rbp - 0x50], xmm0
0000000140b3dfb4  e877fde4ff           call     0x14098dd30
0000000140b3dfb9  488b96d8000000       mov      rdx, qword ptr [rsi + 0xd8]
0000000140b3dfc0  4533c0               xor      r8d, r8d
0000000140b3dfc3  488bcf               mov      rcx, rdi
0000000140b3dfc6  f30f1145b4           movss    dword ptr [rbp - 0x4c], xmm0
0000000140b3dfcb  e880bde6ff           call     0x1409a9d50
0000000140b3dfd0  488b96e0000000       mov      rdx, qword ptr [rsi + 0xe0]
0000000140b3dfd7  84c0                 test     al, al
0000000140b3dfd9  488bcf               mov      rcx, rdi
0000000140b3dfdc  0f9545c8             setne    byte ptr [rbp - 0x38]
0000000140b3dfe0  4533c0               xor      r8d, r8d
0000000140b3dfe3  e868bde6ff           call     0x1409a9d50
0000000140b3dfe8  488b96e8000000       mov      rdx, qword ptr [rsi + 0xe8]
0000000140b3dfef  84c0                 test     al, al
0000000140b3dff1  488bcf               mov      rcx, rdi
0000000140b3dff4  0f9545c9             setne    byte ptr [rbp - 0x37]
0000000140b3dff8  4533c0               xor      r8d, r8d
0000000140b3dffb  e850bde6ff           call     0x1409a9d50
0000000140b3e000  84c0                 test     al, al
0000000140b3e002  4c89a548010000       mov      qword ptr [rbp + 0x148], r12
0000000140b3e009  8b05d9a06403         mov      eax, dword ptr [rip + 0x364a0d9]
0000000140b3e00f  488d8d30010000       lea      rcx, [rbp + 0x130]
0000000140b3e016  0f9545ca             setne    byte ptr [rbp - 0x36]
0000000140b3e01a  4c89a550010000       mov      qword ptr [rbp + 0x150], r12
0000000140b3e021  898580010000         mov      dword ptr [rbp + 0x180], eax
0000000140b3e027  e8b43e1600           call     0x140ca1ee0
0000000140b3e02c  0f57c0               xorps    xmm0, xmm0
0000000140b3e02f  c7859c01000003000080 mov      dword ptr [rbp + 0x19c], 0x80000003
0000000140b3e039  488d85a0010000       lea      rax, [rbp + 0x1a0]
0000000140b3e040  c7851402000003000080 mov      dword ptr [rbp + 0x214], 0x80000003
0000000140b3e04a  48898590010000       mov      qword ptr [rbp + 0x190], rax
0000000140b3e051  488d4de0             lea      rcx, [rbp - 0x20]
0000000140b3e055  488d8518020000       lea      rax, [rbp + 0x218]
0000000140b3e05c  4489a500020000       mov      dword ptr [rbp + 0x200], r12d
0000000140b3e063  48898508020000       mov      qword ptr [rbp + 0x208], rax
0000000140b3e06a  b201                 mov      dl, 1
0000000140b3e06c  8b0576a06403         mov      eax, dword ptr [rip + 0x364a076]
0000000140b3e072  8985b0030000         mov      dword ptr [rbp + 0x3b0], eax
0000000140b3e078  898530040000         mov      dword ptr [rbp + 0x430], eax
0000000140b3e07e  4489a510020000       mov      dword ptr [rbp + 0x210], r12d
0000000140b3e085  4489a598010000       mov      dword ptr [rbp + 0x198], r12d
0000000140b3e08c  660f7f8530020000     movdqa   xmmword ptr [rbp + 0x230], xmm0
0000000140b3e094  660f7f8540020000     movdqa   xmmword ptr [rbp + 0x240], xmm0
0000000140b3e09c  660f7f8550020000     movdqa   xmmword ptr [rbp + 0x250], xmm0
0000000140b3e0a4  660f7f8560020000     movdqa   xmmword ptr [rbp + 0x260], xmm0
0000000140b3e0ac  660f7f8570020000     movdqa   xmmword ptr [rbp + 0x270], xmm0
0000000140b3e0b4  660f7f8580020000     movdqa   xmmword ptr [rbp + 0x280], xmm0
0000000140b3e0bc  660f7f8590020000     movdqa   xmmword ptr [rbp + 0x290], xmm0
0000000140b3e0c4  660f7f85a0020000     movdqa   xmmword ptr [rbp + 0x2a0], xmm0
0000000140b3e0cc  660f7f85b0020000     movdqa   xmmword ptr [rbp + 0x2b0], xmm0
0000000140b3e0d4  660f7f85c0020000     movdqa   xmmword ptr [rbp + 0x2c0], xmm0
0000000140b3e0dc  660f7f85d0020000     movdqa   xmmword ptr [rbp + 0x2d0], xmm0
0000000140b3e0e4  660f7f85e0020000     movdqa   xmmword ptr [rbp + 0x2e0], xmm0
0000000140b3e0ec  660f7f85f0020000     movdqa   xmmword ptr [rbp + 0x2f0], xmm0
0000000140b3e0f4  660f7f8500030000     movdqa   xmmword ptr [rbp + 0x300], xmm0
0000000140b3e0fc  660f7f8510030000     movdqa   xmmword ptr [rbp + 0x310], xmm0
0000000140b3e104  660f7f8520030000     movdqa   xmmword ptr [rbp + 0x320], xmm0
0000000140b3e10c  e80f3a1600           call     0x140ca1b20
0000000140b3e111  488d8560040000       lea      rax, [rbp + 0x460]
0000000140b3e118  4489a558040000       mov      dword ptr [rbp + 0x458], r12d
0000000140b3e11f  48898550040000       mov      qword ptr [rbp + 0x450], rax
0000000140b3e126  488d8570060000       lea      rax, [rbp + 0x670]
0000000140b3e12d  48898560060000       mov      qword ptr [rbp + 0x660], rax
0000000140b3e134  488d8580080000       lea      rax, [rbp + 0x880]
0000000140b3e13b  48898570080000       mov      qword ptr [rbp + 0x870], rax
0000000140b3e142  c7855c04000020000080 mov      dword ptr [rbp + 0x45c], 0x80000020
0000000140b3e14c  4489a568060000       mov      dword ptr [rbp + 0x668], r12d
0000000140b3e153  c7856c06000020000080 mov      dword ptr [rbp + 0x66c], 0x80000020
0000000140b3e15d  4489a578080000       mov      dword ptr [rbp + 0x878], r12d
0000000140b3e164  c7857c08000020000080 mov      dword ptr [rbp + 0x87c], 0x80000020
0000000140b3e16e  4c8d45e0             lea      r8, [rbp - 0x20]
0000000140b3e172  498bce               mov      rcx, r14
0000000140b3e175  488d5580             lea      rdx, [rbp - 0x80]
0000000140b3e179  e8e2751700           call     0x140cb5760
0000000140b3e17e  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3e183  488d4de0             lea      rcx, [rbp - 0x20]
0000000140b3e187  e8e4041600           call     0x140c9e670
0000000140b3e18c  488bcf               mov      rcx, rdi
0000000140b3e18f  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140b3e192  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000140b3e196  e8b5fa6001           call     0x14214dc50
0000000140b3e19b  488b9610010000       mov      rdx, qword ptr [rsi + 0x110]
0000000140b3e1a2  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140b3e1a6  488b88c8000000       mov      rcx, qword ptr [rax + 0xc8]
0000000140b3e1ad  e88e8e6101           call     0x142157040
0000000140b3e1b2  488b96f0000000       mov      rdx, qword ptr [rsi + 0xf0]
0000000140b3e1b9  4533c0               xor      r8d, r8d
0000000140b3e1bc  488bcf               mov      rcx, rdi
0000000140b3e1bf  e88cbbe6ff           call     0x1409a9d50
0000000140b3e1c4  84c0                 test     al, al
0000000140b3e1c6  0f8463010000         je       0x140b3e32f
0000000140b3e1cc  488bcf               mov      rcx, rdi
0000000140b3e1cf  e8bc491d00           call     0x140d12b90
0000000140b3e1d4  488d15c53c0c03       lea      rdx, [rip + 0x30c3cc5]
0000000140b3e1db  488b5828             mov      rbx, qword ptr [rax + 0x28]
0000000140b3e1df  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140b3e1e9  482bd8               sub      rbx, rax
0000000140b3e1ec  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140b3e1f6  4833d8               xor      rbx, rax
0000000140b3e1f9  48b809439125fcebe8b9 movabs   rax, 0xb9e8ebfc25914309
0000000140b3e203  4803d8               add      rbx, rax
0000000140b3e206  488bcb               mov      rcx, rbx
0000000140b3e209  488b03               mov      rax, qword ptr [rbx]
0000000140b3e20c  ff5008               call     qword ptr [rax + 8]
0000000140b3e20f  84c0                 test     al, al
0000000140b3e211  0f8418010000         je       0x140b3e32f
0000000140b3e217  488b03               mov      rax, qword ptr [rbx]
0000000140b3e21a  488bcb               mov      rcx, rbx
0000000140b3e21d  ff90b0000000         call     qword ptr [rax + 0xb0]
0000000140b3e223  488bf8               mov      rdi, rax
0000000140b3e226  4885c0               test     rax, rax
0000000140b3e229  0f8400010000         je       0x140b3e32f
0000000140b3e22f  8b8558040000         mov      eax, dword ptr [rbp + 0x458]
0000000140b3e235  418bdc               mov      ebx, r12d
0000000140b3e238  85c0                 test     eax, eax
0000000140b3e23a  0f8eef000000         jle      0x140b3e32f
0000000140b3e240  f30f103db02d4402     movss    xmm7, dword ptr [rip + 0x2442db0]
0000000140b3e248  440f298c24a04b0000   movaps   xmmword ptr [rsp + 0x4ba0], xmm9
0000000140b3e251  f3440f100d7ea04402   movss    xmm9, dword ptr [rip + 0x244a07e]
0000000140b3e25a  440f299424904b0000   movaps   xmmword ptr [rsp + 0x4b90], xmm10
0000000140b3e263  f3440f1015ecc24402   movss    xmm10, dword ptr [rip + 0x244c2ec]
0000000140b3e26c  0f1f4000             nop      dword ptr [rax]
0000000140b3e270  4c8b07               mov      r8, qword ptr [rdi]
0000000140b3e273  8d48ff               lea      ecx, [rax - 1]
0000000140b3e276  8d7301               lea      esi, [rbx + 1]
0000000140b3e279  3bd9                 cmp      ebx, ecx
0000000140b3e27b  751d                 jne      0x140b3e29a
0000000140b3e27d  4863d1               movsxd   rdx, ecx
0000000140b3e280  0f28de               movaps   xmm3, xmm6
0000000140b3e283  48c1e204             shl      rdx, 4
0000000140b3e287  0f28d7               movaps   xmm2, xmm7
0000000140b3e28a  48039550040000       add      rdx, qword ptr [rbp + 0x450]
0000000140b3e291  488bcf               mov      rcx, rdi
0000000140b3e294  41ff5030             call     qword ptr [r8 + 0x30]
0000000140b3e298  eb73                 jmp      0x140b3e30d
0000000140b3e29a  660f6ed3             movd     xmm2, ebx
0000000140b3e29e  488d542430           lea      rdx, [rsp + 0x30]
0000000140b3e2a3  0f5bd2               cvtdq2ps xmm2, xmm2
0000000140b3e2a6  488bcf               mov      rcx, rdi
0000000140b3e2a9  c74424380000803f     mov      dword ptr [rsp + 0x38], 0x3f800000
0000000140b3e2b1  660f6ec0             movd     xmm0, eax
0000000140b3e2b5  410f28c8             movaps   xmm1, xmm8
0000000140b3e2b9  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140b3e2bc  f30f5ed0             divss    xmm2, xmm0
0000000140b3e2c0  f30f5cca             subss    xmm1, xmm2
0000000140b3e2c4  f3410f59d1           mulss    xmm2, xmm9
0000000140b3e2c9  f30f1154243c         movss    dword ptr [rsp + 0x3c], xmm2
0000000140b3e2cf  f30f114c2430         movss    dword ptr [rsp + 0x30], xmm1
0000000140b3e2d5  f30f114c2434         movss    dword ptr [rsp + 0x34], xmm1
0000000140b3e2db  41ff10               call     qword ptr [r8]
0000000140b3e2de  488b07               mov      rax, qword ptr [rdi]
0000000140b3e2e1  410f28da             movaps   xmm3, xmm10
0000000140b3e2e5  4c63c6               movsxd   r8, esi
0000000140b3e2e8  488bcf               mov      rcx, rdi
0000000140b3e2eb  49c1e004             shl      r8, 4
0000000140b3e2ef  4c038550040000       add      r8, qword ptr [rbp + 0x450]
0000000140b3e2f6  4863d3               movsxd   rdx, ebx
0000000140b3e2f9  48c1e204             shl      rdx, 4
0000000140b3e2fd  48039550040000       add      rdx, qword ptr [rbp + 0x450]
0000000140b3e304  f30f11742420         movss    dword ptr [rsp + 0x20], xmm6
0000000140b3e30a  ff5048               call     qword ptr [rax + 0x48]
0000000140b3e30d  8b8558040000         mov      eax, dword ptr [rbp + 0x458]
0000000140b3e313  8bde                 mov      ebx, esi
0000000140b3e315  3bd8                 cmp      ebx, eax
0000000140b3e317  0f8c53ffffff         jl       0x140b3e270
0000000140b3e31d  440f289424904b0000   movaps   xmm10, xmmword ptr [rsp + 0x4b90]
0000000140b3e326  440f288c24a04b0000   movaps   xmm9, xmmword ptr [rsp + 0x4ba0]
0000000140b3e32f  488d8d70080000       lea      rcx, [rbp + 0x870]
0000000140b3e336  e835eaffff           call     0x140b3cd70
0000000140b3e33b  488b9560060000       mov      rdx, qword ptr [rbp + 0x660]
0000000140b3e342  4885d2               test     rdx, rdx
0000000140b3e345  7426                 je       0x140b3e36d
0000000140b3e347  4439a56c060000       cmp      dword ptr [rbp + 0x66c], r12d
0000000140b3e34e  7c1d                 jl       0x140b3e36d
0000000140b3e350  488d0dc139ec02       lea      rcx, [rip + 0x2ec39c1]
0000000140b3e357  e8349ea3ff           call     0x140578190
0000000140b3e35c  81a56c06000000000080 and      dword ptr [rbp + 0x66c], 0x80000000
0000000140b3e366  4c89a560060000       mov      qword ptr [rbp + 0x660], r12
0000000140b3e36d  488b9550040000       mov      rdx, qword ptr [rbp + 0x450]
0000000140b3e374  4489a568060000       mov      dword ptr [rbp + 0x668], r12d
0000000140b3e37b  4885d2               test     rdx, rdx
0000000140b3e37e  7426                 je       0x140b3e3a6
0000000140b3e380  4439a55c040000       cmp      dword ptr [rbp + 0x45c], r12d
0000000140b3e387  7c1d                 jl       0x140b3e3a6
0000000140b3e389  488d0d8839ec02       lea      rcx, [rip + 0x2ec3988]
0000000140b3e390  e8fb9da3ff           call     0x140578190
0000000140b3e395  81a55c04000000000080 and      dword ptr [rbp + 0x45c], 0x80000000
0000000140b3e39f  4c89a550040000       mov      qword ptr [rbp + 0x450], r12
0000000140b3e3a6  488d4de0             lea      rcx, [rbp - 0x20]
0000000140b3e3aa  4489a558040000       mov      dword ptr [rbp + 0x458], r12d
0000000140b3e3b1  e8aab1b4ff           call     0x140689560
0000000140b3e3b6  0f28bc24c04b0000     movaps   xmm7, xmmword ptr [rsp + 0x4bc0]
0000000140b3e3be  0f28b424d04b0000     movaps   xmm6, xmmword ptr [rsp + 0x4bd0]
0000000140b3e3c6  440f288424b04b0000   movaps   xmm8, xmmword ptr [rsp + 0x4bb0]
0000000140b3e3cf  4c8bac24184c0000     mov      r13, qword ptr [rsp + 0x4c18]
0000000140b3e3d7  488b8d804a0000       mov      rcx, qword ptr [rbp + 0x4a80]
0000000140b3e3de  4833cc               xor      rcx, rsp
0000000140b3e3e1  e85a59b801           call     0x1426c3d40
0000000140b3e3e6  4c8d9c24e04b0000     lea      r11, [rsp + 0x4be0]
0000000140b3e3ee  498b5b40             mov      rbx, qword ptr [r11 + 0x40]
0000000140b3e3f2  498b7348             mov      rsi, qword ptr [r11 + 0x48]
0000000140b3e3f6  498be3               mov      rsp, r11
0000000140b3e3f9  415f                 pop      r15
0000000140b3e3fb  415e                 pop      r14
0000000140b3e3fd  415c                 pop      r12
0000000140b3e3ff  5f                   pop      rdi
0000000140b3e400  5d                   pop      rbp
0000000140b3e401  c3                   ret      
