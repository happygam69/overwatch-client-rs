; 0x142cdb4a0..0x142cdb5b1 linear .pdata disassembly
0000000142cdb4a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cdb4a5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cdb4aa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cdb4af  57                   push     rdi
0000000142cdb4b0  4883ec20             sub      rsp, 0x20
0000000142cdb4b4  488bda               mov      rbx, rdx
0000000142cdb4b7  488bf9               mov      rdi, rcx
0000000142cdb4ba  488bd1               mov      rdx, rcx
0000000142cdb4bd  498be9               mov      rbp, r9
0000000142cdb4c0  488bcb               mov      rcx, rbx
0000000142cdb4c3  498bf0               mov      rsi, r8
0000000142cdb4c6  ffd5                 call     rbp
0000000142cdb4c8  84c0                 test     al, al
0000000142cdb4ca  743c                 je       0x142cdb508
0000000142cdb4cc  0f2807               movaps   xmm0, xmmword ptr [rdi]
0000000142cdb4cf  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb4d2  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb4d6  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb4da  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb4de  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb4e1  0f284f10             movaps   xmm1, xmmword ptr [rdi + 0x10]
0000000142cdb4e5  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb4e9  0f284720             movaps   xmm0, xmmword ptr [rdi + 0x20]
0000000142cdb4ed  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb4f1  0f284f30             movaps   xmm1, xmmword ptr [rdi + 0x30]
0000000142cdb4f5  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb4f9  0f2917               movaps   xmmword ptr [rdi], xmm2
0000000142cdb4fc  0f295f10             movaps   xmmword ptr [rdi + 0x10], xmm3
0000000142cdb500  0f296720             movaps   xmmword ptr [rdi + 0x20], xmm4
0000000142cdb504  0f296f30             movaps   xmmword ptr [rdi + 0x30], xmm5
0000000142cdb508  488bd3               mov      rdx, rbx
0000000142cdb50b  488bce               mov      rcx, rsi
0000000142cdb50e  ffd5                 call     rbp
0000000142cdb510  84c0                 test     al, al
0000000142cdb512  0f8484000000         je       0x142cdb59c
0000000142cdb518  0f2803               movaps   xmm0, xmmword ptr [rbx]
0000000142cdb51b  488bd7               mov      rdx, rdi
0000000142cdb51e  0f2816               movaps   xmm2, xmmword ptr [rsi]
0000000142cdb521  488bcb               mov      rcx, rbx
0000000142cdb524  0f285e10             movaps   xmm3, xmmword ptr [rsi + 0x10]
0000000142cdb528  0f286620             movaps   xmm4, xmmword ptr [rsi + 0x20]
0000000142cdb52c  0f286e30             movaps   xmm5, xmmword ptr [rsi + 0x30]
0000000142cdb530  0f2906               movaps   xmmword ptr [rsi], xmm0
0000000142cdb533  0f284b10             movaps   xmm1, xmmword ptr [rbx + 0x10]
0000000142cdb537  0f294e10             movaps   xmmword ptr [rsi + 0x10], xmm1
0000000142cdb53b  0f284320             movaps   xmm0, xmmword ptr [rbx + 0x20]
0000000142cdb53f  0f294620             movaps   xmmword ptr [rsi + 0x20], xmm0
0000000142cdb543  0f284b30             movaps   xmm1, xmmword ptr [rbx + 0x30]
0000000142cdb547  0f294e30             movaps   xmmword ptr [rsi + 0x30], xmm1
0000000142cdb54b  0f2913               movaps   xmmword ptr [rbx], xmm2
0000000142cdb54e  0f295b10             movaps   xmmword ptr [rbx + 0x10], xmm3
0000000142cdb552  0f296320             movaps   xmmword ptr [rbx + 0x20], xmm4
0000000142cdb556  0f296b30             movaps   xmmword ptr [rbx + 0x30], xmm5
0000000142cdb55a  ffd5                 call     rbp
0000000142cdb55c  84c0                 test     al, al
0000000142cdb55e  743c                 je       0x142cdb59c
0000000142cdb560  0f2807               movaps   xmm0, xmmword ptr [rdi]
0000000142cdb563  0f2813               movaps   xmm2, xmmword ptr [rbx]
0000000142cdb566  0f285b10             movaps   xmm3, xmmword ptr [rbx + 0x10]
0000000142cdb56a  0f286320             movaps   xmm4, xmmword ptr [rbx + 0x20]
0000000142cdb56e  0f286b30             movaps   xmm5, xmmword ptr [rbx + 0x30]
0000000142cdb572  0f2903               movaps   xmmword ptr [rbx], xmm0
0000000142cdb575  0f284f10             movaps   xmm1, xmmword ptr [rdi + 0x10]
0000000142cdb579  0f294b10             movaps   xmmword ptr [rbx + 0x10], xmm1
0000000142cdb57d  0f284720             movaps   xmm0, xmmword ptr [rdi + 0x20]
0000000142cdb581  0f294320             movaps   xmmword ptr [rbx + 0x20], xmm0
0000000142cdb585  0f284f30             movaps   xmm1, xmmword ptr [rdi + 0x30]
0000000142cdb589  0f294b30             movaps   xmmword ptr [rbx + 0x30], xmm1
0000000142cdb58d  0f2917               movaps   xmmword ptr [rdi], xmm2
0000000142cdb590  0f295f10             movaps   xmmword ptr [rdi + 0x10], xmm3
0000000142cdb594  0f296720             movaps   xmmword ptr [rdi + 0x20], xmm4
0000000142cdb598  0f296f30             movaps   xmmword ptr [rdi + 0x30], xmm5
0000000142cdb59c  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cdb5a1  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cdb5a6  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cdb5ab  4883c420             add      rsp, 0x20
0000000142cdb5af  5f                   pop      rdi
0000000142cdb5b0  c3                   ret      
