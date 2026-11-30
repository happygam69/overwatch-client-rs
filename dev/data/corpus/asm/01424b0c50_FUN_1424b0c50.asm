; 0x1424b0c50..0x1424b0cb8 linear .pdata disassembly
00000001424b0c50  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424b0c55  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001424b0c5a  57                   push     rdi
00000001424b0c5b  4883ec20             sub      rsp, 0x20
00000001424b0c5f  488bda               mov      rbx, rdx
00000001424b0c62  488bf9               mov      rdi, rcx
00000001424b0c65  e8b63f1e00           call     0x142694c20
00000001424b0c6a  807f0800             cmp      byte ptr [rdi + 8], 0
00000001424b0c6e  7515                 jne      0x1424b0c85
00000001424b0c70  0f104318             movups   xmm0, xmmword ptr [rbx + 0x18]
00000001424b0c74  48c7433800000000     mov      qword ptr [rbx + 0x38], 0
00000001424b0c7c  4032f6               xor      sil, sil
00000001424b0c7f  0f114328             movups   xmmword ptr [rbx + 0x28], xmm0
00000001424b0c83  eb0e                 jmp      0x1424b0c93
00000001424b0c85  488bd3               mov      rdx, rbx
00000001424b0c88  488bcf               mov      rcx, rdi
00000001424b0c8b  e830000000           call     0x1424b0cc0
00000001424b0c90  0fb6f0               movzx    esi, al
00000001424b0c93  488bcf               mov      rcx, rdi
00000001424b0c96  e8b53f1e00           call     0x142694c50
00000001424b0c9b  4c8b4308             mov      r8, qword ptr [rbx + 8]
00000001424b0c9f  400fb6d6             movzx    edx, sil
00000001424b0ca3  488bcb               mov      rcx, rbx
00000001424b0ca6  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424b0cab  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001424b0cb0  4883c420             add      rsp, 0x20
00000001424b0cb4  5f                   pop      rdi
00000001424b0cb5  49ffe0               jmp      r8
