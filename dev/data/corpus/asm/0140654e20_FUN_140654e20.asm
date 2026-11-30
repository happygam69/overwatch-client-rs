; 0x140654e20..0x140655088 linear .pdata disassembly
0000000140654e20  4055                 push     rbp
0000000140654e22  57                   push     rdi
0000000140654e23  4883ec28             sub      rsp, 0x28
0000000140654e27  418b401c             mov      eax, dword ptr [r8 + 0x1c]
0000000140654e2b  418be9               mov      ebp, r9d
0000000140654e2e  458b4818             mov      r9d, dword ptr [r8 + 0x18]
0000000140654e32  498bf8               mov      rdi, r8
0000000140654e35  4c8bd2               mov      r10, rdx
0000000140654e38  413bc1               cmp      eax, r9d
0000000140654e3b  0f8340020000         jae      0x140655081
0000000140654e41  488b5708             mov      rdx, qword ptr [rdi + 8]
0000000140654e45  448d4001             lea      r8d, [rax + 1]
0000000140654e49  8bc8                 mov      ecx, eax
0000000140654e4b  4489471c             mov      dword ptr [rdi + 0x1c], r8d
0000000140654e4f  41c1e806             shr      r8d, 6
0000000140654e53  48d3ea               shr      rdx, cl
0000000140654e56  c1e806               shr      eax, 6
0000000140654e59  413bc0               cmp      eax, r8d
0000000140654e5c  7417                 je       0x140654e75
0000000140654e5e  418d413f             lea      eax, [r9 + 0x3f]
0000000140654e62  c1e806               shr      eax, 6
0000000140654e65  443bc0               cmp      r8d, eax
0000000140654e68  730b                 jae      0x140654e75
0000000140654e6a  488b07               mov      rax, qword ptr [rdi]
0000000140654e6d  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140654e71  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140654e75  f6c201               test     dl, 1
0000000140654e78  0f8403020000         je       0x140655081
0000000140654e7e  498b4218             mov      rax, qword ptr [r10 + 0x18]
0000000140654e82  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000140654e87  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140654e8c  4533f6               xor      r14d, r14d
0000000140654e8f  4885c0               test     rax, rax
0000000140654e92  488db050010000       lea      rsi, [rax + 0x150]
0000000140654e99  490f44f6             cmove    rsi, r14
0000000140654e9d  4885f6               test     rsi, rsi
0000000140654ea0  7526                 jne      0x140654ec8
0000000140654ea2  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000140654eaa  4885c0               test     rax, rax
0000000140654ead  0f84c4010000         je       0x140655077
0000000140654eb3  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140654eb8  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140654ebd  c6405401             mov      byte ptr [rax + 0x54], 1
0000000140654ec1  4883c428             add      rsp, 0x28
0000000140654ec5  5f                   pop      rdi
0000000140654ec6  5d                   pop      rbp
0000000140654ec7  c3                   ret      
0000000140654ec8  48634610             movsxd   rax, dword ptr [rsi + 0x10]
0000000140654ecc  418bd6               mov      edx, r14d
0000000140654ecf  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000140654ed4  85c0                 test     eax, eax
0000000140654ed6  7e32                 jle      0x140654f0a
0000000140654ed8  4c8b4608             mov      r8, qword ptr [rsi + 8]
0000000140654edc  4c8bc8               mov      r9, rax
0000000140654edf  498bce               mov      rcx, r14
0000000140654ee2  498b04c8             mov      rax, qword ptr [r8 + rcx*8]
0000000140654ee6  39a810010000         cmp      dword ptr [rax + 0x110], ebp
0000000140654eec  740c                 je       0x140654efa
0000000140654eee  ffc2                 inc      edx
0000000140654ef0  48ffc1               inc      rcx
0000000140654ef3  493bc9               cmp      rcx, r9
0000000140654ef6  7cea                 jl       0x140654ee2
0000000140654ef8  eb10                 jmp      0x140654f0a
0000000140654efa  4863da               movsxd   rbx, edx
0000000140654efd  498b1cd8             mov      rbx, qword ptr [r8 + rbx*8]
0000000140654f01  4885db               test     rbx, rbx
0000000140654f04  0f85b9000000         jne      0x140654fc3
0000000140654f0a  33d2                 xor      edx, edx
0000000140654f0c  b920010000           mov      ecx, 0x120
0000000140654f11  e81ab05501           call     0x141baff30
0000000140654f16  488bd8               mov      rbx, rax
0000000140654f19  4885c0               test     rax, rax
0000000140654f1c  742e                 je       0x140654f4c
0000000140654f1e  4883c010             add      rax, 0x10
0000000140654f22  44897308             mov      dword ptr [rbx + 8], r14d
0000000140654f26  488d8be0000000       lea      rcx, [rbx + 0xe0]
0000000140654f2d  488903               mov      qword ptr [rbx], rax
0000000140654f30  c7430c10000080       mov      dword ptr [rbx + 0xc], 0x80000010
0000000140654f37  4c89b3d0000000       mov      qword ptr [rbx + 0xd0], r14
0000000140654f3e  4489b3d8000000       mov      dword ptr [rbx + 0xd8], r14d
0000000140654f45  e8165d6500           call     0x140caac60
0000000140654f4a  eb03                 jmp      0x140654f4f
0000000140654f4c  498bde               mov      rbx, r14
0000000140654f4f  8b4614               mov      eax, dword ptr [rsi + 0x14]
0000000140654f52  8b5610               mov      edx, dword ptr [rsi + 0x10]
0000000140654f55  03c0                 add      eax, eax
0000000140654f57  d1f8                 sar      eax, 1
0000000140654f59  ffc2                 inc      edx
0000000140654f5b  3bd0                 cmp      edx, eax
0000000140654f5d  7e55                 jle      0x140654fb4
0000000140654f5f  488d4e08             lea      rcx, [rsi + 8]
0000000140654f63  e8a8010000           call     0x140655110
0000000140654f68  84c0                 test     al, al
0000000140654f6a  7548                 jne      0x140654fb4
0000000140654f6c  4885db               test     rbx, rbx
0000000140654f6f  7452                 je       0x140654fc3
0000000140654f71  488d8be0000000       lea      rcx, [rbx + 0xe0]
0000000140654f78  e8b3636101           call     0x141c6b330
0000000140654f7d  488b13               mov      rdx, qword ptr [rbx]
0000000140654f80  4885d2               test     rdx, rdx
0000000140654f83  741c                 je       0x140654fa1
0000000140654f85  4439730c             cmp      dword ptr [rbx + 0xc], r14d
0000000140654f89  7c16                 jl       0x140654fa1
0000000140654f8b  488d0d86cd3a03       lea      rcx, [rip + 0x33acd86]
0000000140654f92  e8f931f2ff           call     0x140578190
0000000140654f97  81630c00000080       and      dword ptr [rbx + 0xc], 0x80000000
0000000140654f9e  4c8933               mov      qword ptr [rbx], r14
0000000140654fa1  ba20010000           mov      edx, 0x120
0000000140654fa6  44897308             mov      dword ptr [rbx + 8], r14d
0000000140654faa  488bcb               mov      rcx, rbx
0000000140654fad  e8deaf5501           call     0x141baff90
0000000140654fb2  eb0f                 jmp      0x140654fc3
0000000140654fb4  48634e10             movsxd   rcx, dword ptr [rsi + 0x10]
0000000140654fb8  488b4608             mov      rax, qword ptr [rsi + 8]
0000000140654fbc  48891cc8             mov      qword ptr [rax + rcx*8], rbx
0000000140654fc0  ff4610               inc      dword ptr [rsi + 0x10]
0000000140654fc3  44397308             cmp      dword ptr [rbx + 8], r14d
0000000140654fc7  7547                 jne      0x140655010
0000000140654fc9  488d8be0000000       lea      rcx, [rbx + 0xe0]
0000000140654fd0  488bd7               mov      rdx, rdi
0000000140654fd3  e8c85c6500           call     0x140caaca0
0000000140654fd8  8b442460             mov      eax, dword ptr [rsp + 0x60]
0000000140654fdc  898308010000         mov      dword ptr [rbx + 0x108], eax
0000000140654fe2  8983d8000000         mov      dword ptr [rbx + 0xd8], eax
0000000140654fe8  8b442478             mov      eax, dword ptr [rsp + 0x78]
0000000140654fec  89830c010000         mov      dword ptr [rbx + 0x10c], eax
0000000140654ff2  0fb6442470           movzx    eax, byte ptr [rsp + 0x70]
0000000140654ff7  888318010000         mov      byte ptr [rbx + 0x118], al
0000000140654ffd  8b842480000000       mov      eax, dword ptr [rsp + 0x80]
0000000140655004  898314010000         mov      dword ptr [rbx + 0x114], eax
000000014065500a  89ab10010000         mov      dword ptr [rbx + 0x110], ebp
0000000140655010  488bcb               mov      rcx, rbx
0000000140655013  e858e3ffff           call     0x140653370
0000000140655018  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
000000014065501d  488bd8               mov      rbx, rax
0000000140655020  8b11                 mov      edx, dword ptr [rcx]
0000000140655022  8910                 mov      dword ptr [rax], edx
0000000140655024  ba0c000000           mov      edx, 0xc
0000000140655029  8b4f1c               mov      ecx, dword ptr [rdi + 0x1c]
000000014065502c  894804               mov      dword ptr [rax + 4], ecx
000000014065502f  488bcf               mov      rcx, rdi
0000000140655032  e8b9e2fcff           call     0x1406232f0
0000000140655037  8b5304               mov      edx, dword ptr [rbx + 4]
000000014065503a  03d0                 add      edx, eax
000000014065503c  894308               mov      dword ptr [rbx + 8], eax
000000014065503f  8b4718               mov      eax, dword ptr [rdi + 0x18]
0000000140655042  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140655047  83c03f               add      eax, 0x3f
000000014065504a  89571c               mov      dword ptr [rdi + 0x1c], edx
000000014065504d  c1e806               shr      eax, 6
0000000140655050  c1ea06               shr      edx, 6
0000000140655053  3bd0                 cmp      edx, eax
0000000140655055  731c                 jae      0x140655073
0000000140655057  488b07               mov      rax, qword ptr [rdi]
000000014065505a  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014065505f  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140655064  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140655068  48894f08             mov      qword ptr [rdi + 8], rcx
000000014065506c  4883c428             add      rsp, 0x28
0000000140655070  5f                   pop      rdi
0000000140655071  5d                   pop      rbp
0000000140655072  c3                   ret      
0000000140655073  4c897708             mov      qword ptr [rdi + 8], r14
0000000140655077  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014065507c  4c8b742420           mov      r14, qword ptr [rsp + 0x20]
0000000140655081  4883c428             add      rsp, 0x28
0000000140655085  5f                   pop      rdi
0000000140655086  5d                   pop      rbp
0000000140655087  c3                   ret      
