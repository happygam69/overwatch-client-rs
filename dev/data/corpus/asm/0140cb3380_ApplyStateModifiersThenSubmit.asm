; 0x140cb3380..0x140cb398c linear .pdata disassembly
0000000140cb3380  488bc4               mov      rax, rsp
0000000140cb3383  48895818             mov      qword ptr [rax + 0x18], rbx
0000000140cb3387  48897820             mov      qword ptr [rax + 0x20], rdi
0000000140cb338b  55                   push     rbp
0000000140cb338c  4154                 push     r12
0000000140cb338e  4156                 push     r14
0000000140cb3390  488bec               mov      rbp, rsp
0000000140cb3393  4881ec80000000       sub      rsp, 0x80
0000000140cb339a  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb33a2  418bd9               mov      ebx, r9d
0000000140cb33a5  458bf0               mov      r14d, r8d
0000000140cb33a8  4c8be2               mov      r12, rdx
0000000140cb33ab  488bf9               mov      rdi, rcx
0000000140cb33ae  0f84bf050000         je       0x140cb3973
0000000140cb33b4  48897008             mov      qword ptr [rax + 8], rsi
0000000140cb33b8  4c897810             mov      qword ptr [rax + 0x10], r15
0000000140cb33bc  e81f980000           call     0x140cbcbe0
0000000140cb33c1  488bcf               mov      rcx, rdi
0000000140cb33c4  e807d00000           call     0x140cc03d0
0000000140cb33c9  488b7540             mov      rsi, qword ptr [rbp + 0x40]
0000000140cb33cd  448b7d48             mov      r15d, dword ptr [rbp + 0x48]
0000000140cb33d1  488975d8             mov      qword ptr [rbp - 0x28], rsi
0000000140cb33d5  44897de0             mov      dword ptr [rbp - 0x20], r15d
0000000140cb33d9  c745d003000000       mov      dword ptr [rbp - 0x30], 3
0000000140cb33e0  4585f6               test     r14d, r14d
0000000140cb33e3  0f8435040000         je       0x140cb381e
0000000140cb33e9  4183ee01             sub      r14d, 1
0000000140cb33ed  0f849f020000         je       0x140cb3692
0000000140cb33f3  4183ee01             sub      r14d, 1
0000000140cb33f7  0f8411020000         je       0x140cb360e
0000000140cb33fd  4183ee01             sub      r14d, 1
0000000140cb3401  0f8483010000         je       0x140cb358a
0000000140cb3407  4183fe01             cmp      r14d, 1
0000000140cb340b  0f8552050000         jne      0x140cb3963
0000000140cb3411  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cb3415  498bcc               mov      rcx, r12
0000000140cb3418  e8e3befeff           call     0x140c9f300
0000000140cb341d  0f284dc0             movaps   xmm1, xmmword ptr [rbp - 0x40]
0000000140cb3421  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000140cb3425  85db                 test     ebx, ebx
0000000140cb3427  0f84cc000000         je       0x140cb34f9
0000000140cb342d  412bde               sub      ebx, r14d
0000000140cb3430  0f84ba000000         je       0x140cb34f0
0000000140cb3436  412bde               sub      ebx, r14d
0000000140cb3439  0f84a4000000         je       0x140cb34e3
0000000140cb343f  412bde               sub      ebx, r14d
0000000140cb3442  7454                 je       0x140cb3498
0000000140cb3444  413bde               cmp      ebx, r14d
0000000140cb3447  0f85b7000000         jne      0x140cb3504
0000000140cb344d  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3451  0f59c9               mulps    xmm1, xmm1
0000000140cb3454  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cb3457  0f28dc               movaps   xmm3, xmm4
0000000140cb345a  0f28d1               movaps   xmm2, xmm1
0000000140cb345d  0f59dc               mulps    xmm3, xmm4
0000000140cb3460  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3464  0f28c1               movaps   xmm0, xmm1
0000000140cb3467  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb346b  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb346f  0f58d0               addps    xmm2, xmm0
0000000140cb3472  0f28c3               movaps   xmm0, xmm3
0000000140cb3475  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb3479  0f58d1               addps    xmm2, xmm1
0000000140cb347c  0f28cb               movaps   xmm1, xmm3
0000000140cb347f  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb3483  0f58c8               addps    xmm1, xmm0
0000000140cb3486  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb348a  0f58cb               addps    xmm1, xmm3
0000000140cb348d  0f2fd1               comiss   xmm2, xmm1
0000000140cb3490  7372                 jae      0x140cb3504
0000000140cb3492  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000140cb3496  eb6c                 jmp      0x140cb3504
0000000140cb3498  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb349c  0f59c9               mulps    xmm1, xmm1
0000000140cb349f  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cb34a2  0f28dc               movaps   xmm3, xmm4
0000000140cb34a5  0f28d1               movaps   xmm2, xmm1
0000000140cb34a8  0f59dc               mulps    xmm3, xmm4
0000000140cb34ab  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb34af  0f28c1               movaps   xmm0, xmm1
0000000140cb34b2  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb34b6  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb34ba  0f58d0               addps    xmm2, xmm0
0000000140cb34bd  0f28c3               movaps   xmm0, xmm3
0000000140cb34c0  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb34c4  0f58d1               addps    xmm2, xmm1
0000000140cb34c7  0f28cb               movaps   xmm1, xmm3
0000000140cb34ca  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb34ce  0f58c8               addps    xmm1, xmm0
0000000140cb34d1  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb34d5  0f58cb               addps    xmm1, xmm3
0000000140cb34d8  0f2fd1               comiss   xmm2, xmm1
0000000140cb34db  7627                 jbe      0x140cb3504
0000000140cb34dd  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000140cb34e1  eb21                 jmp      0x140cb3504
0000000140cb34e3  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb34e7  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cb34ea  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000140cb34ee  eb14                 jmp      0x140cb3504
0000000140cb34f0  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb34f4  0f5908               mulps    xmm1, xmmword ptr [rax]
0000000140cb34f7  eb07                 jmp      0x140cb3500
0000000140cb34f9  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb34fd  0f5808               addps    xmm1, xmmword ptr [rax]
0000000140cb3500  0f294db0             movaps   xmmword ptr [rbp - 0x50], xmm1
0000000140cb3504  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cb3509  488d45b0             lea      rax, [rbp - 0x50]
0000000140cb350d  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cb3513  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb3517  41b902000000         mov      r9d, 2
0000000140cb351d  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb3522  4533c0               xor      r8d, r8d
0000000140cb3525  488bcf               mov      rcx, rdi
0000000140cb3528  e883180000           call     0x140cb4db0
0000000140cb352d  41ffc7               inc      r15d
0000000140cb3530  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb3538  0f8425040000         je       0x140cb3963
0000000140cb353e  8b8768090000         mov      eax, dword ptr [rdi + 0x968]
0000000140cb3544  83e801               sub      eax, 1
0000000140cb3547  0f88c1020000         js       0x140cb380e
0000000140cb354d  4863c8               movsxd   rcx, eax
0000000140cb3550  488bc1               mov      rax, rcx
0000000140cb3553  48c1e006             shl      rax, 6
0000000140cb3557  48038760090000       add      rax, qword ptr [rdi + 0x960]
0000000140cb355e  6690                 nop      
0000000140cb3560  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb3564  750a                 jne      0x140cb3570
0000000140cb3566  48397010             cmp      qword ptr [rax + 0x10], rsi
0000000140cb356a  0f849a020000         je       0x140cb380a
0000000140cb3570  4883e840             sub      rax, 0x40
0000000140cb3574  4883e901             sub      rcx, 1
0000000140cb3578  79e6                 jns      0x140cb3560
0000000140cb357a  488b07               mov      rax, qword ptr [rdi]
0000000140cb357d  b201                 mov      dl, 1
0000000140cb357f  488bcf               mov      rcx, rdi
0000000140cb3582  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3585  e9d9030000           jmp      0x140cb3963
0000000140cb358a  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cb358f  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb3593  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3597  448bcb               mov      r9d, ebx
0000000140cb359a  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cb35a0  41b804000000         mov      r8d, 4
0000000140cb35a6  488bcf               mov      rcx, rdi
0000000140cb35a9  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb35ae  e8fd170000           call     0x140cb4db0
0000000140cb35b3  41ffc7               inc      r15d
0000000140cb35b6  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb35be  0f849f030000         je       0x140cb3963
0000000140cb35c4  8b8768090000         mov      eax, dword ptr [rdi + 0x968]
0000000140cb35ca  83e801               sub      eax, 1
0000000140cb35cd  0f883b020000         js       0x140cb380e
0000000140cb35d3  4863c8               movsxd   rcx, eax
0000000140cb35d6  488bc1               mov      rax, rcx
0000000140cb35d9  48c1e006             shl      rax, 6
0000000140cb35dd  48038760090000       add      rax, qword ptr [rdi + 0x960]
0000000140cb35e4  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb35e8  750a                 jne      0x140cb35f4
0000000140cb35ea  48397010             cmp      qword ptr [rax + 0x10], rsi
0000000140cb35ee  0f8416020000         je       0x140cb380a
0000000140cb35f4  4883e840             sub      rax, 0x40
0000000140cb35f8  4883e901             sub      rcx, 1
0000000140cb35fc  79e6                 jns      0x140cb35e4
0000000140cb35fe  488b07               mov      rax, qword ptr [rdi]
0000000140cb3601  b201                 mov      dl, 1
0000000140cb3603  488bcf               mov      rcx, rdi
0000000140cb3606  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3609  e955030000           jmp      0x140cb3963
0000000140cb360e  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cb3613  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb3617  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb361b  448bcb               mov      r9d, ebx
0000000140cb361e  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cb3624  41b803000000         mov      r8d, 3
0000000140cb362a  488bcf               mov      rcx, rdi
0000000140cb362d  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb3632  e879170000           call     0x140cb4db0
0000000140cb3637  41ffc7               inc      r15d
0000000140cb363a  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb3642  0f841b030000         je       0x140cb3963
0000000140cb3648  8b8768090000         mov      eax, dword ptr [rdi + 0x968]
0000000140cb364e  83e801               sub      eax, 1
0000000140cb3651  0f88b7010000         js       0x140cb380e
0000000140cb3657  4863c8               movsxd   rcx, eax
0000000140cb365a  488bc1               mov      rax, rcx
0000000140cb365d  48c1e006             shl      rax, 6
0000000140cb3661  48038760090000       add      rax, qword ptr [rdi + 0x960]
0000000140cb3668  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb366c  750a                 jne      0x140cb3678
0000000140cb366e  48397010             cmp      qword ptr [rax + 0x10], rsi
0000000140cb3672  0f8492010000         je       0x140cb380a
0000000140cb3678  4883e840             sub      rax, 0x40
0000000140cb367c  4883e901             sub      rcx, 1
0000000140cb3680  79e6                 jns      0x140cb3668
0000000140cb3682  488b07               mov      rax, qword ptr [rdi]
0000000140cb3685  b201                 mov      dl, 1
0000000140cb3687  488bcf               mov      rcx, rdi
0000000140cb368a  ff5068               call     qword ptr [rax + 0x68]
0000000140cb368d  e9d1020000           jmp      0x140cb3963
0000000140cb3692  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cb3696  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
0000000140cb369b  498bcc               mov      rcx, r12
0000000140cb369e  e85dbcfeff           call     0x140c9f300
0000000140cb36a3  0f2865c0             movaps   xmm4, xmmword ptr [rbp - 0x40]
0000000140cb36a7  0f28ec               movaps   xmm5, xmm4
0000000140cb36aa  85db                 test     ebx, ebx
0000000140cb36ac  0f84cc000000         je       0x140cb377e
0000000140cb36b2  83eb01               sub      ebx, 1
0000000140cb36b5  0f84ba000000         je       0x140cb3775
0000000140cb36bb  83eb01               sub      ebx, 1
0000000140cb36be  0f84a8000000         je       0x140cb376c
0000000140cb36c4  83eb01               sub      ebx, 1
0000000140cb36c7  7456                 je       0x140cb371f
0000000140cb36c9  83fb01               cmp      ebx, 1
0000000140cb36cc  0f85b3000000         jne      0x140cb3785
0000000140cb36d2  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb36d6  0f28cc               movaps   xmm1, xmm4
0000000140cb36d9  0f59cc               mulps    xmm1, xmm4
0000000140cb36dc  0f1030               movups   xmm6, xmmword ptr [rax]
0000000140cb36df  0f28de               movaps   xmm3, xmm6
0000000140cb36e2  0f28d1               movaps   xmm2, xmm1
0000000140cb36e5  0f59de               mulps    xmm3, xmm6
0000000140cb36e8  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb36ec  0f28c1               movaps   xmm0, xmm1
0000000140cb36ef  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb36f3  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb36f7  0f58d0               addps    xmm2, xmm0
0000000140cb36fa  0f28c3               movaps   xmm0, xmm3
0000000140cb36fd  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb3701  0f58d1               addps    xmm2, xmm1
0000000140cb3704  0f28cb               movaps   xmm1, xmm3
0000000140cb3707  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb370b  0f58c8               addps    xmm1, xmm0
0000000140cb370e  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb3712  0f58cb               addps    xmm1, xmm3
0000000140cb3715  0f2fd1               comiss   xmm2, xmm1
0000000140cb3718  736b                 jae      0x140cb3785
0000000140cb371a  0f28e6               movaps   xmm4, xmm6
0000000140cb371d  eb66                 jmp      0x140cb3785
0000000140cb371f  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3723  0f28cd               movaps   xmm1, xmm5
0000000140cb3726  0f59cd               mulps    xmm1, xmm5
0000000140cb3729  0f1030               movups   xmm6, xmmword ptr [rax]
0000000140cb372c  0f28de               movaps   xmm3, xmm6
0000000140cb372f  0f28d1               movaps   xmm2, xmm1
0000000140cb3732  0f59de               mulps    xmm3, xmm6
0000000140cb3735  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb3739  0f28c1               movaps   xmm0, xmm1
0000000140cb373c  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3740  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3744  0f58d0               addps    xmm2, xmm0
0000000140cb3747  0f28c3               movaps   xmm0, xmm3
0000000140cb374a  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb374e  0f58d1               addps    xmm2, xmm1
0000000140cb3751  0f28cb               movaps   xmm1, xmm3
0000000140cb3754  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb3758  0f58c8               addps    xmm1, xmm0
0000000140cb375b  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb375f  0f58cb               addps    xmm1, xmm3
0000000140cb3762  0f2fd1               comiss   xmm2, xmm1
0000000140cb3765  761e                 jbe      0x140cb3785
0000000140cb3767  0f28e6               movaps   xmm4, xmm6
0000000140cb376a  eb19                 jmp      0x140cb3785
0000000140cb376c  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3770  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cb3773  eb10                 jmp      0x140cb3785
0000000140cb3775  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3779  0f5920               mulps    xmm4, xmmword ptr [rax]
0000000140cb377c  eb07                 jmp      0x140cb3785
0000000140cb377e  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3782  0f5820               addps    xmm4, xmmword ptr [rax]
0000000140cb3785  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cb378a  0f5ce5               subps    xmm4, xmm5
0000000140cb378d  488d45b0             lea      rax, [rbp - 0x50]
0000000140cb3791  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000140cb3797  4533c9               xor      r9d, r9d
0000000140cb379a  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb379f  4533c0               xor      r8d, r8d
0000000140cb37a2  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb37a6  488bcf               mov      rcx, rdi
0000000140cb37a9  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000140cb37ad  e8fe150000           call     0x140cb4db0
0000000140cb37b2  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140cb37b7  41ffc7               inc      r15d
0000000140cb37ba  4883bfd81a000000     cmp      qword ptr [rdi + 0x1ad8], 0
0000000140cb37c2  0f849b010000         je       0x140cb3963
0000000140cb37c8  8b8768090000         mov      eax, dword ptr [rdi + 0x968]
0000000140cb37ce  83e801               sub      eax, 1
0000000140cb37d1  783b                 js       0x140cb380e
0000000140cb37d3  4863c8               movsxd   rcx, eax
0000000140cb37d6  488bc1               mov      rax, rcx
0000000140cb37d9  48c1e006             shl      rax, 6
0000000140cb37dd  48038760090000       add      rax, qword ptr [rdi + 0x960]
0000000140cb37e4  83780803             cmp      dword ptr [rax + 8], 3
0000000140cb37e8  7506                 jne      0x140cb37f0
0000000140cb37ea  48397010             cmp      qword ptr [rax + 0x10], rsi
0000000140cb37ee  741a                 je       0x140cb380a
0000000140cb37f0  4883e840             sub      rax, 0x40
0000000140cb37f4  4883e901             sub      rcx, 1
0000000140cb37f8  79ea                 jns      0x140cb37e4
0000000140cb37fa  488b07               mov      rax, qword ptr [rdi]
0000000140cb37fd  b201                 mov      dl, 1
0000000140cb37ff  488bcf               mov      rcx, rdi
0000000140cb3802  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3805  e959010000           jmp      0x140cb3963
0000000140cb380a  44897820             mov      dword ptr [rax + 0x20], r15d
0000000140cb380e  488b07               mov      rax, qword ptr [rdi]
0000000140cb3811  b201                 mov      dl, 1
0000000140cb3813  488bcf               mov      rcx, rdi
0000000140cb3816  ff5068               call     qword ptr [rax + 0x68]
0000000140cb3819  e945010000           jmp      0x140cb3963
0000000140cb381e  410f10442470         movups   xmm0, xmmword ptr [r12 + 0x70]
0000000140cb3824  4c8d45c0             lea      r8, [rbp - 0x40]
0000000140cb3828  488d55b0             lea      rdx, [rbp - 0x50]
0000000140cb382c  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000140cb3830  488bcf               mov      rcx, rdi
0000000140cb3833  e8c83effff           call     0x140ca7700
0000000140cb3838  85db                 test     ebx, ebx
0000000140cb383a  0f84d8000000         je       0x140cb3918
0000000140cb3840  83eb01               sub      ebx, 1
0000000140cb3843  0f84c2000000         je       0x140cb390b
0000000140cb3849  83eb01               sub      ebx, 1
0000000140cb384c  0f84b0000000         je       0x140cb3902
0000000140cb3852  83eb01               sub      ebx, 1
0000000140cb3855  745c                 je       0x140cb38b3
0000000140cb3857  83fb01               cmp      ebx, 1
0000000140cb385a  0f85c7000000         jne      0x140cb3927
0000000140cb3860  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000140cb3864  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3868  0f59c9               mulps    xmm1, xmm1
0000000140cb386b  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cb386e  0f28dc               movaps   xmm3, xmm4
0000000140cb3871  0f28d1               movaps   xmm2, xmm1
0000000140cb3874  0f59dc               mulps    xmm3, xmm4
0000000140cb3877  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb387b  0f28c1               movaps   xmm0, xmm1
0000000140cb387e  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb3882  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb3886  0f58d0               addps    xmm2, xmm0
0000000140cb3889  0f28c3               movaps   xmm0, xmm3
0000000140cb388c  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb3890  0f58d1               addps    xmm2, xmm1
0000000140cb3893  0f28cb               movaps   xmm1, xmm3
0000000140cb3896  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb389a  0f58c8               addps    xmm1, xmm0
0000000140cb389d  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb38a1  0f58cb               addps    xmm1, xmm3
0000000140cb38a4  0f2fd1               comiss   xmm2, xmm1
0000000140cb38a7  0f837a000000         jae      0x140cb3927
0000000140cb38ad  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000140cb38b1  eb74                 jmp      0x140cb3927
0000000140cb38b3  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000140cb38b7  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb38bb  0f59c9               mulps    xmm1, xmm1
0000000140cb38be  0f1020               movups   xmm4, xmmword ptr [rax]
0000000140cb38c1  0f28dc               movaps   xmm3, xmm4
0000000140cb38c4  0f28d1               movaps   xmm2, xmm1
0000000140cb38c7  0f59dc               mulps    xmm3, xmm4
0000000140cb38ca  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb38ce  0f28c1               movaps   xmm0, xmm1
0000000140cb38d1  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb38d5  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb38d9  0f58d0               addps    xmm2, xmm0
0000000140cb38dc  0f28c3               movaps   xmm0, xmm3
0000000140cb38df  0fc6c300             shufps   xmm0, xmm3, 0
0000000140cb38e3  0f58d1               addps    xmm2, xmm1
0000000140cb38e6  0f28cb               movaps   xmm1, xmm3
0000000140cb38e9  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000140cb38ed  0f58c8               addps    xmm1, xmm0
0000000140cb38f0  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000140cb38f4  0f58cb               addps    xmm1, xmm3
0000000140cb38f7  0f2fd1               comiss   xmm2, xmm1
0000000140cb38fa  762b                 jbe      0x140cb3927
0000000140cb38fc  0f2965b0             movaps   xmmword ptr [rbp - 0x50], xmm4
0000000140cb3900  eb25                 jmp      0x140cb3927
0000000140cb3902  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb3906  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cb3909  eb18                 jmp      0x140cb3923
0000000140cb390b  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb390f  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000140cb3913  0f5900               mulps    xmm0, xmmword ptr [rax]
0000000140cb3916  eb0b                 jmp      0x140cb3923
0000000140cb3918  488b4550             mov      rax, qword ptr [rbp + 0x50]
0000000140cb391c  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000140cb3920  0f5800               addps    xmm0, xmmword ptr [rax]
0000000140cb3923  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000140cb3927  ba06000000           mov      edx, 6
0000000140cb392c  488bcf               mov      rcx, rdi
0000000140cb392f  e88c332300           call     0x140ee6cc0
0000000140cb3934  0f2845b0             movaps   xmm0, xmmword ptr [rbp - 0x50]
0000000140cb3938  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb393c  f30f105d58           movss    xmm3, dword ptr [rbp + 0x58]
0000000140cb3941  4c8bc0               mov      r8, rax
0000000140cb3944  488bcf               mov      rcx, rdi
0000000140cb3947  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
0000000140cb394b  e830100000           call     0x140cb4980
0000000140cb3950  418d4701             lea      eax, [r15 + 1]
0000000140cb3954  488bcf               mov      rcx, rdi
0000000140cb3957  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb395b  8945e0               mov      dword ptr [rbp - 0x20], eax
0000000140cb395e  e83d2e0000           call     0x140cb67a0
0000000140cb3963  488bb424a0000000     mov      rsi, qword ptr [rsp + 0xa0]
0000000140cb396b  4c8bbc24a8000000     mov      r15, qword ptr [rsp + 0xa8]
0000000140cb3973  4c8d9c2480000000     lea      r11, [rsp + 0x80]
0000000140cb397b  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000140cb397f  498b7b38             mov      rdi, qword ptr [r11 + 0x38]
0000000140cb3983  498be3               mov      rsp, r11
0000000140cb3986  415e                 pop      r14
0000000140cb3988  415c                 pop      r12
0000000140cb398a  5d                   pop      rbp
0000000140cb398b  c3                   ret      
