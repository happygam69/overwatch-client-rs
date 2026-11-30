; 0x140cb1b30..0x140cb1c40 linear .pdata disassembly
0000000140cb1b30  4055                 push     rbp
0000000140cb1b32  4883ec30             sub      rsp, 0x30
0000000140cb1b36  83b9581a000000       cmp      dword ptr [rcx + 0x1a58], 0
0000000140cb1b3d  498be9               mov      rbp, r9
0000000140cb1b40  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000140cb1b45  418bd8               mov      ebx, r8d
0000000140cb1b48  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000140cb1b4d  488bf1               mov      rsi, rcx
0000000140cb1b50  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140cb1b55  448bf2               mov      r14d, edx
0000000140cb1b58  757a                 jne      0x140cb1bd4
0000000140cb1b5a  48897c2428           mov      qword ptr [rsp + 0x28], rdi
0000000140cb1b5f  83fb01               cmp      ebx, 1
0000000140cb1b62  7c65                 jl       0x140cb1bc9
0000000140cb1b64  8b815c1a0000         mov      eax, dword ptr [rcx + 0x1a5c]
0000000140cb1b6a  03c0                 add      eax, eax
0000000140cb1b6c  d1f8                 sar      eax, 1
0000000140cb1b6e  3bd8                 cmp      ebx, eax
0000000140cb1b70  7e12                 jle      0x140cb1b84
0000000140cb1b72  8bd3                 mov      edx, ebx
0000000140cb1b74  4881c1501a0000       add      rcx, 0x1a50
0000000140cb1b7b  e8b0020100           call     0x140cc1e30
0000000140cb1b80  84c0                 test     al, al
0000000140cb1b82  744b                 je       0x140cb1bcf
0000000140cb1b84  486396581a0000       movsxd   rdx, dword ptr [rsi + 0x1a58]
0000000140cb1b8b  488b86501a0000       mov      rax, qword ptr [rsi + 0x1a50]
0000000140cb1b92  488bca               mov      rcx, rdx
0000000140cb1b95  48c1e105             shl      rcx, 5
0000000140cb1b99  4803c1               add      rax, rcx
0000000140cb1b9c  8bcb                 mov      ecx, ebx
0000000140cb1b9e  2bca                 sub      ecx, edx
0000000140cb1ba0  4863d1               movsxd   rdx, ecx
0000000140cb1ba3  48c1e205             shl      rdx, 5
0000000140cb1ba7  4803d0               add      rdx, rax
0000000140cb1baa  483bc2               cmp      rax, rdx
0000000140cb1bad  741a                 je       0x140cb1bc9
0000000140cb1baf  0f57c0               xorps    xmm0, xmm0
0000000140cb1bb2  0f1100               movups   xmmword ptr [rax], xmm0
0000000140cb1bb5  c74010ffffffff       mov      dword ptr [rax + 0x10], 0xffffffff
0000000140cb1bbc  c6401400             mov      byte ptr [rax + 0x14], 0
0000000140cb1bc0  4883c020             add      rax, 0x20
0000000140cb1bc4  483bc2               cmp      rax, rdx
0000000140cb1bc7  75e9                 jne      0x140cb1bb2
0000000140cb1bc9  899e581a0000         mov      dword ptr [rsi + 0x1a58], ebx
0000000140cb1bcf  488b7c2428           mov      rdi, qword ptr [rsp + 0x28]
0000000140cb1bd4  33d2                 xor      edx, edx
0000000140cb1bd6  418bc6               mov      eax, r14d
0000000140cb1bd9  f7f3                 div      ebx
0000000140cb1bdb  488b86501a0000       mov      rax, qword ptr [rsi + 0x1a50]
0000000140cb1be2  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cb1be7  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cb1bec  4863ca               movsxd   rcx, edx
0000000140cb1bef  48c1e105             shl      rcx, 5
0000000140cb1bf3  4439740110           cmp      dword ptr [rcx + rax + 0x10], r14d
0000000140cb1bf8  7410                 je       0x140cb1c0a
0000000140cb1bfa  0f28053fb15d02       movaps   xmm0, xmmword ptr [rip + 0x25db13f]
0000000140cb1c01  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000140cb1c05  4489740110           mov      dword ptr [rcx + rax + 0x10], r14d
0000000140cb1c0a  0fb6542460           movzx    edx, byte ptr [rsp + 0x60]
0000000140cb1c0f  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140cb1c14  84d2                 test     dl, dl
0000000140cb1c16  7416                 je       0x140cb1c2e
0000000140cb1c18  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000140cb1c1c  0f584500             addps    xmm0, xmmword ptr [rbp]
0000000140cb1c20  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000140cb1c24  88540114             mov      byte ptr [rcx + rax + 0x14], dl
0000000140cb1c28  4883c430             add      rsp, 0x30
0000000140cb1c2c  5d                   pop      rbp
0000000140cb1c2d  c3                   ret      
0000000140cb1c2e  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000140cb1c32  0f110401             movups   xmmword ptr [rcx + rax], xmm0
0000000140cb1c36  88540114             mov      byte ptr [rcx + rax + 0x14], dl
0000000140cb1c3a  4883c430             add      rsp, 0x30
0000000140cb1c3e  5d                   pop      rbp
0000000140cb1c3f  c3                   ret      
