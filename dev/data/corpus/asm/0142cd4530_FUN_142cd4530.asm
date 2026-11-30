; 0x142cd4530..0x142cd4608 linear .pdata disassembly
0000000142cd4530  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cd4535  56                   push     rsi
0000000142cd4536  4883ec20             sub      rsp, 0x20
0000000142cd453a  4963f0               movsxd   rsi, r8d
0000000142cd453d  488bea               mov      rbp, rdx
0000000142cd4540  4c8bd9               mov      r11, rcx
0000000142cd4543  83feff               cmp      esi, -1
0000000142cd4546  0f84b1000000         je       0x142cd45fd
0000000142cd454c  8b4124               mov      eax, dword ptr [rcx + 0x24]
0000000142cd454f  41b9ffffffff         mov      r9d, 0xffffffff
0000000142cd4555  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cd455a  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cd455f  413bc1               cmp      eax, r9d
0000000142cd4562  744a                 je       0x142cd45ae
0000000142cd4564  4c8b92b8020000       mov      r10, qword ptr [rdx + 0x2b8]
0000000142cd456b  0f1f440000           nop      dword ptr [rax + rax]
0000000142cd4570  4863c8               movsxd   rcx, eax
0000000142cd4573  488d1449             lea      rdx, [rcx + rcx*2]
0000000142cd4577  48c1e206             shl      rdx, 6
0000000142cd457b  468b441254           mov      r8d, dword ptr [rdx + r10 + 0x54]
0000000142cd4580  3bc6                 cmp      eax, esi
0000000142cd4582  740e                 je       0x142cd4592
0000000142cd4584  448bc8               mov      r9d, eax
0000000142cd4587  418bc0               mov      eax, r8d
0000000142cd458a  4183f8ff             cmp      r8d, -1
0000000142cd458e  75e0                 jne      0x142cd4570
0000000142cd4590  eb1c                 jmp      0x142cd45ae
0000000142cd4592  4183f9ff             cmp      r9d, -1
0000000142cd4596  7506                 jne      0x142cd459e
0000000142cd4598  45894324             mov      dword ptr [r11 + 0x24], r8d
0000000142cd459c  eb10                 jmp      0x142cd45ae
0000000142cd459e  4963c1               movsxd   rax, r9d
0000000142cd45a1  488d0c40             lea      rcx, [rax + rax*2]
0000000142cd45a5  48c1e106             shl      rcx, 6
0000000142cd45a9  4689441154           mov      dword ptr [rcx + r10 + 0x54], r8d
0000000142cd45ae  488b9db8020000       mov      rbx, qword ptr [rbp + 0x2b8]
0000000142cd45b5  488d3c76             lea      rdi, [rsi + rsi*2]
0000000142cd45b9  48c1e706             shl      rdi, 6
0000000142cd45bd  488bd5               mov      rdx, rbp
0000000142cd45c0  4803df               add      rbx, rdi
0000000142cd45c3  488bcb               mov      rcx, rbx
0000000142cd45c6  e8153efeff           call     0x142cb83e0
0000000142cd45cb  48c74350ffffffff     mov      qword ptr [rbx + 0x50], 0xffffffffffffffff
0000000142cd45d3  8b85cc020000         mov      eax, dword ptr [rbp + 0x2cc]
0000000142cd45d9  488b8db8020000       mov      rcx, qword ptr [rbp + 0x2b8]
0000000142cd45e0  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd45e5  89840fa0000000       mov      dword ptr [rdi + rcx + 0xa0], eax
0000000142cd45ec  ff8dc0020000         dec      dword ptr [rbp + 0x2c0]
0000000142cd45f2  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cd45f7  89b5cc020000         mov      dword ptr [rbp + 0x2cc], esi
0000000142cd45fd  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cd4602  4883c420             add      rsp, 0x20
0000000142cd4606  5e                   pop      rsi
0000000142cd4607  c3                   ret      
