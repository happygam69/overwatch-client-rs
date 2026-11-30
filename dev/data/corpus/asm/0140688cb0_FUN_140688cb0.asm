; 0x140688cb0..0x140689251 linear .pdata disassembly
0000000140688cb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140688cb5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140688cba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140688cbf  57                   push     rdi
0000000140688cc0  4156                 push     r14
0000000140688cc2  4157                 push     r15
0000000140688cc4  4883ec20             sub      rsp, 0x20
0000000140688cc8  8b02                 mov      eax, dword ptr [rdx]
0000000140688cca  488bfa               mov      rdi, rdx
0000000140688ccd  8901                 mov      dword ptr [rcx], eax
0000000140688ccf  488bd9               mov      rbx, rcx
0000000140688cd2  8b4204               mov      eax, dword ptr [rdx + 4]
0000000140688cd5  894104               mov      dword ptr [rcx + 4], eax
0000000140688cd8  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140688cdb  894108               mov      dword ptr [rcx + 8], eax
0000000140688cde  8b420c               mov      eax, dword ptr [rdx + 0xc]
0000000140688ce1  89410c               mov      dword ptr [rcx + 0xc], eax
0000000140688ce4  8b4210               mov      eax, dword ptr [rdx + 0x10]
0000000140688ce7  894110               mov      dword ptr [rcx + 0x10], eax
0000000140688cea  8b4214               mov      eax, dword ptr [rdx + 0x14]
0000000140688ced  894114               mov      dword ptr [rcx + 0x14], eax
0000000140688cf0  8b4218               mov      eax, dword ptr [rdx + 0x18]
0000000140688cf3  894118               mov      dword ptr [rcx + 0x18], eax
0000000140688cf6  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140688cf9  89411c               mov      dword ptr [rcx + 0x1c], eax
0000000140688cfc  0fb64220             movzx    eax, byte ptr [rdx + 0x20]
0000000140688d00  884120               mov      byte ptr [rcx + 0x20], al
0000000140688d03  0fb64221             movzx    eax, byte ptr [rdx + 0x21]
0000000140688d07  884121               mov      byte ptr [rcx + 0x21], al
0000000140688d0a  0fb64222             movzx    eax, byte ptr [rdx + 0x22]
0000000140688d0e  884122               mov      byte ptr [rcx + 0x22], al
0000000140688d11  0fb64223             movzx    eax, byte ptr [rdx + 0x23]
0000000140688d15  884123               mov      byte ptr [rcx + 0x23], al
0000000140688d18  8b4224               mov      eax, dword ptr [rdx + 0x24]
0000000140688d1b  894124               mov      dword ptr [rcx + 0x24], eax
0000000140688d1e  8b4228               mov      eax, dword ptr [rdx + 0x28]
0000000140688d21  894128               mov      dword ptr [rcx + 0x28], eax
0000000140688d24  8b422c               mov      eax, dword ptr [rdx + 0x2c]
0000000140688d27  89412c               mov      dword ptr [rcx + 0x2c], eax
0000000140688d2a  8b4230               mov      eax, dword ptr [rdx + 0x30]
0000000140688d2d  894130               mov      dword ptr [rcx + 0x30], eax
0000000140688d30  8b4234               mov      eax, dword ptr [rdx + 0x34]
0000000140688d33  894134               mov      dword ptr [rcx + 0x34], eax
0000000140688d36  8b4238               mov      eax, dword ptr [rdx + 0x38]
0000000140688d39  894138               mov      dword ptr [rcx + 0x38], eax
0000000140688d3c  8b423c               mov      eax, dword ptr [rdx + 0x3c]
0000000140688d3f  89413c               mov      dword ptr [rcx + 0x3c], eax
0000000140688d42  0fb64240             movzx    eax, byte ptr [rdx + 0x40]
0000000140688d46  884140               mov      byte ptr [rcx + 0x40], al
0000000140688d49  0fb64241             movzx    eax, byte ptr [rdx + 0x41]
0000000140688d4d  884141               mov      byte ptr [rcx + 0x41], al
0000000140688d50  0fb74242             movzx    eax, word ptr [rdx + 0x42]
0000000140688d54  66894142             mov      word ptr [rcx + 0x42], ax
0000000140688d58  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000140688d5c  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000140688d60  0fb74260             movzx    eax, word ptr [rdx + 0x60]
0000000140688d64  66894160             mov      word ptr [rcx + 0x60], ax
0000000140688d68  0fb74262             movzx    eax, word ptr [rdx + 0x62]
0000000140688d6c  66894162             mov      word ptr [rcx + 0x62], ax
0000000140688d70  0fb74264             movzx    eax, word ptr [rdx + 0x64]
0000000140688d74  66894164             mov      word ptr [rcx + 0x64], ax
0000000140688d78  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
0000000140688d7c  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000140688d80  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
0000000140688d87  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000140688d8e  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
0000000140688d95  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
0000000140688d9c  8b82a0000000         mov      eax, dword ptr [rdx + 0xa0]
0000000140688da2  8981a0000000         mov      dword ptr [rcx + 0xa0], eax
0000000140688da8  8b82a4000000         mov      eax, dword ptr [rdx + 0xa4]
0000000140688dae  8981a4000000         mov      dword ptr [rcx + 0xa4], eax
0000000140688db4  0f1082b0000000       movups   xmm0, xmmword ptr [rdx + 0xb0]
0000000140688dbb  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000140688dc2  8b82c0000000         mov      eax, dword ptr [rdx + 0xc0]
0000000140688dc8  8981c0000000         mov      dword ptr [rcx + 0xc0], eax
0000000140688dce  8b82c4000000         mov      eax, dword ptr [rdx + 0xc4]
0000000140688dd4  8981c4000000         mov      dword ptr [rcx + 0xc4], eax
0000000140688dda  8b82c8000000         mov      eax, dword ptr [rdx + 0xc8]
0000000140688de0  8981c8000000         mov      dword ptr [rcx + 0xc8], eax
0000000140688de6  8b82cc000000         mov      eax, dword ptr [rdx + 0xcc]
0000000140688dec  8981cc000000         mov      dword ptr [rcx + 0xcc], eax
0000000140688df2  8b82d0000000         mov      eax, dword ptr [rdx + 0xd0]
0000000140688df8  8981d0000000         mov      dword ptr [rcx + 0xd0], eax
0000000140688dfe  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000140688e05  0f1181e0000000       movups   xmmword ptr [rcx + 0xe0], xmm0
0000000140688e0c  0fb682f0000000       movzx    eax, byte ptr [rdx + 0xf0]
0000000140688e13  8881f0000000         mov      byte ptr [rcx + 0xf0], al
0000000140688e19  f30f108200010000     movss    xmm0, dword ptr [rdx + 0x100]
0000000140688e21  f30f118100010000     movss    dword ptr [rcx + 0x100], xmm0
0000000140688e29  4c8db168010000       lea      r14, [rcx + 0x168]
0000000140688e30  0f108204010000       movups   xmm0, xmmword ptr [rdx + 0x104]
0000000140688e37  4533ff               xor      r15d, r15d
0000000140688e3a  0f118104010000       movups   xmmword ptr [rcx + 0x104], xmm0
0000000140688e41  f20f108a14010000     movsd    xmm1, qword ptr [rdx + 0x114]
0000000140688e49  f20f118914010000     movsd    qword ptr [rcx + 0x114], xmm1
0000000140688e51  8b821c010000         mov      eax, dword ptr [rdx + 0x11c]
0000000140688e57  89811c010000         mov      dword ptr [rcx + 0x11c], eax
0000000140688e5d  0f108220010000       movups   xmm0, xmmword ptr [rdx + 0x120]
0000000140688e64  0f118120010000       movups   xmmword ptr [rcx + 0x120], xmm0
0000000140688e6b  8b8230010000         mov      eax, dword ptr [rdx + 0x130]
0000000140688e71  898130010000         mov      dword ptr [rcx + 0x130], eax
0000000140688e77  8b8234010000         mov      eax, dword ptr [rdx + 0x134]
0000000140688e7d  898134010000         mov      dword ptr [rcx + 0x134], eax
0000000140688e83  8b8238010000         mov      eax, dword ptr [rdx + 0x138]
0000000140688e89  898138010000         mov      dword ptr [rcx + 0x138], eax
0000000140688e8f  8b823c010000         mov      eax, dword ptr [rdx + 0x13c]
0000000140688e95  89813c010000         mov      dword ptr [rcx + 0x13c], eax
0000000140688e9b  0fb68240010000       movzx    eax, byte ptr [rdx + 0x140]
0000000140688ea2  888140010000         mov      byte ptr [rcx + 0x140], al
0000000140688ea8  0fb68241010000       movzx    eax, byte ptr [rdx + 0x141]
0000000140688eaf  888141010000         mov      byte ptr [rcx + 0x141], al
0000000140688eb5  0f108250010000       movups   xmm0, xmmword ptr [rdx + 0x150]
0000000140688ebc  0f118150010000       movups   xmmword ptr [rcx + 0x150], xmm0
0000000140688ec3  0fb78260010000       movzx    eax, word ptr [rdx + 0x160]
0000000140688eca  66898160010000       mov      word ptr [rcx + 0x160], ax
0000000140688ed1  4d893e               mov      qword ptr [r14], r15
0000000140688ed4  4d897e08             mov      qword ptr [r14 + 8], r15
0000000140688ed8  4863aa70010000       movsxd   rbp, dword ptr [rdx + 0x170]
0000000140688edf  488bb268010000       mov      rsi, qword ptr [rdx + 0x168]
0000000140688ee6  85ed                 test     ebp, ebp
0000000140688ee8  7e0e                 jle      0x140688ef8
0000000140688eea  8bd5                 mov      edx, ebp
0000000140688eec  498bce               mov      rcx, r14
0000000140688eef  e80cdbf3ff           call     0x1405c6a00
0000000140688ef4  84c0                 test     al, al
0000000140688ef6  743e                 je       0x140688f36
0000000140688ef8  49635608             movsxd   rdx, dword ptr [r14 + 8]
0000000140688efc  488bc5               mov      rax, rbp
0000000140688eff  48c1e204             shl      rdx, 4
0000000140688f03  490316               add      rdx, qword ptr [r14]
0000000140688f06  48c1e004             shl      rax, 4
0000000140688f0a  4803c2               add      rax, rdx
0000000140688f0d  483bd0               cmp      rdx, rax
0000000140688f10  741e                 je       0x140688f30
0000000140688f12  482bf2               sub      rsi, rdx
0000000140688f15  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140688f20  0f100416             movups   xmm0, xmmword ptr [rsi + rdx]
0000000140688f24  0f1102               movups   xmmword ptr [rdx], xmm0
0000000140688f27  4883c210             add      rdx, 0x10
0000000140688f2b  483bd0               cmp      rdx, rax
0000000140688f2e  75f0                 jne      0x140688f20
0000000140688f30  01ab70010000         add      dword ptr [rbx + 0x170], ebp
0000000140688f36  8b8778010000         mov      eax, dword ptr [rdi + 0x178]
0000000140688f3c  4c8db3b0010000       lea      r14, [rbx + 0x1b0]
0000000140688f43  898378010000         mov      dword ptr [rbx + 0x178], eax
0000000140688f49  8b877c010000         mov      eax, dword ptr [rdi + 0x17c]
0000000140688f4f  89837c010000         mov      dword ptr [rbx + 0x17c], eax
0000000140688f55  8b8780010000         mov      eax, dword ptr [rdi + 0x180]
0000000140688f5b  898380010000         mov      dword ptr [rbx + 0x180], eax
0000000140688f61  8b8784010000         mov      eax, dword ptr [rdi + 0x184]
0000000140688f67  898384010000         mov      dword ptr [rbx + 0x184], eax
0000000140688f6d  8b8788010000         mov      eax, dword ptr [rdi + 0x188]
0000000140688f73  898388010000         mov      dword ptr [rbx + 0x188], eax
0000000140688f79  8b878c010000         mov      eax, dword ptr [rdi + 0x18c]
0000000140688f7f  89838c010000         mov      dword ptr [rbx + 0x18c], eax
0000000140688f85  0f108790010000       movups   xmm0, xmmword ptr [rdi + 0x190]
0000000140688f8c  0f118390010000       movups   xmmword ptr [rbx + 0x190], xmm0
0000000140688f93  8b87a0010000         mov      eax, dword ptr [rdi + 0x1a0]
0000000140688f99  8983a0010000         mov      dword ptr [rbx + 0x1a0], eax
0000000140688f9f  498d4610             lea      rax, [r14 + 0x10]
0000000140688fa3  498906               mov      qword ptr [r14], rax
0000000140688fa6  b803000080           mov      eax, 0x80000003
0000000140688fab  45897e08             mov      dword ptr [r14 + 8], r15d
0000000140688faf  0fbaf01f             btr      eax, 0x1f
0000000140688fb3  41c7460c03000080     mov      dword ptr [r14 + 0xc], 0x80000003
0000000140688fbb  4863afb8010000       movsxd   rbp, dword ptr [rdi + 0x1b8]
0000000140688fc2  488bb7b0010000       mov      rsi, qword ptr [rdi + 0x1b0]
0000000140688fc9  3be8                 cmp      ebp, eax
0000000140688fcb  7e0e                 jle      0x140688fdb
0000000140688fcd  8bd5                 mov      edx, ebp
0000000140688fcf  498bce               mov      rcx, r14
0000000140688fd2  e81944f2ff           call     0x1405ad3f0
0000000140688fd7  84c0                 test     al, al
0000000140688fd9  7446                 je       0x140689021
0000000140688fdb  49635608             movsxd   rdx, dword ptr [r14 + 8]
0000000140688fdf  488bcd               mov      rcx, rbp
0000000140688fe2  48c1e205             shl      rdx, 5
0000000140688fe6  490316               add      rdx, qword ptr [r14]
0000000140688fe9  48c1e105             shl      rcx, 5
0000000140688fed  4803ca               add      rcx, rdx
0000000140688ff0  483bd1               cmp      rdx, rcx
0000000140688ff3  7426                 je       0x14068901b
0000000140688ff5  482bd6               sub      rdx, rsi
0000000140688ff8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140689000  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000140689003  0f110416             movups   xmmword ptr [rsi + rdx], xmm0
0000000140689007  8b4610               mov      eax, dword ptr [rsi + 0x10]
000000014068900a  89441610             mov      dword ptr [rsi + rdx + 0x10], eax
000000014068900e  488d7620             lea      rsi, [rsi + 0x20]
0000000140689012  488d0432             lea      rax, [rdx + rsi]
0000000140689016  483bc1               cmp      rax, rcx
0000000140689019  75e5                 jne      0x140689000
000000014068901b  01abb8010000         add      dword ptr [rbx + 0x1b8], ebp
0000000140689021  8b8720020000         mov      eax, dword ptr [rdi + 0x220]
0000000140689027  488d8b28020000       lea      rcx, [rbx + 0x228]
000000014068902e  898320020000         mov      dword ptr [rbx + 0x220], eax
0000000140689034  488d4110             lea      rax, [rcx + 0x10]
0000000140689038  488901               mov      qword ptr [rcx], rax
000000014068903b  44897908             mov      dword ptr [rcx + 8], r15d
000000014068903f  c7410c03000080       mov      dword ptr [rcx + 0xc], 0x80000003
0000000140689046  4c8b8728020000       mov      r8, qword ptr [rdi + 0x228]
000000014068904d  8b9730020000         mov      edx, dword ptr [rdi + 0x230]
0000000140689053  e878e1efff           call     0x1405871d0
0000000140689058  488d8350020000       lea      rax, [rbx + 0x250]
000000014068905f  ba02000000           mov      edx, 2
0000000140689064  488d8f50020000       lea      rcx, [rdi + 0x250]
000000014068906b  0f1f440000           nop      dword ptr [rax + rax]
0000000140689070  488d8080000000       lea      rax, [rax + 0x80]
0000000140689077  0f1001               movups   xmm0, xmmword ptr [rcx]
000000014068907a  488d8980000000       lea      rcx, [rcx + 0x80]
0000000140689081  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000140689085  0f104990             movups   xmm1, xmmword ptr [rcx - 0x70]
0000000140689089  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
000000014068908d  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000140689091  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000140689095  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000140689099  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
000000014068909d  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
00000001406890a1  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
00000001406890a5  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
00000001406890a9  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
00000001406890ad  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
00000001406890b1  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
00000001406890b5  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
00000001406890b9  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
00000001406890bd  4883ea01             sub      rdx, 1
00000001406890c1  75ad                 jne      0x140689070
00000001406890c3  0f108750030000       movups   xmm0, xmmword ptr [rdi + 0x350]
00000001406890ca  0f118350030000       movups   xmmword ptr [rbx + 0x350], xmm0
00000001406890d1  0f108f60030000       movups   xmm1, xmmword ptr [rdi + 0x360]
00000001406890d8  0f118b60030000       movups   xmmword ptr [rbx + 0x360], xmm1
00000001406890df  0fb78770030000       movzx    eax, word ptr [rdi + 0x370]
00000001406890e6  66898370030000       mov      word ptr [rbx + 0x370], ax
00000001406890ed  0fb68772030000       movzx    eax, byte ptr [rdi + 0x372]
00000001406890f4  888372030000         mov      byte ptr [rbx + 0x372], al
00000001406890fa  0fb68773030000       movzx    eax, byte ptr [rdi + 0x373]
0000000140689101  888373030000         mov      byte ptr [rbx + 0x373], al
0000000140689107  0fb68774030000       movzx    eax, byte ptr [rdi + 0x374]
000000014068910e  888374030000         mov      byte ptr [rbx + 0x374], al
0000000140689114  0fb68775030000       movzx    eax, byte ptr [rdi + 0x375]
000000014068911b  888375030000         mov      byte ptr [rbx + 0x375], al
0000000140689121  0f108780030000       movups   xmm0, xmmword ptr [rdi + 0x380]
0000000140689128  0f118380030000       movups   xmmword ptr [rbx + 0x380], xmm0
000000014068912f  0f108f90030000       movups   xmm1, xmmword ptr [rdi + 0x390]
0000000140689136  0f118b90030000       movups   xmmword ptr [rbx + 0x390], xmm1
000000014068913d  0f1087a0030000       movups   xmm0, xmmword ptr [rdi + 0x3a0]
0000000140689144  0f1183a0030000       movups   xmmword ptr [rbx + 0x3a0], xmm0
000000014068914b  0f108fb0030000       movups   xmm1, xmmword ptr [rdi + 0x3b0]
0000000140689152  0f118bb0030000       movups   xmmword ptr [rbx + 0x3b0], xmm1
0000000140689159  f20f1087c0030000     movsd    xmm0, qword ptr [rdi + 0x3c0]
0000000140689161  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140689166  488b742450           mov      rsi, qword ptr [rsp + 0x50]
000000014068916b  f20f1183c0030000     movsd    qword ptr [rbx + 0x3c0], xmm0
0000000140689173  8b87c8030000         mov      eax, dword ptr [rdi + 0x3c8]
0000000140689179  8983c8030000         mov      dword ptr [rbx + 0x3c8], eax
000000014068917f  0f1087d0030000       movups   xmm0, xmmword ptr [rdi + 0x3d0]
0000000140689186  0f1183d0030000       movups   xmmword ptr [rbx + 0x3d0], xmm0
000000014068918d  f20f108fe0030000     movsd    xmm1, qword ptr [rdi + 0x3e0]
0000000140689195  f20f118be0030000     movsd    qword ptr [rbx + 0x3e0], xmm1
000000014068919d  f20f1087e8030000     movsd    xmm0, qword ptr [rdi + 0x3e8]
00000001406891a5  f20f1183e8030000     movsd    qword ptr [rbx + 0x3e8], xmm0
00000001406891ad  0f1087f0030000       movups   xmm0, xmmword ptr [rdi + 0x3f0]
00000001406891b4  0f1183f0030000       movups   xmmword ptr [rbx + 0x3f0], xmm0
00000001406891bb  0f108f00040000       movups   xmm1, xmmword ptr [rdi + 0x400]
00000001406891c2  0f118b00040000       movups   xmmword ptr [rbx + 0x400], xmm1
00000001406891c9  0f108710040000       movups   xmm0, xmmword ptr [rdi + 0x410]
00000001406891d0  0f118310040000       movups   xmmword ptr [rbx + 0x410], xmm0
00000001406891d7  0f108f20040000       movups   xmm1, xmmword ptr [rdi + 0x420]
00000001406891de  0f118b20040000       movups   xmmword ptr [rbx + 0x420], xmm1
00000001406891e5  0f108730040000       movups   xmm0, xmmword ptr [rdi + 0x430]
00000001406891ec  0f118330040000       movups   xmmword ptr [rbx + 0x430], xmm0
00000001406891f3  0f108740040000       movups   xmm0, xmmword ptr [rdi + 0x440]
00000001406891fa  0f118340040000       movups   xmmword ptr [rbx + 0x440], xmm0
0000000140689201  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
0000000140689207  898350040000         mov      dword ptr [rbx + 0x450], eax
000000014068920d  8b8754040000         mov      eax, dword ptr [rdi + 0x454]
0000000140689213  898354040000         mov      dword ptr [rbx + 0x454], eax
0000000140689219  488b8758040000       mov      rax, qword ptr [rdi + 0x458]
0000000140689220  48898358040000       mov      qword ptr [rbx + 0x458], rax
0000000140689227  8b8760040000         mov      eax, dword ptr [rdi + 0x460]
000000014068922d  898360040000         mov      dword ptr [rbx + 0x460], eax
0000000140689233  8b8764040000         mov      eax, dword ptr [rdi + 0x464]
0000000140689239  898364040000         mov      dword ptr [rbx + 0x464], eax
000000014068923f  488bc3               mov      rax, rbx
0000000140689242  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140689247  4883c420             add      rsp, 0x20
000000014068924b  415f                 pop      r15
000000014068924d  415e                 pop      r14
000000014068924f  5f                   pop      rdi
0000000140689250  c3                   ret      
