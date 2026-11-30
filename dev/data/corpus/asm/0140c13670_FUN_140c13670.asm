; 0x140c13670..0x140c1373b linear .pdata disassembly
0000000140c13670  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140c13675  8bda                 mov      ebx, edx
0000000140c13677  4c8bc1               mov      r8, rcx
0000000140c1367a  85d2                 test     edx, edx
0000000140c1367c  0f84b3000000         je       0x140c13735
0000000140c13682  448b89c8030000       mov      r9d, dword ptr [rcx + 0x3c8]
0000000140c13689  4585c9               test     r9d, r9d
0000000140c1368c  746a                 je       0x140c136f8
0000000140c1368e  3911                 cmp      dword ptr [rcx], edx
0000000140c13690  7266                 jb       0x140c136f8
0000000140c13692  458d59ff             lea      r11d, [r9 - 1]
0000000140c13696  4585db               test     r11d, r11d
0000000140c13699  0f8896000000         js       0x140c13735
0000000140c1369f  33d2                 xor      edx, edx
0000000140c136a1  418b88b4030000       mov      ecx, dword ptr [r8 + 0x3b4]
0000000140c136a8  85c9                 test     ecx, ecx
0000000140c136aa  7505                 jne      0x140c136b1
0000000140c136ac  488bc2               mov      rax, rdx
0000000140c136af  eb2d                 jmp      0x140c136de
0000000140c136b1  418b80b0030000       mov      eax, dword ptr [r8 + 0x3b0]
0000000140c136b8  412bc3               sub      eax, r11d
0000000140c136bb  7914                 jns      0x140c136d1
0000000140c136bd  458b90a0030000       mov      r10d, dword ptr [r8 + 0x3a0]
0000000140c136c4  413bca               cmp      ecx, r10d
0000000140c136c7  7d05                 jge      0x140c136ce
0000000140c136c9  488bc2               mov      rax, rdx
0000000140c136cc  eb10                 jmp      0x140c136de
0000000140c136ce  4103c2               add      eax, r10d
0000000140c136d1  4898                 cdqe     
0000000140c136d3  486bc01c             imul     rax, rax, 0x1c
0000000140c136d7  4883c020             add      rax, 0x20
0000000140c136db  4903c0               add      rax, r8
0000000140c136de  3918                 cmp      dword ptr [rax], ebx
0000000140c136e0  7353                 jae      0x140c13735
0000000140c136e2  41ffc9               dec      r9d
0000000140c136e5  4183eb01             sub      r11d, 1
0000000140c136e9  458988c8030000       mov      dword ptr [r8 + 0x3c8], r9d
0000000140c136f0  79af                 jns      0x140c136a1
0000000140c136f2  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140c136f7  c3                   ret      
0000000140c136f8  33d2                 xor      edx, edx
0000000140c136fa  c7410a00000000       mov      dword ptr [rcx + 0xa], 0
0000000140c13701  895110               mov      dword ptr [rcx + 0x10], edx
0000000140c13704  66895108             mov      word ptr [rcx + 8], dx
0000000140c13708  6689510e             mov      word ptr [rcx + 0xe], dx
0000000140c1370c  8911                 mov      dword ptr [rcx], edx
0000000140c1370e  66895118             mov      word ptr [rcx + 0x18], dx
0000000140c13712  8991b4030000         mov      dword ptr [rcx + 0x3b4], edx
0000000140c13718  488991c4030000       mov      qword ptr [rcx + 0x3c4], rdx
0000000140c1371f  8991c0030000         mov      dword ptr [rcx + 0x3c0], edx
0000000140c13725  66c741140001         mov      word ptr [rcx + 0x14], 0x100
0000000140c1372b  c781b0030000ffffffff mov      dword ptr [rcx + 0x3b0], 0xffffffff
0000000140c13735  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140c1373a  c3                   ret      
