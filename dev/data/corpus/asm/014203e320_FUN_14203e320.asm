; 0x14203e320..0x14203e618 linear .pdata disassembly
000000014203e320  488bc4               mov      rax, rsp
000000014203e323  48894808             mov      qword ptr [rax + 8], rcx
000000014203e327  4155                 push     r13
000000014203e329  4883ec70             sub      rsp, 0x70
000000014203e32d  83795000             cmp      dword ptr [rcx + 0x50], 0
000000014203e331  4c8be9               mov      r13, rcx
000000014203e334  0f84d7020000         je       0x14203e611
000000014203e33a  488958f0             mov      qword ptr [rax - 0x10], rbx
000000014203e33e  33db                 xor      ebx, ebx
000000014203e340  488968e8             mov      qword ptr [rax - 0x18], rbp
000000014203e344  488970e0             mov      qword ptr [rax - 0x20], rsi
000000014203e348  488978d8             mov      qword ptr [rax - 0x28], rdi
000000014203e34c  4c8960d0             mov      qword ptr [rax - 0x30], r12
000000014203e350  4c8d6140             lea      r12, [rcx + 0x40]
000000014203e354  4c8970c8             mov      qword ptr [rax - 0x38], r14
000000014203e358  4c8d7158             lea      r14, [rcx + 0x58]
000000014203e35c  4c8978c0             mov      qword ptr [rax - 0x40], r15
000000014203e360  4c8d7948             lea      r15, [rcx + 0x48]
000000014203e364  b900040000           mov      ecx, 0x400
000000014203e369  0f1f8000000000       nop      dword ptr [rax]
000000014203e370  33c0                 xor      eax, eax
000000014203e372  f0410fb10c24         lock cmpxchg dword ptr [r12], ecx
000000014203e378  740a                 je       0x14203e384
000000014203e37a  8bd1                 mov      edx, ecx
000000014203e37c  498bcc               mov      rcx, r12
000000014203e37f  e84ce0c1ff           call     0x141c5c3d0
000000014203e384  4d3bfe               cmp      r15, r14
000000014203e387  7463                 je       0x14203e3ec
000000014203e389  41837f0c00           cmp      dword ptr [r15 + 0xc], 0
000000014203e38e  7c51                 jl       0x14203e3e1
000000014203e390  41837e0c00           cmp      dword ptr [r14 + 0xc], 0
000000014203e395  7c4a                 jl       0x14203e3e1
000000014203e397  498b06               mov      rax, qword ptr [r14]
000000014203e39a  498b0f               mov      rcx, qword ptr [r15]
000000014203e39d  498907               mov      qword ptr [r15], rax
000000014203e3a0  418b4608             mov      eax, dword ptr [r14 + 8]
000000014203e3a4  49890e               mov      qword ptr [r14], rcx
000000014203e3a7  418b4f08             mov      ecx, dword ptr [r15 + 8]
000000014203e3ab  41894708             mov      dword ptr [r15 + 8], eax
000000014203e3af  41894e08             mov      dword ptr [r14 + 8], ecx
000000014203e3b3  418b4e0c             mov      ecx, dword ptr [r14 + 0xc]
000000014203e3b7  8d1409               lea      edx, [rcx + rcx]
000000014203e3ba  41334f0c             xor      ecx, dword ptr [r15 + 0xc]
000000014203e3be  81e100000080         and      ecx, 0x80000000
000000014203e3c4  d1fa                 sar      edx, 1
000000014203e3c6  41334f0c             xor      ecx, dword ptr [r15 + 0xc]
000000014203e3ca  8bc2                 mov      eax, edx
000000014203e3cc  41894e0c             mov      dword ptr [r14 + 0xc], ecx
000000014203e3d0  4133470c             xor      eax, dword ptr [r15 + 0xc]
000000014203e3d4  2500000080           and      eax, 0x80000000
000000014203e3d9  33c2                 xor      eax, edx
000000014203e3db  4189470c             mov      dword ptr [r15 + 0xc], eax
000000014203e3df  eb0b                 jmp      0x14203e3ec
000000014203e3e1  498bd7               mov      rdx, r15
000000014203e3e4  498bce               mov      rcx, r14
000000014203e3e7  e8c402befe           call     0x140c1e6b0
000000014203e3ec  8bc3                 mov      eax, ebx
000000014203e3ee  41895d50             mov      dword ptr [r13 + 0x50], ebx
000000014203e3f2  41870424             xchg     dword ptr [r12], eax
000000014203e3f6  49636d60             movsxd   rbp, dword ptr [r13 + 0x60]
000000014203e3fa  4885ed               test     rbp, rbp
000000014203e3fd  0f8ed6010000         jle      0x14203e5d9
000000014203e403  49bfee0bfad39bd6b73c movabs   r15, 0x3cb7d69bd3fa0bee
000000014203e40d  49bc1dbe86fb3331be74 movabs   r12, 0x74be3133fb86be1d
000000014203e417  49bd3333333333333333 movabs   r13, 0x3333333333333333
000000014203e421  498b0e               mov      rcx, qword ptr [r14]
000000014203e424  8b0c99               mov      ecx, dword ptr [rcx + rbx*4]
000000014203e427  e89440c1ff           call     0x141c524c0
000000014203e42c  488bf0               mov      rsi, rax
000000014203e42f  4885c0               test     rax, rax
000000014203e432  0f8485010000         je       0x14203e5bd
000000014203e438  4c8d8c2488000000     lea      r9, [rsp + 0x88]
000000014203e440  4c8d842490000000     lea      r8, [rsp + 0x90]
000000014203e448  488d542428           lea      rdx, [rsp + 0x28]
000000014203e44d  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203e452  e8293bfcff           call     0x142001f80
000000014203e457  448b842488000000     mov      r8d, dword ptr [rsp + 0x88]
000000014203e45f  8b8c2490000000       mov      ecx, dword ptr [rsp + 0x90]
000000014203e466  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
000000014203e46e  488bfa               mov      rdi, rdx
000000014203e471  4823542428           and      rdx, qword ptr [rsp + 0x28]
000000014203e476  48237c2420           and      rdi, qword ptr [rsp + 0x20]
000000014203e47b  488bc2               mov      rax, rdx
000000014203e47e  48d1e8               shr      rax, 1
000000014203e481  48d3ef               shr      rdi, cl
000000014203e484  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014203e48e  4823c1               and      rax, rcx
000000014203e491  482bd0               sub      rdx, rax
000000014203e494  488bc2               mov      rax, rdx
000000014203e497  4923d5               and      rdx, r13
000000014203e49a  48c1e802             shr      rax, 2
000000014203e49e  4923c5               and      rax, r13
000000014203e4a1  4803c2               add      rax, rdx
000000014203e4a4  488bc8               mov      rcx, rax
000000014203e4a7  48c1e904             shr      rcx, 4
000000014203e4ab  4803c8               add      rcx, rax
000000014203e4ae  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014203e4b8  4823c8               and      rcx, rax
000000014203e4bb  48b80101010101010101 movabs   rax, 0x101010101010101
000000014203e4c5  480fafc8             imul     rcx, rax
000000014203e4c9  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
000000014203e4d2  48c1e938             shr      rcx, 0x38
000000014203e4d6  4803c8               add      rcx, rax
000000014203e4d9  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
000000014203e4e0  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014203e4e4  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014203e4ee  48c1ca38             ror      rdx, 0x38
000000014203e4f2  488d8c2498000000     lea      rcx, [rsp + 0x98]
000000014203e4fa  4803d0               add      rdx, rax
000000014203e4fd  488b0594b0b301       mov      rax, qword ptr [rip + 0x1b3b094]
000000014203e504  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014203e50b  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014203e515  4833d0               xor      rdx, rax
000000014203e518  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014203e522  482bd0               sub      rdx, rax
000000014203e525  0fb605c79b8001       movzx    eax, byte ptr [rip + 0x1809bc7]
000000014203e52c  4833d0               xor      rdx, rax
000000014203e52f  4889942498000000     mov      qword ptr [rsp + 0x98], rdx
000000014203e537  e8044f50fe           call     0x140543440
000000014203e53c  0f1f4000             nop      dword ptr [rax]
000000014203e540  f9                   stc      
000000014203e541  c0e200               shl      dl, 0
000000014203e544  7629                 jbe      0x14203e56f
000000014203e546  90                   nop      
000000014203e547  90                   nop      
000000014203e548  0f8bcfdf0000         jnp      0x14204c51d
000000014203e54e  53                   push     rbx
000000014203e54f  80c7a0               add      bh, 0xa0
000000014203e552  57                   push     rdi
000000014203e553  81c7b9909640         add      edi, 0x409690b9
000000014203e559  81c3b2d06d60         add      ebx, 0x606dd0b2
000000014203e55f  81ed4bd2bc83         sub      ebp, 0x83bcd24b
000000014203e565  83c6df               add      esi, -0x21
000000014203e568  81ef1f748e6a         sub      edi, 0x6a8e741f
000000014203e56e  e8760a0100           call     0x14204efe9
000000014203e573  81ea0eab5dd8         sub      edx, 0xd85dab0e
000000014203e579  318e488b8424         xor      dword ptr [rsi + 0x24848b48], ecx
000000014203e57f  98                   cwde     
000000014203e580  0000                 add      byte ptr [rax], al
000000014203e582  00f7                 add      bh, dh
000000014203e584  df488b               fisttp   word ptr [rax - 0x75]
000000014203e587  c848c1e8             enter    -0x3eb8, -0x18
000000014203e58b  1548c1e12b           adc      eax, 0x2be1c148
000000014203e590  480bc8               or       rcx, rax
000000014203e593  4863c7               movsxd   rax, edi
000000014203e596  4823c8               and      rcx, rax
000000014203e599  f6814802000001       test     byte ptr [rcx + 0x248], 1
000000014203e5a0  751b                 jne      0x14203e5bd
000000014203e5a2  488b8960020000       mov      rcx, qword ptr [rcx + 0x260]
000000014203e5a9  492bcf               sub      rcx, r15
000000014203e5ac  4933cc               xor      rcx, r12
000000014203e5af  48c1c905             ror      rcx, 5
000000014203e5b3  4885c9               test     rcx, rcx
000000014203e5b6  7405                 je       0x14203e5bd
000000014203e5b8  e8a3500000           call     0x142043660
000000014203e5bd  48ffc3               inc      rbx
000000014203e5c0  483bdd               cmp      rbx, rbp
000000014203e5c3  0f8c58feffff         jl       0x14203e421
000000014203e5c9  4c8bac2480000000     mov      r13, qword ptr [rsp + 0x80]
000000014203e5d1  4d8d7d48             lea      r15, [r13 + 0x48]
000000014203e5d5  4d8d6540             lea      r12, [r13 + 0x40]
000000014203e5d9  33db                 xor      ebx, ebx
000000014203e5db  b900040000           mov      ecx, 0x400
000000014203e5e0  41895d60             mov      dword ptr [r13 + 0x60], ebx
000000014203e5e4  41395d50             cmp      dword ptr [r13 + 0x50], ebx
000000014203e5e8  0f8582fdffff         jne      0x14203e370
000000014203e5ee  4c8b7c2438           mov      r15, qword ptr [rsp + 0x38]
000000014203e5f3  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
000000014203e5f8  4c8b642448           mov      r12, qword ptr [rsp + 0x48]
000000014203e5fd  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
000000014203e602  488b742458           mov      rsi, qword ptr [rsp + 0x58]
000000014203e607  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
000000014203e60c  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
000000014203e611  4883c470             add      rsp, 0x70
000000014203e615  415d                 pop      r13
000000014203e617  c3                   ret      
