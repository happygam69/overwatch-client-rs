; 0x14068cde0..0x14068cf01 linear .pdata disassembly
000000014068cde0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014068cde5  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014068cdea  48897c2418           mov      qword ptr [rsp + 0x18], rdi
000000014068cdef  4156                 push     r14
000000014068cdf1  4883ec20             sub      rsp, 0x20
000000014068cdf5  488bfa               mov      rdi, rdx
000000014068cdf8  4c8bf1               mov      r14, rcx
000000014068cdfb  8b520c               mov      edx, dword ptr [rdx + 0xc]
000000014068cdfe  8b7708               mov      esi, dword ptr [rdi + 8]
000000014068ce01  85d2                 test     edx, edx
000000014068ce03  0f8997000000         jns      0x14068cea0
000000014068ce09  448b410c             mov      r8d, dword ptr [rcx + 0xc]
000000014068ce0d  4585c0               test     r8d, r8d
000000014068ce10  790a                 jns      0x14068ce1c
000000014068ce12  438d0400             lea      eax, [r8 + r8]
000000014068ce16  d1f8                 sar      eax, 1
000000014068ce18  3bf0                 cmp      esi, eax
000000014068ce1a  7e2f                 jle      0x14068ce4b
000000014068ce1c  8bd6                 mov      edx, esi
000000014068ce1e  488d0df34e3703       lea      rcx, [rip + 0x3374ef3]
000000014068ce25  c1e204               shl      edx, 4
000000014068ce28  41b801000000         mov      r8d, 1
000000014068ce2e  e85d665901           call     0x141c23490
000000014068ce33  4533c9               xor      r9d, r9d
000000014068ce36  4c8bd8               mov      r11, rax
000000014068ce39  4885c0               test     rax, rax
000000014068ce3c  440f45ce             cmovne   r9d, esi
000000014068ce40  7405                 je       0x14068ce47
000000014068ce42  4533c0               xor      r8d, r8d
000000014068ce45  eb15                 jmp      0x14068ce5c
000000014068ce47  458b460c             mov      r8d, dword ptr [r14 + 0xc]
000000014068ce4b  4d8b1e               mov      r11, qword ptr [r14]
000000014068ce4e  478d0c00             lea      r9d, [r8 + r8]
000000014068ce52  41d1f9               sar      r9d, 1
000000014068ce55  4181e000000080       and      r8d, 0x80000000
000000014068ce5c  4c635708             movsxd   r10, dword ptr [rdi + 8]
000000014068ce60  498bcb               mov      rcx, r11
000000014068ce63  488b17               mov      rdx, qword ptr [rdi]
000000014068ce66  49c1e204             shl      r10, 4
000000014068ce6a  4d03d3               add      r10, r11
000000014068ce6d  4d3bda               cmp      r11, r10
000000014068ce70  7416                 je       0x14068ce88
000000014068ce72  488bc2               mov      rax, rdx
000000014068ce75  4883c210             add      rdx, 0x10
000000014068ce79  0f1000               movups   xmm0, xmmword ptr [rax]
000000014068ce7c  0f1101               movups   xmmword ptr [rcx], xmm0
000000014068ce7f  4883c110             add      rcx, 0x10
000000014068ce83  493bca               cmp      rcx, r10
000000014068ce86  75ea                 jne      0x14068ce72
000000014068ce88  410fbaf11f           btr      r9d, 0x1f
000000014068ce8d  4d891e               mov      qword ptr [r14], r11
000000014068ce90  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068ce93  450bc8               or       r9d, r8d
000000014068ce96  45894e0c             mov      dword ptr [r14 + 0xc], r9d
000000014068ce9a  41894608             mov      dword ptr [r14 + 8], eax
000000014068ce9e  eb44                 jmp      0x14068cee4
000000014068cea0  85f6                 test     esi, esi
000000014068cea2  7f0c                 jg       0x14068ceb0
000000014068cea4  8b490c               mov      ecx, dword ptr [rcx + 0xc]
000000014068cea7  8d0412               lea      eax, [rdx + rdx]
000000014068ceaa  03c9                 add      ecx, ecx
000000014068ceac  3bc1                 cmp      eax, ecx
000000014068ceae  7e3b                 jle      0x14068ceeb
000000014068ceb0  8bc2                 mov      eax, edx
000000014068ceb2  4133460c             xor      eax, dword ptr [r14 + 0xc]
000000014068ceb6  2500000080           and      eax, 0x80000000
000000014068cebb  33c2                 xor      eax, edx
000000014068cebd  0fbaf21f             btr      edx, 0x1f
000000014068cec1  4189460c             mov      dword ptr [r14 + 0xc], eax
000000014068cec5  8b4708               mov      eax, dword ptr [rdi + 8]
000000014068cec8  41894608             mov      dword ptr [r14 + 8], eax
000000014068cecc  488b07               mov      rax, qword ptr [rdi]
000000014068cecf  498906               mov      qword ptr [r14], rax
000000014068ced2  4189560c             mov      dword ptr [r14 + 0xc], edx
000000014068ced6  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
000000014068cedd  48c70700000000       mov      qword ptr [rdi], 0
000000014068cee4  c7470800000000       mov      dword ptr [rdi + 8], 0
000000014068ceeb  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014068cef0  488b742438           mov      rsi, qword ptr [rsp + 0x38]
000000014068cef5  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
000000014068cefa  4883c420             add      rsp, 0x20
000000014068cefe  415e                 pop      r14
000000014068cf00  c3                   ret      
