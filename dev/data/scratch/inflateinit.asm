000142525020  mov      r9d, r8d
000142525023  mov      r8, rdx
000142525026  mov      edx, 0xf
00014252502b  jmp      0x142524d90
000142525030  mov      qword ptr [rsp + 0x20], rbx
000142525035  push     rbp
000142525036  push     rsi
000142525037  push     r14
000142525039  sub      rsp, 0x20
00014252503d  mov      rbx, qword ptr [rcx + 0x28]
000142525041  mov      rsi, rdx
000142525044  mov      ebp, r8d
000142525047  mov      r10, rcx
00014252504a  mov      r9, qword ptr [rbx + 0x40]
00014252504e  test     r9, r9
000142525051  jne      0x14252508d
000142525053  mov      ecx, dword ptr [rbx + 0x30]
000142525056  mov      edx, 1
00014252505b  mov      r9, qword ptr [r10 + 0x30]
00014252505f  mov      r8d, 1
000142525065  shl      edx, cl
000142525067  mov      rcx, qword ptr [r10 + 0x40]
00014252506b  call     r9
00014252506e  mov      qword ptr [rbx + 0x40], rax
000142525072  mov      r9, rax
000142525075  test     rax, rax
000142525078  jne      0x14252508d
00014252507a  mov      eax, 1
00014252507f  mov      rbx, qword ptr [rsp + 0x58]
000142525084  add      rsp, 0x20
000142525088  pop      r14
00014252508a  pop      rsi
00014252508b  pop      rbp
00014252508c  ret      
00014252508d  mov      qword ptr [rsp + 0x48], rdi
000142525092  mov      edi, dword ptr [rbx + 0x34]
000142525095  mov      qword ptr [rsp + 0x50], r15
00014252509a  xor      r15d, r15d
00014252509d  test     edi, edi
00014252509f  jne      0x1425250b2
0001425250a1  mov      ecx, dword ptr [rbx + 0x30]
0001425250a4  mov      edi, 1
0001425250a9  shl      edi, cl
0001425250ab  mov      dword ptr [rbx + 0x34], edi
0001425250ae  mov      qword ptr [rbx + 0x38], r15
0001425250b2  cmp      ebp, edi
0001425250b4  jb       0x1425250d0
0001425250b6  mov      r8d, edi
0001425250b9  mov      rcx, r9
0001425250bc  sub      rsi, r8
0001425250bf  mov      rdx, rsi
0001425250c2  call     0x142efe2b0
0001425250c7  mov      eax, dword ptr [rbx + 0x34]
0001425250ca  mov      dword ptr [rbx + 0x3c], r15d
0001425250ce  jmp      0x142525125
0001425250d0  mov      ecx, dword ptr [rbx + 0x3c]
0001425250d3  mov      rdx, rsi
0001425250d6  sub      edi, ecx
0001425250d8  cmp      edi, ebp
0001425250da  cmova    edi, ebp
0001425250dd  sub      rdx, rbp
0001425250e0  mov      r8d, edi
0001425250e3  add      rcx, r9
0001425250e6  call     0x142efe2b0
0001425250eb  sub      ebp, edi
0001425250ed  je       0x142525109
0001425250ef  mov      rcx, qword ptr [rbx + 0x40]
0001425250f3  mov      r8d, ebp
0001425250f6  sub      rsi, r8
0001425250f9  mov      rdx, rsi
0001425250fc  call     0x142efe2b0
000142525101  mov      eax, dword ptr [rbx + 0x34]
000142525104  mov      dword ptr [rbx + 0x3c], ebp
000142525107  jmp      0x142525125
000142525109  mov      ecx, dword ptr [rbx + 0x3c]
00014252510c  mov      edx, dword ptr [rbx + 0x34]
00014252510f  add      ecx, edi
000142525111  mov      dword ptr [rbx + 0x3c], ecx
000142525114  cmp      ecx, edx
000142525116  jne      0x14252511c
000142525118  mov      dword ptr [rbx + 0x3c], r15d
00014252511c  mov      eax, dword ptr [rbx + 0x38]
00014252511f  cmp      eax, edx
000142525121  jae      0x142525128
000142525123  add      eax, edi
000142525125  mov      dword ptr [rbx + 0x38], eax
000142525128  mov      r15, qword ptr [rsp + 0x50]
00014252512d  xor      eax, eax
00014252512f  mov      rdi, qword ptr [rsp + 0x48]
000142525134  mov      rbx, qword ptr [rsp + 0x58]
000142525139  add      rsp, 0x20
00014252513d  pop      r14
00014252513f  pop      rsi
000142525140  pop      rbp
000142525141  ret      
000142525142  int3     
000142525143  int3     
000142525144  int3     
000142525145  int3     
000142525146  int3     
000142525147  int3     
000142525148  int3     
000142525149  int3     
00014252514a  int3     
00014252514b  int3     
00014252514c  int3     
00014252514d  int3     
00014252514e  int3     
00014252514f  int3     
000142525150  mov      dword ptr [rsp + 0x10], edx
000142525154  push     rbx
000142525155  push     rbp
000142525156  push     rdi
000142525157  push     r12
000142525159  push     r15
00014252515b  sub      rsp, 0x40
00014252515f  mov      eax, dword ptr [rcx + 0x18]
000142525162  mov      rbx, rcx
000142525165  mov      r9d, dword ptr [rcx + 0x44]
000142525169  add      eax, -5
00014252516c  cmp      eax, r9d
00014252516f  mov      qword ptr [rsp + 0x38], rsi
000142525174  mov      qword ptr [rsp + 0x30], r13
000142525179  mov      edi, edx
00014252517b  cmovbe   r9d, eax
00014252517f  mov      qword ptr [rsp + 0x28], r14
000142525184  mov      rax, qword ptr [rcx]
000142525187  xor      r12d, r12d
00014252518a  mov      dword ptr [rsp + 0x70], r9d
00014252518f  mov      r15d, 0xffff
000142525195  mov      ecx, dword ptr [rax + 8]
000142525198  mov      dword ptr [rsp + 0x80], ecx
00014252519f  nop      
