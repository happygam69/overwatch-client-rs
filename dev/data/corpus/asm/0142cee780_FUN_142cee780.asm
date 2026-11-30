; 0x142cee780..0x142cee7fd linear .pdata disassembly
0000000142cee780  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cee785  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cee78a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cee78f  57                   push     rdi
0000000142cee790  4883ec20             sub      rsp, 0x20
0000000142cee794  488bda               mov      rbx, rdx
0000000142cee797  488bf9               mov      rdi, rcx
0000000142cee79a  488bd1               mov      rdx, rcx
0000000142cee79d  498be9               mov      rbp, r9
0000000142cee7a0  488bcb               mov      rcx, rbx
0000000142cee7a3  498bf0               mov      rsi, r8
0000000142cee7a6  ffd5                 call     rbp
0000000142cee7a8  84c0                 test     al, al
0000000142cee7aa  740c                 je       0x142cee7b8
0000000142cee7ac  488b07               mov      rax, qword ptr [rdi]
0000000142cee7af  4c8b13               mov      r10, qword ptr [rbx]
0000000142cee7b2  488903               mov      qword ptr [rbx], rax
0000000142cee7b5  4c8917               mov      qword ptr [rdi], r10
0000000142cee7b8  488bd3               mov      rdx, rbx
0000000142cee7bb  488bce               mov      rcx, rsi
0000000142cee7be  ffd5                 call     rbp
0000000142cee7c0  84c0                 test     al, al
0000000142cee7c2  7424                 je       0x142cee7e8
0000000142cee7c4  488b0e               mov      rcx, qword ptr [rsi]
0000000142cee7c7  488bd7               mov      rdx, rdi
0000000142cee7ca  488b03               mov      rax, qword ptr [rbx]
0000000142cee7cd  488906               mov      qword ptr [rsi], rax
0000000142cee7d0  48890b               mov      qword ptr [rbx], rcx
0000000142cee7d3  488bcb               mov      rcx, rbx
0000000142cee7d6  ffd5                 call     rbp
0000000142cee7d8  84c0                 test     al, al
0000000142cee7da  740c                 je       0x142cee7e8
0000000142cee7dc  488b07               mov      rax, qword ptr [rdi]
0000000142cee7df  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee7e2  488903               mov      qword ptr [rbx], rax
0000000142cee7e5  48890f               mov      qword ptr [rdi], rcx
0000000142cee7e8  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cee7ed  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000142cee7f2  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142cee7f7  4883c420             add      rsp, 0x20
0000000142cee7fb  5f                   pop      rdi
0000000142cee7fc  c3                   ret      
