0001424d61b0  mov      r11, rsp
0001424d61b3  push     rbp
0001424d61b4  push     rdi
0001424d61b5  push     r12
0001424d61b7  push     r13
0001424d61b9  push     r15
0001424d61bb  sub      rsp, 0xb0
0001424d61c2  mov      rax, qword ptr [rip + 0x15efd77]
0001424d61c9  xor      rax, rsp
0001424d61cc  mov      qword ptr [rsp + 0x80], rax
0001424d61d4  mov      r13, qword ptr [rsp + 0x108]
0001424d61dc  mov      rdi, rcx
0001424d61df  mov      r15, qword ptr [rsp + 0x110]
0001424d61e7  xor      ecx, ecx
0001424d61e9  mov      eax, dword ptr [rsp + 0x100]
0001424d61f0  mov      rbp, r9
0001424d61f3  mov      dword ptr [rsp + 0x50], r8d
0001424d61f8  mov      r12d, r8d
0001424d61fb  mov      dword ptr [r13], ecx
0001424d61ff  mov      dword ptr [r15], ecx
0001424d6202  mov      qword ptr [rsp + 0x58], rdx
0001424d6207  test     rdx, rdx
0001424d620a  je       0x1424d66ac
0001424d6210  test     r9, r9
0001424d6213  je       0x1424d66ac
0001424d6219  mov      qword ptr [r11 - 0x38], rsi
0001424d621d  lea      rsi, [rax + r9]
0001424d6221  mov      qword ptr [r11 - 0x40], r14
0001424d6225  mov      r14, r9
0001424d6228  mov      qword ptr [r11 - 0x30], rbx
0001424d622c  cmp      byte ptr [rdi + 0x40], cl
0001424d622f  je       0x1424d638d
0001424d6235  cmp      byte ptr [rdi + 0x41], cl
0001424d6238  jne      0x1424d638d
0001424d623e  mov      eax, dword ptr [rdi + 0xc]
0001424d6241  mov      r12d, esi
0001424d6244  mov      r9, qword ptr [rdi + 0x10]
0001424d6248  sub      r12d, ebp
0001424d624b  mov      dword ptr [rsp + 0x48], eax
0001424d624f  cmp      r12d, 0xc
0001424d6253  jb       0x1424d6408
0001424d6259  cmp      byte ptr [r14], 0x45
0001424d625d  jne      0x1424d647d
0001424d6263  cmp      byte ptr [r14 + 1], 8
0001424d6268  jne      0x1424d647d
0001424d626e  mov      rax, qword ptr [r14 + 2]
0001424d6272  mov      qword ptr [r11 - 0x70], rax
0001424d6276  test     r9, r9
0001424d6279  je       0x1424d6442
0001424d627f  mov      rcx, qword ptr [rdi + 0x18]
0001424d6283  lea      r8, [r11 - 0x68]
0001424d6287  lea      rdx, [r11 - 0x70]
0001424d628b  call     r9
0001424d628e  test     al, al
0001424d6290  je       0x1424d6442
0001424d6296  movzx    r14d, byte ptr [r14 + 0xa]
0001424d629b  cmp      r14b, 8
0001424d629f  ja       0x1424d647d
0001424d62a5  lea      eax, [r14 + 0xc]
0001424d62a9  mov      dword ptr [rsp + 0x4c], eax
0001424d62ad  cmp      r12d, eax
0001424d62b0  jb       0x1424d6408
0001424d62b6  mov      r8d, r14d
0001424d62b9  lea      rdx, [rbp + 0xb]
0001424d62bd  lea      rcx, [rsp + 0x60]
0001424d62c2  call     0x142efe2b0
0001424d62c7  cmp      r14b, 8
0001424d62cb  jae      0x1424d62e5
0001424d62cd  mov      r8d, 8
0001424d62d3  lea      rcx, [rsp + 0x60]
0001424d62d8  sub      r8d, r14d
0001424d62db  add      rcx, r14
0001424d62de  xor      edx, edx
0001424d62e0  call     0x142efe950
0001424d62e5  cmp      byte ptr [r14 + rbp + 0xb], 0x53
0001424d62eb  jne      0x1424d647d
0001424d62f1  mov      ecx, dword ptr [rsp + 0x48]
0001424d62f5  xor      edx, edx
0001424d62f7  mov      rax, qword ptr [rsp + 0x60]
0001424d62fc  mov      r9d, 0x10
0001424d6302  movups   xmm0, xmmword ptr [rsp + 0x70]
0001424d6307  mov      r8d, 0x40
0001424d630d  movups   xmmword ptr [rdi + 0x28], xmm0
0001424d6311  mov      qword ptr [rdi + 0x38], rax
0001424d6315  xor      al, cl
0001424d6317  mov      byte ptr [rdi + 0x38], al
0001424d631a  mov      eax, ecx
0001424d631c  shr      eax, 8
0001424d631f  xor      byte ptr [rdi + 0x39], al
0001424d6322  mov      eax, ecx
0001424d6324  shr      eax, 0x10
0001424d6327  xor      byte ptr [rdi + 0x3a], al
0001424d632a  xor      eax, eax
0001424d632c  mov      dword ptr [rsp + 0x30], eax
0001424d6330  lea      rax, [rip + 0xaa46c9]
0001424d6337  shr      ecx, 0x18
0001424d633a  xor      byte ptr [rdi + 0x3b], cl
0001424d633d  mov      rcx, qword ptr [rip + 0x15d9a8c]
0001424d6344  mov      qword ptr [rsp + 0x28], rax
0001424d6349  mov      byte ptr [rsp + 0x20], 0
0001424d634e  call     qword ptr [rip + 0x15d9a74]
0001424d6354  xor      r9d, r9d
0001424d6357  lea      r8, [rdi + 0x38]
0001424d635b  mov      rcx, rax
0001424d635e  lea      rdx, [rdi + 0x28]
0001424d6362  call     0x1424e3230
0001424d6367  mov      ecx, dword ptr [rsp + 0x4c]
0001424d636b  add      dword ptr [rdi + 0x48], ecx
0001424d636e  add      dword ptr [rdi + 0x44], ecx
0001424d6371  mov      r12d, dword ptr [rsp + 0x50]
0001424d6376  mov      qword ptr [rdi + 0x50], rax
0001424d637a  lea      r14, [rcx + rbp]
0001424d637e  mov      eax, dword ptr [rdi + 8]
0001424d6381  sub      eax, ecx
0001424d6383  mov      byte ptr [rdi + 0x41], 1
0001424d6387  mov      dword ptr [rdi + 0x5c], eax
0001424d638a  add      dword ptr [r15], ecx
0001424d638d  mov      edx, dword ptr [rdi + 0x48]
0001424d6390  mov      ebp, edx
0001424d6392  sub      ebp, dword ptr [rdi + 0x44]
0001424d6395  add      rbp, r14
0001424d6398  cmp      rbp, rsi
0001424d639b  jae      0x1424d63ce
0001424d639d  mov      ebx, dword ptr [rdi + 8]
0001424d63a0  mov      ecx, esi
0001424d63a2  sub      ecx, ebp
0001424d63a4  sub      ebx, edx
0001424d63a6  mov      eax, ecx
0001424d63a8  and      eax, 0xffffffc0
0001424d63ab  cmp      ecx, ebx
0001424d63ad  cmovne   ebx, eax
0001424d63b0  test     ebx, ebx
0001424d63b2  je       0x1424d63ce
0001424d63b4  mov      rcx, qword ptr [rdi + 0x50]
0001424d63b8  mov      r8d, ebx
0001424d63bb  mov      rdx, rbp
0001424d63be  call     0x1424e32c0
0001424d63c3  mov      eax, ebx
0001424d63c5  add      rbp, rax
0001424d63c8  add      dword ptr [rdi + 0x48], ebx
0001424d63cb  mov      edx, dword ptr [rdi + 0x48]
0001424d63ce  mov      eax, dword ptr [rdi + 0x44]
0001424d63d1  cmp      edx, eax
0001424d63d3  ja       0x1424d63dc
0001424d63d5  cmp      qword ptr [rdi + 0x60], 0
0001424d63da  je       0x1424d6408
0001424d63dc  cmp      byte ptr [rdi + 0x58], 0
0001424d63e0  jne      0x1424d6450
0001424d63e2  mov      rcx, qword ptr [rsp + 0x58]
0001424d63e7  sub      edx, eax
0001424d63e9  cmp      edx, r12d
0001424d63ec  cmovb    r12d, edx
0001424d63f0  mov      rdx, r14
0001424d63f3  mov      r8d, r12d
0001424d63f6  mov      ebx, r12d
0001424d63f9  call     0x142efe2b0
0001424d63fe  add      dword ptr [rdi + 0x44], ebx
0001424d6401  add      dword ptr [r15], ebx
0001424d6404  add      dword ptr [r13], ebx
0001424d6408  xor      al, al
0001424d640a  mov      rbx, qword ptr [rsp + 0xa8]
0001424d6412  mov      rsi, qword ptr [rsp + 0xa0]
0001424d641a  mov      r14, qword ptr [rsp + 0x98]
0001424d6422  mov      rcx, qword ptr [rsp + 0x80]
0001424d642a  xor      rcx, rsp
0001424d642d  call     0x1426c3d40
0001424d6432  add      rsp, 0xb0
0001424d6439  pop      r15
0001424d643b  pop      r13
0001424d643d  pop      r12
0001424d643f  pop      rdi
0001424d6440  pop      rbp
0001424d6441  ret      
0001424d6442  lea      rcx, [rsp + 0x68]
0001424d6447  call     0x1424d6820
0001424d644c  mov      al, 0xd
0001424d644e  jmp      0x1424d640a
0001424d6450  mov      rbx, qword ptr [rdi + 0x60]
0001424d6454  test     rbx, rbx
0001424d6457  jne      0x1424d6654
0001424d645d  sub      esi, r14d
0001424d6460  cmp      esi, 1
0001424d6463  jb       0x1424d6408
0001424d6465  movzx    eax, byte ptr [r14]
0001424d6469  cmp      al, 0x34
0001424d646b  je       0x1424d6586
0001424d6471  cmp      al, 0x4e
0001424d6473  je       0x1424d6524
0001424d6479  cmp      al, 0x5a
0001424d647b  je       0x1424d6481
0001424d647d  mov      al, 8
0001424d647f  jmp      0x1424d640a
0001424d6481  mov      rcx, qword ptr [rip + 0x15d9948]
0001424d6488  lea      rax, [rip + 0xaa4571]
0001424d648f  xor      esi, esi
0001424d6491  xor      edx, edx
0001424d6493  mov      dword ptr [rsp + 0x30], esi
0001424d6497  mov      r9d, 8
0001424d649d  mov      qword ptr [rsp + 0x28], rax
0001424d64a2  mov      r8d, 0x20
0001424d64a8  mov      byte ptr [rsp + 0x20], sil
0001424d64ad  call     qword ptr [rip + 0x15d9915]
0001424d64b3  mov      rbx, rax
0001424d64b6  mov      r8b, 1
0001424d64b9  mov      rcx, rbx
0001424d64bc  mov      dword ptr [rax + 0x11], esi
0001424d64bf  mov      word ptr [rax + 0x15], si
0001424d64c3  mov      byte ptr [rax + 0x17], sil
0001424d64c7  lea      rax, [rip + 0xf9ca0a]
0001424d64ce  mov      qword ptr [rbx], rax
0001424d64d1  mov      qword ptr [rbx + 8], rsi
0001424d64d5  mov      byte ptr [rbx + 0x10], 1
0001424d64d9  mov      qword ptr [rbx + 0x18], rsi
0001424d64dd  mov      edx, dword ptr [rdi + 0x5c]
0001424d64e0  call     0x1424d7b90
0001424d64e5  movzx    esi, al
0001424d64e8  test     al, al
0001424d64ea  je       0x1424d6642
0001424d64f0  test     rbx, rbx
0001424d64f3  je       0x1424d663e
0001424d64f9  mov      rcx, qword ptr [rbx]
0001424d64fc  xor      edx, edx
0001424d64fe  mov      r8, qword ptr [rcx]
0001424d6501  mov      rcx, rbx
0001424d6504  call     r8
0001424d6507  mov      rcx, qword ptr [rip + 0x15d98b2]
0001424d650e  mov      rdx, rbx
0001424d6511  mov      r8, qword ptr [rcx + 0x30]
0001424d6515  lea      rcx, [rip + 0x15d98a4]
0001424d651c  call     r8
0001424d651f  jmp      0x1424d663e
0001424d6524  mov      rcx, qword ptr [rip + 0x15d98a5]
0001424d652b  xor      eax, eax
0001424d652d  mov      dword ptr [rsp + 0x30], eax
0001424d6531  xor      edx, edx
0001424d6533  lea      rax, [rip + 0xaa44c6]
0001424d653a  mov      r9d, 8
0001424d6540  mov      qword ptr [rsp + 0x28], rax
0001424d6545  mov      r8d, 0x18
0001424d654b  mov      byte ptr [rsp + 0x20], 0
0001424d6550  call     qword ptr [rip + 0x15d9872]
0001424d6556  xorps    xmm0, xmm0
0001424d6559  mov      r8b, 1
0001424d655c  mov      rbx, rax
0001424d655f  xor      eax, eax
0001424d6561  mov      rcx, rbx
0001424d6564  movups   xmmword ptr [rbx], xmm0
0001424d6567  mov      qword ptr [rbx + 0x10], rax
0001424d656b  lea      rax, [rip + 0xf9c956]
0001424d6572  mov      qword ptr [rbx], rax
0001424d6575  mov      byte ptr [rbx + 0x10], 1
0001424d6579  mov      edx, dword ptr [rdi + 0x5c]
0001424d657c  call     0x1424d7840
0001424d6581  jmp      0x1424d6614
0001424d6586  mov      rcx, qword ptr [rip + 0x15d9843]
0001424d658d  lea      rax, [rip + 0xaa446c]
0001424d6594  xor      esi, esi
0001424d6596  xor      edx, edx
0001424d6598  mov      dword ptr [rsp + 0x30], esi
0001424d659c  mov      r9d, 8
0001424d65a2  mov      qword ptr [rsp + 0x28], rax
0001424d65a7  mov      r8d, 0x58
0001424d65ad  mov      byte ptr [rsp + 0x20], sil
0001424d65b2  call     qword ptr [rip + 0x15d9810]
0001424d65b8  xorps    xmm0, xmm0
0001424d65bb  mov      r8b, 1
0001424d65be  mov      rbx, rax
0001424d65c1  xor      eax, eax
0001424d65c3  mov      rcx, rbx
0001424d65c6  mov      word ptr [rbx + 0xd], ax
0001424d65ca  mov      byte ptr [rbx + 0xf], al
0001424d65cd  mov      word ptr [rbx + 0x39], ax
0001424d65d1  mov      byte ptr [rbx + 0x3b], al
0001424d65d4  lea      rax, [rip + 0xf9c8dd]
0001424d65db  mov      qword ptr [rbx], rax
0001424d65de  mov      dword ptr [rbx + 8], esi
0001424d65e1  mov      byte ptr [rbx + 0xc], 1
0001424d65e5  mov      qword ptr [rbx + 0x10], rsi
0001424d65e9  mov      qword ptr [rbx + 0x18], rsi
0001424d65ed  movups   xmmword ptr [rbx + 0x20], xmm0
0001424d65f1  mov      qword ptr [rbx + 0x30], rsi
0001424d65f5  mov      byte ptr [rbx + 0x38], 1
0001424d65f9  mov      qword ptr [rbx + 0x3c], rsi
0001424d65fd  mov      dword ptr [rbx + 0x44], esi
0001424d6600  mov      qword ptr [rbx + 0x48], rsi
0001424d6604  mov      qword ptr [rbx + 0x50], rsi
0001424d6608  mov      r9, qword ptr [rdi + 0x20]
0001424d660c  mov      edx, dword ptr [rdi + 0x5c]
0001424d660f  call     0x1424d6dd0
0001424d6614  movzx    esi, al
0001424d6617  test     al, al
0001424d6619  je       0x1424d6642
0001424d661b  test     rbx, rbx
0001424d661e  je       0x1424d663e
0001424d6620  mov      rax, qword ptr [rbx]
0001424d6623  xor      edx, edx
0001424d6625  mov      rcx, rbx
0001424d6628  call     qword ptr [rax]
0001424d662a  mov      rax, qword ptr [rip + 0x15d978f]
0001424d6631  lea      rcx, [rip + 0x15d9788]
0001424d6638  mov      rdx, rbx
0001424d663b  call     qword ptr [rax + 0x30]
0001424d663e  xor      eax, eax
0001424d6640  mov      ebx, eax
0001424d6642  mov      qword ptr [rdi + 0x60], rbx
0001424d6646  test     rbx, rbx
0001424d6649  jne      0x1424d6654
0001424d664b  movzx    eax, sil
0001424d664f  jmp      0x1424d640a
0001424d6654  mov      rdx, qword ptr [rsp + 0x58]
0001424d6659  lea      rcx, [rsp + 0x40]
0001424d665e  mov      qword ptr [rsp + 0x30], rcx
0001424d6663  xor      eax, eax
0001424d6665  mov      dword ptr [rsp + 0x44], eax
0001424d6669  lea      rcx, [rsp + 0x44]
0001424d666e  mov      qword ptr [rsp + 0x28], rcx
0001424d6673  sub      ebp, r14d
0001424d6676  mov      dword ptr [rsp + 0x40], eax
0001424d667a  mov      rcx, rbx
0001424d667d  mov      rax, qword ptr [rbx]
0001424d6680  mov      r9, r14
0001424d6683  mov      r8d, r12d
0001424d6686  mov      dword ptr [rsp + 0x20], ebp
0001424d668a  call     qword ptr [rax + 8]
0001424d668d  test     al, al
0001424d668f  jne      0x1424d640a
0001424d6695  mov      ecx, dword ptr [rsp + 0x40]
0001424d6699  add      dword ptr [rdi + 0x44], ecx
0001424d669c  add      dword ptr [r15], ecx
0001424d669f  mov      eax, dword ptr [rsp + 0x44]
0001424d66a3  add      dword ptr [r13], eax
0001424d66a7  jmp      0x1424d6408
0001424d66ac  mov      al, 3
0001424d66ae  jmp      0x1424d6422
0001424d66b3  int3     
0001424d66b4  int3     
0001424d66b5  int3     
0001424d66b6  int3     
0001424d66b7  int3     
0001424d66b8  int3     
0001424d66b9  int3     
0001424d66ba  int3     
0001424d66bb  int3     
0001424d66bc  int3     
0001424d66bd  int3     
0001424d66be  int3     
0001424d66bf  int3     
0001424d66c0  mov      qword ptr [rsp + 0x10], rbx
0001424d66c5  mov      qword ptr [rsp + 0x18], rsi
0001424d66ca  mov      qword ptr [rsp + 0x20], rdi
0001424d66cf  push     r12
0001424d66d1  push     r14
0001424d66d3  push     r15
0001424d66d5  sub      rsp, 0x20
0001424d66d9  mov      r15, qword ptr [rsp + 0x68]
0001424d66de  xor      eax, eax
0001424d66e0  mov      r12, qword ptr [rsp + 0x70]
0001424d66e5  mov      r14, r9
0001424d66e8  mov      ebx, r8d
0001424d66eb  mov      rdi, rdx
0001424d66ee  mov      rsi, rcx
0001424d66f1  mov      dword ptr [r15], eax
0001424d66f4  mov      dword ptr [r12], eax
0001424d66f8  test     rdx, rdx
