; 0x142032690..0x1420328bb linear .pdata disassembly
0000000142032690  4055                 push     rbp
0000000142032692  53                   push     rbx
0000000142032693  57                   push     rdi
0000000142032694  488d6c24b9           lea      rbp, [rsp - 0x47]
0000000142032699  4881ecf0000000       sub      rsp, 0xf0
00000001420326a0  488b059938a901       mov      rax, qword ptr [rip + 0x1a93899]
00000001420326a7  4833c4               xor      rax, rsp
00000001420326aa  48894537             mov      qword ptr [rbp + 0x37], rax
00000001420326ae  488b4108             mov      rax, qword ptr [rcx + 8]
00000001420326b2  488bf9               mov      rdi, rcx
00000001420326b5  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
00000001420326bf  488bda               mov      rbx, rdx
00000001420326c2  4803c1               add      rax, rcx
00000001420326c5  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
00000001420326cf  48c1c822             ror      rax, 0x22
00000001420326d3  4833c1               xor      rax, rcx
00000001420326d6  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
00000001420326e0  48c1c82b             ror      rax, 0x2b
00000001420326e4  488b4028             mov      rax, qword ptr [rax + 0x28]
00000001420326e8  482bc1               sub      rax, rcx
00000001420326eb  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
00000001420326f5  4833c1               xor      rax, rcx
00000001420326f8  48b971449125fcebe8b9 movabs   rcx, 0xb9e8ebfc25914471
0000000142032702  488b0408             mov      rax, qword ptr [rax + rcx]
0000000142032706  48398728070000       cmp      qword ptr [rdi + 0x728], rax
000000014203270d  7515                 jne      0x142032724
000000014203270f  b101                 mov      cl, 1
0000000142032711  e85aa751fe           call     0x14054ce70
0000000142032716  48397820             cmp      qword ptr [rax + 0x20], rdi
000000014203271a  7408                 je       0x142032724
000000014203271c  488bcf               mov      rcx, rdi
000000014203271f  e8ace40000           call     0x142040bd0
0000000142032724  488b8f20060000       mov      rcx, qword ptr [rdi + 0x620]
000000014203272b  4889b42420010000     mov      qword ptr [rsp + 0x120], rsi
0000000142032733  4885c9               test     rcx, rcx
0000000142032736  0f845e010000         je       0x14203289a
000000014203273c  b8ffff0000           mov      eax, 0xffff
0000000142032741  663981f8310000       cmp      word ptr [rcx + 0x31f8], ax
0000000142032748  0f844c010000         je       0x14203289a
000000014203274e  33f6                 xor      esi, esi
0000000142032750  66397302             cmp      word ptr [rbx + 2], si
0000000142032754  0f84bb000000         je       0x142032815
000000014203275a  488b03               mov      rax, qword ptr [rbx]
000000014203275d  4c8d45b7             lea      r8, [rbp - 0x49]
0000000142032761  0f2805e8a5f500       movaps   xmm0, xmmword ptr [rip + 0xf5a5e8]
0000000142032768  488d15119effff       lea      rdx, [rip - 0x61ef]
000000014203276f  0f108b50040000       movups   xmm1, xmmword ptr [rbx + 0x450]
0000000142032776  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203277d  4889450f             mov      qword ptr [rbp + 0xf], rax
0000000142032781  488d442420           lea      rax, [rsp + 0x20]
0000000142032786  48894517             mov      qword ptr [rbp + 0x17], rax
000000014203278a  0fb683a4040000       movzx    eax, byte ptr [rbx + 0x4a4]
0000000142032791  0f2945f7             movaps   xmmword ptr [rbp - 9], xmm0
0000000142032795  0f108360040000       movups   xmm0, xmmword ptr [rbx + 0x460]
000000014203279c  884527               mov      byte ptr [rbp + 0x27], al
000000014203279f  488b8390040000       mov      rax, qword ptr [rbx + 0x490]
00000001420327a6  0f294db7             movaps   xmmword ptr [rbp - 0x49], xmm1
00000001420327aa  f30f108b80040000     movss    xmm1, dword ptr [rbx + 0x480]
00000001420327b2  0f2945c7             movaps   xmmword ptr [rbp - 0x39], xmm0
00000001420327b6  f30f10839c040000     movss    xmm0, dword ptr [rbx + 0x49c]
00000001420327be  488945df             mov      qword ptr [rbp - 0x21], rax
00000001420327c2  8b8398040000         mov      eax, dword ptr [rbx + 0x498]
00000001420327c8  8945e7               mov      dword ptr [rbp - 0x19], eax
00000001420327cb  f30f114d07           movss    dword ptr [rbp + 7], xmm1
00000001420327d0  f30f1145d7           movss    dword ptr [rbp - 0x29], xmm0
00000001420327d5  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001420327da  48897587             mov      qword ptr [rbp - 0x79], rsi
00000001420327de  4889758f             mov      qword ptr [rbp - 0x71], rsi
00000001420327e2  48897597             mov      qword ptr [rbp - 0x69], rsi
00000001420327e6  4889759f             mov      qword ptr [rbp - 0x61], rsi
00000001420327ea  48c745a70000803f     mov      qword ptr [rbp - 0x59], 0x3f800000
00000001420327f2  668975af             mov      word ptr [rbp - 0x51], si
00000001420327f6  48895c2428           mov      qword ptr [rsp + 0x28], rbx
00000001420327fb  c7450b0ad7a33b       mov      dword ptr [rbp + 0xb], 0x3ba3d70a
0000000142032802  40887528             mov      byte ptr [rbp + 0x28], sil
0000000142032806  e8951dc900           call     0x142cc45a0
000000014203280b  403875b0             cmp      byte ptr [rbp - 0x50], sil
000000014203280f  0f8581000000         jne      0x142032896
0000000142032815  488b87a8060000       mov      rax, qword ptr [rdi + 0x6a8]
000000014203281c  48b93c5c868c8656be4b movabs   rcx, 0x4bbe56868c865c3c
0000000142032826  482bc1               sub      rax, rcx
0000000142032829  48b98e000c5cd2fc064d movabs   rcx, 0x4d06fcd25c0c008e
0000000142032833  4833c1               xor      rax, rcx
0000000142032836  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
0000000142032840  4803c8               add      rcx, rax
0000000142032843  7455                 je       0x14203289a
0000000142032845  40387318             cmp      byte ptr [rbx + 0x18], sil
0000000142032849  744f                 je       0x14203289a
000000014203284b  4038731c             cmp      byte ptr [rbx + 0x1c], sil
000000014203284f  7449                 je       0x14203289a
0000000142032851  f30f10839c040000     movss    xmm0, dword ptr [rbx + 0x49c]
0000000142032859  488d542420           lea      rdx, [rsp + 0x20]
000000014203285e  f30f1145ab           movss    dword ptr [rbp - 0x55], xmm0
0000000142032863  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142032868  4889742428           mov      qword ptr [rsp + 0x28], rsi
000000014203286d  408875af             mov      byte ptr [rbp - 0x51], sil
0000000142032871  4889758f             mov      qword ptr [rbp - 0x71], rsi
0000000142032875  48897597             mov      qword ptr [rbp - 0x69], rsi
0000000142032879  4889759f             mov      qword ptr [rbp - 0x61], rsi
000000014203287d  c745a701000000       mov      dword ptr [rbp - 0x59], 1
0000000142032884  48895d87             mov      qword ptr [rbp - 0x79], rbx
0000000142032888  488b09               mov      rcx, qword ptr [rcx]
000000014203288b  e8f0b20f00           call     0x14212db80
0000000142032890  403875af             cmp      byte ptr [rbp - 0x51], sil
0000000142032894  7404                 je       0x14203289a
0000000142032896  b001                 mov      al, 1
0000000142032898  eb02                 jmp      0x14203289c
000000014203289a  32c0                 xor      al, al
000000014203289c  488bb42420010000     mov      rsi, qword ptr [rsp + 0x120]
00000001420328a4  488b4d37             mov      rcx, qword ptr [rbp + 0x37]
00000001420328a8  4833cc               xor      rcx, rsp
00000001420328ab  e890146900           call     0x1426c3d40
00000001420328b0  4881c4f0000000       add      rsp, 0xf0
00000001420328b7  5f                   pop      rdi
00000001420328b8  5b                   pop      rbx
00000001420328b9  5d                   pop      rbp
00000001420328ba  c3                   ret      
