; 0x140652e70..0x140653332 linear .pdata disassembly
0000000140652e70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140652e75  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140652e7a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140652e7f  57                   push     rdi
0000000140652e80  4883ec20             sub      rsp, 0x20
0000000140652e84  8b02                 mov      eax, dword ptr [rdx]
0000000140652e86  488bfa               mov      rdi, rdx
0000000140652e89  8901                 mov      dword ptr [rcx], eax
0000000140652e8b  488bd9               mov      rbx, rcx
0000000140652e8e  8b4204               mov      eax, dword ptr [rdx + 4]
0000000140652e91  894104               mov      dword ptr [rcx + 4], eax
0000000140652e94  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140652e97  894108               mov      dword ptr [rcx + 8], eax
0000000140652e9a  8b420c               mov      eax, dword ptr [rdx + 0xc]
0000000140652e9d  89410c               mov      dword ptr [rcx + 0xc], eax
0000000140652ea0  8b4210               mov      eax, dword ptr [rdx + 0x10]
0000000140652ea3  894110               mov      dword ptr [rcx + 0x10], eax
0000000140652ea6  8b4214               mov      eax, dword ptr [rdx + 0x14]
0000000140652ea9  894114               mov      dword ptr [rcx + 0x14], eax
0000000140652eac  8b4218               mov      eax, dword ptr [rdx + 0x18]
0000000140652eaf  894118               mov      dword ptr [rcx + 0x18], eax
0000000140652eb2  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140652eb5  89411c               mov      dword ptr [rcx + 0x1c], eax
0000000140652eb8  0fb64220             movzx    eax, byte ptr [rdx + 0x20]
0000000140652ebc  884120               mov      byte ptr [rcx + 0x20], al
0000000140652ebf  0fb64221             movzx    eax, byte ptr [rdx + 0x21]
0000000140652ec3  884121               mov      byte ptr [rcx + 0x21], al
0000000140652ec6  0fb64222             movzx    eax, byte ptr [rdx + 0x22]
0000000140652eca  884122               mov      byte ptr [rcx + 0x22], al
0000000140652ecd  0fb64223             movzx    eax, byte ptr [rdx + 0x23]
0000000140652ed1  884123               mov      byte ptr [rcx + 0x23], al
0000000140652ed4  8b4224               mov      eax, dword ptr [rdx + 0x24]
0000000140652ed7  894124               mov      dword ptr [rcx + 0x24], eax
0000000140652eda  8b4228               mov      eax, dword ptr [rdx + 0x28]
0000000140652edd  894128               mov      dword ptr [rcx + 0x28], eax
0000000140652ee0  8b422c               mov      eax, dword ptr [rdx + 0x2c]
0000000140652ee3  89412c               mov      dword ptr [rcx + 0x2c], eax
0000000140652ee6  8b4230               mov      eax, dword ptr [rdx + 0x30]
0000000140652ee9  894130               mov      dword ptr [rcx + 0x30], eax
0000000140652eec  8b4234               mov      eax, dword ptr [rdx + 0x34]
0000000140652eef  894134               mov      dword ptr [rcx + 0x34], eax
0000000140652ef2  8b4238               mov      eax, dword ptr [rdx + 0x38]
0000000140652ef5  894138               mov      dword ptr [rcx + 0x38], eax
0000000140652ef8  8b423c               mov      eax, dword ptr [rdx + 0x3c]
0000000140652efb  89413c               mov      dword ptr [rcx + 0x3c], eax
0000000140652efe  0fb64240             movzx    eax, byte ptr [rdx + 0x40]
0000000140652f02  884140               mov      byte ptr [rcx + 0x40], al
0000000140652f05  0fb64241             movzx    eax, byte ptr [rdx + 0x41]
0000000140652f09  884141               mov      byte ptr [rcx + 0x41], al
0000000140652f0c  0fb74242             movzx    eax, word ptr [rdx + 0x42]
0000000140652f10  66894142             mov      word ptr [rcx + 0x42], ax
0000000140652f14  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
0000000140652f18  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
0000000140652f1c  0fb74260             movzx    eax, word ptr [rdx + 0x60]
0000000140652f20  66894160             mov      word ptr [rcx + 0x60], ax
0000000140652f24  0fb74262             movzx    eax, word ptr [rdx + 0x62]
0000000140652f28  66894162             mov      word ptr [rcx + 0x62], ax
0000000140652f2c  0fb74264             movzx    eax, word ptr [rdx + 0x64]
0000000140652f30  66894164             mov      word ptr [rcx + 0x64], ax
0000000140652f34  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
0000000140652f38  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
0000000140652f3c  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
0000000140652f43  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
0000000140652f4a  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
0000000140652f51  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
0000000140652f58  8b82a0000000         mov      eax, dword ptr [rdx + 0xa0]
0000000140652f5e  8981a0000000         mov      dword ptr [rcx + 0xa0], eax
0000000140652f64  8b82a4000000         mov      eax, dword ptr [rdx + 0xa4]
0000000140652f6a  8981a4000000         mov      dword ptr [rcx + 0xa4], eax
0000000140652f70  0f1082b0000000       movups   xmm0, xmmword ptr [rdx + 0xb0]
0000000140652f77  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000140652f7e  8b82c0000000         mov      eax, dword ptr [rdx + 0xc0]
0000000140652f84  8981c0000000         mov      dword ptr [rcx + 0xc0], eax
0000000140652f8a  8b82c4000000         mov      eax, dword ptr [rdx + 0xc4]
0000000140652f90  8981c4000000         mov      dword ptr [rcx + 0xc4], eax
0000000140652f96  8b82c8000000         mov      eax, dword ptr [rdx + 0xc8]
0000000140652f9c  8981c8000000         mov      dword ptr [rcx + 0xc8], eax
0000000140652fa2  8b82cc000000         mov      eax, dword ptr [rdx + 0xcc]
0000000140652fa8  8981cc000000         mov      dword ptr [rcx + 0xcc], eax
0000000140652fae  8b82d0000000         mov      eax, dword ptr [rdx + 0xd0]
0000000140652fb4  8981d0000000         mov      dword ptr [rcx + 0xd0], eax
0000000140652fba  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000140652fc1  0f1181e0000000       movups   xmmword ptr [rcx + 0xe0], xmm0
0000000140652fc8  0fb682f0000000       movzx    eax, byte ptr [rdx + 0xf0]
0000000140652fcf  8881f0000000         mov      byte ptr [rcx + 0xf0], al
0000000140652fd5  f30f108200010000     movss    xmm0, dword ptr [rdx + 0x100]
0000000140652fdd  f30f118100010000     movss    dword ptr [rcx + 0x100], xmm0
0000000140652fe5  0f108204010000       movups   xmm0, xmmword ptr [rdx + 0x104]
0000000140652fec  0f118104010000       movups   xmmword ptr [rcx + 0x104], xmm0
0000000140652ff3  f20f108a14010000     movsd    xmm1, qword ptr [rdx + 0x114]
0000000140652ffb  f20f118914010000     movsd    qword ptr [rcx + 0x114], xmm1
0000000140653003  8b821c010000         mov      eax, dword ptr [rdx + 0x11c]
0000000140653009  89811c010000         mov      dword ptr [rcx + 0x11c], eax
000000014065300f  0f108220010000       movups   xmm0, xmmword ptr [rdx + 0x120]
0000000140653016  0f118120010000       movups   xmmword ptr [rcx + 0x120], xmm0
000000014065301d  8b8230010000         mov      eax, dword ptr [rdx + 0x130]
0000000140653023  898130010000         mov      dword ptr [rcx + 0x130], eax
0000000140653029  8b8234010000         mov      eax, dword ptr [rdx + 0x134]
000000014065302f  898134010000         mov      dword ptr [rcx + 0x134], eax
0000000140653035  8b8238010000         mov      eax, dword ptr [rdx + 0x138]
000000014065303b  898138010000         mov      dword ptr [rcx + 0x138], eax
0000000140653041  8b823c010000         mov      eax, dword ptr [rdx + 0x13c]
0000000140653047  89813c010000         mov      dword ptr [rcx + 0x13c], eax
000000014065304d  0fb68240010000       movzx    eax, byte ptr [rdx + 0x140]
0000000140653054  888140010000         mov      byte ptr [rcx + 0x140], al
000000014065305a  0fb68241010000       movzx    eax, byte ptr [rdx + 0x141]
0000000140653061  888141010000         mov      byte ptr [rcx + 0x141], al
0000000140653067  0f108250010000       movups   xmm0, xmmword ptr [rdx + 0x150]
000000014065306e  0f118150010000       movups   xmmword ptr [rcx + 0x150], xmm0
0000000140653075  0fb78260010000       movzx    eax, word ptr [rdx + 0x160]
000000014065307c  4881c268010000       add      rdx, 0x168
0000000140653083  66898160010000       mov      word ptr [rcx + 0x160], ax
000000014065308a  4881c168010000       add      rcx, 0x168
0000000140653091  483bca               cmp      rcx, rdx
0000000140653094  740b                 je       0x1406530a1
0000000140653096  4c8b02               mov      r8, qword ptr [rdx]
0000000140653099  8b5208               mov      edx, dword ptr [rdx + 8]
000000014065309c  e8bf110000           call     0x140654260
00000001406530a1  8b8778010000         mov      eax, dword ptr [rdi + 0x178]
00000001406530a7  488db7b0010000       lea      rsi, [rdi + 0x1b0]
00000001406530ae  898378010000         mov      dword ptr [rbx + 0x178], eax
00000001406530b4  488dabb0010000       lea      rbp, [rbx + 0x1b0]
00000001406530bb  8b877c010000         mov      eax, dword ptr [rdi + 0x17c]
00000001406530c1  89837c010000         mov      dword ptr [rbx + 0x17c], eax
00000001406530c7  8b8780010000         mov      eax, dword ptr [rdi + 0x180]
00000001406530cd  898380010000         mov      dword ptr [rbx + 0x180], eax
00000001406530d3  8b8784010000         mov      eax, dword ptr [rdi + 0x184]
00000001406530d9  898384010000         mov      dword ptr [rbx + 0x184], eax
00000001406530df  8b8788010000         mov      eax, dword ptr [rdi + 0x188]
00000001406530e5  898388010000         mov      dword ptr [rbx + 0x188], eax
00000001406530eb  8b878c010000         mov      eax, dword ptr [rdi + 0x18c]
00000001406530f1  89838c010000         mov      dword ptr [rbx + 0x18c], eax
00000001406530f7  0f108790010000       movups   xmm0, xmmword ptr [rdi + 0x190]
00000001406530fe  0f118390010000       movups   xmmword ptr [rbx + 0x190], xmm0
0000000140653105  8b87a0010000         mov      eax, dword ptr [rdi + 0x1a0]
000000014065310b  8983a0010000         mov      dword ptr [rbx + 0x1a0], eax
0000000140653111  483bee               cmp      rbp, rsi
0000000140653114  740e                 je       0x140653124
0000000140653116  4c8b06               mov      r8, qword ptr [rsi]
0000000140653119  488bcd               mov      rcx, rbp
000000014065311c  8b5608               mov      edx, dword ptr [rsi + 8]
000000014065311f  e84c0f0000           call     0x140654070
0000000140653124  8b4670               mov      eax, dword ptr [rsi + 0x70]
0000000140653127  488d5678             lea      rdx, [rsi + 0x78]
000000014065312b  488d4d78             lea      rcx, [rbp + 0x78]
000000014065312f  894570               mov      dword ptr [rbp + 0x70], eax
0000000140653132  483bca               cmp      rcx, rdx
0000000140653135  740b                 je       0x140653142
0000000140653137  4c8b02               mov      r8, qword ptr [rdx]
000000014065313a  8b5208               mov      edx, dword ptr [rdx + 8]
000000014065313d  e85e48f3ff           call     0x1405879a0
0000000140653142  488d8350020000       lea      rax, [rbx + 0x250]
0000000140653149  ba02000000           mov      edx, 2
000000014065314e  488d8f50020000       lea      rcx, [rdi + 0x250]
0000000140653155  488d8080000000       lea      rax, [rax + 0x80]
000000014065315c  0f1001               movups   xmm0, xmmword ptr [rcx]
000000014065315f  488d8980000000       lea      rcx, [rcx + 0x80]
0000000140653166  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
000000014065316a  0f104990             movups   xmm1, xmmword ptr [rcx - 0x70]
000000014065316e  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000140653172  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000140653176  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
000000014065317a  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
000000014065317e  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000140653182  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000140653186  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
000000014065318a  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
000000014065318e  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000140653192  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000140653196  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
000000014065319a  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
000000014065319e  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
00000001406531a2  4883ea01             sub      rdx, 1
00000001406531a6  75ad                 jne      0x140653155
00000001406531a8  0f108750030000       movups   xmm0, xmmword ptr [rdi + 0x350]
00000001406531af  0f118350030000       movups   xmmword ptr [rbx + 0x350], xmm0
00000001406531b6  0f108f60030000       movups   xmm1, xmmword ptr [rdi + 0x360]
00000001406531bd  0f118b60030000       movups   xmmword ptr [rbx + 0x360], xmm1
00000001406531c4  0fb78770030000       movzx    eax, word ptr [rdi + 0x370]
00000001406531cb  66898370030000       mov      word ptr [rbx + 0x370], ax
00000001406531d2  0fb68772030000       movzx    eax, byte ptr [rdi + 0x372]
00000001406531d9  888372030000         mov      byte ptr [rbx + 0x372], al
00000001406531df  0fb68773030000       movzx    eax, byte ptr [rdi + 0x373]
00000001406531e6  888373030000         mov      byte ptr [rbx + 0x373], al
00000001406531ec  0fb68774030000       movzx    eax, byte ptr [rdi + 0x374]
00000001406531f3  888374030000         mov      byte ptr [rbx + 0x374], al
00000001406531f9  0fb68775030000       movzx    eax, byte ptr [rdi + 0x375]
0000000140653200  888375030000         mov      byte ptr [rbx + 0x375], al
0000000140653206  0f108780030000       movups   xmm0, xmmword ptr [rdi + 0x380]
000000014065320d  0f118380030000       movups   xmmword ptr [rbx + 0x380], xmm0
0000000140653214  0f108f90030000       movups   xmm1, xmmword ptr [rdi + 0x390]
000000014065321b  0f118b90030000       movups   xmmword ptr [rbx + 0x390], xmm1
0000000140653222  0f1087a0030000       movups   xmm0, xmmword ptr [rdi + 0x3a0]
0000000140653229  0f1183a0030000       movups   xmmword ptr [rbx + 0x3a0], xmm0
0000000140653230  0f108fb0030000       movups   xmm1, xmmword ptr [rdi + 0x3b0]
0000000140653237  0f118bb0030000       movups   xmmword ptr [rbx + 0x3b0], xmm1
000000014065323e  f20f1087c0030000     movsd    xmm0, qword ptr [rdi + 0x3c0]
0000000140653246  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
000000014065324b  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140653250  f20f1183c0030000     movsd    qword ptr [rbx + 0x3c0], xmm0
0000000140653258  8b87c8030000         mov      eax, dword ptr [rdi + 0x3c8]
000000014065325e  8983c8030000         mov      dword ptr [rbx + 0x3c8], eax
0000000140653264  0f1087d0030000       movups   xmm0, xmmword ptr [rdi + 0x3d0]
000000014065326b  0f1183d0030000       movups   xmmword ptr [rbx + 0x3d0], xmm0
0000000140653272  f20f108fe0030000     movsd    xmm1, qword ptr [rdi + 0x3e0]
000000014065327a  f20f118be0030000     movsd    qword ptr [rbx + 0x3e0], xmm1
0000000140653282  f20f1087e8030000     movsd    xmm0, qword ptr [rdi + 0x3e8]
000000014065328a  f20f1183e8030000     movsd    qword ptr [rbx + 0x3e8], xmm0
0000000140653292  0f1087f0030000       movups   xmm0, xmmword ptr [rdi + 0x3f0]
0000000140653299  0f1183f0030000       movups   xmmword ptr [rbx + 0x3f0], xmm0
00000001406532a0  0f108f00040000       movups   xmm1, xmmword ptr [rdi + 0x400]
00000001406532a7  0f118b00040000       movups   xmmword ptr [rbx + 0x400], xmm1
00000001406532ae  0f108710040000       movups   xmm0, xmmword ptr [rdi + 0x410]
00000001406532b5  0f118310040000       movups   xmmword ptr [rbx + 0x410], xmm0
00000001406532bc  0f108f20040000       movups   xmm1, xmmword ptr [rdi + 0x420]
00000001406532c3  0f118b20040000       movups   xmmword ptr [rbx + 0x420], xmm1
00000001406532ca  0f108730040000       movups   xmm0, xmmword ptr [rdi + 0x430]
00000001406532d1  0f118330040000       movups   xmmword ptr [rbx + 0x430], xmm0
00000001406532d8  0f108740040000       movups   xmm0, xmmword ptr [rdi + 0x440]
00000001406532df  0f118340040000       movups   xmmword ptr [rbx + 0x440], xmm0
00000001406532e6  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
00000001406532ec  898350040000         mov      dword ptr [rbx + 0x450], eax
00000001406532f2  8b8754040000         mov      eax, dword ptr [rdi + 0x454]
00000001406532f8  898354040000         mov      dword ptr [rbx + 0x454], eax
00000001406532fe  488b8758040000       mov      rax, qword ptr [rdi + 0x458]
0000000140653305  48898358040000       mov      qword ptr [rbx + 0x458], rax
000000014065330c  8b8760040000         mov      eax, dword ptr [rdi + 0x460]
0000000140653312  898360040000         mov      dword ptr [rbx + 0x460], eax
0000000140653318  8b8764040000         mov      eax, dword ptr [rdi + 0x464]
000000014065331e  898364040000         mov      dword ptr [rbx + 0x464], eax
0000000140653324  488bc3               mov      rax, rbx
0000000140653327  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014065332c  4883c420             add      rsp, 0x20
0000000140653330  5f                   pop      rdi
0000000140653331  c3                   ret      
