; 0x142cc48d0..0x142cc49d5 linear .pdata disassembly
0000000142cc48d0  4c8bdc               mov      r11, rsp
0000000142cc48d3  4881ecc8000000       sub      rsp, 0xc8
0000000142cc48da  b8ff3f0000           mov      eax, 0x3fff
0000000142cc48df  663bc1               cmp      ax, cx
0000000142cc48e2  0f86e3000000         jbe      0x142cc49cb
0000000142cc48e8  488b05d1c25d01       mov      rax, qword ptr [rip + 0x15dc2d1]
0000000142cc48ef  440fb7c9             movzx    r9d, cx
0000000142cc48f3  4a8b0cc8             mov      rcx, qword ptr [rax + r9*8]
0000000142cc48f7  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc4901  483bc8               cmp      rcx, rax
0000000142cc4904  0f84c1000000         je       0x142cc49cb
0000000142cc490a  4d8b4858             mov      r9, qword ptr [r8 + 0x58]
0000000142cc490e  48b8b25f4dd4889b26b3 movabs   rax, 0xb3269b88d44d5fb2
0000000142cc4918  410f1000             movups   xmm0, xmmword ptr [r8]
0000000142cc491c  4803c8               add      rcx, rax
0000000142cc491f  410f104810           movups   xmm1, xmmword ptr [r8 + 0x10]
0000000142cc4924  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc492e  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cc4933  4833c8               xor      rcx, rax
0000000142cc4936  498b4028             mov      rax, qword ptr [r8 + 0x28]
0000000142cc493a  f3410f104020         movss    xmm0, dword ptr [r8 + 0x20]
0000000142cc4940  0f294c2450           movaps   xmmword ptr [rsp + 0x50], xmm1
0000000142cc4945  f3410f104854         movss    xmm1, dword ptr [r8 + 0x54]
0000000142cc494b  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc494f  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cc4954  410f104040           movups   xmm0, xmmword ptr [r8 + 0x40]
0000000142cc4959  410f1143b8           movups   xmmword ptr [r11 - 0x48], xmm0
0000000142cc495e  f3410f104050         movss    xmm0, dword ptr [r8 + 0x50]
0000000142cc4964  498943a8             mov      qword ptr [r11 - 0x58], rax
0000000142cc4968  418b4030             mov      eax, dword ptr [r8 + 0x30]
0000000142cc496c  89442478             mov      dword ptr [rsp + 0x78], eax
0000000142cc4970  410fb64070           movzx    eax, byte ptr [r8 + 0x70]
0000000142cc4975  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cc497a  0fc6c000             shufps   xmm0, xmm0, 0
0000000142cc497e  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cc4983  4881c1b0010000       add      rcx, 0x1b0
0000000142cc498a  4c894c2428           mov      qword ptr [rsp + 0x28], r9
0000000142cc498f  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000142cc4994  488d542420           lea      rdx, [rsp + 0x20]
0000000142cc4999  0fc6c900             shufps   xmm1, xmm1, 0
0000000142cc499d  6645894be8           mov      word ptr [r11 - 0x18], r9w
0000000142cc49a2  49c1e930             shr      r9, 0x30
0000000142cc49a6  410f1143c8           movups   xmmword ptr [r11 - 0x38], xmm0
0000000142cc49ab  c644243800           mov      byte ptr [rsp + 0x38], 0
0000000142cc49b0  410f114bd8           movups   xmmword ptr [r11 - 0x28], xmm1
0000000142cc49b5  418843ea             mov      byte ptr [r11 - 0x16], al
0000000142cc49b9  e8a292ffff           call     0x142cbdc60
0000000142cc49be  0fb6442438           movzx    eax, byte ptr [rsp + 0x38]
0000000142cc49c3  4881c4c8000000       add      rsp, 0xc8
0000000142cc49ca  c3                   ret      
0000000142cc49cb  32c0                 xor      al, al
0000000142cc49cd  4881c4c8000000       add      rsp, 0xc8
0000000142cc49d4  c3                   ret      
