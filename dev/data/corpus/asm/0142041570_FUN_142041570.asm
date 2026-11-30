; 0x142041570..0x142041699 linear .pdata disassembly
0000000142041570  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142041575  57                   push     rdi
0000000142041576  4883ec30             sub      rsp, 0x30
000000014204157a  488bf9               mov      rdi, rcx
000000014204157d  33d2                 xor      edx, edx
000000014204157f  b930000000           mov      ecx, 0x30
0000000142041584  e8a7e9b6ff           call     0x141baff30
0000000142041589  488bd8               mov      rbx, rax
000000014204158c  4885c0               test     rax, rax
000000014204158f  0f84f9000000         je       0x14204168e
0000000142041595  803d37f2a50100       cmp      byte ptr [rip + 0x1a5f237], 0
000000014204159c  48896c2440           mov      qword ptr [rsp + 0x40], rbp
00000001420415a1  488d2d58eafbfd       lea      rbp, [rip - 0x20415a8]
00000001420415a8  4889742448           mov      qword ptr [rsp + 0x48], rsi
00000001420415ad  743d                 je       0x1420415ec
00000001420415af  33d2                 xor      edx, edx
00000001420415b1  f70515f2a501ffffff00 test     dword ptr [rip + 0x1a5f215], 0xffffff
00000001420415bb  7628                 jbe      0x1420415e5
00000001420415bd  0f1f00               nop      dword ptr [rax]
00000001420415c0  8bc2                 mov      eax, edx
00000001420415c2  83e007               and      eax, 7
00000001420415c5  0fb68428c807aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa07c8]
00000001420415cd  30842ad407aa03       xor      byte ptr [rdx + rbp + 0x3aa07d4], al
00000001420415d4  ffc2                 inc      edx
00000001420415d6  8b05f4f1a501         mov      eax, dword ptr [rip + 0x1a5f1f4]
00000001420415dc  25ffffff00           and      eax, 0xffffff
00000001420415e1  3bd0                 cmp      edx, eax
00000001420415e3  72db                 jb       0x1420415c0
00000001420415e5  c605e7f1a50100       mov      byte ptr [rip + 0x1a5f1e7], 0
00000001420415ec  8b7710               mov      esi, dword ptr [rdi + 0x10]
00000001420415ef  488d05fa803201       lea      rax, [rip + 0x13280fa]
00000001420415f6  bac0050000           mov      edx, 0x5c0
00000001420415fb  488903               mov      qword ptr [rbx], rax
00000001420415fe  488d4b10             lea      rcx, [rbx + 0x10]
0000000142041602  c6430803             mov      byte ptr [rbx + 8], 3
0000000142041606  e89598c0ff           call     0x141c4aea0
000000014204160b  803dd9f1a50100       cmp      byte ptr [rip + 0x1a5f1d9], 0
0000000142041612  743a                 je       0x14204164e
0000000142041614  33d2                 xor      edx, edx
0000000142041616  f705c8f1a501ffffff00 test     dword ptr [rip + 0x1a5f1c8], 0xffffff
0000000142041620  7625                 jbe      0x142041647
0000000142041622  8bc2                 mov      eax, edx
0000000142041624  83e007               and      eax, 7
0000000142041627  0fb68428e007aa03     movzx    eax, byte ptr [rax + rbp + 0x3aa07e0]
000000014204162f  30842aec07aa03       xor      byte ptr [rdx + rbp + 0x3aa07ec], al
0000000142041636  ffc2                 inc      edx
0000000142041638  8b05aaf1a501         mov      eax, dword ptr [rip + 0x1a5f1aa]
000000014204163e  25ffffff00           and      eax, 0xffffff
0000000142041643  3bd0                 cmp      edx, eax
0000000142041645  72db                 jb       0x142041622
0000000142041647  c6059df1a50100       mov      byte ptr [rip + 0x1a5f19d], 0
000000014204164e  89742428             mov      dword ptr [rsp + 0x28], esi
0000000142041652  488d1593f1a501       lea      rdx, [rip + 0x1a5f193]
0000000142041659  41b9c0050000         mov      r9d, 0x5c0
000000014204165f  c744242000000000     mov      dword ptr [rsp + 0x20], 0
0000000142041667  41b814000000         mov      r8d, 0x14
000000014204166d  488d4b10             lea      rcx, [rbx + 0x10]
0000000142041671  e8da99c0ff           call     0x141c4b050
0000000142041676  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204167b  488bc3               mov      rax, rbx
000000014204167e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142041683  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142041688  4883c430             add      rsp, 0x30
000000014204168c  5f                   pop      rdi
000000014204168d  c3                   ret      
000000014204168e  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142041693  4883c430             add      rsp, 0x30
0000000142041697  5f                   pop      rdi
0000000142041698  c3                   ret      
