; 0x14204d390..0x14204d4b9 linear .pdata disassembly
000000014204d390  48895c2418           mov      qword ptr [rsp + 0x18], rbx
000000014204d395  57                   push     rdi
000000014204d396  4883ec30             sub      rsp, 0x30
000000014204d39a  488bf9               mov      rdi, rcx
000000014204d39d  33d2                 xor      edx, edx
000000014204d39f  b930000000           mov      ecx, 0x30
000000014204d3a4  e8872bb6ff           call     0x141baff30
000000014204d3a9  488bd8               mov      rbx, rax
000000014204d3ac  4885c0               test     rax, rax
000000014204d3af  0f84f9000000         je       0x14204d4ae
000000014204d3b5  803d7734a50100       cmp      byte ptr [rip + 0x1a53477], 0
000000014204d3bc  48896c2440           mov      qword ptr [rsp + 0x40], rbp
000000014204d3c1  488d2d382cfbfd       lea      rbp, [rip - 0x204d3c8]
000000014204d3c8  4889742448           mov      qword ptr [rsp + 0x48], rsi
000000014204d3cd  743d                 je       0x14204d40c
000000014204d3cf  33d2                 xor      edx, edx
000000014204d3d1  f7055534a501ffffff00 test     dword ptr [rip + 0x1a53455], 0xffffff
000000014204d3db  7628                 jbe      0x14204d405
000000014204d3dd  0f1f00               nop      dword ptr [rax]
000000014204d3e0  8bc2                 mov      eax, edx
000000014204d3e2  83e007               and      eax, 7
000000014204d3e5  0fb684282808aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa0828]
000000014204d3ed  30842a3408aa03       xor      byte ptr [rdx + rbp + 0x3aa0834], al
000000014204d3f4  ffc2                 inc      edx
000000014204d3f6  8b053434a501         mov      eax, dword ptr [rip + 0x1a53434]
000000014204d3fc  25ffffff00           and      eax, 0xffffff
000000014204d401  3bd0                 cmp      edx, eax
000000014204d403  72db                 jb       0x14204d3e0
000000014204d405  c6052734a50100       mov      byte ptr [rip + 0x1a53427], 0
000000014204d40c  8b7710               mov      esi, dword ptr [rdi + 0x10]
000000014204d40f  488d0502e53101       lea      rax, [rip + 0x131e502]
000000014204d416  ba68000000           mov      edx, 0x68
000000014204d41b  488903               mov      qword ptr [rbx], rax
000000014204d41e  488d4b10             lea      rcx, [rbx + 0x10]
000000014204d422  c6430806             mov      byte ptr [rbx + 8], 6
000000014204d426  e875dabfff           call     0x141c4aea0
000000014204d42b  803d1934a50100       cmp      byte ptr [rip + 0x1a53419], 0
000000014204d432  743a                 je       0x14204d46e
000000014204d434  33d2                 xor      edx, edx
000000014204d436  f7050834a501ffffff00 test     dword ptr [rip + 0x1a53408], 0xffffff
000000014204d440  7625                 jbe      0x14204d467
000000014204d442  8bc2                 mov      eax, edx
000000014204d444  83e007               and      eax, 7
000000014204d447  0fb684284008aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa0840]
000000014204d44f  30842a4c08aa03       xor      byte ptr [rdx + rbp + 0x3aa084c], al
000000014204d456  ffc2                 inc      edx
000000014204d458  8b05ea33a501         mov      eax, dword ptr [rip + 0x1a533ea]
000000014204d45e  25ffffff00           and      eax, 0xffffff
000000014204d463  3bd0                 cmp      edx, eax
000000014204d465  72db                 jb       0x14204d442
000000014204d467  c605dd33a50100       mov      byte ptr [rip + 0x1a533dd], 0
000000014204d46e  89742428             mov      dword ptr [rsp + 0x28], esi
000000014204d472  488d15d333a501       lea      rdx, [rip + 0x1a533d3]
000000014204d479  41b968000000         mov      r9d, 0x68
000000014204d47f  c744242000000000     mov      dword ptr [rsp + 0x20], 0
000000014204d487  41b814000000         mov      r8d, 0x14
000000014204d48d  488d4b10             lea      rcx, [rbx + 0x10]
000000014204d491  e8badbbfff           call     0x141c4b050
000000014204d496  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204d49b  488bc3               mov      rax, rbx
000000014204d49e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
000000014204d4a3  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014204d4a8  4883c430             add      rsp, 0x30
000000014204d4ac  5f                   pop      rdi
000000014204d4ad  c3                   ret      
000000014204d4ae  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
000000014204d4b3  4883c430             add      rsp, 0x30
000000014204d4b7  5f                   pop      rdi
000000014204d4b8  c3                   ret      
