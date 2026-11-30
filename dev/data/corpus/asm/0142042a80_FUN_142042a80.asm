; 0x142042a80..0x142042bc2 linear .pdata disassembly
0000000142042a80  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142042a85  55                   push     rbp
0000000142042a86  4156                 push     r14
0000000142042a88  4157                 push     r15
0000000142042a8a  4883ec30             sub      rsp, 0x30
0000000142042a8e  498bd8               mov      rbx, r8
0000000142042a91  4c8bf2               mov      r14, rdx
0000000142042a94  488be9               mov      rbp, rcx
0000000142042a97  e8e4f1ffff           call     0x142041c80
0000000142042a9c  440fb683b0000000     movzx    r8d, byte ptr [rbx + 0xb0]
0000000142042aa4  4c8bf8               mov      r15, rax
0000000142042aa7  4885c0               test     rax, rax
0000000142042aaa  0f84cd000000         je       0x142042b7d
0000000142042ab0  48897c2458           mov      qword ptr [rsp + 0x58], rdi
0000000142042ab5  4032ff               xor      dil, dil
0000000142042ab8  4584c0               test     r8b, r8b
0000000142042abb  0f8480000000         je       0x142042b41
0000000142042ac1  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000142042ac6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142042ad0  400fb6f7             movzx    esi, dil
0000000142042ad4  4c8d442420           lea      r8, [rsp + 0x20]
0000000142042ad9  8b94b380000000       mov      edx, dword ptr [rbx + rsi*4 + 0x80]
0000000142042ae0  81faf3000000         cmp      edx, 0xf3
0000000142042ae6  756d                 jne      0x142042b55
0000000142042ae8  498bd6               mov      rdx, r14
0000000142042aeb  488bcd               mov      rcx, rbp
0000000142042aee  e80d1f0000           call     0x142044a00
0000000142042af3  8bc8                 mov      ecx, eax
0000000142042af5  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142042afa  488bc6               mov      rax, rsi
0000000142042afd  4803c0               add      rax, rax
0000000142042b00  0f1104c3             movups   xmmword ptr [rbx + rax*8], xmm0
0000000142042b04  888c1ea0000000       mov      byte ptr [rsi + rbx + 0xa0], cl
0000000142042b0b  83f901               cmp      ecx, 1
0000000142042b0e  7420                 je       0x142042b30
0000000142042b10  c683b300000001       mov      byte ptr [rbx + 0xb3], 1
0000000142042b17  83f904               cmp      ecx, 4
0000000142042b1a  7c14                 jl       0x142042b30
0000000142042b1c  0fb68bb2000000       movzx    ecx, byte ptr [rbx + 0xb2]
0000000142042b23  400fb6c7             movzx    eax, dil
0000000142042b27  0fabc1               bts      ecx, eax
0000000142042b2a  888bb2000000         mov      byte ptr [rbx + 0xb2], cl
0000000142042b30  40fec7               inc      dil
0000000142042b33  403abbb0000000       cmp      dil, byte ptr [rbx + 0xb0]
0000000142042b3a  7294                 jb       0x142042ad0
0000000142042b3c  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142042b41  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
0000000142042b46  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142042b4b  4883c430             add      rsp, 0x30
0000000142042b4f  415f                 pop      r15
0000000142042b51  415e                 pop      r14
0000000142042b53  5d                   pop      rbp
0000000142042b54  c3                   ret      
0000000142042b55  498bcf               mov      rcx, r15
0000000142042b58  e873257cfe           call     0x1408050d0
0000000142042b5d  8bc8                 mov      ecx, eax
0000000142042b5f  83f803               cmp      eax, 3
0000000142042b62  7f91                 jg       0x142042af5
0000000142042b64  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142042b69  488bc6               mov      rax, rsi
0000000142042b6c  4803c0               add      rax, rax
0000000142042b6f  0f1104c3             movups   xmmword ptr [rbx + rax*8], xmm0
0000000142042b73  c68433a000000001     mov      byte ptr [rbx + rsi + 0xa0], 1
0000000142042b7b  ebb3                 jmp      0x142042b30
0000000142042b7d  32d2                 xor      dl, dl
0000000142042b7f  4584c0               test     r8b, r8b
0000000142042b82  74c2                 je       0x142042b46
0000000142042b84  0fb6c2               movzx    eax, dl
0000000142042b87  c68418a000000006     mov      byte ptr [rax + rbx + 0xa0], 6
0000000142042b8f  0fb68bb2000000       movzx    ecx, byte ptr [rbx + 0xb2]
0000000142042b96  0fb6c2               movzx    eax, dl
0000000142042b99  fec2                 inc      dl
0000000142042b9b  0fabc1               bts      ecx, eax
0000000142042b9e  c683b300000001       mov      byte ptr [rbx + 0xb3], 1
0000000142042ba5  888bb2000000         mov      byte ptr [rbx + 0xb2], cl
0000000142042bab  3a93b0000000         cmp      dl, byte ptr [rbx + 0xb0]
0000000142042bb1  72d1                 jb       0x142042b84
0000000142042bb3  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000142042bb8  4883c430             add      rsp, 0x30
0000000142042bbc  415f                 pop      r15
0000000142042bbe  415e                 pop      r14
0000000142042bc0  5d                   pop      rbp
0000000142042bc1  c3                   ret      
