; 0x140b3e760..0x140b3e797 linear .pdata disassembly
0000000140b3e760  4883ec28             sub      rsp, 0x28
0000000140b3e764  498bc8               mov      rcx, r8
0000000140b3e767  e8d49e6201           call     0x142168640
0000000140b3e76c  488b0535af0303       mov      rax, qword ptr [rip + 0x303af35]
0000000140b3e773  32d2                 xor      dl, dl
0000000140b3e775  488b4840             mov      rcx, qword ptr [rax + 0x40]
0000000140b3e779  4885c9               test     rcx, rcx
0000000140b3e77c  7408                 je       0x140b3e786
0000000140b3e77e  e83dcbb6ff           call     0x1406ab2c0
0000000140b3e783  0fb6d0               movzx    edx, al
0000000140b3e786  488b4c2450           mov      rcx, qword ptr [rsp + 0x50]
0000000140b3e78b  e87024e000           call     0x141940c00
0000000140b3e790  b001                 mov      al, 1
0000000140b3e792  4883c428             add      rsp, 0x28
0000000140b3e796  c3                   ret      
