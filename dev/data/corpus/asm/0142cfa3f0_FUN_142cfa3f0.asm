; 0x142cfa3f0..0x142cfa8fc linear .pdata disassembly
0000000142cfa3f0  4055                 push     rbp
0000000142cfa3f2  53                   push     rbx
0000000142cfa3f3  488dac24a8eeffff     lea      rbp, [rsp - 0x1158]
0000000142cfa3fb  b858120000           mov      eax, 0x1258
0000000142cfa400  e8db989cff           call     0x1426c3ce0
0000000142cfa405  482be0               sub      rsp, rax
0000000142cfa408  488b0531bbdc00       mov      rax, qword ptr [rip + 0xdcbb31]
0000000142cfa40f  4833c4               xor      rax, rsp
0000000142cfa412  48898510110000       mov      qword ptr [rbp + 0x1110], rax
0000000142cfa419  488b9d90110000       mov      rbx, qword ptr [rbp + 0x1190]
0000000142cfa420  4889b42450120000     mov      qword ptr [rsp + 0x1250], rsi
0000000142cfa428  488bf1               mov      rsi, rcx
0000000142cfa42b  4889bc2448120000     mov      qword ptr [rsp + 0x1248], rdi
0000000142cfa433  488d8d00010000       lea      rcx, [rbp + 0x100]
0000000142cfa43a  4c89a42440120000     mov      qword ptr [rsp + 0x1240], r12
0000000142cfa442  4d8be0               mov      r12, r8
0000000142cfa445  4c89ac2438120000     mov      qword ptr [rsp + 0x1238], r13
0000000142cfa44d  4c8bea               mov      r13, rdx
0000000142cfa450  410fb65120           movzx    edx, byte ptr [r9 + 0x20]
0000000142cfa455  4c89b42430120000     mov      qword ptr [rsp + 0x1230], r14
0000000142cfa45d  4533f6               xor      r14d, r14d
0000000142cfa460  418bc6               mov      eax, r14d
0000000142cfa463  4c89442450           mov      qword ptr [rsp + 0x50], r8
0000000142cfa468  418bfe               mov      edi, r14d
0000000142cfa46b  4c8b85a8110000       mov      r8, qword ptr [rbp + 0x11a8]
0000000142cfa472  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cfa478  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000142cfa47d  4c89442460           mov      qword ptr [rsp + 0x60], r8
0000000142cfa482  88542440             mov      byte ptr [rsp + 0x40], dl
0000000142cfa486  48898d00110000       mov      qword ptr [rbp + 0x1100], rcx
0000000142cfa48d  c7850811000010000000 mov      dword ptr [rbp + 0x1108], 0x10
0000000142cfa497  44397630             cmp      dword ptr [rsi + 0x30], r14d
0000000142cfa49b  0f8ec3020000         jle      0x142cfa764
0000000142cfa4a1  49634124             movsxd   rax, dword ptr [r9 + 0x24]
0000000142cfa4a5  41b9ffff0000         mov      r9d, 0xffff
0000000142cfa4ab  440fb7a598110000     movzx    r12d, word ptr [rbp + 0x1198]
0000000142cfa4b3  4c89bc2428120000     mov      qword ptr [rsp + 0x1228], r15
0000000142cfa4bb  4c8d3c80             lea      r15, [rax + rax*4]
0000000142cfa4bf  49c1e704             shl      r15, 4
0000000142cfa4c3  0f1f4000             nop      dword ptr [rax]
0000000142cfa4c7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfa4d0  0f280529a52800       movaps   xmm0, xmmword ptr [rip + 0x28a529]
0000000142cfa4d7  488b4638             mov      rax, qword ptr [rsi + 0x38]
0000000142cfa4db  458b0406             mov      r8d, dword ptr [r14 + rax]
0000000142cfa4df  33c0                 xor      eax, eax
0000000142cfa4e1  80fa03               cmp      dl, 3
0000000142cfa4e4  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cfa4e9  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfa4ee  0f294580             movaps   xmmword ptr [rbp - 0x80], xmm0
0000000142cfa4f2  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cfa4f6  c745ecffffffff       mov      dword ptr [rbp - 0x14], 0xffffffff
0000000142cfa4fd  48c745d0ffffffff     mov      qword ptr [rbp - 0x30], 0xffffffffffffffff
0000000142cfa505  48c745d8ffffffff     mov      qword ptr [rbp - 0x28], 0xffffffffffffffff
0000000142cfa50d  0f2945a0             movaps   xmmword ptr [rbp - 0x60], xmm0
0000000142cfa511  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cfa515  0f2945c0             movaps   xmmword ptr [rbp - 0x40], xmm0
0000000142cfa519  48c745e0ffffffff     mov      qword ptr [rbp - 0x20], 0xffffffffffffffff
0000000142cfa521  66c745e80000         mov      word ptr [rbp - 0x18], 0
0000000142cfa527  c645ea00             mov      byte ptr [rbp - 0x16], 0
0000000142cfa52b  8945f0               mov      dword ptr [rbp - 0x10], eax
0000000142cfa52e  6644894df4           mov      word ptr [rbp - 0xc], r9w
0000000142cfa533  7511                 jne      0x142cfa546
0000000142cfa535  498b8d18030000       mov      rcx, qword ptr [r13 + 0x318]
0000000142cfa53c  4903cf               add      rcx, r15
0000000142cfa53f  e89c42fbff           call     0x142cae7e0
0000000142cfa544  eb0f                 jmp      0x142cfa555
0000000142cfa546  498b8d30030000       mov      rcx, qword ptr [r13 + 0x330]
0000000142cfa54d  4903cf               add      rcx, r15
0000000142cfa550  e8cb52fdff           call     0x142ccf820
0000000142cfa555  0f2805a4a42800       movaps   xmm0, xmmword ptr [rip + 0x28a4a4]
0000000142cfa55c  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cfa561  488b5638             mov      rdx, qword ptr [rsi + 0x38]
0000000142cfa565  33c0                 xor      eax, eax
0000000142cfa567  4883c204             add      rdx, 4
0000000142cfa56b  4863cf               movsxd   rcx, edi
0000000142cfa56e  48c1e105             shl      rcx, 5
0000000142cfa572  4c8bcb               mov      r9, rbx
0000000142cfa575  4803d1               add      rdx, rcx
0000000142cfa578  0f2985d0000000       movaps   xmmword ptr [rbp + 0xd0], xmm0
0000000142cfa57f  488d4d00             lea      rcx, [rbp]
0000000142cfa583  0f2985e0000000       movaps   xmmword ptr [rbp + 0xe0], xmm0
0000000142cfa58a  48c785f000000000000000 mov      qword ptr [rbp + 0xf0], 0
0000000142cfa595  89451c               mov      dword ptr [rbp + 0x1c], eax
0000000142cfa598  48894510             mov      qword ptr [rbp + 0x10], rax
0000000142cfa59c  c7452000000100       mov      dword ptr [rbp + 0x20], 0x10000
0000000142cfa5a3  89454c               mov      dword ptr [rbp + 0x4c], eax
0000000142cfa5a6  48894540             mov      qword ptr [rbp + 0x40], rax
0000000142cfa5aa  c7455000000100       mov      dword ptr [rbp + 0x50], 0x10000
0000000142cfa5b1  89457c               mov      dword ptr [rbp + 0x7c], eax
0000000142cfa5b4  48894570             mov      qword ptr [rbp + 0x70], rax
0000000142cfa5b8  c7858000000000000100 mov      dword ptr [rbp + 0x80], 0x10000
0000000142cfa5c2  8985ac000000         mov      dword ptr [rbp + 0xac], eax
0000000142cfa5c8  488985a0000000       mov      qword ptr [rbp + 0xa0], rax
0000000142cfa5cf  c785b000000000000100 mov      dword ptr [rbp + 0xb0], 0x10000
0000000142cfa5d9  e8922b0200           call     0x142d1d170
0000000142cfa5de  0fb785f6000000       movzx    eax, word ptr [rbp + 0xf6]
0000000142cfa5e5  6685c0               test     ax, ax
0000000142cfa5e8  0f8e3a010000         jle      0x142cfa728
0000000142cfa5ee  33c9                 xor      ecx, ecx
0000000142cfa5f0  664489a5f4000000     mov      word ptr [rbp + 0xf4], r12w
0000000142cfa5f8  8bd1                 mov      edx, ecx
0000000142cfa5fa  663bc8               cmp      cx, ax
0000000142cfa5fd  7d26                 jge      0x142cfa625
0000000142cfa5ff  440fb745f0           movzx    r8d, word ptr [rbp - 0x10]
0000000142cfa604  488d4d20             lea      rcx, [rbp + 0x20]
0000000142cfa608  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cfa610  66448901             mov      word ptr [rcx], r8w
0000000142cfa614  488d4930             lea      rcx, [rcx + 0x30]
0000000142cfa618  0fbf85f6000000       movsx    eax, word ptr [rbp + 0xf6]
0000000142cfa61f  ffc2                 inc      edx
0000000142cfa621  3bd0                 cmp      edx, eax
0000000142cfa623  7ceb                 jl       0x142cfa610
0000000142cfa625  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa62b  8b8d08110000         mov      ecx, dword ptr [rbp + 0x1108]
0000000142cfa631  3bc1                 cmp      eax, ecx
0000000142cfa633  756b                 jne      0x142cfa6a0
0000000142cfa635  03c9                 add      ecx, ecx
0000000142cfa637  488d05c2032800       lea      rax, [rip + 0x2803c2]
0000000142cfa63e  898d08110000         mov      dword ptr [rbp + 0x1108], ecx
0000000142cfa644  4533c9               xor      r9d, r9d
0000000142cfa647  c1e108               shl      ecx, 8
0000000142cfa64a  4c8bc0               mov      r8, rax
0000000142cfa64d  ba10000000           mov      edx, 0x10
0000000142cfa652  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfa657  e88438fbff           call     0x142cadee0
0000000142cfa65c  4c63850c110000       movsxd   r8, dword ptr [rbp + 0x110c]
0000000142cfa663  488bc8               mov      rcx, rax
0000000142cfa666  488b9500110000       mov      rdx, qword ptr [rbp + 0x1100]
0000000142cfa66d  488bd8               mov      rbx, rax
0000000142cfa670  49c1e008             shl      r8, 8
0000000142cfa674  e8373c2000           call     0x142efe2b0
0000000142cfa679  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa680  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cfa687  483bc8               cmp      rcx, rax
0000000142cfa68a  7405                 je       0x142cfa691
0000000142cfa68c  e86f38fbff           call     0x142cadf00
0000000142cfa691  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa697  48899d00110000       mov      qword ptr [rbp + 0x1100], rbx
0000000142cfa69e  eb07                 jmp      0x142cfa6a7
0000000142cfa6a0  488b9d00110000       mov      rbx, qword ptr [rbp + 0x1100]
0000000142cfa6a7  4863c8               movsxd   rcx, eax
0000000142cfa6aa  ba02000000           mov      edx, 2
0000000142cfa6af  48c1e108             shl      rcx, 8
0000000142cfa6b3  488d4500             lea      rax, [rbp]
0000000142cfa6b7  4803cb               add      rcx, rbx
0000000142cfa6ba  660f1f440000         nop      word ptr [rax + rax]
0000000142cfa6c0  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142cfa6c7  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfa6ca  488d8080000000       lea      rax, [rax + 0x80]
0000000142cfa6d1  0f114180             movups   xmmword ptr [rcx - 0x80], xmm0
0000000142cfa6d5  0f104890             movups   xmm1, xmmword ptr [rax - 0x70]
0000000142cfa6d9  0f114990             movups   xmmword ptr [rcx - 0x70], xmm1
0000000142cfa6dd  0f1040a0             movups   xmm0, xmmword ptr [rax - 0x60]
0000000142cfa6e1  0f1141a0             movups   xmmword ptr [rcx - 0x60], xmm0
0000000142cfa6e5  0f1048b0             movups   xmm1, xmmword ptr [rax - 0x50]
0000000142cfa6e9  0f1149b0             movups   xmmword ptr [rcx - 0x50], xmm1
0000000142cfa6ed  0f1040c0             movups   xmm0, xmmword ptr [rax - 0x40]
0000000142cfa6f1  0f1141c0             movups   xmmword ptr [rcx - 0x40], xmm0
0000000142cfa6f5  0f1048d0             movups   xmm1, xmmword ptr [rax - 0x30]
0000000142cfa6f9  0f1149d0             movups   xmmword ptr [rcx - 0x30], xmm1
0000000142cfa6fd  0f1040e0             movups   xmm0, xmmword ptr [rax - 0x20]
0000000142cfa701  0f1141e0             movups   xmmword ptr [rcx - 0x20], xmm0
0000000142cfa705  0f1048f0             movups   xmm1, xmmword ptr [rax - 0x10]
0000000142cfa709  0f1149f0             movups   xmmword ptr [rcx - 0x10], xmm1
0000000142cfa70d  4883ea01             sub      rdx, 1
0000000142cfa711  75ad                 jne      0x142cfa6c0
0000000142cfa713  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa719  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142cfa71e  ffc0                 inc      eax
0000000142cfa720  89850c110000         mov      dword ptr [rbp + 0x110c], eax
0000000142cfa726  eb06                 jmp      0x142cfa72e
0000000142cfa728  8b850c110000         mov      eax, dword ptr [rbp + 0x110c]
0000000142cfa72e  0fb6542440           movzx    edx, byte ptr [rsp + 0x40]
0000000142cfa733  ffc7                 inc      edi
0000000142cfa735  4983c620             add      r14, 0x20
0000000142cfa739  41b9ffff0000         mov      r9d, 0xffff
0000000142cfa73f  3b7e30               cmp      edi, dword ptr [rsi + 0x30]
0000000142cfa742  0f8c88fdffff         jl       0x142cfa4d0
0000000142cfa748  4c8bbc2428120000     mov      r15, qword ptr [rsp + 0x1228]
0000000142cfa750  4533f6               xor      r14d, r14d
0000000142cfa753  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa75a  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
0000000142cfa75f  4c8b442460           mov      r8, qword ptr [rsp + 0x60]
0000000142cfa764  488bbc2448120000     mov      rdi, qword ptr [rsp + 0x1248]
0000000142cfa76c  85c0                 test     eax, eax
0000000142cfa76e  7507                 jne      0x142cfa777
0000000142cfa770  32db                 xor      bl, bl
0000000142cfa772  e938010000           jmp      0x142cfa8af
0000000142cfa777  488b9da0110000       mov      rbx, qword ptr [rbp + 0x11a0]
0000000142cfa77e  488d542460           lea      rdx, [rsp + 0x60]
0000000142cfa783  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000142cfa788  4c8bc9               mov      r9, rcx
0000000142cfa78b  4889542428           mov      qword ptr [rsp + 0x28], rdx
0000000142cfa790  4d8bc4               mov      r8, r12
0000000142cfa793  498bd5               mov      rdx, r13
0000000142cfa796  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142cfa79a  0f104310             movups   xmm0, xmmword ptr [rbx + 0x10]
0000000142cfa79e  488bce               mov      rcx, rsi
0000000142cfa7a1  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfa7a6  e8b5010000           call     0x142cfa960
0000000142cfa7ab  41837c243800         cmp      dword ptr [r12 + 0x38], 0
0000000142cfa7b1  418bce               mov      ecx, r14d
0000000142cfa7b4  0f8eec000000         jle      0x142cfa8a6
0000000142cfa7ba  4d8bc6               mov      r8, r14
0000000142cfa7bd  0f1f00               nop      dword ptr [rax]
0000000142cfa7c0  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cfa7c4  458bce               mov      r9d, r14d
0000000142cfa7c7  498b542430           mov      rdx, qword ptr [r12 + 0x30]
0000000142cfa7cc  0f28da               movaps   xmm3, xmm2
0000000142cfa7cf  4903d0               add      rdx, r8
0000000142cfa7d2  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfa7d6  0f28c3               movaps   xmm0, xmm3
0000000142cfa7d9  0f10a2c0000000       movups   xmm4, xmmword ptr [rdx + 0xc0]
0000000142cfa7e0  4c8d92f6000000       lea      r10, [rdx + 0xf6]
0000000142cfa7e7  0f28cc               movaps   xmm1, xmm4
0000000142cfa7ea  0f59c4               mulps    xmm0, xmm4
0000000142cfa7ed  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfa7f1  0f59ca               mulps    xmm1, xmm2
0000000142cfa7f4  0f5cc8               subps    xmm1, xmm0
0000000142cfa7f7  0f28c2               movaps   xmm0, xmm2
0000000142cfa7fa  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfa7fe  0f59c4               mulps    xmm0, xmm4
0000000142cfa801  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa805  0f58c1               addps    xmm0, xmm1
0000000142cfa808  0f28c8               movaps   xmm1, xmm0
0000000142cfa80b  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfa80f  0f59ca               mulps    xmm1, xmm2
0000000142cfa812  0f59c3               mulps    xmm0, xmm3
0000000142cfa815  0f5cc8               subps    xmm1, xmm0
0000000142cfa818  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa81c  0f58c9               addps    xmm1, xmm1
0000000142cfa81f  0f58cc               addps    xmm1, xmm4
0000000142cfa822  0f118ac0000000       movups   xmmword ptr [rdx + 0xc0], xmm1
0000000142cfa829  66453b32             cmp      r14w, word ptr [r10]
0000000142cfa82d  7d63                 jge      0x142cfa892
0000000142cfa82f  90                   nop      
0000000142cfa830  0f105310             movups   xmm2, xmmword ptr [rbx + 0x10]
0000000142cfa834  41ffc1               inc      r9d
0000000142cfa837  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cfa83a  0f28da               movaps   xmm3, xmm2
0000000142cfa83d  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfa841  0f28cc               movaps   xmm1, xmm4
0000000142cfa844  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfa848  0f28c3               movaps   xmm0, xmm3
0000000142cfa84b  0f59ca               mulps    xmm1, xmm2
0000000142cfa84e  0f59c4               mulps    xmm0, xmm4
0000000142cfa851  0f5cc8               subps    xmm1, xmm0
0000000142cfa854  0f28c2               movaps   xmm0, xmm2
0000000142cfa857  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfa85b  0f59c4               mulps    xmm0, xmm4
0000000142cfa85e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa862  0f58c1               addps    xmm0, xmm1
0000000142cfa865  0f28c8               movaps   xmm1, xmm0
0000000142cfa868  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfa86c  0f59ca               mulps    xmm1, xmm2
0000000142cfa86f  0f59c3               mulps    xmm0, xmm3
0000000142cfa872  0f5cc8               subps    xmm1, xmm0
0000000142cfa875  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfa879  0f58c9               addps    xmm1, xmm1
0000000142cfa87c  0f58cc               addps    xmm1, xmm4
0000000142cfa87f  0f580b               addps    xmm1, xmmword ptr [rbx]
0000000142cfa882  0f110a               movups   xmmword ptr [rdx], xmm1
0000000142cfa885  4883c230             add      rdx, 0x30
0000000142cfa889  410fbf02             movsx    eax, word ptr [r10]
0000000142cfa88d  443bc8               cmp      r9d, eax
0000000142cfa890  7c9e                 jl       0x142cfa830
0000000142cfa892  ffc1                 inc      ecx
0000000142cfa894  4981c000010000       add      r8, 0x100
0000000142cfa89b  413b4c2438           cmp      ecx, dword ptr [r12 + 0x38]
0000000142cfa8a0  0f8c1affffff         jl       0x142cfa7c0
0000000142cfa8a6  488b8d00110000       mov      rcx, qword ptr [rbp + 0x1100]
0000000142cfa8ad  b301                 mov      bl, 1
0000000142cfa8af  4c8bb42430120000     mov      r14, qword ptr [rsp + 0x1230]
0000000142cfa8b7  488d8500010000       lea      rax, [rbp + 0x100]
0000000142cfa8be  4c8bac2438120000     mov      r13, qword ptr [rsp + 0x1238]
0000000142cfa8c6  4c8ba42440120000     mov      r12, qword ptr [rsp + 0x1240]
0000000142cfa8ce  488bb42450120000     mov      rsi, qword ptr [rsp + 0x1250]
0000000142cfa8d6  483bc8               cmp      rcx, rax
0000000142cfa8d9  7405                 je       0x142cfa8e0
0000000142cfa8db  e82036fbff           call     0x142cadf00
0000000142cfa8e0  0fb6c3               movzx    eax, bl
0000000142cfa8e3  488b8d10110000       mov      rcx, qword ptr [rbp + 0x1110]
0000000142cfa8ea  4833cc               xor      rcx, rsp
0000000142cfa8ed  e84e949cff           call     0x1426c3d40
0000000142cfa8f2  4881c458120000       add      rsp, 0x1258
0000000142cfa8f9  5b                   pop      rbx
0000000142cfa8fa  5d                   pop      rbp
0000000142cfa8fb  c3                   ret      
