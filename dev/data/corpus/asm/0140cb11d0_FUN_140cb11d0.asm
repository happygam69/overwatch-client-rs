; 0x140cb11d0..0x140cb198e linear .pdata disassembly
0000000140cb11d0  4055                 push     rbp
0000000140cb11d2  53                   push     rbx
0000000140cb11d3  56                   push     rsi
0000000140cb11d4  57                   push     rdi
0000000140cb11d5  4155                 push     r13
0000000140cb11d7  488dac24f0f5ffff     lea      rbp, [rsp - 0xa10]
0000000140cb11df  4881ec100b0000       sub      rsp, 0xb10
0000000140cb11e6  488b05534de102       mov      rax, qword ptr [rip + 0x2e14d53]
0000000140cb11ed  4833c4               xor      rax, rsp
0000000140cb11f0  488985d0090000       mov      qword ptr [rbp + 0x9d0], rax
0000000140cb11f7  488d4110             lea      rax, [rcx + 0x10]
0000000140cb11fb  c7410c20000080       mov      dword ptr [rcx + 0xc], 0x80000020
0000000140cb1202  488901               mov      qword ptr [rcx], rax
0000000140cb1205  33f6                 xor      esi, esi
0000000140cb1207  897108               mov      dword ptr [rcx + 8], esi
0000000140cb120a  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb1214  4c8b6a08             mov      r13, qword ptr [rdx + 8]
0000000140cb1218  498bf8               mov      rdi, r8
0000000140cb121b  4c03e8               add      r13, rax
0000000140cb121e  4c894590             mov      qword ptr [rbp - 0x70], r8
0000000140cb1222  49c1cd22             ror      r13, 0x22
0000000140cb1226  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb1230  4c33e8               xor      r13, rax
0000000140cb1233  48894c2470           mov      qword ptr [rsp + 0x70], rcx
0000000140cb1238  49c1cd2b             ror      r13, 0x2b
0000000140cb123c  488bd9               mov      rbx, rcx
0000000140cb123f  0f57c0               xorps    xmm0, xmm0
0000000140cb1242  41387020             cmp      byte ptr [r8 + 0x20], sil
0000000140cb1246  740b                 je       0x140cb1253
0000000140cb1248  410f2e4018           ucomiss  xmm0, dword ptr [r8 + 0x18]
0000000140cb124d  0f841b070000         je       0x140cb196e
0000000140cb1253  4c89a424580b0000     mov      qword ptr [rsp + 0xb58], r12
0000000140cb125b  488d55a0             lea      rdx, [rbp - 0x60]
0000000140cb125f  4533c0               xor      r8d, r8d
0000000140cb1262  4c89b424080b0000     mov      qword ptr [rsp + 0xb08], r14
0000000140cb126a  498bcd               mov      rcx, r13
0000000140cb126d  e86e0bfdff           call     0x140c81de0
0000000140cb1272  f30f1055b0           movss    xmm2, dword ptr [rbp - 0x50]
0000000140cb1277  488d8540010000       lea      rax, [rbp + 0x140]
0000000140cb127e  f30f5f55b4           maxss    xmm2, dword ptr [rbp - 0x4c]
0000000140cb1283  48898530010000       mov      qword ptr [rbp + 0x130], rax
0000000140cb128a  488d4de0             lea      rcx, [rbp - 0x20]
0000000140cb128e  488d8550020000       lea      rax, [rbp + 0x250]
0000000140cb1295  89742460             mov      dword ptr [rsp + 0x60], esi
0000000140cb1299  48898540020000       mov      qword ptr [rbp + 0x240], rax
0000000140cb12a0  488d8560030000       lea      rax, [rbp + 0x360]
0000000140cb12a7  48898550030000       mov      qword ptr [rbp + 0x350], rax
0000000140cb12ae  b8ffff0000           mov      eax, 0xffff
0000000140cb12b3  66898510010000       mov      word ptr [rbp + 0x110], ax
0000000140cb12ba  b8e0300000           mov      eax, 0x30e0
0000000140cb12bf  6689852a010000       mov      word ptr [rbp + 0x12a], ax
0000000140cb12c6  48b80000000000000300 movabs   rax, 0x3000000000000
0000000140cb12d0  4889742468           mov      qword ptr [rsp + 0x68], rsi
0000000140cb12d5  0f28442460           movaps   xmm0, xmmword ptr [rsp + 0x60]
0000000140cb12da  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000140cb12de  f30f10c2             movss    xmm0, xmm2
0000000140cb12e2  48898518010000       mov      qword ptr [rbp + 0x118], rax
0000000140cb12e9  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000140cb12ed  488d45f0             lea      rax, [rbp - 0x10]
0000000140cb12f1  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000140cb12f6  0f5845a0             addps    xmm0, xmmword ptr [rbp - 0x60]
0000000140cb12fa  488945e0             mov      qword ptr [rbp - 0x20], rax
0000000140cb12fe  f30f119500010000     movss    dword ptr [rbp + 0x100], xmm2
0000000140cb1306  89b512010000         mov      dword ptr [rbp + 0x112], esi
0000000140cb130c  66c785160100000f00   mov      word ptr [rbp + 0x116], 0xf
0000000140cb1315  89b538010000         mov      dword ptr [rbp + 0x138], esi
0000000140cb131b  c7853c01000020000080 mov      dword ptr [rbp + 0x13c], 0x80000020
0000000140cb1325  89b548020000         mov      dword ptr [rbp + 0x248], esi
0000000140cb132b  c7854c02000020000080 mov      dword ptr [rbp + 0x24c], 0x80000020
0000000140cb1335  89b558030000         mov      dword ptr [rbp + 0x358], esi
0000000140cb133b  c7855c03000020000080 mov      dword ptr [rbp + 0x35c], 0x80000020
0000000140cb1345  4088b528010000       mov      byte ptr [rbp + 0x128], sil
0000000140cb134c  4088b52c010000       mov      byte ptr [rbp + 0x12c], sil
0000000140cb1353  4889b520010000       mov      qword ptr [rbp + 0x120], rsi
0000000140cb135a  0f2985f0000000       movaps   xmmword ptr [rbp + 0xf0], xmm0
0000000140cb1361  8975e8               mov      dword ptr [rbp - 0x18], esi
0000000140cb1364  c745ec20000080       mov      dword ptr [rbp - 0x14], 0x80000020
0000000140cb136b  e8d0952400           call     0x140efa940
0000000140cb1370  4d8b4528             mov      r8, qword ptr [r13 + 0x28]
0000000140cb1374  4c8d4de0             lea      r9, [rbp - 0x20]
0000000140cb1378  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb1382  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cb1387  4c2bc0               sub      r8, rax
0000000140cb138a  488d8df0000000       lea      rcx, [rbp + 0xf0]
0000000140cb1391  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb139b  ba01000000           mov      edx, 1
0000000140cb13a0  4c33c0               xor      r8, rax
0000000140cb13a3  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cb13ad  4c2bc0               sub      r8, rax
0000000140cb13b0  e8bb932400           call     0x140efa770
0000000140cb13b5  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140cb13ba  4c8d442434           lea      r8, [rsp + 0x34]
0000000140cb13bf  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb13c4  488d4c2450           lea      rcx, [rsp + 0x50]
0000000140cb13c9  e892b5ffff           call     0x140cac960
0000000140cb13ce  8b4c2434             mov      ecx, dword ptr [rsp + 0x34]
0000000140cb13d2  49be3333333333333333 movabs   r14, 0x3333333333333333
0000000140cb13dc  448b442430           mov      r8d, dword ptr [rsp + 0x30]
0000000140cb13e1  4b8b94c510010000     mov      rdx, qword ptr [r13 + r8*8 + 0x110]
0000000140cb13e9  488bfa               mov      rdi, rdx
0000000140cb13ec  4823542440           and      rdx, qword ptr [rsp + 0x40]
0000000140cb13f1  48237c2450           and      rdi, qword ptr [rsp + 0x50]
0000000140cb13f6  488bc2               mov      rax, rdx
0000000140cb13f9  48d1e8               shr      rax, 1
0000000140cb13fc  48d3ef               shr      rdi, cl
0000000140cb13ff  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb1409  4823c1               and      rax, rcx
0000000140cb140c  482bd0               sub      rdx, rax
0000000140cb140f  488bc2               mov      rax, rdx
0000000140cb1412  48c1e802             shr      rax, 2
0000000140cb1416  4923c6               and      rax, r14
0000000140cb1419  4923d6               and      rdx, r14
0000000140cb141c  4803c2               add      rax, rdx
0000000140cb141f  488bc8               mov      rcx, rax
0000000140cb1422  48c1e904             shr      rcx, 4
0000000140cb1426  4803c8               add      rcx, rax
0000000140cb1429  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb1433  4823c8               and      rcx, rax
0000000140cb1436  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb1440  480fafc8             imul     rcx, rax
0000000140cb1444  430fb6842830010000   movzx    eax, byte ptr [r8 + r13 + 0x130]
0000000140cb144d  48c1e938             shr      rcx, 0x38
0000000140cb1451  4803c8               add      rcx, rax
0000000140cb1454  498b8580000000       mov      rax, qword ptr [r13 + 0x80]
0000000140cb145b  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb145f  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb1469  48c1ca38             ror      rdx, 0x38
0000000140cb146d  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140cb1472  4803d0               add      rdx, rax
0000000140cb1475  488b051c81ec02       mov      rax, qword ptr [rip + 0x2ec811c]
0000000140cb147c  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb1483  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb148d  4833d0               xor      rdx, rax
0000000140cb1490  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb149a  482bd0               sub      rdx, rax
0000000140cb149d  0fb6054f6cb902       movzx    eax, byte ptr [rip + 0x2b96c4f]
0000000140cb14a4  4833d0               xor      rdx, rax
0000000140cb14a7  4889542438           mov      qword ptr [rsp + 0x38], rdx
0000000140cb14ac  e88f1f89ff           call     0x140543440
0000000140cb14b1  85cf                 test     edi, ecx
0000000140cb14b3  730b                 jae      0x140cb14c0
0000000140cb14b5  90                   nop      
0000000140cb14b6  90                   nop      
0000000140cb14b7  75c3                 jne      0x140cb147c
0000000140cb14b9  83c34b               add      ebx, 0x4b
0000000140cb14bc  6a4c                 push     0x4c
0000000140cb14be  81c786c97328         add      edi, 0x2873c986
0000000140cb14c4  81ef31d1a78e         sub      edi, 0x8ea7d131
0000000140cb14ca  c7c7247d5ab9         mov      edi, 0xb95a7d24
0000000140cb14d0  0f8e660a0100         jle      0x140cc1f3c
0000000140cb14d6  c6c0b0               mov      al, 0xb0
0000000140cb14d9  0f89be600100         jns      0x140cc759d
0000000140cb14df  f6d8                 neg      al
0000000140cb14e1  0f881fc00100         js       0x140ccd506
0000000140cb14e7  6b8ff7cb6f488b       imul     ecx, dword ptr [rdi + 0x486fcbf7], -0x75
0000000140cb14ee  442438               and      al, 0x38
0000000140cb14f1  f7df                 neg      edi
0000000140cb14f3  488bc8               mov      rcx, rax
0000000140cb14f6  48c1e815             shr      rax, 0x15
0000000140cb14fa  48c1e12b             shl      rcx, 0x2b
0000000140cb14fe  480bc8               or       rcx, rax
0000000140cb1501  4863c7               movsxd   rax, edi
0000000140cb1504  4823c8               and      rcx, rax
0000000140cb1507  740b                 je       0x140cb1514
0000000140cb1509  488b4158             mov      rax, qword ptr [rcx + 0x58]
0000000140cb150d  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140cb1512  eb05                 jmp      0x140cb1519
0000000140cb1514  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000140cb1519  448be6               mov      r12d, esi
0000000140cb151c  3975e8               cmp      dword ptr [rbp - 0x18], esi
0000000140cb151f  0f8e04040000         jle      0x140cb1929
0000000140cb1525  4c89bc24000b0000     mov      qword ptr [rsp + 0xb00], r15
0000000140cb152d  4c8bfe               mov      r15, rsi
0000000140cb1530  0f29b424f00a0000     movaps   xmmword ptr [rsp + 0xaf0], xmm6
0000000140cb1538  0f29bc24e00a0000     movaps   xmmword ptr [rsp + 0xae0], xmm7
0000000140cb1540  488b45e0             mov      rax, qword ptr [rbp - 0x20]
0000000140cb1544  498b3c07             mov      rdi, qword ptr [r15 + rax]
0000000140cb1548  493bfd               cmp      rdi, r13
0000000140cb154b  0f84a8030000         je       0x140cb18f9
0000000140cb1551  4c8d4c2434           lea      r9, [rsp + 0x34]
0000000140cb1556  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cb155b  488d5580             lea      rdx, [rbp - 0x80]
0000000140cb155f  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140cb1564  e8b77cffff           call     0x140ca9220
0000000140cb1569  448b442434           mov      r8d, dword ptr [rsp + 0x34]
0000000140cb156e  8b4c2430             mov      ecx, dword ptr [rsp + 0x30]
0000000140cb1572  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cb157a  488bda               mov      rbx, rdx
0000000140cb157d  48235580             and      rdx, qword ptr [rbp - 0x80]
0000000140cb1581  48235c2478           and      rbx, qword ptr [rsp + 0x78]
0000000140cb1586  488bc2               mov      rax, rdx
0000000140cb1589  48d1e8               shr      rax, 1
0000000140cb158c  48d3eb               shr      rbx, cl
0000000140cb158f  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb1599  4823c1               and      rax, rcx
0000000140cb159c  482bd0               sub      rdx, rax
0000000140cb159f  488bc2               mov      rax, rdx
0000000140cb15a2  4923d6               and      rdx, r14
0000000140cb15a5  48c1e802             shr      rax, 2
0000000140cb15a9  4923c6               and      rax, r14
0000000140cb15ac  4803c2               add      rax, rdx
0000000140cb15af  488bc8               mov      rcx, rax
0000000140cb15b2  48c1e904             shr      rcx, 4
0000000140cb15b6  4803c8               add      rcx, rax
0000000140cb15b9  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb15c3  4823c8               and      rcx, rax
0000000140cb15c6  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb15d0  480fafc8             imul     rcx, rax
0000000140cb15d4  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cb15dd  48c1e938             shr      rcx, 0x38
0000000140cb15e1  4803c8               add      rcx, rax
0000000140cb15e4  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb15eb  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb15ef  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb15f9  48c1ca38             ror      rdx, 0x38
0000000140cb15fd  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cb1602  4803d0               add      rdx, rax
0000000140cb1605  488b058c7fec02       mov      rax, qword ptr [rip + 0x2ec7f8c]
0000000140cb160c  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb1613  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb161d  4833d0               xor      rdx, rax
0000000140cb1620  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb162a  482bd0               sub      rdx, rax
0000000140cb162d  0fb605bf6ab902       movzx    eax, byte ptr [rip + 0x2b96abf]
0000000140cb1634  4833d0               xor      rdx, rax
0000000140cb1637  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000140cb163c  e8ff1d89ff           call     0x140543440
0000000140cb1641  80e6ff               and      dh, 0xff
0000000140cb1644  8ad2                 mov      dl, dl
0000000140cb1646  710c                 jno      0x140cb1654
0000000140cb1648  90                   nop      
0000000140cb1649  90                   nop      
0000000140cb164a  6690                 nop      
0000000140cb164c  7734                 ja       0x140cb1682
0000000140cb164e  83c334               add      ebx, 0x34
0000000140cb1651  f6db                 neg      bl
0000000140cb1653  e871260000           call     0x140cb3cc9
0000000140cb1658  f6df                 neg      bh
0000000140cb165a  0f89fbef0100         jns      0x140cd065b
0000000140cb1660  f6db                 neg      bl
0000000140cb1662  81eda5fbc680         sub      ebp, 0x80c6fba5
0000000140cb1668  81eb82269981         sub      ebx, 0x81992682
0000000140cb166e  0f8cd7950000         jl       0x140cbac4b
0000000140cb1674  f695b0fdf00b         not      byte ptr [rbp + 0xbf0fdb0]
0000000140cb167a  8f                   .byte    0x8f
0000000140cb167b  6b488b44             imul     ecx, dword ptr [rax - 0x75], 0x44
0000000140cb167f  2440                 and      al, 0x40
0000000140cb1681  f7db                 neg      ebx
0000000140cb1683  488bf0               mov      rsi, rax
0000000140cb1686  48c1e815             shr      rax, 0x15
0000000140cb168a  48c1e62b             shl      rsi, 0x2b
0000000140cb168e  480bf0               or       rsi, rax
0000000140cb1691  4863c3               movsxd   rax, ebx
0000000140cb1694  4823f0               and      rsi, rax
0000000140cb1697  0f845c020000         je       0x140cb18f9
0000000140cb169d  4883bed81a000000     cmp      qword ptr [rsi + 0x1ad8], 0
0000000140cb16a5  0f844e020000         je       0x140cb18f9
0000000140cb16ab  4c8d4c2458           lea      r9, [rsp + 0x58]
0000000140cb16b0  4c8d442438           lea      r8, [rsp + 0x38]
0000000140cb16b5  488d542460           lea      rdx, [rsp + 0x60]
0000000140cb16ba  488d4d88             lea      rcx, [rbp - 0x78]
0000000140cb16be  e8bd9cfcff           call     0x140c7b380
0000000140cb16c3  448b442458           mov      r8d, dword ptr [rsp + 0x58]
0000000140cb16c8  8b4c2438             mov      ecx, dword ptr [rsp + 0x38]
0000000140cb16cc  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
0000000140cb16d4  4c8bf2               mov      r14, rdx
0000000140cb16d7  4823542460           and      rdx, qword ptr [rsp + 0x60]
0000000140cb16dc  4c237588             and      r14, qword ptr [rbp - 0x78]
0000000140cb16e0  488bc2               mov      rax, rdx
0000000140cb16e3  48d1e8               shr      rax, 1
0000000140cb16e6  49d3ee               shr      r14, cl
0000000140cb16e9  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb16f3  4823c1               and      rax, rcx
0000000140cb16f6  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cb1700  482bd0               sub      rdx, rax
0000000140cb1703  488bc2               mov      rax, rdx
0000000140cb1706  4823d1               and      rdx, rcx
0000000140cb1709  48c1e802             shr      rax, 2
0000000140cb170d  4823c1               and      rax, rcx
0000000140cb1710  4803c2               add      rax, rdx
0000000140cb1713  488bc8               mov      rcx, rax
0000000140cb1716  48c1e904             shr      rcx, 4
0000000140cb171a  4803c8               add      rcx, rax
0000000140cb171d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb1727  4823c8               and      rcx, rax
0000000140cb172a  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb1734  480fafc8             imul     rcx, rax
0000000140cb1738  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
0000000140cb1741  48c1e938             shr      rcx, 0x38
0000000140cb1745  4803c8               add      rcx, rax
0000000140cb1748  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
0000000140cb174f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb1753  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb175d  48c1ca38             ror      rdx, 0x38
0000000140cb1761  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cb1766  4803d0               add      rdx, rax
0000000140cb1769  488b05287eec02       mov      rax, qword ptr [rip + 0x2ec7e28]
0000000140cb1770  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb1777  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb1781  4833d0               xor      rdx, rax
0000000140cb1784  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb178e  482bd0               sub      rdx, rax
0000000140cb1791  0fb6055b69b902       movzx    eax, byte ptr [rip + 0x2b9695b]
0000000140cb1798  4833d0               xor      rdx, rax
0000000140cb179b  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000140cb17a0  e89b1c89ff           call     0x140543440
0000000140cb17a5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb17b0  7f36                 jg       0x140cb17e8
0000000140cb17b2  8ac0                 mov      al, al
0000000140cb17b4  7e0a                 jle      0x140cb17c0
0000000140cb17b6  90                   nop      
0000000140cb17b7  90                   nop      
0000000140cb17b8  6690                 nop      
0000000140cb17ba  c6c0ec               mov      al, 0xec
0000000140cb17bd  c7c02aeb0367         mov      eax, 0x6703eb2a
0000000140cb17c3  81e97e247816         sub      ecx, 0x1678247e
0000000140cb17c9  5b                   pop      rbx
0000000140cb17ca  81efa8058606         sub      edi, 0x68605a8
0000000140cb17d0  81ea870dc694         sub      edx, 0x94c60d87
0000000140cb17d6  80ea20               sub      dl, 0x20
0000000140cb17d9  53                   push     rbx
0000000140cb17da  5b                   pop      rbx
0000000140cb17db  81c1710b029a         add      ecx, 0x9a020b71
0000000140cb17e1  c6c1d8               mov      cl, 0xd8
0000000140cb17e4  4fc09ce3907f00488b   rcr      byte ptr [r11 + r12*8 + 0x48007f90], 0x8b
0000000140cb17ed  442440               and      al, 0x40
0000000140cb17f0  41f7de               neg      r14d
0000000140cb17f3  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000140cb17f8  488bd8               mov      rbx, rax
0000000140cb17fb  48c1e815             shr      rax, 0x15
0000000140cb17ff  48c1e32b             shl      rbx, 0x2b
0000000140cb1803  480bd8               or       rbx, rax
0000000140cb1806  4963c6               movsxd   rax, r14d
0000000140cb1809  4823d8               and      rbx, rax
0000000140cb180c  488b4590             mov      rax, qword ptr [rbp - 0x70]
0000000140cb1810  488bcb               mov      rcx, rbx
0000000140cb1813  f20f107008           movsd    xmm6, qword ptr [rax + 8]
0000000140cb1818  e85397fcff           call     0x140c7af70
0000000140cb181d  0f28f8               movaps   xmm7, xmm0
0000000140cb1820  488d8d60050000       lea      rcx, [rbp + 0x560]
0000000140cb1827  f20f5ffe             maxsd    xmm7, xmm6
0000000140cb182b  e810f596ff           call     0x140620d40
0000000140cb1830  488b03               mov      rax, qword ptr [rbx]
0000000140cb1833  4c8d8560050000       lea      r8, [rbp + 0x560]
0000000140cb183a  4533c9               xor      r9d, r9d
0000000140cb183d  c744242001000000     mov      dword ptr [rsp + 0x20], 1
0000000140cb1845  0f28cf               movaps   xmm1, xmm7
0000000140cb1848  488bcb               mov      rcx, rbx
0000000140cb184b  ff5040               call     qword ptr [rax + 0x40]
0000000140cb184e  84c0                 test     al, al
0000000140cb1850  7470                 je       0x140cb18c2
0000000140cb1852  0f28d7               movaps   xmm2, xmm7
0000000140cb1855  488d9560050000       lea      rdx, [rbp + 0x560]
0000000140cb185c  488bcb               mov      rcx, rbx
0000000140cb185f  e86c880300           call     0x140cea0d0
0000000140cb1864  488b4c2470           mov      rcx, qword ptr [rsp + 0x70]
0000000140cb1869  e8c2010000           call     0x140cb1a30
0000000140cb186e  488b8ed81a0000       mov      rcx, qword ptr [rsi + 0x1ad8]
0000000140cb1875  488bf8               mov      rdi, rax
0000000140cb1878  488908               mov      qword ptr [rax], rcx
0000000140cb187b  e840b60002           call     0x142cbcec0
0000000140cb1880  488d55c0             lea      rdx, [rbp - 0x40]
0000000140cb1884  0f114710             movups   xmmword ptr [rdi + 0x10], xmm0
0000000140cb1888  488d8d60050000       lea      rcx, [rbp + 0x560]
0000000140cb188f  e8dccdfeff           call     0x140c9e670
0000000140cb1894  4c8d8560050000       lea      r8, [rbp + 0x560]
0000000140cb189b  488bce               mov      rcx, rsi
0000000140cb189e  488d55d0             lea      rdx, [rbp - 0x30]
0000000140cb18a2  488bd8               mov      rbx, rax
0000000140cb18a5  e8065dffff           call     0x140ca75b0
0000000140cb18aa  488b0f               mov      rcx, qword ptr [rdi]
0000000140cb18ad  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb18b2  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cb18b5  0f5803               addps    xmm0, xmmword ptr [rbx]
0000000140cb18b8  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000140cb18bd  e8eeb80002           call     0x142cbd1b0
0000000140cb18c2  488d8d10070000       lea      rcx, [rbp + 0x710]
0000000140cb18c9  e812f696ff           call     0x140620ee0
0000000140cb18ce  488b95c8060000       mov      rdx, qword ptr [rbp + 0x6c8]
0000000140cb18d5  4885d2               test     rdx, rdx
0000000140cb18d8  7415                 je       0x140cb18ef
0000000140cb18da  83bdd406000000       cmp      dword ptr [rbp + 0x6d4], 0
0000000140cb18e1  7c0c                 jl       0x140cb18ef
0000000140cb18e3  488d0d2e04d502       lea      rcx, [rip + 0x2d5042e]
0000000140cb18ea  e8a1688cff           call     0x140578190
0000000140cb18ef  49be3333333333333333 movabs   r14, 0x3333333333333333
0000000140cb18f9  41ffc4               inc      r12d
0000000140cb18fc  4983c708             add      r15, 8
0000000140cb1900  443b65e8             cmp      r12d, dword ptr [rbp - 0x18]
0000000140cb1904  0f8c36fcffff         jl       0x140cb1540
0000000140cb190a  0f28bc24e00a0000     movaps   xmm7, xmmword ptr [rsp + 0xae0]
0000000140cb1912  33f6                 xor      esi, esi
0000000140cb1914  0f28b424f00a0000     movaps   xmm6, xmmword ptr [rsp + 0xaf0]
0000000140cb191c  4c8bbc24000b0000     mov      r15, qword ptr [rsp + 0xb00]
0000000140cb1924  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000140cb1929  488b55e0             mov      rdx, qword ptr [rbp - 0x20]
0000000140cb192d  4c8bb424080b0000     mov      r14, qword ptr [rsp + 0xb08]
0000000140cb1935  4c8ba424580b0000     mov      r12, qword ptr [rsp + 0xb58]
0000000140cb193d  4885d2               test     rdx, rdx
0000000140cb1940  741d                 je       0x140cb195f
0000000140cb1942  837dec00             cmp      dword ptr [rbp - 0x14], 0
0000000140cb1946  7c17                 jl       0x140cb195f
0000000140cb1948  488d0dc903d502       lea      rcx, [rip + 0x2d503c9]
0000000140cb194f  e83c688cff           call     0x140578190
0000000140cb1954  8165ec00000080       and      dword ptr [rbp - 0x14], 0x80000000
0000000140cb195b  488975e0             mov      qword ptr [rbp - 0x20], rsi
0000000140cb195f  488d8d10010000       lea      rcx, [rbp + 0x110]
0000000140cb1966  8975e8               mov      dword ptr [rbp - 0x18], esi
0000000140cb1969  e8027d8eff           call     0x140599670
0000000140cb196e  488bc3               mov      rax, rbx
0000000140cb1971  488b8dd0090000       mov      rcx, qword ptr [rbp + 0x9d0]
0000000140cb1978  4833cc               xor      rcx, rsp
0000000140cb197b  e8c023a101           call     0x1426c3d40
0000000140cb1980  4881c4100b0000       add      rsp, 0xb10
0000000140cb1987  415d                 pop      r13
0000000140cb1989  5f                   pop      rdi
0000000140cb198a  5e                   pop      rsi
0000000140cb198b  5b                   pop      rbx
0000000140cb198c  5d                   pop      rbp
0000000140cb198d  c3                   ret      
