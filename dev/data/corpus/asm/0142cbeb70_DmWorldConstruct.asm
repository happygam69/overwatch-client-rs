; 0x142cbeb70..0x142cbff11 linear .pdata disassembly
0000000142cbeb70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cbeb75  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cbeb7a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cbeb7f  57                   push     rdi
0000000142cbeb80  4154                 push     r12
0000000142cbeb82  4155                 push     r13
0000000142cbeb84  4156                 push     r14
0000000142cbeb86  4157                 push     r15
0000000142cbeb88  4883ec30             sub      rsp, 0x30
0000000142cbeb8c  8b5a6c               mov      ebx, dword ptr [rdx + 0x6c]
0000000142cbeb8f  488bf2               mov      rsi, rdx
0000000142cbeb92  488bf9               mov      rdi, rcx
0000000142cbeb95  85db                 test     ebx, ebx
0000000142cbeb97  7f4f                 jg       0x142cbebe8
0000000142cbeb99  448b4244             mov      r8d, dword ptr [rdx + 0x44]
0000000142cbeb9d  bb00040000           mov      ebx, 0x400
0000000142cbeba2  448b4a40             mov      r9d, dword ptr [rdx + 0x40]
0000000142cbeba6  69462091000000       imul     eax, dword ptr [rsi + 0x20], 0x91
0000000142cbebad  438d0c41             lea      ecx, [r9 + r8*2]
0000000142cbebb1  4103c8               add      ecx, r8d
0000000142cbebb4  69d19c000000         imul     edx, ecx, 0x9c
0000000142cbebba  05000a0000           add      eax, 0xa00
0000000142cbebbf  035668               add      edx, dword ptr [rsi + 0x68]
0000000142cbebc2  035664               add      edx, dword ptr [rsi + 0x64]
0000000142cbebc5  035660               add      edx, dword ptr [rsi + 0x60]
0000000142cbebc8  03565c               add      edx, dword ptr [rsi + 0x5c]
0000000142cbebcb  035658               add      edx, dword ptr [rsi + 0x58]
0000000142cbebce  035654               add      edx, dword ptr [rsi + 0x54]
0000000142cbebd1  03564c               add      edx, dword ptr [rsi + 0x4c]
0000000142cbebd4  4103d0               add      edx, r8d
0000000142cbebd7  4103d1               add      edx, r9d
0000000142cbebda  8d0cd0               lea      ecx, [rax + rdx*8]
0000000142cbebdd  8bd1                 mov      edx, ecx
0000000142cbebdf  d1fa                 sar      edx, 1
0000000142cbebe1  03d1                 add      edx, ecx
0000000142cbebe3  3bd3                 cmp      edx, ebx
0000000142cbebe5  0f4fda               cmovg    ebx, edx
0000000142cbebe8  488d8fb0010000       lea      rcx, [rdi + 0x1b0]
0000000142cbebef  e88c440300           call     0x142cf3080
0000000142cbebf4  488d8f90000000       lea      rcx, [rdi + 0x90]
0000000142cbebfb  8bd3                 mov      edx, ebx
0000000142cbebfd  e8fef50200           call     0x142cee200
0000000142cbec02  488d4f08             lea      rcx, [rdi + 8]
0000000142cbec06  e8d5f30200           call     0x142cedfe0
0000000142cbec0b  448b4640             mov      r8d, dword ptr [rsi + 0x40]
0000000142cbec0f  488d8fb8000000       lea      rcx, [rdi + 0xb8]
0000000142cbec16  44034644             add      r8d, dword ptr [rsi + 0x44]
0000000142cbec1a  bb08000000           mov      ebx, 8
0000000142cbec1f  443bc3               cmp      r8d, ebx
0000000142cbec22  ba00010000           mov      edx, 0x100
0000000142cbec27  440f4cc3             cmovl    r8d, ebx
0000000142cbec2b  e8e0e40300           call     0x142cfd110
0000000142cbec30  448b4644             mov      r8d, dword ptr [rsi + 0x44]
0000000142cbec34  488d8fd8000000       lea      rcx, [rdi + 0xd8]
0000000142cbec3b  443bc3               cmp      r8d, ebx
0000000142cbec3e  ba00020000           mov      edx, 0x200
0000000142cbec43  440f4cc3             cmovl    r8d, ebx
0000000142cbec47  e8c4e40300           call     0x142cfd110
0000000142cbec4c  448b4644             mov      r8d, dword ptr [rsi + 0x44]
0000000142cbec50  488d8ff8000000       lea      rcx, [rdi + 0xf8]
0000000142cbec57  443bc3               cmp      r8d, ebx
0000000142cbec5a  ba00030000           mov      edx, 0x300
0000000142cbec5f  440f4cc3             cmovl    r8d, ebx
0000000142cbec63  e8a8e40300           call     0x142cfd110
0000000142cbec68  4533e4               xor      r12d, r12d
0000000142cbec6b  488d05e6f5e600       lea      rax, [rip + 0xe6f5e6]
0000000142cbec72  48898770010000       mov      qword ptr [rdi + 0x170], rax
0000000142cbec79  4c8d2d80bd2b00       lea      r13, [rip + 0x2bbd80]
0000000142cbec80  4c89a760010000       mov      qword ptr [rdi + 0x160], r12
0000000142cbec87  4533c9               xor      r9d, r9d
0000000142cbec8a  4c89a768010000       mov      qword ptr [rdi + 0x168], r12
0000000142cbec91  4d8bc5               mov      r8, r13
0000000142cbec94  4c89a778010000       mov      qword ptr [rdi + 0x178], r12
0000000142cbec9b  ba10000000           mov      edx, 0x10
0000000142cbeca0  8b4e20               mov      ecx, dword ptr [rsi + 0x20]
0000000142cbeca3  c1e102               shl      ecx, 2
0000000142cbeca6  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbecab  e830f2feff           call     0x142cadee0
0000000142cbecb0  48898780010000       mov      qword ptr [rdi + 0x180], rax
0000000142cbecb7  4489a788010000       mov      dword ptr [rdi + 0x188], r12d
0000000142cbecbe  48636e20             movsxd   rbp, dword ptr [rsi + 0x20]
0000000142cbecc2  85ed                 test     ebp, ebp
0000000142cbecc4  7524                 jne      0x142cbecea
0000000142cbecc6  4c89a788020000       mov      qword ptr [rdi + 0x288], r12
0000000142cbeccd  4c89a790020000       mov      qword ptr [rdi + 0x290], r12
0000000142cbecd4  4489a798020000       mov      dword ptr [rdi + 0x298], r12d
0000000142cbecdb  c7879c020000ffffffff mov      dword ptr [rdi + 0x29c], 0xffffffff
0000000142cbece5  e9a6000000           jmp      0x142cbed90
0000000142cbecea  69cdc0010000         imul     ecx, ebp, 0x1c0
0000000142cbecf0  4533c9               xor      r9d, r9d
0000000142cbecf3  4d8bc5               mov      r8, r13
0000000142cbecf6  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbecfb  ba10000000           mov      edx, 0x10
0000000142cbed00  e8dbf1feff           call     0x142cadee0
0000000142cbed05  4c69c5c0010000       imul     r8, rbp, 0x1c0
0000000142cbed0c  33d2                 xor      edx, edx
0000000142cbed0e  488bc8               mov      rcx, rax
0000000142cbed11  488bd8               mov      rbx, rax
0000000142cbed14  e837fc2300           call     0x142efe950
0000000142cbed19  8d45ff               lea      eax, [rbp - 1]
0000000142cbed1c  48899f88020000       mov      qword ptr [rdi + 0x288], rbx
0000000142cbed23  89af94020000         mov      dword ptr [rdi + 0x294], ebp
0000000142cbed29  418bcc               mov      ecx, r12d
0000000142cbed2c  4489a790020000       mov      dword ptr [rdi + 0x290], r12d
0000000142cbed33  4c89a798020000       mov      qword ptr [rdi + 0x298], r12
0000000142cbed3a  85c0                 test     eax, eax
0000000142cbed3c  7e36                 jle      0x142cbed74
0000000142cbed3e  498bd4               mov      rdx, r12
0000000142cbed41  0f1f4000             nop      dword ptr [rax]
0000000142cbed45  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbed50  488b8788020000       mov      rax, qword ptr [rdi + 0x288]
0000000142cbed57  488d92c0010000       lea      rdx, [rdx + 0x1c0]
0000000142cbed5e  ffc1                 inc      ecx
0000000142cbed60  898c0240feffff       mov      dword ptr [rdx + rax - 0x1c0], ecx
0000000142cbed67  8baf94020000         mov      ebp, dword ptr [rdi + 0x294]
0000000142cbed6d  8d45ff               lea      eax, [rbp - 1]
0000000142cbed70  3bc8                 cmp      ecx, eax
0000000142cbed72  7cdc                 jl       0x142cbed50
0000000142cbed74  4863c5               movsxd   rax, ebp
0000000142cbed77  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cbed7e  488b8788020000       mov      rax, qword ptr [rdi + 0x288]
0000000142cbed85  c7840140feffffffffffff mov      dword ptr [rcx + rax - 0x1c0], 0xffffffff
0000000142cbed90  4c637624             movsxd   r14, dword ptr [rsi + 0x24]
0000000142cbed94  4585f6               test     r14d, r14d
0000000142cbed97  7524                 jne      0x142cbedbd
0000000142cbed99  4c89a7a0020000       mov      qword ptr [rdi + 0x2a0], r12
0000000142cbeda0  4c89a7a8020000       mov      qword ptr [rdi + 0x2a8], r12
0000000142cbeda7  4489a7b0020000       mov      dword ptr [rdi + 0x2b0], r12d
0000000142cbedae  c787b4020000ffffffff mov      dword ptr [rdi + 0x2b4], 0xffffffff
0000000142cbedb8  e99c000000           jmp      0x142cbee59
0000000142cbedbd  438d0cb6             lea      ecx, [r14 + r14*4]
0000000142cbedc1  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbedc6  c1e104               shl      ecx, 4
0000000142cbedc9  4533c9               xor      r9d, r9d
0000000142cbedcc  4d8bc5               mov      r8, r13
0000000142cbedcf  ba10000000           mov      edx, 0x10
0000000142cbedd4  e807f1feff           call     0x142cadee0
0000000142cbedd9  4f8d04b6             lea      r8, [r14 + r14*4]
0000000142cbeddd  33d2                 xor      edx, edx
0000000142cbeddf  49c1e004             shl      r8, 4
0000000142cbede3  488bc8               mov      rcx, rax
0000000142cbede6  488bd8               mov      rbx, rax
0000000142cbede9  e862fb2300           call     0x142efe950
0000000142cbedee  418d46ff             lea      eax, [r14 - 1]
0000000142cbedf2  48899fa0020000       mov      qword ptr [rdi + 0x2a0], rbx
0000000142cbedf9  4489b7ac020000       mov      dword ptr [rdi + 0x2ac], r14d
0000000142cbee00  418bcc               mov      ecx, r12d
0000000142cbee03  4489a7a8020000       mov      dword ptr [rdi + 0x2a8], r12d
0000000142cbee0a  4c89a7b0020000       mov      qword ptr [rdi + 0x2b0], r12
0000000142cbee11  85c0                 test     eax, eax
0000000142cbee13  7e2b                 jle      0x142cbee40
0000000142cbee15  498bd4               mov      rdx, r12
0000000142cbee18  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbee20  488b87a0020000       mov      rax, qword ptr [rdi + 0x2a0]
0000000142cbee27  488d5250             lea      rdx, [rdx + 0x50]
0000000142cbee2b  ffc1                 inc      ecx
0000000142cbee2d  894c10d0             mov      dword ptr [rax + rdx - 0x30], ecx
0000000142cbee31  448bb7ac020000       mov      r14d, dword ptr [rdi + 0x2ac]
0000000142cbee38  418d46ff             lea      eax, [r14 - 1]
0000000142cbee3c  3bc8                 cmp      ecx, eax
0000000142cbee3e  7ce0                 jl       0x142cbee20
0000000142cbee40  4963c6               movsxd   rax, r14d
0000000142cbee43  488d0c80             lea      rcx, [rax + rax*4]
0000000142cbee47  488b87a0020000       mov      rax, qword ptr [rdi + 0x2a0]
0000000142cbee4e  4803c9               add      rcx, rcx
0000000142cbee51  c744c8d0ffffffff     mov      dword ptr [rax + rcx*8 - 0x30], 0xffffffff
0000000142cbee59  4c637628             movsxd   r14, dword ptr [rsi + 0x28]
0000000142cbee5d  4585f6               test     r14d, r14d
0000000142cbee60  7524                 jne      0x142cbee86
0000000142cbee62  4c89a7b8020000       mov      qword ptr [rdi + 0x2b8], r12
0000000142cbee69  4c89a7c0020000       mov      qword ptr [rdi + 0x2c0], r12
0000000142cbee70  4489a7c8020000       mov      dword ptr [rdi + 0x2c8], r12d
0000000142cbee77  c787cc020000ffffffff mov      dword ptr [rdi + 0x2cc], 0xffffffff
0000000142cbee81  e9a7000000           jmp      0x142cbef2d
0000000142cbee86  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cbee8a  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbee8f  c1e106               shl      ecx, 6
0000000142cbee92  4533c9               xor      r9d, r9d
0000000142cbee95  4d8bc5               mov      r8, r13
0000000142cbee98  ba10000000           mov      edx, 0x10
0000000142cbee9d  e83ef0feff           call     0x142cadee0
0000000142cbeea2  4f8d0476             lea      r8, [r14 + r14*2]
0000000142cbeea6  33d2                 xor      edx, edx
0000000142cbeea8  49c1e006             shl      r8, 6
0000000142cbeeac  488bc8               mov      rcx, rax
0000000142cbeeaf  488bd8               mov      rbx, rax
0000000142cbeeb2  e899fa2300           call     0x142efe950
0000000142cbeeb7  418d46ff             lea      eax, [r14 - 1]
0000000142cbeebb  48899fb8020000       mov      qword ptr [rdi + 0x2b8], rbx
0000000142cbeec2  4489b7c4020000       mov      dword ptr [rdi + 0x2c4], r14d
0000000142cbeec9  418bcc               mov      ecx, r12d
0000000142cbeecc  4489a7c0020000       mov      dword ptr [rdi + 0x2c0], r12d
0000000142cbeed3  4c89a7c8020000       mov      qword ptr [rdi + 0x2c8], r12
0000000142cbeeda  85c0                 test     eax, eax
0000000142cbeedc  7e35                 jle      0x142cbef13
0000000142cbeede  498bd4               mov      rdx, r12
0000000142cbeee1  0f1f4000             nop      dword ptr [rax]
0000000142cbeee5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbeef0  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cbeef7  488d92c0000000       lea      rdx, [rdx + 0xc0]
0000000142cbeefe  ffc1                 inc      ecx
0000000142cbef00  894c02e0             mov      dword ptr [rdx + rax - 0x20], ecx
0000000142cbef04  448bb7c4020000       mov      r14d, dword ptr [rdi + 0x2c4]
0000000142cbef0b  418d46ff             lea      eax, [r14 - 1]
0000000142cbef0f  3bc8                 cmp      ecx, eax
0000000142cbef11  7cdd                 jl       0x142cbeef0
0000000142cbef13  4963c6               movsxd   rax, r14d
0000000142cbef16  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbef1a  488b87b8020000       mov      rax, qword ptr [rdi + 0x2b8]
0000000142cbef21  48c1e106             shl      rcx, 6
0000000142cbef25  c74401e0ffffffff     mov      dword ptr [rcx + rax - 0x20], 0xffffffff
0000000142cbef2d  48636e2c             movsxd   rbp, dword ptr [rsi + 0x2c]
0000000142cbef31  85ed                 test     ebp, ebp
0000000142cbef33  7524                 jne      0x142cbef59
0000000142cbef35  4c89a7d0020000       mov      qword ptr [rdi + 0x2d0], r12
0000000142cbef3c  4c89a7d8020000       mov      qword ptr [rdi + 0x2d8], r12
0000000142cbef43  4489a7e0020000       mov      dword ptr [rdi + 0x2e0], r12d
0000000142cbef4a  c787e4020000ffffffff mov      dword ptr [rdi + 0x2e4], 0xffffffff
0000000142cbef54  e98b000000           jmp      0x142cbefe4
0000000142cbef59  8bcd                 mov      ecx, ebp
0000000142cbef5b  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbef60  c1e105               shl      ecx, 5
0000000142cbef63  4533c9               xor      r9d, r9d
0000000142cbef66  4d8bc5               mov      r8, r13
0000000142cbef69  ba10000000           mov      edx, 0x10
0000000142cbef6e  e86deffeff           call     0x142cadee0
0000000142cbef73  4c8bc5               mov      r8, rbp
0000000142cbef76  33d2                 xor      edx, edx
0000000142cbef78  49c1e005             shl      r8, 5
0000000142cbef7c  488bc8               mov      rcx, rax
0000000142cbef7f  488bd8               mov      rbx, rax
0000000142cbef82  e8c9f92300           call     0x142efe950
0000000142cbef87  8d45ff               lea      eax, [rbp - 1]
0000000142cbef8a  48899fd0020000       mov      qword ptr [rdi + 0x2d0], rbx
0000000142cbef91  89afdc020000         mov      dword ptr [rdi + 0x2dc], ebp
0000000142cbef97  418bcc               mov      ecx, r12d
0000000142cbef9a  4489a7d8020000       mov      dword ptr [rdi + 0x2d8], r12d
0000000142cbefa1  4c89a7e0020000       mov      qword ptr [rdi + 0x2e0], r12
0000000142cbefa8  85c0                 test     eax, eax
0000000142cbefaa  7e22                 jle      0x142cbefce
0000000142cbefac  498bd4               mov      rdx, r12
0000000142cbefaf  90                   nop      
0000000142cbefb0  488b87d0020000       mov      rax, qword ptr [rdi + 0x2d0]
0000000142cbefb7  488d5220             lea      rdx, [rdx + 0x20]
0000000142cbefbb  ffc1                 inc      ecx
0000000142cbefbd  894c10f4             mov      dword ptr [rax + rdx - 0xc], ecx
0000000142cbefc1  8bafdc020000         mov      ebp, dword ptr [rdi + 0x2dc]
0000000142cbefc7  8d45ff               lea      eax, [rbp - 1]
0000000142cbefca  3bc8                 cmp      ecx, eax
0000000142cbefcc  7ce2                 jl       0x142cbefb0
0000000142cbefce  488b87d0020000       mov      rax, qword ptr [rdi + 0x2d0]
0000000142cbefd5  4863cd               movsxd   rcx, ebp
0000000142cbefd8  48c1e105             shl      rcx, 5
0000000142cbefdc  c74401f4ffffffff     mov      dword ptr [rcx + rax - 0xc], 0xffffffff
0000000142cbefe4  4c637630             movsxd   r14, dword ptr [rsi + 0x30]
0000000142cbefe8  4585f6               test     r14d, r14d
0000000142cbefeb  7524                 jne      0x142cbf011
0000000142cbefed  4c89a7e8020000       mov      qword ptr [rdi + 0x2e8], r12
0000000142cbeff4  4c89a7f0020000       mov      qword ptr [rdi + 0x2f0], r12
0000000142cbeffb  4489a7f8020000       mov      dword ptr [rdi + 0x2f8], r12d
0000000142cbf002  c787fc020000ffffffff mov      dword ptr [rdi + 0x2fc], 0xffffffff
0000000142cbf00c  e998000000           jmp      0x142cbf0a9
0000000142cbf011  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cbf015  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf01a  c1e104               shl      ecx, 4
0000000142cbf01d  4533c9               xor      r9d, r9d
0000000142cbf020  4d8bc5               mov      r8, r13
0000000142cbf023  ba10000000           mov      edx, 0x10
0000000142cbf028  e8b3eefeff           call     0x142cadee0
0000000142cbf02d  4f8d0476             lea      r8, [r14 + r14*2]
0000000142cbf031  33d2                 xor      edx, edx
0000000142cbf033  49c1e004             shl      r8, 4
0000000142cbf037  488bc8               mov      rcx, rax
0000000142cbf03a  488bd8               mov      rbx, rax
0000000142cbf03d  e80ef92300           call     0x142efe950
0000000142cbf042  418d46ff             lea      eax, [r14 - 1]
0000000142cbf046  48899fe8020000       mov      qword ptr [rdi + 0x2e8], rbx
0000000142cbf04d  4489b7f4020000       mov      dword ptr [rdi + 0x2f4], r14d
0000000142cbf054  418bcc               mov      ecx, r12d
0000000142cbf057  4489a7f0020000       mov      dword ptr [rdi + 0x2f0], r12d
0000000142cbf05e  4c89a7f8020000       mov      qword ptr [rdi + 0x2f8], r12
0000000142cbf065  85c0                 test     eax, eax
0000000142cbf067  7e27                 jle      0x142cbf090
0000000142cbf069  498bd4               mov      rdx, r12
0000000142cbf06c  0f1f4000             nop      dword ptr [rax]
0000000142cbf070  488b87e8020000       mov      rax, qword ptr [rdi + 0x2e8]
0000000142cbf077  488d5230             lea      rdx, [rdx + 0x30]
0000000142cbf07b  ffc1                 inc      ecx
0000000142cbf07d  894c02f4             mov      dword ptr [rdx + rax - 0xc], ecx
0000000142cbf081  448bb7f4020000       mov      r14d, dword ptr [rdi + 0x2f4]
0000000142cbf088  418d46ff             lea      eax, [r14 - 1]
0000000142cbf08c  3bc8                 cmp      ecx, eax
0000000142cbf08e  7ce0                 jl       0x142cbf070
0000000142cbf090  4963c6               movsxd   rax, r14d
0000000142cbf093  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbf097  488b87e8020000       mov      rax, qword ptr [rdi + 0x2e8]
0000000142cbf09e  4803c9               add      rcx, rcx
0000000142cbf0a1  c744c8f4ffffffff     mov      dword ptr [rax + rcx*8 - 0xc], 0xffffffff
0000000142cbf0a9  4c637634             movsxd   r14, dword ptr [rsi + 0x34]
0000000142cbf0ad  4585f6               test     r14d, r14d
0000000142cbf0b0  7524                 jne      0x142cbf0d6
0000000142cbf0b2  4c89a700030000       mov      qword ptr [rdi + 0x300], r12
0000000142cbf0b9  4c89a708030000       mov      qword ptr [rdi + 0x308], r12
0000000142cbf0c0  4489a710030000       mov      dword ptr [rdi + 0x310], r12d
0000000142cbf0c7  c78714030000ffffffff mov      dword ptr [rdi + 0x314], 0xffffffff
0000000142cbf0d1  e994000000           jmp      0x142cbf16a
0000000142cbf0d6  438d0cb6             lea      ecx, [r14 + r14*4]
0000000142cbf0da  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf0df  c1e104               shl      ecx, 4
0000000142cbf0e2  4533c9               xor      r9d, r9d
0000000142cbf0e5  4d8bc5               mov      r8, r13
0000000142cbf0e8  ba10000000           mov      edx, 0x10
0000000142cbf0ed  e8eeedfeff           call     0x142cadee0
0000000142cbf0f2  4f8d04b6             lea      r8, [r14 + r14*4]
0000000142cbf0f6  33d2                 xor      edx, edx
0000000142cbf0f8  49c1e004             shl      r8, 4
0000000142cbf0fc  488bc8               mov      rcx, rax
0000000142cbf0ff  488bd8               mov      rbx, rax
0000000142cbf102  e849f82300           call     0x142efe950
0000000142cbf107  418d46ff             lea      eax, [r14 - 1]
0000000142cbf10b  48899f00030000       mov      qword ptr [rdi + 0x300], rbx
0000000142cbf112  4489b70c030000       mov      dword ptr [rdi + 0x30c], r14d
0000000142cbf119  418bcc               mov      ecx, r12d
0000000142cbf11c  4489a708030000       mov      dword ptr [rdi + 0x308], r12d
0000000142cbf123  4c89a710030000       mov      qword ptr [rdi + 0x310], r12
0000000142cbf12a  85c0                 test     eax, eax
0000000142cbf12c  7e23                 jle      0x142cbf151
0000000142cbf12e  498bd4               mov      rdx, r12
0000000142cbf131  488b8700030000       mov      rax, qword ptr [rdi + 0x300]
0000000142cbf138  488d5250             lea      rdx, [rdx + 0x50]
0000000142cbf13c  ffc1                 inc      ecx
0000000142cbf13e  894c10fc             mov      dword ptr [rax + rdx - 4], ecx
0000000142cbf142  448bb70c030000       mov      r14d, dword ptr [rdi + 0x30c]
0000000142cbf149  418d46ff             lea      eax, [r14 - 1]
0000000142cbf14d  3bc8                 cmp      ecx, eax
0000000142cbf14f  7ce0                 jl       0x142cbf131
0000000142cbf151  4963c6               movsxd   rax, r14d
0000000142cbf154  488d0c80             lea      rcx, [rax + rax*4]
0000000142cbf158  488b8700030000       mov      rax, qword ptr [rdi + 0x300]
0000000142cbf15f  4803c9               add      rcx, rcx
0000000142cbf162  c744c8fcffffffff     mov      dword ptr [rax + rcx*8 - 4], 0xffffffff
0000000142cbf16a  4c637638             movsxd   r14, dword ptr [rsi + 0x38]
0000000142cbf16e  4585f6               test     r14d, r14d
0000000142cbf171  7524                 jne      0x142cbf197
0000000142cbf173  4c89a718030000       mov      qword ptr [rdi + 0x318], r12
0000000142cbf17a  4c89a720030000       mov      qword ptr [rdi + 0x320], r12
0000000142cbf181  4489a728030000       mov      dword ptr [rdi + 0x328], r12d
0000000142cbf188  c7872c030000ffffffff mov      dword ptr [rdi + 0x32c], 0xffffffff
0000000142cbf192  e994000000           jmp      0x142cbf22b
0000000142cbf197  438d0cb6             lea      ecx, [r14 + r14*4]
0000000142cbf19b  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf1a0  c1e104               shl      ecx, 4
0000000142cbf1a3  4533c9               xor      r9d, r9d
0000000142cbf1a6  4d8bc5               mov      r8, r13
0000000142cbf1a9  ba10000000           mov      edx, 0x10
0000000142cbf1ae  e82dedfeff           call     0x142cadee0
0000000142cbf1b3  4f8d04b6             lea      r8, [r14 + r14*4]
0000000142cbf1b7  33d2                 xor      edx, edx
0000000142cbf1b9  49c1e004             shl      r8, 4
0000000142cbf1bd  488bc8               mov      rcx, rax
0000000142cbf1c0  488bd8               mov      rbx, rax
0000000142cbf1c3  e888f72300           call     0x142efe950
0000000142cbf1c8  418d46ff             lea      eax, [r14 - 1]
0000000142cbf1cc  48899f18030000       mov      qword ptr [rdi + 0x318], rbx
0000000142cbf1d3  4489b724030000       mov      dword ptr [rdi + 0x324], r14d
0000000142cbf1da  418bcc               mov      ecx, r12d
0000000142cbf1dd  4489a720030000       mov      dword ptr [rdi + 0x320], r12d
0000000142cbf1e4  4c89a728030000       mov      qword ptr [rdi + 0x328], r12
0000000142cbf1eb  85c0                 test     eax, eax
0000000142cbf1ed  7e23                 jle      0x142cbf212
0000000142cbf1ef  498bd4               mov      rdx, r12
0000000142cbf1f2  488b8718030000       mov      rax, qword ptr [rdi + 0x318]
0000000142cbf1f9  488d5250             lea      rdx, [rdx + 0x50]
0000000142cbf1fd  ffc1                 inc      ecx
0000000142cbf1ff  894c02fc             mov      dword ptr [rdx + rax - 4], ecx
0000000142cbf203  448bb724030000       mov      r14d, dword ptr [rdi + 0x324]
0000000142cbf20a  418d46ff             lea      eax, [r14 - 1]
0000000142cbf20e  3bc8                 cmp      ecx, eax
0000000142cbf210  7ce0                 jl       0x142cbf1f2
0000000142cbf212  4963c6               movsxd   rax, r14d
0000000142cbf215  488d0c80             lea      rcx, [rax + rax*4]
0000000142cbf219  488b8718030000       mov      rax, qword ptr [rdi + 0x318]
0000000142cbf220  4803c9               add      rcx, rcx
0000000142cbf223  c744c8fcffffffff     mov      dword ptr [rax + rcx*8 - 4], 0xffffffff
0000000142cbf22b  4c63763c             movsxd   r14, dword ptr [rsi + 0x3c]
0000000142cbf22f  4585f6               test     r14d, r14d
0000000142cbf232  7524                 jne      0x142cbf258
0000000142cbf234  4c89a730030000       mov      qword ptr [rdi + 0x330], r12
0000000142cbf23b  4c89a738030000       mov      qword ptr [rdi + 0x338], r12
0000000142cbf242  4489a740030000       mov      dword ptr [rdi + 0x340], r12d
0000000142cbf249  c78744030000ffffffff mov      dword ptr [rdi + 0x344], 0xffffffff
0000000142cbf253  e994000000           jmp      0x142cbf2ec
0000000142cbf258  438d0cb6             lea      ecx, [r14 + r14*4]
0000000142cbf25c  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf261  c1e104               shl      ecx, 4
0000000142cbf264  4533c9               xor      r9d, r9d
0000000142cbf267  4d8bc5               mov      r8, r13
0000000142cbf26a  ba10000000           mov      edx, 0x10
0000000142cbf26f  e86cecfeff           call     0x142cadee0
0000000142cbf274  4f8d04b6             lea      r8, [r14 + r14*4]
0000000142cbf278  33d2                 xor      edx, edx
0000000142cbf27a  49c1e004             shl      r8, 4
0000000142cbf27e  488bc8               mov      rcx, rax
0000000142cbf281  488bd8               mov      rbx, rax
0000000142cbf284  e8c7f62300           call     0x142efe950
0000000142cbf289  418d46ff             lea      eax, [r14 - 1]
0000000142cbf28d  48899f30030000       mov      qword ptr [rdi + 0x330], rbx
0000000142cbf294  4489b73c030000       mov      dword ptr [rdi + 0x33c], r14d
0000000142cbf29b  418bcc               mov      ecx, r12d
0000000142cbf29e  4489a738030000       mov      dword ptr [rdi + 0x338], r12d
0000000142cbf2a5  4c89a740030000       mov      qword ptr [rdi + 0x340], r12
0000000142cbf2ac  85c0                 test     eax, eax
0000000142cbf2ae  7e23                 jle      0x142cbf2d3
0000000142cbf2b0  498bd4               mov      rdx, r12
0000000142cbf2b3  488b8730030000       mov      rax, qword ptr [rdi + 0x330]
0000000142cbf2ba  488d5250             lea      rdx, [rdx + 0x50]
0000000142cbf2be  ffc1                 inc      ecx
0000000142cbf2c0  894c10f8             mov      dword ptr [rax + rdx - 8], ecx
0000000142cbf2c4  448bb73c030000       mov      r14d, dword ptr [rdi + 0x33c]
0000000142cbf2cb  418d46ff             lea      eax, [r14 - 1]
0000000142cbf2cf  3bc8                 cmp      ecx, eax
0000000142cbf2d1  7ce0                 jl       0x142cbf2b3
0000000142cbf2d3  4963c6               movsxd   rax, r14d
0000000142cbf2d6  488d0c80             lea      rcx, [rax + rax*4]
0000000142cbf2da  488b8730030000       mov      rax, qword ptr [rdi + 0x330]
0000000142cbf2e1  4803c9               add      rcx, rcx
0000000142cbf2e4  c744c8f8ffffffff     mov      dword ptr [rax + rcx*8 - 8], 0xffffffff
0000000142cbf2ec  448b7e44             mov      r15d, dword ptr [rsi + 0x44]
0000000142cbf2f0  44037e40             add      r15d, dword ptr [rsi + 0x40]
0000000142cbf2f4  7524                 jne      0x142cbf31a
0000000142cbf2f6  4c89a748030000       mov      qword ptr [rdi + 0x348], r12
0000000142cbf2fd  4c89a750030000       mov      qword ptr [rdi + 0x350], r12
0000000142cbf304  4489a758030000       mov      dword ptr [rdi + 0x358], r12d
0000000142cbf30b  c7875c030000ffffffff mov      dword ptr [rdi + 0x35c], 0xffffffff
0000000142cbf315  e99c000000           jmp      0x142cbf3b6
0000000142cbf31a  416bcf58             imul     ecx, r15d, 0x58
0000000142cbf31e  4533c9               xor      r9d, r9d
0000000142cbf321  4d8bc5               mov      r8, r13
0000000142cbf324  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf329  ba10000000           mov      edx, 0x10
0000000142cbf32e  e8adebfeff           call     0x142cadee0
0000000142cbf333  4963cf               movsxd   rcx, r15d
0000000142cbf336  33d2                 xor      edx, edx
0000000142cbf338  4c6bc158             imul     r8, rcx, 0x58
0000000142cbf33c  488bc8               mov      rcx, rax
0000000142cbf33f  488bd8               mov      rbx, rax
0000000142cbf342  e809f62300           call     0x142efe950
0000000142cbf347  418d47ff             lea      eax, [r15 - 1]
0000000142cbf34b  48899f48030000       mov      qword ptr [rdi + 0x348], rbx
0000000142cbf352  4489bf54030000       mov      dword ptr [rdi + 0x354], r15d
0000000142cbf359  418bcc               mov      ecx, r12d
0000000142cbf35c  4489a750030000       mov      dword ptr [rdi + 0x350], r12d
0000000142cbf363  458bc7               mov      r8d, r15d
0000000142cbf366  4c89a758030000       mov      qword ptr [rdi + 0x358], r12
0000000142cbf36d  85c0                 test     eax, eax
0000000142cbf36f  7e2f                 jle      0x142cbf3a0
0000000142cbf371  498bd4               mov      rdx, r12
0000000142cbf374  0f1f4000             nop      dword ptr [rax]
0000000142cbf378  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbf380  488b8748030000       mov      rax, qword ptr [rdi + 0x348]
0000000142cbf387  488d5258             lea      rdx, [rdx + 0x58]
0000000142cbf38b  ffc1                 inc      ecx
0000000142cbf38d  894c02b4             mov      dword ptr [rdx + rax - 0x4c], ecx
0000000142cbf391  448b8754030000       mov      r8d, dword ptr [rdi + 0x354]
0000000142cbf398  418d40ff             lea      eax, [r8 - 1]
0000000142cbf39c  3bc8                 cmp      ecx, eax
0000000142cbf39e  7ce0                 jl       0x142cbf380
0000000142cbf3a0  4963c0               movsxd   rax, r8d
0000000142cbf3a3  486bc858             imul     rcx, rax, 0x58
0000000142cbf3a7  488b8748030000       mov      rax, qword ptr [rdi + 0x348]
0000000142cbf3ae  c74401b4ffffffff     mov      dword ptr [rcx + rax - 0x4c], 0xffffffff
0000000142cbf3b6  4c637640             movsxd   r14, dword ptr [rsi + 0x40]
0000000142cbf3ba  4585f6               test     r14d, r14d
0000000142cbf3bd  7524                 jne      0x142cbf3e3
0000000142cbf3bf  4c89a760030000       mov      qword ptr [rdi + 0x360], r12
0000000142cbf3c6  4c89a768030000       mov      qword ptr [rdi + 0x368], r12
0000000142cbf3cd  4489a770030000       mov      dword ptr [rdi + 0x370], r12d
0000000142cbf3d4  c78774030000ffffffff mov      dword ptr [rdi + 0x374], 0xffffffff
0000000142cbf3de  e993000000           jmp      0x142cbf476
0000000142cbf3e3  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cbf3e7  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf3ec  c1e103               shl      ecx, 3
0000000142cbf3ef  4533c9               xor      r9d, r9d
0000000142cbf3f2  4d8bc5               mov      r8, r13
0000000142cbf3f5  ba10000000           mov      edx, 0x10
0000000142cbf3fa  e8e1eafeff           call     0x142cadee0
0000000142cbf3ff  4f8d0476             lea      r8, [r14 + r14*2]
0000000142cbf403  33d2                 xor      edx, edx
0000000142cbf405  49c1e003             shl      r8, 3
0000000142cbf409  488bc8               mov      rcx, rax
0000000142cbf40c  488bd8               mov      rbx, rax
0000000142cbf40f  e83cf52300           call     0x142efe950
0000000142cbf414  418d46ff             lea      eax, [r14 - 1]
0000000142cbf418  48899f60030000       mov      qword ptr [rdi + 0x360], rbx
0000000142cbf41f  4489b76c030000       mov      dword ptr [rdi + 0x36c], r14d
0000000142cbf426  418bcc               mov      ecx, r12d
0000000142cbf429  4489a768030000       mov      dword ptr [rdi + 0x368], r12d
0000000142cbf430  4c89a770030000       mov      qword ptr [rdi + 0x370], r12
0000000142cbf437  85c0                 test     eax, eax
0000000142cbf439  7e25                 jle      0x142cbf460
0000000142cbf43b  498bd4               mov      rdx, r12
0000000142cbf43e  6690                 nop      
0000000142cbf440  488b8760030000       mov      rax, qword ptr [rdi + 0x360]
0000000142cbf447  488d5218             lea      rdx, [rdx + 0x18]
0000000142cbf44b  ffc1                 inc      ecx
0000000142cbf44d  894c02e8             mov      dword ptr [rdx + rax - 0x18], ecx
0000000142cbf451  448bb76c030000       mov      r14d, dword ptr [rdi + 0x36c]
0000000142cbf458  418d46ff             lea      eax, [r14 - 1]
0000000142cbf45c  3bc8                 cmp      ecx, eax
0000000142cbf45e  7ce0                 jl       0x142cbf440
0000000142cbf460  4963c6               movsxd   rax, r14d
0000000142cbf463  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbf467  488b8760030000       mov      rax, qword ptr [rdi + 0x360]
0000000142cbf46e  c744c8e8ffffffff     mov      dword ptr [rax + rcx*8 - 0x18], 0xffffffff
0000000142cbf476  48636e44             movsxd   rbp, dword ptr [rsi + 0x44]
0000000142cbf47a  85ed                 test     ebp, ebp
0000000142cbf47c  7524                 jne      0x142cbf4a2
0000000142cbf47e  4c89a778030000       mov      qword ptr [rdi + 0x378], r12
0000000142cbf485  4c89a780030000       mov      qword ptr [rdi + 0x380], r12
0000000142cbf48c  4489a788030000       mov      dword ptr [rdi + 0x388], r12d
0000000142cbf493  c7878c030000ffffffff mov      dword ptr [rdi + 0x38c], 0xffffffff
0000000142cbf49d  e992000000           jmp      0x142cbf534
0000000142cbf4a2  8bcd                 mov      ecx, ebp
0000000142cbf4a4  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf4a9  c1e106               shl      ecx, 6
0000000142cbf4ac  4533c9               xor      r9d, r9d
0000000142cbf4af  4d8bc5               mov      r8, r13
0000000142cbf4b2  ba10000000           mov      edx, 0x10
0000000142cbf4b7  e824eafeff           call     0x142cadee0
0000000142cbf4bc  4c8bc5               mov      r8, rbp
0000000142cbf4bf  33d2                 xor      edx, edx
0000000142cbf4c1  49c1e006             shl      r8, 6
0000000142cbf4c5  488bc8               mov      rcx, rax
0000000142cbf4c8  488bd8               mov      rbx, rax
0000000142cbf4cb  e880f42300           call     0x142efe950
0000000142cbf4d0  8d45ff               lea      eax, [rbp - 1]
0000000142cbf4d3  48899f78030000       mov      qword ptr [rdi + 0x378], rbx
0000000142cbf4da  89af84030000         mov      dword ptr [rdi + 0x384], ebp
0000000142cbf4e0  418bcc               mov      ecx, r12d
0000000142cbf4e3  4489a780030000       mov      dword ptr [rdi + 0x380], r12d
0000000142cbf4ea  4c89a788030000       mov      qword ptr [rdi + 0x388], r12
0000000142cbf4f1  85c0                 test     eax, eax
0000000142cbf4f3  7e29                 jle      0x142cbf51e
0000000142cbf4f5  498bd4               mov      rdx, r12
0000000142cbf4f8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbf500  488b8778030000       mov      rax, qword ptr [rdi + 0x378]
0000000142cbf507  488d5240             lea      rdx, [rdx + 0x40]
0000000142cbf50b  ffc1                 inc      ecx
0000000142cbf50d  894c02c0             mov      dword ptr [rdx + rax - 0x40], ecx
0000000142cbf511  8baf84030000         mov      ebp, dword ptr [rdi + 0x384]
0000000142cbf517  8d45ff               lea      eax, [rbp - 1]
0000000142cbf51a  3bc8                 cmp      ecx, eax
0000000142cbf51c  7ce2                 jl       0x142cbf500
0000000142cbf51e  488b8778030000       mov      rax, qword ptr [rdi + 0x378]
0000000142cbf525  4863cd               movsxd   rcx, ebp
0000000142cbf528  48c1e106             shl      rcx, 6
0000000142cbf52c  c74401c0ffffffff     mov      dword ptr [rcx + rax - 0x40], 0xffffffff
0000000142cbf534  4c89a780040000       mov      qword ptr [rdi + 0x480], r12
0000000142cbf53b  4c89a788040000       mov      qword ptr [rdi + 0x488], r12
0000000142cbf542  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000142cbf545  85c0                 test     eax, eax
0000000142cbf547  7e37                 jle      0x142cbf580
0000000142cbf549  488b8f80040000       mov      rcx, qword ptr [rdi + 0x480]
0000000142cbf550  898788040000         mov      dword ptr [rdi + 0x488], eax
0000000142cbf556  e8a5e9feff           call     0x142cadf00
0000000142cbf55b  8b8f88040000         mov      ecx, dword ptr [rdi + 0x488]
0000000142cbf561  4533c9               xor      r9d, r9d
0000000142cbf564  c1e102               shl      ecx, 2
0000000142cbf567  4d8bc5               mov      r8, r13
0000000142cbf56a  ba10000000           mov      edx, 0x10
0000000142cbf56f  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf574  e867e9feff           call     0x142cadee0
0000000142cbf579  48898780040000       mov      qword ptr [rdi + 0x480], rax
0000000142cbf580  4c89a790040000       mov      qword ptr [rdi + 0x490], r12
0000000142cbf587  4c89a798040000       mov      qword ptr [rdi + 0x498], r12
0000000142cbf58e  4585ff               test     r15d, r15d
0000000142cbf591  7e38                 jle      0x142cbf5cb
0000000142cbf593  488b8f90040000       mov      rcx, qword ptr [rdi + 0x490]
0000000142cbf59a  4489bf98040000       mov      dword ptr [rdi + 0x498], r15d
0000000142cbf5a1  e85ae9feff           call     0x142cadf00
0000000142cbf5a6  8b8f98040000         mov      ecx, dword ptr [rdi + 0x498]
0000000142cbf5ac  4533c9               xor      r9d, r9d
0000000142cbf5af  c1e102               shl      ecx, 2
0000000142cbf5b2  4d8bc5               mov      r8, r13
0000000142cbf5b5  ba10000000           mov      edx, 0x10
0000000142cbf5ba  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf5bf  e81ce9feff           call     0x142cadee0
0000000142cbf5c4  48898790040000       mov      qword ptr [rdi + 0x490], rax
0000000142cbf5cb  488d8f18010000       lea      rcx, [rdi + 0x118]
0000000142cbf5d2  e859569dff           call     0x142694c30
0000000142cbf5d7  8b6e68               mov      ebp, dword ptr [rsi + 0x68]
0000000142cbf5da  4c8d7e4c             lea      r15, [rsi + 0x4c]
0000000142cbf5de  036e64               add      ebp, dword ptr [rsi + 0x64]
0000000142cbf5e1  036e60               add      ebp, dword ptr [rsi + 0x60]
0000000142cbf5e4  036e5c               add      ebp, dword ptr [rsi + 0x5c]
0000000142cbf5e7  036e54               add      ebp, dword ptr [rsi + 0x54]
0000000142cbf5ea  41032f               add      ebp, dword ptr [r15]
0000000142cbf5ed  7524                 jne      0x142cbf613
0000000142cbf5ef  4c89a790030000       mov      qword ptr [rdi + 0x390], r12
0000000142cbf5f6  4c89a798030000       mov      qword ptr [rdi + 0x398], r12
0000000142cbf5fd  4489a7a0030000       mov      dword ptr [rdi + 0x3a0], r12d
0000000142cbf604  c787a4030000ffffffff mov      dword ptr [rdi + 0x3a4], 0xffffffff
0000000142cbf60e  e99b000000           jmp      0x142cbf6ae
0000000142cbf613  69cde0000000         imul     ecx, ebp, 0xe0
0000000142cbf619  4533c9               xor      r9d, r9d
0000000142cbf61c  4d8bc5               mov      r8, r13
0000000142cbf61f  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf624  ba10000000           mov      edx, 0x10
0000000142cbf629  e8b2e8feff           call     0x142cadee0
0000000142cbf62e  4863cd               movsxd   rcx, ebp
0000000142cbf631  33d2                 xor      edx, edx
0000000142cbf633  4c69c1e0000000       imul     r8, rcx, 0xe0
0000000142cbf63a  488bc8               mov      rcx, rax
0000000142cbf63d  488bd8               mov      rbx, rax
0000000142cbf640  e80bf32300           call     0x142efe950
0000000142cbf645  8d45ff               lea      eax, [rbp - 1]
0000000142cbf648  48899f90030000       mov      qword ptr [rdi + 0x390], rbx
0000000142cbf64f  89af9c030000         mov      dword ptr [rdi + 0x39c], ebp
0000000142cbf655  418bcc               mov      ecx, r12d
0000000142cbf658  4489a798030000       mov      dword ptr [rdi + 0x398], r12d
0000000142cbf65f  4c89a7a0030000       mov      qword ptr [rdi + 0x3a0], r12
0000000142cbf666  85c0                 test     eax, eax
0000000142cbf668  7e2b                 jle      0x142cbf695
0000000142cbf66a  498bd4               mov      rdx, r12
0000000142cbf66d  0f1f00               nop      dword ptr [rax]
0000000142cbf670  488b8790030000       mov      rax, qword ptr [rdi + 0x390]
0000000142cbf677  488d92e0000000       lea      rdx, [rdx + 0xe0]
0000000142cbf67e  ffc1                 inc      ecx
0000000142cbf680  894c02cc             mov      dword ptr [rdx + rax - 0x34], ecx
0000000142cbf684  8baf9c030000         mov      ebp, dword ptr [rdi + 0x39c]
0000000142cbf68a  8d45ff               lea      eax, [rbp - 1]
0000000142cbf68d  3bc8                 cmp      ecx, eax
0000000142cbf68f  7cdf                 jl       0x142cbf670
0000000142cbf691  4c8d7e4c             lea      r15, [rsi + 0x4c]
0000000142cbf695  4863c5               movsxd   rax, ebp
0000000142cbf698  4869c8e0000000       imul     rcx, rax, 0xe0
0000000142cbf69f  488b8790030000       mov      rax, qword ptr [rdi + 0x390]
0000000142cbf6a6  c74401ccffffffff     mov      dword ptr [rcx + rax - 0x34], 0xffffffff
0000000142cbf6ae  4c637648             movsxd   r14, dword ptr [rsi + 0x48]
0000000142cbf6b2  4585f6               test     r14d, r14d
0000000142cbf6b5  7524                 jne      0x142cbf6db
0000000142cbf6b7  4c89a7a8030000       mov      qword ptr [rdi + 0x3a8], r12
0000000142cbf6be  4c89a7b0030000       mov      qword ptr [rdi + 0x3b0], r12
0000000142cbf6c5  4489a7b8030000       mov      dword ptr [rdi + 0x3b8], r12d
0000000142cbf6cc  c787bc030000ffffffff mov      dword ptr [rdi + 0x3bc], 0xffffffff
0000000142cbf6d6  e9a3000000           jmp      0x142cbf77e
0000000142cbf6db  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cbf6df  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf6e4  c1e105               shl      ecx, 5
0000000142cbf6e7  4533c9               xor      r9d, r9d
0000000142cbf6ea  4d8bc5               mov      r8, r13
0000000142cbf6ed  ba10000000           mov      edx, 0x10
0000000142cbf6f2  e8e9e7feff           call     0x142cadee0
0000000142cbf6f7  4f8d0476             lea      r8, [r14 + r14*2]
0000000142cbf6fb  33d2                 xor      edx, edx
0000000142cbf6fd  49c1e005             shl      r8, 5
0000000142cbf701  488bc8               mov      rcx, rax
0000000142cbf704  488bd8               mov      rbx, rax
0000000142cbf707  e844f22300           call     0x142efe950
0000000142cbf70c  418d46ff             lea      eax, [r14 - 1]
0000000142cbf710  48899fa8030000       mov      qword ptr [rdi + 0x3a8], rbx
0000000142cbf717  4489b7b4030000       mov      dword ptr [rdi + 0x3b4], r14d
0000000142cbf71e  418bcc               mov      ecx, r12d
0000000142cbf721  4489a7b0030000       mov      dword ptr [rdi + 0x3b0], r12d
0000000142cbf728  4c89a7b8030000       mov      qword ptr [rdi + 0x3b8], r12
0000000142cbf72f  85c0                 test     eax, eax
0000000142cbf731  7e31                 jle      0x142cbf764
0000000142cbf733  498bd4               mov      rdx, r12
0000000142cbf736  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbf740  488b87a8030000       mov      rax, qword ptr [rdi + 0x3a8]
0000000142cbf747  488d5260             lea      rdx, [rdx + 0x60]
0000000142cbf74b  ffc1                 inc      ecx
0000000142cbf74d  894c02a0             mov      dword ptr [rdx + rax - 0x60], ecx
0000000142cbf751  448bb7b4030000       mov      r14d, dword ptr [rdi + 0x3b4]
0000000142cbf758  418d46ff             lea      eax, [r14 - 1]
0000000142cbf75c  3bc8                 cmp      ecx, eax
0000000142cbf75e  7ce0                 jl       0x142cbf740
0000000142cbf760  4c8d7e4c             lea      r15, [rsi + 0x4c]
0000000142cbf764  4963c6               movsxd   rax, r14d
0000000142cbf767  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbf76b  488b87a8030000       mov      rax, qword ptr [rdi + 0x3a8]
0000000142cbf772  48c1e105             shl      rcx, 5
0000000142cbf776  c74401a0ffffffff     mov      dword ptr [rcx + rax - 0x60], 0xffffffff
0000000142cbf77e  49632f               movsxd   rbp, dword ptr [r15]
0000000142cbf781  85ed                 test     ebp, ebp
0000000142cbf783  7524                 jne      0x142cbf7a9
0000000142cbf785  4c89a7c0030000       mov      qword ptr [rdi + 0x3c0], r12
0000000142cbf78c  4c89a7c8030000       mov      qword ptr [rdi + 0x3c8], r12
0000000142cbf793  4489a7d0030000       mov      dword ptr [rdi + 0x3d0], r12d
0000000142cbf79a  c787d4030000ffffffff mov      dword ptr [rdi + 0x3d4], 0xffffffff
0000000142cbf7a4  e997000000           jmp      0x142cbf840
0000000142cbf7a9  69cd10010000         imul     ecx, ebp, 0x110
0000000142cbf7af  4533c9               xor      r9d, r9d
0000000142cbf7b2  4d8bc5               mov      r8, r13
0000000142cbf7b5  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf7ba  ba10000000           mov      edx, 0x10
0000000142cbf7bf  e81ce7feff           call     0x142cadee0
0000000142cbf7c4  4c69c510010000       imul     r8, rbp, 0x110
0000000142cbf7cb  33d2                 xor      edx, edx
0000000142cbf7cd  488bc8               mov      rcx, rax
0000000142cbf7d0  488bd8               mov      rbx, rax
0000000142cbf7d3  e878f12300           call     0x142efe950
0000000142cbf7d8  8d45ff               lea      eax, [rbp - 1]
0000000142cbf7db  48899fc0030000       mov      qword ptr [rdi + 0x3c0], rbx
0000000142cbf7e2  89afcc030000         mov      dword ptr [rdi + 0x3cc], ebp
0000000142cbf7e8  418bcc               mov      ecx, r12d
0000000142cbf7eb  4489a7c8030000       mov      dword ptr [rdi + 0x3c8], r12d
0000000142cbf7f2  4c89a7d0030000       mov      qword ptr [rdi + 0x3d0], r12
0000000142cbf7f9  85c0                 test     eax, eax
0000000142cbf7fb  7e27                 jle      0x142cbf824
0000000142cbf7fd  498bd4               mov      rdx, r12
0000000142cbf800  488b87c0030000       mov      rax, qword ptr [rdi + 0x3c0]
0000000142cbf807  488d9210010000       lea      rdx, [rdx + 0x110]
0000000142cbf80e  ffc1                 inc      ecx
0000000142cbf810  898c02f0feffff       mov      dword ptr [rdx + rax - 0x110], ecx
0000000142cbf817  8bafcc030000         mov      ebp, dword ptr [rdi + 0x3cc]
0000000142cbf81d  8d45ff               lea      eax, [rbp - 1]
0000000142cbf820  3bc8                 cmp      ecx, eax
0000000142cbf822  7cdc                 jl       0x142cbf800
0000000142cbf824  4863c5               movsxd   rax, ebp
0000000142cbf827  4869c810010000       imul     rcx, rax, 0x110
0000000142cbf82e  488b87c0030000       mov      rax, qword ptr [rdi + 0x3c0]
0000000142cbf835  c78401f0feffffffffffff mov      dword ptr [rcx + rax - 0x110], 0xffffffff
0000000142cbf840  48636e50             movsxd   rbp, dword ptr [rsi + 0x50]
0000000142cbf844  85ed                 test     ebp, ebp
0000000142cbf846  7524                 jne      0x142cbf86c
0000000142cbf848  4c89a7d8030000       mov      qword ptr [rdi + 0x3d8], r12
0000000142cbf84f  4c89a7e0030000       mov      qword ptr [rdi + 0x3e0], r12
0000000142cbf856  4489a7e8030000       mov      dword ptr [rdi + 0x3e8], r12d
0000000142cbf85d  c787ec030000ffffffff mov      dword ptr [rdi + 0x3ec], 0xffffffff
0000000142cbf867  e994000000           jmp      0x142cbf900
0000000142cbf86c  8d0cad00000000       lea      ecx, [rbp*4]
0000000142cbf873  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf878  4533c9               xor      r9d, r9d
0000000142cbf87b  4d8bc5               mov      r8, r13
0000000142cbf87e  ba10000000           mov      edx, 0x10
0000000142cbf883  e858e6feff           call     0x142cadee0
0000000142cbf888  4c8bc5               mov      r8, rbp
0000000142cbf88b  33d2                 xor      edx, edx
0000000142cbf88d  49c1e002             shl      r8, 2
0000000142cbf891  488bc8               mov      rcx, rax
0000000142cbf894  488bd8               mov      rbx, rax
0000000142cbf897  e8b4f02300           call     0x142efe950
0000000142cbf89c  8d45ff               lea      eax, [rbp - 1]
0000000142cbf89f  48899fd8030000       mov      qword ptr [rdi + 0x3d8], rbx
0000000142cbf8a6  89afe4030000         mov      dword ptr [rdi + 0x3e4], ebp
0000000142cbf8ac  418bcc               mov      ecx, r12d
0000000142cbf8af  4489a7e0030000       mov      dword ptr [rdi + 0x3e0], r12d
0000000142cbf8b6  4c89a7e8030000       mov      qword ptr [rdi + 0x3e8], r12
0000000142cbf8bd  85c0                 test     eax, eax
0000000142cbf8bf  7e2d                 jle      0x142cbf8ee
0000000142cbf8c1  498bd4               mov      rdx, r12
0000000142cbf8c4  0f1f4000             nop      dword ptr [rax]
0000000142cbf8c8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbf8d0  488b87d8030000       mov      rax, qword ptr [rdi + 0x3d8]
0000000142cbf8d7  488d5204             lea      rdx, [rdx + 4]
0000000142cbf8db  ffc1                 inc      ecx
0000000142cbf8dd  894c02fc             mov      dword ptr [rdx + rax - 4], ecx
0000000142cbf8e1  8bafe4030000         mov      ebp, dword ptr [rdi + 0x3e4]
0000000142cbf8e7  8d45ff               lea      eax, [rbp - 1]
0000000142cbf8ea  3bc8                 cmp      ecx, eax
0000000142cbf8ec  7ce2                 jl       0x142cbf8d0
0000000142cbf8ee  488b87d8030000       mov      rax, qword ptr [rdi + 0x3d8]
0000000142cbf8f5  4863cd               movsxd   rcx, ebp
0000000142cbf8f8  c74488fcffffffff     mov      dword ptr [rax + rcx*4 - 4], 0xffffffff
0000000142cbf900  4c637654             movsxd   r14, dword ptr [rsi + 0x54]
0000000142cbf904  4585f6               test     r14d, r14d
0000000142cbf907  7524                 jne      0x142cbf92d
0000000142cbf909  4c89a7f0030000       mov      qword ptr [rdi + 0x3f0], r12
0000000142cbf910  4c89a7f8030000       mov      qword ptr [rdi + 0x3f8], r12
0000000142cbf917  4489a700040000       mov      dword ptr [rdi + 0x400], r12d
0000000142cbf91e  c78704040000ffffffff mov      dword ptr [rdi + 0x404], 0xffffffff
0000000142cbf928  e9a6000000           jmp      0x142cbf9d3
0000000142cbf92d  438d0cf6             lea      ecx, [r14 + r14*8]
0000000142cbf931  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbf936  c1e105               shl      ecx, 5
0000000142cbf939  4533c9               xor      r9d, r9d
0000000142cbf93c  4d8bc5               mov      r8, r13
0000000142cbf93f  ba10000000           mov      edx, 0x10
0000000142cbf944  e897e5feff           call     0x142cadee0
0000000142cbf949  4f8d04f6             lea      r8, [r14 + r14*8]
0000000142cbf94d  33d2                 xor      edx, edx
0000000142cbf94f  49c1e005             shl      r8, 5
0000000142cbf953  488bc8               mov      rcx, rax
0000000142cbf956  488bd8               mov      rbx, rax
0000000142cbf959  e8f2ef2300           call     0x142efe950
0000000142cbf95e  418d46ff             lea      eax, [r14 - 1]
0000000142cbf962  48899ff0030000       mov      qword ptr [rdi + 0x3f0], rbx
0000000142cbf969  4489b7fc030000       mov      dword ptr [rdi + 0x3fc], r14d
0000000142cbf970  418bcc               mov      ecx, r12d
0000000142cbf973  4489a7f8030000       mov      dword ptr [rdi + 0x3f8], r12d
0000000142cbf97a  4c89a700040000       mov      qword ptr [rdi + 0x400], r12
0000000142cbf981  85c0                 test     eax, eax
0000000142cbf983  7e31                 jle      0x142cbf9b6
0000000142cbf985  498bd4               mov      rdx, r12
0000000142cbf988  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbf990  488b87f0030000       mov      rax, qword ptr [rdi + 0x3f0]
0000000142cbf997  488d9220010000       lea      rdx, [rdx + 0x120]
0000000142cbf99e  ffc1                 inc      ecx
0000000142cbf9a0  898c02e0feffff       mov      dword ptr [rdx + rax - 0x120], ecx
0000000142cbf9a7  448bb7fc030000       mov      r14d, dword ptr [rdi + 0x3fc]
0000000142cbf9ae  418d46ff             lea      eax, [r14 - 1]
0000000142cbf9b2  3bc8                 cmp      ecx, eax
0000000142cbf9b4  7cda                 jl       0x142cbf990
0000000142cbf9b6  4963c6               movsxd   rax, r14d
0000000142cbf9b9  488d0cc0             lea      rcx, [rax + rax*8]
0000000142cbf9bd  488b87f0030000       mov      rax, qword ptr [rdi + 0x3f0]
0000000142cbf9c4  48c1e105             shl      rcx, 5
0000000142cbf9c8  c78401e0feffffffffffff mov      dword ptr [rcx + rax - 0x120], 0xffffffff
0000000142cbf9d3  48636e58             movsxd   rbp, dword ptr [rsi + 0x58]
0000000142cbf9d7  85ed                 test     ebp, ebp
0000000142cbf9d9  7524                 jne      0x142cbf9ff
0000000142cbf9db  4c89a708040000       mov      qword ptr [rdi + 0x408], r12
0000000142cbf9e2  4c89a710040000       mov      qword ptr [rdi + 0x410], r12
0000000142cbf9e9  4489a718040000       mov      dword ptr [rdi + 0x418], r12d
0000000142cbf9f0  c7871c040000ffffffff mov      dword ptr [rdi + 0x41c], 0xffffffff
0000000142cbf9fa  e9a1000000           jmp      0x142cbfaa0
0000000142cbf9ff  69cdd0010000         imul     ecx, ebp, 0x1d0
0000000142cbfa05  4533c9               xor      r9d, r9d
0000000142cbfa08  4d8bc5               mov      r8, r13
0000000142cbfa0b  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfa10  ba10000000           mov      edx, 0x10
0000000142cbfa15  e8c6e4feff           call     0x142cadee0
0000000142cbfa1a  4c69c5d0010000       imul     r8, rbp, 0x1d0
0000000142cbfa21  33d2                 xor      edx, edx
0000000142cbfa23  488bc8               mov      rcx, rax
0000000142cbfa26  488bd8               mov      rbx, rax
0000000142cbfa29  e822ef2300           call     0x142efe950
0000000142cbfa2e  8d45ff               lea      eax, [rbp - 1]
0000000142cbfa31  48899f08040000       mov      qword ptr [rdi + 0x408], rbx
0000000142cbfa38  89af14040000         mov      dword ptr [rdi + 0x414], ebp
0000000142cbfa3e  418bcc               mov      ecx, r12d
0000000142cbfa41  4489a710040000       mov      dword ptr [rdi + 0x410], r12d
0000000142cbfa48  4c89a718040000       mov      qword ptr [rdi + 0x418], r12
0000000142cbfa4f  85c0                 test     eax, eax
0000000142cbfa51  7e31                 jle      0x142cbfa84
0000000142cbfa53  498bd4               mov      rdx, r12
0000000142cbfa56  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbfa60  488b8708040000       mov      rax, qword ptr [rdi + 0x408]
0000000142cbfa67  488d92d0010000       lea      rdx, [rdx + 0x1d0]
0000000142cbfa6e  ffc1                 inc      ecx
0000000142cbfa70  898c0230feffff       mov      dword ptr [rdx + rax - 0x1d0], ecx
0000000142cbfa77  8baf14040000         mov      ebp, dword ptr [rdi + 0x414]
0000000142cbfa7d  8d45ff               lea      eax, [rbp - 1]
0000000142cbfa80  3bc8                 cmp      ecx, eax
0000000142cbfa82  7cdc                 jl       0x142cbfa60
0000000142cbfa84  4863c5               movsxd   rax, ebp
0000000142cbfa87  4869c8d0010000       imul     rcx, rax, 0x1d0
0000000142cbfa8e  488b8708040000       mov      rax, qword ptr [rdi + 0x408]
0000000142cbfa95  c7840130feffffffffffff mov      dword ptr [rcx + rax - 0x1d0], 0xffffffff
0000000142cbfaa0  48636e5c             movsxd   rbp, dword ptr [rsi + 0x5c]
0000000142cbfaa4  85ed                 test     ebp, ebp
0000000142cbfaa6  7524                 jne      0x142cbfacc
0000000142cbfaa8  4c89a720040000       mov      qword ptr [rdi + 0x420], r12
0000000142cbfaaf  4c89a728040000       mov      qword ptr [rdi + 0x428], r12
0000000142cbfab6  4489a730040000       mov      dword ptr [rdi + 0x430], r12d
0000000142cbfabd  c78734040000ffffffff mov      dword ptr [rdi + 0x434], 0xffffffff
0000000142cbfac7  e9a4000000           jmp      0x142cbfb70
0000000142cbfacc  69cde0020000         imul     ecx, ebp, 0x2e0
0000000142cbfad2  4533c9               xor      r9d, r9d
0000000142cbfad5  4d8bc5               mov      r8, r13
0000000142cbfad8  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfadd  ba10000000           mov      edx, 0x10
0000000142cbfae2  e8f9e3feff           call     0x142cadee0
0000000142cbfae7  4c69c5e0020000       imul     r8, rbp, 0x2e0
0000000142cbfaee  33d2                 xor      edx, edx
0000000142cbfaf0  488bc8               mov      rcx, rax
0000000142cbfaf3  488bd8               mov      rbx, rax
0000000142cbfaf6  e855ee2300           call     0x142efe950
0000000142cbfafb  8d45ff               lea      eax, [rbp - 1]
0000000142cbfafe  48899f20040000       mov      qword ptr [rdi + 0x420], rbx
0000000142cbfb05  89af2c040000         mov      dword ptr [rdi + 0x42c], ebp
0000000142cbfb0b  418bcc               mov      ecx, r12d
0000000142cbfb0e  4489a728040000       mov      dword ptr [rdi + 0x428], r12d
0000000142cbfb15  4c89a730040000       mov      qword ptr [rdi + 0x430], r12
0000000142cbfb1c  85c0                 test     eax, eax
0000000142cbfb1e  7e34                 jle      0x142cbfb54
0000000142cbfb20  498bd4               mov      rdx, r12
0000000142cbfb23  0f1f4000             nop      dword ptr [rax]
0000000142cbfb27  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cbfb30  488b8720040000       mov      rax, qword ptr [rdi + 0x420]
0000000142cbfb37  488d92e0020000       lea      rdx, [rdx + 0x2e0]
0000000142cbfb3e  ffc1                 inc      ecx
0000000142cbfb40  898c0220fdffff       mov      dword ptr [rdx + rax - 0x2e0], ecx
0000000142cbfb47  8baf2c040000         mov      ebp, dword ptr [rdi + 0x42c]
0000000142cbfb4d  8d45ff               lea      eax, [rbp - 1]
0000000142cbfb50  3bc8                 cmp      ecx, eax
0000000142cbfb52  7cdc                 jl       0x142cbfb30
0000000142cbfb54  4863c5               movsxd   rax, ebp
0000000142cbfb57  4869c8e0020000       imul     rcx, rax, 0x2e0
0000000142cbfb5e  488b8720040000       mov      rax, qword ptr [rdi + 0x420]
0000000142cbfb65  c7840120fdffffffffffff mov      dword ptr [rcx + rax - 0x2e0], 0xffffffff
0000000142cbfb70  48636e60             movsxd   rbp, dword ptr [rsi + 0x60]
0000000142cbfb74  85ed                 test     ebp, ebp
0000000142cbfb76  7524                 jne      0x142cbfb9c
0000000142cbfb78  4c89a738040000       mov      qword ptr [rdi + 0x438], r12
0000000142cbfb7f  4c89a740040000       mov      qword ptr [rdi + 0x440], r12
0000000142cbfb86  4489a748040000       mov      dword ptr [rdi + 0x448], r12d
0000000142cbfb8d  c7874c040000ffffffff mov      dword ptr [rdi + 0x44c], 0xffffffff
0000000142cbfb97  e9a4000000           jmp      0x142cbfc40
0000000142cbfb9c  69cd10030000         imul     ecx, ebp, 0x310
0000000142cbfba2  4533c9               xor      r9d, r9d
0000000142cbfba5  4d8bc5               mov      r8, r13
0000000142cbfba8  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfbad  ba10000000           mov      edx, 0x10
0000000142cbfbb2  e829e3feff           call     0x142cadee0
0000000142cbfbb7  4c69c510030000       imul     r8, rbp, 0x310
0000000142cbfbbe  33d2                 xor      edx, edx
0000000142cbfbc0  488bc8               mov      rcx, rax
0000000142cbfbc3  488bd8               mov      rbx, rax
0000000142cbfbc6  e885ed2300           call     0x142efe950
0000000142cbfbcb  8d45ff               lea      eax, [rbp - 1]
0000000142cbfbce  48899f38040000       mov      qword ptr [rdi + 0x438], rbx
0000000142cbfbd5  89af44040000         mov      dword ptr [rdi + 0x444], ebp
0000000142cbfbdb  418bcc               mov      ecx, r12d
0000000142cbfbde  4489a740040000       mov      dword ptr [rdi + 0x440], r12d
0000000142cbfbe5  4c89a748040000       mov      qword ptr [rdi + 0x448], r12
0000000142cbfbec  85c0                 test     eax, eax
0000000142cbfbee  7e34                 jle      0x142cbfc24
0000000142cbfbf0  498bd4               mov      rdx, r12
0000000142cbfbf3  0f1f4000             nop      dword ptr [rax]
0000000142cbfbf7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cbfc00  488b8738040000       mov      rax, qword ptr [rdi + 0x438]
0000000142cbfc07  488d9210030000       lea      rdx, [rdx + 0x310]
0000000142cbfc0e  ffc1                 inc      ecx
0000000142cbfc10  898c02f0fcffff       mov      dword ptr [rdx + rax - 0x310], ecx
0000000142cbfc17  8baf44040000         mov      ebp, dword ptr [rdi + 0x444]
0000000142cbfc1d  8d45ff               lea      eax, [rbp - 1]
0000000142cbfc20  3bc8                 cmp      ecx, eax
0000000142cbfc22  7cdc                 jl       0x142cbfc00
0000000142cbfc24  4863c5               movsxd   rax, ebp
0000000142cbfc27  4869c810030000       imul     rcx, rax, 0x310
0000000142cbfc2e  488b8738040000       mov      rax, qword ptr [rdi + 0x438]
0000000142cbfc35  c78401f0fcffffffffffff mov      dword ptr [rcx + rax - 0x310], 0xffffffff
0000000142cbfc40  4c637664             movsxd   r14, dword ptr [rsi + 0x64]
0000000142cbfc44  4585f6               test     r14d, r14d
0000000142cbfc47  7524                 jne      0x142cbfc6d
0000000142cbfc49  4c89a750040000       mov      qword ptr [rdi + 0x450], r12
0000000142cbfc50  4c89a758040000       mov      qword ptr [rdi + 0x458], r12
0000000142cbfc57  4489a760040000       mov      dword ptr [rdi + 0x460], r12d
0000000142cbfc5e  c78764040000ffffffff mov      dword ptr [rdi + 0x464], 0xffffffff
0000000142cbfc68  e9a6000000           jmp      0x142cbfd13
0000000142cbfc6d  438d0c76             lea      ecx, [r14 + r14*2]
0000000142cbfc71  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfc76  c1e107               shl      ecx, 7
0000000142cbfc79  4533c9               xor      r9d, r9d
0000000142cbfc7c  4d8bc5               mov      r8, r13
0000000142cbfc7f  ba10000000           mov      edx, 0x10
0000000142cbfc84  e857e2feff           call     0x142cadee0
0000000142cbfc89  4f8d0476             lea      r8, [r14 + r14*2]
0000000142cbfc8d  33d2                 xor      edx, edx
0000000142cbfc8f  49c1e007             shl      r8, 7
0000000142cbfc93  488bc8               mov      rcx, rax
0000000142cbfc96  488bd8               mov      rbx, rax
0000000142cbfc99  e8b2ec2300           call     0x142efe950
0000000142cbfc9e  418d46ff             lea      eax, [r14 - 1]
0000000142cbfca2  48899f50040000       mov      qword ptr [rdi + 0x450], rbx
0000000142cbfca9  4489b75c040000       mov      dword ptr [rdi + 0x45c], r14d
0000000142cbfcb0  418bcc               mov      ecx, r12d
0000000142cbfcb3  4489a758040000       mov      dword ptr [rdi + 0x458], r12d
0000000142cbfcba  4c89a760040000       mov      qword ptr [rdi + 0x460], r12
0000000142cbfcc1  85c0                 test     eax, eax
0000000142cbfcc3  7e31                 jle      0x142cbfcf6
0000000142cbfcc5  498bd4               mov      rdx, r12
0000000142cbfcc8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cbfcd0  488b8750040000       mov      rax, qword ptr [rdi + 0x450]
0000000142cbfcd7  488d9280010000       lea      rdx, [rdx + 0x180]
0000000142cbfcde  ffc1                 inc      ecx
0000000142cbfce0  898c0280feffff       mov      dword ptr [rdx + rax - 0x180], ecx
0000000142cbfce7  448bb75c040000       mov      r14d, dword ptr [rdi + 0x45c]
0000000142cbfcee  418d46ff             lea      eax, [r14 - 1]
0000000142cbfcf2  3bc8                 cmp      ecx, eax
0000000142cbfcf4  7cda                 jl       0x142cbfcd0
0000000142cbfcf6  4963c6               movsxd   rax, r14d
0000000142cbfcf9  488d0c40             lea      rcx, [rax + rax*2]
0000000142cbfcfd  488b8750040000       mov      rax, qword ptr [rdi + 0x450]
0000000142cbfd04  48c1e107             shl      rcx, 7
0000000142cbfd08  c7840180feffffffffffff mov      dword ptr [rcx + rax - 0x180], 0xffffffff
0000000142cbfd13  48636e68             movsxd   rbp, dword ptr [rsi + 0x68]
0000000142cbfd17  85ed                 test     ebp, ebp
0000000142cbfd19  7524                 jne      0x142cbfd3f
0000000142cbfd1b  4c89a768040000       mov      qword ptr [rdi + 0x468], r12
0000000142cbfd22  4c89a770040000       mov      qword ptr [rdi + 0x470], r12
0000000142cbfd29  4489a778040000       mov      dword ptr [rdi + 0x478], r12d
0000000142cbfd30  c7877c040000ffffffff mov      dword ptr [rdi + 0x47c], 0xffffffff
0000000142cbfd3a  e99e000000           jmp      0x142cbfddd
0000000142cbfd3f  8bcd                 mov      ecx, ebp
0000000142cbfd41  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfd46  c1e109               shl      ecx, 9
0000000142cbfd49  4533c9               xor      r9d, r9d
0000000142cbfd4c  4d8bc5               mov      r8, r13
0000000142cbfd4f  ba10000000           mov      edx, 0x10
0000000142cbfd54  e887e1feff           call     0x142cadee0
0000000142cbfd59  4c8bc5               mov      r8, rbp
0000000142cbfd5c  33d2                 xor      edx, edx
0000000142cbfd5e  49c1e009             shl      r8, 9
0000000142cbfd62  488bc8               mov      rcx, rax
0000000142cbfd65  488bd8               mov      rbx, rax
0000000142cbfd68  e8e3eb2300           call     0x142efe950
0000000142cbfd6d  8d45ff               lea      eax, [rbp - 1]
0000000142cbfd70  48899f68040000       mov      qword ptr [rdi + 0x468], rbx
0000000142cbfd77  89af74040000         mov      dword ptr [rdi + 0x474], ebp
0000000142cbfd7d  418bcc               mov      ecx, r12d
0000000142cbfd80  4489a770040000       mov      dword ptr [rdi + 0x470], r12d
0000000142cbfd87  4c89a778040000       mov      qword ptr [rdi + 0x478], r12
0000000142cbfd8e  85c0                 test     eax, eax
0000000142cbfd90  7e32                 jle      0x142cbfdc4
0000000142cbfd92  498bd4               mov      rdx, r12
0000000142cbfd95  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbfda0  488b8768040000       mov      rax, qword ptr [rdi + 0x468]
0000000142cbfda7  488d9200020000       lea      rdx, [rdx + 0x200]
0000000142cbfdae  ffc1                 inc      ecx
0000000142cbfdb0  898c0200feffff       mov      dword ptr [rdx + rax - 0x200], ecx
0000000142cbfdb7  8baf74040000         mov      ebp, dword ptr [rdi + 0x474]
0000000142cbfdbd  8d45ff               lea      eax, [rbp - 1]
0000000142cbfdc0  3bc8                 cmp      ecx, eax
0000000142cbfdc2  7cdc                 jl       0x142cbfda0
0000000142cbfdc4  488b8768040000       mov      rax, qword ptr [rdi + 0x468]
0000000142cbfdcb  4863cd               movsxd   rcx, ebp
0000000142cbfdce  48c1e109             shl      rcx, 9
0000000142cbfdd2  c7840100feffffffffffff mov      dword ptr [rcx + rax - 0x200], 0xffffffff
0000000142cbfddd  0f104610             movups   xmm0, xmmword ptr [rsi + 0x10]
0000000142cbfde1  418bc4               mov      eax, r12d
0000000142cbfde4  0f1187a0010000       movups   xmmword ptr [rdi + 0x1a0], xmm0
0000000142cbfdeb  4533c9               xor      r9d, r9d
0000000142cbfdee  4c89a7b8040000       mov      qword ptr [rdi + 0x4b8], r12
0000000142cbfdf5  4d8bc5               mov      r8, r13
0000000142cbfdf8  4489a7c0040000       mov      dword ptr [rdi + 0x4c0], r12d
0000000142cbfdff  ba10000000           mov      edx, 0x10
0000000142cbfe04  87875c010000         xchg     dword ptr [rdi + 0x15c], eax
0000000142cbfe0a  4488a790010000       mov      byte ptr [rdi + 0x190], r12b
0000000142cbfe11  0fb64675             movzx    eax, byte ptr [rsi + 0x75]
0000000142cbfe15  8887c4040000         mov      byte ptr [rdi + 0x4c4], al
0000000142cbfe1b  c687c504000001       mov      byte ptr [rdi + 0x4c5], 1
0000000142cbfe22  0fb64674             movzx    eax, byte ptr [rsi + 0x74]
0000000142cbfe26  8887c6040000         mov      byte ptr [rdi + 0x4c6], al
0000000142cbfe2c  66c787910100000001   mov      word ptr [rdi + 0x191], 0x100
0000000142cbfe35  4489a78c010000       mov      dword ptr [rdi + 0x18c], r12d
0000000142cbfe3c  4489a798010000       mov      dword ptr [rdi + 0x198], r12d
0000000142cbfe43  8b4670               mov      eax, dword ptr [rsi + 0x70]
0000000142cbfe46  69c8a00a0000         imul     ecx, eax, 0xaa0
0000000142cbfe4c  8987a8040000         mov      dword ptr [rdi + 0x4a8], eax
0000000142cbfe52  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbfe57  e884e0feff           call     0x142cadee0
0000000142cbfe5c  458bc4               mov      r8d, r12d
0000000142cbfe5f  488987a0040000       mov      qword ptr [rdi + 0x4a0], rax
0000000142cbfe66  4c89a7ac040000       mov      qword ptr [rdi + 0x4ac], r12
0000000142cbfe6d  4489a7b4040000       mov      dword ptr [rdi + 0x4b4], r12d
0000000142cbfe74  4439a7a8040000       cmp      dword ptr [rdi + 0x4a8], r12d
0000000142cbfe7b  7e36                 jle      0x142cbfeb3
0000000142cbfe7d  498bd4               mov      rdx, r12
0000000142cbfe80  488b8fa0040000       mov      rcx, qword ptr [rdi + 0x4a0]
0000000142cbfe87  41ffc0               inc      r8d
0000000142cbfe8a  4883e980             sub      rcx, -0x80
0000000142cbfe8e  4803ca               add      rcx, rdx
0000000142cbfe91  4881c2a00a0000       add      rdx, 0xaa0
0000000142cbfe98  488989000a0000       mov      qword ptr [rcx + 0xa00], rcx
0000000142cbfe9f  48c781080a000020000000 mov      qword ptr [rcx + 0xa08], 0x20
0000000142cbfeaa  443b87a8040000       cmp      r8d, dword ptr [rdi + 0x4a8]
0000000142cbfeb1  7ccd                 jl       0x142cbfe80
0000000142cbfeb3  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cbfeb8  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000142cbfebd  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000142cbfec2  4c89a720010000       mov      qword ptr [rdi + 0x120], r12
0000000142cbfec9  4489a728010000       mov      dword ptr [rdi + 0x128], r12d
0000000142cbfed0  4c89a730010000       mov      qword ptr [rdi + 0x130], r12
0000000142cbfed7  4489a738010000       mov      dword ptr [rdi + 0x138], r12d
0000000142cbfede  4c89a740010000       mov      qword ptr [rdi + 0x140], r12
0000000142cbfee5  4489a748010000       mov      dword ptr [rdi + 0x148], r12d
0000000142cbfeec  4c89a750010000       mov      qword ptr [rdi + 0x150], r12
0000000142cbfef3  4489a758010000       mov      dword ptr [rdi + 0x158], r12d
0000000142cbfefa  66c78794010000ffff   mov      word ptr [rdi + 0x194], 0xffff
0000000142cbff03  4883c430             add      rsp, 0x30
0000000142cbff07  415f                 pop      r15
0000000142cbff09  415e                 pop      r14
0000000142cbff0b  415d                 pop      r13
0000000142cbff0d  415c                 pop      r12
0000000142cbff0f  5f                   pop      rdi
0000000142cbff10  c3                   ret      
