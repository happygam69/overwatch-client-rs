; 0x142cdf400..0x142cdf709 linear .pdata disassembly
0000000142cdf400  4c8bdc               mov      r11, rsp
0000000142cdf403  56                   push     rsi
0000000142cdf404  4156                 push     r14
0000000142cdf406  4157                 push     r15
0000000142cdf408  4881ecc0000000       sub      rsp, 0xc0
0000000142cdf40f  488b052a6bde00       mov      rax, qword ptr [rip + 0xde6b2a]
0000000142cdf416  4833c4               xor      rax, rsp
0000000142cdf419  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cdf41e  80b98800000000       cmp      byte ptr [rcx + 0x88], 0
0000000142cdf425  4d8bf8               mov      r15, r8
0000000142cdf428  4c8bf2               mov      r14, rdx
0000000142cdf42b  488bf1               mov      rsi, rcx
0000000142cdf42e  0f84bb020000         je       0x142cdf6ef
0000000142cdf434  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cdf438  85c0                 test     eax, eax
0000000142cdf43a  0f84af020000         je       0x142cdf6ef
0000000142cdf440  80b98900000000       cmp      byte ptr [rcx + 0x89], 0
0000000142cdf447  49896bd8             mov      qword ptr [r11 - 0x28], rbp
0000000142cdf44b  488be8               mov      rbp, rax
0000000142cdf44e  49895be0             mov      qword ptr [r11 - 0x20], rbx
0000000142cdf452  49897bd0             mov      qword ptr [r11 - 0x30], rdi
0000000142cdf456  0f84cc000000         je       0x142cdf528
0000000142cdf45c  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cdf460  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
0000000142cdf467  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cdf46c  0f1189a0000000       movups   xmmword ptr [rcx + 0xa0], xmm1
0000000142cdf473  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cdf478  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000142cdf47f  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cdf483  0f1181c0000000       movups   xmmword ptr [rcx + 0xc0], xmm0
0000000142cdf48a  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cdf48f  0f1189d0000000       movups   xmmword ptr [rcx + 0xd0], xmm1
0000000142cdf496  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cdf49b  0f1181e0000000       movups   xmmword ptr [rcx + 0xe0], xmm0
0000000142cdf4a2  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cdf4a6  0f1181f0000000       movups   xmmword ptr [rcx + 0xf0], xmm0
0000000142cdf4ad  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cdf4b2  0f118900010000       movups   xmmword ptr [rcx + 0x100], xmm1
0000000142cdf4b9  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142cdf4be  0f118110010000       movups   xmmword ptr [rcx + 0x110], xmm0
0000000142cdf4c5  85c0                 test     eax, eax
0000000142cdf4c7  0f8e0a020000         jle      0x142cdf6d7
0000000142cdf4cd  33ff                 xor      edi, edi
0000000142cdf4cf  90                   nop      
0000000142cdf4d0  4c8b7e18             mov      r15, qword ptr [rsi + 0x18]
0000000142cdf4d4  4a8b5c3f34           mov      rbx, qword ptr [rdi + r15 + 0x34]
0000000142cdf4d9  488bcb               mov      rcx, rbx
0000000142cdf4dc  e83f54fdff           call     0x142cb4920
0000000142cdf4e1  3c02                 cmp      al, 2
0000000142cdf4e3  7434                 je       0x142cdf519
0000000142cdf4e5  420fbf443f30         movsx    eax, word ptr [rdi + r15 + 0x30]
0000000142cdf4eb  488d542420           lea      rdx, [rsp + 0x20]
0000000142cdf4f0  410faf4618           imul     eax, dword ptr [r14 + 0x18]
0000000142cdf4f5  4863c8               movsxd   rcx, eax
0000000142cdf4f8  498b06               mov      rax, qword ptr [r14]
0000000142cdf4fb  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142cdf4ff  498b4608             mov      rax, qword ptr [r14 + 8]
0000000142cdf503  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cdf508  0f100c01             movups   xmm1, xmmword ptr [rcx + rax]
0000000142cdf50c  488bcb               mov      rcx, rbx
0000000142cdf50f  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cdf514  e8c75efdff           call     0x142cb53e0
0000000142cdf519  4883c740             add      rdi, 0x40
0000000142cdf51d  4883ed01             sub      rbp, 1
0000000142cdf521  75ad                 jne      0x142cdf4d0
0000000142cdf523  e9af010000           jmp      0x142cdf6d7
0000000142cdf528  85c0                 test     eax, eax
0000000142cdf52a  0f8ea7010000         jle      0x142cdf6d7
0000000142cdf530  4c89a424a0000000     mov      qword ptr [rsp + 0xa0], r12
0000000142cdf538  33ff                 xor      edi, edi
0000000142cdf53a  0f29bc2480000000     movaps   xmmword ptr [rsp + 0x80], xmm7
0000000142cdf542  660f6f3d966b2a00     movdqa   xmm7, xmmword ptr [rip + 0x2a6b96]
0000000142cdf54a  440f29442470         movaps   xmmword ptr [rsp + 0x70], xmm8
0000000142cdf550  66440f6f0507184300   movdqa   xmm8, xmmword ptr [rip + 0x431807]
0000000142cdf559  440f294c2460         movaps   xmmword ptr [rsp + 0x60], xmm9
0000000142cdf55f  66440f6f0d08184300   movdqa   xmm9, xmmword ptr [rip + 0x431808]
0000000142cdf568  440f29542450         movaps   xmmword ptr [rsp + 0x50], xmm10
0000000142cdf56e  f3440f10156db52900   movss    xmm10, dword ptr [rip + 0x29b56d]
0000000142cdf577  0f29b42490000000     movaps   xmmword ptr [rsp + 0x90], xmm6
0000000142cdf57f  90                   nop      
0000000142cdf580  4c8b6618             mov      r12, qword ptr [rsi + 0x18]
0000000142cdf584  4a8b5c2734           mov      rbx, qword ptr [rdi + r12 + 0x34]
0000000142cdf589  488bcb               mov      rcx, rbx
0000000142cdf58c  e88f53fdff           call     0x142cb4920
0000000142cdf591  3c02                 cmp      al, 2
0000000142cdf593  0f8406010000         je       0x142cdf69f
0000000142cdf599  410f106f10           movups   xmm5, xmmword ptr [r15 + 0x10]
0000000142cdf59e  488d542420           lea      rdx, [rsp + 0x20]
0000000142cdf5a3  420fbf442730         movsx    eax, word ptr [rdi + r12 + 0x30]
0000000142cdf5a9  0f28e5               movaps   xmm4, xmm5
0000000142cdf5ac  410faf4618           imul     eax, dword ptr [r14 + 0x18]
0000000142cdf5b1  0f28d5               movaps   xmm2, xmm5
0000000142cdf5b4  0fc6d54e             shufps   xmm2, xmm5, 0x4e
0000000142cdf5b8  410f57d0             xorps    xmm2, xmm8
0000000142cdf5bc  0fc6e51b             shufps   xmm4, xmm5, 0x1b
0000000142cdf5c0  410f57e1             xorps    xmm4, xmm9
0000000142cdf5c4  4863c8               movsxd   rcx, eax
0000000142cdf5c7  498b06               mov      rax, qword ptr [r14]
0000000142cdf5ca  0f103401             movups   xmm6, xmmword ptr [rcx + rax]
0000000142cdf5ce  498b4608             mov      rax, qword ptr [r14 + 8]
0000000142cdf5d2  410f597720           mulps    xmm6, xmmword ptr [r15 + 0x20]
0000000142cdf5d7  0f101c01             movups   xmm3, xmmword ptr [rcx + rax]
0000000142cdf5db  488bcb               mov      rcx, rbx
0000000142cdf5de  0f28c3               movaps   xmm0, xmm3
0000000142cdf5e1  0f28cb               movaps   xmm1, xmm3
0000000142cdf5e4  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cdf5e8  0f59cd               mulps    xmm1, xmm5
0000000142cdf5eb  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cdf5ef  0f59e0               mulps    xmm4, xmm0
0000000142cdf5f2  0f28c3               movaps   xmm0, xmm3
0000000142cdf5f5  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cdf5f9  0f59d0               mulps    xmm2, xmm0
0000000142cdf5fc  0f28c5               movaps   xmm0, xmm5
0000000142cdf5ff  0f58e1               addps    xmm4, xmm1
0000000142cdf602  0fc6c5b1             shufps   xmm0, xmm5, 0xb1
0000000142cdf606  0f57c7               xorps    xmm0, xmm7
0000000142cdf609  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cdf60d  0f59c3               mulps    xmm0, xmm3
0000000142cdf610  0f58e2               addps    xmm4, xmm2
0000000142cdf613  0f58e0               addps    xmm4, xmm0
0000000142cdf616  0f28c4               movaps   xmm0, xmm4
0000000142cdf619  0f59c4               mulps    xmm0, xmm4
0000000142cdf61c  0f28c8               movaps   xmm1, xmm0
0000000142cdf61f  0fc6c8b1             shufps   xmm1, xmm0, 0xb1
0000000142cdf623  0f58c8               addps    xmm1, xmm0
0000000142cdf626  0f28c6               movaps   xmm0, xmm6
0000000142cdf629  0f28d1               movaps   xmm2, xmm1
0000000142cdf62c  0fc6d14e             shufps   xmm2, xmm1, 0x4e
0000000142cdf630  0f58d1               addps    xmm2, xmm1
0000000142cdf633  0f57c9               xorps    xmm1, xmm1
0000000142cdf636  f3410f10ca           movss    xmm1, xmm10
0000000142cdf63b  f30f51d2             sqrtss   xmm2, xmm2
0000000142cdf63f  f30f5eca             divss    xmm1, xmm2
0000000142cdf643  0f28d5               movaps   xmm2, xmm5
0000000142cdf646  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cdf64a  0f59cc               mulps    xmm1, xmm4
0000000142cdf64d  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cdf651  0f59c2               mulps    xmm0, xmm2
0000000142cdf654  0f294c2430           movaps   xmmword ptr [rsp + 0x30], xmm1
0000000142cdf659  0f28ce               movaps   xmm1, xmm6
0000000142cdf65c  0fc6cec9             shufps   xmm1, xmm6, 0xc9
0000000142cdf660  0f59cd               mulps    xmm1, xmm5
0000000142cdf663  0f5cc8               subps    xmm1, xmm0
0000000142cdf666  0f28c5               movaps   xmm0, xmm5
0000000142cdf669  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cdf66d  0f59c6               mulps    xmm0, xmm6
0000000142cdf670  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdf674  0f58c1               addps    xmm0, xmm1
0000000142cdf677  0f28c8               movaps   xmm1, xmm0
0000000142cdf67a  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cdf67e  0f59cd               mulps    xmm1, xmm5
0000000142cdf681  0f59c2               mulps    xmm0, xmm2
0000000142cdf684  0f5cc8               subps    xmm1, xmm0
0000000142cdf687  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cdf68b  0f58c9               addps    xmm1, xmm1
0000000142cdf68e  0f58ce               addps    xmm1, xmm6
0000000142cdf691  410f580f             addps    xmm1, xmmword ptr [r15]
0000000142cdf695  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cdf69a  e8415dfdff           call     0x142cb53e0
0000000142cdf69f  4883c740             add      rdi, 0x40
0000000142cdf6a3  4883ed01             sub      rbp, 1
0000000142cdf6a7  0f85d3feffff         jne      0x142cdf580
0000000142cdf6ad  440f28542450         movaps   xmm10, xmmword ptr [rsp + 0x50]
0000000142cdf6b3  440f284c2460         movaps   xmm9, xmmword ptr [rsp + 0x60]
0000000142cdf6b9  440f28442470         movaps   xmm8, xmmword ptr [rsp + 0x70]
0000000142cdf6bf  0f28bc2480000000     movaps   xmm7, xmmword ptr [rsp + 0x80]
0000000142cdf6c7  0f28b42490000000     movaps   xmm6, xmmword ptr [rsp + 0x90]
0000000142cdf6cf  4c8ba424a0000000     mov      r12, qword ptr [rsp + 0xa0]
0000000142cdf6d7  488b9c24b8000000     mov      rbx, qword ptr [rsp + 0xb8]
0000000142cdf6df  488bbc24a8000000     mov      rdi, qword ptr [rsp + 0xa8]
0000000142cdf6e7  488bac24b0000000     mov      rbp, qword ptr [rsp + 0xb0]
0000000142cdf6ef  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cdf6f4  4833cc               xor      rcx, rsp
0000000142cdf6f7  e844469eff           call     0x1426c3d40
0000000142cdf6fc  4881c4c0000000       add      rsp, 0xc0
0000000142cdf703  415f                 pop      r15
0000000142cdf705  415e                 pop      r14
0000000142cdf707  5e                   pop      rsi
0000000142cdf708  c3                   ret      
