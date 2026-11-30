; 0x140654260..0x140654415 linear .pdata disassembly
0000000140654260  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000140654265  56                   push     rsi
0000000140654266  57                   push     rdi
0000000140654267  4157                 push     r15
0000000140654269  4883ec20             sub      rsp, 0x20
000000014065426d  488b19               mov      rbx, qword ptr [rcx]
0000000140654270  498bf8               mov      rdi, r8
0000000140654273  4c63fa               movsxd   r15, edx
0000000140654276  488bf1               mov      rsi, rcx
0000000140654279  443b7908             cmp      r15d, dword ptr [rcx + 8]
000000014065427d  7f3f                 jg       0x1406542be
000000014065427f  4d8bc7               mov      r8, r15
0000000140654282  85d2                 test     edx, edx
0000000140654284  7424                 je       0x1406542aa
0000000140654286  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140654290  488bc7               mov      rax, rdi
0000000140654293  488bcb               mov      rcx, rbx
0000000140654296  4883c710             add      rdi, 0x10
000000014065429a  4883c310             add      rbx, 0x10
000000014065429e  0f1000               movups   xmm0, xmmword ptr [rax]
00000001406542a1  0f1101               movups   xmmword ptr [rcx], xmm0
00000001406542a4  4983e801             sub      r8, 1
00000001406542a8  75e6                 jne      0x140654290
00000001406542aa  44897e08             mov      dword ptr [rsi + 8], r15d
00000001406542ae  b001                 mov      al, 1
00000001406542b0  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
00000001406542b5  4883c420             add      rsp, 0x20
00000001406542b9  415f                 pop      r15
00000001406542bb  5f                   pop      rdi
00000001406542bc  5e                   pop      rsi
00000001406542bd  c3                   ret      
00000001406542be  48896c2448           mov      qword ptr [rsp + 0x48], rbp
00000001406542c3  4c89742450           mov      qword ptr [rsp + 0x50], r14
00000001406542c8  448b710c             mov      r14d, dword ptr [rcx + 0xc]
00000001406542cc  438d2c36             lea      ebp, [r14 + r14]
00000001406542d0  41c1ee1f             shr      r14d, 0x1f
00000001406542d4  d1fd                 sar      ebp, 1
00000001406542d6  443bfd               cmp      r15d, ebp
00000001406542d9  7e47                 jle      0x140654322
00000001406542db  418bd7               mov      edx, r15d
00000001406542de  488d0d33da3a03       lea      rcx, [rip + 0x33ada33]
00000001406542e5  c1e204               shl      edx, 4
00000001406542e8  41b801000000         mov      r8d, 1
00000001406542ee  e89df15c01           call     0x141c23490
00000001406542f3  4533f6               xor      r14d, r14d
00000001406542f6  488bd8               mov      rbx, rax
00000001406542f9  4885c0               test     rax, rax
00000001406542fc  418bee               mov      ebp, r14d
00000001406542ff  410f45ef             cmovne   ebp, r15d
0000000140654303  751d                 jne      0x140654322
0000000140654305  448b760c             mov      r14d, dword ptr [rsi + 0xc]
0000000140654309  488b1e               mov      rbx, qword ptr [rsi]
000000014065430c  438d2c36             lea      ebp, [r14 + r14]
0000000140654310  41c1ee1f             shr      r14d, 0x1f
0000000140654314  d1fd                 sar      ebp, 1
0000000140654316  4885db               test     rbx, rbx
0000000140654319  7507                 jne      0x140654322
000000014065431b  32c0                 xor      al, al
000000014065431d  e9db000000           jmp      0x1406543fd
0000000140654322  4c8b06               mov      r8, qword ptr [rsi]
0000000140654325  493bd8               cmp      rbx, r8
0000000140654328  0f857b000000         jne      0x1406543a9
000000014065432e  48635608             movsxd   rdx, dword ptr [rsi + 8]
0000000140654332  4c8bcf               mov      r9, rdi
0000000140654335  4885d2               test     rdx, rdx
0000000140654338  7420                 je       0x14065435a
000000014065433a  660f1f440000         nop      word ptr [rax + rax]
0000000140654340  498bc1               mov      rax, r9
0000000140654343  498bc8               mov      rcx, r8
0000000140654346  4983c110             add      r9, 0x10
000000014065434a  4983c010             add      r8, 0x10
000000014065434e  0f1000               movups   xmm0, xmmword ptr [rax]
0000000140654351  0f1101               movups   xmmword ptr [rcx], xmm0
0000000140654354  4883ea01             sub      rdx, 1
0000000140654358  75e6                 jne      0x140654340
000000014065435a  48635608             movsxd   rdx, dword ptr [rsi + 8]
000000014065435e  418bc7               mov      eax, r15d
0000000140654361  4c8b06               mov      r8, qword ptr [rsi]
0000000140654364  2bc2                 sub      eax, edx
0000000140654366  488bca               mov      rcx, rdx
0000000140654369  48c1e104             shl      rcx, 4
000000014065436d  4c03c1               add      r8, rcx
0000000140654370  4c8d0c39             lea      r9, [rcx + rdi]
0000000140654374  4863c8               movsxd   rcx, eax
0000000140654377  48c1e104             shl      rcx, 4
000000014065437b  4903c8               add      rcx, r8
000000014065437e  4c3bc1               cmp      r8, rcx
0000000140654381  7465                 je       0x1406543e8
0000000140654383  0f1f4000             nop      dword ptr [rax]
0000000140654387  660f1f840000000000   nop      word ptr [rax + rax]
0000000140654390  498bc1               mov      rax, r9
0000000140654393  4983c110             add      r9, 0x10
0000000140654397  0f1000               movups   xmm0, xmmword ptr [rax]
000000014065439a  410f1100             movups   xmmword ptr [r8], xmm0
000000014065439e  4983c010             add      r8, 0x10
00000001406543a2  4c3bc1               cmp      r8, rcx
00000001406543a5  75e9                 jne      0x140654390
00000001406543a7  eb3f                 jmp      0x1406543e8
00000001406543a9  498bd7               mov      rdx, r15
00000001406543ac  488bc3               mov      rax, rbx
00000001406543af  48c1e204             shl      rdx, 4
00000001406543b3  4803d3               add      rdx, rbx
00000001406543b6  483bda               cmp      rbx, rdx
00000001406543b9  7415                 je       0x1406543d0
00000001406543bb  482bfb               sub      rdi, rbx
00000001406543be  6690                 nop      
00000001406543c0  0f100407             movups   xmm0, xmmword ptr [rdi + rax]
00000001406543c4  0f1100               movups   xmmword ptr [rax], xmm0
00000001406543c7  4883c010             add      rax, 0x10
00000001406543cb  483bc2               cmp      rax, rdx
00000001406543ce  75f0                 jne      0x1406543c0
00000001406543d0  837e0c00             cmp      dword ptr [rsi + 0xc], 0
00000001406543d4  7c0f                 jl       0x1406543e5
00000001406543d6  488b16               mov      rdx, qword ptr [rsi]
00000001406543d9  488d0d38d93a03       lea      rcx, [rip + 0x33ad938]
00000001406543e0  e8ab3df2ff           call     0x140578190
00000001406543e5  48891e               mov      qword ptr [rsi], rbx
00000001406543e8  41c1e61f             shl      r14d, 0x1f
00000001406543ec  0fbaf51f             btr      ebp, 0x1f
00000001406543f0  440bf5               or       r14d, ebp
00000001406543f3  44897e08             mov      dword ptr [rsi + 8], r15d
00000001406543f7  4489760c             mov      dword ptr [rsi + 0xc], r14d
00000001406543fb  b001                 mov      al, 1
00000001406543fd  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140654402  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000140654407  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
000000014065440c  4883c420             add      rsp, 0x20
0000000140654410  415f                 pop      r15
0000000140654412  5f                   pop      rdi
0000000140654413  5e                   pop      rsi
0000000140654414  c3                   ret      
