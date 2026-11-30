; 0x140caaf90..0x140caaff3 linear .pdata disassembly
0000000140caaf90  4057                 push     rdi
0000000140caaf92  4883ec20             sub      rsp, 0x20
0000000140caaf96  80792000             cmp      byte ptr [rcx + 0x20], 0
0000000140caaf9a  488bf9               mov      rdi, rcx
0000000140caaf9d  764e                 jbe      0x140caafed
0000000140caaf9f  8b5114               mov      edx, dword ptr [rcx + 0x14]
0000000140caafa2  4c8d4910             lea      r9, [rcx + 0x10]
0000000140caafa6  488b01               mov      rax, qword ptr [rcx]
0000000140caafa9  4c8d4108             lea      r8, [rcx + 8]
0000000140caafad  ffc2                 inc      edx
0000000140caafaf  48895c2430           mov      qword ptr [rsp + 0x30], rbx
0000000140caafb4  ff5020               call     qword ptr [rax + 0x20]
0000000140caafb7  0fb64f20             movzx    ecx, byte ptr [rdi + 0x20]
0000000140caafbb  ba01000000           mov      edx, 1
0000000140caafc0  448b4714             mov      r8d, dword ptr [rdi + 0x14]
0000000140caafc4  4c034708             add      r8, qword ptr [rdi + 8]
0000000140caafc8  0fb64721             movzx    eax, byte ptr [rdi + 0x21]
0000000140caafcc  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140caafd1  d2e2                 shl      dl, cl
0000000140caafd3  feca                 dec      dl
0000000140caafd5  22c2                 and      al, dl
0000000140caafd7  0fb6ca               movzx    ecx, dl
0000000140caafda  f6d1                 not      cl
0000000140caafdc  412208               and      cl, byte ptr [r8]
0000000140caafdf  0ac8                 or       cl, al
0000000140caafe1  418808               mov      byte ptr [r8], cl
0000000140caafe4  ff4714               inc      dword ptr [rdi + 0x14]
0000000140caafe7  66c747200000         mov      word ptr [rdi + 0x20], 0
0000000140caafed  4883c420             add      rsp, 0x20
0000000140caaff1  5f                   pop      rdi
0000000140caaff2  c3                   ret      
