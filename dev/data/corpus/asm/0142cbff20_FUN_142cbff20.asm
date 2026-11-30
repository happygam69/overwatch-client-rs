; 0x142cbff20..0x142cc00d0 linear .pdata disassembly
0000000142cbff20  4053                 push     rbx
0000000142cbff22  55                   push     rbp
0000000142cbff23  56                   push     rsi
0000000142cbff24  4155                 push     r13
0000000142cbff26  4156                 push     r14
0000000142cbff28  4883ec30             sub      rsp, 0x30
0000000142cbff2c  48897c2468           mov      qword ptr [rsp + 0x68], rdi
0000000142cbff31  4c8d2dc8aa2b00       lea      r13, [rip + 0x2baac8]
0000000142cbff38  488db988020000       lea      rdi, [rcx + 0x288]
0000000142cbff3f  4c89642470           mov      qword ptr [rsp + 0x70], r12
0000000142cbff44  837f14ff             cmp      dword ptr [rdi + 0x14], -1
0000000142cbff48  4c8be2               mov      r12, rdx
0000000142cbff4b  4c63770c             movsxd   r14, dword ptr [rdi + 0xc]
0000000142cbff4f  488bf1               mov      rsi, rcx
0000000142cbff52  0f85d4000000         jne      0x142cc002c
0000000142cbff58  418bc6               mov      eax, r14d
0000000142cbff5b  4c897c2478           mov      qword ptr [rsp + 0x78], r15
0000000142cbff60  99                   cdq      
0000000142cbff61  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cbff66  2bc2                 sub      eax, edx
0000000142cbff68  4d8bc5               mov      r8, r13
0000000142cbff6b  d1f8                 sar      eax, 1
0000000142cbff6d  ba10000000           mov      edx, 0x10
0000000142cbff72  468d3c30             lea      r15d, [rax + r14]
0000000142cbff76  b802000000           mov      eax, 2
0000000142cbff7b  443bf8               cmp      r15d, eax
0000000142cbff7e  440f4cf8             cmovl    r15d, eax
0000000142cbff82  4533c9               xor      r9d, r9d
0000000142cbff85  4169cfc0010000       imul     ecx, r15d, 0x1c0
0000000142cbff8c  e84fdffeff           call     0x142cadee0
0000000142cbff91  4963df               movsxd   rbx, r15d
0000000142cbff94  33d2                 xor      edx, edx
0000000142cbff96  4c69c3c0010000       imul     r8, rbx, 0x1c0
0000000142cbff9d  488bc8               mov      rcx, rax
0000000142cbffa0  488be8               mov      rbp, rax
0000000142cbffa3  e8a8e92300           call     0x142efe950
0000000142cbffa8  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cbffac  488b17               mov      rdx, qword ptr [rdi]
0000000142cbffaf  4c69c1c0010000       imul     r8, rcx, 0x1c0
0000000142cbffb6  488bcd               mov      rcx, rbp
0000000142cbffb9  e8f2e22300           call     0x142efe2b0
0000000142cbffbe  48634f0c             movsxd   rcx, dword ptr [rdi + 0xc]
0000000142cbffc2  4c8d4bff             lea      r9, [rbx - 1]
0000000142cbffc6  894f14               mov      dword ptr [rdi + 0x14], ecx
0000000142cbffc9  4c8bc1               mov      r8, rcx
0000000142cbffcc  488bdf               mov      rbx, rdi
0000000142cbffcf  493bc9               cmp      rcx, r9
0000000142cbffd2  7d34                 jge      0x142cc0008
0000000142cbffd4  4969c0c0010000       imul     rax, r8, 0x1c0
0000000142cbffdb  ffc1                 inc      ecx
0000000142cbffdd  498bd1               mov      rdx, r9
0000000142cbffe0  4803c5               add      rax, rbp
0000000142cbffe3  492bd0               sub      rdx, r8
0000000142cbffe6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cbfff0  8908                 mov      dword ptr [rax], ecx
0000000142cbfff2  488d80c0010000       lea      rax, [rax + 0x1c0]
0000000142cbfff9  ffc1                 inc      ecx
0000000142cbfffb  4883ea01             sub      rdx, 1
0000000142cbffff  75ef                 jne      0x142cbfff0
0000000142cc0001  488d9e88020000       lea      rbx, [rsi + 0x288]
0000000142cc0008  4969c1c0010000       imul     rax, r9, 0x1c0
0000000142cc000f  c70428ffffffff       mov      dword ptr [rax + rbp], 0xffffffff
0000000142cc0016  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc0019  e8e2defeff           call     0x142cadf00
0000000142cc001e  44897f0c             mov      dword ptr [rdi + 0xc], r15d
0000000142cc0022  4c8b7c2478           mov      r15, qword ptr [rsp + 0x78]
0000000142cc0027  48892f               mov      qword ptr [rdi], rbp
0000000142cc002a  eb03                 jmp      0x142cc002f
0000000142cc002c  488bdf               mov      rbx, rdi
0000000142cc002f  48636f14             movsxd   rbp, dword ptr [rdi + 0x14]
0000000142cc0033  4d8bc4               mov      r8, r12
0000000142cc0036  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc0039  488bd6               mov      rdx, rsi
0000000142cc003c  4c69cdc0010000       imul     r9, rbp, 0x1c0
0000000142cc0043  428b0409             mov      eax, dword ptr [rcx + r9]
0000000142cc0047  894714               mov      dword ptr [rdi + 0x14], eax
0000000142cc004a  42892c09             mov      dword ptr [rcx + r9], ebp
0000000142cc004e  8d4d01               lea      ecx, [rbp + 1]
0000000142cc0051  ff4708               inc      dword ptr [rdi + 8]
0000000142cc0054  394f10               cmp      dword ptr [rdi + 0x10], ecx
0000000142cc0057  0f4f4f10             cmovg    ecx, dword ptr [rdi + 0x10]
0000000142cc005b  894f10               mov      dword ptr [rdi + 0x10], ecx
0000000142cc005e  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc0061  4903c9               add      rcx, r9
0000000142cc0064  e89706ffff           call     0x142cb0700
0000000142cc0069  8b8e94020000         mov      ecx, dword ptr [rsi + 0x294]
0000000142cc006f  4c8b642470           mov      r12, qword ptr [rsp + 0x70]
0000000142cc0074  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000142cc0079  413bce               cmp      ecx, r14d
0000000142cc007c  7e44                 jle      0x142cc00c2
0000000142cc007e  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cc0085  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cc008a  4533c9               xor      r9d, r9d
0000000142cc008d  4d8bc5               mov      r8, r13
0000000142cc0090  ba10000000           mov      edx, 0x10
0000000142cc0095  e846defeff           call     0x142cadee0
0000000142cc009a  488b9680010000       mov      rdx, qword ptr [rsi + 0x180]
0000000142cc00a1  4d8bc6               mov      r8, r14
0000000142cc00a4  488bc8               mov      rcx, rax
0000000142cc00a7  488bd8               mov      rbx, rax
0000000142cc00aa  e801e22300           call     0x142efe2b0
0000000142cc00af  488b8e80010000       mov      rcx, qword ptr [rsi + 0x180]
0000000142cc00b6  e845defeff           call     0x142cadf00
0000000142cc00bb  48899e80010000       mov      qword ptr [rsi + 0x180], rbx
0000000142cc00c2  8bc5                 mov      eax, ebp
0000000142cc00c4  4883c430             add      rsp, 0x30
0000000142cc00c8  415e                 pop      r14
0000000142cc00ca  415d                 pop      r13
0000000142cc00cc  5e                   pop      rsi
0000000142cc00cd  5d                   pop      rbp
0000000142cc00ce  5b                   pop      rbx
0000000142cc00cf  c3                   ret      
