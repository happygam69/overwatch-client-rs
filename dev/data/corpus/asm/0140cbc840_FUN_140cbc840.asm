; 0x140cbc840..0x140cbc9c5 linear .pdata disassembly
0000000140cbc840  488bc4               mov      rax, rsp
0000000140cbc843  48895808             mov      qword ptr [rax + 8], rbx
0000000140cbc847  57                   push     rdi
0000000140cbc848  4881ec90000000       sub      rsp, 0x90
0000000140cbc84f  488bd9               mov      rbx, rcx
0000000140cbc852  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000140cbc856  4881c1d0100000       add      rcx, 0x10d0
0000000140cbc85d  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000140cbc861  488d5088             lea      rdx, [rax - 0x78]
0000000140cbc865  e8f619feff           call     0x140c9e260
0000000140cbc86a  0fbf83d4000000       movsx    eax, word ptr [rbx + 0xd4]
0000000140cbc871  f30f108b74060000     movss    xmm1, dword ptr [rbx + 0x674]
0000000140cbc879  f30f109370060000     movss    xmm2, dword ptr [rbx + 0x670]
0000000140cbc881  0f28d9               movaps   xmm3, xmm1
0000000140cbc884  f30f1035a8822c02     movss    xmm6, dword ptr [rip + 0x22c82a8]
0000000140cbc88c  f30f58da             addss    xmm3, xmm2
0000000140cbc890  660f6ee0             movd     xmm4, eax
0000000140cbc894  0fbf83d6000000       movsx    eax, word ptr [rbx + 0xd6]
0000000140cbc89b  0f5be4               cvtdq2ps xmm4, xmm4
0000000140cbc89e  f30f591d52472c02     mulss    xmm3, dword ptr [rip + 0x22c4752]
0000000140cbc8a6  f30f59255e882c02     mulss    xmm4, dword ptr [rip + 0x22c885e]
0000000140cbc8ae  0f28c3               movaps   xmm0, xmm3
0000000140cbc8b1  660f6ee8             movd     xmm5, eax
0000000140cbc8b5  f30f58c6             addss    xmm0, xmm6
0000000140cbc8b9  0f5bed               cvtdq2ps xmm5, xmm5
0000000140cbc8bc  0f2fc4               comiss   xmm0, xmm4
0000000140cbc8bf  f30f592d45882c02     mulss    xmm5, dword ptr [rip + 0x22c8845]
0000000140cbc8c7  7312                 jae      0x140cbc8db
0000000140cbc8c9  f30f581547c32c02     addss    xmm2, dword ptr [rip + 0x22cc347]
0000000140cbc8d1  f30f580d3fc32c02     addss    xmm1, dword ptr [rip + 0x22cc33f]
0000000140cbc8d9  eb19                 jmp      0x140cbc8f4
0000000140cbc8db  f30f5cde             subss    xmm3, xmm6
0000000140cbc8df  0f2fdc               comiss   xmm3, xmm4
0000000140cbc8e2  7620                 jbe      0x140cbc904
0000000140cbc8e4  f30f5c152cc32c02     subss    xmm2, dword ptr [rip + 0x22cc32c]
0000000140cbc8ec  f30f5c0d24c32c02     subss    xmm1, dword ptr [rip + 0x22cc324]
0000000140cbc8f4  f30f118b74060000     movss    dword ptr [rbx + 0x674], xmm1
0000000140cbc8fc  f30f119370060000     movss    dword ptr [rbx + 0x670], xmm2
0000000140cbc904  0f28c4               movaps   xmm0, xmm4
0000000140cbc907  f30f58836c060000     addss    xmm0, dword ptr [rbx + 0x66c]
0000000140cbc90f  0f28f8               movaps   xmm7, xmm0
0000000140cbc912  0f28c1               movaps   xmm0, xmm1
0000000140cbc915  0f28c2               movaps   xmm0, xmm2
0000000140cbc918  f30f5df9             minss    xmm7, xmm1
0000000140cbc91c  0f28c5               movaps   xmm0, xmm5
0000000140cbc91f  f30f588378060000     addss    xmm0, dword ptr [rbx + 0x678]
0000000140cbc927  f30f5ffa             maxss    xmm7, xmm2
0000000140cbc92b  0f28d8               movaps   xmm3, xmm0
0000000140cbc92e  f30f5d9b80060000     minss    xmm3, dword ptr [rbx + 0x680]
0000000140cbc936  0f2ee7               ucomiss  xmm4, xmm7
0000000140cbc939  f30f5f9b7c060000     maxss    xmm3, dword ptr [rbx + 0x67c]
0000000140cbc941  0f28f3               movaps   xmm6, xmm3
0000000140cbc944  f30f5d35cc872c02     minss    xmm6, dword ptr [rip + 0x22c87cc]
0000000140cbc94c  f30f5f35e8872c02     maxss    xmm6, dword ptr [rip + 0x22c87e8]
0000000140cbc954  7505                 jne      0x140cbc95b
0000000140cbc956  0f2eee               ucomiss  xmm5, xmm6
0000000140cbc959  740a                 je       0x140cbc965
0000000140cbc95b  818bd010000000002000 or       dword ptr [rbx + 0x10d0], 0x200000
0000000140cbc965  0f57db               xorps    xmm3, xmm3
0000000140cbc968  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140cbc96d  0f57d2               xorps    xmm2, xmm2
0000000140cbc970  0f28cf               movaps   xmm1, xmm7
0000000140cbc973  e8b871dfff           call     0x140ab3b30
0000000140cbc978  488d542430           lea      rdx, [rsp + 0x30]
0000000140cbc97d  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cbc982  e8d995fa00           call     0x141c65f60
0000000140cbc987  488d542420           lea      rdx, [rsp + 0x20]
0000000140cbc98c  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cbc993  e8485afeff           call     0x140ca23e0
0000000140cbc998  0f28ce               movaps   xmm1, xmm6
0000000140cbc99b  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cbc9a2  e89955feff           call     0x140ca1f40
0000000140cbc9a7  488b9c24a0000000     mov      rbx, qword ptr [rsp + 0xa0]
0000000140cbc9af  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000140cbc9b7  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cbc9bc  4881c490000000       add      rsp, 0x90
0000000140cbc9c3  5f                   pop      rdi
0000000140cbc9c4  c3                   ret      
