; 0x141c23430..0x141c2348b linear .pdata disassembly
0000000141c23430  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000141c23435  57                   push     rdi
0000000141c23436  4883ec20             sub      rsp, 0x20
0000000141c2343a  8bfa                 mov      edi, edx
0000000141c2343c  8bc2                 mov      eax, edx
0000000141c2343e  c1e802               shr      eax, 2
0000000141c23441  83e703               and      edi, 3
0000000141c23444  488bf1               mov      rsi, rcx
0000000141c23447  85c0                 test     eax, eax
0000000141c23449  7424                 je       0x141c2346f
0000000141c2344b  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000141c23450  33d2                 xor      edx, edx
0000000141c23452  488d1c8500000000     lea      rbx, [rax*4]
0000000141c2345a  4c8bc3               mov      r8, rbx
0000000141c2345d  4983e0fc             and      r8, 0xfffffffffffffffc
0000000141c23461  e8eab42d01           call     0x142efe950
0000000141c23466  488d0c33             lea      rcx, [rbx + rsi]
0000000141c2346a  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000141c2346f  85ff                 test     edi, edi
0000000141c23471  740a                 je       0x141c2347d
0000000141c23473  448bc7               mov      r8d, edi
0000000141c23476  33d2                 xor      edx, edx
0000000141c23478  e8d3b42d01           call     0x142efe950
0000000141c2347d  488bc6               mov      rax, rsi
0000000141c23480  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000141c23485  4883c420             add      rsp, 0x20
0000000141c23489  5f                   pop      rdi
0000000141c2348a  c3                   ret      
