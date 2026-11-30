; 0x140cabef0..0x140cac170 linear .pdata disassembly
0000000140cabef0  4055                 push     rbp
0000000140cabef2  53                   push     rbx
0000000140cabef3  56                   push     rsi
0000000140cabef4  57                   push     rdi
0000000140cabef5  4157                 push     r15
0000000140cabef7  488dac24b0f7ffff     lea      rbp, [rsp - 0x850]
0000000140cabeff  4881ec50090000       sub      rsp, 0x950
0000000140cabf06  0f29b42440090000     movaps   xmmword ptr [rsp + 0x940], xmm6
0000000140cabf0e  488b052ba0e102       mov      rax, qword ptr [rip + 0x2e1a02b]
0000000140cabf15  4833c4               xor      rax, rsp
0000000140cabf18  48898530080000       mov      qword ptr [rbp + 0x830], rax
0000000140cabf1f  4533ff               xor      r15d, r15d
0000000140cabf22  f20f114c2428         movsd    qword ptr [rsp + 0x28], xmm1
0000000140cabf28  410fb6d9             movzx    ebx, r9b
0000000140cabf2c  4c897c2448           mov      qword ptr [rsp + 0x48], r15
0000000140cabf31  498bf8               mov      rdi, r8
0000000140cabf34  4c897c2438           mov      qword ptr [rsp + 0x38], r15
0000000140cabf39  488d442440           lea      rax, [rsp + 0x40]
0000000140cabf3e  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000140cabf43  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140cabf48  4c897c2440           mov      qword ptr [rsp + 0x40], r15
0000000140cabf4d  4c8d442438           lea      r8, [rsp + 0x38]
0000000140cabf52  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cabf57  488d542448           lea      rdx, [rsp + 0x48]
0000000140cabf5c  0f28f1               movaps   xmm6, xmm1
0000000140cabf5f  488bf1               mov      rsi, rcx
0000000140cabf62  e849fcffff           call     0x140cabbb0
0000000140cabf67  4c8b442448           mov      r8, qword ptr [rsp + 0x48]
0000000140cabf6c  4d85c0               test     r8, r8
0000000140cabf6f  750e                 jne      0x140cabf7f
0000000140cabf71  4c397c2438           cmp      qword ptr [rsp + 0x38], r15
0000000140cabf76  7540                 jne      0x140cabfb8
0000000140cabf78  32c0                 xor      al, al
0000000140cabf7a  e9cc010000           jmp      0x140cac14b
0000000140cabf7f  488b4c2438           mov      rcx, qword ptr [rsp + 0x38]
0000000140cabf84  4c3bc1               cmp      r8, rcx
0000000140cabf87  7507                 jne      0x140cabf90
0000000140cabf89  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000140cabf8e  eb2d                 jmp      0x140cabfbd
0000000140cabf90  4d85c0               test     r8, r8
0000000140cabf93  741e                 je       0x140cabfb3
0000000140cabf95  4885c9               test     rcx, rcx
0000000140cabf98  7547                 jne      0x140cabfe1
0000000140cabf9a  8b8764040000         mov      eax, dword ptr [rdi + 0x464]
0000000140cabfa0  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000140cabfa5  85c0                 test     eax, eax
0000000140cabfa7  7414                 je       0x140cabfbd
0000000140cabfa9  3b8264040000         cmp      eax, dword ptr [rdx + 0x464]
0000000140cabfaf  7414                 je       0x140cabfc5
0000000140cabfb1  eb0a                 jmp      0x140cabfbd
0000000140cabfb3  4885c9               test     rcx, rcx
0000000140cabfb6  7429                 je       0x140cabfe1
0000000140cabfb8  488b542440           mov      rdx, qword ptr [rsp + 0x40]
0000000140cabfbd  488bcf               mov      rcx, rdi
0000000140cabfc0  e8ab6e9aff           call     0x140652e70
0000000140cabfc5  84db                 test     bl, bl
0000000140cabfc7  0f847c010000         je       0x140cac149
0000000140cabfcd  488d96602c0100       lea      rdx, [rsi + 0x12c60]
0000000140cabfd4  488bcf               mov      rcx, rdi
0000000140cabfd7  e8e43fffff           call     0x140c9ffc0
0000000140cabfdc  e968010000           jmp      0x140cac149
0000000140cabfe1  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000140cabfe6  4c89b42498090000     mov      qword ptr [rsp + 0x998], r14
0000000140cabfee  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000140cabff3  418b460c             mov      eax, dword ptr [r14 + 0xc]
0000000140cabff7  39420c               cmp      dword ptr [rdx + 0xc], eax
0000000140cabffa  750c                 jne      0x140cac008
0000000140cabffc  418b06               mov      eax, dword ptr [r14]
0000000140cabfff  3302                 xor      eax, dword ptr [rdx]
0000000140cac001  a900000006           test     eax, 0x6000000
0000000140cac006  7424                 je       0x140cac02c
0000000140cac008  488bcf               mov      rcx, rdi
0000000140cac00b  e8606e9aff           call     0x140652e70
0000000140cac010  84db                 test     bl, bl
0000000140cac012  0f8429010000         je       0x140cac141
0000000140cac018  488d96602c0100       lea      rdx, [rsi + 0x12c60]
0000000140cac01f  488bcf               mov      rcx, rdi
0000000140cac022  e8993fffff           call     0x140c9ffc0
0000000140cac027  e915010000           jmp      0x140cac141
0000000140cac02c  f20f1009             movsd    xmm1, qword ptr [rcx]
0000000140cac030  f2410f1010           movsd    xmm2, qword ptr [r8]
0000000140cac035  f20f5cca             subsd    xmm1, xmm2
0000000140cac039  0f28c1               movaps   xmm0, xmm1
0000000140cac03c  0f54058da02d02       andps    xmm0, xmmword ptr [rip + 0x22da08d]
0000000140cac043  660f2f05bd9d3902     comisd   xmm0, xmmword ptr [rip + 0x2399dbd]
0000000140cac04b  770a                 ja       0x140cac057
0000000140cac04d  f30f10358fea2c02     movss    xmm6, dword ptr [rip + 0x22cea8f]
0000000140cac055  eb0c                 jmp      0x140cac063
0000000140cac057  f20f5cf2             subsd    xmm6, xmm2
0000000140cac05b  f20f5ef1             divsd    xmm6, xmm1
0000000140cac05f  f20f5af6             cvtsd2ss xmm6, xmm6
0000000140cac063  84db                 test     bl, bl
0000000140cac065  0f84c8000000         je       0x140cac133
0000000140cac06b  488d8dc0030000       lea      rcx, [rbp + 0x3c0]
0000000140cac072  e839cc9dff           call     0x140688cb0
0000000140cac077  488d96602c0100       lea      rdx, [rsi + 0x12c60]
0000000140cac07e  488d8dc0030000       lea      rcx, [rbp + 0x3c0]
0000000140cac085  e8363fffff           call     0x140c9ffc0
0000000140cac08a  498bd6               mov      rdx, r14
0000000140cac08d  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cac092  e819cc9dff           call     0x140688cb0
0000000140cac097  488d96602c0100       lea      rdx, [rsi + 0x12c60]
0000000140cac09e  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cac0a3  e8183fffff           call     0x140c9ffc0
0000000140cac0a8  0f28de               movaps   xmm3, xmm6
0000000140cac0ab  4c8d442450           lea      r8, [rsp + 0x50]
0000000140cac0b0  488d95c0030000       lea      rdx, [rbp + 0x3c0]
0000000140cac0b7  488bcf               mov      rcx, rdi
0000000140cac0ba  e80143ffff           call     0x140ca03c0
0000000140cac0bf  488d8d00010000       lea      rcx, [rbp + 0x100]
0000000140cac0c6  e8154e97ff           call     0x140620ee0
0000000140cac0cb  488b95b8000000       mov      rdx, qword ptr [rbp + 0xb8]
0000000140cac0d2  4885d2               test     rdx, rdx
0000000140cac0d5  7426                 je       0x140cac0fd
0000000140cac0d7  4439bdc4000000       cmp      dword ptr [rbp + 0xc4], r15d
0000000140cac0de  7c1d                 jl       0x140cac0fd
0000000140cac0e0  488d0d315cd502       lea      rcx, [rip + 0x2d55c31]
0000000140cac0e7  e8a4c08cff           call     0x140578190
0000000140cac0ec  81a5c400000000000080 and      dword ptr [rbp + 0xc4], 0x80000000
0000000140cac0f6  4c89bdb8000000       mov      qword ptr [rbp + 0xb8], r15
0000000140cac0fd  488d8d70050000       lea      rcx, [rbp + 0x570]
0000000140cac104  4489bdc0000000       mov      dword ptr [rbp + 0xc0], r15d
0000000140cac10b  e8d04d97ff           call     0x140620ee0
0000000140cac110  488b9528050000       mov      rdx, qword ptr [rbp + 0x528]
0000000140cac117  4885d2               test     rdx, rdx
0000000140cac11a  7425                 je       0x140cac141
0000000140cac11c  4439bd34050000       cmp      dword ptr [rbp + 0x534], r15d
0000000140cac123  7c1c                 jl       0x140cac141
0000000140cac125  488d0dec5bd502       lea      rcx, [rip + 0x2d55bec]
0000000140cac12c  e85fc08cff           call     0x140578190
0000000140cac131  eb0e                 jmp      0x140cac141
0000000140cac133  0f28de               movaps   xmm3, xmm6
0000000140cac136  4d8bc6               mov      r8, r14
0000000140cac139  488bcf               mov      rcx, rdi
0000000140cac13c  e87f42ffff           call     0x140ca03c0
0000000140cac141  4c8bb42498090000     mov      r14, qword ptr [rsp + 0x998]
0000000140cac149  b001                 mov      al, 1
0000000140cac14b  488b8d30080000       mov      rcx, qword ptr [rbp + 0x830]
0000000140cac152  4833cc               xor      rcx, rsp
0000000140cac155  e8e67ba101           call     0x1426c3d40
0000000140cac15a  0f28b42440090000     movaps   xmm6, xmmword ptr [rsp + 0x940]
0000000140cac162  4881c450090000       add      rsp, 0x950
0000000140cac169  415f                 pop      r15
0000000140cac16b  5f                   pop      rdi
0000000140cac16c  5e                   pop      rsi
0000000140cac16d  5b                   pop      rbx
0000000140cac16e  5d                   pop      rbp
0000000140cac16f  c3                   ret      
