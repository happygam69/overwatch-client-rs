; 0x140c120d0..0x140c12302 linear .pdata disassembly
0000000140c120d0  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140c120d5  4c89442418           mov      qword ptr [rsp + 0x18], r8
0000000140c120da  89542410             mov      dword ptr [rsp + 0x10], edx
0000000140c120de  55                   push     rbp
0000000140c120df  56                   push     rsi
0000000140c120e0  57                   push     rdi
0000000140c120e1  4154                 push     r12
0000000140c120e3  4155                 push     r13
0000000140c120e5  4156                 push     r14
0000000140c120e7  4157                 push     r15
0000000140c120e9  4883ec20             sub      rsp, 0x20
0000000140c120ed  488bd9               mov      rbx, rcx
0000000140c120f0  4c63ea               movsxd   r13, edx
0000000140c120f3  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140c120f6  4c8d7308             lea      r14, [rbx + 8]
0000000140c120fa  03c9                 add      ecx, ecx
0000000140c120fc  4d8be0               mov      r12, r8
0000000140c120ff  4d6306               movsxd   r8, dword ptr [r14]
0000000140c12102  d1f9                 sar      ecx, 1
0000000140c12104  418d7801             lea      edi, [r8 + 1]
0000000140c12108  3bf9                 cmp      edi, ecx
0000000140c1210a  0f8f9b000000         jg       0x140c121ab
0000000140c12110  4c8b0b               mov      r9, qword ptr [rbx]
0000000140c12113  4b8d0c40             lea      rcx, [r8 + r8*2]
0000000140c12117  498d0cc9             lea      rcx, [r9 + rcx*8]
0000000140c1211b  453be8               cmp      r13d, r8d
0000000140c1211e  7d7e                 jge      0x140c1219e
0000000140c12120  418d40ff             lea      eax, [r8 - 1]
0000000140c12124  4863d0               movsxd   rdx, eax
0000000140c12127  488d0452             lea      rax, [rdx + rdx*2]
0000000140c1212b  498d14c1             lea      rdx, [r9 + rax*8]
0000000140c1212f  e8ac980402           call     0x142c5b9e0
0000000140c12134  49630e               movsxd   rcx, dword ptr [r14]
0000000140c12137  488b13               mov      rdx, qword ptr [rbx]
0000000140c1213a  8bc1                 mov      eax, ecx
0000000140c1213c  412bc5               sub      eax, r13d
0000000140c1213f  ffc8                 dec      eax
0000000140c12141  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140c12145  4863f8               movsxd   rdi, eax
0000000140c12148  488d34ca             lea      rsi, [rdx + rcx*8]
0000000140c1214c  4a8d042f             lea      rax, [rdi + r13]
0000000140c12150  488d0c40             lea      rcx, [rax + rax*2]
0000000140c12154  488d2cca             lea      rbp, [rdx + rcx*8]
0000000140c12158  483bf5               cmp      rsi, rbp
0000000140c1215b  7422                 je       0x140c1217f
0000000140c1215d  4885ff               test     rdi, rdi
0000000140c12160  741d                 je       0x140c1217f
0000000140c12162  4883ed18             sub      rbp, 0x18
0000000140c12166  4883ee18             sub      rsi, 0x18
0000000140c1216a  488bd5               mov      rdx, rbp
0000000140c1216d  488bce               mov      rcx, rsi
0000000140c12170  e8cb370702           call     0x142c85940
0000000140c12175  4883ef01             sub      rdi, 1
0000000140c12179  75e7                 jne      0x140c12162
0000000140c1217b  4c8d7308             lea      r14, [rbx + 8]
0000000140c1217f  488b03               mov      rax, qword ptr [rbx]
0000000140c12182  4a8d0c6d00000000     lea      rcx, [r13*2]
0000000140c1218a  4903cd               add      rcx, r13
0000000140c1218d  498bd4               mov      rdx, r12
0000000140c12190  488d0cc8             lea      rcx, [rax + rcx*8]
0000000140c12194  e8d7370702           call     0x142c85970
0000000140c12199  e945010000           jmp      0x140c122e3
0000000140c1219e  498bd4               mov      rdx, r12
0000000140c121a1  e86a980402           call     0x142c5ba10
0000000140c121a6  e938010000           jmp      0x140c122e3
0000000140c121ab  85c9                 test     ecx, ecx
0000000140c121ad  740d                 je       0x140c121bc
0000000140c121af  8bc1                 mov      eax, ecx
0000000140c121b1  d1f8                 sar      eax, 1
0000000140c121b3  03c8                 add      ecx, eax
0000000140c121b5  3bcf                 cmp      ecx, edi
0000000140c121b7  0f4ccf               cmovl    ecx, edi
0000000140c121ba  8bf9                 mov      edi, ecx
0000000140c121bc  8d147f               lea      edx, [rdi + rdi*2]
0000000140c121bf  41b801000000         mov      r8d, 1
0000000140c121c5  c1e203               shl      edx, 3
0000000140c121c8  488d0d49fbde02       lea      rcx, [rip + 0x2defb49]
0000000140c121cf  e8bc120101           call     0x141c23490
0000000140c121d4  4533ff               xor      r15d, r15d
0000000140c121d7  4c8d7308             lea      r14, [rbx + 8]
0000000140c121db  4885c0               test     rax, rax
0000000140c121de  418bef               mov      ebp, r15d
0000000140c121e1  4c8be0               mov      r12, rax
0000000140c121e4  0f45ef               cmovne   ebp, edi
0000000140c121e7  751d                 jne      0x140c12206
0000000140c121e9  448b7b0c             mov      r15d, dword ptr [rbx + 0xc]
0000000140c121ed  4c8b23               mov      r12, qword ptr [rbx]
0000000140c121f0  438d2c3f             lea      ebp, [r15 + r15]
0000000140c121f4  41c1ef1f             shr      r15d, 0x1f
0000000140c121f8  d1fd                 sar      ebp, 1
0000000140c121fa  4d85e4               test     r12, r12
0000000140c121fd  7507                 jne      0x140c12206
0000000140c121ff  32c0                 xor      al, al
0000000140c12201  e9e7000000           jmp      0x140c122ed
0000000140c12206  488b33               mov      rsi, qword ptr [rbx]
0000000140c12209  4a8d046d00000000     lea      rax, [r13*2]
0000000140c12211  4903c5               add      rax, r13
0000000140c12214  4c896c2460           mov      qword ptr [rsp + 0x60], r13
0000000140c12219  498bfc               mov      rdi, r12
0000000140c1221c  4d8d2cc4             lea      r13, [r12 + rax*8]
0000000140c12220  4d3be5               cmp      r12, r13
0000000140c12223  7431                 je       0x140c12256
0000000140c12225  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140c12230  488bd6               mov      rdx, rsi
0000000140c12233  488bcf               mov      rcx, rdi
0000000140c12236  4883c618             add      rsi, 0x18
0000000140c1223a  e8a1970402           call     0x142c5b9e0
0000000140c1223f  4883c718             add      rdi, 0x18
0000000140c12243  493bfd               cmp      rdi, r13
0000000140c12246  75e8                 jne      0x140c12230
0000000140c12248  4c636c2468           movsxd   r13, dword ptr [rsp + 0x68]
0000000140c1224d  4c8d7308             lea      r14, [rbx + 8]
0000000140c12251  498bf5               mov      rsi, r13
0000000140c12254  eb0a                 jmp      0x140c12260
0000000140c12256  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140c1225b  448b6c2468           mov      r13d, dword ptr [rsp + 0x68]
0000000140c12260  488b542470           mov      rdx, qword ptr [rsp + 0x70]
0000000140c12265  488d0476             lea      rax, [rsi + rsi*2]
0000000140c12269  498d0cc4             lea      rcx, [r12 + rax*8]
0000000140c1226d  e89e970402           call     0x142c5ba10
0000000140c12272  488d4601             lea      rax, [rsi + 1]
0000000140c12276  488d0440             lea      rax, [rax + rax*2]
0000000140c1227a  498d3cc4             lea      rdi, [r12 + rax*8]
0000000140c1227e  488b03               mov      rax, qword ptr [rbx]
0000000140c12281  488d0c76             lea      rcx, [rsi + rsi*2]
0000000140c12285  488d34c8             lea      rsi, [rax + rcx*8]
0000000140c12289  8b4308               mov      eax, dword ptr [rbx + 8]
0000000140c1228c  412bc5               sub      eax, r13d
0000000140c1228f  4898                 cdqe     
0000000140c12291  488d0c40             lea      rcx, [rax + rax*2]
0000000140c12295  4c8d2ccf             lea      r13, [rdi + rcx*8]
0000000140c12299  493bfd               cmp      rdi, r13
0000000140c1229c  741e                 je       0x140c122bc
0000000140c1229e  6690                 nop      
0000000140c122a0  488bd6               mov      rdx, rsi
0000000140c122a3  488bcf               mov      rcx, rdi
0000000140c122a6  4883c618             add      rsi, 0x18
0000000140c122aa  e831970402           call     0x142c5b9e0
0000000140c122af  4883c718             add      rdi, 0x18
0000000140c122b3  493bfd               cmp      rdi, r13
0000000140c122b6  75e8                 jne      0x140c122a0
0000000140c122b8  4c8d7308             lea      r14, [rbx + 8]
0000000140c122bc  837b0c00             cmp      dword ptr [rbx + 0xc], 0
0000000140c122c0  7c0f                 jl       0x140c122d1
0000000140c122c2  488b13               mov      rdx, qword ptr [rbx]
0000000140c122c5  488d0d4cfade02       lea      rcx, [rip + 0x2defa4c]
0000000140c122cc  e8bf5e96ff           call     0x140578190
0000000140c122d1  41c1e71f             shl      r15d, 0x1f
0000000140c122d5  0fbaf51f             btr      ebp, 0x1f
0000000140c122d9  440bfd               or       r15d, ebp
0000000140c122dc  4c8923               mov      qword ptr [rbx], r12
0000000140c122df  44897b0c             mov      dword ptr [rbx + 0xc], r15d
0000000140c122e3  8b4308               mov      eax, dword ptr [rbx + 8]
0000000140c122e6  ffc0                 inc      eax
0000000140c122e8  418906               mov      dword ptr [r14], eax
0000000140c122eb  b001                 mov      al, 1
0000000140c122ed  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000140c122f2  4883c420             add      rsp, 0x20
0000000140c122f6  415f                 pop      r15
0000000140c122f8  415e                 pop      r14
0000000140c122fa  415d                 pop      r13
0000000140c122fc  415c                 pop      r12
0000000140c122fe  5f                   pop      rdi
0000000140c122ff  5e                   pop      rsi
0000000140c12300  5d                   pop      rbp
0000000140c12301  c3                   ret      
