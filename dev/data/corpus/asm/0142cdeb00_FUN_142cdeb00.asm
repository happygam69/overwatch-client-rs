; 0x142cdeb00..0x142cdec96 linear .pdata disassembly
0000000142cdeb00  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cdeb05  55                   push     rbp
0000000142cdeb06  56                   push     rsi
0000000142cdeb07  57                   push     rdi
0000000142cdeb08  4154                 push     r12
0000000142cdeb0a  4155                 push     r13
0000000142cdeb0c  4156                 push     r14
0000000142cdeb0e  4157                 push     r15
0000000142cdeb10  4881ec60010000       sub      rsp, 0x160
0000000142cdeb17  488b052274de00       mov      rax, qword ptr [rip + 0xde7422]
0000000142cdeb1e  4833c4               xor      rax, rsp
0000000142cdeb21  4889842450010000     mov      qword ptr [rsp + 0x150], rax
0000000142cdeb29  48635924             movsxd   rbx, dword ptr [rcx + 0x24]
0000000142cdeb2d  4c8d0ddc060000       lea      r9, [rip + 0x6dc]
0000000142cdeb34  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000142cdeb38  488bf1               mov      rsi, rcx
0000000142cdeb3b  4889542440           mov      qword ptr [rsp + 0x40], rdx
0000000142cdeb40  488bc8               mov      rcx, rax
0000000142cdeb43  4c89442448           mov      qword ptr [rsp + 0x48], r8
0000000142cdeb48  488bd3               mov      rdx, rbx
0000000142cdeb4b  48c1e206             shl      rdx, 6
0000000142cdeb4f  4c8bc3               mov      r8, rbx
0000000142cdeb52  4803d0               add      rdx, rax
0000000142cdeb55  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cdeb5a  e8b1cfffff           call     0x142cdbb10
0000000142cdeb5f  4533ff               xor      r15d, r15d
0000000142cdeb62  33ff                 xor      edi, edi
0000000142cdeb64  85db                 test     ebx, ebx
0000000142cdeb66  0f8e8d000000         jle      0x142cdebf9
0000000142cdeb6c  4c8d742450           lea      r14, [rsp + 0x50]
0000000142cdeb71  488b6e18             mov      rbp, qword ptr [rsi + 0x18]
0000000142cdeb75  488b4678             mov      rax, qword ptr [rsi + 0x78]
0000000142cdeb79  4c63e7               movsxd   r12, edi
0000000142cdeb7c  49c1e406             shl      r12, 6
0000000142cdeb80  4e0fbf6c2530         movsx    r13, word ptr [rbp + r12 + 0x30]
0000000142cdeb86  41887c0500           mov      byte ptr [r13 + rax], dil
0000000142cdeb8b  4a8b4c2534           mov      rcx, qword ptr [rbp + r12 + 0x34]
0000000142cdeb90  e88b5dfdff           call     0x142cb4920
0000000142cdeb95  84c0                 test     al, al
0000000142cdeb97  7556                 jne      0x142cdebef
0000000142cdeb99  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000142cdeb9d  4c8b00               mov      r8, qword ptr [rax]
0000000142cdeba0  430fb70468           movzx    eax, word ptr [r8 + r13*2]
0000000142cdeba5  6683f8ff             cmp      ax, -1
0000000142cdeba9  742e                 je       0x142cdebd9
0000000142cdebab  4c8b4e78             mov      r9, qword ptr [rsi + 0x78]
0000000142cdebaf  90                   nop      
0000000142cdebb0  480fbfd0             movsx    rdx, ax
0000000142cdebb4  420fbe0c0a           movsx    ecx, byte ptr [rdx + r9]
0000000142cdebb9  80f9ff               cmp      cl, 0xff
0000000142cdebbc  0f84b5000000         je       0x142cdec77
0000000142cdebc2  84c9                 test     cl, cl
0000000142cdebc4  790d                 jns      0x142cdebd3
0000000142cdebc6  410fb70450           movzx    eax, word ptr [r8 + rdx*2]
0000000142cdebcb  6683f8ff             cmp      ax, -1
0000000142cdebcf  75df                 jne      0x142cdebb0
0000000142cdebd1  eb06                 jmp      0x142cdebd9
0000000142cdebd3  6642894c252c         mov      word ptr [rbp + r12 + 0x2c], cx
0000000142cdebd9  488b442438           mov      rax, qword ptr [rsp + 0x38]
0000000142cdebde  41ffc7               inc      r15d
0000000142cdebe1  420fb7442030         movzx    eax, word ptr [rax + r12 + 0x30]
0000000142cdebe7  66418906             mov      word ptr [r14], ax
0000000142cdebeb  4983c602             add      r14, 2
0000000142cdebef  ffc7                 inc      edi
0000000142cdebf1  3bfb                 cmp      edi, ebx
0000000142cdebf3  0f8c78ffffff         jl       0x142cdeb71
0000000142cdebf9  488b5610             mov      rdx, qword ptr [rsi + 0x10]
0000000142cdebfd  488d4e40             lea      rcx, [rsi + 0x40]
0000000142cdec01  c744242800000000     mov      dword ptr [rsp + 0x28], 0
0000000142cdec09  4c8d442450           lea      r8, [rsp + 0x50]
0000000142cdec0e  458bcf               mov      r9d, r15d
0000000142cdec11  48c744242000000000   mov      qword ptr [rsp + 0x20], 0
0000000142cdec1a  e851300300           call     0x142d11c70
0000000142cdec1f  438d0c7f             lea      ecx, [r15 + r15*2]
0000000142cdec23  4533c9               xor      r9d, r9d
0000000142cdec26  4c8d05d3bd2900       lea      r8, [rip + 0x29bdd3]
0000000142cdec2d  c1e104               shl      ecx, 4
0000000142cdec30  ba10000000           mov      edx, 0x10
0000000142cdec35  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cdec3a  e8a1f2fcff           call     0x142cadee0
0000000142cdec3f  48894638             mov      qword ptr [rsi + 0x38], rax
0000000142cdec43  b001                 mov      al, 1
0000000142cdec45  c6868800000001       mov      byte ptr [rsi + 0x88], 1
0000000142cdec4c  488b8c2450010000     mov      rcx, qword ptr [rsp + 0x150]
0000000142cdec54  4833cc               xor      rcx, rsp
0000000142cdec57  e8e4509eff           call     0x1426c3d40
0000000142cdec5c  488b9c24b8010000     mov      rbx, qword ptr [rsp + 0x1b8]
0000000142cdec64  4881c460010000       add      rsp, 0x160
0000000142cdec6b  415f                 pop      r15
0000000142cdec6d  415e                 pop      r14
0000000142cdec6f  415d                 pop      r13
0000000142cdec71  415c                 pop      r12
0000000142cdec73  5f                   pop      rdi
0000000142cdec74  5e                   pop      rsi
0000000142cdec75  5d                   pop      rbp
0000000142cdec76  c3                   ret      
0000000142cdec77  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cdec7c  4885c9               test     rcx, rcx
0000000142cdec7f  7404                 je       0x142cdec85
0000000142cdec81  66448929             mov      word ptr [rcx], r13w
0000000142cdec85  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cdec8a  4885c9               test     rcx, rcx
0000000142cdec8d  7403                 je       0x142cdec92
0000000142cdec8f  668901               mov      word ptr [rcx], ax
0000000142cdec92  32c0                 xor      al, al
0000000142cdec94  ebb6                 jmp      0x142cdec4c
