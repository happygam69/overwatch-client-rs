000142527e70  mov      r8d, r8d
000142527e73  jmp      0x142527e80
000142527e78  int3     
000142527e79  int3     
000142527e7a  int3     
000142527e7b  int3     
000142527e7c  int3     
000142527e7d  int3     
000142527e7e  int3     
000142527e7f  int3     
000142527e80  sub      rsp, 0x58
000142527e84  mov      r11, r8
000142527e87  mov      r10d, ecx
000142527e8a  shr      r10d, 0x10
000142527e8e  mov      r9, rdx
000142527e91  mov      dword ptr [rsp + 0x60], r10d
000142527e96  movzx    r8d, cx
000142527e9a  cmp      r11, 1
000142527e9e  jne      0x142527ed3
000142527ea0  movzx    ecx, byte ptr [rdx]
000142527ea3  add      ecx, r8d
000142527ea6  cmp      ecx, 0xfff1
000142527eac  lea      edx, [rcx - 0xfff1]
000142527eb2  cmovb    edx, ecx
000142527eb5  lea      eax, [rdx + r10]
000142527eb9  cmp      eax, 0xfff1
000142527ebe  lea      ecx, [rax - 0xfff1]
000142527ec4  cmovb    ecx, eax
000142527ec7  shl      ecx, 0x10
000142527eca  or       ecx, edx
000142527ecc  mov      eax, ecx
000142527ece  add      rsp, 0x58
000142527ed2  ret      
000142527ed3  test     rdx, rdx
000142527ed6  jne      0x142527ee2
000142527ed8  mov      eax, 1
000142527edd  add      rsp, 0x58
000142527ee1  ret      
000142527ee2  cmp      r11, 0x10
000142527ee6  jae      0x142527f31
000142527ee8  test     r11, r11
000142527eeb  je       0x142527f04
000142527eed  nop      dword ptr [rax]
000142527ef0  movzx    eax, byte ptr [r9]
000142527ef4  lea      r9, [r9 + 1]
000142527ef8  add      r8d, eax
000142527efb  add      r10d, r8d
000142527efe  sub      r11, 1
000142527f02  jne      0x142527ef0
000142527f04  cmp      r8d, 0xfff1
000142527f0b  lea      ecx, [r8 - 0xfff1]
000142527f12  mov      eax, 0x80078071
000142527f17  cmovb    ecx, r8d
000142527f1b  mul      r10d
000142527f1e  shr      edx, 0xf
000142527f21  imul     eax, edx, 0xf
000142527f24  add      eax, r10d
000142527f27  shl      eax, 0x10
000142527f2a  or       eax, ecx
000142527f2c  add      rsp, 0x58
000142527f30  ret      
000142527f31  mov      qword ptr [rsp + 0x68], rbx
000142527f36  mov      qword ptr [rsp + 0x50], rbp
000142527f3b  mov      qword ptr [rsp + 0x48], rsi
000142527f40  mov      qword ptr [rsp + 0x40], rdi
000142527f45  mov      qword ptr [rsp + 0x38], r12
000142527f4a  mov      qword ptr [rsp + 0x30], r13
000142527f4f  mov      qword ptr [rsp + 0x28], r14
000142527f54  mov      qword ptr [rsp + 0x20], r15
000142527f59  cmp      r11, 0x15b0
000142527f60  jb       0x1425280d1
000142527f66  mov      rcx, r11
000142527f69  movabs   rax, 0x79baa6bb6398b6f7
000142527f73  mul      r11
000142527f76  sub      rcx, rdx
000142527f79  shr      rcx, 1
000142527f7c  add      rcx, rdx
000142527f7f  shr      rcx, 0xc
000142527f83  imul     rax, rcx, -0x15b0
000142527f8a  mov      qword ptr [rsp + 0x10], rcx
000142527f8f  add      r11, rax
000142527f92  mov      qword ptr [rsp + 0x70], r11
000142527f97  nop      word ptr [rax + rax]
000142527fa0  mov      dword ptr [rsp], 0x15b
000142527fa7  nop      word ptr [rax + rax]
000142527fb0  movzx    eax, byte ptr [r9 + 1]
000142527fb5  movzx    ecx, byte ptr [r9]
000142527fb9  movzx    r13d, byte ptr [r9 + 2]
000142527fbe  add      ecx, r8d
000142527fc1  movzx    r12d, byte ptr [r9 + 3]
000142527fc6  movzx    r15d, byte ptr [r9 + 4]
000142527fcb  movzx    r14d, byte ptr [r9 + 5]
000142527fd0  movzx    ebp, byte ptr [r9 + 6]
000142527fd5  movzx    esi, byte ptr [r9 + 7]
000142527fda  movzx    edi, byte ptr [r9 + 8]
000142527fdf  movzx    ebx, byte ptr [r9 + 9]
000142527fe4  movzx    r11d, byte ptr [r9 + 0xa]
000142527fe9  movzx    r10d, byte ptr [r9 + 0xb]
000142527fee  movzx    r8d, byte ptr [r9 + 0xc]
000142527ff3  movzx    edx, byte ptr [r9 + 0xd]
000142527ff8  mov      dword ptr [rsp + 8], ecx
000142527ffc  add      ecx, eax
000142527ffe  movzx    eax, byte ptr [r9 + 0xf]
000142528003  add      r13d, ecx
000142528006  add      r12d, r13d
000142528009  mov      dword ptr [rsp + 4], ecx
00014252800d  movzx    ecx, byte ptr [r9 + 0xe]
000142528012  add      r15d, r12d
000142528015  add      r14d, r15d
000142528018  add      r9, 0x10
00014252801c  add      ebp, r14d
00014252801f  add      esi, ebp
000142528021  add      edi, esi
000142528023  add      ebx, edi
000142528025  add      r11d, ebx
000142528028  add      r10d, r11d
00014252802b  add      r8d, r10d
00014252802e  add      edx, r8d
000142528031  add      ecx, edx
000142528033  add      eax, ecx
000142528035  mov      dword ptr [rsp + 0x78], eax
000142528039  lea      eax, [rcx + rdx]
00014252803c  add      eax, r8d
00014252803f  mov      r8d, dword ptr [rsp + 0x78]
000142528044  add      eax, r10d
000142528047  mov      r10d, dword ptr [rsp + 0x60]
00014252804c  add      eax, r11d
00014252804f  add      eax, ebx
000142528051  add      eax, edi
000142528053  add      eax, esi
000142528055  add      eax, ebp
000142528057  add      eax, r14d
00014252805a  add      eax, r15d
00014252805d  add      eax, r12d
000142528060  add      eax, r13d
000142528063  add      eax, dword ptr [rsp + 4]
000142528067  add      eax, dword ptr [rsp + 8]
00014252806b  add      eax, r8d
00014252806e  add      r10d, eax
000142528071  add      dword ptr [rsp], -1
000142528075  mov      dword ptr [rsp + 0x60], r10d
00014252807a  jne      0x142527fb0
000142528080  mov      eax, 0x80078071
000142528085  mul      r8d
000142528088  shr      edx, 0xf
00014252808b  imul     eax, edx, 0xffff000f
000142528091  add      r8d, eax
000142528094  mov      eax, 0x80078071
000142528099  mul      r10d
00014252809c  shr      edx, 0xf
00014252809f  imul     eax, edx, 0xffff000f
0001425280a5  add      r10d, eax
0001425280a8  sub      qword ptr [rsp + 0x10], 1
0001425280ae  mov      dword ptr [rsp + 0x60], r10d
0001425280b3  jne      0x142527fa0
0001425280b9  mov      r11, qword ptr [rsp + 0x70]
0001425280be  test     r11, r11
0001425280c1  je       0x14252820c
0001425280c7  cmp      r11, 0x10
0001425280cb  jb       0x1425281d0
0001425280d1  mov      rax, r11
0001425280d4  shr      rax, 4
0001425280d8  mov      qword ptr [rsp + 0x10], rax
0001425280dd  imul     rax, rax, -0x10
0001425280e1  add      r11, rax
0001425280e4  mov      qword ptr [rsp + 0x70], r11
0001425280e9  nop      dword ptr [rax]
0001425280f0  movzx    eax, byte ptr [r9 + 1]
0001425280f5  movzx    ecx, byte ptr [r9]
0001425280f9  movzx    r12d, byte ptr [r9 + 2]
0001425280fe  add      ecx, r8d
000142528101  movzx    r14d, byte ptr [r9 + 3]
000142528106  movzx    esi, byte ptr [r9 + 4]
00014252810b  movzx    ebx, byte ptr [r9 + 5]
000142528110  movzx    r10d, byte ptr [r9 + 6]
000142528115  movzx    edx, byte ptr [r9 + 7]
00014252811a  movzx    r13d, byte ptr [r9 + 9]
00014252811f  movzx    r15d, byte ptr [r9 + 0xa]
000142528124  movzx    ebp, byte ptr [r9 + 0xb]
000142528129  movzx    edi, byte ptr [r9 + 0xc]
00014252812e  movzx    r11d, byte ptr [r9 + 0xd]
000142528133  movzx    r8d, byte ptr [r9 + 0xe]
000142528138  mov      dword ptr [rsp + 4], ecx
00014252813c  add      ecx, eax
00014252813e  movzx    eax, byte ptr [r9 + 0xf]
000142528143  add      r12d, ecx
000142528146  add      r14d, r12d
000142528149  mov      dword ptr [rsp + 8], ecx
00014252814d  movzx    ecx, byte ptr [r9 + 8]
000142528152  add      esi, r14d
000142528155  add      ebx, esi
000142528157  add      r9, 0x10
00014252815b  add      r10d, ebx
00014252815e  add      edx, r10d
000142528161  add      ecx, edx
000142528163  add      r13d, ecx
000142528166  add      r15d, r13d
000142528169  add      ebp, r15d
00014252816c  add      edi, ebp
00014252816e  add      r11d, edi
000142528171  add      r8d, r11d
000142528174  add      eax, r8d
000142528177  mov      dword ptr [rsp + 0x78], eax
00014252817b  lea      eax, [rcx + rdx]
00014252817e  add      eax, r10d
000142528181  mov      r10d, dword ptr [rsp + 0x60]
000142528186  add      eax, ebx
000142528188  add      eax, esi
00014252818a  add      eax, r14d
00014252818d  add      eax, r12d
000142528190  add      eax, dword ptr [rsp + 8]
000142528194  add      eax, dword ptr [rsp + 4]
000142528198  add      eax, r8d
00014252819b  mov      r8d, dword ptr [rsp + 0x78]
0001425281a0  add      eax, r11d
0001425281a3  add      eax, edi
0001425281a5  add      eax, ebp
0001425281a7  add      eax, r15d
0001425281aa  add      eax, r13d
0001425281ad  add      eax, r8d
0001425281b0  add      r10d, eax
0001425281b3  sub      qword ptr [rsp + 0x10], 1
0001425281b9  mov      dword ptr [rsp + 0x60], r10d
0001425281be  jne      0x1425280f0
0001425281c4  mov      r11, qword ptr [rsp + 0x70]
0001425281c9  test     r11, r11
0001425281cc  je       0x1425281e4
0001425281ce  nop      
0001425281d0  movzx    eax, byte ptr [r9]
0001425281d4  lea      r9, [r9 + 1]
0001425281d8  add      r8d, eax
0001425281db  add      r10d, r8d
0001425281de  sub      r11, 1
0001425281e2  jne      0x1425281d0
0001425281e4  mov      eax, 0x80078071
0001425281e9  mul      r8d
0001425281ec  mov      eax, 0x80078071
0001425281f1  shr      edx, 0xf
0001425281f4  imul     ecx, edx, 0xffff000f
0001425281fa  mul      r10d
0001425281fd  add      r8d, ecx
000142528200  shr      edx, 0xf
000142528203  imul     ecx, edx, 0xffff000f
000142528209  add      r10d, ecx
00014252820c  mov      r15, qword ptr [rsp + 0x20]
000142528211  mov      r14, qword ptr [rsp + 0x28]
000142528216  mov      r13, qword ptr [rsp + 0x30]
00014252821b  mov      r12, qword ptr [rsp + 0x38]
000142528220  mov      rdi, qword ptr [rsp + 0x40]
000142528225  mov      rsi, qword ptr [rsp + 0x48]
00014252822a  mov      rbp, qword ptr [rsp + 0x50]
00014252822f  mov      rbx, qword ptr [rsp + 0x68]
000142528234  shl      r10d, 0x10
000142528238  or       r10d, r8d
00014252823b  mov      eax, r10d
00014252823e  add      rsp, 0x58
000142528242  ret      
000142528243  int3     
000142528244  int3     
000142528245  int3     
000142528246  int3     
000142528247  int3     
000142528248  int3     
000142528249  int3     
00014252824a  int3     
00014252824b  int3     
00014252824c  int3     
00014252824d  int3     
00014252824e  int3     
00014252824f  int3     
