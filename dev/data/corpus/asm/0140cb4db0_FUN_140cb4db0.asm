; 0x140cb4db0..0x140cb4eff linear .pdata disassembly
0000000140cb4db0  4c8bdc               mov      r11, rsp
0000000140cb4db3  57                   push     rdi
0000000140cb4db4  4883ec70             sub      rsp, 0x70
0000000140cb4db8  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb4dc0  488bf9               mov      rdi, rcx
0000000140cb4dc3  0f8430010000         je       0x140cb4ef9
0000000140cb4dc9  448b12               mov      r10d, dword ptr [rdx]
0000000140cb4dcc  488d055db34502       lea      rax, [rip + 0x245b35d]
0000000140cb4dd3  f30f108c24a8000000   movss    xmm1, dword ptr [rsp + 0xa8]
0000000140cb4ddc  498943b8             mov      qword ptr [r11 - 0x48], rax
0000000140cb4de0  488b8424a0000000     mov      rax, qword ptr [rsp + 0xa0]
0000000140cb4de8  458953c0             mov      dword ptr [r11 - 0x40], r10d
0000000140cb4dec  49895b10             mov      qword ptr [r11 + 0x10], rbx
0000000140cb4df0  488d9960090000       lea      rbx, [rcx + 0x960]
0000000140cb4df7  49897318             mov      qword ptr [r11 + 0x18], rsi
0000000140cb4dfb  4c8b5a08             mov      r11, qword ptr [rdx + 8]
0000000140cb4dff  8b7210               mov      esi, dword ptr [rdx + 0x10]
0000000140cb4e02  8b5308               mov      edx, dword ptr [rbx + 8]
0000000140cb4e05  83ea01               sub      edx, 1
0000000140cb4e08  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140cb4e0b  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000140cb4e10  f30f114c2448         movss    dword ptr [rsp + 0x48], xmm1
0000000140cb4e16  4c895c2440           mov      qword ptr [rsp + 0x40], r11
0000000140cb4e1b  8974244c             mov      dword ptr [rsp + 0x4c], esi
0000000140cb4e1f  4489442458           mov      dword ptr [rsp + 0x58], r8d
0000000140cb4e24  44894c245c           mov      dword ptr [rsp + 0x5c], r9d
0000000140cb4e29  c7442450ffffffff     mov      dword ptr [rsp + 0x50], 0xffffffff
0000000140cb4e31  785f                 js       0x140cb4e92
0000000140cb4e33  4863ca               movsxd   rcx, edx
0000000140cb4e36  488bc1               mov      rax, rcx
0000000140cb4e39  48c1e006             shl      rax, 6
0000000140cb4e3d  480303               add      rax, qword ptr [rbx]
0000000140cb4e40  44395008             cmp      dword ptr [rax + 8], r10d
0000000140cb4e44  7506                 jne      0x140cb4e4c
0000000140cb4e46  4c395810             cmp      qword ptr [rax + 0x10], r11
0000000140cb4e4a  740e                 je       0x140cb4e5a
0000000140cb4e4c  ffca                 dec      edx
0000000140cb4e4e  4883e840             sub      rax, 0x40
0000000140cb4e52  4883e901             sub      rcx, 1
0000000140cb4e56  79e8                 jns      0x140cb4e40
0000000140cb4e58  eb38                 jmp      0x140cb4e92
0000000140cb4e5a  39701c               cmp      dword ptr [rax + 0x1c], esi
0000000140cb4e5d  7525                 jne      0x140cb4e84
0000000140cb4e5f  f30f114818           movss    dword ptr [rax + 0x18], xmm1
0000000140cb4e64  44895008             mov      dword ptr [rax + 8], r10d
0000000140cb4e68  4c895810             mov      qword ptr [rax + 0x10], r11
0000000140cb4e6c  89701c               mov      dword ptr [rax + 0x1c], esi
0000000140cb4e6f  c74020ffffffff       mov      dword ptr [rax + 0x20], 0xffffffff
0000000140cb4e76  44894028             mov      dword ptr [rax + 0x28], r8d
0000000140cb4e7a  4489482c             mov      dword ptr [rax + 0x2c], r9d
0000000140cb4e7e  0f114030             movups   xmmword ptr [rax + 0x30], xmm0
0000000140cb4e82  eb5a                 jmp      0x140cb4ede
0000000140cb4e84  41b801000000         mov      r8d, 1
0000000140cb4e8a  488bcb               mov      rcx, rbx
0000000140cb4e8d  e8de19ffff           call     0x140ca6870
0000000140cb4e92  48634308             movsxd   rax, dword ptr [rbx + 8]
0000000140cb4e96  85c0                 test     eax, eax
0000000140cb4e98  7504                 jne      0x140cb4e9e
0000000140cb4e9a  33d2                 xor      edx, edx
0000000140cb4e9c  eb33                 jmp      0x140cb4ed1
0000000140cb4e9e  488b13               mov      rdx, qword ptr [rbx]
0000000140cb4ea1  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000140cb4ea6  4c8bc0               mov      r8, rax
0000000140cb4ea9  488d8c2480000000     lea      rcx, [rsp + 0x80]
0000000140cb4eb1  49c1e006             shl      r8, 6
0000000140cb4eb5  488d842480000000     lea      rax, [rsp + 0x80]
0000000140cb4ebd  4c03c2               add      r8, rdx
0000000140cb4ec0  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb4ec5  e8f6bcffff           call     0x140cb0bc0
0000000140cb4eca  8b942480000000       mov      edx, dword ptr [rsp + 0x80]
0000000140cb4ed1  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cb4ed6  488bcb               mov      rcx, rbx
0000000140cb4ed9  e862acffff           call     0x140cafb40
0000000140cb4ede  488b07               mov      rax, qword ptr [rdi]
0000000140cb4ee1  b201                 mov      dl, 1
0000000140cb4ee3  488bcf               mov      rcx, rdi
0000000140cb4ee6  ff5068               call     qword ptr [rax + 0x68]
0000000140cb4ee9  488bb42490000000     mov      rsi, qword ptr [rsp + 0x90]
0000000140cb4ef1  488b9c2488000000     mov      rbx, qword ptr [rsp + 0x88]
0000000140cb4ef9  4883c470             add      rsp, 0x70
0000000140cb4efd  5f                   pop      rdi
0000000140cb4efe  c3                   ret      
