; 0x1424da4c0..0x1424da58c linear .pdata disassembly
00000001424da4c0  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424da4c5  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424da4ca  48897c2420           mov      qword ptr [rsp + 0x20], rdi
00000001424da4cf  4156                 push     r14
00000001424da4d1  4883ec40             sub      rsp, 0x40
00000001424da4d5  418bf1               mov      esi, r9d
00000001424da4d8  498be8               mov      rbp, r8
00000001424da4db  4c8bf2               mov      r14, rdx
00000001424da4de  488bf9               mov      rdi, rcx
00000001424da4e1  e8fafeffff           call     0x1424da3e0
00000001424da4e6  4c8d4f58             lea      r9, [rdi + 0x58]
00000001424da4ea  448bc6               mov      r8d, esi
00000001424da4ed  488bd5               mov      rdx, rbp
00000001424da4f0  498bce               mov      rcx, r14
00000001424da4f3  e898f7ffff           call     0x1424d9c90
00000001424da4f8  84c0                 test     al, al
00000001424da4fa  757a                 jne      0x1424da576
00000001424da4fc  488b05c5585d01       mov      rax, qword ptr [rip + 0x15d58c5]
00000001424da503  488d0df604aa00       lea      rcx, [rip + 0xaa04f6]
00000001424da50a  c744243000000000     mov      dword ptr [rsp + 0x30], 0
00000001424da512  41b910000000         mov      r9d, 0x10
00000001424da518  48894c2428           mov      qword ptr [rsp + 0x28], rcx
00000001424da51d  448bc6               mov      r8d, esi
00000001424da520  488b0da9585d01       mov      rcx, qword ptr [rip + 0x15d58a9]
00000001424da527  33d2                 xor      edx, edx
00000001424da529  48895c2450           mov      qword ptr [rsp + 0x50], rbx
00000001424da52e  c644242000           mov      byte ptr [rsp + 0x20], 0
00000001424da533  ffd0                 call     rax
00000001424da535  448bc6               mov      r8d, esi
00000001424da538  48894750             mov      qword ptr [rdi + 0x50], rax
00000001424da53c  488bd5               mov      rdx, rbp
00000001424da53f  897748               mov      dword ptr [rdi + 0x48], esi
00000001424da542  488bc8               mov      rcx, rax
00000001424da545  e8663da200           call     0x142efe2b0
00000001424da54a  8b4f78               mov      ecx, dword ptr [rdi + 0x78]
00000001424da54d  0faf4f6c             imul     ecx, dword ptr [rdi + 0x6c]
00000001424da551  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424da556  c6473800             mov      byte ptr [rdi + 0x38], 0
00000001424da55a  c6879000000001       mov      byte ptr [rdi + 0x90], 1
00000001424da561  48034f50             add      rcx, qword ptr [rdi + 0x50]
00000001424da565  48898f88000000       mov      qword ptr [rdi + 0x88], rcx
00000001424da56c  32c0                 xor      al, al
00000001424da56e  410f1006             movups   xmm0, xmmword ptr [r14]
00000001424da572  0f114708             movups   xmmword ptr [rdi + 8], xmm0
00000001424da576  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
00000001424da57b  488b742460           mov      rsi, qword ptr [rsp + 0x60]
00000001424da580  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
00000001424da585  4883c440             add      rsp, 0x40
00000001424da589  415e                 pop      r14
00000001424da58b  c3                   ret      
