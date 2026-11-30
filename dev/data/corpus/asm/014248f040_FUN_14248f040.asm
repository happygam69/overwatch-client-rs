; 0x14248f040..0x14248f0aa linear .pdata disassembly
000000014248f040  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014248f045  57                   push     rdi
000000014248f046  4883ec20             sub      rsp, 0x20
000000014248f04a  33ff                 xor      edi, edi
000000014248f04c  4d8bd0               mov      r10, r8
000000014248f04f  498938               mov      qword ptr [r8], rdi
000000014248f052  4c8bc1               mov      r8, rcx
000000014248f055  418839               mov      byte ptr [r9], dil
000000014248f058  4c8d0c11             lea      r9, [rcx + rdx]
000000014248f05c  493bc9               cmp      rcx, r9
000000014248f05f  7416                 je       0x14248f077
000000014248f061  410fb600             movzx    eax, byte ptr [r8]
000000014248f065  3c20                 cmp      al, 0x20
000000014248f067  7406                 je       0x14248f06f
000000014248f069  2c09                 sub      al, 9
000000014248f06b  3c04                 cmp      al, 4
000000014248f06d  7708                 ja       0x14248f077
000000014248f06f  49ffc0               inc      r8
000000014248f072  4d3bc1               cmp      r8, r9
000000014248f075  75ea                 jne      0x14248f061
000000014248f077  498bd8               mov      rbx, r8
000000014248f07a  482bd9               sub      rbx, rcx
000000014248f07d  498bca               mov      rcx, r10
000000014248f080  482bd3               sub      rdx, rbx
000000014248f083  4c8bca               mov      r9, rdx
000000014248f086  ba08000000           mov      edx, 8
000000014248f08b  e8f0ba2000           call     0x14269ab80
000000014248f090  4883f808             cmp      rax, 8
000000014248f094  488d4b10             lea      rcx, [rbx + 0x10]
000000014248f098  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014248f09d  480f45cf             cmovne   rcx, rdi
000000014248f0a1  488bc1               mov      rax, rcx
000000014248f0a4  4883c420             add      rsp, 0x20
000000014248f0a8  5f                   pop      rdi
000000014248f0a9  c3                   ret      
