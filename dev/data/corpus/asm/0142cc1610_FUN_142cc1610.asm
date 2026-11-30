; 0x142cc1610..0x142cc1814 linear .pdata disassembly
0000000142cc1610  4055                 push     rbp
0000000142cc1612  53                   push     rbx
0000000142cc1613  56                   push     rsi
0000000142cc1614  57                   push     rdi
0000000142cc1615  4156                 push     r14
0000000142cc1617  4157                 push     r15
0000000142cc1619  488d6c24e8           lea      rbp, [rsp - 0x18]
0000000142cc161e  4881ec18010000       sub      rsp, 0x118
0000000142cc1625  488b051449e000       mov      rax, qword ptr [rip + 0xe04914]
0000000142cc162c  4833c4               xor      rax, rsp
0000000142cc162f  48894500             mov      qword ptr [rbp], rax
0000000142cc1633  4963c1               movsxd   rax, r9d
0000000142cc1636  4d8bf0               mov      r14, r8
0000000142cc1639  4c8b01               mov      r8, qword ptr [rcx]
0000000142cc163c  4c8bfa               mov      r15, rdx
0000000142cc163f  488bf1               mov      rsi, rcx
0000000142cc1642  488d5590             lea      rdx, [rbp - 0x70]
0000000142cc1646  488d1c40             lea      rbx, [rax + rax*2]
0000000142cc164a  48c1e306             shl      rbx, 6
0000000142cc164e  490398b8020000       add      rbx, qword ptr [r8 + 0x2b8]
0000000142cc1655  488bcb               mov      rcx, rbx
0000000142cc1658  e82375ffff           call     0x142cb8b80
0000000142cc165d  488d9398000000       lea      rdx, [rbx + 0x98]
0000000142cc1664  488d4e08             lea      rcx, [rsi + 8]
0000000142cc1668  e8e39cffff           call     0x142cbb350
0000000142cc166d  84c0                 test     al, al
0000000142cc166f  7518                 jne      0x142cc1689
0000000142cc1671  488b4e20             mov      rcx, qword ptr [rsi + 0x20]
0000000142cc1675  4885c9               test     rcx, rcx
0000000142cc1678  0f8475010000         je       0x142cc17f3
0000000142cc167e  33ff                 xor      edi, edi
0000000142cc1680  48897d88             mov      qword ptr [rbp - 0x78], rdi
0000000142cc1684  e925010000           jmp      0x142cc17ae
0000000142cc1689  0f280570332c00       movaps   xmm0, xmmword ptr [rip + 0x2c3370]
0000000142cc1690  4c8d4db0             lea      r9, [rbp - 0x50]
0000000142cc1694  488b16               mov      rdx, qword ptr [rsi]
0000000142cc1697  4c8d4590             lea      r8, [rbp - 0x70]
0000000142cc169b  b8ffffffff           mov      eax, 0xffffffff
0000000142cc16a0  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cc16a4  33ff                 xor      edi, edi
0000000142cc16a6  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cc16aa  488bcb               mov      rcx, rbx
0000000142cc16ad  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cc16b1  897de4               mov      dword ptr [rbp - 0x1c], edi
0000000142cc16b4  668945e8             mov      word ptr [rbp - 0x18], ax
0000000142cc16b8  48897dec             mov      qword ptr [rbp - 0x14], rdi
0000000142cc16bc  8945e0               mov      dword ptr [rbp - 0x20], eax
0000000142cc16bf  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142cc16c4  e89776ffff           call     0x142cb8d60
0000000142cc16c9  84c0                 test     al, al
0000000142cc16cb  0f84cc000000         je       0x142cc179d
0000000142cc16d1  488b06               mov      rax, qword ptr [rsi]
0000000142cc16d4  0fb78894010000       movzx    ecx, word ptr [rax + 0x194]
0000000142cc16db  8b83a0000000         mov      eax, dword ptr [rbx + 0xa0]
0000000142cc16e1  89442430             mov      dword ptr [rsp + 0x30], eax
0000000142cc16e5  0fb783a8000000       movzx    eax, word ptr [rbx + 0xa8]
0000000142cc16ec  6689442434           mov      word ptr [rsp + 0x34], ax
0000000142cc16f1  0fb64320             movzx    eax, byte ptr [rbx + 0x20]
0000000142cc16f5  66894c2436           mov      word ptr [rsp + 0x36], cx
0000000142cc16fa  3c03                 cmp      al, 3
0000000142cc16fc  741a                 je       0x142cc1718
0000000142cc16fe  3c04                 cmp      al, 4
0000000142cc1700  7416                 je       0x142cc1718
0000000142cc1702  0fb783aa000000       movzx    eax, word ptr [rbx + 0xaa]
0000000142cc1709  668945e4             mov      word ptr [rbp - 0x1c], ax
0000000142cc170d  0fb783ac000000       movzx    eax, word ptr [rbx + 0xac]
0000000142cc1714  668945e6             mov      word ptr [rbp - 0x1a], ax
0000000142cc1718  0fb783ae000000       movzx    eax, word ptr [rbx + 0xae]
0000000142cc171f  488d4db0             lea      rcx, [rbp - 0x50]
0000000142cc1723  4c8b4618             mov      r8, qword ptr [rsi + 0x18]
0000000142cc1727  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000142cc172c  668945e8             mov      word ptr [rbp - 0x18], ax
0000000142cc1730  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000142cc1734  ffd0                 call     rax
0000000142cc1736  0f2845d0             movaps   xmm0, xmmword ptr [rbp - 0x30]
0000000142cc173a  8bf8                 mov      edi, eax
0000000142cc173c  410f1107             movups   xmmword ptr [r15], xmm0
0000000142cc1740  488b4e20             mov      rcx, qword ptr [rsi + 0x20]
0000000142cc1744  4885c9               test     rcx, rcx
0000000142cc1747  7450                 je       0x142cc1799
0000000142cc1749  0f284590             movaps   xmm0, xmmword ptr [rbp - 0x70]
0000000142cc174d  488d542440           lea      rdx, [rsp + 0x40]
0000000142cc1752  0f284da0             movaps   xmm1, xmmword ptr [rbp - 0x60]
0000000142cc1756  4883e980             sub      rcx, -0x80
0000000142cc175a  8b83a0000000         mov      eax, dword ptr [rbx + 0xa0]
0000000142cc1760  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc1765  0f2845c0             movaps   xmm0, xmmword ptr [rbp - 0x40]
0000000142cc1769  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142cc176e  0f284db0             movaps   xmm1, xmmword ptr [rbp - 0x50]
0000000142cc1772  894580               mov      dword ptr [rbp - 0x80], eax
0000000142cc1775  0fb783a8000000       movzx    eax, word ptr [rbx + 0xa8]
0000000142cc177c  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc1781  0f294c2470           movaps   xmmword ptr [rsp + 0x70], xmm1
0000000142cc1786  66894584             mov      word ptr [rbp - 0x7c], ax
0000000142cc178a  c7458801000000       mov      dword ptr [rbp - 0x78], 1
0000000142cc1791  897d8c               mov      dword ptr [rbp - 0x74], edi
0000000142cc1794  e8b7fcffff           call     0x142cc1450
0000000142cc1799  8bc7                 mov      eax, edi
0000000142cc179b  eb5b                 jmp      0x142cc17f8
0000000142cc179d  488b4e20             mov      rcx, qword ptr [rsi + 0x20]
0000000142cc17a1  4885c9               test     rcx, rcx
0000000142cc17a4  744d                 je       0x142cc17f3
0000000142cc17a6  48c7458802000000     mov      qword ptr [rbp - 0x78], 2
0000000142cc17ae  0f284590             movaps   xmm0, xmmword ptr [rbp - 0x70]
0000000142cc17b2  488d542440           lea      rdx, [rsp + 0x40]
0000000142cc17b7  8b83a0000000         mov      eax, dword ptr [rbx + 0xa0]
0000000142cc17bd  4883e980             sub      rcx, -0x80
0000000142cc17c1  0f284da0             movaps   xmm1, xmmword ptr [rbp - 0x60]
0000000142cc17c5  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc17ca  0f28052f322c00       movaps   xmm0, xmmword ptr [rip + 0x2c322f]
0000000142cc17d1  894580               mov      dword ptr [rbp - 0x80], eax
0000000142cc17d4  0fb783a8000000       movzx    eax, word ptr [rbx + 0xa8]
0000000142cc17db  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc17e0  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cc17e5  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142cc17ea  66894584             mov      word ptr [rbp - 0x7c], ax
0000000142cc17ee  e85dfcffff           call     0x142cc1450
0000000142cc17f3  b803000000           mov      eax, 3
0000000142cc17f8  488b4d00             mov      rcx, qword ptr [rbp]
0000000142cc17fc  4833cc               xor      rcx, rsp
0000000142cc17ff  e83c25a0ff           call     0x1426c3d40
0000000142cc1804  4881c418010000       add      rsp, 0x118
0000000142cc180b  415f                 pop      r15
0000000142cc180d  415e                 pop      r14
0000000142cc180f  5f                   pop      rdi
0000000142cc1810  5e                   pop      rsi
0000000142cc1811  5b                   pop      rbx
0000000142cc1812  5d                   pop      rbp
0000000142cc1813  c3                   ret      
