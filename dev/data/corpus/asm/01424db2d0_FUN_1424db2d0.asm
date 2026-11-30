; 0x1424db2d0..0x1424db4a9 linear .pdata disassembly
00000001424db2d0  4053                 push     rbx
00000001424db2d2  56                   push     rsi
00000001424db2d3  4156                 push     r14
00000001424db2d5  4881eca0000000       sub      rsp, 0xa0
00000001424db2dc  488b055dac5e01       mov      rax, qword ptr [rip + 0x15eac5d]
00000001424db2e3  4833c4               xor      rax, rsp
00000001424db2e6  4889842490000000     mov      qword ptr [rsp + 0x90], rax
00000001424db2ee  4d8bf0               mov      r14, r8
00000001424db2f1  488bf1               mov      rsi, rcx
00000001424db2f4  83fa03               cmp      edx, 3
00000001424db2f7  0f8416010000         je       0x1424db413
00000001424db2fd  83fa05               cmp      edx, 5
00000001424db300  7407                 je       0x1424db309
00000001424db302  b001                 mov      al, 1
00000001424db304  e984010000           jmp      0x1424db48d
00000001424db309  8b89f0000000         mov      ecx, dword ptr [rcx + 0xf0]
00000001424db30f  33d2                 xor      edx, edx
00000001424db311  8b5e70               mov      ebx, dword ptr [rsi + 0x70]
00000001424db314  41b908000000         mov      r9d, 8
00000001424db31a  48039ea0000000       add      rbx, qword ptr [rsi + 0xa0]
00000001424db321  41b848000000         mov      r8d, 0x48
00000001424db327  488b059a4a5d01       mov      rax, qword ptr [rip + 0x15d4a9a]
00000001424db32e  4803d9               add      rbx, rcx
00000001424db331  4889ac24c8000000     mov      qword ptr [rsp + 0xc8], rbp
00000001424db339  33ed                 xor      ebp, ebp
00000001424db33b  4889bc24d8000000     mov      qword ptr [rsp + 0xd8], rdi
00000001424db343  8b7e74               mov      edi, dword ptr [rsi + 0x74]
00000001424db346  2bf9                 sub      edi, ecx
00000001424db348  896c2430             mov      dword ptr [rsp + 0x30], ebp
00000001424db34c  488d0dadf6a900       lea      rcx, [rip + 0xa9f6ad]
00000001424db353  48894c2428           mov      qword ptr [rsp + 0x28], rcx
00000001424db358  488b0d714a5d01       mov      rcx, qword ptr [rip + 0x15d4a71]
00000001424db35f  40886c2420           mov      byte ptr [rsp + 0x20], bpl
00000001424db364  ffd0                 call     rax
00000001424db366  4885f6               test     rsi, rsi
00000001424db369  48895c2428           mov      qword ptr [rsp + 0x28], rbx
00000001424db36e  4c8d4e58             lea      r9, [rsi + 0x58]
00000001424db372  897c2420             mov      dword ptr [rsp + 0x20], edi
00000001424db376  4c0f44cd             cmove    r9, rbp
00000001424db37a  488d9690000000       lea      rdx, [rsi + 0x90]
00000001424db381  48896820             mov      qword ptr [rax + 0x20], rbp
00000001424db385  4533c0               xor      r8d, r8d
00000001424db388  48896828             mov      qword ptr [rax + 0x28], rbp
00000001424db38c  488bc8               mov      rcx, rax
00000001424db38f  48896830             mov      qword ptr [rax + 0x30], rbp
00000001424db393  48896838             mov      qword ptr [rax + 0x38], rbp
00000001424db397  48896840             mov      qword ptr [rax + 0x40], rbp
00000001424db39b  488900               mov      qword ptr [rax], rax
00000001424db39e  48894008             mov      qword ptr [rax + 8], rax
00000001424db3a2  48896810             mov      qword ptr [rax + 0x10], rbp
00000001424db3a6  c74018ffffffff       mov      dword ptr [rax + 0x18], 0xffffffff
00000001424db3ad  89681c               mov      dword ptr [rax + 0x1c], ebp
00000001424db3b0  0f1005717cf900       movups   xmm0, xmmword ptr [rip + 0xf97c71]
00000001424db3b7  0f114020             movups   xmmword ptr [rax + 0x20], xmm0
00000001424db3bb  488986f8000000       mov      qword ptr [rsi + 0xf8], rax
00000001424db3c2  e8a932feff           call     0x1424be670
00000001424db3c7  8b9600010000         mov      edx, dword ptr [rsi + 0x100]
00000001424db3cd  488b8ef8000000       mov      rcx, qword ptr [rsi + 0xf8]
00000001424db3d4  e8272f30fe           call     0x1407de300
00000001424db3d9  ba06000000           mov      edx, 6
00000001424db3de  41c60601             mov      byte ptr [r14], 1
00000001424db3e2  488bce               mov      rcx, rsi
00000001424db3e5  e89691feff           call     0x1424c4580
00000001424db3ea  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
00000001424db3ee  488b96f8000000       mov      rdx, qword ptr [rsi + 0xf8]
00000001424db3f5  4881c1b8050000       add      rcx, 0x5b8
00000001424db3fc  e8efc6fbff           call     0x142497af0
00000001424db401  488bbc24d8000000     mov      rdi, qword ptr [rsp + 0xd8]
00000001424db409  488bac24c8000000     mov      rbp, qword ptr [rsp + 0xc8]
00000001424db411  eb78                 jmp      0x1424db48b
00000001424db413  488d99a8000000       lea      rbx, [rcx + 0xa8]
00000001424db41a  4889742428           mov      qword ptr [rsp + 0x28], rsi
00000001424db41f  488d5160             lea      rdx, [rcx + 0x60]
00000001424db423  4533c9               xor      r9d, r9d
00000001424db426  488d05f3010000       lea      rax, [rip + 0x1f3]
00000001424db42d  41b009               mov      r8b, 9
00000001424db430  488d4c2440           lea      rcx, [rsp + 0x40]
00000001424db435  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001424db43a  e80156fdff           call     0x1424b0a40
00000001424db43f  ba04000000           mov      edx, 4
00000001424db444  488bce               mov      rcx, rsi
00000001424db447  0f1000               movups   xmm0, xmmword ptr [rax]
00000001424db44a  0f1103               movups   xmmword ptr [rbx], xmm0
00000001424db44d  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
00000001424db451  0f114b10             movups   xmmword ptr [rbx + 0x10], xmm1
00000001424db455  0f104020             movups   xmm0, xmmword ptr [rax + 0x20]
00000001424db459  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
00000001424db45d  0f104830             movups   xmm1, xmmword ptr [rax + 0x30]
00000001424db461  0f114b30             movups   xmmword ptr [rbx + 0x30], xmm1
00000001424db465  f20f104040           movsd    xmm0, qword ptr [rax + 0x40]
00000001424db46a  f20f114340           movsd    qword ptr [rbx + 0x40], xmm0
00000001424db46f  41c60601             mov      byte ptr [r14], 1
00000001424db473  e80891feff           call     0x1424c4580
00000001424db478  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
00000001424db47c  488bd3               mov      rdx, rbx
00000001424db47f  4881c1d0050000       add      rcx, 0x5d0
00000001424db486  e8c557fdff           call     0x1424b0c50
00000001424db48b  32c0                 xor      al, al
00000001424db48d  488b8c2490000000     mov      rcx, qword ptr [rsp + 0x90]
00000001424db495  4833cc               xor      rcx, rsp
00000001424db498  e8a3881e00           call     0x1426c3d40
00000001424db49d  4881c4a0000000       add      rsp, 0xa0
00000001424db4a4  415e                 pop      r14
00000001424db4a6  5e                   pop      rsi
00000001424db4a7  5b                   pop      rbx
00000001424db4a8  c3                   ret      
