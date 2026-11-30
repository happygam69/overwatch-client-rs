; 0x140ca8aa0..0x140ca8c39 linear .pdata disassembly
0000000140ca8aa0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140ca8aa5  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140ca8aaa  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000140ca8aaf  57                   push     rdi
0000000140ca8ab0  4883ec20             sub      rsp, 0x20
0000000140ca8ab4  4c8b99181b0000       mov      r11, qword ptr [rcx + 0x1b18]
0000000140ca8abb  498bd8               mov      rbx, r8
0000000140ca8abe  4c8bc2               mov      r8, rdx
0000000140ca8ac1  4c8bd1               mov      r10, rcx
0000000140ca8ac4  4d85db               test     r11, r11
0000000140ca8ac7  747d                 je       0x140ca8b46
0000000140ca8ac9  48c1e212             shl      rdx, 0x12
0000000140ca8acd  498bc0               mov      rax, r8
0000000140ca8ad0  48f7d0               not      rax
0000000140ca8ad3  4803d0               add      rdx, rax
0000000140ca8ad6  488bc2               mov      rax, rdx
0000000140ca8ad9  48c1e81f             shr      rax, 0x1f
0000000140ca8add  4833c2               xor      rax, rdx
0000000140ca8ae0  486bc815             imul     rcx, rax, 0x15
0000000140ca8ae4  488bc1               mov      rax, rcx
0000000140ca8ae7  48c1e80b             shr      rax, 0xb
0000000140ca8aeb  4833c1               xor      rax, rcx
0000000140ca8aee  486bc841             imul     rcx, rax, 0x41
0000000140ca8af2  418b82301b0000       mov      eax, dword ptr [r10 + 0x1b30]
0000000140ca8af9  48ffc8               dec      rax
0000000140ca8afc  488bd1               mov      rdx, rcx
0000000140ca8aff  48c1ea16             shr      rdx, 0x16
0000000140ca8b03  4833d1               xor      rdx, rcx
0000000140ca8b06  4823d0               and      rdx, rax
0000000140ca8b09  0fbaf21f             btr      edx, 0x1f
0000000140ca8b0d  418b0493             mov      eax, dword ptr [r11 + rdx*4]
0000000140ca8b11  85c0                 test     eax, eax
0000000140ca8b13  7831                 js       0x140ca8b46
0000000140ca8b15  498b92201b0000       mov      rdx, qword ptr [r10 + 0x1b20]
0000000140ca8b1c  0f1f4000             nop      dword ptr [rax]
0000000140ca8b20  8bc8                 mov      ecx, eax
0000000140ca8b22  48c1e104             shl      rcx, 4
0000000140ca8b26  4c39440a08           cmp      qword ptr [rdx + rcx + 8], r8
0000000140ca8b2b  488d040a             lea      rax, [rdx + rcx]
0000000140ca8b2f  7409                 je       0x140ca8b3a
0000000140ca8b31  8b4004               mov      eax, dword ptr [rax + 4]
0000000140ca8b34  85c0                 test     eax, eax
0000000140ca8b36  79e8                 jns      0x140ca8b20
0000000140ca8b38  eb0c                 jmp      0x140ca8b46
0000000140ca8b3a  498bba281b0000       mov      rdi, qword ptr [r10 + 0x1b28]
0000000140ca8b41  4803f9               add      rdi, rcx
0000000140ca8b44  7519                 jne      0x140ca8b5f
0000000140ca8b46  4c8d442430           lea      r8, [rsp + 0x30]
0000000140ca8b4b  488d542438           lea      rdx, [rsp + 0x38]
0000000140ca8b50  498d8a181b0000       lea      rcx, [r10 + 0x1b18]
0000000140ca8b57  e844c5ffff           call     0x140ca50a0
0000000140ca8b5c  488bf8               mov      rdi, rax
0000000140ca8b5f  4885ff               test     rdi, rdi
0000000140ca8b62  0f84b7000000         je       0x140ca8c1f
0000000140ca8b68  448b4708             mov      r8d, dword ptr [rdi + 8]
0000000140ca8b6c  33d2                 xor      edx, edx
0000000140ca8b6e  4585c0               test     r8d, r8d
0000000140ca8b71  7e42                 jle      0x140ca8bb5
0000000140ca8b73  488b0f               mov      rcx, qword ptr [rdi]
0000000140ca8b76  448b4b18             mov      r9d, dword ptr [rbx + 0x18]
0000000140ca8b7a  4883c108             add      rcx, 8
0000000140ca8b7e  6690                 nop      
0000000140ca8b80  44394910             cmp      dword ptr [rcx + 0x10], r9d
0000000140ca8b84  751d                 jne      0x140ca8ba3
0000000140ca8b86  488b4308             mov      rax, qword ptr [rbx + 8]
0000000140ca8b8a  483901               cmp      qword ptr [rcx], rax
0000000140ca8b8d  7514                 jne      0x140ca8ba3
0000000140ca8b8f  0fb74310             movzx    eax, word ptr [rbx + 0x10]
0000000140ca8b93  66394108             cmp      word ptr [rcx + 8], ax
0000000140ca8b97  750a                 jne      0x140ca8ba3
0000000140ca8b99  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000140ca8b9d  48394118             cmp      qword ptr [rcx + 0x18], rax
0000000140ca8ba1  740d                 je       0x140ca8bb0
0000000140ca8ba3  ffc2                 inc      edx
0000000140ca8ba5  4883c128             add      rcx, 0x28
0000000140ca8ba9  413bd0               cmp      edx, r8d
0000000140ca8bac  7cd2                 jl       0x140ca8b80
0000000140ca8bae  eb05                 jmp      0x140ca8bb5
0000000140ca8bb0  83faff               cmp      edx, -1
0000000140ca8bb3  756a                 jne      0x140ca8c1f
0000000140ca8bb5  8b470c               mov      eax, dword ptr [rdi + 0xc]
0000000140ca8bb8  418d5001             lea      edx, [r8 + 1]
0000000140ca8bbc  03c0                 add      eax, eax
0000000140ca8bbe  d1f8                 sar      eax, 1
0000000140ca8bc0  3bd0                 cmp      edx, eax
0000000140ca8bc2  7e0c                 jle      0x140ca8bd0
0000000140ca8bc4  488bcf               mov      rcx, rdi
0000000140ca8bc7  e80446d2ff           call     0x1409cd1d0
0000000140ca8bcc  84c0                 test     al, al
0000000140ca8bce  744f                 je       0x140ca8c1f
0000000140ca8bd0  48634708             movsxd   rax, dword ptr [rdi + 8]
0000000140ca8bd4  488d0c80             lea      rcx, [rax + rax*4]
0000000140ca8bd8  488b07               mov      rax, qword ptr [rdi]
0000000140ca8bdb  488d14c8             lea      rdx, [rax + rcx*8]
0000000140ca8bdf  488d0d6a4b2d02       lea      rcx, [rip + 0x22d4b6a]
0000000140ca8be6  48890a               mov      qword ptr [rdx], rcx
0000000140ca8be9  0f104308             movups   xmm0, xmmword ptr [rbx + 8]
0000000140ca8bed  0f114208             movups   xmmword ptr [rdx + 8], xmm0
0000000140ca8bf1  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000140ca8bf4  894218               mov      dword ptr [rdx + 0x18], eax
0000000140ca8bf7  488b4320             mov      rax, qword ptr [rbx + 0x20]
0000000140ca8bfb  48894220             mov      qword ptr [rdx + 0x20], rax
0000000140ca8bff  488d054a4b2d02       lea      rax, [rip + 0x22d4b4a]
0000000140ca8c06  488902               mov      qword ptr [rdx], rax
0000000140ca8c09  ff4708               inc      dword ptr [rdi + 8]
0000000140ca8c0c  48890b               mov      qword ptr [rbx], rcx
0000000140ca8c0f  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca8c14  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140ca8c19  4883c420             add      rsp, 0x20
0000000140ca8c1d  5f                   pop      rdi
0000000140ca8c1e  c3                   ret      
0000000140ca8c1f  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000140ca8c24  488d0d254b2d02       lea      rcx, [rip + 0x22d4b25]
0000000140ca8c2b  48890b               mov      qword ptr [rbx], rcx
0000000140ca8c2e  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140ca8c33  4883c420             add      rsp, 0x20
0000000140ca8c37  5f                   pop      rdi
0000000140ca8c38  c3                   ret      
