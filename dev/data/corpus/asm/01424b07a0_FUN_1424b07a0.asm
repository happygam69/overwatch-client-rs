; 0x1424b07a0..0x1424b0844 linear .pdata disassembly
00000001424b07a0  4053                 push     rbx
00000001424b07a2  56                   push     rsi
00000001424b07a3  57                   push     rdi
00000001424b07a4  4881ec90000000       sub      rsp, 0x90
00000001424b07ab  488b058e576101       mov      rax, qword ptr [rip + 0x161578e]
00000001424b07b2  4833c4               xor      rax, rsp
00000001424b07b5  4889842480000000     mov      qword ptr [rsp + 0x80], rax
00000001424b07bd  80bc24d000000000     cmp      byte ptr [rsp + 0xd0], 0
00000001424b07c5  498bf0               mov      rsi, r8
00000001424b07c8  488bfa               mov      rdi, rdx
00000001424b07cb  488bd9               mov      rbx, rcx
00000001424b07ce  7459                 je       0x1424b0829
00000001424b07d0  4d8bc1               mov      r8, r9
00000001424b07d3  488d4c2458           lea      rcx, [rsp + 0x58]
00000001424b07d8  ba21000000           mov      edx, 0x21
00000001424b07dd  e8cee8fdff           call     0x14248f0b0
00000001424b07e2  4c8d83c8010000       lea      r8, [rbx + 0x1c8]
00000001424b07e9  ba21000000           mov      edx, 0x21
00000001424b07ee  488d4c2430           lea      rcx, [rsp + 0x30]
00000001424b07f3  e8b8e8fdff           call     0x14248f0b0
00000001424b07f8  488b4b08             mov      rcx, qword ptr [rbx + 8]
00000001424b07fc  488d442430           lea      rax, [rsp + 0x30]
00000001424b0801  488b154816fc00       mov      rdx, qword ptr [rip + 0xfc1648]
00000001424b0808  4881c1f8030000       add      rcx, 0x3f8
00000001424b080f  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424b0814  4c8bce               mov      r9, rsi
00000001424b0817  488d442458           lea      rax, [rsp + 0x58]
00000001424b081c  4c8bc7               mov      r8, rdi
00000001424b081f  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001424b0824  e8a705feff           call     0x142490dd0
00000001424b0829  488b8c2480000000     mov      rcx, qword ptr [rsp + 0x80]
00000001424b0831  4833cc               xor      rcx, rsp
00000001424b0834  e807352100           call     0x1426c3d40
00000001424b0839  4881c490000000       add      rsp, 0x90
00000001424b0840  5f                   pop      rdi
00000001424b0841  5e                   pop      rsi
00000001424b0842  5b                   pop      rbx
00000001424b0843  c3                   ret      
