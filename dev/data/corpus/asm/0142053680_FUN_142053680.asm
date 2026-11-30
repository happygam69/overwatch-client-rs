; 0x142053680..0x1420536e8 linear .pdata disassembly
0000000142053680  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142053685  57                   push     rdi
0000000142053686  4883ec20             sub      rsp, 0x20
000000014205368a  4883ba5002000000     cmp      qword ptr [rdx + 0x250], 0
0000000142053692  488bda               mov      rbx, rdx
0000000142053695  488bf9               mov      rdi, rcx
0000000142053698  7443                 je       0x1420536dd
000000014205369a  4883792000           cmp      qword ptr [rcx + 0x20], 0
000000014205369f  743c                 je       0x1420536dd
00000001420536a1  488bca               mov      rcx, rdx
00000001420536a4  e807c2faff           call     0x141fff8b0
00000001420536a9  488b4720             mov      rax, qword ptr [rdi + 0x20]
00000001420536ad  baf0000000           mov      edx, 0xf0
00000001420536b2  8b88c8000000         mov      ecx, dword ptr [rax + 0xc8]
00000001420536b8  0fb6c9               movzx    ecx, cl
00000001420536bb  83f901               cmp      ecx, 1
00000001420536be  7507                 jne      0x1420536c7
00000001420536c0  ba20020000           mov      edx, 0x220
00000001420536c5  eb0b                 jmp      0x1420536d2
00000001420536c7  83f902               cmp      ecx, 2
00000001420536ca  b890020000           mov      eax, 0x290
00000001420536cf  0f44d0               cmove    edx, eax
00000001420536d2  41b004               mov      r8b, 4
00000001420536d5  488bcb               mov      rcx, rbx
00000001420536d8  e863c5faff           call     0x141fffc40
00000001420536dd  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420536e2  4883c420             add      rsp, 0x20
00000001420536e6  5f                   pop      rdi
00000001420536e7  c3                   ret      
