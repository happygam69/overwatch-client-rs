; 0x14068b620..0x14068b88b linear .pdata disassembly
000000014068b620  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014068b625  57                   push     rdi
000000014068b626  4883ec70             sub      rsp, 0x70
000000014068b62a  4180b8e10d000000     cmp      byte ptr [r8 + 0xde1], 0
000000014068b632  498bd8               mov      rbx, r8
000000014068b635  440f29442440         movaps   xmmword ptr [rsp + 0x40], xmm8
000000014068b63b  488bfa               mov      rdi, rdx
000000014068b63e  440f28c3             movaps   xmm8, xmm3
000000014068b642  0f852f020000         jne      0x14068b877
000000014068b648  410f108050130000     movups   xmm0, xmmword ptr [r8 + 0x1350]
000000014068b650  488bcb               mov      rcx, rbx
000000014068b653  440f294c2430         movaps   xmmword ptr [rsp + 0x30], xmm9
000000014068b659  440f100a             movups   xmm9, xmmword ptr [rdx]
000000014068b65d  410f118060130000     movups   xmmword ptr [r8 + 0x1360], xmm0
000000014068b665  e8e6c40f00           call     0x140787b50
000000014068b66a  4885c0               test     rax, rax
000000014068b66d  0f84fe010000         je       0x14068b871
000000014068b673  f30f105810           movss    xmm3, dword ptr [rax + 0x10]
000000014068b678  0f57c0               xorps    xmm0, xmm0
000000014068b67b  0f2fd8               comiss   xmm3, xmm0
000000014068b67e  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
000000014068b683  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
000000014068b688  0f86cc000000         jbe      0x14068b75a
000000014068b68e  80781400             cmp      byte ptr [rax + 0x14], 0
000000014068b692  0f28cb               movaps   xmm1, xmm3
000000014068b695  f30f103d47f48e02     movss    xmm7, dword ptr [rip + 0x28ef447]
000000014068b69d  0f28f3               movaps   xmm6, xmm3
000000014068b6a0  0f1010               movups   xmm2, xmmword ptr [rax]
000000014068b6a3  f3410f59c8           mulss    xmm1, xmm8
000000014068b6a8  0fc6f600             shufps   xmm6, xmm6, 0
000000014068b6ac  450fc6c000           shufps   xmm8, xmm8, 0
000000014068b6b1  0f28c1               movaps   xmm0, xmm1
000000014068b6b4  f30f59c1             mulss    xmm0, xmm1
000000014068b6b8  0f28e8               movaps   xmm5, xmm0
000000014068b6bb  f30f5905ddd48f02     mulss    xmm0, dword ptr [rip + 0x28fd4dd]
000000014068b6c3  f30f592dd1d48f02     mulss    xmm5, dword ptr [rip + 0x28fd4d1]
000000014068b6cb  f30f58c1             addss    xmm0, xmm1
000000014068b6cf  f30f59e9             mulss    xmm5, xmm1
000000014068b6d3  f30f58ef             addss    xmm5, xmm7
000000014068b6d7  f30f58e8             addss    xmm5, xmm0
000000014068b6db  f30f5efd             divss    xmm7, xmm5
000000014068b6df  7433                 je       0x14068b714
000000014068b6e1  0f108b50130000       movups   xmm1, xmmword ptr [rbx + 0x1350]
000000014068b6e8  f30f104704           movss    xmm0, dword ptr [rdi + 4]
000000014068b6ed  0f28d9               movaps   xmm3, xmm1
000000014068b6f0  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014068b6f4  f30f10d8             movss    xmm3, xmm0
000000014068b6f8  0fc6dbe1             shufps   xmm3, xmm3, 0xe1
000000014068b6fc  0f5cd9               subps    xmm3, xmm1
000000014068b6ff  0f28e3               movaps   xmm4, xmm3
000000014068b702  0f59e6               mulps    xmm4, xmm6
000000014068b705  0f58e2               addps    xmm4, xmm2
000000014068b708  410f59e0             mulps    xmm4, xmm8
000000014068b70c  0f28c4               movaps   xmm0, xmm4
000000014068b70f  0f58e3               addps    xmm4, xmm3
000000014068b712  eb1d                 jmp      0x14068b731
000000014068b714  440f5c8b50130000     subps    xmm9, xmmword ptr [rbx + 0x1350]
000000014068b71c  410f28e1             movaps   xmm4, xmm9
000000014068b720  0f59e6               mulps    xmm4, xmm6
000000014068b723  0f58e2               addps    xmm4, xmm2
000000014068b726  410f59e0             mulps    xmm4, xmm8
000000014068b72a  0f28c4               movaps   xmm0, xmm4
000000014068b72d  410f58e1             addps    xmm4, xmm9
000000014068b731  0f59c6               mulps    xmm0, xmm6
000000014068b734  0f28cf               movaps   xmm1, xmm7
000000014068b737  0fc6c900             shufps   xmm1, xmm1, 0
000000014068b73b  0f59e1               mulps    xmm4, xmm1
000000014068b73e  0f5cd0               subps    xmm2, xmm0
000000014068b741  0f59d1               mulps    xmm2, xmm1
000000014068b744  0f1110               movups   xmmword ptr [rax], xmm2
000000014068b747  0f58a350130000       addps    xmm4, xmmword ptr [rbx + 0x1350]
000000014068b74e  0f11a350130000       movups   xmmword ptr [rbx + 0x1350], xmm4
000000014068b755  e90d010000           jmp      0x14068b867
000000014068b75a  0f8307010000         jae      0x14068b867
000000014068b760  0f10bb50130000       movups   xmm7, xmmword ptr [rbx + 0x1350]
000000014068b767  410f28c0             movaps   xmm0, xmm8
000000014068b76b  0f1028               movups   xmm5, xmmword ptr [rax]
000000014068b76e  440f5ccf             subps    xmm9, xmm7
000000014068b772  0f571d27608f02       xorps    xmm3, xmmword ptr [rip + 0x28f6027]
000000014068b779  0fc6c000             shufps   xmm0, xmm0, 0
000000014068b77d  0f28e3               movaps   xmm4, xmm3
000000014068b780  f3410f59e0           mulss    xmm4, xmm8
000000014068b785  0fc6db00             shufps   xmm3, xmm3, 0
000000014068b789  410f28f1             movaps   xmm6, xmm9
000000014068b78d  0f59f3               mulps    xmm6, xmm3
000000014068b790  0f28d4               movaps   xmm2, xmm4
000000014068b793  f30f59d4             mulss    xmm2, xmm4
000000014068b797  0f58f5               addps    xmm6, xmm5
000000014068b79a  0f28ca               movaps   xmm1, xmm2
000000014068b79d  f30f5915fbd38f02     mulss    xmm2, dword ptr [rip + 0x28fd3fb]
000000014068b7a5  f30f590defd38f02     mulss    xmm1, dword ptr [rip + 0x28fd3ef]
000000014068b7ad  0f59f0               mulps    xmm6, xmm0
000000014068b7b0  f30f58d4             addss    xmm2, xmm4
000000014068b7b4  f30f100528f38e02     movss    xmm0, dword ptr [rip + 0x28ef328]
000000014068b7bc  f30f59cc             mulss    xmm1, xmm4
000000014068b7c0  f30f58c8             addss    xmm1, xmm0
000000014068b7c4  f30f58ca             addss    xmm1, xmm2
000000014068b7c8  f30f5ec1             divss    xmm0, xmm1
000000014068b7cc  0f28d0               movaps   xmm2, xmm0
000000014068b7cf  0f28c6               movaps   xmm0, xmm6
000000014068b7d2  0f59c3               mulps    xmm0, xmm3
000000014068b7d5  410f58f1             addps    xmm6, xmm9
000000014068b7d9  f30f101d37938f02     movss    xmm3, dword ptr [rip + 0x28f9337]
000000014068b7e1  0fc6d200             shufps   xmm2, xmm2, 0
000000014068b7e5  0f5ce8               subps    xmm5, xmm0
000000014068b7e8  0f59f2               mulps    xmm6, xmm2
000000014068b7eb  0f58f7               addps    xmm6, xmm7
000000014068b7ee  0f59ea               mulps    xmm5, xmm2
000000014068b7f1  660f6f15f7f28e02     movdqa   xmm2, xmmword ptr [rip + 0x28ef2f7]
000000014068b7f9  0f28c6               movaps   xmm0, xmm6
000000014068b7fc  0f1128               movups   xmmword ptr [rax], xmm5
000000014068b7ff  f30f5cc7             subss    xmm0, xmm7
000000014068b803  0f11b350130000       movups   xmmword ptr [rbx + 0x1350], xmm6
000000014068b80a  0f54c2               andps    xmm0, xmm2
000000014068b80d  0f2fc3               comiss   xmm0, xmm3
000000014068b810  773d                 ja       0x14068b84f
000000014068b812  0f28ce               movaps   xmm1, xmm6
000000014068b815  0f28c7               movaps   xmm0, xmm7
000000014068b818  0fc6ce55             shufps   xmm1, xmm6, 0x55
000000014068b81c  0fc6c755             shufps   xmm0, xmm7, 0x55
000000014068b820  f30f5cc8             subss    xmm1, xmm0
000000014068b824  0f54ca               andps    xmm1, xmm2
000000014068b827  0f2fcb               comiss   xmm1, xmm3
000000014068b82a  7723                 ja       0x14068b84f
000000014068b82c  0fc6f6aa             shufps   xmm6, xmm6, 0xaa
000000014068b830  0fc6ffaa             shufps   xmm7, xmm7, 0xaa
000000014068b834  f30f5cf7             subss    xmm6, xmm7
000000014068b838  0f54f2               andps    xmm6, xmm2
000000014068b83b  0f2ff3               comiss   xmm6, xmm3
000000014068b83e  770f                 ja       0x14068b84f
000000014068b840  0f57c0               xorps    xmm0, xmm0
000000014068b843  c7401000000000       mov      dword ptr [rax + 0x10], 0
000000014068b84a  0f1100               movups   xmmword ptr [rax], xmm0
000000014068b84d  eb18                 jmp      0x14068b867
000000014068b84f  f30f104010           movss    xmm0, dword ptr [rax + 0x10]
000000014068b854  f3440f59059bd58f02   mulss    xmm8, dword ptr [rip + 0x28fd59b]
000000014068b85d  f3410f5cc0           subss    xmm0, xmm8
000000014068b862  f30f114010           movss    dword ptr [rax + 0x10], xmm0
000000014068b867  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
000000014068b86c  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
000000014068b871  440f284c2430         movaps   xmm9, xmmword ptr [rsp + 0x30]
000000014068b877  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
000000014068b87f  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
000000014068b885  4883c470             add      rsp, 0x70
000000014068b889  5f                   pop      rdi
000000014068b88a  c3                   ret      
