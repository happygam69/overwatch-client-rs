; 0x142cd95f0..0x142cd9a10 linear .pdata disassembly
0000000142cd95f0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cd95f5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cd95fa  56                   push     rsi
0000000142cd95fb  57                   push     rdi
0000000142cd95fc  4154                 push     r12
0000000142cd95fe  4156                 push     r14
0000000142cd9600  4157                 push     r15
0000000142cd9602  4883ec20             sub      rsp, 0x20
0000000142cd9606  488bf9               mov      rdi, rcx
0000000142cd9609  488bda               mov      rbx, rdx
0000000142cd960c  488b8a68010000       mov      rcx, qword ptr [rdx + 0x168]
0000000142cd9613  4885c9               test     rcx, rcx
0000000142cd9616  7428                 je       0x142cd9640
0000000142cd9618  0fb78294010000       movzx    eax, word ptr [rdx + 0x194]
0000000142cd961f  6689442456           mov      word ptr [rsp + 0x56], ax
0000000142cd9624  0fb787d0000000       movzx    eax, word ptr [rdi + 0xd0]
0000000142cd962b  6689442454           mov      word ptr [rsp + 0x54], ax
0000000142cd9630  488b01               mov      rax, qword ptr [rcx]
0000000142cd9633  4489442450           mov      dword ptr [rsp + 0x50], r8d
0000000142cd9638  488b542450           mov      rdx, qword ptr [rsp + 0x50]
0000000142cd963d  ff5010               call     qword ptr [rax + 0x10]
0000000142cd9640  0fbe87a4000000       movsx    eax, byte ptr [rdi + 0xa4]
0000000142cd9647  ffc8                 dec      eax
0000000142cd9649  83f808               cmp      eax, 8
0000000142cd964c  0f87b7010000         ja       0x142cd9809
0000000142cd9652  488d15a76932fd       lea      rdx, [rip - 0x2cd9659]
0000000142cd9659  4898                 cdqe     
0000000142cd965b  8b8c82ec99cd02       mov      ecx, dword ptr [rdx + rax*4 + 0x2cd99ec]
0000000142cd9662  4803ca               add      rcx, rdx
0000000142cd9665  ffe1                 jmp      rcx
0000000142cd9667  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd966e  8b83bc030000         mov      eax, dword ptr [rbx + 0x3bc]
0000000142cd9674  488b8ba8030000       mov      rcx, qword ptr [rbx + 0x3a8]
0000000142cd967b  4b8d1440             lea      rdx, [r8 + r8*2]
0000000142cd967f  48c1e205             shl      rdx, 5
0000000142cd9683  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd9686  ff8bb0030000         dec      dword ptr [rbx + 0x3b0]
0000000142cd968c  448983bc030000       mov      dword ptr [rbx + 0x3bc], r8d
0000000142cd9693  e971010000           jmp      0x142cd9809
0000000142cd9698  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd969f  8b83d4030000         mov      eax, dword ptr [rbx + 0x3d4]
0000000142cd96a5  488b8bc0030000       mov      rcx, qword ptr [rbx + 0x3c0]
0000000142cd96ac  4969d010010000       imul     rdx, r8, 0x110
0000000142cd96b3  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd96b6  ff8bc8030000         dec      dword ptr [rbx + 0x3c8]
0000000142cd96bc  448983d4030000       mov      dword ptr [rbx + 0x3d4], r8d
0000000142cd96c3  e941010000           jmp      0x142cd9809
0000000142cd96c8  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd96cf  8b83ec030000         mov      eax, dword ptr [rbx + 0x3ec]
0000000142cd96d5  488b8bd8030000       mov      rcx, qword ptr [rbx + 0x3d8]
0000000142cd96dc  42890481             mov      dword ptr [rcx + r8*4], eax
0000000142cd96e0  ff8be0030000         dec      dword ptr [rbx + 0x3e0]
0000000142cd96e6  448983ec030000       mov      dword ptr [rbx + 0x3ec], r8d
0000000142cd96ed  e917010000           jmp      0x142cd9809
0000000142cd96f2  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd96f9  8b8304040000         mov      eax, dword ptr [rbx + 0x404]
0000000142cd96ff  488b8bf0030000       mov      rcx, qword ptr [rbx + 0x3f0]
0000000142cd9706  4b8d14c0             lea      rdx, [r8 + r8*8]
0000000142cd970a  48c1e205             shl      rdx, 5
0000000142cd970e  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd9711  ff8bf8030000         dec      dword ptr [rbx + 0x3f8]
0000000142cd9717  44898304040000       mov      dword ptr [rbx + 0x404], r8d
0000000142cd971e  e9e6000000           jmp      0x142cd9809
0000000142cd9723  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd972a  8b831c040000         mov      eax, dword ptr [rbx + 0x41c]
0000000142cd9730  488b8b08040000       mov      rcx, qword ptr [rbx + 0x408]
0000000142cd9737  4969d0d0010000       imul     rdx, r8, 0x1d0
0000000142cd973e  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd9741  ff8b10040000         dec      dword ptr [rbx + 0x410]
0000000142cd9747  4489831c040000       mov      dword ptr [rbx + 0x41c], r8d
0000000142cd974e  e9b6000000           jmp      0x142cd9809
0000000142cd9753  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd975a  8b8334040000         mov      eax, dword ptr [rbx + 0x434]
0000000142cd9760  488b8b20040000       mov      rcx, qword ptr [rbx + 0x420]
0000000142cd9767  4969d0e0020000       imul     rdx, r8, 0x2e0
0000000142cd976e  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd9771  ff8b28040000         dec      dword ptr [rbx + 0x428]
0000000142cd9777  44898334040000       mov      dword ptr [rbx + 0x434], r8d
0000000142cd977e  e986000000           jmp      0x142cd9809
0000000142cd9783  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd978a  8b834c040000         mov      eax, dword ptr [rbx + 0x44c]
0000000142cd9790  488b8b38040000       mov      rcx, qword ptr [rbx + 0x438]
0000000142cd9797  4969d010030000       imul     rdx, r8, 0x310
0000000142cd979e  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd97a1  ff8b40040000         dec      dword ptr [rbx + 0x440]
0000000142cd97a7  4489834c040000       mov      dword ptr [rbx + 0x44c], r8d
0000000142cd97ae  eb59                 jmp      0x142cd9809
0000000142cd97b0  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd97b7  8b8364040000         mov      eax, dword ptr [rbx + 0x464]
0000000142cd97bd  488b8b50040000       mov      rcx, qword ptr [rbx + 0x450]
0000000142cd97c4  4b8d1440             lea      rdx, [r8 + r8*2]
0000000142cd97c8  48c1e207             shl      rdx, 7
0000000142cd97cc  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd97cf  ff8b58040000         dec      dword ptr [rbx + 0x458]
0000000142cd97d5  44898364040000       mov      dword ptr [rbx + 0x464], r8d
0000000142cd97dc  eb2b                 jmp      0x142cd9809
0000000142cd97de  4c6387a8000000       movsxd   r8, dword ptr [rdi + 0xa8]
0000000142cd97e5  8b837c040000         mov      eax, dword ptr [rbx + 0x47c]
0000000142cd97eb  498bd0               mov      rdx, r8
0000000142cd97ee  488b8b68040000       mov      rcx, qword ptr [rbx + 0x468]
0000000142cd97f5  48c1e209             shl      rdx, 9
0000000142cd97f9  89040a               mov      dword ptr [rdx + rcx], eax
0000000142cd97fc  ff8b70040000         dec      dword ptr [rbx + 0x470]
0000000142cd9802  4489837c040000       mov      dword ptr [rbx + 0x47c], r8d
0000000142cd9809  4c8bbb88020000       mov      r15, qword ptr [rbx + 0x288]
0000000142cd9810  41b001               mov      r8b, 1
0000000142cd9813  4c63a7b0000000       movsxd   r12, dword ptr [rdi + 0xb0]
0000000142cd981a  488bd3               mov      rdx, rbx
0000000142cd981d  4863afbc000000       movsxd   rbp, dword ptr [rdi + 0xbc]
0000000142cd9824  4d69f4c0010000       imul     r14, r12, 0x1c0
0000000142cd982b  4869f5c0010000       imul     rsi, rbp, 0x1c0
0000000142cd9832  4d03f7               add      r14, r15
0000000142cd9835  498bce               mov      rcx, r14
0000000142cd9838  4903f7               add      rsi, r15
0000000142cd983b  e8e07dfdff           call     0x142cb1620
0000000142cd9840  41b001               mov      r8b, 1
0000000142cd9843  488bd3               mov      rdx, rbx
0000000142cd9846  488bce               mov      rcx, rsi
0000000142cd9849  e8d27dfdff           call     0x142cb1620
0000000142cd984e  4c6397b8000000       movsxd   r10, dword ptr [rdi + 0xb8]
0000000142cd9855  4c8d8390030000       lea      r8, [rbx + 0x390]
0000000142cd985c  4c638fb4000000       movsxd   r9, dword ptr [rdi + 0xb4]
0000000142cd9863  4183faff             cmp      r10d, -1
0000000142cd9867  7426                 je       0x142cd988f
0000000142cd9869  498bc2               mov      rax, r10
0000000142cd986c  498bd2               mov      rdx, r10
0000000142cd986f  83e001               and      eax, 1
0000000142cd9872  48d1fa               sar      rdx, 1
0000000142cd9875  4883c00f             add      rax, 0xf
0000000142cd9879  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd987d  4869c2e0000000       imul     rax, rdx, 0xe0
0000000142cd9884  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cd9888  498b00               mov      rax, qword ptr [r8]
0000000142cd988b  44890c01             mov      dword ptr [rcx + rax], r9d
0000000142cd988f  4183f9ff             cmp      r9d, -1
0000000142cd9893  7426                 je       0x142cd98bb
0000000142cd9895  498bd1               mov      rdx, r9
0000000142cd9898  498bc1               mov      rax, r9
0000000142cd989b  48d1f8               sar      rax, 1
0000000142cd989e  4869c8e0000000       imul     rcx, rax, 0xe0
0000000142cd98a5  83e201               and      edx, 1
0000000142cd98a8  488d0452             lea      rax, [rdx + rdx*2]
0000000142cd98ac  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cd98b0  498b00               mov      rax, qword ptr [r8]
0000000142cd98b3  44899401b8000000     mov      dword ptr [rcx + rax + 0xb8], r10d
0000000142cd98bb  8b87ac000000         mov      eax, dword ptr [rdi + 0xac]
0000000142cd98c1  4d8bd8               mov      r11, r8
0000000142cd98c4  03c0                 add      eax, eax
0000000142cd98c6  413b8660010000       cmp      eax, dword ptr [r14 + 0x160]
0000000142cd98cd  750e                 jne      0x142cd98dd
0000000142cd98cf  45898e60010000       mov      dword ptr [r14 + 0x160], r9d
0000000142cd98d6  4c8d9b90030000       lea      r11, [rbx + 0x390]
0000000142cd98dd  4c6397c4000000       movsxd   r10, dword ptr [rdi + 0xc4]
0000000142cd98e4  4c638fc0000000       movsxd   r9, dword ptr [rdi + 0xc0]
0000000142cd98eb  4183faff             cmp      r10d, -1
0000000142cd98ef  7429                 je       0x142cd991a
0000000142cd98f1  498bc2               mov      rax, r10
0000000142cd98f4  498bd2               mov      rdx, r10
0000000142cd98f7  83e001               and      eax, 1
0000000142cd98fa  48d1fa               sar      rdx, 1
0000000142cd98fd  4883c00f             add      rax, 0xf
0000000142cd9901  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd9905  4869c2e0000000       imul     rax, rdx, 0xe0
0000000142cd990c  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cd9910  498b00               mov      rax, qword ptr [r8]
0000000142cd9913  4d8bc3               mov      r8, r11
0000000142cd9916  44890c01             mov      dword ptr [rcx + rax], r9d
0000000142cd991a  4183f9ff             cmp      r9d, -1
0000000142cd991e  7426                 je       0x142cd9946
0000000142cd9920  498bd1               mov      rdx, r9
0000000142cd9923  498bc1               mov      rax, r9
0000000142cd9926  48d1f8               sar      rax, 1
0000000142cd9929  4869c8e0000000       imul     rcx, rax, 0xe0
0000000142cd9930  83e201               and      edx, 1
0000000142cd9933  488d0452             lea      rax, [rdx + rdx*2]
0000000142cd9937  488d0c81             lea      rcx, [rcx + rax*4]
0000000142cd993b  498b00               mov      rax, qword ptr [r8]
0000000142cd993e  44899401b8000000     mov      dword ptr [rcx + rax + 0xb8], r10d
0000000142cd9946  8b87ac000000         mov      eax, dword ptr [rdi + 0xac]
0000000142cd994c  8d044501000000       lea      eax, [rax*2 + 1]
0000000142cd9953  3b8660010000         cmp      eax, dword ptr [rsi + 0x160]
0000000142cd9959  7507                 jne      0x142cd9962
0000000142cd995b  44898e60010000       mov      dword ptr [rsi + 0x160], r9d
0000000142cd9962  80bfd200000000       cmp      byte ptr [rdi + 0xd2], 0
0000000142cd9969  756a                 jne      0x142cd99d5
0000000142cd996b  8b865c010000         mov      eax, dword ptr [rsi + 0x15c]
0000000142cd9971  4139865c010000       cmp      dword ptr [r14 + 0x15c], eax
0000000142cd9978  490f4cec             cmovl    rbp, r12
0000000142cd997c  4869c5c0010000       imul     rax, rbp, 0x1c0
0000000142cd9983  428b8c3858010000     mov      ecx, dword ptr [rax + r15 + 0x158]
0000000142cd998b  83f9ff               cmp      ecx, -1
0000000142cd998e  743e                 je       0x142cd99ce
0000000142cd9990  488b93b8020000       mov      rdx, qword ptr [rbx + 0x2b8]
0000000142cd9997  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd99a0  4863c1               movsxd   rax, ecx
0000000142cd99a3  488d8bb0010000       lea      rcx, [rbx + 0x1b0]
0000000142cd99aa  488d3c40             lea      rdi, [rax + rax*2]
0000000142cd99ae  48c1e706             shl      rdi, 6
0000000142cd99b2  8b943aa4000000       mov      edx, dword ptr [rdx + rdi + 0xa4]
0000000142cd99b9  e8d2990100           call     0x142cf3390
0000000142cd99be  488b93b8020000       mov      rdx, qword ptr [rbx + 0x2b8]
0000000142cd99c5  8b4c3a54             mov      ecx, dword ptr [rdx + rdi + 0x54]
0000000142cd99c9  83f9ff               cmp      ecx, -1
0000000142cd99cc  75d2                 jne      0x142cd99a0
0000000142cd99ce  c6839001000001       mov      byte ptr [rbx + 0x190], 1
0000000142cd99d5  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000142cd99da  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000142cd99df  4883c420             add      rsp, 0x20
0000000142cd99e3  415f                 pop      r15
0000000142cd99e5  415e                 pop      r14
0000000142cd99e7  415c                 pop      r12
0000000142cd99e9  5f                   pop      rdi
0000000142cd99ea  5e                   pop      rsi
0000000142cd99eb  c3                   ret      
0000000142cd99ec  6796                 xchg     esi, eax
0000000142cd99ee  cd02                 int      2
0000000142cd99f0  98                   cwde     
0000000142cd99f1  96                   xchg     esi, eax
0000000142cd99f2  cd02                 int      2
0000000142cd99f4  c896cd02             enter    -0x326a, 2
0000000142cd99f8  f296                 xchg     esi, eax
0000000142cd99fa  cd02                 int      2
0000000142cd99fc  2397cd025397         and      edx, dword ptr [rdi - 0x68acfd33]
0000000142cd9a02  cd02                 int      2
0000000142cd9a04  8397cd02b097cd       adc      dword ptr [rdi - 0x684ffd33], -0x33
0000000142cd9a0b  02de                 add      bl, dh
0000000142cd9a0d  97                   xchg     edi, eax
0000000142cd9a0e  cd02                 int      2
