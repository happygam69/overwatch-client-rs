### FUNC 0x142cca460 0x142cca531 len=209
142cca460  push     rbp
142cca462  push     rbx
142cca463  push     rsi
142cca464  push     rdi
142cca465  push     r12
142cca467  push     r13
142cca469  push     r14
142cca46b  lea      rbp, [rsp - 0x2080]
142cca473  mov      eax, 0x2180
142cca478  call     0x1426c3ce0
142cca47d  sub      rsp, rax
142cca480  mov      rax, qword ptr [rip + 0xdfbab9]
142cca487  xor      rax, rsp
142cca48a  mov      qword ptr [rbp + 0x1ff0], rax
142cca491  mov      r13d, dword ptr [r8 + 0x10]
142cca495  lea      r14, [rip + 0x2b0564]
142cca49c  xorps    xmm0, xmm0
142cca49f  mov      qword ptr [rsp + 0x50], rcx
142cca4a4  movups   xmmword ptr [rdx], xmm0
142cca4a7  mov      rbx, rcx
142cca4aa  mov      qword ptr [rsp + 0x58], rdx
142cca4af  mov      ecx, 0x4000000
142cca4b4  mov      rax, r8
142cca4b7  cmp      r13d, ecx
142cca4ba  mov      qword ptr [rsp + 0x60], rax
142cca4bf  movups   xmmword ptr [rdx + 0x10], xmm0
142cca4c3  cmovg    r13d, ecx
142cca4c7  mov      rsi, rdx
142cca4ca  movups   xmmword ptr [rdx + 0x20], xmm0
142cca4ce  mov      dword ptr [rsp + 0x34], r13d
142cca4d3  cmp      dword ptr [rbx + 0x28], r13d
142cca4d7  jge      0x142cca50d
142cca4d9  mov      rcx, qword ptr [rbx + 0x20]
142cca4dd  mov      dword ptr [rbx + 0x28], r13d
142cca4e1  call     0x142cadf00
142cca4e6  mov      eax, dword ptr [rbx + 0x28]
142cca4e9  xor      r9d, r9d
142cca4ec  mov      r8, r14
142cca4ef  mov      qword ptr [rsp + 0x20], r14
142cca4f4  mov      edx, 0x10
142cca4f9  lea      ecx, [rax + rax*2]
142cca4fc  shl      ecx, 5
142cca4ff  call     0x142cadee0
142cca504  mov      qword ptr [rbx + 0x20], rax
142cca508  mov      rax, qword ptr [rsp + 0x60]
142cca50d  xor      edi, edi
142cca50f  mov      qword ptr [rsp + 0x21d8], r15
142cca517  mov      dword ptr [rsi + 0x28], edi
142cca51a  mov      ebx, edi
142cca51c  mov      dword ptr [rsp + 0x3c], ebx
142cca520  movsxd   r12, r13d
142cca523  test     r13d, r13d
142cca526  jle      0x142cca7d9
142cca52c  mov      r13, qword ptr [rsp + 0x50]
### FUNC 0x142cca531 0x142cca7d9 len=680
142cca531  movaps   xmmword ptr [rsp + 0x2170], xmm6
142cca539  movaps   xmmword ptr [rsp + 0x2160], xmm7
142cca541  movaps   xmmword ptr [rsp + 0x2150], xmm8
142cca54a  movaps   xmmword ptr [rsp + 0x2110], xmm12
142cca553  movdqa   xmm12, xmmword ptr [rip + 0x2b9f84]
142cca55c  movaps   xmmword ptr [rsp + 0x2100], xmm13
142cca565  movss    xmm13, dword ptr [rip + 0x2b6a8a]
142cca56e  movaps   xmmword ptr [rsp + 0x2140], xmm9
142cca577  movaps   xmmword ptr [rsp + 0x2130], xmm10
142cca580  movaps   xmmword ptr [rsp + 0x2120], xmm11
142cca589  nop      dword ptr [rax]
142cca590  mov      rcx, qword ptr [rax + 8]
142cca594  lea      r8, [rbp - 0x30]
142cca598  mov      rdx, qword ptr [rax]
142cca59b  mov      qword ptr [rbp + 0x24], 0xffffffffffffffff
142cca5a3  mov      dword ptr [rbp + 0x2c], 0xffffffff
142cca5aa  movzx    eax, word ptr [rcx + rdi + 0xc]
142cca5af  movsxd   rsi, dword ptr [rcx + rdi]
142cca5b3  movsxd   r14, dword ptr [rcx + rdi + 4]
142cca5b8  movsxd   r15, dword ptr [rcx + rdi + 8]
142cca5bd  mov      word ptr [rbp + 0x30], ax
142cca5c1  movzx    eax, word ptr [rcx + rdi + 0xe]
142cca5c6  mov      word ptr [rbp + 0x32], ax
142cca5ca  movzx    eax, word ptr [rcx + rdi + 0x10]
142cca5cf  lea      rcx, [rbp - 0x50]
142cca5d3  mov      word ptr [rbp + 0x34], ax
142cca5d7  mov      rax, rsi
142cca5da  add      rax, rax
142cca5dd  mov      dword ptr [rbp + 0x18], esi
142cca5e0  mov      dword ptr [rbp + 0x1c], r14d
142cca5e4  mov      dword ptr [rbp + 0x20], r15d
142cca5e8  movups   xmm8, xmmword ptr [rdx + rax*8]
142cca5ed  mov      rax, r14
142cca5f0  add      rax, rax
142cca5f3  movaps   xmmword ptr [rbp - 0x50], xmm8
142cca5f8  movups   xmm7, xmmword ptr [rdx + rax*8]
142cca5fc  mov      rax, r15
142cca5ff  add      rax, rax
142cca602  movaps   xmmword ptr [rbp - 0x40], xmm7
142cca606  movups   xmm6, xmmword ptr [rdx + rax*8]
142cca60a  lea      rdx, [rbp - 0x40]
142cca60e  movaps   xmmword ptr [rbp - 0x30], xmm6
142cca612  call     0x142cd56e0
142cca617  test     al, al
142cca619  jne      0x142cca76d
142cca61f  mov      ecx, dword ptr [r13 + 0x28]
142cca623  movaps   xmm9, xmm8
142cca627  movaps   xmm10, xmm8
142cca62b  mov      dword ptr [rbp + 0x10], 0xffffffff
142cca632  minps    xmm9, xmm7
142cca636  maxps    xmm10, xmm7
142cca63a  subps    xmm7, xmm8
142cca63e  minps    xmm9, xmm6
142cca642  movaps   xmm0, xmm7
142cca645  maxps    xmm10, xmm6
142cca649  subps    xmm6, xmm8
142cca64d  shufps   xmm0, xmm7, 0xc9
142cca651  movaps   xmm11, xmm10
142cca655  addps    xmm11, xmm9
142cca659  mulps    xmm0, xmm6
142cca65c  shufps   xmm6, xmm6, 0xc9
142cca660  mulps    xmm6, xmm7
142cca663  mulps    xmm11, xmm12
142cca667  subps    xmm6, xmm0
142cca66a  shufps   xmm6, xmm6, 0xc9
142cca66e  mulps    xmm6, xmm6
142cca671  movaps   xmm1, xmm6
142cca674  shufps   xmm1, xmm6, 0x99
142cca678  addss    xmm6, xmm1
142cca67c  movaps   xmm0, xmm1
142cca67f  shufps   xmm0, xmm1, 0x55
142cca683  addss    xmm6, xmm0
142cca687  sqrtss   xmm6, xmm6
142cca68b  mulss    xmm6, xmm13
142cca690  movss    dword ptr [rbp + 0x14], xmm6
142cca695  cmp      dword ptr [r13 + 0x2c], ecx
142cca699  jne      0x142cca6fe
142cca69b  mov      eax, ecx
142cca69d  mov      edx, 0x10
142cca6a2  sar      eax, 1
142cca6a4  add      ecx, eax
142cca6a6  mov      eax, 2
142cca6ab  cmp      ecx, 2
142cca6ae  cmovl    ecx, eax
142cca6b1  lea      rax, [rip + 0x2b0348]
142cca6b8  mov      dword ptr [r13 + 0x28], ecx
142cca6bc  xor      r9d, r9d
142cca6bf  mov      r8, rax
142cca6c2  mov      qword ptr [rsp + 0x20], rax
142cca6c7  lea      ecx, [rcx + rcx*2]
142cca6ca  shl      ecx, 5
142cca6cd  call     0x142cadee0
142cca6d2  movsxd   rcx, dword ptr [r13 + 0x2c]
142cca6d6  mov      rbx, rax
142cca6d9  mov      rdx, qword ptr [r13 + 0x20]
142cca6dd  lea      r8, [rcx + rcx*2]
142cca6e1  mov      rcx, rax
142cca6e4  shl      r8, 5
142cca6e8  call     0x142efe2b0
142cca6ed  mov      rcx, qword ptr [r13 + 0x20]
142cca6f1  call     0x142cadf00
142cca6f6  mov      qword ptr [r13 + 0x20], rbx
142cca6fa  mov      ebx, dword ptr [rsp + 0x3c]
142cca6fe  movsxd   rax, dword ptr [r13 + 0x2c]
142cca702  movaps   xmm0, xmmword ptr [rbp + 0x10]
142cca706  movaps   xmm1, xmmword ptr [rbp + 0x20]
142cca70a  lea      rcx, [rax + rax*2]
142cca70e  mov      rax, qword ptr [r13 + 0x20]
142cca712  shl      rcx, 5
142cca716  movups   xmmword ptr [rcx + rax], xmm9
142cca71b  movups   xmmword ptr [rcx + rax + 0x10], xmm10
142cca721  movups   xmmword ptr [rcx + rax + 0x20], xmm11
142cca727  movups   xmmword ptr [rcx + rax + 0x30], xmm0
142cca72c  movaps   xmm0, xmmword ptr [rbp + 0x30]
142cca730  movups   xmmword ptr [rcx + rax + 0x40], xmm1
142cca735  movups   xmmword ptr [rcx + rax + 0x50], xmm0
142cca73a  lea      eax, [rsi + 1]
142cca73d  inc      dword ptr [r13 + 0x2c]
142cca741  lea      ecx, [r14 + 1]
142cca745  mov      rsi, qword ptr [rsp + 0x58]
142cca74a  cmp      ebx, eax
142cca74c  cmovg    eax, ebx
142cca74f  lea      ebx, [r15 + 1]
142cca753  cmp      eax, ecx
142cca755  addss    xmm6, dword ptr [rsi + 0x28]
142cca75a  cmovg    ecx, eax
142cca75d  cmp      ecx, ebx
142cca75f  cmovg    ebx, ecx
142cca762  mov      dword ptr [rsp + 0x3c], ebx
142cca766  movss    dword ptr [rsi + 0x28], xmm6
142cca76b  jmp      0x142cca772
142cca76d  mov      rsi, qword ptr [rsp + 0x58]
142cca772  mov      rax, qword ptr [rsp + 0x60]
142cca777  add      rdi, 0x14
142cca77b  sub      r12, 1
142cca77f  jne      0x142cca590
142cca785  movaps   xmm13, xmmword ptr [rsp + 0x2100]
142cca78e  lea      r14, [rip + 0x2b026b]
142cca795  movaps   xmm12, xmmword ptr [rsp + 0x2110]
142cca79e  xor      edi, edi
142cca7a0  movaps   xmm11, xmmword ptr [rsp + 0x2120]
142cca7a9  movaps   xmm10, xmmword ptr [rsp + 0x2130]
142cca7b2  movaps   xmm9, xmmword ptr [rsp + 0x2140]
142cca7bb  movaps   xmm8, xmmword ptr [rsp + 0x2150]
142cca7c4  movaps   xmm7, xmmword ptr [rsp + 0x2160]
142cca7cc  movaps   xmm6, xmmword ptr [rsp + 0x2170]
142cca7d4  mov      r13d, dword ptr [rsp + 0x34]
### FUNC 0x142cca7d9 0x142ccad73 len=1434
142cca7d9  mov      r12, qword ptr [rsp + 0x50]
142cca7de  movsxd   rbx, dword ptr [r12 + 0x2c]
142cca7e3  test     ebx, ebx
142cca7e5  jne      0x142cca810
142cca7e7  test     r13d, r13d
142cca7ea  mov      qword ptr [rsi], rdi
142cca7ed  mov      qword ptr [rsi + 8], rdi
142cca7f1  setle    al
142cca7f4  mov      qword ptr [rsi + 0x10], rdi
142cca7f8  mov      qword ptr [rsi + 0x18], 0
142cca800  mov      qword ptr [rsi + 0x20], 0
142cca808  mov      dword ptr [rsi + 0x28], edi
142cca80b  jmp      0x142ccad4a
142cca810  movdqa   xmm0, xmmword ptr [rip + 0x3804d8]
142cca818  lea      edx, [rbx + rbx*2]
142cca81b  lea      rcx, [rbp - 0x80]
142cca81f  mov      qword ptr [rbp - 0x80], rdi
142cca823  movdqu   xmmword ptr [rbp - 0x78], xmm0
142cca828  mov      qword ptr [rbp - 0x68], rdi
142cca82c  mov      qword ptr [rbp - 0x60], 0
142cca834  call     0x142ccb060
142cca839  mov      r15, qword ptr [rbp - 0x68]
142cca83d  mov      dword ptr [rsp + 0x30], edi
142cca841  mov      qword ptr [rsp + 0x78], rbx
142cca846  test     ebx, ebx
142cca848  jle      0x142ccac50
142cca84e  mov      eax, dword ptr [rbp - 0x60]
142cca851  mov      r9, rdi
142cca854  mov      r13d, dword ptr [rbp - 0x74]
142cca858  dec      eax
142cca85a  mov      dword ptr [rsp + 0x38], eax
142cca85e  mov      eax, dword ptr [rbp - 0x6c]
142cca861  mov      qword ptr [rsp + 0x70], rdi
142cca866  mov      rdi, qword ptr [rbp - 0x80]
142cca86a  mov      dword ptr [rsp + 0x40], eax
142cca86e  mov      dword ptr [rsp + 0x48], r13d
142cca873  nop      dword ptr [rax]
142cca877  nop      word ptr [rax + rax]
142cca880  mov      r11, qword ptr [r12 + 0x20]
142cca885  mov      ecx, 1
142cca88a  mov      qword ptr [rbp - 0x40], r11
142cca88e  mov      dword ptr [rsp + 0x34], ecx
142cca892  lea      rbx, [r11 + 0x38]
142cca896  add      rbx, r9
142cca899  xor      esi, esi
142cca89b  mov      qword ptr [rsp + 0x68], rsi
142cca8a0  mov      r10d, dword ptr [rbx + rsi*4]
142cca8a4  mov      eax, 0x55555556
142cca8a9  imul     ecx
142cca8ab  mov      qword ptr [rbp - 0x50], r10
142cca8af  mov      eax, edx
142cca8b1  shr      eax, 0x1f
142cca8b4  add      edx, eax
142cca8b6  lea      eax, [rdx + rdx*2]
142cca8b9  sub      ecx, eax
142cca8bb  movsxd   rax, ecx
142cca8be  mov      r14d, dword ptr [rbx + rax*4]
142cca8c2  mov      r8d, r14d
142cca8c5  mov      qword ptr [rbp - 0x30], r14
142cca8c9  shl      r8, 0x20
142cca8cd  or       r8, r10
142cca8d0  mov      rdx, r8
142cca8d3  mov      rax, r8
142cca8d6  not      rax
142cca8d9  shl      rdx, 0x12
142cca8dd  add      rdx, rax
142cca8e0  mov      rax, rdx
142cca8e3  shr      rax, 0x1f
142cca8e7  xor      rax, rdx
142cca8ea  mov      edx, dword ptr [rsp + 0x38]
142cca8ee  imul     rcx, rax, 0x15
142cca8f2  mov      rax, rcx
142cca8f5  shr      rax, 0xb
142cca8f9  xor      rax, rcx
142cca8fc  imul     rcx, rax, 0x41
142cca900  mov      rax, rcx
142cca903  shr      rax, 0x16
142cca907  xor      rax, rcx
142cca90a  and      rax, rdx
142cca90d  mov      ecx, dword ptr [r15 + rax*4]
142cca911  cmp      ecx, -1
142cca914  je       0x142cca93c
142cca916  nop      word ptr [rax + rax]
142cca920  movsxd   rcx, ecx
142cca923  shl      rcx, 5
142cca927  add      rcx, rdi
142cca92a  cmp      qword ptr [rcx + 8], r8
142cca92e  je       0x142cca9d6
142cca934  mov      ecx, dword ptr [rcx + 0x10]
142cca937  cmp      ecx, -1
142cca93a  jne      0x142cca920
142cca93c  mov      rbx, r10
142cca93f  shl      rbx, 0x20
142cca943  or       rbx, r14
142cca946  mov      rdx, rbx
142cca949  mov      rax, rbx
142cca94c  not      rax
142cca94f  shl      rdx, 0x12
142cca953  add      rdx, rax
142cca956  mov      rax, rdx
142cca959  shr      rax, 0x1f
142cca95d  xor      rax, rdx
142cca960  imul     rcx, rax, 0x15
142cca964  mov      rdx, rcx
142cca967  shr      rdx, 0xb
142cca96b  xor      rdx, rcx
142cca96e  imul     rax, rdx, 0x41
142cca972  mov      rcx, rax
142cca975  shr      rcx, 0x16
142cca979  xor      rcx, rax
142cca97c  mov      eax, dword ptr [rsp + 0x38]
142cca980  and      rcx, rax
142cca983  mov      r8d, eax
142cca986  mov      eax, dword ptr [r15 + rcx*4]
142cca98a  cmp      eax, -1
142cca98d  je       0x142ccaa76
142cca993  nop      dword ptr [rax]
142cca997  nop      word ptr [rax + rax]
142cca9a0  movsxd   rcx, eax
142cca9a3  shl      rcx, 5
142cca9a7  add      rcx, rdi
142cca9aa  cmp      qword ptr [rcx + 8], rbx
142cca9ae  je       0x142ccaa6d
142cca9b4  mov      eax, dword ptr [rcx + 0x10]
142cca9b7  cmp      eax, -1
142cca9ba  jne      0x142cca9a0
142cca9bc  imul     rax, rdx, 0x41
142cca9c0  mov      rcx, rax
142cca9c3  shr      rcx, 0x16
142cca9c7  xor      rcx, rax
142cca9ca  and      rcx, r8
142cca9cd  mov      eax, dword ptr [r15 + rcx*4]
142cca9d1  jmp      0x142ccaa90
142cca9d6  test     rcx, rcx
142cca9d9  je       0x142cca93c
142cca9df  cmp      dword ptr [rcx + 0x18], -1
142cca9e3  jne      0x142ccac0c
142cca9e9  mov      eax, dword ptr [rsp + 0x30]
142cca9ed  mov      dword ptr [rcx + 0x18], eax
142cca9f0  movsxd   rax, dword ptr [rcx + 0x14]
142cca9f4  mov      edx, dword ptr [rbx]
142cca9f6  lea      rcx, [rax + rax*2]
142cca9fa  shl      rcx, 5
142cca9fe  add      rcx, qword ptr [r12 + 0x20]
142ccaa03  cmp      r10d, edx
142ccaa06  jne      0x142ccaa0f
142ccaa08  mov      eax, dword ptr [r9 + r11 + 0x40]
142ccaa0d  jmp      0x142ccaa1a
142ccaa0f  mov      eax, dword ptr [r9 + r11 + 0x3c]
142ccaa14  cmp      r10d, eax
142ccaa17  cmove    eax, edx
142ccaa1a  mov      r8d, dword ptr [rcx + 0x38]
142ccaa1e  cmp      r14d, r8d
142ccaa21  jne      0x142ccaa2b
142ccaa23  mov      edx, dword ptr [rcx + 0x40]
142ccaa26  mov      dword ptr [rcx + 0x44], eax
142ccaa29  jmp      0x142ccaa43
142ccaa2b  mov      edx, dword ptr [rcx + 0x3c]
142ccaa2e  cmp      r14d, edx
142ccaa31  cmove    edx, r8d
142ccaa35  cmp      r14d, dword ptr [rcx + 0x3c]
142ccaa39  jne      0x142ccaa40
142ccaa3b  mov      dword ptr [rcx + 0x48], eax
142ccaa3e  jmp      0x142ccaa43
142ccaa40  mov      dword ptr [rcx + 0x4c], eax
142ccaa43  cmp      r10d, dword ptr [rbx]
142ccaa46  jne      0x142ccaa52
142ccaa48  mov      dword ptr [r9 + r11 + 0x44], edx
142ccaa4d  jmp      0x142ccac0c
142ccaa52  cmp      r10d, dword ptr [r9 + r11 + 0x3c]
142ccaa57  jne      0x142ccaa63
142ccaa59  mov      dword ptr [r9 + r11 + 0x48], edx
142ccaa5e  jmp      0x142ccac0c
142ccaa63  mov      dword ptr [r9 + r11 + 0x4c], edx
142ccaa68  jmp      0x142ccac0c
142ccaa6d  test     rcx, rcx
142ccaa70  jne      0x142ccac05
142ccaa76  imul     rax, rdx, 0x41
142ccaa7a  mov      rcx, rax
142ccaa7d  shr      rcx, 0x16
142ccaa81  xor      rcx, rax
142ccaa84  and      rcx, r8
142ccaa87  mov      eax, dword ptr [r15 + rcx*4]
142ccaa8b  cmp      eax, -1
142ccaa8e  je       0x142ccaab4
142ccaa90  movsxd   r8, eax
142ccaa93  shl      r8, 5
142ccaa97  add      r8, rdi
142ccaa9a  cmp      qword ptr [r8 + 8], rbx
142ccaa9e  je       0x142ccaaab
142ccaaa0  mov      eax, dword ptr [r8 + 0x10]
142ccaaa4  cmp      eax, -1
142ccaaa7  jne      0x142ccaa90
142ccaaa9  jmp      0x142ccaab4
142ccaaab  test     r8, r8
142ccaaae  jne      0x142ccabe1
142ccaab4  imul     rsi, rdx, 0x41
142ccaab8  imul     eax, edx, 0x41
142ccaabb  mov      edx, dword ptr [rsp + 0x40]
142ccaabf  shr      rsi, 0x16
142ccaac3  xor      esi, eax
142ccaac5  and      esi, dword ptr [rsp + 0x38]
142ccaac9  cmp      edx, -1
142ccaacc  jne      0x142ccabaf
142ccaad2  mov      eax, r13d
142ccaad5  test     r13d, r13d
142ccaad8  jns      0x142ccaade
142ccaada  lea      eax, [r13 + 1]
142ccaade  sar      eax, 1
142ccaae0  mov      edx, 0x10
142ccaae5  lea      r14d, [rax + r13]
142ccaae9  mov      eax, 2
142ccaaee  cmp      r14d, 2
142ccaaf2  cmovl    r14d, eax
142ccaaf6  lea      rax, [rip + 0x2aff03]
142ccaafd  mov      ecx, r14d
142ccab00  mov      qword ptr [rsp + 0x20], rax
142ccab05  shl      ecx, 5
142ccab08  xor      r9d, r9d
142ccab0b  mov      r8, rax
142ccab0e  call     0x142cadee0
142ccab13  movsxd   r8, r14d
142ccab16  xor      edx, edx
142ccab18  shl      r8, 5
142ccab1c  mov      rcx, rax
142ccab1f  mov      r15, rax
142ccab22  call     0x142efe950
142ccab27  movsxd   r13, r13d
142ccab2a  mov      rdx, rdi
142ccab2d  mov      r12, r13
142ccab30  mov      rcx, r15
142ccab33  shl      r12, 5
142ccab37  mov      r8, r12
142ccab3a  call     0x142efe2b0
142ccab3f  mov      edx, dword ptr [rsp + 0x48]
142ccab43  lea      eax, [r14 - 1]
142ccab47  movsxd   rcx, eax
142ccab4a  mov      dword ptr [rsp + 0x40], edx
142ccab4e  cmp      r13, rcx
142ccab51  jge      0x142ccab6e
142ccab53  lea      eax, [rdx + 1]
142ccab56  lea      rdx, [r15 + 0x10]
142ccab5a  add      rdx, r12
142ccab5d  sub      rcx, r13
142ccab60  mov      dword ptr [rdx], eax
142ccab62  lea      rdx, [rdx + 0x20]
142ccab66  inc      eax
142ccab68  sub      rcx, 1
142ccab6c  jne      0x142ccab60
142ccab6e  movsxd   rax, r14d
142ccab71  mov      rcx, rdi
142ccab74  shl      rax, 5
142ccab78  mov      dword ptr [rax + r15 - 0x10], 0xffffffff
142ccab81  call     0x142cadf00
142ccab86  mov      r9, qword ptr [rsp + 0x70]
142ccab8b  mov      rdi, r15
142ccab8e  mov      r10, qword ptr [rbp - 0x50]
142ccab92  mov      r13d, r14d
142ccab95  mov      r11, qword ptr [rbp - 0x40]
142ccab99  mov      r15, qword ptr [rbp - 0x68]
142ccab9d  mov      edx, dword ptr [rsp + 0x40]
142ccaba1  mov      r12, qword ptr [rsp + 0x50]
142ccaba6  mov      dword ptr [rsp + 0x48], r14d
142ccabab  mov      r14, qword ptr [rbp - 0x30]
142ccabaf  movsxd   rax, edx
142ccabb2  shl      rax, 5
142ccabb6  movsxd   r8, edx
142ccabb9  shl      r8, 5
142ccabbd  add      r8, rdi
142ccabc0  mov      eax, dword ptr [rax + rdi + 0x10]
142ccabc4  mov      dword ptr [rsp + 0x40], eax
142ccabc8  mov      dword ptr [r8 + 0x10], edx
142ccabcc  mov      qword ptr [r8 + 8], rbx
142ccabd0  mov      eax, dword ptr [r15 + rsi*4]
142ccabd4  mov      dword ptr [r8 + 0x10], eax
142ccabd8  mov      dword ptr [r15 + rsi*4], edx
142ccabdc  mov      rsi, qword ptr [rsp + 0x68]
142ccabe1  mov      edx, dword ptr [rsp + 0x30]
142ccabe5  mov      qword ptr [r8 + 8], rbx
142ccabe9  lea      rbx, [r11 + 0x38]
142ccabed  add      rbx, r9
142ccabf0  mov      dword ptr [r8], r10d
142ccabf3  mov      dword ptr [r8 + 4], r14d
142ccabf7  mov      dword ptr [r8 + 0x14], edx
142ccabfb  mov      dword ptr [r8 + 0x18], 0xffffffff
142ccac03  jmp      0x142ccac10
142ccac05  lea      rbx, [r11 + 0x38]
142ccac09  add      rbx, r9
142ccac0c  mov      edx, dword ptr [rsp + 0x30]
142ccac10  mov      ecx, dword ptr [rsp + 0x34]
142ccac14  inc      rsi
142ccac17  inc      ecx
142ccac19  mov      qword ptr [rsp + 0x68], rsi
142ccac1e  mov      dword ptr [rsp + 0x34], ecx
142ccac22  cmp      rsi, 3
142ccac26  jl       0x142cca8a0
142ccac2c  inc      edx
142ccac2e  add      r9, 0x60
142ccac32  sub      qword ptr [rsp + 0x78], 1
142ccac38  mov      dword ptr [rsp + 0x30], edx
142ccac3c  mov      qword ptr [rsp + 0x70], r9
142ccac41  jne      0x142cca880
142ccac47  lea      r14, [rip + 0x2afdb2]
142ccac4e  jmp      0x142ccac54
142ccac50  mov      rdi, qword ptr [rbp - 0x80]
142ccac54  movsxd   rbx, dword ptr [rsp + 0x3c]
142ccac59  xor      r9d, r9d
142ccac5c  mov      rsi, qword ptr [rsp + 0x58]
142ccac61  mov      ecx, ebx
142ccac63  shl      ecx, 4
142ccac66  mov      r8, r14
142ccac69  mov      edx, 0x10
142ccac6e  mov      qword ptr [rsp + 0x20], r14
142ccac73  mov      dword ptr [rsi + 0x1c], ebx
142ccac76  call     0x142cadee0
142ccac7b  mov      r8, rbx
142ccac7e  mov      qword ptr [rsi + 8], rax
142ccac82  shl      r8, 4
142ccac86  xor      edx, edx
142ccac88  mov      rcx, rax
142ccac8b  call     0x142efe950
142ccac90  test     rbx, rbx
142ccac93  jle      0x142ccacce
142ccac95  mov      rdx, qword ptr [rsp + 0x60]
142ccac9a  xor      ecx, ecx
142ccac9c  nop      dword ptr [rax]
142ccaca0  mov      rax, qword ptr [rdx]
142ccaca3  lea      rcx, [rcx + 0x10]
142ccaca7  movaps   xmm0, xmmword ptr [rip + 0x2b9d52]
142ccacae  movups   xmm1, xmmword ptr [rcx + rax - 0x10]
142ccacb3  mov      rax, qword ptr [rsi + 8]
142ccacb7  shufps   xmm1, xmm1, 0x27
142ccacbb  movss    xmm1, xmm0
142ccacbf  shufps   xmm1, xmm1, 0x27
142ccacc3  movups   xmmword ptr [rcx + rax - 0x10], xmm1
142ccacc8  sub      rbx, 1
142ccaccc  jne      0x142ccaca0
142ccacce  mov      eax, dword ptr [r12 + 0x2c]
142ccacd3  xor      r9d, r9d
142ccacd6  mov      r8, r14
142ccacd9  mov      dword ptr [r12 + 0x38], 0
142ccace2  mov      edx, 0x10
142ccace7  mov      qword ptr [rsp + 0x20], r14
142ccacec  lea      eax, [rax*2 - 1]
142ccacf3  lea      ecx, [rax + rax*4]
142ccacf6  mov      dword ptr [r12 + 0x3c], eax
142ccacfb  shl      ecx, 4
142ccacfe  call     0x142cadee0
142ccad03  mov      r8d, dword ptr [r12 + 0x2c]
142ccad08  lea      r9, [rbp + 0x40]
142ccad0c  mov      rdx, qword ptr [r12 + 0x20]
142ccad11  mov      rcx, r12
142ccad14  mov      qword ptr [r12 + 0x30], rax
142ccad19  lea      rax, [rbp + 0xc40]
142ccad20  mov      qword ptr [rsp + 0x20], rax
142ccad25  call     0x142ccb1b0
142ccad2a  mov      r8d, eax
142ccad2d  mov      rdx, rsi
142ccad30  mov      rcx, r12
142ccad33  call     0x142ccad80
142ccad38  mov      rcx, r15
142ccad3b  call     0x142cadf00
142ccad40  mov      rcx, rdi
142ccad43  call     0x142cadf00
142ccad48  mov      al, 1
142ccad4a  mov      r15, qword ptr [rsp + 0x21d8]
142ccad52  mov      rcx, qword ptr [rbp + 0x1ff0]
142ccad59  xor      rcx, rsp
142ccad5c  call     0x1426c3d40
142ccad61  add      rsp, 0x2180
142ccad68  pop      r14
142ccad6a  pop      r13
142ccad6c  pop      r12
142ccad6e  pop      rdi
142ccad6f  pop      rsi
142ccad70  pop      rbx
142ccad71  pop      rbp
142ccad72  ret      
### FUNC 0x142ccad80 0x142ccb052 len=722
142ccad80  mov      qword ptr [rsp + 0x18], rbx
142ccad85  push     rbp
142ccad86  push     rsi
142ccad87  push     rdi
142ccad88  push     r12
142ccad8a  push     r13
142ccad8c  push     r14
142ccad8e  push     r15
142ccad90  sub      rsp, 0x240
142ccad97  mov      rax, qword ptr [rip + 0xdfb1a2]
142ccad9e  xor      rax, rsp
142ccada1  mov      qword ptr [rsp + 0x230], rax
142ccada9  movsxd   rbx, dword ptr [rcx + 0x2c]
142ccadad  lea      rdi, [rip + 0x2afc4c]
142ccadb4  mov      rbp, rcx
142ccadb7  mov      dword ptr [rdx + 0x20], ebx
142ccadba  mov      ecx, ebx
142ccadbc  mov      qword ptr [rsp + 0x20], rdi
142ccadc1  mov      r12d, r8d
142ccadc4  shl      ecx, 5
142ccadc7  mov      r15, rdx
142ccadca  xor      r9d, r9d
142ccadcd  mov      r8, rdi
142ccadd0  mov      edx, 0x10
142ccadd5  call     0x142cadee0
142ccadda  mov      r8, rbx
142ccaddd  mov      qword ptr [r15 + 0x10], rax
142ccade1  shl      r8, 5
142ccade5  xor      edx, edx
142ccade7  mov      rcx, rax
142ccadea  call     0x142efe950
142ccadef  mov      ecx, dword ptr [rbp + 0x38]
142ccadf2  xor      r9d, r9d
142ccadf5  mov      rbx, qword ptr [r15 + 0x10]
142ccadf9  mov      r8, rdi
142ccadfc  mov      dword ptr [r15 + 0x18], ecx
142ccae00  mov      edx, 0x10
142ccae05  shl      ecx, 5
142ccae08  mov      qword ptr [rsp + 0x20], rdi
142ccae0d  call     0x142cadee0
142ccae12  movsxd   r8, dword ptr [r15 + 0x18]
142ccae16  xor      edx, edx
142ccae18  shl      r8, 5
142ccae1c  mov      rcx, rax
142ccae1f  mov      qword ptr [r15], rax
142ccae22  call     0x142efe950
142ccae27  movdqa   xmm3, xmmword ptr [rip + 0x453291]
142ccae2f  mov      r11d, 1
142ccae35  maxps    xmm3, xmmword ptr [rip + 0x921ed4]
142ccae3c  mov      r9, qword ptr [r15]
142ccae3f  xor      r13d, r13d
142ccae42  mov      r14d, r11d
142ccae45  mov      dword ptr [rsp + 0x30], r12d
142ccae4a  mov      esi, r13d
142ccae4d  mov      edi, r11d
142ccae50  movsxd   rax, dword ptr [rsp + rdi*4 + 0x2c]
142ccae55  mov      rcx, rdi
142ccae58  mov      r8, qword ptr [rbp + 0x30]
142ccae5c  dec      rdi
142ccae5f  lea      rdx, [rax + rax*4]
142ccae63  add      rdx, rdx
142ccae66  mov      eax, dword ptr [r8 + rdx*8 + 0x40]
142ccae6b  cmp      esi, eax
142ccae6d  cmovg    eax, esi
142ccae70  mov      esi, eax
142ccae72  mov      eax, dword ptr [r8 + rdx*8 + 0x3c]
142ccae77  test     eax, eax
142ccae79  jle      0x142ccaf14
142ccae7f  mov      rcx, qword ptr [r8 + rdx*8 + 0x28]
142ccae84  mov      r10d, r13d
142ccae87  mov      byte ptr [r9 + 0x1f], al
142ccae8b  mov      rax, rbx
142ccae8e  sub      rax, qword ptr [r15 + 0x10]
142ccae92  sar      rax, 5
142ccae96  mov      dword ptr [r9 + 0x18], eax
142ccae9a  mov      byte ptr [r9 + 0x1e], 3
142ccae9f  movzx    eax, word ptr [r8 + rdx*8 + 0x44]
142ccaea5  mov      word ptr [r9 + 0x1c], ax
142ccaeaa  cmp      dword ptr [r8 + rdx*8 + 0x3c], r13d
142ccaeaf  jle      0x142ccaf0d
142ccaeb1  add      rcx, 0x3c
142ccaeb5  nop      word ptr [rax + rax]
142ccaec0  mov      eax, dword ptr [rcx - 4]
142ccaec3  lea      rcx, [rcx + 0x60]
142ccaec7  mov      dword ptr [rbx], eax
142ccaec9  inc      r10d
142ccaecc  mov      eax, dword ptr [rcx - 0x60]
142ccaecf  mov      dword ptr [rbx + 4], eax
142ccaed2  mov      eax, dword ptr [rcx - 0x5c]
142ccaed5  mov      dword ptr [rbx + 8], eax
142ccaed8  mov      eax, dword ptr [rcx - 0x58]
142ccaedb  mov      dword ptr [rbx + 0xc], eax
142ccaede  mov      eax, dword ptr [rcx - 0x54]
142ccaee1  mov      dword ptr [rbx + 0x10], eax
142ccaee4  mov      eax, dword ptr [rcx - 0x50]
142ccaee7  mov      dword ptr [rbx + 0x14], eax
142ccaeea  movzx    eax, word ptr [rcx - 0x4c]
142ccaeee  mov      word ptr [rbx + 0x18], ax
142ccaef2  movzx    eax, word ptr [rcx - 0x4a]
142ccaef6  mov      word ptr [rbx + 0x1a], ax
142ccaefa  movzx    eax, word ptr [rcx - 0x48]
142ccaefe  mov      word ptr [rbx + 0x1c], ax
142ccaf02  add      rbx, 0x20
142ccaf06  cmp      r10d, dword ptr [r8 + rdx*8 + 0x3c]
142ccaf0b  jl       0x142ccaec0
142ccaf0d  mov      eax, 0xffffffff
142ccaf12  jmp      0x142ccaf4a
142ccaf14  mov      dword ptr [r9 + 0x18], r13d
142ccaf18  mov      byte ptr [r9 + 0x1f], r13b
142ccaf1c  movzx    eax, byte ptr [r8 + rdx*8 + 0x30]
142ccaf22  mov      byte ptr [r9 + 0x1e], al
142ccaf26  movzx    eax, word ptr [r8 + rdx*8 + 0x44]
142ccaf2c  mov      word ptr [r9 + 0x1c], ax
142ccaf31  mov      eax, dword ptr [r8 + rdx*8 + 0x38]
142ccaf36  mov      dword ptr [rsp + rdi*4 + 0x30], eax
142ccaf3a  lea      rdi, [rcx + 1]
142ccaf3e  mov      eax, dword ptr [r8 + rdx*8 + 0x34]
142ccaf43  mov      dword ptr [rsp + rcx*4 + 0x30], eax
142ccaf47  mov      eax, r11d
142ccaf4a  movups   xmm1, xmmword ptr [r8 + rdx*8]
142ccaf4f  add      r14d, eax
142ccaf52  subps    xmm1, xmm3
142ccaf55  mov      rax, r9
142ccaf58  movaps   xmm2, xmm3
142ccaf5b  addps    xmm2, xmmword ptr [r8 + rdx*8 + 0x10]
142ccaf61  movss    dword ptr [r9], xmm1
142ccaf66  movaps   xmm0, xmm1
142ccaf69  shufps   xmm0, xmm1, 0x55
142ccaf6d  movss    dword ptr [r9 + 4], xmm0
142ccaf73  movaps   xmm0, xmm2
142ccaf76  movss    dword ptr [r9 + 0xc], xmm2
142ccaf7c  shufps   xmm0, xmm2, 0x55
142ccaf80  movss    dword ptr [r9 + 0x10], xmm0
142ccaf86  shufps   xmm2, xmm2, 0xaa
142ccaf8a  movss    dword ptr [r9 + 0x14], xmm2
142ccaf90  shufps   xmm1, xmm1, 0xaa
142ccaf94  movss    dword ptr [r9 + 8], xmm1
142ccaf9a  add      r9, 0x20
142ccaf9e  mov      qword ptr [r8 + rdx*8 + 0x20], rax
142ccafa3  test     r14d, r14d
142ccafa6  jne      0x142ccae50
142ccafac  mov      dword ptr [rsp + 0x30], r12d
142ccafb1  mov      r10, r11
142ccafb4  nop      dword ptr [rax]
142ccafb8  nop      dword ptr [rax + rax]
142ccafc0  movsxd   rax, dword ptr [rsp + r10*4 + 0x2c]
142ccafc5  mov      rbx, r10
142ccafc8  mov      r9, qword ptr [rbp + 0x30]
142ccafcc  dec      r10
142ccafcf  mov      edi, r11d
142ccafd2  dec      r11d
142ccafd5  lea      r8, [rax + rax*4]
142ccafd9  add      r8, r8
142ccafdc  cmp      dword ptr [r9 + r8*8 + 0x3c], r13d
142ccafe1  jg       0x142ccb01e
142ccafe3  movsxd   rax, dword ptr [r9 + r8*8 + 0x38]
142ccafe8  lea      r11d, [rdi + 1]
142ccafec  mov      rdx, qword ptr [r9 + r8*8 + 0x20]
142ccaff1  lea      rcx, [rax + rax*4]
142ccaff5  add      rcx, rcx
142ccaff8  mov      rax, qword ptr [r9 + rcx*8 + 0x20]
142ccaffd  sub      rax, rdx
142ccb000  sar      rax, 5
142ccb004  mov      dword ptr [rdx + 0x18], eax
142ccb007  mov      eax, dword ptr [r9 + r8*8 + 0x38]
142ccb00c  mov      dword ptr [rsp + r10*4 + 0x30], eax
142ccb011  lea      r10, [rbx + 1]
142ccb015  mov      eax, dword ptr [r9 + r8*8 + 0x34]
142ccb01a  mov      dword ptr [rsp + rbx*4 + 0x30], eax
142ccb01e  test     r11d, r11d
142ccb021  jne      0x142ccafc0
142ccb023  mov      dword ptr [r15 + 0x24], esi
142ccb027  mov      rcx, qword ptr [rsp + 0x230]
142ccb02f  xor      rcx, rsp
142ccb032  call     0x1426c3d40
142ccb037  mov      rbx, qword ptr [rsp + 0x290]
142ccb03f  add      rsp, 0x240
142ccb046  pop      r15
142ccb048  pop      r14
142ccb04a  pop      r13
142ccb04c  pop      r12
142ccb04e  pop      rdi
142ccb04f  pop      rsi
142ccb050  pop      rbp
142ccb051  ret      
