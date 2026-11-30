; 0x1420427e0..0x142042a78 linear .pdata disassembly
00000001420427e0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001420427e5  55                   push     rbp
00000001420427e6  56                   push     rsi
00000001420427e7  57                   push     rdi
00000001420427e8  4154                 push     r12
00000001420427ea  4155                 push     r13
00000001420427ec  4156                 push     r14
00000001420427ee  4157                 push     r15
00000001420427f0  4883ec20             sub      rsp, 0x20
00000001420427f4  41fe00               inc      byte ptr [r8]
00000001420427f7  4d8d6001             lea      r12, [r8 + 1]
00000001420427fb  410fb60424           movzx    eax, byte ptr [r12]
0000000142042800  4532ed               xor      r13b, r13b
0000000142042803  33f6                 xor      esi, esi
0000000142042805  44886c2470           mov      byte ptr [rsp + 0x70], r13b
000000014204280a  498bd8               mov      rbx, r8
000000014204280d  4c8bfa               mov      r15, rdx
0000000142042810  4c8bf1               mov      r14, rcx
0000000142042813  8bfe                 mov      edi, esi
0000000142042815  84c0                 test     al, al
0000000142042817  0f84a1000000         je       0x1420428be
000000014204281d  0f1f00               nop      dword ptr [rax]
0000000142042820  8bef                 mov      ebp, edi
0000000142042822  0fb6442b54           movzx    eax, byte ptr [rbx + rbp + 0x54]
0000000142042827  84c0                 test     al, al
0000000142042829  7404                 je       0x14204282f
000000014204282b  3a03                 cmp      al, byte ptr [rbx]
000000014204282d  7677                 jbe      0x1420428a6
000000014204282f  8b44ab04             mov      eax, dword ptr [rbx + rbp*4 + 4]
0000000142042833  3d0d010000           cmp      eax, 0x10d
0000000142042838  773b                 ja       0x142042875
000000014204283a  7458                 je       0x142042894
000000014204283c  83e802               sub      eax, 2
000000014204283f  7453                 je       0x142042894
0000000142042841  83e801               sub      eax, 1
0000000142042844  744e                 je       0x142042894
0000000142042846  83e82a               sub      eax, 0x2a
0000000142042849  7449                 je       0x142042894
000000014204284b  2dc6000000           sub      eax, 0xc6
0000000142042850  7407                 je       0x142042859
0000000142042852  83f819               cmp      eax, 0x19
0000000142042855  743d                 je       0x142042894
0000000142042857  eb4d                 jmp      0x1420428a6
0000000142042859  4c8d450f             lea      r8, [rbp + 0xf]
000000014204285d  498bd7               mov      rdx, r15
0000000142042860  49c1e004             shl      r8, 4
0000000142042864  498bce               mov      rcx, r14
0000000142042867  4c03c3               add      r8, rbx
000000014204286a  e891210000           call     0x142044a00
000000014204286f  88442b44             mov      byte ptr [rbx + rbp + 0x44], al
0000000142042873  eb24                 jmp      0x142042899
0000000142042875  2d83010000           sub      eax, 0x183
000000014204287a  7418                 je       0x142042894
000000014204287c  83e83c               sub      eax, 0x3c
000000014204287f  7413                 je       0x142042894
0000000142042881  2dc6000000           sub      eax, 0xc6
0000000142042886  740c                 je       0x142042894
0000000142042888  83e801               sub      eax, 1
000000014204288b  7407                 je       0x142042894
000000014204288d  3dc2030000           cmp      eax, 0x3c2
0000000142042892  7512                 jne      0x1420428a6
0000000142042894  c6442b4406           mov      byte ptr [rbx + rbp + 0x44], 6
0000000142042899  0fb603               movzx    eax, byte ptr [rbx]
000000014204289c  88442b54             mov      byte ptr [rbx + rbp + 0x54], al
00000001420428a0  fe4302               inc      byte ptr [rbx + 2]
00000001420428a3  41fec5               inc      r13b
00000001420428a6  410fb60424           movzx    eax, byte ptr [r12]
00000001420428ab  ffc7                 inc      edi
00000001420428ad  3bf8                 cmp      edi, eax
00000001420428af  0f826bffffff         jb       0x142042820
00000001420428b5  44886c2470           mov      byte ptr [rsp + 0x70], r13b
00000001420428ba  4c8d6301             lea      r12, [rbx + 1]
00000001420428be  384302               cmp      byte ptr [rbx + 2], al
00000001420428c1  0f8396010000         jae      0x142042a5d
00000001420428c7  498bce               mov      rcx, r14
00000001420428ca  e8b1f3ffff           call     0x142041c80
00000001420428cf  4889442478           mov      qword ptr [rsp + 0x78], rax
00000001420428d4  4885c0               test     rax, rax
00000001420428d7  0f845c010000         je       0x142042a39
00000001420428dd  fe03                 inc      byte ptr [rbx]
00000001420428df  488d7b02             lea      rdi, [rbx + 2]
00000001420428e3  0fb65303             movzx    edx, byte ptr [rbx + 3]
00000001420428e7  4532ed               xor      r13b, r13b
00000001420428ea  0fb6ca               movzx    ecx, dl
00000001420428ed  4d8bf4               mov      r14, r12
00000001420428f0  80c901               or       cl, 1
00000001420428f3  884b03               mov      byte ptr [rbx + 3], cl
00000001420428f6  f6c201               test     dl, 1
00000001420428f9  0f84c4000000         je       0x1420429c3
00000001420428ff  488d7b02             lea      rdi, [rbx + 2]
0000000142042903  8bee                 mov      ebp, esi
0000000142042905  41383424             cmp      byte ptr [r12], sil
0000000142042909  0f86b4000000         jbe      0x1420429c3
000000014204290f  488bf0               mov      rsi, rax
0000000142042912  8bfd                 mov      edi, ebp
0000000142042914  0fb6441f54           movzx    eax, byte ptr [rdi + rbx + 0x54]
0000000142042919  84c0                 test     al, al
000000014204291b  7408                 je       0x142042925
000000014204291d  3a03                 cmp      al, byte ptr [rbx]
000000014204291f  0f8680000000         jbe      0x1420429a5
0000000142042925  8b7cbb04             mov      edi, dword ptr [rbx + rdi*4 + 4]
0000000142042929  488bce               mov      rcx, rsi
000000014204292c  8bd7                 mov      edx, edi
000000014204292e  e8ed1e0000           call     0x142044820
0000000142042933  4c8bc0               mov      r8, rax
0000000142042936  4885c0               test     rax, rax
0000000142042939  746a                 je       0x1420429a5
000000014204293b  0fb680b0000000       movzx    eax, byte ptr [rax + 0xb0]
0000000142042942  32c9                 xor      cl, cl
0000000142042944  84c0                 test     al, al
0000000142042946  741f                 je       0x142042967
0000000142042948  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142042950  0fb6d1               movzx    edx, cl
0000000142042953  4139bc9080000000     cmp      dword ptr [r8 + rdx*4 + 0x80], edi
000000014204295b  0f84af000000         je       0x142042a10
0000000142042961  fec1                 inc      cl
0000000142042963  3ac8                 cmp      cl, al
0000000142042965  72e9                 jb       0x142042950
0000000142042967  410fb688b1000000     movzx    ecx, byte ptr [r8 + 0xb1]
000000014204296f  80f908               cmp      cl, 8
0000000142042972  7318                 jae      0x14204298c
0000000142042974  0fb6c1               movzx    eax, cl
0000000142042977  4139bc8080000000     cmp      dword ptr [r8 + rax*4 + 0x80], edi
000000014204297f  0f848b000000         je       0x142042a10
0000000142042985  fec1                 inc      cl
0000000142042987  80f908               cmp      cl, 8
000000014204298a  72e8                 jb       0x142042974
000000014204298c  b006                 mov      al, 6
000000014204298e  448bcd               mov      r9d, ebp
0000000142042991  4188441944           mov      byte ptr [r9 + rbx + 0x44], al
0000000142042996  0fb603               movzx    eax, byte ptr [rbx]
0000000142042999  8bcd                 mov      ecx, ebp
000000014204299b  88441954             mov      byte ptr [rcx + rbx + 0x54], al
000000014204299f  fe4302               inc      byte ptr [rbx + 2]
00000001420429a2  41fec5               inc      r13b
00000001420429a5  410fb60424           movzx    eax, byte ptr [r12]
00000001420429aa  ffc5                 inc      ebp
00000001420429ac  3be8                 cmp      ebp, eax
00000001420429ae  0f825effffff         jb       0x142042912
00000001420429b4  488b442478           mov      rax, qword ptr [rsp + 0x78]
00000001420429b9  488d7b02             lea      rdi, [rbx + 2]
00000001420429bd  4c8d7301             lea      r14, [rbx + 1]
00000001420429c1  33f6                 xor      esi, esi
00000001420429c3  488bd3               mov      rdx, rbx
00000001420429c6  488bc8               mov      rcx, rax
00000001420429c9  e852220000           call     0x142044c20
00000001420429ce  44282f               sub      byte ptr [rdi], r13b
00000001420429d1  fe0b                 dec      byte ptr [rbx]
00000001420429d3  41803e00             cmp      byte ptr [r14], 0
00000001420429d7  762e                 jbe      0x142042a07
00000001420429d9  0f1f8000000000       nop      dword ptr [rax]
00000001420429e0  0fb64c1e54           movzx    ecx, byte ptr [rsi + rbx + 0x54]
00000001420429e5  84c9                 test     cl, cl
00000001420429e7  7404                 je       0x1420429ed
00000001420429e9  3a0b                 cmp      cl, byte ptr [rbx]
00000001420429eb  760c                 jbe      0x1420429f9
00000001420429ed  807c1e4403           cmp      byte ptr [rsi + rbx + 0x44], 3
00000001420429f2  7705                 ja       0x1420429f9
00000001420429f4  c6441e4401           mov      byte ptr [rsi + rbx + 0x44], 1
00000001420429f9  410fb606             movzx    eax, byte ptr [r14]
00000001420429fd  ffc6                 inc      esi
00000001420429ff  3bf0                 cmp      esi, eax
0000000142042a01  72dd                 jb       0x1420429e0
0000000142042a03  488d7b02             lea      rdi, [rbx + 2]
0000000142042a07  0fb6442470           movzx    eax, byte ptr [rsp + 0x70]
0000000142042a0c  2807                 sub      byte ptr [rdi], al
0000000142042a0e  eb51                 jmp      0x142042a61
0000000142042a10  0fb6d1               movzx    edx, cl
0000000142042a13  448bcd               mov      r9d, ebp
0000000142042a16  8bca                 mov      ecx, edx
0000000142042a18  4803c9               add      rcx, rcx
0000000142042a1b  498d410f             lea      rax, [r9 + 0xf]
0000000142042a1f  410f1004c8           movups   xmm0, xmmword ptr [r8 + rcx*8]
0000000142042a24  4803c0               add      rax, rax
0000000142042a27  0f2904c3             movaps   xmmword ptr [rbx + rax*8], xmm0
0000000142042a2b  420fb68402a0000000   movzx    eax, byte ptr [rdx + r8 + 0xa0]
0000000142042a34  e958ffffff           jmp      0x142042991
0000000142042a39  41383424             cmp      byte ptr [r12], sil
0000000142042a3d  761e                 jbe      0x142042a5d
0000000142042a3f  90                   nop      
0000000142042a40  0fb64c1e54           movzx    ecx, byte ptr [rsi + rbx + 0x54]
0000000142042a45  84c9                 test     cl, cl
0000000142042a47  7404                 je       0x142042a4d
0000000142042a49  3a0b                 cmp      cl, byte ptr [rbx]
0000000142042a4b  7605                 jbe      0x142042a52
0000000142042a4d  c6441e4406           mov      byte ptr [rsi + rbx + 0x44], 6
0000000142042a52  410fb60424           movzx    eax, byte ptr [r12]
0000000142042a57  ffc6                 inc      esi
0000000142042a59  3bf0                 cmp      esi, eax
0000000142042a5b  72e3                 jb       0x142042a40
0000000142042a5d  44286b02             sub      byte ptr [rbx + 2], r13b
0000000142042a61  fe0b                 dec      byte ptr [rbx]
0000000142042a63  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142042a68  4883c420             add      rsp, 0x20
0000000142042a6c  415f                 pop      r15
0000000142042a6e  415e                 pop      r14
0000000142042a70  415d                 pop      r13
0000000142042a72  415c                 pop      r12
0000000142042a74  5f                   pop      rdi
0000000142042a75  5e                   pop      rsi
0000000142042a76  5d                   pop      rbp
0000000142042a77  c3                   ret      
