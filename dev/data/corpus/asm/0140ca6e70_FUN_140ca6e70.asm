; 0x140ca6e70..0x140ca6f2f linear .pdata disassembly
0000000140ca6e70  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca6e75  4c8bd9               mov      r11, rcx
0000000140ca6e78  4885d2               test     rdx, rdx
0000000140ca6e7b  7444                 je       0x140ca6ec1
0000000140ca6e7d  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140ca6e85  743a                 je       0x140ca6ec1
0000000140ca6e87  448b8998060000       mov      r9d, dword ptr [rcx + 0x698]
0000000140ca6e8e  33c0                 xor      eax, eax
0000000140ca6e90  4585c9               test     r9d, r9d
0000000140ca6e93  7e2c                 jle      0x140ca6ec1
0000000140ca6e95  4c8b9190060000       mov      r10, qword ptr [rcx + 0x690]
0000000140ca6e9c  0f1f4000             nop      dword ptr [rax]
0000000140ca6ea0  4863c8               movsxd   rcx, eax
0000000140ca6ea3  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140ca6ea7  48c1e104             shl      rcx, 4
0000000140ca6eab  4903ca               add      rcx, r10
0000000140ca6eae  443b411c             cmp      r8d, dword ptr [rcx + 0x1c]
0000000140ca6eb2  7206                 jb       0x140ca6eba
0000000140ca6eb4  443b4120             cmp      r8d, dword ptr [rcx + 0x20]
0000000140ca6eb8  720f                 jb       0x140ca6ec9
0000000140ca6eba  ffc0                 inc      eax
0000000140ca6ebc  413bc1               cmp      eax, r9d
0000000140ca6ebf  7cdf                 jl       0x140ca6ea0
0000000140ca6ec1  33c0                 xor      eax, eax
0000000140ca6ec3  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6ec8  c3                   ret      
0000000140ca6ec9  4885c9               test     rcx, rcx
0000000140ca6ecc  74f3                 je       0x140ca6ec1
0000000140ca6ece  6690                 nop      
0000000140ca6ed0  48395128             cmp      qword ptr [rcx + 0x28], rdx
0000000140ca6ed4  7450                 je       0x140ca6f26
0000000140ca6ed6  ffc0                 inc      eax
0000000140ca6ed8  413bc1               cmp      eax, r9d
0000000140ca6edb  7de4                 jge      0x140ca6ec1
0000000140ca6edd  4d8b9390060000       mov      r10, qword ptr [r11 + 0x690]
0000000140ca6ee4  0f1f4000             nop      dword ptr [rax]
0000000140ca6ee8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140ca6ef0  4863c8               movsxd   rcx, eax
0000000140ca6ef3  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140ca6ef7  48c1e104             shl      rcx, 4
0000000140ca6efb  4903ca               add      rcx, r10
0000000140ca6efe  443b411c             cmp      r8d, dword ptr [rcx + 0x1c]
0000000140ca6f02  7206                 jb       0x140ca6f0a
0000000140ca6f04  443b4120             cmp      r8d, dword ptr [rcx + 0x20]
0000000140ca6f08  720f                 jb       0x140ca6f19
0000000140ca6f0a  ffc0                 inc      eax
0000000140ca6f0c  413bc1               cmp      eax, r9d
0000000140ca6f0f  7cdf                 jl       0x140ca6ef0
0000000140ca6f11  33c0                 xor      eax, eax
0000000140ca6f13  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6f18  c3                   ret      
0000000140ca6f19  4885c9               test     rcx, rcx
0000000140ca6f1c  75b2                 jne      0x140ca6ed0
0000000140ca6f1e  33c0                 xor      eax, eax
0000000140ca6f20  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6f25  c3                   ret      
0000000140ca6f26  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000140ca6f2b  488bc1               mov      rax, rcx
0000000140ca6f2e  c3                   ret      
