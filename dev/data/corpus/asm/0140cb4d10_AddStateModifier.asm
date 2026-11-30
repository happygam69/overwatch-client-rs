; 0x140cb4d10..0x140cb4db0 linear .pdata disassembly
0000000140cb4d10  4053                 push     rbx
0000000140cb4d12  4883ec60             sub      rsp, 0x60
0000000140cb4d16  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb4d1e  488bd9               mov      rbx, rcx
0000000140cb4d21  0f8483000000         je       0x140cb4daa
0000000140cb4d27  f30f10842490000000   movss    xmm0, dword ptr [rsp + 0x90]
0000000140cb4d30  488d05e9b34502       lea      rax, [rip + 0x245b3e9]
0000000140cb4d37  f30f108c2498000000   movss    xmm1, dword ptr [rsp + 0x98]
0000000140cb4d40  4881c170080000       add      rcx, 0x870
0000000140cb4d47  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb4d4c  8b02                 mov      eax, dword ptr [rdx]
0000000140cb4d4e  89442428             mov      dword ptr [rsp + 0x28], eax
0000000140cb4d52  488b4208             mov      rax, qword ptr [rdx + 8]
0000000140cb4d56  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140cb4d5b  8b4210               mov      eax, dword ptr [rdx + 0x10]
0000000140cb4d5e  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb4d63  f30f11442450         movss    dword ptr [rsp + 0x50], xmm0
0000000140cb4d69  f30f108424a0000000   movss    xmm0, dword ptr [rsp + 0xa0]
0000000140cb4d72  f30f114c2454         movss    dword ptr [rsp + 0x54], xmm1
0000000140cb4d78  f30f11442438         movss    dword ptr [rsp + 0x38], xmm0
0000000140cb4d7e  c7442440ffffffff     mov      dword ptr [rsp + 0x40], 0xffffffff
0000000140cb4d86  8944243c             mov      dword ptr [rsp + 0x3c], eax
0000000140cb4d8a  4489442448           mov      dword ptr [rsp + 0x48], r8d
0000000140cb4d8f  44894c244c           mov      dword ptr [rsp + 0x4c], r9d
0000000140cb4d94  e847b2ffff           call     0x140caffe0
0000000140cb4d99  488b03               mov      rax, qword ptr [rbx]
0000000140cb4d9c  b201                 mov      dl, 1
0000000140cb4d9e  488bcb               mov      rcx, rbx
0000000140cb4da1  4883c460             add      rsp, 0x60
0000000140cb4da5  5b                   pop      rbx
0000000140cb4da6  48ff6068             jmp      qword ptr [rax + 0x68]
0000000140cb4daa  4883c460             add      rsp, 0x60
0000000140cb4dae  5b                   pop      rbx
0000000140cb4daf  c3                   ret      
