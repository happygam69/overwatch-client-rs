; 0x140650840..0x140650e9e linear .pdata disassembly
0000000140650840  4055                 push     rbp
0000000140650842  53                   push     rbx
0000000140650843  56                   push     rsi
0000000140650844  57                   push     rdi
0000000140650845  4156                 push     r14
0000000140650847  488dac2440ffffff     lea      rbp, [rsp - 0xc0]
000000014065084f  4881ecc0010000       sub      rsp, 0x1c0
0000000140650856  488b05e3564703       mov      rax, qword ptr [rip + 0x34756e3]
000000014065085d  4833c4               xor      rax, rsp
0000000140650860  488985a0000000       mov      qword ptr [rbp + 0xa0], rax
0000000140650867  488bd9               mov      rbx, rcx
000000014065086a  498bf1               mov      rsi, r9
000000014065086d  488d4d98             lea      rcx, [rbp - 0x68]
0000000140650871  458bf0               mov      r14d, r8d
0000000140650874  8bfa                 mov      edi, edx
0000000140650876  e805865601           call     0x141bb8e80
000000014065087b  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140650880  e8fb855601           call     0x141bb8e80
0000000140650885  488b9b20070000       mov      rbx, qword ptr [rbx + 0x720]
000000014065088c  8bc7                 mov      eax, edi
000000014065088e  2dca000300           sub      eax, 0x300ca
0000000140650893  740e                 je       0x1406508a3
0000000140650895  83e802               sub      eax, 2
0000000140650898  7409                 je       0x1406508a3
000000014065089a  83f801               cmp      eax, 1
000000014065089d  0f851a020000         jne      0x140650abd
00000001406508a3  4885db               test     rbx, rbx
00000001406508a6  0f8411020000         je       0x140650abd
00000001406508ac  48b8a94500000000e00d movabs   rax, 0xde00000000045a9
00000001406508b6  483bd8               cmp      rbx, rax
00000001406508b9  0f84fe010000         je       0x140650abd
00000001406508bf  8bd7                 mov      edx, edi
00000001406508c1  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406508c6  e845ebffff           call     0x14064f410
00000001406508cb  488bd0               mov      rdx, rax
00000001406508ce  488d4d98             lea      rcx, [rbp - 0x68]
00000001406508d2  e8b99e5601           call     0x141bba790
00000001406508d7  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406508dc  e8bf855601           call     0x141bb8ea0
00000001406508e1  4533c0               xor      r8d, r8d
00000001406508e4  488d4db8             lea      rcx, [rbp - 0x48]
00000001406508e8  8bd7                 mov      edx, edi
00000001406508ea  e801c26500           call     0x140cacaf0
00000001406508ef  488d4c2458           lea      rcx, [rsp + 0x58]
00000001406508f4  e887855601           call     0x141bb8e80
00000001406508f9  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000140650903  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014065090d  48030d64e63503       add      rcx, qword ptr [rip + 0x335e664]
0000000140650914  4833c8               xor      rcx, rax
0000000140650917  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000140650921  4803c8               add      rcx, rax
0000000140650924  741f                 je       0x140650945
0000000140650926  488b01               mov      rax, qword ptr [rcx]
0000000140650929  ff5068               call     qword ptr [rax + 0x68]
000000014065092c  84c0                 test     al, al
000000014065092e  7515                 jne      0x140650945
0000000140650930  41b801000000         mov      r8d, 1
0000000140650936  488d4c2438           lea      rcx, [rsp + 0x38]
000000014065093b  488bd3               mov      rdx, rbx
000000014065093e  e8ddbe4c01           call     0x141b1c820
0000000140650943  eb66                 jmp      0x1406509ab
0000000140650945  803d671f200300       cmp      byte ptr [rip + 0x3201f67], 0
000000014065094c  744c                 je       0x14065099a
000000014065094e  33c0                 xor      eax, eax
0000000140650950  f705561f2003ffffff00 test     dword ptr [rip + 0x3201f56], 0xffffff
000000014065095a  7637                 jbe      0x140650993
000000014065095c  4c8d05451f2003       lea      r8, [rip + 0x3201f45]
0000000140650963  0f1f4000             nop      dword ptr [rax]
0000000140650967  660f1f840000000000   nop      word ptr [rax + rax]
0000000140650970  8bc8                 mov      ecx, eax
0000000140650972  ffc0                 inc      eax
0000000140650974  4a8d1401             lea      rdx, [rcx + r8]
0000000140650978  83e107               and      ecx, 7
000000014065097b  420fb60c01           movzx    ecx, byte ptr [rcx + r8]
0000000140650980  304a0c               xor      byte ptr [rdx + 0xc], cl
0000000140650983  8b0d271f2003         mov      ecx, dword ptr [rip + 0x3201f27]
0000000140650989  81e1ffffff00         and      ecx, 0xffffff
000000014065098f  3bc1                 cmp      eax, ecx
0000000140650991  72dd                 jb       0x140650970
0000000140650993  c605191f200300       mov      byte ptr [rip + 0x3201f19], 0
000000014065099a  488d15131f2003       lea      rdx, [rip + 0x3201f13]
00000001406509a1  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406509a6  e895835601           call     0x141bb8d40
00000001406509ab  488bd0               mov      rdx, rax
00000001406509ae  488d4c2458           lea      rcx, [rsp + 0x58]
00000001406509b3  e8d89d5601           call     0x141bba790
00000001406509b8  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406509bd  e8de845601           call     0x141bb8ea0
00000001406509c2  488d4dd8             lea      rcx, [rbp - 0x28]
00000001406509c6  e8b5845601           call     0x141bb8e80
00000001406509cb  48beb84b00000000e00d movabs   rsi, 0xde0000000004bb8
00000001406509d5  483bde               cmp      rbx, rsi
00000001406509d8  744d                 je       0x140650a27
00000001406509da  48b8ae4500000000e00d movabs   rax, 0xde00000000045ae
00000001406509e4  483bd8               cmp      rbx, rax
00000001406509e7  743e                 je       0x140650a27
00000001406509e9  48b8d87500000000e00d movabs   rax, 0xde00000000075d8
00000001406509f3  483bd8               cmp      rbx, rax
00000001406509f6  742f                 je       0x140650a27
00000001406509f8  837dcc10             cmp      dword ptr [rbp - 0x34], 0x10
00000001406509fc  4c8d4db8             lea      r9, [rbp - 0x48]
0000000140650a00  4c8d442458           lea      r8, [rsp + 0x58]
0000000140650a05  4c0f474db8           cmova    r9, qword ptr [rbp - 0x48]
0000000140650a0a  488d15df6d9302       lea      rdx, [rip + 0x2936ddf]
0000000140650a11  837c246c10           cmp      dword ptr [rsp + 0x6c], 0x10
0000000140650a16  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650a1a  4c0f47442458         cmova    r8, qword ptr [rsp + 0x58]
0000000140650a20  e8ab8c5601           call     0x141bb96d0
0000000140650a25  eb0e                 jmp      0x140650a35
0000000140650a27  488d542458           lea      rdx, [rsp + 0x58]
0000000140650a2c  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650a30  e88b9b5601           call     0x141bba5c0
0000000140650a35  488d4c2458           lea      rcx, [rsp + 0x58]
0000000140650a3a  e861845601           call     0x141bb8ea0
0000000140650a3f  488d4db8             lea      rcx, [rbp - 0x48]
0000000140650a43  e858845601           call     0x141bb8ea0
0000000140650a48  488d55d8             lea      rdx, [rbp - 0x28]
0000000140650a4c  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140650a51  e83a9d5601           call     0x141bba790
0000000140650a56  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650a5a  e841845601           call     0x141bb8ea0
0000000140650a5f  483bde               cmp      rbx, rsi
0000000140650a62  0f8514010000         jne      0x140650b7c
0000000140650a68  837d8c10             cmp      dword ptr [rbp - 0x74], 0x10
0000000140650a6c  488d442478           lea      rax, [rsp + 0x78]
0000000140650a71  48b9630300000000400a movabs   rcx, 0xa40000000000363
0000000140650a7b  4c8d4d98             lea      r9, [rbp - 0x68]
0000000140650a7f  480f47442478         cmova    rax, qword ptr [rsp + 0x78]
0000000140650a85  48ba8d06000000004002 movabs   rdx, 0x24000000000068d
0000000140650a8f  837dac10             cmp      dword ptr [rbp - 0x54], 0x10
0000000140650a93  49b8610300000000400a movabs   r8, 0xa40000000000361
0000000140650a9d  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140650aa2  4c0f474d98           cmova    r9, qword ptr [rbp - 0x68]
0000000140650aa7  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000140650aac  488b0d5de95203       mov      rcx, qword ptr [rip + 0x352e95d]
0000000140650ab3  e8283af3ff           call     0x1405844e0
0000000140650ab8  e9b1030000           jmp      0x140650e6e
0000000140650abd  8bd7                 mov      edx, edi
0000000140650abf  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650ac4  e847e9ffff           call     0x14064f410
0000000140650ac9  488bd0               mov      rdx, rax
0000000140650acc  488d4d98             lea      rcx, [rbp - 0x68]
0000000140650ad0  e8bb9c5601           call     0x141bba790
0000000140650ad5  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650ada  e8c1835601           call     0x141bb8ea0
0000000140650adf  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
0000000140650ae9  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
0000000140650af3  48030d7ee43503       add      rcx, qword ptr [rip + 0x335e47e]
0000000140650afa  4833c8               xor      rcx, rax
0000000140650afd  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
0000000140650b07  4803c8               add      rcx, rax
0000000140650b0a  744d                 je       0x140650b59
0000000140650b0c  488b01               mov      rax, qword ptr [rcx]
0000000140650b0f  ff5068               call     qword ptr [rax + 0x68]
0000000140650b12  84c0                 test     al, al
0000000140650b14  7543                 jne      0x140650b59
0000000140650b16  33c0                 xor      eax, eax
0000000140650b18  4c8d0571112003       lea      r8, [rip + 0x3201171]
0000000140650b1f  8bc8                 mov      ecx, eax
0000000140650b21  498bd0               mov      rdx, r8
0000000140650b24  393a                 cmp      dword ptr [rdx], edi
0000000140650b26  0f84e4000000         je       0x140650c10
0000000140650b2c  48ffc1               inc      rcx
0000000140650b2f  4883c220             add      rdx, 0x20
0000000140650b33  4883f944             cmp      rcx, 0x44
0000000140650b37  72eb                 jb       0x140650b24
0000000140650b39  8bd7                 mov      edx, edi
0000000140650b3b  498bc8               mov      rcx, r8
0000000140650b3e  81e20000ffff         and      edx, 0xffff0000
0000000140650b44  3911                 cmp      dword ptr [rcx], edx
0000000140650b46  0f84af000000         je       0x140650bfb
0000000140650b4c  48ffc0               inc      rax
0000000140650b4f  4883c120             add      rcx, 0x20
0000000140650b53  4883f844             cmp      rax, 0x44
0000000140650b57  72eb                 jb       0x140650b44
0000000140650b59  488bd6               mov      rdx, rsi
0000000140650b5c  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650b60  e8db815601           call     0x141bb8d40
0000000140650b65  488d55d8             lea      rdx, [rbp - 0x28]
0000000140650b69  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140650b6e  e81d9c5601           call     0x141bba790
0000000140650b73  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650b77  e824835601           call     0x141bb8ea0
0000000140650b7c  81ffa9000100         cmp      edi, 0x100a9
0000000140650b82  0f85f2000000         jne      0x140650c7a
0000000140650b88  488b0d81e85203       mov      rcx, qword ptr [rip + 0x352e881]
0000000140650b8f  48ba310b000000004002 movabs   rdx, 0x240000000000b31
0000000140650b99  e8b238f3ff           call     0x140584450
0000000140650b9e  488b1d6be85203       mov      rbx, qword ptr [rip + 0x352e86b]
0000000140650ba5  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140650baa  e801061600           call     0x1407b11b0
0000000140650baf  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000140650bb6  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140650bc0  4803ca               add      rcx, rdx
0000000140650bc3  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650bcd  48c1c91f             ror      rcx, 0x1f
0000000140650bd1  0fb600               movzx    eax, byte ptr [rax]
0000000140650bd4  4833ca               xor      rcx, rdx
0000000140650bd7  48c1c929             ror      rcx, 0x29
0000000140650bdb  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140650be5  4803ca               add      rcx, rdx
0000000140650be8  ba05000000           mov      edx, 5
0000000140650bed  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140650bf1  e8aafc5900           call     0x140bf08a0
0000000140650bf6  e973020000           jmp      0x140650e6e
0000000140650bfb  48c1e005             shl      rax, 5
0000000140650bff  420f100400           movups   xmm0, xmmword ptr [rax + r8]
0000000140650c04  0f1145b8             movups   xmmword ptr [rbp - 0x48], xmm0
0000000140650c08  420f10440010         movups   xmm0, xmmword ptr [rax + r8 + 0x10]
0000000140650c0e  eb13                 jmp      0x140650c23
0000000140650c10  48c1e105             shl      rcx, 5
0000000140650c14  420f100401           movups   xmm0, xmmword ptr [rcx + r8]
0000000140650c19  0f1145b8             movups   xmmword ptr [rbp - 0x48], xmm0
0000000140650c1d  420f10440110         movups   xmm0, xmmword ptr [rcx + r8 + 0x10]
0000000140650c23  458bc6               mov      r8d, r14d
0000000140650c26  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650c2b  8bd7                 mov      edx, edi
0000000140650c2d  0f11442458           movups   xmmword ptr [rsp + 0x58], xmm0
0000000140650c32  e8b9be6500           call     0x140cacaf0
0000000140650c37  488bd6               mov      rdx, rsi
0000000140650c3a  488d4db8             lea      rcx, [rbp - 0x48]
0000000140650c3e  e8fd805601           call     0x141bb8d40
0000000140650c43  488b542458           mov      rdx, qword ptr [rsp + 0x58]
0000000140650c48  4c8d4db8             lea      r9, [rbp - 0x48]
0000000140650c4c  4c8d442438           lea      r8, [rsp + 0x38]
0000000140650c51  c744242001000000     mov      dword ptr [rsp + 0x20], 1
0000000140650c59  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650c5d  e80eb54c01           call     0x141b1c170
0000000140650c62  488d4db8             lea      rcx, [rbp - 0x48]
0000000140650c66  e835825601           call     0x141bb8ea0
0000000140650c6b  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650c70  e82b825601           call     0x141bb8ea0
0000000140650c75  e9ebfeffff           jmp      0x140650b65
0000000140650c7a  81ffaa000100         cmp      edi, 0x100aa
0000000140650c80  7573                 jne      0x140650cf5
0000000140650c82  488b0d87e75203       mov      rcx, qword ptr [rip + 0x352e787]
0000000140650c89  48ba3813000000004002 movabs   rdx, 0x240000000001338
0000000140650c93  e8b837f3ff           call     0x140584450
0000000140650c98  488b1d71e75203       mov      rbx, qword ptr [rip + 0x352e771]
0000000140650c9f  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140650ca4  e807051600           call     0x1407b11b0
0000000140650ca9  488b8b60010000       mov      rcx, qword ptr [rbx + 0x160]
0000000140650cb0  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140650cba  4803ca               add      rcx, rdx
0000000140650cbd  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650cc7  48c1c91f             ror      rcx, 0x1f
0000000140650ccb  0fb600               movzx    eax, byte ptr [rax]
0000000140650cce  4833ca               xor      rcx, rdx
0000000140650cd1  48c1c929             ror      rcx, 0x29
0000000140650cd5  48ba1452ddeea2e6a937 movabs   rdx, 0x37a9e6a2eedd5214
0000000140650cdf  4803ca               add      rcx, rdx
0000000140650ce2  ba06000000           mov      edx, 6
0000000140650ce7  488b0cc1             mov      rcx, qword ptr [rcx + rax*8]
0000000140650ceb  e8b0fb5900           call     0x140bf08a0
0000000140650cf0  e979010000           jmp      0x140650e6e
0000000140650cf5  8d875ffffeff         lea      eax, [rdi - 0x100a1]
0000000140650cfb  4c89bc24b8010000     mov      qword ptr [rsp + 0x1b8], r15
0000000140650d03  83f801               cmp      eax, 1
0000000140650d06  760d                 jbe      0x140650d15
0000000140650d08  81ffab000100         cmp      edi, 0x100ab
0000000140650d0e  7405                 je       0x140650d15
0000000140650d10  4532ff               xor      r15b, r15b
0000000140650d13  eb03                 jmp      0x140650d18
0000000140650d15  41b701               mov      r15b, 1
0000000140650d18  837d8c10             cmp      dword ptr [rbp - 0x74], 0x10
0000000140650d1c  4c8d742478           lea      r14, [rsp + 0x78]
0000000140650d21  488d7598             lea      rsi, [rbp - 0x68]
0000000140650d25  4c0f47742478         cmova    r14, qword ptr [rsp + 0x78]
0000000140650d2b  488d4df8             lea      rcx, [rbp - 8]
0000000140650d2f  837dac10             cmp      dword ptr [rbp - 0x54], 0x10
0000000140650d33  480f477598           cmova    rsi, qword ptr [rbp - 0x68]
0000000140650d38  e823e1ae01           call     0x14213ee60
0000000140650d3d  48ba1706000000004002 movabs   rdx, 0x240000000000617
0000000140650d47  488d4df8             lea      rcx, [rbp - 8]
0000000140650d4b  e8a0d51800           call     0x1407de2f0
0000000140650d50  488d4d20             lea      rcx, [rbp + 0x20]
0000000140650d54  e85732f3ff           call     0x140583fb0
0000000140650d59  48b9610300000000400a movabs   rcx, 0xa40000000000361
0000000140650d63  488bd6               mov      rdx, rsi
0000000140650d66  488908               mov      qword ptr [rax], rcx
0000000140650d69  488d4808             lea      rcx, [rax + 8]
0000000140650d6d  e83e062f01           call     0x1419413b0
0000000140650d72  488d4d20             lea      rcx, [rbp + 0x20]
0000000140650d76  e83532f3ff           call     0x140583fb0
0000000140650d7b  48b9630300000000400a movabs   rcx, 0xa40000000000363
0000000140650d85  498bd6               mov      rdx, r14
0000000140650d88  488908               mov      qword ptr [rax], rcx
0000000140650d8b  488d4808             lea      rcx, [rax + 8]
0000000140650d8f  e81c062f01           call     0x1419413b0
0000000140650d94  488d4d20             lea      rcx, [rbp + 0x20]
0000000140650d98  e81332f3ff           call     0x140583fb0
0000000140650d9d  48b93e0900000000400a movabs   rcx, 0xa4000000000093e
0000000140650da7  410fb6d7             movzx    edx, r15b
0000000140650dab  488908               mov      qword ptr [rax], rcx
0000000140650dae  488d4808             lea      rcx, [rax + 8]
0000000140650db2  e849fe2e01           call     0x141940c00
0000000140650db7  488b0d52e65203       mov      rcx, qword ptr [rip + 0x352e652]
0000000140650dbe  488b01               mov      rax, qword ptr [rcx]
0000000140650dc1  ff9050010000         call     qword ptr [rax + 0x150]
0000000140650dc7  4533c0               xor      r8d, r8d
0000000140650dca  488d55f8             lea      rdx, [rbp - 8]
0000000140650dce  488b08               mov      rcx, qword ptr [rax]
0000000140650dd1  4c8b4918             mov      r9, qword ptr [rcx + 0x18]
0000000140650dd5  488bc8               mov      rcx, rax
0000000140650dd8  41ffd1               call     r9
0000000140650ddb  488b1d2ee65203       mov      rbx, qword ptr [rip + 0x352e62e]
0000000140650de2  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140650de7  e8c4031600           call     0x1407b11b0
0000000140650dec  4c8b8360010000       mov      r8, qword ptr [rbx + 0x160]
0000000140650df3  48baa62f19e7c881a93f movabs   rdx, 0x3fa981c8e7192fa6
0000000140650dfd  4c03c2               add      r8, rdx
0000000140650e00  48ba8802583a33b48487 movabs   rdx, 0x8784b4333a580288
0000000140650e0a  49c1c81f             ror      r8, 0x1f
0000000140650e0e  0fb608               movzx    ecx, byte ptr [rax]
0000000140650e11  4c33c2               xor      r8, rdx
0000000140650e14  49c1c829             ror      r8, 0x29
0000000140650e18  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140650e22  4903c0               add      rax, r8
0000000140650e25  498bd6               mov      rdx, r14
0000000140650e28  488b3cc8             mov      rdi, qword ptr [rax + rcx*8]
0000000140650e2c  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140650e31  e80a7f5601           call     0x141bb8d40
0000000140650e36  488bd6               mov      rdx, rsi
0000000140650e39  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140650e3d  488bd8               mov      rbx, rax
0000000140650e40  e8fb7e5601           call     0x141bb8d40
0000000140650e45  4c8bcb               mov      r9, rbx
0000000140650e48  44887c2420           mov      byte ptr [rsp + 0x20], r15b
0000000140650e4d  4c8bc0               mov      r8, rax
0000000140650e50  ba03000000           mov      edx, 3
0000000140650e55  488bcf               mov      rcx, rdi
0000000140650e58  e8a3fa5900           call     0x140bf0900
0000000140650e5d  488d4df8             lea      rcx, [rbp - 8]
0000000140650e61  e84ae0ae01           call     0x14213eeb0
0000000140650e66  4c8bbc24b8010000     mov      r15, qword ptr [rsp + 0x1b8]
0000000140650e6e  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140650e73  e828805601           call     0x141bb8ea0
0000000140650e78  488d4d98             lea      rcx, [rbp - 0x68]
0000000140650e7c  e81f805601           call     0x141bb8ea0
0000000140650e81  488b8da0000000       mov      rcx, qword ptr [rbp + 0xa0]
0000000140650e88  4833cc               xor      rcx, rsp
0000000140650e8b  e8b02e0702           call     0x1426c3d40
0000000140650e90  4881c4c0010000       add      rsp, 0x1c0
0000000140650e97  415e                 pop      r14
0000000140650e99  5f                   pop      rdi
0000000140650e9a  5e                   pop      rsi
0000000140650e9b  5b                   pop      rbx
0000000140650e9c  5d                   pop      rbp
0000000140650e9d  c3                   ret      
