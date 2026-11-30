; 0x142cf5770..0x142cf57cf linear .pdata disassembly
0000000142cf5770  4885c9               test     rcx, rcx
0000000142cf5773  7459                 je       0x142cf57ce
0000000142cf5775  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cf577a  56                   push     rsi
0000000142cf577b  4883ec20             sub      rsp, 0x20
0000000142cf577f  8b4134               mov      eax, dword ptr [rcx + 0x34]
0000000142cf5782  488bea               mov      rbp, rdx
0000000142cf5785  488bf1               mov      rsi, rcx
0000000142cf5788  85c0                 test     eax, eax
0000000142cf578a  7e38                 jle      0x142cf57c4
0000000142cf578c  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000142cf5791  33db                 xor      ebx, ebx
0000000142cf5793  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000142cf5798  8bf8                 mov      edi, eax
0000000142cf579a  660f1f440000         nop      word ptr [rax + rax]
0000000142cf57a0  488b4e28             mov      rcx, qword ptr [rsi + 0x28]
0000000142cf57a4  488bd5               mov      rdx, rbp
0000000142cf57a7  488b0c19             mov      rcx, qword ptr [rcx + rbx]
0000000142cf57ab  e8f052fcff           call     0x142cbaaa0
0000000142cf57b0  488d5b08             lea      rbx, [rbx + 8]
0000000142cf57b4  4883ef01             sub      rdi, 1
0000000142cf57b8  75e6                 jne      0x142cf57a0
0000000142cf57ba  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cf57bf  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cf57c4  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cf57c9  4883c420             add      rsp, 0x20
0000000142cf57cd  5e                   pop      rsi
0000000142cf57ce  c3                   ret      
