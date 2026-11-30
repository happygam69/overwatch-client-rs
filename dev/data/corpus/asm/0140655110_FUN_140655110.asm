; 0x140655110..0x14065525b linear .pdata disassembly
0000000140655110  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140655115  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014065511a  56                   push     rsi
000000014065511b  57                   push     rdi
000000014065511c  4154                 push     r12
000000014065511e  4156                 push     r14
0000000140655120  4157                 push     r15
0000000140655122  4883ec20             sub      rsp, 0x20
0000000140655126  8b410c               mov      eax, dword ptr [rcx + 0xc]
0000000140655129  488bf9               mov      rdi, rcx
000000014065512c  4533ff               xor      r15d, r15d
000000014065512f  8bda                 mov      ebx, edx
0000000140655131  8d0c00               lea      ecx, [rax + rax]
0000000140655134  d1f9                 sar      ecx, 1
0000000140655136  85c0                 test     eax, eax
0000000140655138  790c                 jns      0x140655146
000000014065513a  488d770c             lea      rsi, [rdi + 0xc]
000000014065513e  3bd1                 cmp      edx, ecx
0000000140655140  0f8ef7000000         jle      0x14065523d
0000000140655146  85c9                 test     ecx, ecx
0000000140655148  740d                 je       0x140655157
000000014065514a  8bc1                 mov      eax, ecx
000000014065514c  d1f8                 sar      eax, 1
000000014065514e  03c8                 add      ecx, eax
0000000140655150  3bca                 cmp      ecx, edx
0000000140655152  0f4cca               cmovl    ecx, edx
0000000140655155  8bd9                 mov      ebx, ecx
0000000140655157  8d14dd00000000       lea      edx, [rbx*8]
000000014065515e  41b801000000         mov      r8d, 1
0000000140655164  488d0dadcb3a03       lea      rcx, [rip + 0x33acbad]
000000014065516b  e820e35c01           call     0x141c23490
0000000140655170  4885c0               test     rax, rax
0000000140655173  488d770c             lea      rsi, [rdi + 0xc]
0000000140655177  418bef               mov      ebp, r15d
000000014065517a  4c8be0               mov      r12, rax
000000014065517d  0f45eb               cmovne   ebp, ebx
0000000140655180  0f84b7000000         je       0x14065523d
0000000140655186  458bf7               mov      r14d, r15d
0000000140655189  4c8b07               mov      r8, qword ptr [rdi]
000000014065518c  498bd4               mov      rdx, r12
000000014065518f  4c896c2450           mov      qword ptr [rsp + 0x50], r13
0000000140655194  448b6f08             mov      r13d, dword ptr [rdi + 8]
0000000140655198  413bed               cmp      ebp, r13d
000000014065519b  440f4ced             cmovl    r13d, ebp
000000014065519f  4963c5               movsxd   rax, r13d
00000001406551a2  4d8d0cc4             lea      r9, [r12 + rax*8]
00000001406551a6  4d3be1               cmp      r12, r9
00000001406551a9  7422                 je       0x1406551cd
00000001406551ab  0f1f440000           nop      dword ptr [rax + rax]
00000001406551b0  498bc8               mov      rcx, r8
00000001406551b3  4983c008             add      r8, 8
00000001406551b7  488b01               mov      rax, qword ptr [rcx]
00000001406551ba  4c8939               mov      qword ptr [rcx], r15
00000001406551bd  488902               mov      qword ptr [rdx], rax
00000001406551c0  4883c208             add      rdx, 8
00000001406551c4  493bd1               cmp      rdx, r9
00000001406551c7  75e7                 jne      0x1406551b0
00000001406551c9  488d770c             lea      rsi, [rdi + 0xc]
00000001406551cd  488b1f               mov      rbx, qword ptr [rdi]
00000001406551d0  48634708             movsxd   rax, dword ptr [rdi + 8]
00000001406551d4  4c8d3cc3             lea      r15, [rbx + rax*8]
00000001406551d8  493bdf               cmp      rbx, r15
00000001406551db  7418                 je       0x1406551f5
00000001406551dd  0f1f00               nop      dword ptr [rax]
00000001406551e0  488bcb               mov      rcx, rbx
00000001406551e3  e818dcffff           call     0x140652e00
00000001406551e8  4883c308             add      rbx, 8
00000001406551ec  493bdf               cmp      rbx, r15
00000001406551ef  75ef                 jne      0x1406551e0
00000001406551f1  488d770c             lea      rsi, [rdi + 0xc]
00000001406551f5  837f0c00             cmp      dword ptr [rdi + 0xc], 0
00000001406551f9  7c0f                 jl       0x14065520a
00000001406551fb  488b17               mov      rdx, qword ptr [rdi]
00000001406551fe  488d0d13cb3a03       lea      rcx, [rip + 0x33acb13]
0000000140655205  e8862ff2ff           call     0x140578190
000000014065520a  41c1e61f             shl      r14d, 0x1f
000000014065520e  0fbaf51f             btr      ebp, 0x1f
0000000140655212  440bf5               or       r14d, ebp
0000000140655215  44896f08             mov      dword ptr [rdi + 8], r13d
0000000140655219  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
000000014065521e  b001                 mov      al, 1
0000000140655220  448936               mov      dword ptr [rsi], r14d
0000000140655223  4c8927               mov      qword ptr [rdi], r12
0000000140655226  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
000000014065522b  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140655230  4883c420             add      rsp, 0x20
0000000140655234  415f                 pop      r15
0000000140655236  415e                 pop      r14
0000000140655238  415c                 pop      r12
000000014065523a  5f                   pop      rdi
000000014065523b  5e                   pop      rsi
000000014065523c  c3                   ret      
000000014065523d  448b770c             mov      r14d, dword ptr [rdi + 0xc]
0000000140655241  4c8b27               mov      r12, qword ptr [rdi]
0000000140655244  438d2c36             lea      ebp, [r14 + r14]
0000000140655248  41c1ee1f             shr      r14d, 0x1f
000000014065524c  d1fd                 sar      ebp, 1
000000014065524e  4d85e4               test     r12, r12
0000000140655251  0f8532ffffff         jne      0x140655189
0000000140655257  32c0                 xor      al, al
0000000140655259  ebcb                 jmp      0x140655226
