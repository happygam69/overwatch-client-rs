; 0x140cc1440..0x140cc1867 linear .pdata disassembly
0000000140cc1440  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cc1445  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cc144a  55                   push     rbp
0000000140cc144b  57                   push     rdi
0000000140cc144c  4154                 push     r12
0000000140cc144e  4156                 push     r14
0000000140cc1450  4157                 push     r15
0000000140cc1452  488bec               mov      rbp, rsp
0000000140cc1455  4883ec70             sub      rsp, 0x70
0000000140cc1459  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140cc145e  450fb6f0             movzx    r14d, r8b
0000000140cc1462  4c8bfa               mov      r15, rdx
0000000140cc1465  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
0000000140cc146a  41b826000000         mov      r8d, 0x26
0000000140cc1470  440f29442440         movaps   xmmword ptr [rsp + 0x40], xmm8
0000000140cc1476  488d5548             lea      rdx, [rbp + 0x48]
0000000140cc147a  c745486f12833b       mov      dword ptr [rbp + 0x48], 0x3b83126f
0000000140cc1481  450fb6e1             movzx    r12d, r9b
0000000140cc1485  488bf9               mov      rdi, rcx
0000000140cc1488  32db                 xor      bl, bl
0000000140cc148a  e80125ffff           call     0x140cb3990
0000000140cc148f  488db7d0100000       lea      rsi, [rdi + 0x10d0]
0000000140cc1496  f7060c008000         test     dword ptr [rsi], 0x80000c
0000000140cc149c  0f8492000000         je       0x140cc1534
0000000140cc14a2  4584f6               test     r14b, r14b
0000000140cc14a5  0f84b6000000         je       0x140cc1561
0000000140cc14ab  0f109750110000       movups   xmm2, xmmword ptr [rdi + 0x1150]
0000000140cc14b2  410f5917             mulps    xmm2, xmmword ptr [r15]
0000000140cc14b6  0f28ca               movaps   xmm1, xmm2
0000000140cc14b9  0f28c2               movaps   xmm0, xmm2
0000000140cc14bc  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cc14c0  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cc14c4  0f58c8               addps    xmm1, xmm0
0000000140cc14c7  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cc14cb  0f58ca               addps    xmm1, xmm2
0000000140cc14ce  0f2f4d48             comiss   xmm1, dword ptr [rbp + 0x48]
0000000140cc14d2  0f8389000000         jae      0x140cc1561
0000000140cc14d8  488bcf               mov      rcx, rdi
0000000140cc14db  e8007dfeff           call     0x140ca91e0
0000000140cc14e0  c6877d1a000001       mov      byte ptr [rdi + 0x1a7d], 1
0000000140cc14e7  0f57c0               xorps    xmm0, xmm0
0000000140cc14ea  488b0d1709bb02       mov      rcx, qword ptr [rip + 0x2bb0917]
0000000140cc14f1  4885c9               test     rcx, rcx
0000000140cc14f4  7807                 js       0x140cc14fd
0000000140cc14f6  f3480f2ac1           cvtsi2ss xmm0, rcx
0000000140cc14fb  eb15                 jmp      0x140cc1512
0000000140cc14fd  488bc1               mov      rax, rcx
0000000140cc1500  83e101               and      ecx, 1
0000000140cc1503  48d1e8               shr      rax, 1
0000000140cc1506  480bc1               or       rax, rcx
0000000140cc1509  f3480f2ac0           cvtsi2ss xmm0, rax
0000000140cc150e  f30f58c0             addss    xmm0, xmm0
0000000140cc1512  f30f100d7a662c02     movss    xmm1, dword ptr [rip + 0x22c667a]
0000000140cc151a  f30f5ec8             divss    xmm1, xmm0
0000000140cc151e  f30f2cc9             cvttss2si ecx, xmm1
0000000140cc1522  660f6ec1             movd     xmm0, ecx
0000000140cc1526  8d41ff               lea      eax, [rcx - 1]
0000000140cc1529  0f5bc0               cvtdq2ps xmm0, xmm0
0000000140cc152c  0f2fc1               comiss   xmm0, xmm1
0000000140cc152f  0f46c1               cmovbe   eax, ecx
0000000140cc1532  eb27                 jmp      0x140cc155b
0000000140cc1534  4584f6               test     r14b, r14b
0000000140cc1537  750a                 jne      0x140cc1543
0000000140cc1539  488bcf               mov      rcx, rdi
0000000140cc153c  e8df7bfeff           call     0x140ca9120
0000000140cc1541  eb1e                 jmp      0x140cc1561
0000000140cc1543  8b87d01a0000         mov      eax, dword ptr [rdi + 0x1ad0]
0000000140cc1549  85c0                 test     eax, eax
0000000140cc154b  7e14                 jle      0x140cc1561
0000000140cc154d  83e801               sub      eax, 1
0000000140cc1550  0fb6db               movzx    ebx, bl
0000000140cc1553  b901000000           mov      ecx, 1
0000000140cc1558  0f44d9               cmove    ebx, ecx
0000000140cc155b  8987d01a0000         mov      dword ptr [rdi + 0x1ad0], eax
0000000140cc1561  8b0e                 mov      ecx, dword ptr [rsi]
0000000140cc1563  0f57ff               xorps    xmm7, xmm7
0000000140cc1566  f30f103576952b02     movss    xmm6, dword ptr [rip + 0x22b9576]
0000000140cc156e  8bc1                 mov      eax, ecx
0000000140cc1570  0fbaf013             btr      eax, 0x13
0000000140cc1574  0fbae913             bts      ecx, 0x13
0000000140cc1578  807d5800             cmp      byte ptr [rbp + 0x58], 0
0000000140cc157c  0f44c8               cmove    ecx, eax
0000000140cc157f  890e                 mov      dword ptr [rsi], ecx
0000000140cc1581  4584e4               test     r12b, r12b
0000000140cc1584  7405                 je       0x140cc158b
0000000140cc1586  0f28c6               movaps   xmm0, xmm6
0000000140cc1589  eb03                 jmp      0x140cc158e
0000000140cc158b  0f57c0               xorps    xmm0, xmm0
0000000140cc158e  41b814000000         mov      r8d, 0x14
0000000140cc1594  f30f114558           movss    dword ptr [rbp + 0x58], xmm0
0000000140cc1599  488d5558             lea      rdx, [rbp + 0x58]
0000000140cc159d  488bcf               mov      rcx, rdi
0000000140cc15a0  e8eb23ffff           call     0x140cb3990
0000000140cc15a5  8b06                 mov      eax, dword ptr [rsi]
0000000140cc15a7  4533f6               xor      r14d, r14d
0000000140cc15aa  f3440f100545fa2b02   movss    xmm8, dword ptr [rip + 0x22bfa45]
0000000140cc15b3  a90c008000           test     eax, 0x80000c
0000000140cc15b8  0f85b6000000         jne      0x140cc1674
0000000140cc15be  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cc15c3  410f2fc0             comiss   xmm0, xmm8
0000000140cc15c7  0f86a2000000         jbe      0x140cc166f
0000000140cc15cd  a801                 test     al, 1
0000000140cc15cf  0f859f000000         jne      0x140cc1674
0000000140cc15d5  4c39b7d81a0000       cmp      qword ptr [rdi + 0x1ad8], r14
0000000140cc15dc  0f8488000000         je       0x140cc166a
0000000140cc15e2  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cc15e6  488bce               mov      rcx, rsi
0000000140cc15e9  e812ddfdff           call     0x140c9f300
0000000140cc15ee  f7060c008000         test     dword ptr [rsi], 0x80000c
0000000140cc15f4  0f10a7c0000000       movups   xmm4, xmmword ptr [rdi + 0xc0]
0000000140cc15fb  0f285dc0             movaps   xmm3, xmmword ptr [rbp - 0x40]
0000000140cc15ff  0f28cc               movaps   xmm1, xmm4
0000000140cc1602  0f59cb               mulps    xmm1, xmm3
0000000140cc1605  0f28d1               movaps   xmm2, xmm1
0000000140cc1608  0f28c1               movaps   xmm0, xmm1
0000000140cc160b  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cc160f  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cc1613  0f58d0               addps    xmm2, xmm0
0000000140cc1616  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cc161a  0f58d1               addps    xmm2, xmm1
0000000140cc161d  7412                 je       0x140cc1631
0000000140cc161f  0f2fd7               comiss   xmm2, xmm7
0000000140cc1622  760d                 jbe      0x140cc1631
0000000140cc1624  0f28c2               movaps   xmm0, xmm2
0000000140cc1627  f30f58870c060000     addss    xmm0, dword ptr [rdi + 0x60c]
0000000140cc162f  eb08                 jmp      0x140cc1639
0000000140cc1631  f30f10870c060000     movss    xmm0, dword ptr [rdi + 0x60c]
0000000140cc1639  f30f5cc2             subss    xmm0, xmm2
0000000140cc163d  488bce               mov      rcx, rsi
0000000140cc1640  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cc1644  0fc6c000             shufps   xmm0, xmm0, 0
0000000140cc1648  0f59c4               mulps    xmm0, xmm4
0000000140cc164b  0f58d8               addps    xmm3, xmm0
0000000140cc164e  0f295dc0             movaps   xmmword ptr [rbp - 0x40], xmm3
0000000140cc1652  e8e910feff           call     0x140ca2740
0000000140cc1657  b201                 mov      dl, 1
0000000140cc1659  488bcf               mov      rcx, rdi
0000000140cc165c  e82f7bfeff           call     0x140ca9190
0000000140cc1661  488b07               mov      rax, qword ptr [rdi]
0000000140cc1664  488bcf               mov      rcx, rdi
0000000140cc1667  ff5040               call     qword ptr [rax + 0x40]
0000000140cc166a  830e01               or       dword ptr [rsi], 1
0000000140cc166d  eb0d                 jmp      0x140cc167c
0000000140cc166f  83e0fe               and      eax, 0xfffffffe
0000000140cc1672  8906                 mov      dword ptr [rsi], eax
0000000140cc1674  84db                 test     bl, bl
0000000140cc1676  0f8483010000         je       0x140cc17ff
0000000140cc167c  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cc1680  4c8d4d58             lea      r9, [rbp + 0x58]
0000000140cc1684  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cc168e  4c8d4548             lea      r8, [rbp + 0x48]
0000000140cc1692  4803d8               add      rbx, rax
0000000140cc1695  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cc1699  48c1cb22             ror      rbx, 0x22
0000000140cc169d  488d4db0             lea      rcx, [rbp - 0x50]
0000000140cc16a1  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cc16ab  4833d8               xor      rbx, rax
0000000140cc16ae  48c1cb2b             ror      rbx, 0x2b
0000000140cc16b2  e8a9c8fbff           call     0x140c7df60
0000000140cc16b7  448b4558             mov      r8d, dword ptr [rbp + 0x58]
0000000140cc16bb  8b4d48               mov      ecx, dword ptr [rbp + 0x48]
0000000140cc16be  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cc16c6  4c8bfa               mov      r15, rdx
0000000140cc16c9  482355c0             and      rdx, qword ptr [rbp - 0x40]
0000000140cc16cd  4c237db0             and      r15, qword ptr [rbp - 0x50]
0000000140cc16d1  488bc2               mov      rax, rdx
0000000140cc16d4  48d1e8               shr      rax, 1
0000000140cc16d7  49d3ef               shr      r15, cl
0000000140cc16da  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc16e4  4823c1               and      rax, rcx
0000000140cc16e7  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cc16f1  482bd0               sub      rdx, rax
0000000140cc16f4  488bc2               mov      rax, rdx
0000000140cc16f7  4823d1               and      rdx, rcx
0000000140cc16fa  48c1e802             shr      rax, 2
0000000140cc16fe  4823c1               and      rax, rcx
0000000140cc1701  4803c2               add      rax, rdx
0000000140cc1704  488bc8               mov      rcx, rax
0000000140cc1707  48c1e904             shr      rcx, 4
0000000140cc170b  4803c8               add      rcx, rax
0000000140cc170e  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc1718  4823c8               and      rcx, rax
0000000140cc171b  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc1725  480fafc8             imul     rcx, rax
0000000140cc1729  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cc1732  48c1e938             shr      rcx, 0x38
0000000140cc1736  4803c8               add      rcx, rax
0000000140cc1739  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cc1740  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc1744  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc174e  48c1ca38             ror      rdx, 0x38
0000000140cc1752  488d4d30             lea      rcx, [rbp + 0x30]
0000000140cc1756  4803d0               add      rdx, rax
0000000140cc1759  488b05387eeb02       mov      rax, qword ptr [rip + 0x2eb7e38]
0000000140cc1760  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc1767  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc1771  4833d0               xor      rdx, rax
0000000140cc1774  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc177e  482bd0               sub      rdx, rax
0000000140cc1781  0fb6056b69b802       movzx    eax, byte ptr [rip + 0x2b8696b]
0000000140cc1788  4833d0               xor      rdx, rax
0000000140cc178b  48895530             mov      qword ptr [rbp + 0x30], rdx
0000000140cc178f  e8ac1c88ff           call     0x140543440
0000000140cc1794  751c                 jne      0x140cc17b2
0000000140cc1796  8adb                 mov      bl, bl
0000000140cc1798  740c                 je       0x140cc17a6
0000000140cc179a  6690                 nop      
0000000140cc179c  6690                 nop      
0000000140cc179e  81c1da9c2362         add      ecx, 0x62239cda
0000000140cc17a4  81ee86c07425         sub      esi, 0x2574c086
0000000140cc17aa  e8dabe0100           call     0x140cdd689
0000000140cc17af  81e8cd907518         sub      eax, 0x187590cd
0000000140cc17b5  c7c5cce09c50         mov      ebp, 0x509ce0cc
0000000140cc17bb  7a5d                 jp       0x140cc181a
0000000140cc17bd  81ef36d9ef45         sub      edi, 0x45efd936
0000000140cc17c3  e848960100           call     0x140cdae10
0000000140cc17c8  818d8553987500488b45 or       dword ptr [rbp + 0x75985385], 0x458b4800
0000000140cc17d2  3041f7               xor      byte ptr [rcx - 9], al
0000000140cc17d5  df488b               fisttp   word ptr [rax - 0x75]
0000000140cc17d8  c848c1e8             enter    -0x3eb8, -0x18
0000000140cc17dc  1548c1e12b           adc      eax, 0x2be1c148
0000000140cc17e1  480bc8               or       rcx, rax
0000000140cc17e4  4963c7               movsxd   rax, r15d
0000000140cc17e7  4823c8               and      rcx, rax
0000000140cc17ea  740c                 je       0x140cc17f8
0000000140cc17ec  488b01               mov      rax, qword ptr [rcx]
0000000140cc17ef  8b97e4000000         mov      edx, dword ptr [rdi + 0xe4]
0000000140cc17f5  ff5060               call     qword ptr [rax + 0x60]
0000000140cc17f8  4489b7d01a0000       mov      dword ptr [rdi + 0x1ad0], r14d
0000000140cc17ff  f7060c008000         test     dword ptr [rsi], 0x80000c
0000000140cc1805  0fb64550             movzx    eax, byte ptr [rbp + 0x50]
0000000140cc1809  440f44f0             cmove    r14d, eax
0000000140cc180d  4584f6               test     r14b, r14b
0000000140cc1810  7503                 jne      0x140cc1815
0000000140cc1812  0f28f7               movaps   xmm6, xmm7
0000000140cc1815  41b815000000         mov      r8d, 0x15
0000000140cc181b  f30f117558           movss    dword ptr [rbp + 0x58], xmm6
0000000140cc1820  488d5558             lea      rdx, [rbp + 0x58]
0000000140cc1824  488bcf               mov      rcx, rdi
0000000140cc1827  e86421ffff           call     0x140cb3990
0000000140cc182c  f30f104558           movss    xmm0, dword ptr [rbp + 0x58]
0000000140cc1831  488bcf               mov      rcx, rdi
0000000140cc1834  410f2fc0             comiss   xmm0, xmm8
0000000140cc1838  0f97c2               seta     dl
0000000140cc183b  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140cc1840  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140cc1845  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000140cc1849  498b7340             mov      rsi, qword ptr [r11 + 0x40]
0000000140cc184d  450f2843d0           movaps   xmm8, xmmword ptr [r11 - 0x30]
0000000140cc1852  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
0000000140cc1857  498be3               mov      rsp, r11
0000000140cc185a  415f                 pop      r15
0000000140cc185c  415e                 pop      r14
0000000140cc185e  415c                 pop      r12
0000000140cc1860  5f                   pop      rdi
0000000140cc1861  5d                   pop      rbp
0000000140cc1862  e9a9adffff           jmp      0x140cbc610
