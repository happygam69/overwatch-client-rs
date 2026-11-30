; 0x140ca7b70..0x140ca7c2e linear .pdata disassembly
0000000140ca7b70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca7b75  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140ca7b7d  4c8bd9               mov      r11, rcx
0000000140ca7b80  743f                 je       0x140ca7bc1
0000000140ca7b82  448b8998060000       mov      r9d, dword ptr [rcx + 0x698]
0000000140ca7b89  33c0                 xor      eax, eax
0000000140ca7b8b  4585c9               test     r9d, r9d
0000000140ca7b8e  7e31                 jle      0x140ca7bc1
0000000140ca7b90  4c8b9190060000       mov      r10, qword ptr [rcx + 0x690]
0000000140ca7b97  660f1f840000000000   nop      word ptr [rax + rax]
0000000140ca7ba0  4863c8               movsxd   rcx, eax
0000000140ca7ba3  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140ca7ba7  48c1e104             shl      rcx, 4
0000000140ca7bab  4903ca               add      rcx, r10
0000000140ca7bae  443b411c             cmp      r8d, dword ptr [rcx + 0x1c]
0000000140ca7bb2  7206                 jb       0x140ca7bba
0000000140ca7bb4  443b4120             cmp      r8d, dword ptr [rcx + 0x20]
0000000140ca7bb8  720f                 jb       0x140ca7bc9
0000000140ca7bba  ffc0                 inc      eax
0000000140ca7bbc  413bc1               cmp      eax, r9d
0000000140ca7bbf  7cdf                 jl       0x140ca7ba0
0000000140ca7bc1  32c0                 xor      al, al
0000000140ca7bc3  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca7bc8  c3                   ret      
0000000140ca7bc9  4885c9               test     rcx, rcx
0000000140ca7bcc  74f3                 je       0x140ca7bc1
0000000140ca7bce  6690                 nop      
0000000140ca7bd0  488b4928             mov      rcx, qword ptr [rcx + 0x28]
0000000140ca7bd4  395110               cmp      dword ptr [rcx + 0x10], edx
0000000140ca7bd7  744d                 je       0x140ca7c26
0000000140ca7bd9  ffc0                 inc      eax
0000000140ca7bdb  413bc1               cmp      eax, r9d
0000000140ca7bde  7de1                 jge      0x140ca7bc1
0000000140ca7be0  4d8b9390060000       mov      r10, qword ptr [r11 + 0x690]
0000000140ca7be7  660f1f840000000000   nop      word ptr [rax + rax]
0000000140ca7bf0  4863c8               movsxd   rcx, eax
0000000140ca7bf3  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140ca7bf7  48c1e104             shl      rcx, 4
0000000140ca7bfb  4903ca               add      rcx, r10
0000000140ca7bfe  443b411c             cmp      r8d, dword ptr [rcx + 0x1c]
0000000140ca7c02  7206                 jb       0x140ca7c0a
0000000140ca7c04  443b4120             cmp      r8d, dword ptr [rcx + 0x20]
0000000140ca7c08  720f                 jb       0x140ca7c19
0000000140ca7c0a  ffc0                 inc      eax
0000000140ca7c0c  413bc1               cmp      eax, r9d
0000000140ca7c0f  7cdf                 jl       0x140ca7bf0
0000000140ca7c11  32c0                 xor      al, al
0000000140ca7c13  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca7c18  c3                   ret      
0000000140ca7c19  4885c9               test     rcx, rcx
0000000140ca7c1c  75b2                 jne      0x140ca7bd0
0000000140ca7c1e  32c0                 xor      al, al
0000000140ca7c20  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca7c25  c3                   ret      
0000000140ca7c26  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca7c2b  b001                 mov      al, 1
0000000140ca7c2d  c3                   ret      
