; 0x140651b40..0x140651ccf linear .pdata disassembly
0000000140651b40  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140651b45  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140651b4a  57                   push     rdi
0000000140651b4b  4883ec70             sub      rsp, 0x70
0000000140651b4f  83796000             cmp      dword ptr [rcx + 0x60], 0
0000000140651b53  418bf9               mov      edi, r9d
0000000140651b56  418bf0               mov      esi, r8d
0000000140651b59  488bd9               mov      rbx, rcx
0000000140651b5c  0f844b010000         je       0x140651cad
0000000140651b62  84d2                 test     dl, dl
0000000140651b64  0f84d2000000         je       0x140651c3c
0000000140651b6a  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140651b6f  e83cc65601           call     0x141bbe1b0
0000000140651b74  4c8d0d858e9202       lea      r9, [rip + 0x2928e85]
0000000140651b7b  448bc7               mov      r8d, edi
0000000140651b7e  8bd6                 mov      edx, esi
0000000140651b80  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651b85  f20f104040           movsd    xmm0, qword ptr [rax + 0x40]
0000000140651b8a  f20f5c83f0020000     subsd    xmm0, qword ptr [rbx + 0x2f0]
0000000140651b92  660f5af0             cvtpd2ps xmm6, xmm0
0000000140651b96  e855b06500           call     0x140cacbf0
0000000140651b9b  4c8bc0               mov      r8, rax
0000000140651b9e  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140651ba2  7603                 jbe      0x140651ba7
0000000140651ba4  4c8b00               mov      r8, qword ptr [rax]
0000000140651ba7  837b6410             cmp      dword ptr [rbx + 0x64], 0x10
0000000140651bab  488d4b50             lea      rcx, [rbx + 0x50]
0000000140651baf  7603                 jbe      0x140651bb4
0000000140651bb1  488b09               mov      rcx, qword ptr [rcx]
0000000140651bb4  f30f5935a4f29202     mulss    xmm6, dword ptr [rip + 0x292f2a4]
0000000140651bbc  33d2                 xor      edx, edx
0000000140651bbe  f30f1005d2449302     movss    xmm0, dword ptr [rip + 0x29344d2]
0000000140651bc6  0f2ff0               comiss   xmm6, xmm0
0000000140651bc9  7216                 jb       0x140651be1
0000000140651bcb  f30f5cf0             subss    xmm6, xmm0
0000000140651bcf  0f2ff0               comiss   xmm6, xmm0
0000000140651bd2  730d                 jae      0x140651be1
0000000140651bd4  48b80000000000000080 movabs   rax, 0x8000000000000000
0000000140651bde  488bd0               mov      rdx, rax
0000000140651be1  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000140651be6  4533c9               xor      r9d, r9d
0000000140651be9  f3480f2cc6           cvttss2si rax, xmm6
0000000140651bee  c744242802000000     mov      dword ptr [rsp + 0x28], 2
0000000140651bf6  4533c0               xor      r8d, r8d
0000000140651bf9  4803c2               add      rax, rdx
0000000140651bfc  ba02000000           mov      edx, 2
0000000140651c01  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140651c06  e8e56c6c01           call     0x141d188f0
0000000140651c0b  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651c10  e88b725601           call     0x141bb8ea0
0000000140651c15  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000140651c1a  33ff                 xor      edi, edi
0000000140651c1c  4889bbf0020000       mov      qword ptr [rbx + 0x2f0], rdi
0000000140651c23  c683ea02000000       mov      byte ptr [rbx + 0x2ea], 0
0000000140651c2a  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140651c2f  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140651c33  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140651c37  498be3               mov      rsp, r11
0000000140651c3a  5f                   pop      rdi
0000000140651c3b  c3                   ret      
0000000140651c3c  4c8d0dbd8d9202       lea      r9, [rip + 0x2928dbd]
0000000140651c43  448bc7               mov      r8d, edi
0000000140651c46  8bd6                 mov      edx, esi
0000000140651c48  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651c4d  e89eaf6500           call     0x140cacbf0
0000000140651c52  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140651c56  7603                 jbe      0x140651c5b
0000000140651c58  488b00               mov      rax, qword ptr [rax]
0000000140651c5b  837b6410             cmp      dword ptr [rbx + 0x64], 0x10
0000000140651c5f  488d4b50             lea      rcx, [rbx + 0x50]
0000000140651c63  7603                 jbe      0x140651c68
0000000140651c65  488b09               mov      rcx, qword ptr [rcx]
0000000140651c68  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140651c6d  33ff                 xor      edi, edi
0000000140651c6f  4533c9               xor      r9d, r9d
0000000140651c72  897c2420             mov      dword ptr [rsp + 0x20], edi
0000000140651c76  4533c0               xor      r8d, r8d
0000000140651c79  ba02000000           mov      edx, 2
0000000140651c7e  e8ad6a6c01           call     0x141d18730
0000000140651c83  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140651c88  e813725601           call     0x141bb8ea0
0000000140651c8d  4088bbea020000       mov      byte ptr [rbx + 0x2ea], dil
0000000140651c94  4889bbf0020000       mov      qword ptr [rbx + 0x2f0], rdi
0000000140651c9b  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140651ca0  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140651ca4  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140651ca8  498be3               mov      rsp, r11
0000000140651cab  5f                   pop      rdi
0000000140651cac  c3                   ret      
0000000140651cad  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140651cb2  c681ea02000000       mov      byte ptr [rcx + 0x2ea], 0
0000000140651cb9  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140651cbd  33ff                 xor      edi, edi
0000000140651cbf  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140651cc3  4889b9f0020000       mov      qword ptr [rcx + 0x2f0], rdi
0000000140651cca  498be3               mov      rsp, r11
0000000140651ccd  5f                   pop      rdi
0000000140651cce  c3                   ret      
