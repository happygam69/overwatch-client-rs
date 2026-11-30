; 0x142046d20..0x142046e49 linear .pdata disassembly
0000000142046d20  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142046d25  57                   push     rdi
0000000142046d26  4883ec30             sub      rsp, 0x30
0000000142046d2a  488bf9               mov      rdi, rcx
0000000142046d2d  33d2                 xor      edx, edx
0000000142046d2f  b930000000           mov      ecx, 0x30
0000000142046d34  e8f791b6ff           call     0x141baff30
0000000142046d39  488bd8               mov      rbx, rax
0000000142046d3c  4885c0               test     rax, rax
0000000142046d3f  0f84f9000000         je       0x142046e3e
0000000142046d45  803db79aa50100       cmp      byte ptr [rip + 0x1a59ab7], 0
0000000142046d4c  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142046d51  488d2da892fbfd       lea      rbp, [rip - 0x2046d58]
0000000142046d58  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142046d5d  743d                 je       0x142046d9c
0000000142046d5f  33d2                 xor      edx, edx
0000000142046d61  f705959aa501ffffff00 test     dword ptr [rip + 0x1a59a95], 0xffffff
0000000142046d6b  7628                 jbe      0x142046d95
0000000142046d6d  0f1f00               nop      dword ptr [rax]
0000000142046d70  8bc2                 mov      eax, edx
0000000142046d72  83e007               and      eax, 7
0000000142046d75  0fb68428f807aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa07f8]
0000000142046d7d  30842a0408aa03       xor      byte ptr [rdx + rbp + 0x3aa0804], al
0000000142046d84  ffc2                 inc      edx
0000000142046d86  8b05749aa501         mov      eax, dword ptr [rip + 0x1a59a74]
0000000142046d8c  25ffffff00           and      eax, 0xffffff
0000000142046d91  3bd0                 cmp      edx, eax
0000000142046d93  72db                 jb       0x142046d70
0000000142046d95  c605679aa50100       mov      byte ptr [rip + 0x1a59a67], 0
0000000142046d9c  8b7710               mov      esi, dword ptr [rdi + 0x10]
0000000142046d9f  488d05f2293201       lea      rax, [rip + 0x13229f2]
0000000142046da6  ba40010000           mov      edx, 0x140
0000000142046dab  488903               mov      qword ptr [rbx], rax
0000000142046dae  488d4b10             lea      rcx, [rbx + 0x10]
0000000142046db2  c6430805             mov      byte ptr [rbx + 8], 5
0000000142046db6  e8e540c0ff           call     0x141c4aea0
0000000142046dbb  803d599aa50100       cmp      byte ptr [rip + 0x1a59a59], 0
0000000142046dc2  743a                 je       0x142046dfe
0000000142046dc4  33d2                 xor      edx, edx
0000000142046dc6  f705489aa501ffffff00 test     dword ptr [rip + 0x1a59a48], 0xffffff
0000000142046dd0  7625                 jbe      0x142046df7
0000000142046dd2  8bc2                 mov      eax, edx
0000000142046dd4  83e007               and      eax, 7
0000000142046dd7  0fb684281008aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa0810]
0000000142046ddf  30842a1c08aa03       xor      byte ptr [rdx + rbp + 0x3aa081c], al
0000000142046de6  ffc2                 inc      edx
0000000142046de8  8b052a9aa501         mov      eax, dword ptr [rip + 0x1a59a2a]
0000000142046dee  25ffffff00           and      eax, 0xffffff
0000000142046df3  3bd0                 cmp      edx, eax
0000000142046df5  72db                 jb       0x142046dd2
0000000142046df7  c6051d9aa50100       mov      byte ptr [rip + 0x1a59a1d], 0
0000000142046dfe  89742428             mov      dword ptr [rsp + 0x28], esi
0000000142046e02  488d15139aa501       lea      rdx, [rip + 0x1a59a13]
0000000142046e09  41b940010000         mov      r9d, 0x140
0000000142046e0f  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000142046e17  41b814000000         mov      r8d, 0x14
0000000142046e1d  488d4b10             lea      rcx, [rbx + 0x10]
0000000142046e21  e82a42c0ff           call     0x141c4b050
0000000142046e26  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142046e2b  488bc3               mov      rax, rbx
0000000142046e2e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142046e33  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142046e38  4883c430             add      rsp, 0x30
0000000142046e3c  5f                   pop      rdi
0000000142046e3d  c3                   ret      
0000000142046e3e  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142046e43  4883c430             add      rsp, 0x30
0000000142046e47  5f                   pop      rdi
0000000142046e48  c3                   ret      
