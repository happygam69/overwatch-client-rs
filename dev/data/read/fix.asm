### FUNC 0x141ff518b 0x141ff51a0 len=21
141ff518b  mov      rbx, qword ptr [rsp + 0x88]
141ff5193  add      rsp, 0x40
141ff5197  pop      r14
141ff5199  pop      r13
141ff519b  pop      r12
141ff519d  pop      rdi
141ff519e  pop      rsi
141ff519f  ret      
### FUNC 0x141ff51a0 0x141ff53d7 len=567
141ff51a0  mov      qword ptr [rsp + 0x10], rbx
141ff51a5  mov      qword ptr [rsp + 0x18], rbp
141ff51aa  mov      qword ptr [rsp + 0x20], rsi
141ff51af  push     r14
141ff51b1  sub      rsp, 0x20
141ff51b5  xor      r14d, r14d
141ff51b8  mov      qword ptr [rsp + 0x30], rdi
141ff51bd  mov      esi, r14d
141ff51c0  mov      ebp, r14d
141ff51c3  mov      rbx, rcx
141ff51c6  nop      word ptr [rax + rax]
141ff51d0  mov      rax, qword ptr [rbx]
141ff51d3  mov      rdx, qword ptr [rbx + 8]
141ff51d7  cmp      rdx, 1
141ff51db  lea      rcx, [rax + 8]
141ff51df  cmovne   rcx, rax
141ff51e3  cmp      esi, dword ptr [rcx]
141ff51e5  jge      0x141ff53bc
141ff51eb  test     rdx, rdx
141ff51ee  jne      0x141ff5216
141ff51f0  mov      ecx, 0x10
141ff51f5  mov      qword ptr [rbx + 8], 1
141ff51fd  call     0x141baff30
141ff5202  test     rax, rax
141ff5205  je       0x141ff5210
141ff5207  mov      qword ptr [rax], r14
141ff520a  mov      qword ptr [rax + 8], r14
141ff520e  jmp      0x141ff5213
141ff5210  mov      rax, r14
141ff5213  mov      qword ptr [rbx], rax
141ff5216  cmp      qword ptr [rbx + 8], 1
141ff521b  lea      rcx, [rax + 8]
141ff521f  cmovne   rax, rcx
141ff5223  mov      rdi, qword ptr [rax]
141ff5226  add      rdi, rbp
141ff5229  cmp      qword ptr [rdi + 8], r14
141ff522d  jne      0x141ff5257
141ff522f  xor      edx, edx
141ff5231  mov      qword ptr [rdi + 8], 1
141ff5239  mov      ecx, 0x10
141ff523e  call     0x141baff30
141ff5243  test     rax, rax
141ff5246  je       0x141ff5251
141ff5248  mov      qword ptr [rax], r14
141ff524b  mov      qword ptr [rax + 8], r14
141ff524f  jmp      0x141ff5254
141ff5251  mov      rax, r14
141ff5254  mov      qword ptr [rdi], rax
141ff5257  cmp      qword ptr [rdi + 8], 1
141ff525c  mov      rcx, qword ptr [rdi]
141ff525f  lea      rax, [rcx + 8]
141ff5263  cmovne   rcx, rax
141ff5267  mov      rdx, qword ptr [rcx]
141ff526a  mov      rax, qword ptr [rdx]
141ff526d  test     rax, rax
141ff5270  lea      rcx, [rdx + rax]
141ff5274  mov      rax, qword ptr [rdx + 8]
141ff5278  cmove    rcx, r14
141ff527c  test     rax, rax
141ff527f  mov      qword ptr [rdx], rcx
141ff5282  lea      rcx, [rdx + rax]
141ff5286  mov      rax, qword ptr [rdx + 0x10]
141ff528a  cmove    rcx, r14
141ff528e  test     rax, rax
141ff5291  mov      qword ptr [rdx + 8], rcx
141ff5295  lea      rcx, [rdx + rax]
141ff5299  mov      rax, qword ptr [rdx + 0x18]
141ff529d  cmove    rcx, r14
141ff52a1  test     rax, rax
141ff52a4  mov      qword ptr [rdx + 0x10], rcx
141ff52a8  lea      rcx, [rdx + rax]
141ff52ac  mov      rax, qword ptr [rdx + 0x20]
141ff52b0  cmove    rcx, r14
141ff52b4  test     rax, rax
141ff52b7  mov      qword ptr [rdx + 0x18], rcx
141ff52bb  lea      rcx, [rdx + rax]
141ff52bf  mov      rax, qword ptr [rdx + 0x28]
141ff52c3  cmove    rcx, r14
141ff52c7  test     rax, rax
141ff52ca  mov      qword ptr [rdx + 0x20], rcx
141ff52ce  lea      rcx, [rdx + rax]
141ff52d2  mov      rax, qword ptr [rdx + 0x30]
141ff52d6  cmove    rcx, r14
141ff52da  test     rax, rax
141ff52dd  mov      qword ptr [rdx + 0x28], rcx
141ff52e1  lea      rcx, [rdx + rax]
141ff52e5  mov      rax, qword ptr [rdx + 0x38]
141ff52e9  cmove    rcx, r14
141ff52ed  test     rax, rax
141ff52f0  mov      qword ptr [rdx + 0x30], rcx
141ff52f4  lea      rcx, [rdx + rax]
141ff52f8  mov      rax, qword ptr [rdx + 0x40]
141ff52fc  cmove    rcx, r14
141ff5300  test     rax, rax
141ff5303  mov      qword ptr [rdx + 0x38], rcx
141ff5307  lea      rcx, [rdx + rax]
141ff530b  mov      rax, qword ptr [rdx + 0x48]
141ff530f  cmove    rcx, r14
141ff5313  test     rax, rax
141ff5316  mov      qword ptr [rdx + 0x40], rcx
141ff531a  lea      rcx, [rdx + rax]
141ff531e  mov      rax, qword ptr [rdx + 0x50]
141ff5322  cmove    rcx, r14
141ff5326  test     rax, rax
141ff5329  mov      qword ptr [rdx + 0x48], rcx
141ff532d  lea      rcx, [rdx + rax]
141ff5331  mov      rax, qword ptr [rdx + 0x58]
141ff5335  cmove    rcx, r14
141ff5339  test     rax, rax
141ff533c  mov      qword ptr [rdx + 0x50], rcx
141ff5340  lea      rcx, [rdx + rax]
141ff5344  mov      rax, qword ptr [rdx + 0x60]
141ff5348  cmove    rcx, r14
141ff534c  test     rax, rax
141ff534f  mov      qword ptr [rdx + 0x58], rcx
141ff5353  lea      rcx, [rdx + rax]
141ff5357  mov      rax, qword ptr [rdx + 0x68]
141ff535b  cmove    rcx, r14
141ff535f  test     rax, rax
141ff5362  mov      qword ptr [rdx + 0x60], rcx
141ff5366  lea      rcx, [rdx + rax]
141ff536a  mov      rax, qword ptr [rdx + 0x70]
141ff536e  cmove    rcx, r14
141ff5372  test     rax, rax
141ff5375  mov      qword ptr [rdx + 0x68], rcx
141ff5379  lea      rcx, [rdx + rax]
141ff537d  mov      rax, qword ptr [rdx + 0x78]
141ff5381  cmove    rcx, r14
141ff5385  mov      qword ptr [rdx + 0x70], rcx
141ff5389  test     rax, rax
141ff538c  lea      rcx, [rdx + rax]
141ff5390  mov      rax, qword ptr [rdx + 0x80]
141ff5397  cmove    rcx, r14
141ff539b  test     rax, rax
141ff539e  mov      qword ptr [rdx + 0x78], rcx
141ff53a2  lea      rcx, [rdx + rax]
141ff53a6  cmove    rcx, r14
141ff53aa  inc      esi
141ff53ac  add      rbp, 0x10
141ff53b0  mov      qword ptr [rdx + 0x80], rcx
141ff53b7  jmp      0x141ff51d0
141ff53bc  mov      rdi, qword ptr [rsp + 0x30]
141ff53c1  mov      rbx, qword ptr [rsp + 0x38]
141ff53c6  mov      rbp, qword ptr [rsp + 0x40]
141ff53cb  mov      rsi, qword ptr [rsp + 0x48]
141ff53d0  add      rsp, 0x20
141ff53d4  pop      r14
141ff53d6  ret      
### FUNC 0x141ff53e0 0x141ff5416 len=54
141ff53e0  push     rbx
141ff53e2  push     rsi
141ff53e3  sub      rsp, 0x28
141ff53e7  mov      ebx, 0x800
141ff53ec  mov      rsi, rcx
141ff53ef  test     word ptr [rcx + 0x20], bx
141ff53f3  je       0x141ff54cf
141ff53f9  cmp      qword ptr [rcx + 0x60], 0
141ff53fe  je       0x141ff54cf
141ff5404  mov      rcx, qword ptr [rcx + 0x70]
141ff5408  call     0x141b32e70
141ff540d  cmp      eax, 8
141ff5410  jne      0x141ff54c7
