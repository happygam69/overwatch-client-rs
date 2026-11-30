; 0x141fe8f90..0x141fe8fff linear .pdata disassembly
0000000141fe8f90  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000141fe8f95  57                   push     rdi
0000000141fe8f96  4883ec20             sub      rsp, 0x20
0000000141fe8f9a  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000141fe8f9f  4881c160010000       add      rcx, 0x160
0000000141fe8fa6  488d542430           lea      rdx, [rsp + 0x30]
0000000141fe8fab  498bf8               mov      rdi, r8
0000000141fe8fae  e8cdfb61fe           call     0x140608b80
0000000141fe8fb3  4885c0               test     rax, rax
0000000141fe8fb6  741d                 je       0x141fe8fd5
0000000141fe8fb8  488d5828             lea      rbx, [rax + 0x28]
0000000141fe8fbc  33c9                 xor      ecx, ecx
0000000141fe8fbe  0fb74024             movzx    eax, word ptr [rax + 0x24]
0000000141fe8fc2  85c0                 test     eax, eax
0000000141fe8fc4  740f                 je       0x141fe8fd5
0000000141fe8fc6  48393b               cmp      qword ptr [rbx], rdi
0000000141fe8fc9  7418                 je       0x141fe8fe3
0000000141fe8fcb  ffc1                 inc      ecx
0000000141fe8fcd  4883c320             add      rbx, 0x20
0000000141fe8fd1  3bc8                 cmp      ecx, eax
0000000141fe8fd3  7cf1                 jl       0x141fe8fc6
0000000141fe8fd5  488bc7               mov      rax, rdi
0000000141fe8fd8  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141fe8fdd  4883c420             add      rsp, 0x20
0000000141fe8fe1  5f                   pop      rdi
0000000141fe8fe2  c3                   ret      
0000000141fe8fe3  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
0000000141fe8fe7  e8542ffeff           call     0x141fcbf40
0000000141fe8fec  84c0                 test     al, al
0000000141fe8fee  74e5                 je       0x141fe8fd5
0000000141fe8ff0  488b4308             mov      rax, qword ptr [rbx + 8]
0000000141fe8ff4  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000141fe8ff9  4883c420             add      rsp, 0x20
0000000141fe8ffd  5f                   pop      rdi
0000000141fe8ffe  c3                   ret      
