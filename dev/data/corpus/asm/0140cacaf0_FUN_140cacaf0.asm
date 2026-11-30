; 0x140cacaf0..0x140cacb61 linear .pdata disassembly
0000000140cacaf0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cacaf5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cacafa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cacaff  57                   push     rdi
0000000140cacb00  4883ec20             sub      rsp, 0x20
0000000140cacb04  418be8               mov      ebp, r8d
0000000140cacb07  8bfa                 mov      edi, edx
0000000140cacb09  488bf1               mov      rsi, rcx
0000000140cacb0c  e86fc3f000           call     0x141bb8e80
0000000140cacb11  0fb7df               movzx    ebx, di
0000000140cacb14  c1ef10               shr      edi, 0x10
0000000140cacb17  8bcf                 mov      ecx, edi
0000000140cacb19  e852000000           call     0x140cacb70
0000000140cacb1e  4c8bc0               mov      r8, rax
0000000140cacb21  488d15f0374602       lea      rdx, [rip + 0x24637f0]
0000000140cacb28  448bcb               mov      r9d, ebx
0000000140cacb2b  488bce               mov      rcx, rsi
0000000140cacb2e  e89dcbf000           call     0x141bb96d0
0000000140cacb33  85ed                 test     ebp, ebp
0000000140cacb35  7412                 je       0x140cacb49
0000000140cacb37  448bc5               mov      r8d, ebp
0000000140cacb3a  488d15df374602       lea      rdx, [rip + 0x24637df]
0000000140cacb41  488bce               mov      rcx, rsi
0000000140cacb44  e8e7cbf000           call     0x141bb9730
0000000140cacb49  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cacb4e  488bc6               mov      rax, rsi
0000000140cacb51  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cacb56  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140cacb5b  4883c420             add      rsp, 0x20
0000000140cacb5f  5f                   pop      rdi
0000000140cacb60  c3                   ret      
