; 0x140ca92b0..0x140ca95a2 linear .pdata disassembly
0000000140ca92b0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140ca92b5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140ca92ba  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140ca92bf  57                   push     rdi
0000000140ca92c0  4154                 push     r12
0000000140ca92c2  4155                 push     r13
0000000140ca92c4  4156                 push     r14
0000000140ca92c6  4157                 push     r15
0000000140ca92c8  4883ec20             sub      rsp, 0x20
0000000140ca92cc  488bea               mov      rbp, rdx
0000000140ca92cf  4d8bf8               mov      r15, r8
0000000140ca92d2  488b91181b0000       mov      rdx, qword ptr [rcx + 0x1b18]
0000000140ca92d9  4c8be5               mov      r12, rbp
0000000140ca92dc  49c1e412             shl      r12, 0x12
0000000140ca92e0  4c8bed               mov      r13, rbp
0000000140ca92e3  4c8bf1               mov      r14, rcx
0000000140ca92e6  49f7d5               not      r13
0000000140ca92e9  4885d2               test     rdx, rdx
0000000140ca92ec  0f8460010000         je       0x140ca9452
0000000140ca92f2  4b8d042c             lea      rax, [r12 + r13]
0000000140ca92f6  488bc8               mov      rcx, rax
0000000140ca92f9  48c1e91f             shr      rcx, 0x1f
0000000140ca92fd  4833c8               xor      rcx, rax
0000000140ca9300  486bc115             imul     rax, rcx, 0x15
0000000140ca9304  488bc8               mov      rcx, rax
0000000140ca9307  48c1e90b             shr      rcx, 0xb
0000000140ca930b  4833c8               xor      rcx, rax
0000000140ca930e  486bc141             imul     rax, rcx, 0x41
0000000140ca9312  488bc8               mov      rcx, rax
0000000140ca9315  48c1e916             shr      rcx, 0x16
0000000140ca9319  4833c8               xor      rcx, rax
0000000140ca931c  418b86301b0000       mov      eax, dword ptr [r14 + 0x1b30]
0000000140ca9323  48ffc8               dec      rax
0000000140ca9326  4823c8               and      rcx, rax
0000000140ca9329  0fbaf11f             btr      ecx, 0x1f
0000000140ca932d  8b048a               mov      eax, dword ptr [rdx + rcx*4]
0000000140ca9330  85c0                 test     eax, eax
0000000140ca9332  0f881a010000         js       0x140ca9452
0000000140ca9338  498b96201b0000       mov      rdx, qword ptr [r14 + 0x1b20]
0000000140ca933f  90                   nop      
0000000140ca9340  8bc8                 mov      ecx, eax
0000000140ca9342  48c1e104             shl      rcx, 4
0000000140ca9346  48396c1108           cmp      qword ptr [rcx + rdx + 8], rbp
0000000140ca934b  488d0411             lea      rax, [rcx + rdx]
0000000140ca934f  740c                 je       0x140ca935d
0000000140ca9351  8b4004               mov      eax, dword ptr [rax + 4]
0000000140ca9354  85c0                 test     eax, eax
0000000140ca9356  79e8                 jns      0x140ca9340
0000000140ca9358  e9f5000000           jmp      0x140ca9452
0000000140ca935d  498bb6281b0000       mov      rsi, qword ptr [r14 + 0x1b28]
0000000140ca9364  4803f1               add      rsi, rcx
0000000140ca9367  0f84e5000000         je       0x140ca9452
0000000140ca936d  448b4608             mov      r8d, dword ptr [rsi + 8]
0000000140ca9371  33d2                 xor      edx, edx
0000000140ca9373  4585c0               test     r8d, r8d
0000000140ca9376  0f8ecc000000         jle      0x140ca9448
0000000140ca937c  4c8b16               mov      r10, qword ptr [rsi]
0000000140ca937f  458b4f18             mov      r9d, dword ptr [r15 + 0x18]
0000000140ca9383  498d4a08             lea      rcx, [r10 + 8]
0000000140ca9387  44394910             cmp      dword ptr [rcx + 0x10], r9d
0000000140ca938b  751e                 jne      0x140ca93ab
0000000140ca938d  498b4708             mov      rax, qword ptr [r15 + 8]
0000000140ca9391  483901               cmp      qword ptr [rcx], rax
0000000140ca9394  7515                 jne      0x140ca93ab
0000000140ca9396  410fb74710           movzx    eax, word ptr [r15 + 0x10]
0000000140ca939b  66394108             cmp      word ptr [rcx + 8], ax
0000000140ca939f  750a                 jne      0x140ca93ab
0000000140ca93a1  498b4720             mov      rax, qword ptr [r15 + 0x20]
0000000140ca93a5  48394118             cmp      qword ptr [rcx + 0x18], rax
0000000140ca93a9  7410                 je       0x140ca93bb
0000000140ca93ab  ffc2                 inc      edx
0000000140ca93ad  4883c128             add      rcx, 0x28
0000000140ca93b1  413bd0               cmp      edx, r8d
0000000140ca93b4  7cd1                 jl       0x140ca9387
0000000140ca93b6  e98d000000           jmp      0x140ca9448
0000000140ca93bb  85d2                 test     edx, edx
0000000140ca93bd  0f8885000000         js       0x140ca9448
0000000140ca93c3  442bc2               sub      r8d, edx
0000000140ca93c6  4863c2               movsxd   rax, edx
0000000140ca93c9  41ffc8               dec      r8d
0000000140ca93cc  4d63c8               movsxd   r9, r8d
0000000140ca93cf  488d0c80             lea      rcx, [rax + rax*4]
0000000140ca93d3  4d8d04ca             lea      r8, [r10 + rcx*8]
0000000140ca93d7  4d8d5028             lea      r10, [r8 + 0x28]
0000000140ca93db  4d3bc2               cmp      r8, r10
0000000140ca93de  743a                 je       0x140ca941a
0000000140ca93e0  4d85c9               test     r9, r9
0000000140ca93e3  7435                 je       0x140ca941a
0000000140ca93e5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140ca93f0  498bd2               mov      rdx, r10
0000000140ca93f3  498bc8               mov      rcx, r8
0000000140ca93f6  4983c228             add      r10, 0x28
0000000140ca93fa  4983c028             add      r8, 0x28
0000000140ca93fe  0f104208             movups   xmm0, xmmword ptr [rdx + 8]
0000000140ca9402  0f114108             movups   xmmword ptr [rcx + 8], xmm0
0000000140ca9406  8b4218               mov      eax, dword ptr [rdx + 0x18]
0000000140ca9409  894118               mov      dword ptr [rcx + 0x18], eax
0000000140ca940c  488b4220             mov      rax, qword ptr [rdx + 0x20]
0000000140ca9410  48894120             mov      qword ptr [rcx + 0x20], rax
0000000140ca9414  4983e901             sub      r9, 1
0000000140ca9418  75d6                 jne      0x140ca93f0
0000000140ca941a  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140ca941e  488d0c80             lea      rcx, [rax + rax*4]
0000000140ca9422  488b06               mov      rax, qword ptr [rsi]
0000000140ca9425  488d3cc8             lea      rdi, [rax + rcx*8]
0000000140ca9429  488d5fd8             lea      rbx, [rdi - 0x28]
0000000140ca942d  483bdf               cmp      rbx, rdi
0000000140ca9430  7413                 je       0x140ca9445
0000000140ca9432  488b03               mov      rax, qword ptr [rbx]
0000000140ca9435  33d2                 xor      edx, edx
0000000140ca9437  488bcb               mov      rcx, rbx
0000000140ca943a  ff10                 call     qword ptr [rax]
0000000140ca943c  4883c328             add      rbx, 0x28
0000000140ca9440  483bdf               cmp      rbx, rdi
0000000140ca9443  75ed                 jne      0x140ca9432
0000000140ca9445  ff4e08               dec      dword ptr [rsi + 8]
0000000140ca9448  837e0800             cmp      dword ptr [rsi + 8], 0
0000000140ca944c  0f8529010000         jne      0x140ca957b
0000000140ca9452  498b96181b0000       mov      rdx, qword ptr [r14 + 0x1b18]
0000000140ca9459  4885d2               test     rdx, rdx
0000000140ca945c  0f8419010000         je       0x140ca957b
0000000140ca9462  4b8d042c             lea      rax, [r12 + r13]
0000000140ca9466  41b8ffffffff         mov      r8d, 0xffffffff
0000000140ca946c  488bc8               mov      rcx, rax
0000000140ca946f  48c1e91f             shr      rcx, 0x1f
0000000140ca9473  4833c8               xor      rcx, rax
0000000140ca9476  486bc115             imul     rax, rcx, 0x15
0000000140ca947a  488bc8               mov      rcx, rax
0000000140ca947d  48c1e90b             shr      rcx, 0xb
0000000140ca9481  4833c8               xor      rcx, rax
0000000140ca9484  486bc141             imul     rax, rcx, 0x41
0000000140ca9488  488bc8               mov      rcx, rax
0000000140ca948b  48c1e916             shr      rcx, 0x16
0000000140ca948f  4833c8               xor      rcx, rax
0000000140ca9492  418b86301b0000       mov      eax, dword ptr [r14 + 0x1b30]
0000000140ca9499  ffc8                 dec      eax
0000000140ca949b  4823c8               and      rcx, rax
0000000140ca949e  0fbaf11f             btr      ecx, 0x1f
0000000140ca94a2  8b3c8a               mov      edi, dword ptr [rdx + rcx*4]
0000000140ca94a5  488d048a             lea      rax, [rdx + rcx*4]
0000000140ca94a9  85ff                 test     edi, edi
0000000140ca94ab  0f88ca000000         js       0x140ca957b
0000000140ca94b1  4d8b8e201b0000       mov      r9, qword ptr [r14 + 0x1b20]
0000000140ca94b8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000140ca94c0  8bcf                 mov      ecx, edi
0000000140ca94c2  48c1e104             shl      rcx, 4
0000000140ca94c6  4a8d1409             lea      rdx, [rcx + r9]
0000000140ca94ca  4a396c0908           cmp      qword ptr [rcx + r9 + 8], rbp
0000000140ca94cf  740f                 je       0x140ca94e0
0000000140ca94d1  448bc7               mov      r8d, edi
0000000140ca94d4  8b7a04               mov      edi, dword ptr [rdx + 4]
0000000140ca94d7  85ff                 test     edi, edi
0000000140ca94d9  79e5                 jns      0x140ca94c0
0000000140ca94db  e99b000000           jmp      0x140ca957b
0000000140ca94e0  448b5204             mov      r10d, dword ptr [rdx + 4]
0000000140ca94e4  4585c0               test     r8d, r8d
0000000140ca94e7  7905                 jns      0x140ca94ee
0000000140ca94e9  448910               mov      dword ptr [rax], r10d
0000000140ca94ec  eb0b                 jmp      0x140ca94f9
0000000140ca94ee  4963c0               movsxd   rax, r8d
0000000140ca94f1  4803c0               add      rax, rax
0000000140ca94f4  458954c104           mov      dword ptr [r9 + rax*8 + 4], r10d
0000000140ca94f9  42c70409ffffffff     mov      dword ptr [rcx + r9], 0xffffffff
0000000140ca9501  418b86381b0000       mov      eax, dword ptr [r14 + 0x1b38]
0000000140ca9508  894204               mov      dword ptr [rdx + 4], eax
0000000140ca950b  498bb6281b0000       mov      rsi, qword ptr [r14 + 0x1b28]
0000000140ca9512  4803f1               add      rsi, rcx
0000000140ca9515  488b1e               mov      rbx, qword ptr [rsi]
0000000140ca9518  4885db               test     rbx, rbx
0000000140ca951b  7449                 je       0x140ca9566
0000000140ca951d  48634608             movsxd   rax, dword ptr [rsi + 8]
0000000140ca9521  488d0c80             lea      rcx, [rax + rax*4]
0000000140ca9525  488d2ccb             lea      rbp, [rbx + rcx*8]
0000000140ca9529  483bdd               cmp      rbx, rbp
0000000140ca952c  7415                 je       0x140ca9543
0000000140ca952e  6690                 nop      
0000000140ca9530  488b03               mov      rax, qword ptr [rbx]
0000000140ca9533  33d2                 xor      edx, edx
0000000140ca9535  488bcb               mov      rcx, rbx
0000000140ca9538  ff10                 call     qword ptr [rax]
0000000140ca953a  4883c328             add      rbx, 0x28
0000000140ca953e  483bdd               cmp      rbx, rbp
0000000140ca9541  75ed                 jne      0x140ca9530
0000000140ca9543  837e0c00             cmp      dword ptr [rsi + 0xc], 0
0000000140ca9547  7c1d                 jl       0x140ca9566
0000000140ca9549  488b16               mov      rdx, qword ptr [rsi]
0000000140ca954c  488d0dc587d502       lea      rcx, [rip + 0x2d587c5]
0000000140ca9553  e838ec8cff           call     0x140578190
0000000140ca9558  81660c00000080       and      dword ptr [rsi + 0xc], 0x80000000
0000000140ca955f  48c70600000000       mov      qword ptr [rsi], 0
0000000140ca9566  c7460800000000       mov      dword ptr [rsi + 8], 0
0000000140ca956d  41ff863c1b0000       inc      dword ptr [r14 + 0x1b3c]
0000000140ca9574  4189be381b0000       mov      dword ptr [r14 + 0x1b38], edi
0000000140ca957b  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140ca9580  488d05c9412d02       lea      rax, [rip + 0x22d41c9]
0000000140ca9587  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140ca958c  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140ca9591  498907               mov      qword ptr [r15], rax
0000000140ca9594  4883c420             add      rsp, 0x20
0000000140ca9598  415f                 pop      r15
0000000140ca959a  415e                 pop      r14
0000000140ca959c  415d                 pop      r13
0000000140ca959e  415c                 pop      r12
0000000140ca95a0  5f                   pop      rdi
0000000140ca95a1  c3                   ret      
