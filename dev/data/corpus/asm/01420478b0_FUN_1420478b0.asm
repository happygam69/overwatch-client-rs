; 0x1420478b0..0x142047a6f linear .pdata disassembly
00000001420478b0  4053                 push     rbx
00000001420478b2  56                   push     rsi
00000001420478b3  57                   push     rdi
00000001420478b4  4883ec30             sub      rsp, 0x30
00000001420478b8  488b5908             mov      rbx, qword ptr [rcx + 8]
00000001420478bc  4c8d4c2450           lea      r9, [rsp + 0x50]
00000001420478c1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
00000001420478cb  4c8d442458           lea      r8, [rsp + 0x58]
00000001420478d0  4803d8               add      rbx, rax
00000001420478d3  488d542420           lea      rdx, [rsp + 0x20]
00000001420478d8  48c1cb22             ror      rbx, 0x22
00000001420478dc  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
00000001420478e6  4833d8               xor      rbx, rax
00000001420478e9  488bf9               mov      rdi, rcx
00000001420478ec  488d4c2468           lea      rcx, [rsp + 0x68]
00000001420478f1  48c1cb2b             ror      rbx, 0x2b
00000001420478f5  e886a6fbff           call     0x142001f80
00000001420478fa  448b442450           mov      r8d, dword ptr [rsp + 0x50]
00000001420478ff  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
0000000142047903  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204790b  488bf2               mov      rsi, rdx
000000014204790e  4823542420           and      rdx, qword ptr [rsp + 0x20]
0000000142047913  4823742468           and      rsi, qword ptr [rsp + 0x68]
0000000142047918  488bc2               mov      rax, rdx
000000014204791b  48d1e8               shr      rax, 1
000000014204791e  48d3ee               shr      rsi, cl
0000000142047921  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204792b  4823c1               and      rax, rcx
000000014204792e  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142047938  482bd0               sub      rdx, rax
000000014204793b  488bc2               mov      rax, rdx
000000014204793e  4823d1               and      rdx, rcx
0000000142047941  48c1e802             shr      rax, 2
0000000142047945  4823c1               and      rax, rcx
0000000142047948  4803c2               add      rax, rdx
000000014204794b  488bc8               mov      rcx, rax
000000014204794e  48c1e904             shr      rcx, 4
0000000142047952  4803c8               add      rcx, rax
0000000142047955  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204795f  4823c8               and      rcx, rax
0000000142047962  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204796c  480fafc8             imul     rcx, rax
0000000142047970  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000142047979  48c1e938             shr      rcx, 0x38
000000014204797d  4803c8               add      rcx, rax
0000000142047980  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142047987  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204798b  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142047995  48c1ca38             ror      rdx, 0x38
0000000142047999  488d4c2460           lea      rcx, [rsp + 0x60]
000000014204799e  4803d0               add      rdx, rax
00000001420479a1  488b05f01bb301       mov      rax, qword ptr [rip + 0x1b31bf0]
00000001420479a8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
00000001420479af  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
00000001420479b9  4833d0               xor      rdx, rax
00000001420479bc  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
00000001420479c6  482bd0               sub      rdx, rax
00000001420479c9  0fb60523078001       movzx    eax, byte ptr [rip + 0x1800723]
00000001420479d0  4833d0               xor      rdx, rax
00000001420479d3  4889542460           mov      qword ptr [rsp + 0x60], rdx
00000001420479d8  e863ba4ffe           call     0x140543440
00000001420479dd  0f1f00               nop      dword ptr [rax]
00000001420479e0  24ff                 and      al, 0xff
00000001420479e2  710b                 jno      0x1420479ef
00000001420479e4  90                   nop      
00000001420479e5  90                   nop      
00000001420479e6  50                   push     rax
00000001420479e7  c6c0fa               mov      al, 0xfa
00000001420479ea  80ee02               sub      dh, 2
00000001420479ed  0f8771150100         ja       0x142058f64
00000001420479f3  5b                   pop      rbx
00000001420479f4  81ea71632ebb         sub      edx, 0xbb2e6371
00000001420479fa  81c3516ee6bf         add      ebx, 0xbfe66e51
0000000142047a00  f6df                 neg      bh
0000000142047a02  c7c28f227113         mov      edx, 0x1371228f
0000000142047a08  83c6bf               add      esi, -0x41
0000000142047a0b  5f                   pop      rdi
0000000142047a0c  e8225f0000           call     0x14204d933
0000000142047a11  f6db                 neg      bl
0000000142047a13  80c366               add      bl, 0x66
0000000142047a16  4d838f0a70488b44     or       qword ptr [r15 - 0x74b78ff6], 0x44
0000000142047a1e  2460                 and      al, 0x60
0000000142047a20  f7de                 neg      esi
0000000142047a22  488bd8               mov      rbx, rax
0000000142047a25  48c1e815             shr      rax, 0x15
0000000142047a29  48c1e32b             shl      rbx, 0x2b
0000000142047a2d  480bd8               or       rbx, rax
0000000142047a30  4863c6               movsxd   rax, esi
0000000142047a33  4823d8               and      rbx, rax
0000000142047a36  f7477c80030001       test     dword ptr [rdi + 0x7c], 0x1000380
0000000142047a3d  488bcb               mov      rcx, rbx
0000000142047a40  0f94c2               sete     dl
0000000142047a43  e8381efbff           call     0x141ff9880
0000000142047a48  3c01                 cmp      al, 1
0000000142047a4a  751b                 jne      0x142047a67
0000000142047a4c  ff8738010000         inc      dword ptr [rdi + 0x138]
0000000142047a52  488bd3               mov      rdx, rbx
0000000142047a55  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
0000000142047a5b  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
0000000142047a62  e8592ae3ff           call     0x141e7a4c0
0000000142047a67  4883c430             add      rsp, 0x30
0000000142047a6b  5f                   pop      rdi
0000000142047a6c  5e                   pop      rsi
0000000142047a6d  5b                   pop      rbx
0000000142047a6e  c3                   ret      
