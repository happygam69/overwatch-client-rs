0001424d8030  push     rbx
0001424d8032  sub      rsp, 0x20
0001424d8036  xorps    xmm0, xmm0
0001424d8039  lea      rdx, [rip + 0xaacd04]
0001424d8040  movups   xmmword ptr [rcx], xmm0
0001424d8043  xor      eax, eax
0001424d8045  mov      r8d, 0x58
0001424d804b  movups   xmmword ptr [rcx + 0x10], xmm0
0001424d804f  mov      rbx, rcx
0001424d8052  movups   xmmword ptr [rcx + 0x20], xmm0
0001424d8056  movups   xmmword ptr [rcx + 0x30], xmm0
0001424d805a  movups   xmmword ptr [rcx + 0x40], xmm0
0001424d805e  mov      qword ptr [rcx + 0x50], rax
0001424d8062  lea      rax, [rip - 0x629]
0001424d8069  mov      qword ptr [rcx + 0x30], rax
0001424d806d  lea      rax, [rip - 0x5f4]
0001424d8074  mov      qword ptr [rcx + 0x38], rax
0001424d8078  call     0x142525020
0001424d807d  mov      ecx, eax
0001424d807f  test     eax, eax
0001424d8081  jne      0x1424d808d
0001424d8083  or       dword ptr [rbx + 0x50], 1
0001424d8087  add      rsp, 0x20
0001424d808b  pop      rbx
0001424d808c  ret      
0001424d808d  cmp      ecx, -2
0001424d8090  mov      eax, 1
0001424d8095  mov      edx, 3
0001424d809a  cmove    eax, edx
0001424d809d  add      rsp, 0x20
0001424d80a1  pop      rbx
0001424d80a2  ret      
0001424d80a3  int3     
0001424d80a4  int3     
0001424d80a5  int3     
0001424d80a6  int3     
0001424d80a7  int3     
0001424d80a8  int3     
0001424d80a9  int3     
0001424d80aa  int3     
0001424d80ab  int3     
0001424d80ac  int3     
0001424d80ad  int3     
0001424d80ae  int3     
0001424d80af  int3     
0001424d80b0  push     rbp
0001424d80b2  push     rbx
0001424d80b3  push     rdi
0001424d80b4  push     r13
0001424d80b6  push     r14
0001424d80b8  push     r15
0001424d80ba  lea      rbp, [rsp - 0xfd8]
0001424d80c2  mov      eax, 0x10d8
0001424d80c7  call     0x1426c3ce0
0001424d80cc  sub      rsp, rax
0001424d80cf  mov      rax, qword ptr [rip + 0x15ede6a]
0001424d80d6  xor      rax, rsp
0001424d80d9  mov      qword ptr [rbp + 0xfb0], rax
0001424d80e0  movzx    edi, byte ptr [rbp + 0x1030]
0001424d80e7  mov      r13, rcx
0001424d80ea  mov      rcx, qword ptr [rbp + 0x1040]
0001424d80f1  mov      r14d, r9d
0001424d80f4  mov      rbx, r8
0001424d80f7  mov      r15d, edx
0001424d80fa  test     dil, dil
0001424d80fd  je       0x1424d8112
0001424d80ff  cmp      r9d, 2
0001424d8103  jb       0x1424d810b
0001424d8105  cmp      byte ptr [r8], 0x5a
0001424d8109  je       0x1424d8112
0001424d810b  mov      al, 8
0001424d810d  jmp      0x1424d82e8
0001424d8112  test     rcx, rcx
0001424d8115  je       0x1424d813d
0001424d8117  mov      rax, qword ptr [rcx]
0001424d811a  lea      rdx, [rsp + 0x30]
0001424d811f  mov      qword ptr [rsp + 0x28], rdx
0001424d8124  mov      r9, rbx
0001424d8127  mov      rdx, r13
0001424d812a  mov      dword ptr [rsp + 0x20], r14d
0001424d812f  mov      r8d, r15d
0001424d8132  call     qword ptr [rax + 8]
0001424d8135  test     al, al
0001424d8137  je       0x1424d82e8
0001424d813d  xorps    xmm0, xmm0
0001424d8140  lea      rdx, [rip + 0xaacbfd]
0001424d8147  xor      eax, eax
0001424d8149  lea      rcx, [rsp + 0x40]
0001424d814e  mov      qword ptr [rbp - 0x70], rax
0001424d8152  mov      r8d, 0x58
0001424d8158  movups   xmmword ptr [rsp + 0x70], xmm0
0001424d815d  lea      rax, [rip - 0x724]
0001424d8164  mov      qword ptr [rsp + 0x70], rax
0001424d8169  lea      rax, [rip - 0x6f0]
0001424d8170  movups   xmmword ptr [rbp - 0x80], xmm0
0001424d8174  mov      qword ptr [rsp + 0x78], rax
0001424d8179  movups   xmmword ptr [rsp + 0x40], xmm0
0001424d817e  mov      qword ptr [rbp - 0x80], 0
0001424d8186  movups   xmmword ptr [rsp + 0x50], xmm0
0001424d818b  movups   xmmword ptr [rsp + 0x60], xmm0
0001424d8190  call     0x142525020
0001424d8195  mov      ecx, eax
0001424d8197  test     eax, eax
0001424d8199  jne      0x1424d82cf
0001424d819f  or       dword ptr [rbp - 0x70], 1
0001424d81a3  lea      rcx, [rbx + rdi]
0001424d81a7  sub      r14d, edi
0001424d81aa  mov      qword ptr [rsp + 0x10d0], rsi
0001424d81b2  mov      qword ptr [rsp + 0x10c8], r12
0001424d81ba  mov      qword ptr [rbp - 0x60], rcx
0001424d81be  cmp      byte ptr [rbp + 0x1038], al
0001424d81c4  je       0x1424d826e
0001424d81ca  xor      edi, edi
0001424d81cc  xor      r12d, r12d
0001424d81cf  mov      edx, 0x1000
0001424d81d4  cmp      edi, r15d
0001424d81d7  jb       0x1424d81e2
0001424d81d9  cmp      r12d, r14d
0001424d81dc  jae      0x1424d8291
0001424d81e2  test     eax, eax
0001424d81e4  jne      0x1424d8291
0001424d81ea  mov      ebx, r15d
0001424d81ed  mov      eax, r12d
0001424d81f0  sub      ebx, edi
0001424d81f2  cmp      ebx, edx
0001424d81f4  cmova    ebx, edx
0001424d81f7  add      rax, rcx
0001424d81fa  mov      qword ptr [rsp + 0x40], rax
