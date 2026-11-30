; 0x1423882a0..0x1423883cf linear .pdata disassembly
00000001423882a0  48896c2420           mov      qword ptr [rsp + 0x20], rbp
00000001423882a5  56                   push     rsi
00000001423882a6  4156                 push     r14
00000001423882a8  4157                 push     r15
00000001423882aa  4883ec20             sub      rsp, 0x20
00000001423882ae  8b6924               mov      ebp, dword ptr [rcx + 0x24]
00000001423882b1  488bf1               mov      rsi, rcx
00000001423882b4  8b4128               mov      eax, dword ptr [rcx + 0x28]
00000001423882b7  448bfa               mov      r15d, edx
00000001423882ba  3be8                 cmp      ebp, eax
00000001423882bc  0f85cd000000         jne      0x14238838f
00000001423882c2  48833900             cmp      qword ptr [rcx], 0
00000001423882c6  48895c2440           mov      qword ptr [rsp + 0x40], rbx
00000001423882cb  48897c2448           mov      qword ptr [rsp + 0x48], rdi
00000001423882d0  4c89642450           mov      qword ptr [rsp + 0x50], r12
00000001423882d5  448d2400             lea      r12d, [rax + rax]
00000001423882d9  7508                 jne      0x1423882e3
00000001423882db  8b5120               mov      edx, dword ptr [rcx + 0x20]
00000001423882de  e85d010000           call     0x142388440
00000001423882e3  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
00000001423882e7  b808000000           mov      eax, 8
00000001423882ec  443be0               cmp      r12d, eax
00000001423882ef  41b810000000         mov      r8d, 0x10
00000001423882f5  440f42e0             cmovb    r12d, eax
00000001423882f9  488b01               mov      rax, qword ptr [rcx]
00000001423882fc  4b8d1464             lea      rdx, [r12 + r12*2]
0000000142388300  48c1e203             shl      rdx, 3
0000000142388304  ff5018               call     qword ptr [rax + 0x18]
0000000142388307  8b4e24               mov      ecx, dword ptr [rsi + 0x24]
000000014238830a  488b5608             mov      rdx, qword ptr [rsi + 8]
000000014238830e  4c8d0449             lea      r8, [rcx + rcx*2]
0000000142388312  488bc8               mov      rcx, rax
0000000142388315  49c1e003             shl      r8, 3
0000000142388319  e8925fb700           call     0x142efe2b0
000000014238831e  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
0000000142388322  4a8d14a500000000     lea      rdx, [r12*4]
000000014238832a  488bf8               mov      rdi, rax
000000014238832d  4c8b01               mov      r8, qword ptr [rcx]
0000000142388330  4d8b4818             mov      r9, qword ptr [r8 + 0x18]
0000000142388334  41b804000000         mov      r8d, 4
000000014238833a  41ffd1               call     r9
000000014238833d  448b4624             mov      r8d, dword ptr [rsi + 0x24]
0000000142388341  488bc8               mov      rcx, rax
0000000142388344  488b5610             mov      rdx, qword ptr [rsi + 0x10]
0000000142388348  488bd8               mov      rbx, rax
000000014238834b  49c1e002             shl      r8, 2
000000014238834f  e85c5fb700           call     0x142efe2b0
0000000142388354  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
0000000142388358  488b11               mov      rdx, qword ptr [rcx]
000000014238835b  4c8b4230             mov      r8, qword ptr [rdx + 0x30]
000000014238835f  488b5608             mov      rdx, qword ptr [rsi + 8]
0000000142388363  41ffd0               call     r8
0000000142388366  488b4e18             mov      rcx, qword ptr [rsi + 0x18]
000000014238836a  488b5610             mov      rdx, qword ptr [rsi + 0x10]
000000014238836e  488b01               mov      rax, qword ptr [rcx]
0000000142388371  ff5030               call     qword ptr [rax + 0x30]
0000000142388374  48897e08             mov      qword ptr [rsi + 8], rdi
0000000142388378  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
000000014238837d  48895e10             mov      qword ptr [rsi + 0x10], rbx
0000000142388381  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142388386  44896628             mov      dword ptr [rsi + 0x28], r12d
000000014238838a  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
000000014238838f  488b06               mov      rax, qword ptr [rsi]
0000000142388392  4a8d14bd00000000     lea      rdx, [r15*4]
000000014238839a  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
000000014238839e  8b0402               mov      eax, dword ptr [rdx + rax]
00000001423883a1  8904a9               mov      dword ptr [rcx + rbp*4], eax
00000001423883a4  488d0c6d00000000     lea      rcx, [rbp*2]
00000001423883ac  488b06               mov      rax, qword ptr [rsi]
00000001423883af  892c02               mov      dword ptr [rdx + rax], ebp
00000001423883b2  ff4624               inc      dword ptr [rsi + 0x24]
00000001423883b5  488b4608             mov      rax, qword ptr [rsi + 8]
00000001423883b9  4803cd               add      rcx, rbp
00000001423883bc  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
00000001423883c1  488d04c8             lea      rax, [rax + rcx*8]
00000001423883c5  4883c420             add      rsp, 0x20
00000001423883c9  415f                 pop      r15
00000001423883cb  415e                 pop      r14
00000001423883cd  5e                   pop      rsi
00000001423883ce  c3                   ret      
