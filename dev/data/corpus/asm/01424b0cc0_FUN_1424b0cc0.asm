; 0x1424b0cc0..0x1424b0e45 linear .pdata disassembly
00000001424b0cc0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424b0cc5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
00000001424b0cca  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424b0ccf  57                   push     rdi
00000001424b0cd0  4154                 push     r12
00000001424b0cd2  4155                 push     r13
00000001424b0cd4  4156                 push     r14
00000001424b0cd6  4157                 push     r15
00000001424b0cd8  4883ec30             sub      rsp, 0x30
00000001424b0cdc  440fb64205           movzx    r8d, byte ptr [rdx + 5]
00000001424b0ce1  4c8d7240             lea      r14, [rdx + 0x40]
00000001424b0ce5  4584c0               test     r8b, r8b
00000001424b0ce8  488d6a28             lea      rbp, [rdx + 0x28]
00000001424b0cec  488bf1               mov      rsi, rcx
00000001424b0cef  b818010000           mov      eax, 0x118
00000001424b0cf4  b948000000           mov      ecx, 0x48
00000001424b0cf9  bf90020000           mov      edi, 0x290
00000001424b0cfe  0f44c1               cmove    eax, ecx
00000001424b0d01  4c8bea               mov      r13, rdx
00000001424b0d04  488d0c30             lea      rcx, [rax + rsi]
00000001424b0d08  b8e8010000           mov      eax, 0x1e8
00000001424b0d0d  0f44f8               cmove    edi, eax
00000001424b0d10  48894c2468           mov      qword ptr [rsp + 0x68], rcx
00000001424b0d15  4803fe               add      rdi, rsi
00000001424b0d18  b006                 mov      al, 6
00000001424b0d1a  80b99000000000       cmp      byte ptr [rcx + 0x90], 0
00000001424b0d21  0f84c6000000         je       0x1424b0ded
00000001424b0d27  440fb64204           movzx    r8d, byte ptr [rdx + 4]
00000001424b0d2c  4c8d4a38             lea      r9, [rdx + 0x38]
00000001424b0d30  4883c218             add      rdx, 0x18
00000001424b0d34  48c744242800000000   mov      qword ptr [rsp + 0x28], 0
00000001424b0d3d  4c89742420           mov      qword ptr [rsp + 0x20], r14
00000001424b0d42  e8e9990200           call     0x1424da730
00000001424b0d47  84c0                 test     al, al
00000001424b0d49  0f8593000000         jne      0x1424b0de2
00000001424b0d4f  450fb64505           movzx    r8d, byte ptr [r13 + 5]
00000001424b0d54  b9f0000000           mov      ecx, 0xf0
00000001424b0d59  4d8b5538             mov      r10, qword ptr [r13 + 0x38]
00000001424b0d5d  4584c0               test     r8b, r8b
00000001424b0d60  b8c0010000           mov      eax, 0x1c0
00000001424b0d65  4d8bca               mov      r9, r10
00000001424b0d68  0f44c1               cmove    eax, ecx
00000001424b0d6b  b9c8010000           mov      ecx, 0x1c8
00000001424b0d70  488b1430             mov      rdx, qword ptr [rax + rsi]
00000001424b0d74  b8f8000000           mov      eax, 0xf8
00000001424b0d79  0f44c8               cmove    ecx, eax
00000001424b0d7c  b8e0010000           mov      eax, 0x1e0
00000001424b0d81  8b0c31               mov      ecx, dword ptr [rcx + rsi]
00000001424b0d84  c1e103               shl      ecx, 3
00000001424b0d87  49d3e9               shr      r9, cl
00000001424b0d8a  b910010000           mov      ecx, 0x110
00000001424b0d8f  4584c0               test     r8b, r8b
00000001424b0d92  0f44c1               cmove    eax, ecx
00000001424b0d95  443b0c30             cmp      r9d, dword ptr [rax + rsi]
00000001424b0d99  721a                 jb       0x1424b0db5
00000001424b0d9b  0f10052e0bfc00       movups   xmm0, xmmword ptr [rip + 0xfc0b2e]
00000001424b0da2  488b542468           mov      rdx, qword ptr [rsp + 0x68]
00000001424b0da7  0f114500             movups   xmmword ptr [rbp], xmm0
00000001424b0dab  49c7453800000000     mov      qword ptr [r13 + 0x38], 0
00000001424b0db3  eb6b                 jmp      0x1424b0e20
00000001424b0db5  4584c0               test     r8b, r8b
00000001424b0db8  b908010000           mov      ecx, 0x108
00000001424b0dbd  b8d8010000           mov      eax, 0x1d8
00000001424b0dc2  0f44c1               cmove    eax, ecx
00000001424b0dc5  4923d2               and      rdx, r10
00000001424b0dc8  418bc9               mov      ecx, r9d
00000001424b0dcb  4803c9               add      rcx, rcx
00000001424b0dce  488b0430             mov      rax, qword ptr [rax + rsi]
00000001424b0dd2  0f1004c8             movups   xmm0, xmmword ptr [rax + rcx*8]
00000001424b0dd6  32c0                 xor      al, al
00000001424b0dd8  0f114500             movups   xmmword ptr [rbp], xmm0
00000001424b0ddc  49895538             mov      qword ptr [r13 + 0x38], rdx
00000001424b0de0  eb46                 jmp      0x1424b0e28
00000001424b0de2  3c06                 cmp      al, 6
00000001424b0de4  7407                 je       0x1424b0ded
00000001424b0de6  488b542468           mov      rdx, qword ptr [rsp + 0x68]
00000001424b0deb  eb33                 jmp      0x1424b0e20
00000001424b0ded  80bf9000000000       cmp      byte ptr [rdi + 0x90], 0
00000001424b0df4  7432                 je       0x1424b0e28
00000001424b0df6  450fb64504           movzx    r8d, byte ptr [r13 + 4]
00000001424b0dfb  4d8d4d38             lea      r9, [r13 + 0x38]
00000001424b0dff  48896c2428           mov      qword ptr [rsp + 0x28], rbp
00000001424b0e04  498d5518             lea      rdx, [r13 + 0x18]
00000001424b0e08  488bcf               mov      rcx, rdi
00000001424b0e0b  4c89742420           mov      qword ptr [rsp + 0x20], r14
00000001424b0e10  e81b990200           call     0x1424da730
00000001424b0e15  84c0                 test     al, al
00000001424b0e17  740f                 je       0x1424b0e28
00000001424b0e19  3c06                 cmp      al, 6
00000001424b0e1b  740b                 je       0x1424b0e28
00000001424b0e1d  488bd7               mov      rdx, rdi
00000001424b0e20  488bce               mov      rcx, rsi
00000001424b0e23  e8b8fdffff           call     0x1424b0be0
00000001424b0e28  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
00000001424b0e2d  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
00000001424b0e32  488b742478           mov      rsi, qword ptr [rsp + 0x78]
00000001424b0e37  4883c430             add      rsp, 0x30
00000001424b0e3b  415f                 pop      r15
00000001424b0e3d  415e                 pop      r14
00000001424b0e3f  415d                 pop      r13
00000001424b0e41  415c                 pop      r12
00000001424b0e43  5f                   pop      rdi
00000001424b0e44  c3                   ret      
