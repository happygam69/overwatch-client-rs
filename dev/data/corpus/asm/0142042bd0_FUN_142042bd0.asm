; 0x142042bd0..0x142042cbd linear .pdata disassembly
0000000142042bd0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142042bd5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142042bda  57                   push     rdi
0000000142042bdb  4883ec20             sub      rsp, 0x20
0000000142042bdf  498bf1               mov      rsi, r9
0000000142042be2  418bd8               mov      ebx, r8d
0000000142042be5  4181f80d010000       cmp      r8d, 0x10d
0000000142042bec  7746                 ja       0x142042c34
0000000142042bee  0f84b4000000         je       0x142042ca8
0000000142042bf4  8bc3                 mov      eax, ebx
0000000142042bf6  83e802               sub      eax, 2
0000000142042bf9  0f84a9000000         je       0x142042ca8
0000000142042bff  83e801               sub      eax, 1
0000000142042c02  0f84a0000000         je       0x142042ca8
0000000142042c08  83e82a               sub      eax, 0x2a
0000000142042c0b  0f8497000000         je       0x142042ca8
0000000142042c11  2dc6000000           sub      eax, 0xc6
0000000142042c16  7405                 je       0x142042c1d
0000000142042c18  83f819               cmp      eax, 0x19
0000000142042c1b  eb36                 jmp      0x142042c53
0000000142042c1d  4c8bc6               mov      r8, rsi
0000000142042c20  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142042c25  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142042c2a  4883c420             add      rsp, 0x20
0000000142042c2e  5f                   pop      rdi
0000000142042c2f  e9cc1d0000           jmp      0x142044a00
0000000142042c34  8bc3                 mov      eax, ebx
0000000142042c36  2d83010000           sub      eax, 0x183
0000000142042c3b  746b                 je       0x142042ca8
0000000142042c3d  83e83c               sub      eax, 0x3c
0000000142042c40  7466                 je       0x142042ca8
0000000142042c42  2dc6000000           sub      eax, 0xc6
0000000142042c47  745f                 je       0x142042ca8
0000000142042c49  83e801               sub      eax, 1
0000000142042c4c  745a                 je       0x142042ca8
0000000142042c4e  3dc2030000           cmp      eax, 0x3c2
0000000142042c53  7453                 je       0x142042ca8
0000000142042c55  e826f0ffff           call     0x142041c80
0000000142042c5a  4885c0               test     rax, rax
0000000142042c5d  7449                 je       0x142042ca8
0000000142042c5f  81fb8d0c0000         cmp      ebx, 0xc8d
0000000142042c65  740d                 je       0x142042c74
0000000142042c67  81fb730c0000         cmp      ebx, 0xc73
0000000142042c6d  7405                 je       0x142042c74
0000000142042c6f  4032ff               xor      dil, dil
0000000142042c72  eb03                 jmp      0x142042c77
0000000142042c74  40b701               mov      dil, 1
0000000142042c77  4c8bc6               mov      r8, rsi
0000000142042c7a  8bd3                 mov      edx, ebx
0000000142042c7c  488bc8               mov      rcx, rax
0000000142042c7f  e84c247cfe           call     0x1408050d0
0000000142042c84  83f803               cmp      eax, 3
0000000142042c87  7f15                 jg       0x142042c9e
0000000142042c89  b801000000           mov      eax, 1
0000000142042c8e  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142042c93  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142042c98  4883c420             add      rsp, 0x20
0000000142042c9c  5f                   pop      rdi
0000000142042c9d  c3                   ret      
0000000142042c9e  83f804               cmp      eax, 4
0000000142042ca1  7505                 jne      0x142042ca8
0000000142042ca3  4084ff               test     dil, dil
0000000142042ca6  7505                 jne      0x142042cad
0000000142042ca8  b806000000           mov      eax, 6
0000000142042cad  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142042cb2  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142042cb7  4883c420             add      rsp, 0x20
0000000142042cbb  5f                   pop      rdi
0000000142042cbc  c3                   ret      
