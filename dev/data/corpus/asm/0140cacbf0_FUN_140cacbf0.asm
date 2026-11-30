; 0x140cacbf0..0x140cacc7b linear .pdata disassembly
0000000140cacbf0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cacbf5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cacbfa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cacbff  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000140cacc04  4156                 push     r14
0000000140cacc06  4883ec30             sub      rsp, 0x30
0000000140cacc0a  4d8bf1               mov      r14, r9
0000000140cacc0d  418bf0               mov      esi, r8d
0000000140cacc10  8bfa                 mov      edi, edx
0000000140cacc12  488be9               mov      rbp, rcx
0000000140cacc15  e866c2f000           call     0x141bb8e80
0000000140cacc1a  0fb7df               movzx    ebx, di
0000000140cacc1d  c1ef10               shr      edi, 0x10
0000000140cacc20  8bcf                 mov      ecx, edi
0000000140cacc22  e849ffffff           call     0x140cacb70
0000000140cacc27  4c8bc0               mov      r8, rax
0000000140cacc2a  89742420             mov      dword ptr [rsp + 0x20], esi
0000000140cacc2e  448bcb               mov      r9d, ebx
0000000140cacc31  488d15f0364602       lea      rdx, [rip + 0x24636f0]
0000000140cacc38  488bcd               mov      rcx, rbp
0000000140cacc3b  e890caf000           call     0x141bb96d0
0000000140cacc40  4d85f6               test     r14, r14
0000000140cacc43  7418                 je       0x140cacc5d
0000000140cacc45  41803e00             cmp      byte ptr [r14], 0
0000000140cacc49  7412                 je       0x140cacc5d
0000000140cacc4b  4d8bc6               mov      r8, r14
0000000140cacc4e  488d15e3364602       lea      rdx, [rip + 0x24636e3]
0000000140cacc55  488bcd               mov      rcx, rbp
0000000140cacc58  e8d3caf000           call     0x141bb9730
0000000140cacc5d  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000140cacc62  488bc5               mov      rax, rbp
0000000140cacc65  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000140cacc6a  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000140cacc6f  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000140cacc74  4883c430             add      rsp, 0x30
0000000140cacc78  415e                 pop      r14
0000000140cacc7a  c3                   ret      
