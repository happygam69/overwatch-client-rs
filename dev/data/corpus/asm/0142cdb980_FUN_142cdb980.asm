; 0x142cdb980..0x142cdbb0d linear .pdata disassembly
0000000142cdb980  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cdb985  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cdb98a  56                   push     rsi
0000000142cdb98b  57                   push     rdi
0000000142cdb98c  4154                 push     r12
0000000142cdb98e  4155                 push     r13
0000000142cdb990  4156                 push     r14
0000000142cdb992  4883ec20             sub      rsp, 0x20
0000000142cdb996  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
0000000142cdb99b  498d40ff             lea      rax, [r8 - 1]
0000000142cdb99f  488bf0               mov      rsi, rax
0000000142cdb9a2  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000142cdb9a7  48d1fe               sar      rsi, 1
0000000142cdb9aa  488be9               mov      rbp, rcx
0000000142cdb9ad  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cdb9b2  4d8bf1               mov      r14, r9
0000000142cdb9b5  4d8bf8               mov      r15, r8
0000000142cdb9b8  488bda               mov      rbx, rdx
0000000142cdb9bb  4c8bea               mov      r13, rdx
0000000142cdb9be  488bca               mov      rcx, rdx
0000000142cdb9c1  483bd6               cmp      rdx, rsi
0000000142cdb9c4  7d6a                 jge      0x142cdba30
0000000142cdb9c6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cdb9d0  488d3c09             lea      rdi, [rcx + rcx]
0000000142cdb9d4  488d4f02             lea      rcx, [rdi + 2]
0000000142cdb9d8  48c1e106             shl      rcx, 6
0000000142cdb9dc  4803cd               add      rcx, rbp
0000000142cdb9df  488d51c0             lea      rdx, [rcx - 0x40]
0000000142cdb9e3  41ffd4               call     r12
0000000142cdb9e6  f6d8                 neg      al
0000000142cdb9e8  481bc9               sbb      rcx, rcx
0000000142cdb9eb  48c1e306             shl      rbx, 6
0000000142cdb9ef  4883c102             add      rcx, 2
0000000142cdb9f3  4803cf               add      rcx, rdi
0000000142cdb9f6  488bc1               mov      rax, rcx
0000000142cdb9f9  48c1e006             shl      rax, 6
0000000142cdb9fd  0f280428             movaps   xmm0, xmmword ptr [rax + rbp]
0000000142cdba01  0f29042b             movaps   xmmword ptr [rbx + rbp], xmm0
0000000142cdba05  0f284c2810           movaps   xmm1, xmmword ptr [rax + rbp + 0x10]
0000000142cdba0a  0f294c2b10           movaps   xmmword ptr [rbx + rbp + 0x10], xmm1
0000000142cdba0f  0f28442820           movaps   xmm0, xmmword ptr [rax + rbp + 0x20]
0000000142cdba14  0f29442b20           movaps   xmmword ptr [rbx + rbp + 0x20], xmm0
0000000142cdba19  0f284c2830           movaps   xmm1, xmmword ptr [rax + rbp + 0x30]
0000000142cdba1e  0f294c2b30           movaps   xmmword ptr [rbx + rbp + 0x30], xmm1
0000000142cdba23  488bd9               mov      rbx, rcx
0000000142cdba26  483bce               cmp      rcx, rsi
0000000142cdba29  7ca5                 jl       0x142cdb9d0
0000000142cdba2b  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000142cdba30  483bce               cmp      rcx, rsi
0000000142cdba33  753c                 jne      0x142cdba71
0000000142cdba35  41f6c701             test     r15b, 1
0000000142cdba39  7536                 jne      0x142cdba71
0000000142cdba3b  49c1e706             shl      r15, 6
0000000142cdba3f  48c1e306             shl      rbx, 6
0000000142cdba43  410f28442fc0         movaps   xmm0, xmmword ptr [r15 + rbp - 0x40]
0000000142cdba49  0f29042b             movaps   xmmword ptr [rbx + rbp], xmm0
0000000142cdba4d  410f284c2fd0         movaps   xmm1, xmmword ptr [r15 + rbp - 0x30]
0000000142cdba53  0f294c2b10           movaps   xmmword ptr [rbx + rbp + 0x10], xmm1
0000000142cdba58  410f28442fe0         movaps   xmm0, xmmword ptr [r15 + rbp - 0x20]
0000000142cdba5e  0f29442b20           movaps   xmmword ptr [rbx + rbp + 0x20], xmm0
0000000142cdba63  410f284c2ff0         movaps   xmm1, xmmword ptr [r15 + rbp - 0x10]
0000000142cdba69  0f294c2b30           movaps   xmmword ptr [rbx + rbp + 0x30], xmm1
0000000142cdba6e  488bd8               mov      rbx, rax
0000000142cdba71  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000142cdba76  4c3beb               cmp      r13, rbx
0000000142cdba79  7d51                 jge      0x142cdbacc
0000000142cdba7b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cdba80  488d7bff             lea      rdi, [rbx - 1]
0000000142cdba84  498bd6               mov      rdx, r14
0000000142cdba87  48d1ff               sar      rdi, 1
0000000142cdba8a  488bf7               mov      rsi, rdi
0000000142cdba8d  48c1e606             shl      rsi, 6
0000000142cdba91  4803f5               add      rsi, rbp
0000000142cdba94  488bce               mov      rcx, rsi
0000000142cdba97  41ffd4               call     r12
0000000142cdba9a  84c0                 test     al, al
0000000142cdba9c  742e                 je       0x142cdbacc
0000000142cdba9e  0f2806               movaps   xmm0, xmmword ptr [rsi]
0000000142cdbaa1  48c1e306             shl      rbx, 6
0000000142cdbaa5  0f29042b             movaps   xmmword ptr [rbx + rbp], xmm0
0000000142cdbaa9  0f284e10             movaps   xmm1, xmmword ptr [rsi + 0x10]
0000000142cdbaad  0f294c2b10           movaps   xmmword ptr [rbx + rbp + 0x10], xmm1
0000000142cdbab2  0f284620             movaps   xmm0, xmmword ptr [rsi + 0x20]
0000000142cdbab6  0f29442b20           movaps   xmmword ptr [rbx + rbp + 0x20], xmm0
0000000142cdbabb  0f284e30             movaps   xmm1, xmmword ptr [rsi + 0x30]
0000000142cdbabf  0f294c2b30           movaps   xmmword ptr [rbx + rbp + 0x30], xmm1
0000000142cdbac4  488bdf               mov      rbx, rdi
0000000142cdbac7  4c3bef               cmp      r13, rdi
0000000142cdbaca  7cb4                 jl       0x142cdba80
0000000142cdbacc  410f2806             movaps   xmm0, xmmword ptr [r14]
0000000142cdbad0  48c1e306             shl      rbx, 6
0000000142cdbad4  0f29042b             movaps   xmmword ptr [rbx + rbp], xmm0
0000000142cdbad8  410f284e10           movaps   xmm1, xmmword ptr [r14 + 0x10]
0000000142cdbadd  0f294c2b10           movaps   xmmword ptr [rbx + rbp + 0x10], xmm1
0000000142cdbae2  410f284620           movaps   xmm0, xmmword ptr [r14 + 0x20]
0000000142cdbae7  0f29442b20           movaps   xmmword ptr [rbx + rbp + 0x20], xmm0
0000000142cdbaec  410f284e30           movaps   xmm1, xmmword ptr [r14 + 0x30]
0000000142cdbaf1  0f294c2b30           movaps   xmmword ptr [rbx + rbp + 0x30], xmm1
0000000142cdbaf6  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142cdbafb  488b6c2468           mov      rbp, qword ptr [rsp + 0x68]
0000000142cdbb00  4883c420             add      rsp, 0x20
0000000142cdbb04  415e                 pop      r14
0000000142cdbb06  415d                 pop      r13
0000000142cdbb08  415c                 pop      r12
0000000142cdbb0a  5f                   pop      rdi
0000000142cdbb0b  5e                   pop      rsi
0000000142cdbb0c  c3                   ret      
