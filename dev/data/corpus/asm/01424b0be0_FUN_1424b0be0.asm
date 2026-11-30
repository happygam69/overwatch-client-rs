; 0x1424b0be0..0x1424b0c49 linear .pdata disassembly
00000001424b0be0  4053                 push     rbx
00000001424b0be2  4883ec60             sub      rsp, 0x60
00000001424b0be6  488b0553536101       mov      rax, qword ptr [rip + 0x1615353]
00000001424b0bed  4833c4               xor      rax, rsp
00000001424b0bf0  4889442458           mov      qword ptr [rsp + 0x58], rax
00000001424b0bf5  0f104208             movups   xmm0, xmmword ptr [rdx + 8]
00000001424b0bf9  488bd9               mov      rbx, rcx
00000001424b0bfc  488bca               mov      rcx, rdx
00000001424b0bff  0f11442420           movups   xmmword ptr [rsp + 0x20], xmm0
00000001424b0c04  e8d7970200           call     0x1424da3e0
00000001424b0c09  4c8d442420           lea      r8, [rsp + 0x20]
00000001424b0c0e  ba21000000           mov      edx, 0x21
00000001424b0c13  488d4c2430           lea      rcx, [rsp + 0x30]
00000001424b0c18  e893e4fdff           call     0x14248f0b0
00000001424b0c1d  f6431801             test     byte ptr [rbx + 0x18], 1
00000001424b0c21  488d5320             lea      rdx, [rbx + 0x20]
00000001424b0c25  7503                 jne      0x1424b0c2a
00000001424b0c27  488b12               mov      rdx, qword ptr [rdx]
00000001424b0c2a  488d4c2420           lea      rcx, [rsp + 0x20]
00000001424b0c2f  e8cc8b0200           call     0x1424d9800
00000001424b0c34  b00b                 mov      al, 0xb
00000001424b0c36  488b4c2458           mov      rcx, qword ptr [rsp + 0x58]
00000001424b0c3b  4833cc               xor      rcx, rsp
00000001424b0c3e  e8fd302100           call     0x1426c3d40
00000001424b0c43  4883c460             add      rsp, 0x60
00000001424b0c47  5b                   pop      rbx
00000001424b0c48  c3                   ret      
