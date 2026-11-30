; 0x142cd7b80..0x142cd8254 linear .pdata disassembly
0000000142cd7b80  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cd7b85  55                   push     rbp
0000000142cd7b86  56                   push     rsi
0000000142cd7b87  57                   push     rdi
0000000142cd7b88  4154                 push     r12
0000000142cd7b8a  4155                 push     r13
0000000142cd7b8c  4156                 push     r14
0000000142cd7b8e  4157                 push     r15
0000000142cd7b90  488d6c24c0           lea      rbp, [rsp - 0x40]
0000000142cd7b95  4881ec40010000       sub      rsp, 0x140
0000000142cd7b9c  488b059de3de00       mov      rax, qword ptr [rip + 0xdee39d]
0000000142cd7ba3  4833c4               xor      rax, rsp
0000000142cd7ba6  48894530             mov      qword ptr [rbp + 0x30], rax
0000000142cd7baa  448b492c             mov      r9d, dword ptr [rcx + 0x2c]
0000000142cd7bae  4c8d354b2e2a00       lea      r14, [rip + 0x2a2e4b]
0000000142cd7bb5  8b7130               mov      esi, dword ptr [rcx + 0x30]
0000000142cd7bb8  4183c1fe             add      r9d, -2
0000000142cd7bbc  4103f1               add      esi, r9d
0000000142cd7bbf  4c894580             mov      qword ptr [rbp - 0x80], r8
0000000142cd7bc3  498bf8               mov      rdi, r8
0000000142cd7bc6  48895590             mov      qword ptr [rbp - 0x70], rdx
0000000142cd7bca  488bda               mov      rbx, rdx
0000000142cd7bcd  48894c2478           mov      qword ptr [rsp + 0x78], rcx
0000000142cd7bd2  4c8bf9               mov      r15, rcx
0000000142cd7bd5  89742460             mov      dword ptr [rsp + 0x60], esi
0000000142cd7bd9  8d0436               lea      eax, [rsi + rsi]
0000000142cd7bdc  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142cd7be1  894134               mov      dword ptr [rcx + 0x34], eax
0000000142cd7be4  4533c9               xor      r9d, r9d
0000000142cd7be7  8d0cf500000000       lea      ecx, [rsi*8]
0000000142cd7bee  4d8bc6               mov      r8, r14
0000000142cd7bf1  ba10000000           mov      edx, 0x10
0000000142cd7bf6  e8e562fdff           call     0x142cadee0
0000000142cd7bfb  418b4f30             mov      ecx, dword ptr [r15 + 0x30]
0000000142cd7bff  4533c9               xor      r9d, r9d
0000000142cd7c02  4d8bc6               mov      r8, r14
0000000142cd7c05  49894710             mov      qword ptr [r15 + 0x10], rax
0000000142cd7c09  ba10000000           mov      edx, 0x10
0000000142cd7c0e  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000142cd7c13  e8c862fdff           call     0x142cadee0
0000000142cd7c18  4d634730             movsxd   r8, dword ptr [r15 + 0x30]
0000000142cd7c1c  baff000000           mov      edx, 0xff
0000000142cd7c21  488bc8               mov      rcx, rax
0000000142cd7c24  49894718             mov      qword ptr [r15 + 0x18], rax
0000000142cd7c28  e8236d2200           call     0x142efe950
0000000142cd7c2d  660f6f05bb303700     movdqa   xmm0, xmmword ptr [rip + 0x3730bb]
0000000142cd7c35  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cd7c3a  33c0                 xor      eax, eax
0000000142cd7c3c  8bd6                 mov      edx, esi
0000000142cd7c3e  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cd7c43  f30f7f442438         movdqu   xmmword ptr [rsp + 0x38], xmm0
0000000142cd7c49  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cd7c4e  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cd7c53  e868f4ffff           call     0x142cd70c0
0000000142cd7c58  33c9                 xor      ecx, ecx
0000000142cd7c5a  4533ed               xor      r13d, r13d
0000000142cd7c5d  894c245c             mov      dword ptr [rsp + 0x5c], ecx
0000000142cd7c61  41394f30             cmp      dword ptr [r15 + 0x30], ecx
0000000142cd7c65  0f8e03030000         jle      0x142cd7f6e
0000000142cd7c6b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd7c70  4963c5               movsxd   rax, r13d
0000000142cd7c73  4533e4               xor      r12d, r12d
0000000142cd7c76  8b3483               mov      esi, dword ptr [rbx + rax*4]
0000000142cd7c79  4863c1               movsxd   rax, ecx
0000000142cd7c7c  89742470             mov      dword ptr [rsp + 0x70], esi
0000000142cd7c80  4c8d0487             lea      r8, [rdi + rax*4]
0000000142cd7c84  4c894588             mov      qword ptr [rbp - 0x78], r8
0000000142cd7c88  85f6                 test     esi, esi
0000000142cd7c8a  0f8ec7020000         jle      0x142cd7f57
0000000142cd7c90  bb01000000           mov      ebx, 1
0000000142cd7c95  895c2458             mov      dword ptr [rsp + 0x58], ebx
0000000142cd7c99  0f1f8000000000       nop      dword ptr [rax]
0000000142cd7ca0  478b3ca0             mov      r15d, dword ptr [r8 + r12*4]
0000000142cd7ca4  8bc3                 mov      eax, ebx
0000000142cd7ca6  448b5c2450           mov      r11d, dword ptr [rsp + 0x50]
0000000142cd7cab  99                   cdq      
0000000142cd7cac  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cd7cb1  41ffcb               dec      r11d
0000000142cd7cb4  488b7c2430           mov      rdi, qword ptr [rsp + 0x30]
0000000142cd7cb9  f7fe                 idiv     esi
0000000142cd7cbb  458bcb               mov      r9d, r11d
0000000142cd7cbe  4863c2               movsxd   rax, edx
0000000142cd7cc1  44897c2468           mov      dword ptr [rsp + 0x68], r15d
0000000142cd7cc6  458b3480             mov      r14d, dword ptr [r8 + rax*4]
0000000142cd7cca  458bc6               mov      r8d, r14d
0000000142cd7ccd  41c1e010             shl      r8d, 0x10
0000000142cd7cd1  450bc7               or       r8d, r15d
0000000142cd7cd4  448974246c           mov      dword ptr [rsp + 0x6c], r14d
0000000142cd7cd9  418bc0               mov      eax, r8d
0000000142cd7cdc  418bd0               mov      edx, r8d
0000000142cd7cdf  f7d0                 not      eax
0000000142cd7ce1  c1e20f               shl      edx, 0xf
0000000142cd7ce4  03d0                 add      edx, eax
0000000142cd7ce6  8bc2                 mov      eax, edx
0000000142cd7ce8  c1e80c               shr      eax, 0xc
0000000142cd7ceb  33c2                 xor      eax, edx
0000000142cd7ced  8d0480               lea      eax, [rax + rax*4]
0000000142cd7cf0  8bc8                 mov      ecx, eax
0000000142cd7cf2  c1e904               shr      ecx, 4
0000000142cd7cf5  33c8                 xor      ecx, eax
0000000142cd7cf7  69c109080000         imul     eax, ecx, 0x809
0000000142cd7cfd  8bc8                 mov      ecx, eax
0000000142cd7cff  48c1e810             shr      rax, 0x10
0000000142cd7d03  4833c1               xor      rax, rcx
0000000142cd7d06  4923c1               and      rax, r9
0000000142cd7d09  418b0c82             mov      ecx, dword ptr [r10 + rax*4]
0000000142cd7d0d  83f9ff               cmp      ecx, -1
0000000142cd7d10  7426                 je       0x142cd7d38
0000000142cd7d12  0f1f4000             nop      dword ptr [rax]
0000000142cd7d16  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cd7d20  4863c9               movsxd   rcx, ecx
0000000142cd7d23  48c1e104             shl      rcx, 4
0000000142cd7d27  4803cf               add      rcx, rdi
0000000142cd7d2a  44394108             cmp      dword ptr [rcx + 8], r8d
0000000142cd7d2e  7468                 je       0x142cd7d98
0000000142cd7d30  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000142cd7d33  83f9ff               cmp      ecx, -1
0000000142cd7d36  75e8                 jne      0x142cd7d20
0000000142cd7d38  418bf7               mov      esi, r15d
0000000142cd7d3b  c1e610               shl      esi, 0x10
0000000142cd7d3e  410bf6               or       esi, r14d
0000000142cd7d41  8bc6                 mov      eax, esi
0000000142cd7d43  8bd6                 mov      edx, esi
0000000142cd7d45  f7d0                 not      eax
0000000142cd7d47  c1e20f               shl      edx, 0xf
0000000142cd7d4a  03d0                 add      edx, eax
0000000142cd7d4c  8bc2                 mov      eax, edx
0000000142cd7d4e  c1e80c               shr      eax, 0xc
0000000142cd7d51  33c2                 xor      eax, edx
0000000142cd7d53  8d0480               lea      eax, [rax + rax*4]
0000000142cd7d56  8bc8                 mov      ecx, eax
0000000142cd7d58  c1e904               shr      ecx, 4
0000000142cd7d5b  33c8                 xor      ecx, eax
0000000142cd7d5d  69d109080000         imul     edx, ecx, 0x809
0000000142cd7d63  8bc2                 mov      eax, edx
0000000142cd7d65  8bca                 mov      ecx, edx
0000000142cd7d67  48c1e910             shr      rcx, 0x10
0000000142cd7d6b  4833c8               xor      rcx, rax
0000000142cd7d6e  4923c9               and      rcx, r9
0000000142cd7d71  418b048a             mov      eax, dword ptr [r10 + rcx*4]
0000000142cd7d75  83f8ff               cmp      eax, -1
0000000142cd7d78  7435                 je       0x142cd7daf
0000000142cd7d7a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd7d80  4898                 cdqe     
0000000142cd7d82  48c1e004             shl      rax, 4
0000000142cd7d86  4803c7               add      rax, rdi
0000000142cd7d89  397008               cmp      dword ptr [rax + 8], esi
0000000142cd7d8c  7418                 je       0x142cd7da6
0000000142cd7d8e  8b400c               mov      eax, dword ptr [rax + 0xc]
0000000142cd7d91  83f8ff               cmp      eax, -1
0000000142cd7d94  75ea                 jne      0x142cd7d80
0000000142cd7d96  eb17                 jmp      0x142cd7daf
0000000142cd7d98  4885c9               test     rcx, rcx
0000000142cd7d9b  749b                 je       0x142cd7d38
0000000142cd7d9d  44886906             mov      byte ptr [rcx + 6], r13b
0000000142cd7da1  e987010000           jmp      0x142cd7f2d
0000000142cd7da6  4885c0               test     rax, rax
0000000142cd7da9  0f855c010000         jne      0x142cd7f0b
0000000142cd7daf  448b4c2444           mov      r9d, dword ptr [rsp + 0x44]
0000000142cd7db4  448bf2               mov      r14d, edx
0000000142cd7db7  41c1ee10             shr      r14d, 0x10
0000000142cd7dbb  4433f2               xor      r14d, edx
0000000142cd7dbe  4523f3               and      r14d, r11d
0000000142cd7dc1  4183f9ff             cmp      r9d, -1
0000000142cd7dc5  0f85e0000000         jne      0x142cd7eab
0000000142cd7dcb  8b4c243c             mov      ecx, dword ptr [rsp + 0x3c]
0000000142cd7dcf  8bc1                 mov      eax, ecx
0000000142cd7dd1  85c9                 test     ecx, ecx
0000000142cd7dd3  7903                 jns      0x142cd7dd8
0000000142cd7dd5  8d4101               lea      eax, [rcx + 1]
0000000142cd7dd8  d1f8                 sar      eax, 1
0000000142cd7dda  ba10000000           mov      edx, 0x10
0000000142cd7ddf  448d3c08             lea      r15d, [rax + rcx]
0000000142cd7de3  b802000000           mov      eax, 2
0000000142cd7de8  4183ff02             cmp      r15d, 2
0000000142cd7dec  440f4cf8             cmovl    r15d, eax
0000000142cd7df0  488d05092c2a00       lea      rax, [rip + 0x2a2c09]
0000000142cd7df7  418bcf               mov      ecx, r15d
0000000142cd7dfa  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cd7dff  c1e104               shl      ecx, 4
0000000142cd7e02  4533c9               xor      r9d, r9d
0000000142cd7e05  4c8bc0               mov      r8, rax
0000000142cd7e08  e8d360fdff           call     0x142cadee0
0000000142cd7e0d  4963df               movsxd   rbx, r15d
0000000142cd7e10  33d2                 xor      edx, edx
0000000142cd7e12  4c8bc3               mov      r8, rbx
0000000142cd7e15  488bc8               mov      rcx, rax
0000000142cd7e18  49c1e004             shl      r8, 4
0000000142cd7e1c  488bf8               mov      rdi, rax
0000000142cd7e1f  e82c6b2200           call     0x142efe950
0000000142cd7e24  4c6344243c           movsxd   r8, dword ptr [rsp + 0x3c]
0000000142cd7e29  488bcf               mov      rcx, rdi
0000000142cd7e2c  488b542430           mov      rdx, qword ptr [rsp + 0x30]
0000000142cd7e31  49c1e004             shl      r8, 4
0000000142cd7e35  e876642200           call     0x142efe2b0
0000000142cd7e3a  48634c243c           movsxd   rcx, dword ptr [rsp + 0x3c]
0000000142cd7e3f  48ffcb               dec      rbx
0000000142cd7e42  894c2444             mov      dword ptr [rsp + 0x44], ecx
0000000142cd7e46  4c8bc1               mov      r8, rcx
0000000142cd7e49  483bcb               cmp      rcx, rbx
0000000142cd7e4c  7d30                 jge      0x142cd7e7e
0000000142cd7e4e  498bd0               mov      rdx, r8
0000000142cd7e51  ffc1                 inc      ecx
0000000142cd7e53  48c1e204             shl      rdx, 4
0000000142cd7e57  488bc3               mov      rax, rbx
0000000142cd7e5a  4883c20c             add      rdx, 0xc
0000000142cd7e5e  4803d7               add      rdx, rdi
0000000142cd7e61  492bc0               sub      rax, r8
0000000142cd7e64  0f1f4000             nop      dword ptr [rax]
0000000142cd7e68  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cd7e70  890a                 mov      dword ptr [rdx], ecx
0000000142cd7e72  488d5210             lea      rdx, [rdx + 0x10]
0000000142cd7e76  ffc1                 inc      ecx
0000000142cd7e78  4883e801             sub      rax, 1
0000000142cd7e7c  75f2                 jne      0x142cd7e70
0000000142cd7e7e  4803db               add      rbx, rbx
0000000142cd7e81  c744df0cffffffff     mov      dword ptr [rdi + rbx*8 + 0xc], 0xffffffff
0000000142cd7e89  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142cd7e8e  e86d60fdff           call     0x142cadf00
0000000142cd7e93  448b4c2444           mov      r9d, dword ptr [rsp + 0x44]
0000000142cd7e98  8b5c2458             mov      ebx, dword ptr [rsp + 0x58]
0000000142cd7e9c  44897c243c           mov      dword ptr [rsp + 0x3c], r15d
0000000142cd7ea1  448b7c2468           mov      r15d, dword ptr [rsp + 0x68]
0000000142cd7ea6  48897c2430           mov      qword ptr [rsp + 0x30], rdi
0000000142cd7eab  418d4901             lea      ecx, [r9 + 1]
0000000142cd7eaf  4963c1               movsxd   rax, r9d
0000000142cd7eb2  4803c0               add      rax, rax
0000000142cd7eb5  4963d1               movsxd   rdx, r9d
0000000142cd7eb8  48c1e204             shl      rdx, 4
0000000142cd7ebc  4e8d04b500000000     lea      r8, [r14*4]
0000000142cd7ec4  448b74246c           mov      r14d, dword ptr [rsp + 0x6c]
0000000142cd7ec9  8b44c70c             mov      eax, dword ptr [rdi + rax*8 + 0xc]
0000000142cd7ecd  89442444             mov      dword ptr [rsp + 0x44], eax
0000000142cd7ed1  44894c170c           mov      dword ptr [rdi + rdx + 0xc], r9d
0000000142cd7ed6  ff442438             inc      dword ptr [rsp + 0x38]
0000000142cd7eda  394c2440             cmp      dword ptr [rsp + 0x40], ecx
0000000142cd7ede  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142cd7ee3  0f4f4c2440           cmovg    ecx, dword ptr [rsp + 0x40]
0000000142cd7ee8  4803c2               add      rax, rdx
0000000142cd7eeb  894c2440             mov      dword ptr [rsp + 0x40], ecx
0000000142cd7eef  897008               mov      dword ptr [rax + 8], esi
0000000142cd7ef2  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cd7ef7  418b1408             mov      edx, dword ptr [r8 + rcx]
0000000142cd7efb  89500c               mov      dword ptr [rax + 0xc], edx
0000000142cd7efe  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cd7f03  45890c08             mov      dword ptr [r8 + rcx], r9d
0000000142cd7f07  ff442454             inc      dword ptr [rsp + 0x54]
0000000142cd7f0b  897008               mov      dword ptr [rax + 8], esi
0000000142cd7f0e  8b742470             mov      esi, dword ptr [rsp + 0x70]
0000000142cd7f12  66c74003ffff         mov      word ptr [rax + 3], 0xffff
0000000142cd7f18  44887801             mov      byte ptr [rax + 1], r15b
0000000142cd7f1c  44886802             mov      byte ptr [rax + 2], r13b
0000000142cd7f20  c60001               mov      byte ptr [rax], 1
0000000142cd7f23  66c74006ffff         mov      word ptr [rax + 6], 0xffff
0000000142cd7f29  44887005             mov      byte ptr [rax + 5], r14b
0000000142cd7f2d  4c8b4588             mov      r8, qword ptr [rbp - 0x78]
0000000142cd7f31  ffc3                 inc      ebx
0000000142cd7f33  49ffc4               inc      r12
0000000142cd7f36  4863c6               movsxd   rax, esi
0000000142cd7f39  895c2458             mov      dword ptr [rsp + 0x58], ebx
0000000142cd7f3d  4c3be0               cmp      r12, rax
0000000142cd7f40  0f8c5afdffff         jl       0x142cd7ca0
0000000142cd7f46  4c8b7c2478           mov      r15, qword ptr [rsp + 0x78]
0000000142cd7f4b  8b4c245c             mov      ecx, dword ptr [rsp + 0x5c]
0000000142cd7f4f  488b5d90             mov      rbx, qword ptr [rbp - 0x70]
0000000142cd7f53  488b7d80             mov      rdi, qword ptr [rbp - 0x80]
0000000142cd7f57  03ce                 add      ecx, esi
0000000142cd7f59  41ffc5               inc      r13d
0000000142cd7f5c  894c245c             mov      dword ptr [rsp + 0x5c], ecx
0000000142cd7f60  453b6f30             cmp      r13d, dword ptr [r15 + 0x30]
0000000142cd7f64  0f8c06fdffff         jl       0x142cd7c70
0000000142cd7f6a  8b742460             mov      esi, dword ptr [rsp + 0x60]
0000000142cd7f6e  448b4c2450           mov      r9d, dword ptr [rsp + 0x50]
0000000142cd7f73  33d2                 xor      edx, edx
0000000142cd7f75  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cd7f7a  4585c9               test     r9d, r9d
0000000142cd7f7d  7e12                 jle      0x142cd7f91
0000000142cd7f7f  90                   nop      
0000000142cd7f80  4863c2               movsxd   rax, edx
0000000142cd7f83  41833c82ff           cmp      dword ptr [r10 + rax*4], -1
0000000142cd7f88  7507                 jne      0x142cd7f91
0000000142cd7f8a  ffc2                 inc      edx
0000000142cd7f8c  413bd1               cmp      edx, r9d
0000000142cd7f8f  7cef                 jl       0x142cd7f80
0000000142cd7f91  413bd1               cmp      edx, r9d
0000000142cd7f94  0f8484000000         je       0x142cd801e
0000000142cd7f9a  4863c2               movsxd   rax, edx
0000000142cd7f9d  4d631c82             movsxd   r11, dword ptr [r10 + rax*4]
0000000142cd7fa1  4d8bc3               mov      r8, r11
0000000142cd7fa4  49c1e004             shl      r8, 4
0000000142cd7fa8  4c03442430           add      r8, qword ptr [rsp + 0x30]
0000000142cd7fad  746f                 je       0x142cd801e
0000000142cd7faf  33db                 xor      ebx, ebx
0000000142cd7fb1  498b4f10             mov      rcx, qword ptr [r15 + 0x10]
0000000142cd7fb5  488d5b08             lea      rbx, [rbx + 8]
0000000142cd7fb9  418b00               mov      eax, dword ptr [r8]
0000000142cd7fbc  89440bf8             mov      dword ptr [rbx + rcx - 8], eax
0000000142cd7fc0  498b4f10             mov      rcx, qword ptr [r15 + 0x10]
0000000142cd7fc4  418b4004             mov      eax, dword ptr [r8 + 4]
0000000142cd7fc8  89440bfc             mov      dword ptr [rbx + rcx - 4], eax
0000000142cd7fcc  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142cd7fd1  4183fbff             cmp      r11d, -1
0000000142cd7fd5  7411                 je       0x142cd7fe8
0000000142cd7fd7  4963c3               movsxd   rax, r11d
0000000142cd7fda  4803c0               add      rax, rax
0000000142cd7fdd  4c635cc10c           movsxd   r11, dword ptr [rcx + rax*8 + 0xc]
0000000142cd7fe2  4183fbff             cmp      r11d, -1
0000000142cd7fe6  7522                 jne      0x142cd800a
0000000142cd7fe8  ffc2                 inc      edx
0000000142cd7fea  413bd1               cmp      edx, r9d
0000000142cd7fed  7d12                 jge      0x142cd8001
0000000142cd7fef  90                   nop      
0000000142cd7ff0  4863c2               movsxd   rax, edx
0000000142cd7ff3  41833c82ff           cmp      dword ptr [r10 + rax*4], -1
0000000142cd7ff8  7509                 jne      0x142cd8003
0000000142cd7ffa  ffc2                 inc      edx
0000000142cd7ffc  413bd1               cmp      edx, r9d
0000000142cd7fff  7cef                 jl       0x142cd7ff0
0000000142cd8001  7416                 je       0x142cd8019
0000000142cd8003  4863c2               movsxd   rax, edx
0000000142cd8006  4d631c82             movsxd   r11, dword ptr [r10 + rax*4]
0000000142cd800a  4d8bc3               mov      r8, r11
0000000142cd800d  49c1e004             shl      r8, 4
0000000142cd8011  4c03c1               add      r8, rcx
0000000142cd8014  4d85c0               test     r8, r8
0000000142cd8017  7598                 jne      0x142cd7fb1
0000000142cd8019  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cd801e  4533f6               xor      r14d, r14d
0000000142cd8021  45397730             cmp      dword ptr [r15 + 0x30], r14d
0000000142cd8025  0f8ef0010000         jle      0x142cd821b
0000000142cd802b  4c63e6               movsxd   r12, esi
0000000142cd802e  4533ed               xor      r13d, r13d
0000000142cd8031  4c896580             mov      qword ptr [rbp - 0x80], r12
0000000142cd8035  4c896c2460           mov      qword ptr [rsp + 0x60], r13
0000000142cd803a  660f1f440000         nop      word ptr [rax + rax]
0000000142cd8040  33d2                 xor      edx, edx
0000000142cd8042  488d5da0             lea      rbx, [rbp - 0x60]
0000000142cd8046  33ff                 xor      edi, edi
0000000142cd8048  48895d20             mov      qword ptr [rbp + 0x20], rbx
0000000142cd804c  b920000000           mov      ecx, 0x20
0000000142cd8051  48894d28             mov      qword ptr [rbp + 0x28], rcx
0000000142cd8055  4d85e4               test     r12, r12
0000000142cd8058  0f8e0c010000         jle      0x142cd816a
0000000142cd805e  33f6                 xor      esi, esi
0000000142cd8060  4c8d2d99292a00       lea      r13, [rip + 0x2a2999]
0000000142cd8067  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd8070  498b4710             mov      rax, qword ptr [r15 + 0x10]
0000000142cd8074  4c8d04f8             lea      r8, [rax + rdi*8]
0000000142cd8078  0fb644f802           movzx    eax, byte ptr [rax + rdi*8 + 2]
0000000142cd807d  413bc6               cmp      eax, r14d
0000000142cd8080  755d                 jne      0x142cd80df
0000000142cd8082  3bd1                 cmp      edx, ecx
0000000142cd8084  7551                 jne      0x142cd80d7
0000000142cd8086  03c9                 add      ecx, ecx
0000000142cd8088  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cd808d  894d28               mov      dword ptr [rbp + 0x28], ecx
0000000142cd8090  4533c9               xor      r9d, r9d
0000000142cd8093  4d8bc5               mov      r8, r13
0000000142cd8096  ba10000000           mov      edx, 0x10
0000000142cd809b  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cd80a2  e8395efdff           call     0x142cadee0
0000000142cd80a7  4c63452c             movsxd   r8, dword ptr [rbp + 0x2c]
0000000142cd80ab  488bc8               mov      rcx, rax
0000000142cd80ae  488b5520             mov      rdx, qword ptr [rbp + 0x20]
0000000142cd80b2  488bd8               mov      rbx, rax
0000000142cd80b5  49c1e002             shl      r8, 2
0000000142cd80b9  e8f2612200           call     0x142efe2b0
0000000142cd80be  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142cd80c2  488d45a0             lea      rax, [rbp - 0x60]
0000000142cd80c6  483bc8               cmp      rcx, rax
0000000142cd80c9  7405                 je       0x142cd80d0
0000000142cd80cb  e8305efdff           call     0x142cadf00
0000000142cd80d0  8b552c               mov      edx, dword ptr [rbp + 0x2c]
0000000142cd80d3  48895d20             mov      qword ptr [rbp + 0x20], rbx
0000000142cd80d7  4863c2               movsxd   rax, edx
0000000142cd80da  893483               mov      dword ptr [rbx + rax*4], esi
0000000142cd80dd  eb68                 jmp      0x142cd8147
0000000142cd80df  410fb64006           movzx    eax, byte ptr [r8 + 6]
0000000142cd80e4  413bc6               cmp      eax, r14d
0000000142cd80e7  756d                 jne      0x142cd8156
0000000142cd80e9  3bd1                 cmp      edx, ecx
0000000142cd80eb  7551                 jne      0x142cd813e
0000000142cd80ed  03c9                 add      ecx, ecx
0000000142cd80ef  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cd80f4  894d28               mov      dword ptr [rbp + 0x28], ecx
0000000142cd80f7  4533c9               xor      r9d, r9d
0000000142cd80fa  4d8bc5               mov      r8, r13
0000000142cd80fd  ba10000000           mov      edx, 0x10
0000000142cd8102  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cd8109  e8d25dfdff           call     0x142cadee0
0000000142cd810e  4c63452c             movsxd   r8, dword ptr [rbp + 0x2c]
0000000142cd8112  488bc8               mov      rcx, rax
0000000142cd8115  488b5520             mov      rdx, qword ptr [rbp + 0x20]
0000000142cd8119  488bd8               mov      rbx, rax
0000000142cd811c  49c1e002             shl      r8, 2
0000000142cd8120  e88b612200           call     0x142efe2b0
0000000142cd8125  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142cd8129  488d45a0             lea      rax, [rbp - 0x60]
0000000142cd812d  483bc8               cmp      rcx, rax
0000000142cd8130  7405                 je       0x142cd8137
0000000142cd8132  e8c95dfdff           call     0x142cadf00
0000000142cd8137  8b552c               mov      edx, dword ptr [rbp + 0x2c]
0000000142cd813a  48895d20             mov      qword ptr [rbp + 0x20], rbx
0000000142cd813e  4863c2               movsxd   rax, edx
0000000142cd8141  8d4e01               lea      ecx, [rsi + 1]
0000000142cd8144  890c83               mov      dword ptr [rbx + rax*4], ecx
0000000142cd8147  8b552c               mov      edx, dword ptr [rbp + 0x2c]
0000000142cd814a  488b5d20             mov      rbx, qword ptr [rbp + 0x20]
0000000142cd814e  ffc2                 inc      edx
0000000142cd8150  8b4d28               mov      ecx, dword ptr [rbp + 0x28]
0000000142cd8153  89552c               mov      dword ptr [rbp + 0x2c], edx
0000000142cd8156  83c602               add      esi, 2
0000000142cd8159  48ffc7               inc      rdi
0000000142cd815c  493bfc               cmp      rdi, r12
0000000142cd815f  0f8c0bffffff         jl       0x142cd8070
0000000142cd8165  4c8b6c2460           mov      r13, qword ptr [rsp + 0x60]
0000000142cd816a  498b4718             mov      rax, qword ptr [r15 + 0x18]
0000000142cd816e  bf01000000           mov      edi, 1
0000000142cd8173  8b1b                 mov      ebx, dword ptr [rbx]
0000000142cd8175  42881c28             mov      byte ptr [rax + r13], bl
0000000142cd8179  4c637d2c             movsxd   r15, dword ptr [rbp + 0x2c]
0000000142cd817d  4c8b4d20             mov      r9, qword ptr [rbp + 0x20]
0000000142cd8181  443bff               cmp      r15d, edi
0000000142cd8184  7e55                 jle      0x142cd81db
0000000142cd8186  4c8b642478           mov      r12, qword ptr [rsp + 0x78]
0000000142cd818b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd8190  4d8b442410           mov      r8, qword ptr [r12 + 0x10]
0000000142cd8195  33c9                 xor      ecx, ecx
0000000142cd8197  4863c3               movsxd   rax, ebx
0000000142cd819a  498d3480             lea      rsi, [r8 + rax*4]
0000000142cd819e  410fbe0480           movsx    eax, byte ptr [r8 + rax*4]
0000000142cd81a3  03c3                 add      eax, ebx
0000000142cd81a5  4898                 cdqe     
0000000142cd81a7  450fb65c8001         movzx    r11d, byte ptr [r8 + rax*4 + 1]
0000000142cd81ad  4585ff               test     r15d, r15d
0000000142cd81b0  7e20                 jle      0x142cd81d2
0000000142cd81b2  49631489             movsxd   rdx, dword ptr [r9 + rcx*4]
0000000142cd81b6  45385c9001           cmp      byte ptr [r8 + rdx*4 + 1], r11b
0000000142cd81bb  740a                 je       0x142cd81c7
0000000142cd81bd  48ffc1               inc      rcx
0000000142cd81c0  493bcf               cmp      rcx, r15
0000000142cd81c3  7ced                 jl       0x142cd81b2
0000000142cd81c5  eb0b                 jmp      0x142cd81d2
0000000142cd81c7  885603               mov      byte ptr [rsi + 3], dl
0000000142cd81ca  8bda                 mov      ebx, edx
0000000142cd81cc  4c8b4d20             mov      r9, qword ptr [rbp + 0x20]
0000000142cd81d0  ffc7                 inc      edi
0000000142cd81d2  413bff               cmp      edi, r15d
0000000142cd81d5  7cb9                 jl       0x142cd8190
0000000142cd81d7  4c8b6580             mov      r12, qword ptr [rbp - 0x80]
0000000142cd81db  410fb601             movzx    eax, byte ptr [r9]
0000000142cd81df  4c8b7c2478           mov      r15, qword ptr [rsp + 0x78]
0000000142cd81e4  4863d3               movsxd   rdx, ebx
0000000142cd81e7  498b4f10             mov      rcx, qword ptr [r15 + 0x10]
0000000142cd81eb  88449103             mov      byte ptr [rcx + rdx*4 + 3], al
0000000142cd81ef  488d45a0             lea      rax, [rbp - 0x60]
0000000142cd81f3  488b4d20             mov      rcx, qword ptr [rbp + 0x20]
0000000142cd81f7  483bc8               cmp      rcx, rax
0000000142cd81fa  7405                 je       0x142cd8201
0000000142cd81fc  e8ff5cfdff           call     0x142cadf00
0000000142cd8201  49ffc5               inc      r13
0000000142cd8204  41ffc6               inc      r14d
0000000142cd8207  4c896c2460           mov      qword ptr [rsp + 0x60], r13
0000000142cd820c  453b7730             cmp      r14d, dword ptr [r15 + 0x30]
0000000142cd8210  0f8c2afeffff         jl       0x142cd8040
0000000142cd8216  4c8b542448           mov      r10, qword ptr [rsp + 0x48]
0000000142cd821b  498bca               mov      rcx, r10
0000000142cd821e  e8dd5cfdff           call     0x142cadf00
0000000142cd8223  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000142cd8228  e8d35cfdff           call     0x142cadf00
0000000142cd822d  488b4d30             mov      rcx, qword ptr [rbp + 0x30]
0000000142cd8231  4833cc               xor      rcx, rsp
0000000142cd8234  e807bb9eff           call     0x1426c3d40
0000000142cd8239  488b9c2498010000     mov      rbx, qword ptr [rsp + 0x198]
0000000142cd8241  4881c440010000       add      rsp, 0x140
0000000142cd8248  415f                 pop      r15
0000000142cd824a  415e                 pop      r14
0000000142cd824c  415d                 pop      r13
0000000142cd824e  415c                 pop      r12
0000000142cd8250  5f                   pop      rdi
0000000142cd8251  5e                   pop      rsi
0000000142cd8252  5d                   pop      rbp
0000000142cd8253  c3                   ret      
