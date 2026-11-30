; 0x142041b30..0x142041c72 linear .pdata disassembly
0000000142041b30  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142041b35  57                   push     rdi
0000000142041b36  4156                 push     r14
0000000142041b38  4157                 push     r15
0000000142041b3a  4883ec30             sub      rsp, 0x30
0000000142041b3e  4032f6               xor      sil, sil
0000000142041b41  4d8bf1               mov      r14, r9
0000000142041b44  488bfa               mov      rdi, rdx
0000000142041b47  4c8bf9               mov      r15, rcx
0000000142041b4a  4585c0               test     r8d, r8d
0000000142041b4d  0f840c010000         je       0x142041c5f
0000000142041b53  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000142041b58  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000142041b5d  418be8               mov      ebp, r8d
0000000142041b60  8b1f                 mov      ebx, dword ptr [rdi]
0000000142041b62  498bcf               mov      rcx, r15
0000000142041b65  8bd3                 mov      edx, ebx
0000000142041b67  e8b42c0000           call     0x142044820
0000000142041b6c  4c8bc0               mov      r8, rax
0000000142041b6f  4885c0               test     rax, rax
0000000142041b72  7513                 jne      0x142041b87
0000000142041b74  4c8d442420           lea      r8, [rsp + 0x20]
0000000142041b79  8bd3                 mov      edx, ebx
0000000142041b7b  498bcf               mov      rcx, r15
0000000142041b7e  e88d370000           call     0x142045310
0000000142041b83  8bc8                 mov      ecx, eax
0000000142041b85  eb6a                 jmp      0x142041bf1
0000000142041b87  0fb690b0000000       movzx    edx, byte ptr [rax + 0xb0]
0000000142041b8e  32c9                 xor      cl, cl
0000000142041b90  84d2                 test     dl, dl
0000000142041b92  741f                 je       0x142041bb3
0000000142041b94  0f1f4000             nop      dword ptr [rax]
0000000142041b98  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142041ba0  0fb6c1               movzx    eax, cl
0000000142041ba3  41399c8080000000     cmp      dword ptr [r8 + rax*4 + 0x80], ebx
0000000142041bab  7429                 je       0x142041bd6
0000000142041bad  fec1                 inc      cl
0000000142041baf  3aca                 cmp      cl, dl
0000000142041bb1  72ed                 jb       0x142041ba0
0000000142041bb3  410fb688b1000000     movzx    ecx, byte ptr [r8 + 0xb1]
0000000142041bbb  80f908               cmp      cl, 8
0000000142041bbe  733f                 jae      0x142041bff
0000000142041bc0  0fb6c1               movzx    eax, cl
0000000142041bc3  41399c8080000000     cmp      dword ptr [r8 + rax*4 + 0x80], ebx
0000000142041bcb  7409                 je       0x142041bd6
0000000142041bcd  fec1                 inc      cl
0000000142041bcf  80f908               cmp      cl, 8
0000000142041bd2  72ec                 jb       0x142041bc0
0000000142041bd4  eb29                 jmp      0x142041bff
0000000142041bd6  0fb6c9               movzx    ecx, cl
0000000142041bd9  8bc1                 mov      eax, ecx
0000000142041bdb  4803c0               add      rax, rax
0000000142041bde  410f1004c0           movups   xmm0, xmmword ptr [r8 + rax*8]
0000000142041be3  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142041be8  420fb68c01a0000000   movzx    ecx, byte ptr [rcx + r8 + 0xa0]
0000000142041bf1  83f904               cmp      ecx, 4
0000000142041bf4  0f94c0               sete     al
0000000142041bf7  400af0               or       sil, al
0000000142041bfa  83f905               cmp      ecx, 5
0000000142041bfd  7e0c                 jle      0x142041c0b
0000000142041bff  8b17                 mov      edx, dword ptr [rdi]
0000000142041c01  488d4c2420           lea      rcx, [rsp + 0x20]
0000000142041c06  e82520caff           call     0x141ce3c30
0000000142041c0b  0fb64704             movzx    eax, byte ptr [rdi + 4]
0000000142041c0f  84c0                 test     al, al
0000000142041c11  742d                 je       0x142041c40
0000000142041c13  4c8d4c2420           lea      r9, [rsp + 0x20]
0000000142041c18  498bd6               mov      rdx, r14
0000000142041c1b  4d2bce               sub      r9, r14
0000000142041c1e  448bc0               mov      r8d, eax
0000000142041c21  0f1f4000             nop      dword ptr [rax]
0000000142041c25  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142041c30  418b0c11             mov      ecx, dword ptr [r9 + rdx]
0000000142041c34  890a                 mov      dword ptr [rdx], ecx
0000000142041c36  488d5204             lea      rdx, [rdx + 4]
0000000142041c3a  4983e801             sub      r8, 1
0000000142041c3e  75f0                 jne      0x142041c30
0000000142041c40  8b4f04               mov      ecx, dword ptr [rdi + 4]
0000000142041c43  4883c708             add      rdi, 8
0000000142041c47  4d8d348e             lea      r14, [r14 + rcx*4]
0000000142041c4b  4883ed01             sub      rbp, 1
0000000142041c4f  0f850bffffff         jne      0x142041b60
0000000142041c55  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142041c5a  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142041c5f  400fb6c6             movzx    eax, sil
0000000142041c63  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142041c68  4883c430             add      rsp, 0x30
0000000142041c6c  415f                 pop      r15
0000000142041c6e  415e                 pop      r14
0000000142041c70  5f                   pop      rdi
0000000142041c71  c3                   ret      
