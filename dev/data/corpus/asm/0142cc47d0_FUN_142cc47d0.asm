; 0x142cc47d0..0x142cc48c8 linear .pdata disassembly
0000000142cc47d0  4c8bdc               mov      r11, rsp
0000000142cc47d3  4881ecc8000000       sub      rsp, 0xc8
0000000142cc47da  b8ff3f0000           mov      eax, 0x3fff
0000000142cc47df  663bc1               cmp      ax, cx
0000000142cc47e2  0f86d6000000         jbe      0x142cc48be
0000000142cc47e8  488b05d1c35d01       mov      rax, qword ptr [rip + 0x15dc3d1]
0000000142cc47ef  440fb7c1             movzx    r8d, cx
0000000142cc47f3  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000142cc47f7  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4801  483bc8               cmp      rcx, rax
0000000142cc4804  0f84b4000000         je       0x142cc48be
0000000142cc480a  4c8b4a58             mov      r9, qword ptr [rdx + 0x58]
0000000142cc480e  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cc4813  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cc4816  48b8b25f4dd4889b26b3 movabs   rax, 0xb3269b88d44d5fb2
0000000142cc4820  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142cc4824  4803c8               add      rcx, rax
0000000142cc4827  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc482c  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc4836  f30f104220           movss    xmm0, dword ptr [rdx + 0x20]
0000000142cc483b  4833c8               xor      rcx, rax
0000000142cc483e  488b4228             mov      rax, qword ptr [rdx + 0x28]
0000000142cc4842  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142cc4847  f30f104a54           movss    xmm1, dword ptr [rdx + 0x54]
0000000142cc484c  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc4850  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc4855  0f104240             movups   xmm0, xmmword ptr [rdx + 0x40]
0000000142cc4859  410f1143b8           movups   xmmword ptr [r11 - 0x48], xmm0
0000000142cc485e  f30f104250           movss    xmm0, dword ptr [rdx + 0x50]
0000000142cc4863  498943a8             mov      qword ptr [r11 - 0x58], rax
0000000142cc4867  8b4230               mov      eax, dword ptr [rdx + 0x30]
0000000142cc486a  89442478             mov      dword ptr [rsp + 0x78], eax
0000000142cc486e  0fb64270             movzx    eax, byte ptr [rdx + 0x70]
0000000142cc4872  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc4877  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc487b  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cc4880  4881c1b0010000       add      rcx, 0x1b0
0000000142cc4887  4c894c2428           mov      qword ptr [rsp + 0x28], r9
0000000142cc488c  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc4890  6645894be8           mov      word ptr [r11 - 0x18], r9w
0000000142cc4895  49c1e930             shr      r9, 0x30
0000000142cc4899  410f1143c8           movups   xmmword ptr [r11 - 0x38], xmm0
0000000142cc489e  c644243000           mov      byte ptr [rsp + 0x30], 0
0000000142cc48a3  410f114bd8           movups   xmmword ptr [r11 - 0x28], xmm1
0000000142cc48a8  418843ea             mov      byte ptr [r11 - 0x16], al
0000000142cc48ac  e8cf8fffff           call     0x142cbd880
0000000142cc48b1  0fb6442430           movzx    eax, byte ptr [rsp + 0x30]
0000000142cc48b6  4881c4c8000000       add      rsp, 0xc8
0000000142cc48bd  c3                   ret      
0000000142cc48be  32c0                 xor      al, al
0000000142cc48c0  4881c4c8000000       add      rsp, 0xc8
0000000142cc48c7  c3                   ret      
