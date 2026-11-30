; 0x142ccd7b0..0x142ccdf3a linear .pdata disassembly
0000000142ccd7b0  488bc4               mov      rax, rsp
0000000142ccd7b3  55                   push     rbp
0000000142ccd7b4  53                   push     rbx
0000000142ccd7b5  57                   push     rdi
0000000142ccd7b6  488da818ffffff       lea      rbp, [rax - 0xe8]
0000000142ccd7bd  4881ecd0010000       sub      rsp, 0x1d0
0000000142ccd7c4  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142ccd7c8  0f2978c8             movaps   xmmword ptr [rax - 0x38], xmm7
0000000142ccd7cc  440f2940b8           movaps   xmmword ptr [rax - 0x48], xmm8
0000000142ccd7d1  440f2948a8           movaps   xmmword ptr [rax - 0x58], xmm9
0000000142ccd7d6  440f295098           movaps   xmmword ptr [rax - 0x68], xmm10
0000000142ccd7db  440f295888           movaps   xmmword ptr [rax - 0x78], xmm11
0000000142ccd7e0  440f29a078ffffff     movaps   xmmword ptr [rax - 0x88], xmm12
0000000142ccd7e8  440f29a868ffffff     movaps   xmmword ptr [rax - 0x98], xmm13
0000000142ccd7f0  440f29b058ffffff     movaps   xmmword ptr [rax - 0xa8], xmm14
0000000142ccd7f8  440f29b848ffffff     movaps   xmmword ptr [rax - 0xb8], xmm15
0000000142ccd800  488b053987df00       mov      rax, qword ptr [rip + 0xdf8739]
0000000142ccd807  4833c4               xor      rax, rsp
0000000142ccd80a  48894520             mov      qword ptr [rbp + 0x20], rax
0000000142ccd80e  488bda               mov      rbx, rdx
0000000142ccd811  418b5038             mov      edx, dword ptr [r8 + 0x38]
0000000142ccd815  85d2                 test     edx, edx
0000000142ccd817  0f8ee8000000         jle      0x142ccd905
0000000142ccd81d  f30f104120           movss    xmm0, dword ptr [rcx + 0x20]
0000000142ccd822  33ff                 xor      edi, edi
0000000142ccd824  410f104910           movups   xmm1, xmmword ptr [r9 + 0x10]
0000000142ccd829  410f1010             movups   xmm2, xmmword ptr [r8]
0000000142ccd82d  498b4030             mov      rax, qword ptr [r8 + 0x30]
0000000142ccd831  0fc6c000             shufps   xmm0, xmm0, 0
0000000142ccd835  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142ccd839  410f1001             movups   xmm0, xmmword ptr [r9]
0000000142ccd83d  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142ccd841  660f6f0577084500     movdqa   xmm0, xmmword ptr [rip + 0x450877]
0000000142ccd849  410f5f4050           maxps    xmm0, xmmword ptr [r8 + 0x50]
0000000142ccd84e  48894590             mov      qword ptr [rbp - 0x70], rax
0000000142ccd852  410fb64072           movzx    eax, byte ptr [r8 + 0x72]
0000000142ccd857  48894c2470           mov      qword ptr [rsp + 0x70], rcx
0000000142ccd85c  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142ccd861  895598               mov      dword ptr [rbp - 0x68], edx
0000000142ccd864  488d542470           lea      rdx, [rsp + 0x70]
0000000142ccd869  c744247802000000     mov      dword ptr [rsp + 0x78], 2
0000000142ccd871  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142ccd875  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142ccd87a  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142ccd87e  0f5cca               subps    xmm1, xmm2
0000000142ccd881  410f104040           movups   xmm0, xmmword ptr [r8 + 0x40]
0000000142ccd886  0f2945e0             movaps   xmmword ptr [rbp - 0x20], xmm0
0000000142ccd88a  410f104020           movups   xmm0, xmmword ptr [r8 + 0x20]
0000000142ccd88f  0f294500             movaps   xmmword ptr [rbp], xmm0
0000000142ccd893  0f280566712b00       movaps   xmm0, xmmword ptr [rip + 0x2b7166]
0000000142ccd89a  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142ccd89f  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccd8a4  0f280575d43900       movaps   xmm0, xmmword ptr [rip + 0x39d475]
0000000142ccd8ab  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142ccd8b0  0f2955d0             movaps   xmmword ptr [rbp - 0x30], xmm2
0000000142ccd8b4  0f294df0             movaps   xmmword ptr [rbp - 0x10], xmm1
0000000142ccd8b8  884510               mov      byte ptr [rbp + 0x10], al
0000000142ccd8bb  c6451100             mov      byte ptr [rbp + 0x11], 0
0000000142ccd8bf  48897c2460           mov      qword ptr [rsp + 0x60], rdi
0000000142ccd8c4  e897bbffff           call     0x142cc9460
0000000142ccd8c9  84c0                 test     al, al
0000000142ccd8cb  0f8414060000         je       0x142ccdee5
0000000142ccd8d1  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000142ccd8d6  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccd8db  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142ccd8de  0f28442450           movaps   xmm0, xmmword ptr [rsp + 0x50]
0000000142ccd8e3  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142ccd8e7  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000142ccd8eb  b8ffffffff           mov      eax, 0xffffffff
0000000142ccd8f0  897b34               mov      dword ptr [rbx + 0x34], edi
0000000142ccd8f3  894330               mov      dword ptr [rbx + 0x30], eax
0000000142ccd8f6  66894338             mov      word ptr [rbx + 0x38], ax
0000000142ccd8fa  b001                 mov      al, 1
0000000142ccd8fc  48897b3c             mov      qword ptr [rbx + 0x3c], rdi
0000000142ccd900  e9e2050000           jmp      0x142ccdee7
0000000142ccd905  0f105110             movups   xmm2, xmmword ptr [rcx + 0x10]
0000000142ccd909  0f1039               movups   xmm7, xmmword ptr [rcx]
0000000142ccd90c  0f28da               movaps   xmm3, xmm2
0000000142ccd90f  f3440f1035002f4400   movss    xmm14, dword ptr [rip + 0x442f00]
0000000142ccd918  0f5cdf               subps    xmm3, xmm7
0000000142ccd91b  0f28eb               movaps   xmm5, xmm3
0000000142ccd91e  0f59eb               mulps    xmm5, xmm3
0000000142ccd921  0f28cd               movaps   xmm1, xmm5
0000000142ccd924  0fc6cd99             shufps   xmm1, xmm5, 0x99
0000000142ccd928  f30f58e9             addss    xmm5, xmm1
0000000142ccd92c  0f28c1               movaps   xmm0, xmm1
0000000142ccd92f  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccd933  f30f58e8             addss    xmm5, xmm0
0000000142ccd937  410f2fee             comiss   xmm5, xmm14
0000000142ccd93b  7735                 ja       0x142ccd972
0000000142ccd93d  0f58fa               addps    xmm7, xmm2
0000000142ccd940  0f593d29f49100       mulps    xmm7, xmmword ptr [rip + 0x91f429]
0000000142ccd947  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142ccd94c  f30f104120           movss    xmm0, dword ptr [rcx + 0x20]
0000000142ccd951  b8ffffffff           mov      eax, 0xffffffff
0000000142ccd956  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142ccd95b  f30f11442440         movss    dword ptr [rsp + 0x40], xmm0
0000000142ccd961  488bd3               mov      rdx, rbx
0000000142ccd964  89442444             mov      dword ptr [rsp + 0x44], eax
0000000142ccd968  e8d3050000           call     0x142ccdf40
0000000142ccd96d  e975050000           jmp      0x142ccdee7
0000000142ccd972  450f106910           movups   xmm13, xmmword ptr [r9 + 0x10]
0000000142ccd977  450f1000             movups   xmm8, xmmword ptr [r8]
0000000142ccd97b  450f28d5             movaps   xmm10, xmm13
0000000142ccd97f  f30f10355dd12a00     movss    xmm6, dword ptr [rip + 0x2ad15d]
0000000142ccd987  410f28d0             movaps   xmm2, xmm8
0000000142ccd98b  410f5c11             subps    xmm2, xmmword ptr [r9]
0000000142ccd98f  f30f51ed             sqrtss   xmm5, xmm5
0000000142ccd993  440f28fe             movaps   xmm15, xmm6
0000000142ccd997  0f28c2               movaps   xmm0, xmm2
0000000142ccd99a  450fc6d5c9           shufps   xmm10, xmm13, 0xc9
0000000142ccd99f  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142ccd9a3  410f28ca             movaps   xmm1, xmm10
0000000142ccd9a7  0f59ca               mulps    xmm1, xmm2
0000000142ccd9aa  410f28e2             movaps   xmm4, xmm10
0000000142ccd9ae  410f59c5             mulps    xmm0, xmm13
0000000142ccd9b2  f3440f5efd           divss    xmm15, xmm5
0000000142ccd9b7  0f5cc8               subps    xmm1, xmm0
0000000142ccd9ba  440f29542430         movaps   xmmword ptr [rsp + 0x30], xmm10
0000000142ccd9c0  410f28c5             movaps   xmm0, xmm13
0000000142ccd9c4  450fc6ff00           shufps   xmm15, xmm15, 0
0000000142ccd9c9  410fc6c5ff           shufps   xmm0, xmm13, 0xff
0000000142ccd9ce  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142ccd9d3  0f59c2               mulps    xmm0, xmm2
0000000142ccd9d6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccd9da  440f59fb             mulps    xmm15, xmm3
0000000142ccd9de  f30f105920           movss    xmm3, dword ptr [rcx + 0x20]
0000000142ccd9e3  0f58c8               addps    xmm1, xmm0
0000000142ccd9e6  440f28cb             movaps   xmm9, xmm3
0000000142ccd9ea  0fc6ed00             shufps   xmm5, xmm5, 0
0000000142ccd9ee  450fc6c900           shufps   xmm9, xmm9, 0
0000000142ccd9f3  450f584850           addps    xmm9, xmmword ptr [r8 + 0x50]
0000000142ccd9f8  450f28df             movaps   xmm11, xmm15
0000000142ccd9fc  0f59e1               mulps    xmm4, xmm1
0000000142ccd9ff  0f28c1               movaps   xmm0, xmm1
0000000142ccda02  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccda06  410f59c5             mulps    xmm0, xmm13
0000000142ccda0a  450f28e1             movaps   xmm12, xmm9
0000000142ccda0e  450f59e1             mulps    xmm12, xmm9
0000000142ccda12  0f5ce0               subps    xmm4, xmm0
0000000142ccda15  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142ccda19  0f58e4               addps    xmm4, xmm4
0000000142ccda1c  0f58e2               addps    xmm4, xmm2
0000000142ccda1f  0f5ce7               subps    xmm4, xmm7
0000000142ccda22  440f59dc             mulps    xmm11, xmm4
0000000142ccda26  0f28d4               movaps   xmm2, xmm4
0000000142ccda29  410f28cb             movaps   xmm1, xmm11
0000000142ccda2d  410fc6cb99           shufps   xmm1, xmm11, 0x99
0000000142ccda32  f3440f58d9           addss    xmm11, xmm1
0000000142ccda37  0f28c1               movaps   xmm0, xmm1
0000000142ccda3a  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccda3e  f3440f58d8           addss    xmm11, xmm0
0000000142ccda43  450fc6db00           shufps   xmm11, xmm11, 0
0000000142ccda48  410f28c3             movaps   xmm0, xmm11
0000000142ccda4c  410f59c7             mulps    xmm0, xmm15
0000000142ccda50  0f5cd0               subps    xmm2, xmm0
0000000142ccda53  0f59d2               mulps    xmm2, xmm2
0000000142ccda56  0f28ca               movaps   xmm1, xmm2
0000000142ccda59  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccda5d  f30f58d1             addss    xmm2, xmm1
0000000142ccda61  0f28c1               movaps   xmm0, xmm1
0000000142ccda64  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccda68  f30f58d0             addss    xmm2, xmm0
0000000142ccda6c  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccda70  410fc2d401           cmpltps  xmm2, xmm12
0000000142ccda75  0f50c2               movmskps eax, xmm2
0000000142ccda78  83f80f               cmp      eax, 0xf
0000000142ccda7b  0f85c4000000         jne      0x142ccdb45
0000000142ccda81  0f2815786f2b00       movaps   xmm2, xmmword ptr [rip + 0x2b6f78]
0000000142ccda88  440f5ddd             minps    xmm11, xmm5
0000000142ccda8c  410f5fd3             maxps    xmm2, xmm11
0000000142ccda90  410f59d7             mulps    xmm2, xmm15
0000000142ccda94  0f5ce2               subps    xmm4, xmm2
0000000142ccda97  0f59e4               mulps    xmm4, xmm4
0000000142ccda9a  0f28cc               movaps   xmm1, xmm4
0000000142ccda9d  0fc6cc99             shufps   xmm1, xmm4, 0x99
0000000142ccdaa1  f30f58e1             addss    xmm4, xmm1
0000000142ccdaa5  0f28c1               movaps   xmm0, xmm1
0000000142ccdaa8  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdaac  f30f58e0             addss    xmm4, xmm0
0000000142ccdab0  0fc6e400             shufps   xmm4, xmm4, 0
0000000142ccdab4  410fc2e401           cmpltps  xmm4, xmm12
0000000142ccdab9  0f50c4               movmskps eax, xmm4
0000000142ccdabc  83f80f               cmp      eax, 0xf
0000000142ccdabf  755b                 jne      0x142ccdb1c
0000000142ccdac1  4180787200           cmp      byte ptr [r8 + 0x72], 0
0000000142ccdac6  0f8419040000         je       0x142ccdee5
0000000142ccdacc  410f105810           movups   xmm3, xmmword ptr [r8 + 0x10]
0000000142ccdad1  410f5cd8             subps    xmm3, xmm8
0000000142ccdad5  0f28d3               movaps   xmm2, xmm3
0000000142ccdad8  0f59d3               mulps    xmm2, xmm3
0000000142ccdadb  0f28ca               movaps   xmm1, xmm2
0000000142ccdade  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccdae2  f30f58d1             addss    xmm2, xmm1
0000000142ccdae6  0f28c1               movaps   xmm0, xmm1
0000000142ccdae9  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdaed  f30f58d0             addss    xmm2, xmm0
0000000142ccdaf1  410f2fd6             comiss   xmm2, xmm14
0000000142ccdaf5  760f                 jbe      0x142ccdb06
0000000142ccdaf7  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccdafb  f30f5ef2             divss    xmm6, xmm2
0000000142ccdaff  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ccdb03  0f59de               mulps    xmm3, xmm6
0000000142ccdb06  440f1103             movups   xmmword ptr [rbx], xmm8
0000000142ccdb0a  33ff                 xor      edi, edi
0000000142ccdb0c  0f115b10             movups   xmmword ptr [rbx + 0x10], xmm3
0000000142ccdb10  0f2805e96e2b00       movaps   xmm0, xmmword ptr [rip + 0x2b6ee9]
0000000142ccdb17  e9cbfdffff           jmp      0x142ccd8e7
0000000142ccdb1c  0f58fa               addps    xmm7, xmm2
0000000142ccdb1f  f30f115c2440         movss    dword ptr [rsp + 0x40], xmm3
0000000142ccdb25  b8ffffffff           mov      eax, 0xffffffff
0000000142ccdb2a  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142ccdb2f  488bd3               mov      rdx, rbx
0000000142ccdb32  89442444             mov      dword ptr [rsp + 0x44], eax
0000000142ccdb36  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142ccdb3b  e800040000           call     0x142ccdf40
0000000142ccdb40  e9a2030000           jmp      0x142ccdee7
0000000142ccdb45  410f105010           movups   xmm2, xmmword ptr [r8 + 0x10]
0000000142ccdb4a  410f28ca             movaps   xmm1, xmm10
0000000142ccdb4e  410f5cd0             subps    xmm2, xmm8
0000000142ccdb52  410f28da             movaps   xmm3, xmm10
0000000142ccdb56  0f59ca               mulps    xmm1, xmm2
0000000142ccdb59  0f28c2               movaps   xmm0, xmm2
0000000142ccdb5c  0fc6c2c9             shufps   xmm0, xmm2, 0xc9
0000000142ccdb60  410f59c5             mulps    xmm0, xmm13
0000000142ccdb64  0f5cc8               subps    xmm1, xmm0
0000000142ccdb67  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142ccdb6c  0f59c2               mulps    xmm0, xmm2
0000000142ccdb6f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccdb73  0f58c8               addps    xmm1, xmm0
0000000142ccdb76  0f59d9               mulps    xmm3, xmm1
0000000142ccdb79  0f28c1               movaps   xmm0, xmm1
0000000142ccdb7c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccdb80  410f59c5             mulps    xmm0, xmm13
0000000142ccdb84  0f5cd8               subps    xmm3, xmm0
0000000142ccdb87  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142ccdb8b  0f58db               addps    xmm3, xmm3
0000000142ccdb8e  0f58da               addps    xmm3, xmm2
0000000142ccdb91  440f28c3             movaps   xmm8, xmm3
0000000142ccdb95  440f59c3             mulps    xmm8, xmm3
0000000142ccdb99  410f28c8             movaps   xmm1, xmm8
0000000142ccdb9d  410fc6c899           shufps   xmm1, xmm8, 0x99
0000000142ccdba2  f3440f58c1           addss    xmm8, xmm1
0000000142ccdba7  0f28c1               movaps   xmm0, xmm1
0000000142ccdbaa  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdbae  f3440f58c0           addss    xmm8, xmm0
0000000142ccdbb3  450f2fc6             comiss   xmm8, xmm14
0000000142ccdbb7  0f8628030000         jbe      0x142ccdee5
0000000142ccdbbd  f3450f51c0           sqrtss   xmm8, xmm8
0000000142ccdbc2  440f28d6             movaps   xmm10, xmm6
0000000142ccdbc6  f3450f5ed0           divss    xmm10, xmm8
0000000142ccdbcb  450fc6c000           shufps   xmm8, xmm8, 0
0000000142ccdbd0  450fc6d200           shufps   xmm10, xmm10, 0
0000000142ccdbd5  440f59d3             mulps    xmm10, xmm3
0000000142ccdbd9  410f595820           mulps    xmm3, xmmword ptr [r8 + 0x20]
0000000142ccdbde  0f58dc               addps    xmm3, xmm4
0000000142ccdbe1  410f59df             mulps    xmm3, xmm15
0000000142ccdbe5  0f28cb               movaps   xmm1, xmm3
0000000142ccdbe8  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142ccdbec  f30f58d9             addss    xmm3, xmm1
0000000142ccdbf0  0f28c1               movaps   xmm0, xmm1
0000000142ccdbf3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdbf7  660f6f0da13b2b00     movdqa   xmm1, xmmword ptr [rip + 0x2b3ba1]
0000000142ccdbff  410f57c9             xorps    xmm1, xmm9
0000000142ccdc03  f30f58d8             addss    xmm3, xmm0
0000000142ccdc07  410f28c3             movaps   xmm0, xmm11
0000000142ccdc0b  0fc2c101             cmpltps  xmm0, xmm1
0000000142ccdc0f  0f50c0               movmskps eax, xmm0
0000000142ccdc12  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccdc16  83f80f               cmp      eax, 0xf
0000000142ccdc19  7513                 jne      0x142ccdc2e
0000000142ccdc1b  0f28c3               movaps   xmm0, xmm3
0000000142ccdc1e  0fc2c101             cmpltps  xmm0, xmm1
0000000142ccdc22  0f50c0               movmskps eax, xmm0
0000000142ccdc25  83f80f               cmp      eax, 0xf
0000000142ccdc28  0f84b7020000         je       0x142ccdee5
0000000142ccdc2e  440f58cd             addps    xmm9, xmm5
0000000142ccdc32  410f28c1             movaps   xmm0, xmm9
0000000142ccdc36  410fc2c301           cmpltps  xmm0, xmm11
0000000142ccdc3b  0f50c0               movmskps eax, xmm0
0000000142ccdc3e  83f80f               cmp      eax, 0xf
0000000142ccdc41  7512                 jne      0x142ccdc55
0000000142ccdc43  440fc2cb01           cmpltps  xmm9, xmm3
0000000142ccdc48  410f50c1             movmskps eax, xmm9
0000000142ccdc4c  83f80f               cmp      eax, 0xf
0000000142ccdc4f  0f8490020000         je       0x142ccdee5
0000000142ccdc55  440f280dc3d03900     movaps   xmm9, xmmword ptr [rip + 0x39d0c3]
0000000142ccdc5d  410f28da             movaps   xmm3, xmm10
0000000142ccdc61  410f59df             mulps    xmm3, xmm15
0000000142ccdc65  0f28cb               movaps   xmm1, xmm3
0000000142ccdc68  0fc6cb99             shufps   xmm1, xmm3, 0x99
0000000142ccdc6c  f30f58d9             addss    xmm3, xmm1
0000000142ccdc70  0f28c1               movaps   xmm0, xmm1
0000000142ccdc73  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdc77  f30f58d8             addss    xmm3, xmm0
0000000142ccdc7b  0fc6db00             shufps   xmm3, xmm3, 0
0000000142ccdc7f  0f28c3               movaps   xmm0, xmm3
0000000142ccdc82  0f59c3               mulps    xmm0, xmm3
0000000142ccdc85  440f5cc8             subps    xmm9, xmm0
0000000142ccdc89  410f28c1             movaps   xmm0, xmm9
0000000142ccdc8d  0fc205ebf0910001     cmpltps  xmm0, xmmword ptr [rip + 0x91f0eb]
0000000142ccdc95  0f50c0               movmskps eax, xmm0
0000000142ccdc98  83f80f               cmp      eax, 0xf
0000000142ccdc9b  0f8444020000         je       0x142ccdee5
0000000142ccdca1  66440f6f2d46862d00   movdqa   xmm13, xmmword ptr [rip + 0x2d8646]
0000000142ccdcaa  410f28d2             movaps   xmm2, xmm10
0000000142ccdcae  0f59d4               mulps    xmm2, xmm4
0000000142ccdcb1  450f5ee9             divps    xmm13, xmm9
0000000142ccdcb5  0f28ca               movaps   xmm1, xmm2
0000000142ccdcb8  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccdcbc  f30f58d1             addss    xmm2, xmm1
0000000142ccdcc0  0f28c1               movaps   xmm0, xmm1
0000000142ccdcc3  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdcc7  660f6f0d61336c00     movdqa   xmm1, xmmword ptr [rip + 0x6c3361]
0000000142ccdccf  f30f58d0             addss    xmm2, xmm0
0000000142ccdcd3  660f6f0515ce2a00     movdqa   xmm0, xmmword ptr [rip + 0x2ace15]
0000000142ccdcdb  410f54c1             andps    xmm0, xmm9
0000000142ccdcdf  440f28cb             movaps   xmm9, xmm3
0000000142ccdce3  0fc2c801             cmpltps  xmm1, xmm0
0000000142ccdce7  440f54e9             andps    xmm13, xmm1
0000000142ccdceb  450f59cb             mulps    xmm9, xmm11
0000000142ccdcef  0f550d0a6d2b00       andnps   xmm1, xmmword ptr [rip + 0x2b6d0a]
0000000142ccdcf6  410f28c3             movaps   xmm0, xmm11
0000000142ccdcfa  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccdcfe  440f56e9             orps     xmm13, xmm1
0000000142ccdd02  440f5cca             subps    xmm9, xmm2
0000000142ccdd06  0f59d3               mulps    xmm2, xmm3
0000000142ccdd09  0f5cc2               subps    xmm0, xmm2
0000000142ccdd0c  450f59cd             mulps    xmm9, xmm13
0000000142ccdd10  410f59c5             mulps    xmm0, xmm13
0000000142ccdd14  410f28d1             movaps   xmm2, xmm9
0000000142ccdd18  410f59d2             mulps    xmm2, xmm10
0000000142ccdd1c  410f59c7             mulps    xmm0, xmm15
0000000142ccdd20  0f58d4               addps    xmm2, xmm4
0000000142ccdd23  0f5cd0               subps    xmm2, xmm0
0000000142ccdd26  0f59d2               mulps    xmm2, xmm2
0000000142ccdd29  0f28ca               movaps   xmm1, xmm2
0000000142ccdd2c  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccdd30  f30f58d1             addss    xmm2, xmm1
0000000142ccdd34  0f28c1               movaps   xmm0, xmm1
0000000142ccdd37  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccdd3b  f30f58d0             addss    xmm2, xmm0
0000000142ccdd3f  410f28c4             movaps   xmm0, xmm12
0000000142ccdd43  0fc6d200             shufps   xmm2, xmm2, 0
0000000142ccdd47  0fc2c201             cmpltps  xmm0, xmm2
0000000142ccdd4b  0f50c0               movmskps eax, xmm0
0000000142ccdd4e  83f80f               cmp      eax, 0xf
0000000142ccdd51  0f848e010000         je       0x142ccdee5
0000000142ccdd57  440f5ce2             subps    xmm12, xmm2
0000000142ccdd5b  0f28159e6c2b00       movaps   xmm2, xmmword ptr [rip + 0x2b6c9e]
0000000142ccdd62  450f59e5             mulps    xmm12, xmm13
0000000142ccdd66  410f51c4             sqrtps   xmm0, xmm12
0000000142ccdd6a  440f5cc8             subps    xmm9, xmm0
0000000142ccdd6e  410f28c9             movaps   xmm1, xmm9
0000000142ccdd72  0f59cb               mulps    xmm1, xmm3
0000000142ccdd75  410f58cb             addps    xmm1, xmm11
0000000142ccdd79  0f28c1               movaps   xmm0, xmm1
0000000142ccdd7c  0fc2c201             cmpltps  xmm0, xmm2
0000000142ccdd80  0f50c0               movmskps eax, xmm0
0000000142ccdd83  83f80f               cmp      eax, 0xf
0000000142ccdd86  0f84bbfbffff         je       0x142ccd947
0000000142ccdd8c  0fc2e901             cmpltps  xmm5, xmm1
0000000142ccdd90  0f50c5               movmskps eax, xmm5
0000000142ccdd93  83f80f               cmp      eax, 0xf
0000000142ccdd96  750e                 jne      0x142ccdda6
0000000142ccdd98  0f104110             movups   xmm0, xmmword ptr [rcx + 0x10]
0000000142ccdd9c  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142ccdda1  e9a6fbffff           jmp      0x142ccd94c
0000000142ccdda6  410f28c1             movaps   xmm0, xmm9
0000000142ccddaa  0fc2c201             cmpltps  xmm0, xmm2
0000000142ccddae  0f50c0               movmskps eax, xmm0
0000000142ccddb1  83f80f               cmp      eax, 0xf
0000000142ccddb4  0f842b010000         je       0x142ccdee5
0000000142ccddba  410f28c0             movaps   xmm0, xmm8
0000000142ccddbe  410f594020           mulps    xmm0, xmmword ptr [r8 + 0x20]
0000000142ccddc3  410fc2c101           cmpltps  xmm0, xmm9
0000000142ccddc8  0f50c0               movmskps eax, xmm0
0000000142ccddcb  83f80f               cmp      eax, 0xf
0000000142ccddce  0f8411010000         je       0x142ccdee5
0000000142ccddd4  410f59cf             mulps    xmm1, xmm15
0000000142ccddd8  410f28d9             movaps   xmm3, xmm9
0000000142ccdddc  410f59da             mulps    xmm3, xmm10
0000000142ccdde0  0f58dc               addps    xmm3, xmm4
0000000142ccdde3  0f28e3               movaps   xmm4, xmm3
0000000142ccdde6  0f5ce1               subps    xmm4, xmm1
0000000142ccdde9  0f28d4               movaps   xmm2, xmm4
0000000142ccddec  0f59d4               mulps    xmm2, xmm4
0000000142ccddef  0f28ca               movaps   xmm1, xmm2
0000000142ccddf2  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142ccddf6  f30f58d1             addss    xmm2, xmm1
0000000142ccddfa  0f28c1               movaps   xmm0, xmm1
0000000142ccddfd  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccde01  f30f58d0             addss    xmm2, xmm0
0000000142ccde05  410f2fd6             comiss   xmm2, xmm14
0000000142ccde09  7611                 jbe      0x142ccde1c
0000000142ccde0b  f30f51d2             sqrtss   xmm2, xmm2
0000000142ccde0f  f30f5ef2             divss    xmm6, xmm2
0000000142ccde13  0fc6f600             shufps   xmm6, xmm6, 0
0000000142ccde17  0f59e6               mulps    xmm4, xmm6
0000000142ccde1a  eb0c                 jmp      0x142ccde28
0000000142ccde1c  660f6f257c392b00     movdqa   xmm4, xmmword ptr [rip + 0x2b397c]
0000000142ccde24  410f57e2             xorps    xmm4, xmm10
0000000142ccde28  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000142ccde2d  0f58df               addps    xmm3, xmm7
0000000142ccde30  0f28c4               movaps   xmm0, xmm4
0000000142ccde33  33ff                 xor      edi, edi
0000000142ccde35  410f594050           mulps    xmm0, xmmword ptr [r8 + 0x50]
0000000142ccde3a  450f5ec8             divps    xmm9, xmm8
0000000142ccde3e  0f5cd8               subps    xmm3, xmm0
0000000142ccde41  0f28cb               movaps   xmm1, xmm3
0000000142ccde44  0f28c3               movaps   xmm0, xmm3
0000000142ccde47  0f59c2               mulps    xmm0, xmm2
0000000142ccde4a  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142ccde4e  410f594910           mulps    xmm1, xmmword ptr [r9 + 0x10]
0000000142ccde53  0f5cc8               subps    xmm1, xmm0
0000000142ccde56  0f28c3               movaps   xmm0, xmm3
0000000142ccde59  0f59442420           mulps    xmm0, xmmword ptr [rsp + 0x20]
0000000142ccde5e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccde62  0f58c8               addps    xmm1, xmm0
0000000142ccde65  0f59d1               mulps    xmm2, xmm1
0000000142ccde68  0f28c1               movaps   xmm0, xmm1
0000000142ccde6b  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142ccde6f  0f28cc               movaps   xmm1, xmm4
0000000142ccde72  410f594110           mulps    xmm0, xmmword ptr [r9 + 0x10]
0000000142ccde77  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142ccde7b  0f5cc2               subps    xmm0, xmm2
0000000142ccde7e  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccde82  0f58c0               addps    xmm0, xmm0
0000000142ccde85  0f58c3               addps    xmm0, xmm3
0000000142ccde88  410f5801             addps    xmm0, xmmword ptr [r9]
0000000142ccde8c  0f1103               movups   xmmword ptr [rbx], xmm0
0000000142ccde8f  450f5d4820           minps    xmm9, xmmword ptr [r8 + 0x20]
0000000142ccde94  440f114b20           movups   xmmword ptr [rbx + 0x20], xmm9
0000000142ccde99  410f105110           movups   xmm2, xmmword ptr [r9 + 0x10]
0000000142ccde9e  0f59ca               mulps    xmm1, xmm2
0000000142ccdea1  0f28da               movaps   xmm3, xmm2
0000000142ccdea4  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142ccdea8  0f28c3               movaps   xmm0, xmm3
0000000142ccdeab  0f59c4               mulps    xmm0, xmm4
0000000142ccdeae  0f5cc8               subps    xmm1, xmm0
0000000142ccdeb1  0f28c2               movaps   xmm0, xmm2
0000000142ccdeb4  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142ccdeb8  0f59c4               mulps    xmm0, xmm4
0000000142ccdebb  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccdebf  0f58c1               addps    xmm0, xmm1
0000000142ccdec2  0f28c8               movaps   xmm1, xmm0
0000000142ccdec5  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142ccdec9  0f59ca               mulps    xmm1, xmm2
0000000142ccdecc  0f59c3               mulps    xmm0, xmm3
0000000142ccdecf  0f5cc8               subps    xmm1, xmm0
0000000142ccded2  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccded6  0f58c9               addps    xmm1, xmm1
0000000142ccded9  0f58cc               addps    xmm1, xmm4
0000000142ccdedc  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
0000000142ccdee0  e906faffff           jmp      0x142ccd8eb
0000000142ccdee5  32c0                 xor      al, al
0000000142ccdee7  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142ccdeeb  4833cc               xor      rcx, rsp
0000000142ccdeee  e84d5e9fff           call     0x1426c3d40
0000000142ccdef3  4c8d9c24d0010000     lea      r11, [rsp + 0x1d0]
0000000142ccdefb  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142ccdf00  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142ccdf05  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000142ccdf0a  450f284bc0           movaps   xmm9, xmmword ptr [r11 - 0x40]
0000000142ccdf0f  450f2853b0           movaps   xmm10, xmmword ptr [r11 - 0x50]
0000000142ccdf14  450f285ba0           movaps   xmm11, xmmword ptr [r11 - 0x60]
0000000142ccdf19  450f286390           movaps   xmm12, xmmword ptr [r11 - 0x70]
0000000142ccdf1e  450f286b80           movaps   xmm13, xmmword ptr [r11 - 0x80]
0000000142ccdf23  450f28b370ffffff     movaps   xmm14, xmmword ptr [r11 - 0x90]
0000000142ccdf2b  450f28bb60ffffff     movaps   xmm15, xmmword ptr [r11 - 0xa0]
0000000142ccdf33  498be3               mov      rsp, r11
0000000142ccdf36  5f                   pop      rdi
0000000142ccdf37  5b                   pop      rbx
0000000142ccdf38  5d                   pop      rbp
0000000142ccdf39  c3                   ret      
