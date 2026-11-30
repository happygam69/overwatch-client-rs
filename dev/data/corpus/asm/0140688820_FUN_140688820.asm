; 0x140688820..0x140688ca3 linear .pdata disassembly
0000000140688820  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140688825  57                   push     rdi
0000000140688826  4883ec20             sub      rsp, 0x20
000000014068882a  8b02                 mov      eax, dword ptr [rdx]
000000014068882c  488bfa               mov      rdi, rdx
000000014068882f  8901                 mov      dword ptr [rcx], eax
0000000140688831  488bd9               mov      rbx, rcx
0000000140688834  8b4204               mov      eax, dword ptr [rdx + 4]
0000000140688837  894104               mov      dword ptr [rcx + 4], eax
000000014068883a  8b4208               mov      eax, dword ptr [rdx + 8]
000000014068883d  894108               mov      dword ptr [rcx + 8], eax
0000000140688840  8b420c               mov      eax, dword ptr [rdx + 0xc]
0000000140688843  89410c               mov      dword ptr [rcx + 0xc], eax
0000000140688846  8b4210               mov      eax, dword ptr [rdx + 0x10]
0000000140688849  894110               mov      dword ptr [rcx + 0x10], eax
000000014068884c  8b4214               mov      eax, dword ptr [rdx + 0x14]
000000014068884f  894114               mov      dword ptr [rcx + 0x14], eax
0000000140688852  8b4218               mov      eax, dword ptr [rdx + 0x18]
0000000140688855  894118               mov      dword ptr [rcx + 0x18], eax
0000000140688858  8b421c               mov      eax, dword ptr [rdx + 0x1c]
000000014068885b  89411c               mov      dword ptr [rcx + 0x1c], eax
000000014068885e  0fb64220             movzx    eax, byte ptr [rdx + 0x20]
0000000140688862  884120               mov      byte ptr [rcx + 0x20], al
0000000140688865  0fb64221             movzx    eax, byte ptr [rdx + 0x21]
0000000140688869  884121               mov      byte ptr [rcx + 0x21], al
000000014068886c  0fb64222             movzx    eax, byte ptr [rdx + 0x22]
0000000140688870  884122               mov      byte ptr [rcx + 0x22], al
0000000140688873  0fb64223             movzx    eax, byte ptr [rdx + 0x23]
0000000140688877  884123               mov      byte ptr [rcx + 0x23], al
000000014068887a  8b4224               mov      eax, dword ptr [rdx + 0x24]
000000014068887d  894124               mov      dword ptr [rcx + 0x24], eax
0000000140688880  8b4228               mov      eax, dword ptr [rdx + 0x28]
0000000140688883  894128               mov      dword ptr [rcx + 0x28], eax
0000000140688886  8b422c               mov      eax, dword ptr [rdx + 0x2c]
0000000140688889  89412c               mov      dword ptr [rcx + 0x2c], eax
000000014068888c  8b4230               mov      eax, dword ptr [rdx + 0x30]
000000014068888f  894130               mov      dword ptr [rcx + 0x30], eax
0000000140688892  8b4234               mov      eax, dword ptr [rdx + 0x34]
0000000140688895  894134               mov      dword ptr [rcx + 0x34], eax
0000000140688898  8b4238               mov      eax, dword ptr [rdx + 0x38]
000000014068889b  894138               mov      dword ptr [rcx + 0x38], eax
000000014068889e  8b423c               mov      eax, dword ptr [rdx + 0x3c]
00000001406888a1  89413c               mov      dword ptr [rcx + 0x3c], eax
00000001406888a4  0fb64240             movzx    eax, byte ptr [rdx + 0x40]
00000001406888a8  884140               mov      byte ptr [rcx + 0x40], al
00000001406888ab  0fb64241             movzx    eax, byte ptr [rdx + 0x41]
00000001406888af  884141               mov      byte ptr [rcx + 0x41], al
00000001406888b2  0fb74242             movzx    eax, word ptr [rdx + 0x42]
00000001406888b6  66894142             mov      word ptr [rcx + 0x42], ax
00000001406888ba  0f104250             movups   xmm0, xmmword ptr [rdx + 0x50]
00000001406888be  0f114150             movups   xmmword ptr [rcx + 0x50], xmm0
00000001406888c2  0fb74260             movzx    eax, word ptr [rdx + 0x60]
00000001406888c6  66894160             mov      word ptr [rcx + 0x60], ax
00000001406888ca  0fb74262             movzx    eax, word ptr [rdx + 0x62]
00000001406888ce  66894162             mov      word ptr [rcx + 0x62], ax
00000001406888d2  0fb74264             movzx    eax, word ptr [rdx + 0x64]
00000001406888d6  66894164             mov      word ptr [rcx + 0x64], ax
00000001406888da  0f104270             movups   xmm0, xmmword ptr [rdx + 0x70]
00000001406888de  0f114170             movups   xmmword ptr [rcx + 0x70], xmm0
00000001406888e2  0f108a80000000       movups   xmm1, xmmword ptr [rdx + 0x80]
00000001406888e9  0f118980000000       movups   xmmword ptr [rcx + 0x80], xmm1
00000001406888f0  0f108290000000       movups   xmm0, xmmword ptr [rdx + 0x90]
00000001406888f7  0f118190000000       movups   xmmword ptr [rcx + 0x90], xmm0
00000001406888fe  8b82a0000000         mov      eax, dword ptr [rdx + 0xa0]
0000000140688904  8981a0000000         mov      dword ptr [rcx + 0xa0], eax
000000014068890a  8b82a4000000         mov      eax, dword ptr [rdx + 0xa4]
0000000140688910  8981a4000000         mov      dword ptr [rcx + 0xa4], eax
0000000140688916  0f1082b0000000       movups   xmm0, xmmword ptr [rdx + 0xb0]
000000014068891d  0f1181b0000000       movups   xmmword ptr [rcx + 0xb0], xmm0
0000000140688924  8b82c0000000         mov      eax, dword ptr [rdx + 0xc0]
000000014068892a  8981c0000000         mov      dword ptr [rcx + 0xc0], eax
0000000140688930  8b82c4000000         mov      eax, dword ptr [rdx + 0xc4]
0000000140688936  8981c4000000         mov      dword ptr [rcx + 0xc4], eax
000000014068893c  8b82c8000000         mov      eax, dword ptr [rdx + 0xc8]
0000000140688942  8981c8000000         mov      dword ptr [rcx + 0xc8], eax
0000000140688948  8b82cc000000         mov      eax, dword ptr [rdx + 0xcc]
000000014068894e  8981cc000000         mov      dword ptr [rcx + 0xcc], eax
0000000140688954  8b82d0000000         mov      eax, dword ptr [rdx + 0xd0]
000000014068895a  8981d0000000         mov      dword ptr [rcx + 0xd0], eax
0000000140688960  0f1082e0000000       movups   xmm0, xmmword ptr [rdx + 0xe0]
0000000140688967  0f1181e0000000       movups   xmmword ptr [rcx + 0xe0], xmm0
000000014068896e  0fb682f0000000       movzx    eax, byte ptr [rdx + 0xf0]
0000000140688975  8881f0000000         mov      byte ptr [rcx + 0xf0], al
000000014068897b  f30f108200010000     movss    xmm0, dword ptr [rdx + 0x100]
0000000140688983  f30f118100010000     movss    dword ptr [rcx + 0x100], xmm0
000000014068898b  0f108204010000       movups   xmm0, xmmword ptr [rdx + 0x104]
0000000140688992  0f118104010000       movups   xmmword ptr [rcx + 0x104], xmm0
0000000140688999  f20f108a14010000     movsd    xmm1, qword ptr [rdx + 0x114]
00000001406889a1  f20f118914010000     movsd    qword ptr [rcx + 0x114], xmm1
00000001406889a9  8b821c010000         mov      eax, dword ptr [rdx + 0x11c]
00000001406889af  89811c010000         mov      dword ptr [rcx + 0x11c], eax
00000001406889b5  0f108220010000       movups   xmm0, xmmword ptr [rdx + 0x120]
00000001406889bc  0f118120010000       movups   xmmword ptr [rcx + 0x120], xmm0
00000001406889c3  8b8230010000         mov      eax, dword ptr [rdx + 0x130]
00000001406889c9  898130010000         mov      dword ptr [rcx + 0x130], eax
00000001406889cf  8b8234010000         mov      eax, dword ptr [rdx + 0x134]
00000001406889d5  898134010000         mov      dword ptr [rcx + 0x134], eax
00000001406889db  8b8238010000         mov      eax, dword ptr [rdx + 0x138]
00000001406889e1  898138010000         mov      dword ptr [rcx + 0x138], eax
00000001406889e7  8b823c010000         mov      eax, dword ptr [rdx + 0x13c]
00000001406889ed  89813c010000         mov      dword ptr [rcx + 0x13c], eax
00000001406889f3  0fb68240010000       movzx    eax, byte ptr [rdx + 0x140]
00000001406889fa  888140010000         mov      byte ptr [rcx + 0x140], al
0000000140688a00  0fb68241010000       movzx    eax, byte ptr [rdx + 0x141]
0000000140688a07  888141010000         mov      byte ptr [rcx + 0x141], al
0000000140688a0d  0f108250010000       movups   xmm0, xmmword ptr [rdx + 0x150]
0000000140688a14  0f118150010000       movups   xmmword ptr [rcx + 0x150], xmm0
0000000140688a1b  0fb78260010000       movzx    eax, word ptr [rdx + 0x160]
0000000140688a22  4881c268010000       add      rdx, 0x168
0000000140688a29  66898160010000       mov      word ptr [rcx + 0x160], ax
0000000140688a30  4881c168010000       add      rcx, 0x168
0000000140688a37  33c0                 xor      eax, eax
0000000140688a39  488901               mov      qword ptr [rcx], rax
0000000140688a3c  48894108             mov      qword ptr [rcx + 8], rax
0000000140688a40  e89b430000           call     0x14068cde0
0000000140688a45  8b8778010000         mov      eax, dword ptr [rdi + 0x178]
0000000140688a4b  488d97b0010000       lea      rdx, [rdi + 0x1b0]
0000000140688a52  898378010000         mov      dword ptr [rbx + 0x178], eax
0000000140688a58  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000140688a5f  8b877c010000         mov      eax, dword ptr [rdi + 0x17c]
0000000140688a65  89837c010000         mov      dword ptr [rbx + 0x17c], eax
0000000140688a6b  8b8780010000         mov      eax, dword ptr [rdi + 0x180]
0000000140688a71  898380010000         mov      dword ptr [rbx + 0x180], eax
0000000140688a77  8b8784010000         mov      eax, dword ptr [rdi + 0x184]
0000000140688a7d  898384010000         mov      dword ptr [rbx + 0x184], eax
0000000140688a83  8b8788010000         mov      eax, dword ptr [rdi + 0x188]
0000000140688a89  898388010000         mov      dword ptr [rbx + 0x188], eax
0000000140688a8f  8b878c010000         mov      eax, dword ptr [rdi + 0x18c]
0000000140688a95  89838c010000         mov      dword ptr [rbx + 0x18c], eax
0000000140688a9b  0f108790010000       movups   xmm0, xmmword ptr [rdi + 0x190]
0000000140688aa2  0f118390010000       movups   xmmword ptr [rbx + 0x190], xmm0
0000000140688aa9  8b87a0010000         mov      eax, dword ptr [rdi + 0x1a0]
0000000140688aaf  8983a0010000         mov      dword ptr [rbx + 0x1a0], eax
0000000140688ab5  e8a6070000           call     0x140689260
0000000140688aba  488d8350020000       lea      rax, [rbx + 0x250]
0000000140688ac1  ba02000000           mov      edx, 2
0000000140688ac6  488d8f50020000       lea      rcx, [rdi + 0x250]
0000000140688acd  0f1f00               nop      dword ptr [rax]
0000000140688ad0  488d8080000000       lea      rax, [rax + 0x80]
0000000140688ad7  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000140688ada  488d8980000000       lea      rcx, [rcx + 0x80]
0000000140688ae1  0f114080             movups   xmmword ptr [rax - 0x80], xmm0
0000000140688ae5  0f104990             movups   xmm1, xmmword ptr [rcx - 0x70]
0000000140688ae9  0f114890             movups   xmmword ptr [rax - 0x70], xmm1
0000000140688aed  0f1041a0             movups   xmm0, xmmword ptr [rcx - 0x60]
0000000140688af1  0f1140a0             movups   xmmword ptr [rax - 0x60], xmm0
0000000140688af5  0f1049b0             movups   xmm1, xmmword ptr [rcx - 0x50]
0000000140688af9  0f1148b0             movups   xmmword ptr [rax - 0x50], xmm1
0000000140688afd  0f1041c0             movups   xmm0, xmmword ptr [rcx - 0x40]
0000000140688b01  0f1140c0             movups   xmmword ptr [rax - 0x40], xmm0
0000000140688b05  0f1049d0             movups   xmm1, xmmword ptr [rcx - 0x30]
0000000140688b09  0f1148d0             movups   xmmword ptr [rax - 0x30], xmm1
0000000140688b0d  0f1041e0             movups   xmm0, xmmword ptr [rcx - 0x20]
0000000140688b11  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000140688b15  0f1049f0             movups   xmm1, xmmword ptr [rcx - 0x10]
0000000140688b19  0f1148f0             movups   xmmword ptr [rax - 0x10], xmm1
0000000140688b1d  4883ea01             sub      rdx, 1
0000000140688b21  75ad                 jne      0x140688ad0
0000000140688b23  0f108750030000       movups   xmm0, xmmword ptr [rdi + 0x350]
0000000140688b2a  0f118350030000       movups   xmmword ptr [rbx + 0x350], xmm0
0000000140688b31  0f108f60030000       movups   xmm1, xmmword ptr [rdi + 0x360]
0000000140688b38  0f118b60030000       movups   xmmword ptr [rbx + 0x360], xmm1
0000000140688b3f  0fb78770030000       movzx    eax, word ptr [rdi + 0x370]
0000000140688b46  66898370030000       mov      word ptr [rbx + 0x370], ax
0000000140688b4d  0fb68772030000       movzx    eax, byte ptr [rdi + 0x372]
0000000140688b54  888372030000         mov      byte ptr [rbx + 0x372], al
0000000140688b5a  0fb68773030000       movzx    eax, byte ptr [rdi + 0x373]
0000000140688b61  888373030000         mov      byte ptr [rbx + 0x373], al
0000000140688b67  0fb68774030000       movzx    eax, byte ptr [rdi + 0x374]
0000000140688b6e  888374030000         mov      byte ptr [rbx + 0x374], al
0000000140688b74  0fb68775030000       movzx    eax, byte ptr [rdi + 0x375]
0000000140688b7b  888375030000         mov      byte ptr [rbx + 0x375], al
0000000140688b81  0f108780030000       movups   xmm0, xmmword ptr [rdi + 0x380]
0000000140688b88  0f118380030000       movups   xmmword ptr [rbx + 0x380], xmm0
0000000140688b8f  0f108f90030000       movups   xmm1, xmmword ptr [rdi + 0x390]
0000000140688b96  0f118b90030000       movups   xmmword ptr [rbx + 0x390], xmm1
0000000140688b9d  0f1087a0030000       movups   xmm0, xmmword ptr [rdi + 0x3a0]
0000000140688ba4  0f1183a0030000       movups   xmmword ptr [rbx + 0x3a0], xmm0
0000000140688bab  0f108fb0030000       movups   xmm1, xmmword ptr [rdi + 0x3b0]
0000000140688bb2  0f118bb0030000       movups   xmmword ptr [rbx + 0x3b0], xmm1
0000000140688bb9  f20f1087c0030000     movsd    xmm0, qword ptr [rdi + 0x3c0]
0000000140688bc1  f20f1183c0030000     movsd    qword ptr [rbx + 0x3c0], xmm0
0000000140688bc9  8b87c8030000         mov      eax, dword ptr [rdi + 0x3c8]
0000000140688bcf  8983c8030000         mov      dword ptr [rbx + 0x3c8], eax
0000000140688bd5  0f1087d0030000       movups   xmm0, xmmword ptr [rdi + 0x3d0]
0000000140688bdc  0f1183d0030000       movups   xmmword ptr [rbx + 0x3d0], xmm0
0000000140688be3  f20f108fe0030000     movsd    xmm1, qword ptr [rdi + 0x3e0]
0000000140688beb  f20f118be0030000     movsd    qword ptr [rbx + 0x3e0], xmm1
0000000140688bf3  f20f1087e8030000     movsd    xmm0, qword ptr [rdi + 0x3e8]
0000000140688bfb  f20f1183e8030000     movsd    qword ptr [rbx + 0x3e8], xmm0
0000000140688c03  0f1087f0030000       movups   xmm0, xmmword ptr [rdi + 0x3f0]
0000000140688c0a  0f1183f0030000       movups   xmmword ptr [rbx + 0x3f0], xmm0
0000000140688c11  0f108f00040000       movups   xmm1, xmmword ptr [rdi + 0x400]
0000000140688c18  0f118b00040000       movups   xmmword ptr [rbx + 0x400], xmm1
0000000140688c1f  0f108710040000       movups   xmm0, xmmword ptr [rdi + 0x410]
0000000140688c26  0f118310040000       movups   xmmword ptr [rbx + 0x410], xmm0
0000000140688c2d  0f108f20040000       movups   xmm1, xmmword ptr [rdi + 0x420]
0000000140688c34  0f118b20040000       movups   xmmword ptr [rbx + 0x420], xmm1
0000000140688c3b  0f108730040000       movups   xmm0, xmmword ptr [rdi + 0x430]
0000000140688c42  0f118330040000       movups   xmmword ptr [rbx + 0x430], xmm0
0000000140688c49  0f108740040000       movups   xmm0, xmmword ptr [rdi + 0x440]
0000000140688c50  0f118340040000       movups   xmmword ptr [rbx + 0x440], xmm0
0000000140688c57  8b8750040000         mov      eax, dword ptr [rdi + 0x450]
0000000140688c5d  898350040000         mov      dword ptr [rbx + 0x450], eax
0000000140688c63  8b8754040000         mov      eax, dword ptr [rdi + 0x454]
0000000140688c69  898354040000         mov      dword ptr [rbx + 0x454], eax
0000000140688c6f  488b8758040000       mov      rax, qword ptr [rdi + 0x458]
0000000140688c76  48898358040000       mov      qword ptr [rbx + 0x458], rax
0000000140688c7d  8b8760040000         mov      eax, dword ptr [rdi + 0x460]
0000000140688c83  898360040000         mov      dword ptr [rbx + 0x460], eax
0000000140688c89  8b8764040000         mov      eax, dword ptr [rdi + 0x464]
0000000140688c8f  898364040000         mov      dword ptr [rbx + 0x464], eax
0000000140688c95  488bc3               mov      rax, rbx
0000000140688c98  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140688c9d  4883c420             add      rsp, 0x20
0000000140688ca1  5f                   pop      rdi
0000000140688ca2  c3                   ret      
