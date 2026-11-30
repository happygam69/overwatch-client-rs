; 0x142cc3d90..0x142cc3e97 linear .pdata disassembly
0000000142cc3d90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cc3d95  57                   push     rdi
0000000142cc3d96  4883ec20             sub      rsp, 0x20
0000000142cc3d9a  b8ff3f0000           mov      eax, 0x3fff
0000000142cc3d9f  663bc1               cmp      ax, cx
0000000142cc3da2  0f86dd000000         jbe      0x142cc3e85
0000000142cc3da8  488b0511ce5d01       mov      rax, qword ptr [rip + 0x15dce11]
0000000142cc3daf  0fb7f9               movzx    edi, cx
0000000142cc3db2  488b0cf8             mov      rcx, qword ptr [rax + rdi*8]
0000000142cc3db6  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc3dc0  483bc8               cmp      rcx, rax
0000000142cc3dc3  0f84bc000000         je       0x142cc3e85
0000000142cc3dc9  0f280dc0f43b00       movaps   xmm1, xmmword ptr [rip + 0x3bf4c0]
0000000142cc3dd0  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cc3dd3  0f54c1               andps    xmm0, xmm1
0000000142cc3dd6  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cc3dda  0f50c0               movmskps eax, xmm0
0000000142cc3ddd  a807                 test     al, 7
0000000142cc3ddf  0f85a0000000         jne      0x142cc3e85
0000000142cc3de5  0f105210             movups   xmm2, xmmword ptr [rdx + 0x10]
0000000142cc3de9  0f28c2               movaps   xmm0, xmm2
0000000142cc3dec  0f54c1               andps    xmm0, xmm1
0000000142cc3def  0fc2c100             cmpeqps  xmm0, xmm1
0000000142cc3df3  0f50c0               movmskps eax, xmm0
0000000142cc3df6  85c0                 test     eax, eax
0000000142cc3df8  0f8587000000         jne      0x142cc3e85
0000000142cc3dfe  0f59d2               mulps    xmm2, xmm2
0000000142cc3e01  0f28ca               movaps   xmm1, xmm2
0000000142cc3e04  0fc6cab1             shufps   xmm1, xmm2, 0xb1
0000000142cc3e08  0f58ca               addps    xmm1, xmm2
0000000142cc3e0b  0f28c1               movaps   xmm0, xmm1
0000000142cc3e0e  0fc6c14e             shufps   xmm0, xmm1, 0x4e
0000000142cc3e12  0f58c1               addps    xmm0, xmm1
0000000142cc3e15  0f2f05fcc94400       comiss   xmm0, dword ptr [rip + 0x44c9fc]
0000000142cc3e1c  7667                 jbe      0x142cc3e85
0000000142cc3e1e  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc3e28  48bbb25f4dd4889b26b3 movabs   rbx, 0xb3269b88d44d5fb2
0000000142cc3e32  4803d9               add      rbx, rcx
0000000142cc3e35  4833d8               xor      rbx, rax
0000000142cc3e38  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000142cc3e3e  90                   nop      
0000000142cc3e3f  85c0                 test     eax, eax
0000000142cc3e41  7542                 jne      0x142cc3e85
0000000142cc3e43  488bcb               mov      rcx, rbx
0000000142cc3e46  e8d5c0ffff           call     0x142cbff20
0000000142cc3e4b  448bc0               mov      r8d, eax
0000000142cc3e4e  83f8ff               cmp      eax, -1
0000000142cc3e51  7432                 je       0x142cc3e85
0000000142cc3e53  4963c8               movsxd   rcx, r8d
0000000142cc3e56  4869d1c0010000       imul     rdx, rcx, 0x1c0
0000000142cc3e5d  488b8b88020000       mov      rcx, qword ptr [rbx + 0x288]
0000000142cc3e64  48c1e710             shl      rdi, 0x10
0000000142cc3e68  0fb7840a98010000     movzx    eax, word ptr [rdx + rcx + 0x198]
0000000142cc3e70  480bc7               or       rax, rdi
0000000142cc3e73  48c1e020             shl      rax, 0x20
0000000142cc3e77  490bc0               or       rax, r8
0000000142cc3e7a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc3e7f  4883c420             add      rsp, 0x20
0000000142cc3e83  5f                   pop      rdi
0000000142cc3e84  c3                   ret      
0000000142cc3e85  488b058c8c9200       mov      rax, qword ptr [rip + 0x928c8c]
0000000142cc3e8c  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc3e91  4883c420             add      rsp, 0x20
0000000142cc3e95  5f                   pop      rdi
0000000142cc3e96  c3                   ret      
