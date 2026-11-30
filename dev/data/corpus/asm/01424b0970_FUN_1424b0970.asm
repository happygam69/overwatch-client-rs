; 0x1424b0970..0x1424b0a3d linear .pdata disassembly
00000001424b0970  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424b0975  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001424b097a  57                   push     rdi
00000001424b097b  4883ec20             sub      rsp, 0x20
00000001424b097f  c6413717             mov      byte ptr [rcx + 0x37], 0x17
00000001424b0983  488d3d4ef45f01       lea      rdi, [rip + 0x15ff44e]
00000001424b098a  c6410800             mov      byte ptr [rcx + 8], 0
00000001424b098e  33f6                 xor      esi, esi
00000001424b0990  40887120             mov      byte ptr [rcx + 0x20], sil
00000001424b0994  488bd9               mov      rbx, rcx
00000001424b0997  48897110             mov      qword ptr [rcx + 0x10], rsi
00000001424b099b  488bc7               mov      rax, rdi
00000001424b099e  4883c801             or       rax, 1
00000001424b09a2  48894118             mov      qword ptr [rcx + 0x18], rax
00000001424b09a6  0f1005230ffc00       movups   xmm0, xmmword ptr [rip + 0xfc0f23]
00000001424b09ad  0f114138             movups   xmmword ptr [rcx + 0x38], xmm0
00000001424b09b1  4883c148             add      rcx, 0x48
00000001424b09b5  e886990200           call     0x1424da340
00000001424b09ba  488d8b18010000       lea      rcx, [rbx + 0x118]
00000001424b09c1  4889b3f0000000       mov      qword ptr [rbx + 0xf0], rsi
00000001424b09c8  89b3f8000000         mov      dword ptr [rbx + 0xf8], esi
00000001424b09ce  4889bb00010000       mov      qword ptr [rbx + 0x100], rdi
00000001424b09d5  4889b308010000       mov      qword ptr [rbx + 0x108], rsi
00000001424b09dc  4889b310010000       mov      qword ptr [rbx + 0x110], rsi
00000001424b09e3  e858990200           call     0x1424da340
00000001424b09e8  488d8be8010000       lea      rcx, [rbx + 0x1e8]
00000001424b09ef  4889b3c0010000       mov      qword ptr [rbx + 0x1c0], rsi
00000001424b09f6  89b3c8010000         mov      dword ptr [rbx + 0x1c8], esi
00000001424b09fc  4889bbd0010000       mov      qword ptr [rbx + 0x1d0], rdi
00000001424b0a03  4889b3d8010000       mov      qword ptr [rbx + 0x1d8], rsi
00000001424b0a0a  4889b3e0010000       mov      qword ptr [rbx + 0x1e0], rsi
00000001424b0a11  e82a990200           call     0x1424da340
00000001424b0a16  488d8b90020000       lea      rcx, [rbx + 0x290]
00000001424b0a1d  e81e990200           call     0x1424da340
00000001424b0a22  488bcb               mov      rcx, rbx
00000001424b0a25  e806421e00           call     0x142694c30
00000001424b0a2a  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001424b0a2f  488bc3               mov      rax, rbx
00000001424b0a32  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424b0a37  4883c420             add      rsp, 0x20
00000001424b0a3b  5f                   pop      rdi
00000001424b0a3c  c3                   ret      
