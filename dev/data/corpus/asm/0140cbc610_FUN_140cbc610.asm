; 0x140cbc610..0x140cbc83d linear .pdata disassembly
0000000140cbc610  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cbc615  57                   push     rdi
0000000140cbc616  4881ecb0000000       sub      rsp, 0xb0
0000000140cbc61d  488b051c99e002       mov      rax, qword ptr [rip + 0x2e0991c]
0000000140cbc624  4833c4               xor      rax, rsp
0000000140cbc627  4889442460           mov      qword ptr [rsp + 0x60], rax
0000000140cbc62c  8b81d0100000         mov      eax, dword ptr [rcx + 0x10d0]
0000000140cbc632  0fb6fa               movzx    edi, dl
0000000140cbc635  d1e8                 shr      eax, 1
0000000140cbc637  488bd9               mov      rbx, rcx
0000000140cbc63a  2401                 and      al, 1
0000000140cbc63c  3ac2                 cmp      al, dl
0000000140cbc63e  0f84db010000         je       0x140cbc81f
0000000140cbc644  440f29842480000000   movaps   xmmword ptr [rsp + 0x80], xmm8
0000000140cbc64d  41b001               mov      r8b, 1
0000000140cbc650  440f294c2470         movaps   xmmword ptr [rsp + 0x70], xmm9
0000000140cbc656  e865abfeff           call     0x140ca71c0
0000000140cbc65b  f3440f1005bccd2c02   movss    xmm8, dword ptr [rip + 0x22ccdbc]
0000000140cbc664  0f57c9               xorps    xmm1, xmm1
0000000140cbc667  f30f10c8             movss    xmm1, xmm0
0000000140cbc66b  41b001               mov      r8b, 1
0000000140cbc66e  400fb6d7             movzx    edx, dil
0000000140cbc672  f3440f5fc1           maxss    xmm8, xmm1
0000000140cbc677  488bcb               mov      rcx, rbx
0000000140cbc67a  e871aafeff           call     0x140ca70f0
0000000140cbc67f  488b8bd81a0000       mov      rcx, qword ptr [rbx + 0x1ad8]
0000000140cbc686  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbc68b  410f28c8             movaps   xmm1, xmm8
0000000140cbc68f  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000140cbc697  f30f590db5de2c02     mulss    xmm1, dword ptr [rip + 0x22cdeb5]
0000000140cbc69f  0f57d2               xorps    xmm2, xmm2
0000000140cbc6a2  48c744242800000000   mov      qword ptr [rsp + 0x28], 0
0000000140cbc6ab  f30f10d0             movss    xmm2, xmm0
0000000140cbc6af  f3440f11442450       movss    dword ptr [rsp + 0x50], xmm8
0000000140cbc6b6  f3440f11442434       movss    dword ptr [rsp + 0x34], xmm8
0000000140cbc6bd  440f28c9             movaps   xmm9, xmm1
0000000140cbc6c1  c7442454ffffffff     mov      dword ptr [rsp + 0x54], 0xffffffff
0000000140cbc6c9  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000140cbc6ce  f3440f5fca           maxss    xmm9, xmm2
0000000140cbc6d3  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cbc6d7  c744243000000000     mov      dword ptr [rsp + 0x30], 0
0000000140cbc6df  48c744243800000000   mov      qword ptr [rsp + 0x38], 0
0000000140cbc6e8  410f28c1             movaps   xmm0, xmm9
0000000140cbc6ec  f3410f58c0           addss    xmm0, xmm8
0000000140cbc6f1  f30f10c8             movss    xmm1, xmm0
0000000140cbc6f5  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000140cbc6f9  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000140cbc6fe  e86d0a0002           call     0x142cbd170
0000000140cbc703  84c0                 test     al, al
0000000140cbc705  0f8405010000         je       0x140cbc810
0000000140cbc70b  400fb6d7             movzx    edx, dil
0000000140cbc70f  488bcb               mov      rcx, rbx
0000000140cbc712  e8e9c9feff           call     0x140ca9100
0000000140cbc717  f30f1083b4050000     movss    xmm0, dword ptr [rbx + 0x5b4]
0000000140cbc71f  f30f109ba8050000     movss    xmm3, dword ptr [rbx + 0x5a8]
0000000140cbc727  0f28d0               movaps   xmm2, xmm0
0000000140cbc72a  0f2fc3               comiss   xmm0, xmm3
0000000140cbc72d  f30f5cd3             subss    xmm2, xmm3
0000000140cbc731  733c                 jae      0x140cbc76f
0000000140cbc733  f30f108bfc100000     movss    xmm1, dword ptr [rbx + 0x10fc]
0000000140cbc73b  4084ff               test     dil, dil
0000000140cbc73e  7406                 je       0x140cbc746
0000000140cbc740  f30f5cca             subss    xmm1, xmm2
0000000140cbc744  eb07                 jmp      0x140cbc74d
0000000140cbc746  f30f58ca             addss    xmm1, xmm2
0000000140cbc74a  0f28c3               movaps   xmm0, xmm3
0000000140cbc74d  0f57054c502c02       xorps    xmm0, xmmword ptr [rip + 0x22c504c]
0000000140cbc754  0f57d2               xorps    xmm2, xmm2
0000000140cbc757  f30f10d0             movss    xmm2, xmm0
0000000140cbc75b  f30f5fd1             maxss    xmm2, xmm1
0000000140cbc75f  f30f1193fc100000     movss    dword ptr [rbx + 0x10fc], xmm2
0000000140cbc767  f30f119300110000     movss    dword ptr [rbx + 0x1100], xmm2
0000000140cbc76f  488b03               mov      rax, qword ptr [rbx]
0000000140cbc772  488bcb               mov      rcx, rbx
0000000140cbc775  ff9098000000         call     qword ptr [rax + 0x98]
0000000140cbc77b  80bb741a000000       cmp      byte ptr [rbx + 0x1a74], 0
0000000140cbc782  0f8588000000         jne      0x140cbc810
0000000140cbc788  488b8b681a0000       mov      rcx, qword ptr [rbx + 0x1a68]
0000000140cbc78f  488bc1               mov      rax, rcx
0000000140cbc792  48c1e830             shr      rax, 0x30
0000000140cbc796  3dffff0000           cmp      eax, 0xffff
0000000140cbc79b  750e                 jne      0x140cbc7ab
0000000140cbc79d  83f9ff               cmp      ecx, -1
0000000140cbc7a0  7509                 jne      0x140cbc7ab
0000000140cbc7a2  48c1e920             shr      rcx, 0x20
0000000140cbc7a6  6685c9               test     cx, cx
0000000140cbc7a9  7465                 je       0x140cbc810
0000000140cbc7ab  0f29b424a0000000     movaps   xmmword ptr [rsp + 0xa0], xmm6
0000000140cbc7b3  4084ff               test     dil, dil
0000000140cbc7b6  0f29bc2490000000     movaps   xmmword ptr [rsp + 0x90], xmm7
0000000140cbc7be  b9a8050000           mov      ecx, 0x5a8
0000000140cbc7c3  b8b4050000           mov      eax, 0x5b4
0000000140cbc7c8  410f28c8             movaps   xmm1, xmm8
0000000140cbc7cc  0f44c1               cmove    eax, ecx
0000000140cbc7cf  488bcb               mov      rcx, rbx
0000000140cbc7d2  f30f103418           movss    xmm6, dword ptr [rax + rbx]
0000000140cbc7d7  0f28fe               movaps   xmm7, xmm6
0000000140cbc7da  f3410f58f9           addss    xmm7, xmm9
0000000140cbc7df  0f28d7               movaps   xmm2, xmm7
0000000140cbc7e2  e8c986feff           call     0x140ca4eb0
0000000140cbc7e7  f30f593d09482c02     mulss    xmm7, dword ptr [rip + 0x22c4809]
0000000140cbc7ef  f3410f58f8           addss    xmm7, xmm8
0000000140cbc7f4  f30f5cfe             subss    xmm7, xmm6
0000000140cbc7f8  0f28b424a0000000     movaps   xmm6, xmmword ptr [rsp + 0xa0]
0000000140cbc800  f30f11bb701a0000     movss    dword ptr [rbx + 0x1a70], xmm7
0000000140cbc808  0f28bc2490000000     movaps   xmm7, xmmword ptr [rsp + 0x90]
0000000140cbc810  440f28842480000000   movaps   xmm8, xmmword ptr [rsp + 0x80]
0000000140cbc819  440f284c2470         movaps   xmm9, xmmword ptr [rsp + 0x70]
0000000140cbc81f  488b4c2460           mov      rcx, qword ptr [rsp + 0x60]
0000000140cbc824  4833cc               xor      rcx, rsp
0000000140cbc827  e81475a001           call     0x1426c3d40
0000000140cbc82c  488b9c24d0000000     mov      rbx, qword ptr [rsp + 0xd0]
0000000140cbc834  4881c4b0000000       add      rsp, 0xb0
0000000140cbc83b  5f                   pop      rdi
0000000140cbc83c  c3                   ret      
