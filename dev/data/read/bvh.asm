### FUNC 0x142ccb060 0x142ccb1a1 len=321
142ccb060  mov      qword ptr [rsp + 8], rbx
142ccb065  mov      qword ptr [rsp + 0x10], rbp
142ccb06a  mov      qword ptr [rsp + 0x18], rsi
142ccb06f  push     rdi
142ccb070  sub      rsp, 0x30
142ccb074  lea      eax, [rdx - 1]
142ccb077  mov      rbx, rcx
142ccb07a  test     edx, eax
142ccb07c  je       0x142ccb0a2
142ccb07e  mov      eax, edx
142ccb080  sar      eax, 1
142ccb082  or       eax, edx
142ccb084  mov      ecx, eax
142ccb086  sar      ecx, 2
142ccb089  or       ecx, eax
142ccb08b  mov      eax, ecx
142ccb08d  sar      eax, 4
142ccb090  or       eax, ecx
142ccb092  mov      ecx, eax
142ccb094  sar      ecx, 8
142ccb097  or       ecx, eax
142ccb099  mov      edx, ecx
142ccb09b  sar      edx, 0x10
142ccb09e  or       edx, ecx
142ccb0a0  inc      edx
142ccb0a2  lea      rdi, [rip + 0x2af957]
142ccb0a9  mov      dword ptr [rbx + 0x20], edx
142ccb0ac  lea      ecx, [rdx*4]
142ccb0b3  mov      qword ptr [rsp + 0x20], rdi
142ccb0b8  mov      r8, rdi
142ccb0bb  xor      r9d, r9d
142ccb0be  mov      edx, 0x10
142ccb0c3  call     0x142cadee0
142ccb0c8  mov      ebp, dword ptr [rbx + 0x20]
142ccb0cb  xor      esi, esi
142ccb0cd  mov      qword ptr [rbx + 0x18], rax
142ccb0d1  mov      edx, esi
142ccb0d3  test     ebp, ebp
142ccb0d5  jle      0x142ccb0fb
142ccb0d7  mov      ecx, esi
142ccb0d9  nop      dword ptr [rax]
142ccb0e0  mov      rax, qword ptr [rbx + 0x18]
142ccb0e4  lea      rcx, [rcx + 4]
142ccb0e8  inc      edx
142ccb0ea  mov      dword ptr [rcx + rax - 4], 0xffffffff
142ccb0f2  mov      ebp, dword ptr [rbx + 0x20]
142ccb0f5  cmp      edx, ebp
142ccb0f7  jl       0x142ccb0e0
142ccb0f9  test     ebp, ebp
142ccb0fb  jne      0x142ccb110
142ccb0fd  mov      qword ptr [rbx], rsi
142ccb100  mov      qword ptr [rbx + 8], rsi
142ccb104  mov      dword ptr [rbx + 0x10], esi
142ccb107  mov      dword ptr [rbx + 0x14], 0xffffffff
142ccb10e  jmp      0x142ccb18c
142ccb110  mov      ecx, ebp
142ccb112  mov      qword ptr [rsp + 0x20], rdi
142ccb117  shl      ecx, 5
142ccb11a  xor      r9d, r9d
142ccb11d  mov      r8, rdi
142ccb120  mov      edx, 0x10
142ccb125  call     0x142cadee0
142ccb12a  movsxd   r8, ebp
142ccb12d  xor      edx, edx
142ccb12f  shl      r8, 5
142ccb133  mov      rcx, rax
142ccb136  mov      rdi, rax
142ccb139  call     0x142efe950
142ccb13e  lea      eax, [rbp - 1]
142ccb141  mov      qword ptr [rbx], rdi
142ccb144  mov      dword ptr [rbx + 0xc], ebp
142ccb147  mov      dword ptr [rbx + 8], esi
142ccb14a  mov      qword ptr [rbx + 0x10], rsi
142ccb14e  test     eax, eax
142ccb150  jle      0x142ccb17a
142ccb152  mov      rdx, rsi
142ccb155  nop      word ptr [rax + rax]
142ccb160  mov      rax, qword ptr [rbx]
142ccb163  lea      ecx, [rsi + 1]
142ccb166  mov      esi, ecx
142ccb168  lea      rdx, [rdx + 0x20]
142ccb16c  mov      dword ptr [rdx + rax - 0x10], ecx
142ccb170  mov      ebp, dword ptr [rbx + 0xc]
142ccb173  lea      eax, [rbp - 1]
142ccb176  cmp      ecx, eax
142ccb178  jl       0x142ccb160
142ccb17a  mov      rax, qword ptr [rbx]
142ccb17d  movsxd   rcx, ebp
142ccb180  shl      rcx, 5
142ccb184  mov      dword ptr [rcx + rax - 0x10], 0xffffffff
142ccb18c  mov      rbx, qword ptr [rsp + 0x40]
142ccb191  mov      rbp, qword ptr [rsp + 0x48]
142ccb196  mov      rsi, qword ptr [rsp + 0x50]
142ccb19b  add      rsp, 0x30
142ccb19f  pop      rdi
142ccb1a0  ret      
### FUNC 0x142ccb1b0 0x142ccb2db len=299
142ccb1b0  mov      dword ptr [rsp + 0x18], r8d
142ccb1b5  mov      qword ptr [rsp + 8], rcx
142ccb1ba  push     rbx
142ccb1bb  push     rbp
142ccb1bc  push     r12
142ccb1be  push     r13
142ccb1c0  push     r14
142ccb1c2  push     r15
142ccb1c4  sub      rsp, 0x98
142ccb1cb  mov      r12, qword ptr [rsp + 0xf0]
142ccb1d3  mov      r14, r9
142ccb1d6  movsxd   r9, r8d
142ccb1d9  mov      r13, rdx
142ccb1dc  mov      rbp, rcx
142ccb1df  mov      r11, r9
142ccb1e2  cmp      r9d, 4
142ccb1e6  jg       0x142ccb2a2
142ccb1ec  movsxd   rbx, dword ptr [rcx + 0x38]
142ccb1f0  xor      r8d, r8d
142ccb1f3  mov      rdx, qword ptr [rbp + 0x30]
142ccb1f7  mov      r15d, 0xffffffff
142ccb1fd  lea      eax, [rbx + 1]
142ccb200  mov      dword ptr [rcx + 0x38], eax
142ccb203  lea      rcx, [rbx + rbx*4]
142ccb207  add      rcx, rcx
142ccb20a  mov      qword ptr [rdx + rcx*8 + 0x20], r8
142ccb20f  mov      qword ptr [rdx + rcx*8 + 0x34], 0xffffffffffffffff
142ccb218  mov      qword ptr [rdx + rcx*8 + 0x28], r13
142ccb21d  mov      dword ptr [rdx + rcx*8 + 0x3c], r9d
142ccb222  movups   xmm0, xmmword ptr [r13]
142ccb227  movups   xmmword ptr [rdx + rcx*8], xmm0
142ccb22b  movups   xmm1, xmmword ptr [r13 + 0x10]
142ccb230  movups   xmmword ptr [rdx + rcx*8 + 0x10], xmm1
142ccb235  movzx    r8d, word ptr [r13 + 0x54]
142ccb23a  mov      word ptr [rdx + rcx*8 + 0x44], r8w
142ccb240  cmp      r9, 1
142ccb244  jle      0x142ccb281
142ccb246  lea      r9, [r13 + 0xb4]
142ccb24d  dec      r11
142ccb250  movups   xmm0, xmmword ptr [rdx + rcx*8]
142ccb254  movups   xmm1, xmmword ptr [rdx + rcx*8 + 0x10]
142ccb259  minps    xmm0, xmmword ptr [r9 - 0x54]
142ccb25e  maxps    xmm1, xmmword ptr [r9 - 0x44]
142ccb263  lea      r9, [r9 + 0x60]
142ccb267  movups   xmmword ptr [rdx + rcx*8], xmm0
142ccb26b  movups   xmmword ptr [rdx + rcx*8 + 0x10], xmm1
142ccb270  or       r8w, word ptr [r9 - 0x60]
142ccb275  mov      word ptr [rdx + rcx*8 + 0x44], r8w
142ccb27b  sub      r11, 1
142ccb27f  jne      0x142ccb250
142ccb281  mov      dword ptr [rdx + rcx*8 + 0x40], 1
142ccb289  mov      eax, ebx
142ccb28b  mov      dword ptr [rdx + rcx*8 + 0x30], r15d
142ccb290  add      rsp, 0x98
142ccb297  pop      r15
142ccb299  pop      r14
142ccb29b  pop      r13
142ccb29d  pop      r12
142ccb29f  pop      rbp
142ccb2a0  pop      rbx
142ccb2a1  ret      
142ccb2a2  movups   xmm3, xmmword ptr [rdx + 0x20]
142ccb2a6  lea      rcx, [r9 - 1]
142ccb2aa  movaps   xmm1, xmm3
142ccb2ad  cmp      r11, 1
142ccb2b1  jle      0x142ccb2d0
142ccb2b3  lea      rax, [rdx + 0x80]
142ccb2ba  mov      rdx, rcx
142ccb2bd  nop      dword ptr [rax]
142ccb2c0  minps    xmm3, xmmword ptr [rax]
142ccb2c3  maxps    xmm1, xmmword ptr [rax]
142ccb2c6  lea      rax, [rax + 0x60]
142ccb2ca  sub      rdx, 1
142ccb2ce  jne      0x142ccb2c0
142ccb2d0  movss    xmm2, dword ptr [rip + 0x2be4ec]
142ccb2d8  subps    xmm1, xmm3
### FUNC 0x142ccb2db 0x142ccb462 len=391
142ccb2db  mov      qword ptr [rsp + 0xd8], rsi
142ccb2e3  mov      qword ptr [rsp + 0x90], rdi
142ccb2eb  comiss   xmm1, xmm2
142ccb2ee  jae      0x142ccb462
142ccb2f4  movaps   xmm0, xmm1
142ccb2f7  shufps   xmm0, xmm1, 0x55
142ccb2fb  comiss   xmm0, xmm2
142ccb2fe  jae      0x142ccb462
142ccb304  movaps   xmm0, xmm1
142ccb307  shufps   xmm0, xmm1, 0xaa
142ccb30b  comiss   xmm0, xmm2
142ccb30e  jae      0x142ccb462
142ccb314  movups   xmm2, xmmword ptr [r13]
142ccb319  movups   xmm1, xmmword ptr [r13 + 0x10]
142ccb31e  cmp      r11, 1
142ccb322  jle      0x142ccb341
142ccb324  lea      rax, [r13 + 0x60]
142ccb328  nop      dword ptr [rax + rax]
142ccb330  minps    xmm2, xmmword ptr [rax]
142ccb333  maxps    xmm1, xmmword ptr [rax + 0x10]
142ccb337  lea      rax, [rax + 0x60]
142ccb33b  sub      rcx, 1
142ccb33f  jne      0x142ccb330
142ccb341  movaps   xmm3, xmm1
142ccb344  xor      r8d, r8d
142ccb347  subps    xmm3, xmm2
142ccb34a  mov      edx, 2
142ccb34f  movaps   xmm4, xmm3
142ccb352  shufps   xmm4, xmm3, 0x55
142ccb356  comiss   xmm3, xmm4
142ccb359  jbe      0x142ccb36c
142ccb35b  movaps   xmm0, xmm3
142ccb35e  shufps   xmm0, xmm3, 0xaa
142ccb362  comiss   xmm3, xmm0
142ccb365  jbe      0x142ccb36c
142ccb367  mov      edx, r8d
142ccb36a  jmp      0x142ccb37d
142ccb36c  shufps   xmm3, xmm3, 0xaa
142ccb370  mov      r10d, 1
142ccb376  comiss   xmm4, xmm3
142ccb379  cmova    edx, r10d
142ccb37d  movsxd   rbp, dword ptr [rbp + 0x38]
142ccb381  mov      ebx, r9d
142ccb384  mov      rcx, qword ptr [rsp + 0xd0]
142ccb38c  mov      r9, r14
142ccb38f  shr      ebx, 1
142ccb391  mov      qword ptr [rsp + 0x20], r12
142ccb396  lea      eax, [rbp + 1]
142ccb399  mov      rdi, qword ptr [rcx + 0x30]
142ccb39d  lea      rsi, [rbp*4]
142ccb3a5  mov      dword ptr [rcx + 0x38], eax
142ccb3a8  add      rsi, rbp
142ccb3ab  add      rsi, rsi
142ccb3ae  mov      qword ptr [rdi + rsi*8 + 0x20], r8
142ccb3b3  mov      qword ptr [rdi + rsi*8 + 0x28], r8
142ccb3b8  mov      qword ptr [rdi + rsi*8 + 0x3c], r8
142ccb3bd  mov      dword ptr [rdi + rsi*8 + 0x30], edx
142ccb3c1  mov      rdx, r13
142ccb3c4  mov      word ptr [rdi + rsi*8 + 0x44], r8w
142ccb3ca  mov      r8d, ebx
142ccb3cd  movups   xmmword ptr [rdi + rsi*8], xmm2
142ccb3d1  mov      qword ptr [rdi + rsi*8 + 0x34], 0xffffffffffffffff
142ccb3da  movups   xmmword ptr [rdi + rsi*8 + 0x10], xmm1
142ccb3df  call     0x142ccb1b0
142ccb3e4  mov      r8d, dword ptr [rsp + 0xe0]
142ccb3ec  lea      rdx, [rbx + rbx*2]
142ccb3f0  sub      r8d, ebx
142ccb3f3  shl      rdx, 5
142ccb3f7  mov      rbx, qword ptr [rsp + 0xd0]
142ccb3ff  add      rdx, r13
142ccb402  mov      rcx, rbx
142ccb405  mov      dword ptr [rdi + rsi*8 + 0x34], eax
142ccb409  mov      r9, r14
142ccb40c  mov      qword ptr [rsp + 0x20], r12
142ccb411  call     0x142ccb1b0
142ccb416  movsxd   rcx, dword ptr [rdi + rsi*8 + 0x34]
142ccb41b  mov      dword ptr [rdi + rsi*8 + 0x38], eax
142ccb41f  mov      r10, qword ptr [rbx + 0x30]
142ccb423  cdqe     
142ccb425  lea      r9, [rcx + rcx*4]
142ccb429  shl      r9, 4
142ccb42d  lea      r8, [rax + rax*4]
142ccb431  mov      eax, ebp
142ccb433  add      r8, r8
142ccb436  mov      edx, dword ptr [r10 + r8*8 + 0x40]
142ccb43b  cmp      dword ptr [r9 + r10 + 0x40], edx
142ccb440  cmovg    edx, dword ptr [r9 + r10 + 0x40]
142ccb446  inc      edx
142ccb448  mov      dword ptr [rdi + rsi*8 + 0x40], edx
142ccb44c  movzx    ecx, word ptr [r10 + r8*8 + 0x44]
142ccb452  or       cx, word ptr [r9 + r10 + 0x44]
142ccb458  mov      word ptr [rdi + rsi*8 + 0x44], cx
142ccb45d  jmp      0x142ccbd37
### FUNC 0x142ccb462 0x142ccb481 len=31
142ccb462  movaps   xmmword ptr [rsp + 0x80], xmm6
142ccb46a  movaps   xmm2, xmm1
142ccb46d  movaps   xmmword ptr [rsp + 0x70], xmm7
142ccb472  xor      r8d, r8d
142ccb475  shufps   xmm2, xmm1, 0x55
142ccb479  mov      eax, 2
142ccb47e  comiss   xmm1, xmm2
### FUNC 0x142ccb481 0x142ccbc1c len=1947
142ccb481  movaps   xmmword ptr [rsp + 0x60], xmm8
142ccb487  movaps   xmmword ptr [rsp + 0x50], xmm9
142ccb48d  jbe      0x142ccb4a0
142ccb48f  movaps   xmm0, xmm1
142ccb492  shufps   xmm0, xmm1, 0xaa
142ccb496  comiss   xmm1, xmm0
142ccb499  jbe      0x142ccb4a0
142ccb49b  mov      eax, r8d
142ccb49e  jmp      0x142ccb4b4
142ccb4a0  movaps   xmm0, xmm1
142ccb4a3  mov      r10d, 1
142ccb4a9  shufps   xmm0, xmm1, 0xaa
142ccb4ad  comiss   xmm2, xmm0
142ccb4b0  cmova    eax, r10d
142ccb4b4  movss    xmm2, dword ptr [rip + 0x2af628]
142ccb4bc  mov      ecx, 4
142ccb4c1  movdqa   xmm0, xmmword ptr [rip + 0x2b62d7]
142ccb4c9  mov      r9d, eax
142ccb4cc  movaps   xmmword ptr [rsp + 0x40], xmm1
142ccb4d1  movaps   xmm1, xmmword ptr [rip + 0x921828]
142ccb4d8  mov      dword ptr [rsp + 0x30], eax
142ccb4dc  xorps    xmm0, xmm1
142ccb4df  divss    xmm2, dword ptr [rsp + r9*4 + 0x40]
142ccb4e6  lea      rax, [r14 + 0x20]
142ccb4ea  nop      word ptr [rax + rax]
142ccb4f0  movups   xmmword ptr [rax - 0x20], xmm1
142ccb4f4  movups   xmmword ptr [rax - 0x10], xmm0
142ccb4f8  mov      dword ptr [rax], r8d
142ccb4fb  movups   xmmword ptr [rax + 0x10], xmm1
142ccb4ff  movups   xmmword ptr [rax + 0x20], xmm0
142ccb503  mov      dword ptr [rax + 0x30], r8d
142ccb507  movups   xmmword ptr [rax + 0x40], xmm1
142ccb50b  movups   xmmword ptr [rax + 0x50], xmm0
142ccb50f  mov      dword ptr [rax + 0x60], r8d
142ccb513  movups   xmmword ptr [rax + 0x70], xmm1
142ccb517  movups   xmmword ptr [rax + 0x80], xmm0
142ccb51e  mov      dword ptr [rax + 0x90], r8d
142ccb525  movups   xmmword ptr [rax + 0xa0], xmm1
142ccb52c  movups   xmmword ptr [rax + 0xb0], xmm0
142ccb533  mov      dword ptr [rax + 0xc0], r8d
142ccb53a  movups   xmmword ptr [rax + 0xd0], xmm1
142ccb541  movups   xmmword ptr [rax + 0xe0], xmm0
142ccb548  mov      dword ptr [rax + 0xf0], r8d
142ccb54f  movups   xmmword ptr [rax + 0x100], xmm1
142ccb556  movups   xmmword ptr [rax + 0x110], xmm0
142ccb55d  mov      dword ptr [rax + 0x120], r8d
142ccb564  movups   xmmword ptr [rax + 0x130], xmm1
142ccb56b  movups   xmmword ptr [rax + 0x140], xmm0
142ccb572  mov      dword ptr [rax + 0x150], r8d
142ccb579  movups   xmmword ptr [rax + 0x160], xmm1
142ccb580  movups   xmmword ptr [rax + 0x170], xmm0
142ccb587  mov      dword ptr [rax + 0x180], r8d
142ccb58e  movups   xmmword ptr [rax + 0x190], xmm1
142ccb595  movups   xmmword ptr [rax + 0x1a0], xmm0
142ccb59c  mov      dword ptr [rax + 0x1b0], r8d
142ccb5a3  movups   xmmword ptr [rax + 0x1c0], xmm1
142ccb5aa  movups   xmmword ptr [rax + 0x1d0], xmm0
142ccb5b1  mov      dword ptr [rax + 0x1e0], r8d
142ccb5b8  movups   xmmword ptr [rax + 0x1f0], xmm1
142ccb5bf  movups   xmmword ptr [rax + 0x200], xmm0
142ccb5c6  mov      dword ptr [rax + 0x210], r8d
142ccb5cd  movups   xmmword ptr [rax + 0x220], xmm1
142ccb5d4  movups   xmmword ptr [rax + 0x230], xmm0
142ccb5db  mov      dword ptr [rax + 0x240], r8d
142ccb5e2  movups   xmmword ptr [rax + 0x250], xmm1
142ccb5e9  movups   xmmword ptr [rax + 0x260], xmm0
142ccb5f0  mov      dword ptr [rax + 0x270], r8d
142ccb5f7  movups   xmmword ptr [rax + 0x280], xmm1
142ccb5fe  movups   xmmword ptr [rax + 0x290], xmm0
142ccb605  mov      dword ptr [rax + 0x2a0], r8d
142ccb60c  movups   xmmword ptr [rax + 0x2b0], xmm1
142ccb613  movups   xmmword ptr [rax + 0x2c0], xmm0
142ccb61a  mov      dword ptr [rax + 0x2d0], r8d
142ccb621  lea      rax, [rax + 0x300]
142ccb628  sub      rcx, 1
142ccb62c  jne      0x142ccb4f0
142ccb632  movaps   xmmword ptr [rsp + 0x40], xmm3
142ccb637  mov      rbx, r8
142ccb63a  movss    xmm4, dword ptr [rsp + r9*4 + 0x40]
142ccb641  mov      edi, 0x3f
142ccb646  movss    xmm3, dword ptr [rip + 0x38f8be]
142ccb64e  cmp      r11, 4
142ccb652  jl       0x142ccb810
142ccb658  lea      r10, [r11 - 4]
142ccb65c  shr      r10, 2
142ccb660  lea      rdx, [r13 + 0x30]
142ccb664  inc      r10
142ccb667  lea      rbx, [r10*4]
142ccb66f  nop      
142ccb670  movups   xmm0, xmmword ptr [rdx - 0x10]
142ccb674  movaps   xmmword ptr [rsp + 0x40], xmm0
142ccb679  movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
142ccb680  subss    xmm1, xmm4
142ccb684  mulss    xmm1, xmm3
142ccb688  mulss    xmm1, xmm2
142ccb68c  cvttss2si eax, xmm1
142ccb690  test     eax, eax
142ccb692  jns      0x142ccb699
142ccb694  mov      eax, r8d
142ccb697  jmp      0x142ccb69e
142ccb699  cmp      eax, edi
142ccb69b  cmovg    eax, edi
142ccb69e  mov      dword ptr [rdx], eax
142ccb6a0  cdqe     
142ccb6a2  lea      rcx, [rax + rax*2]
142ccb6a6  shl      rcx, 4
142ccb6aa  inc      dword ptr [rcx + r14 + 0x20]
142ccb6af  movups   xmm0, xmmword ptr [rcx + r14]
142ccb6b4  movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
142ccb6ba  maxps    xmm1, xmmword ptr [rdx - 0x20]
142ccb6be  minps    xmm0, xmmword ptr [rdx - 0x30]
142ccb6c2  movups   xmmword ptr [rcx + r14], xmm0
142ccb6c7  movups   xmmword ptr [rcx + r14 + 0x10], xmm1
142ccb6cd  movups   xmm0, xmmword ptr [rdx + 0x50]
142ccb6d1  movaps   xmmword ptr [rsp + 0x40], xmm0
142ccb6d6  movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
142ccb6dd  subss    xmm1, xmm4
142ccb6e1  mulss    xmm1, xmm3
142ccb6e5  mulss    xmm1, xmm2
142ccb6e9  cvttss2si eax, xmm1
142ccb6ed  test     eax, eax
142ccb6ef  jns      0x142ccb6f6
142ccb6f1  mov      eax, r8d
142ccb6f4  jmp      0x142ccb6fb
142ccb6f6  cmp      eax, edi
142ccb6f8  cmovg    eax, edi
142ccb6fb  mov      dword ptr [rdx + 0x60], eax
142ccb6fe  cdqe     
142ccb700  lea      rcx, [rax + rax*2]
142ccb704  shl      rcx, 4
142ccb708  inc      dword ptr [rcx + r14 + 0x20]
142ccb70d  movups   xmm0, xmmword ptr [rcx + r14]
142ccb712  movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
142ccb718  maxps    xmm1, xmmword ptr [rdx + 0x40]
142ccb71c  minps    xmm0, xmmword ptr [rdx + 0x30]
142ccb720  movups   xmmword ptr [rcx + r14], xmm0
142ccb725  movups   xmmword ptr [rcx + r14 + 0x10], xmm1
142ccb72b  movups   xmm0, xmmword ptr [rdx + 0xb0]
142ccb732  movaps   xmmword ptr [rsp + 0x40], xmm0
142ccb737  movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
142ccb73e  subss    xmm1, xmm4
142ccb742  mulss    xmm1, xmm3
142ccb746  mulss    xmm1, xmm2
142ccb74a  cvttss2si eax, xmm1
142ccb74e  test     eax, eax
142ccb750  jns      0x142ccb757
142ccb752  mov      eax, r8d
142ccb755  jmp      0x142ccb75c
142ccb757  cmp      eax, edi
142ccb759  cmovg    eax, edi
142ccb75c  mov      dword ptr [rdx + 0xc0], eax
142ccb762  cdqe     
142ccb764  lea      rcx, [rax + rax*2]
142ccb768  shl      rcx, 4
142ccb76c  inc      dword ptr [rcx + r14 + 0x20]
142ccb771  movups   xmm0, xmmword ptr [rcx + r14]
142ccb776  movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
142ccb77c  maxps    xmm1, xmmword ptr [rdx + 0xa0]
142ccb783  minps    xmm0, xmmword ptr [rdx + 0x90]
142ccb78a  movups   xmmword ptr [rcx + r14], xmm0
142ccb78f  movups   xmmword ptr [rcx + r14 + 0x10], xmm1
142ccb795  movups   xmm0, xmmword ptr [rdx + 0x110]
142ccb79c  movaps   xmmword ptr [rsp + 0x40], xmm0
142ccb7a1  movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
142ccb7a8  subss    xmm1, xmm4
142ccb7ac  mulss    xmm1, xmm3
142ccb7b0  mulss    xmm1, xmm2
142ccb7b4  cvttss2si eax, xmm1
142ccb7b8  test     eax, eax
142ccb7ba  jns      0x142ccb7c1
142ccb7bc  mov      eax, r8d
142ccb7bf  jmp      0x142ccb7c6
142ccb7c1  cmp      eax, edi
142ccb7c3  cmovg    eax, edi
142ccb7c6  mov      dword ptr [rdx + 0x120], eax
142ccb7cc  cdqe     
142ccb7ce  lea      rcx, [rax + rax*2]
142ccb7d2  shl      rcx, 4
142ccb7d6  inc      dword ptr [rcx + r14 + 0x20]
142ccb7db  movups   xmm0, xmmword ptr [rcx + r14]
142ccb7e0  movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
142ccb7e6  minps    xmm0, xmmword ptr [rdx + 0xf0]
142ccb7ed  maxps    xmm1, xmmword ptr [rdx + 0x100]
142ccb7f4  add      rdx, 0x180
142ccb7fb  movups   xmmword ptr [rcx + r14], xmm0
142ccb800  movups   xmmword ptr [rcx + r14 + 0x10], xmm1
142ccb806  sub      r10, 1
142ccb80a  jne      0x142ccb670
142ccb810  cmp      rbx, r11
142ccb813  jge      0x142ccb891
142ccb815  lea      rdx, [rbx + rbx*2]
142ccb819  mov      r10, r11
142ccb81c  shl      rdx, 5
142ccb820  add      rdx, 0x30
142ccb824  add      rdx, r13
142ccb827  sub      r10, rbx
142ccb82a  movups   xmm0, xmmword ptr [rdx - 0x10]
142ccb82e  movaps   xmmword ptr [rsp + 0x40], xmm0
142ccb833  movss    xmm1, dword ptr [rsp + r9*4 + 0x40]
142ccb83a  subss    xmm1, xmm4
142ccb83e  mulss    xmm1, xmm3
142ccb842  mulss    xmm1, xmm2
142ccb846  cvttss2si eax, xmm1
142ccb84a  test     eax, eax
142ccb84c  jns      0x142ccb853
142ccb84e  mov      eax, r8d
142ccb851  jmp      0x142ccb858
142ccb853  cmp      eax, edi
142ccb855  cmovg    eax, edi
142ccb858  mov      dword ptr [rdx], eax
142ccb85a  cdqe     
142ccb85c  lea      rcx, [rax + rax*2]
142ccb860  shl      rcx, 4
142ccb864  inc      dword ptr [rcx + r14 + 0x20]
142ccb869  movups   xmm0, xmmword ptr [rcx + r14]
142ccb86e  movups   xmm1, xmmword ptr [rcx + r14 + 0x10]
142ccb874  minps    xmm0, xmmword ptr [rdx - 0x30]
142ccb878  maxps    xmm1, xmmword ptr [rdx - 0x20]
142ccb87c  add      rdx, 0x60
142ccb880  movups   xmmword ptr [rcx + r14], xmm0
142ccb885  movups   xmmword ptr [rcx + r14 + 0x10], xmm1
142ccb88b  sub      r10, 1
142ccb88f  jne      0x142ccb82a
142ccb891  mov      eax, dword ptr [r14 + 0x20]
142ccb895  lea      r10, [r14 + 0x40]
142ccb899  mov      dword ptr [r12 + 0x40], eax
142ccb89e  mov      ebx, 0x1f
142ccb8a3  movups   xmm0, xmmword ptr [r14]
142ccb8a7  mov      r9, r12
142ccb8aa  mov      edi, ebx
142ccb8ac  movups   xmmword ptr [r12], xmm0
142ccb8b1  movups   xmm1, xmmword ptr [r14 + 0x10]
142ccb8b6  movups   xmmword ptr [r12 + 0x10], xmm1
142ccb8bc  movups   xmm1, xmmword ptr [r12]
142ccb8c1  mov      edx, dword ptr [r9 + 0x40]
142ccb8c5  lea      r9, [r9 + 0xa0]
142ccb8cc  add      edx, dword ptr [r10 + 0x10]
142ccb8d0  lea      r10, [r10 + 0x60]
142ccb8d4  mov      dword ptr [r9 - 0x10], edx
142ccb8d8  movups   xmm0, xmmword ptr [r9 - 0x90]
142ccb8e0  minps    xmm1, xmmword ptr [r10 - 0x70]
142ccb8e5  maxps    xmm0, xmmword ptr [r10 - 0x60]
142ccb8ea  movups   xmmword ptr [r9 - 0x50], xmm1
142ccb8ef  movups   xmmword ptr [r9 - 0x40], xmm0
142ccb8f4  mov      ecx, dword ptr [r10 - 0x20]
142ccb8f8  add      ecx, edx
142ccb8fa  mov      dword ptr [r9 + 0x40], ecx
142ccb8fe  minps    xmm1, xmmword ptr [r10 - 0x40]
142ccb903  maxps    xmm0, xmmword ptr [r10 - 0x30]
142ccb908  movups   xmmword ptr [r9], xmm1
142ccb90c  movups   xmmword ptr [r9 + 0x10], xmm0
142ccb911  sub      rdi, 1
142ccb915  jne      0x142ccb8c1
142ccb917  mov      eax, dword ptr [r14 + 0xbf0]
142ccb91e  lea      r10, [r14 + 0xba0]
142ccb925  mov      dword ptr [r12 + 0x13a4], eax
142ccb92d  lea      r9, [r12 + 0x1340]
142ccb935  movups   xmm0, xmmword ptr [r14 + 0xbd0]
142ccb93d  movups   xmmword ptr [r12 + 0x1380], xmm0
142ccb946  movups   xmm1, xmmword ptr [r14 + 0xbe0]
142ccb94e  movups   xmmword ptr [r12 + 0x1390], xmm1
142ccb957  nop      word ptr [rax + rax]
142ccb960  mov      edx, dword ptr [r9 + 0x64]
142ccb964  lea      r9, [r9 - 0xa0]
142ccb96b  add      edx, dword ptr [r10 + 0x20]
142ccb96f  lea      r10, [r10 - 0x60]
142ccb973  mov      dword ptr [r9 + 0xb4], edx
142ccb97a  movups   xmm1, xmmword ptr [r9 + 0xe0]
142ccb982  movups   xmm0, xmmword ptr [r9 + 0xf0]
142ccb98a  minps    xmm1, xmmword ptr [r10 + 0x60]
142ccb98f  maxps    xmm0, xmmword ptr [r10 + 0x70]
142ccb994  movups   xmmword ptr [r9 + 0x90], xmm1
142ccb99c  movups   xmmword ptr [r9 + 0xa0], xmm0
142ccb9a4  mov      ecx, dword ptr [r10 + 0x50]
142ccb9a8  add      ecx, edx
142ccb9aa  mov      dword ptr [r9 + 0x64], ecx
142ccb9ae  minps    xmm1, xmmword ptr [r10 + 0x30]
142ccb9b3  maxps    xmm0, xmmword ptr [r10 + 0x40]
142ccb9b8  movups   xmmword ptr [r9 + 0x40], xmm1
142ccb9bd  movups   xmmword ptr [r9 + 0x50], xmm0
142ccb9c2  sub      rbx, 1
142ccb9c6  jne      0x142ccb960
142ccb9c8  movss    xmm9, dword ptr [rip + 0x2b8b07]
142ccb9d1  lea      rdx, [r12 + 0x30]
142ccb9d6  mov      r9d, r8d
142ccb9d9  mov      r10d, r8d
142ccb9dc  nop      dword ptr [rax]
142ccb9e0  movups   xmm4, xmmword ptr [rdx - 0x20]
142ccb9e4  xorps    xmm8, xmm8
142ccb9e8  subps    xmm4, xmmword ptr [rdx - 0x30]
142ccb9ec  cvtsi2ss xmm8, dword ptr [rdx + 0x14]
142ccb9f2  movups   xmm3, xmmword ptr [rdx]
142ccb9f5  xorps    xmm5, xmm5
142ccb9f8  subps    xmm3, xmmword ptr [rdx - 0x10]
142ccb9fc  cvtsi2ss xmm5, dword ptr [rdx + 0x64]
142ccba01  movaps   xmm1, xmm4
142ccba04  movaps   xmm2, xmm4
142ccba07  shufps   xmm1, xmm4, 0xaa
142ccba0b  shufps   xmm2, xmm4, 0x55
142ccba0f  movaps   xmm0, xmm1
142ccba12  addps    xmm0, xmm2
142ccba15  mulps    xmm1, xmm2
142ccba18  shufps   xmm4, xmm4, 0
142ccba1c  movaps   xmm2, xmm3
142ccba1f  shufps   xmm2, xmm3, 0x55
142ccba23  mulps    xmm4, xmm0
142ccba26  addps    xmm4, xmm1
142ccba29  movaps   xmm1, xmm3
142ccba2c  shufps   xmm1, xmm3, 0xaa
142ccba30  movaps   xmm0, xmm1
142ccba33  shufps   xmm3, xmm3, 0
142ccba37  addps    xmm0, xmm2
142ccba3a  mulps    xmm1, xmm2
142ccba3d  addps    xmm4, xmm4
142ccba40  mulps    xmm3, xmm0
142ccba43  xorps    xmm0, xmm0
142ccba46  cvtsi2ss xmm0, dword ptr [rdx + 0x10]
142ccba4b  addps    xmm3, xmm1
142ccba4e  mulss    xmm0, xmm4
142ccba52  movups   xmm4, xmmword ptr [rdx + 0x30]
142ccba56  subps    xmm4, xmmword ptr [rdx + 0x20]
142ccba5a  addps    xmm3, xmm3
142ccba5d  movaps   xmm1, xmm4
142ccba60  movaps   xmm2, xmm4
142ccba63  shufps   xmm1, xmm4, 0xaa
142ccba67  shufps   xmm2, xmm4, 0x55
142ccba6b  mulss    xmm8, xmm3
142ccba70  movups   xmm3, xmmword ptr [rdx + 0x50]
142ccba74  subps    xmm3, xmmword ptr [rdx + 0x40]
142ccba78  addss    xmm8, xmm0
142ccba7d  shufps   xmm4, xmm4, 0
142ccba81  movaps   xmm0, xmm1
142ccba84  mulps    xmm1, xmm2
142ccba87  addps    xmm0, xmm2
142ccba8a  movaps   xmm2, xmm3
142ccba8d  shufps   xmm2, xmm3, 0x55
142ccba91  movaps   xmm7, xmm8
142ccba95  minss    xmm7, xmm9
142ccba9a  mulps    xmm4, xmm0
142ccba9d  addps    xmm4, xmm1
142ccbaa0  movaps   xmm1, xmm3
142ccbaa3  shufps   xmm1, xmm3, 0xaa
142ccbaa7  movaps   xmm0, xmm1
142ccbaaa  shufps   xmm3, xmm3, 0
142ccbaae  addps    xmm0, xmm2
142ccbab1  mulps    xmm1, xmm2
142ccbab4  addps    xmm4, xmm4
142ccbab7  mulps    xmm3, xmm0
142ccbaba  xorps    xmm0, xmm0
142ccbabd  cvtsi2ss xmm0, dword ptr [rdx + 0x60]
142ccbac2  addps    xmm3, xmm1
142ccbac5  mulss    xmm0, xmm4
142ccbac9  movups   xmm4, xmmword ptr [rdx + 0x80]
142ccbad0  subps    xmm4, xmmword ptr [rdx + 0x70]
142ccbad4  addps    xmm3, xmm3
142ccbad7  movaps   xmm1, xmm4
142ccbada  movaps   xmm2, xmm4
142ccbadd  shufps   xmm1, xmm4, 0xaa
142ccbae1  shufps   xmm2, xmm4, 0x55
142ccbae5  mulss    xmm5, xmm3
142ccbae9  shufps   xmm4, xmm4, 0
142ccbaed  addss    xmm5, xmm0
142ccbaf1  movaps   xmm0, xmm1
142ccbaf4  addps    xmm0, xmm2
142ccbaf7  mulps    xmm1, xmm2
142ccbafa  movaps   xmm6, xmm5
142ccbafd  mulps    xmm4, xmm0
142ccbb00  minss    xmm6, xmm7
142ccbb04  movups   xmm3, xmmword ptr [rdx + 0xa0]
142ccbb0b  addps    xmm4, xmm1
142ccbb0e  subps    xmm3, xmmword ptr [rdx + 0x90]
142ccbb15  comiss   xmm9, xmm8
142ccbb19  mov      ecx, r10d
142ccbb1c  lea      eax, [r10 + 1]
142ccbb20  movaps   xmm1, xmm3
142ccbb23  addps    xmm4, xmm4
142ccbb26  shufps   xmm1, xmm3, 0xaa
142ccbb2a  movaps   xmm2, xmm3
142ccbb2d  cmovbe   ecx, r9d
142ccbb31  shufps   xmm2, xmm3, 0x55
142ccbb35  movaps   xmm0, xmm1
142ccbb38  shufps   xmm3, xmm3, 0
142ccbb3c  mulps    xmm1, xmm2
142ccbb3f  addps    xmm0, xmm2
142ccbb42  lea      r9d, [r10 + 2]
142ccbb46  comiss   xmm7, xmm5
142ccbb49  mulps    xmm3, xmm0
142ccbb4c  xorps    xmm0, xmm0
142ccbb4f  cvtsi2ss xmm0, dword ptr [rdx + 0xb0]
142ccbb57  cmovbe   eax, ecx
142ccbb5a  addps    xmm3, xmm1
142ccbb5d  xorps    xmm1, xmm1
142ccbb60  cvtsi2ss xmm1, dword ptr [rdx + 0xb4]
142ccbb68  addps    xmm3, xmm3
142ccbb6b  mulss    xmm0, xmm4
142ccbb6f  mulss    xmm1, xmm3
142ccbb73  addss    xmm1, xmm0
142ccbb77  comiss   xmm6, xmm1
142ccbb7a  movaps   xmm9, xmm1
142ccbb7e  minss    xmm9, xmm6
142ccbb83  cmovbe   r9d, eax
142ccbb87  add      r10d, 3
142ccbb8b  add      rdx, 0xf0
142ccbb92  cmp      r10d, 0x3f
142ccbb96  jl       0x142ccb9e0
142ccbb9c  movsxd   rcx, dword ptr [rbp + 0x38]
142ccbba0  mov      r15d, 0xffffffff
142ccbba6  mov      rsi, qword ptr [rbp + 0x30]
142ccbbaa  movaps   xmm9, xmmword ptr [rsp + 0x50]
142ccbbb0  movaps   xmm8, xmmword ptr [rsp + 0x60]
142ccbbb6  mov      edx, dword ptr [rsp + 0x30]
142ccbbba  lea      eax, [rcx + 1]
142ccbbbd  mov      dword ptr [rbp + 0x38], eax
142ccbbc0  lea      rdi, [rcx + rcx*4]
142ccbbc4  add      rdi, rdi
142ccbbc7  mov      dword ptr [rsp + 0x34], ecx
142ccbbcb  movsxd   rax, r9d
142ccbbce  lea      rcx, [rax + rax*4]
142ccbbd2  add      rcx, rcx
142ccbbd5  movups   xmm1, xmmword ptr [r12 + rcx*8]
142ccbbda  movups   xmm0, xmmword ptr [r12 + rcx*8 + 0x10]
142ccbbe0  minps    xmm1, xmmword ptr [r12 + rcx*8 + 0x20]
142ccbbe6  maxps    xmm0, xmmword ptr [r12 + rcx*8 + 0x30]
142ccbbec  mov      qword ptr [rsi + rdi*8 + 0x20], r8
142ccbbf1  mov      qword ptr [rsi + rdi*8 + 0x34], 0xffffffffffffffff
142ccbbfa  mov      qword ptr [rsi + rdi*8 + 0x28], r8
142ccbbff  mov      qword ptr [rsi + rdi*8 + 0x3c], r8
142ccbc04  movups   xmmword ptr [rsi + rdi*8], xmm1
142ccbc08  movups   xmmword ptr [rsi + rdi*8 + 0x10], xmm0
142ccbc0d  mov      dword ptr [rsi + rdi*8 + 0x30], edx
142ccbc11  mov      word ptr [rsi + rdi*8 + 0x44], r8w
142ccbc17  test     r11, r11
142ccbc1a  jle      0x142ccbc97
### FUNC 0x142ccbc1c 0x142ccbd37 len=283
142ccbc1c  lea      rcx, [r13 - 0x60]
142ccbc20  mov      rax, r13
142ccbc23  cmp      dword ptr [rax + 0x30], r9d
142ccbc27  jg       0x142ccbc8d
142ccbc29  movups   xmm0, xmmword ptr [rax]
142ccbc2c  inc      r15d
142ccbc2f  movups   xmm2, xmmword ptr [rcx + 0x60]
142ccbc33  add      rcx, 0x60
142ccbc37  movups   xmm3, xmmword ptr [rcx + 0x10]
142ccbc3b  movups   xmm4, xmmword ptr [rcx + 0x20]
142ccbc3f  movups   xmm5, xmmword ptr [rcx + 0x30]
142ccbc43  movups   xmm6, xmmword ptr [rcx + 0x40]
142ccbc47  movups   xmm7, xmmword ptr [rcx + 0x50]
142ccbc4b  movups   xmmword ptr [rcx], xmm0
142ccbc4e  movups   xmm1, xmmword ptr [rax + 0x10]
142ccbc52  movups   xmmword ptr [rcx + 0x10], xmm1
142ccbc56  movups   xmm0, xmmword ptr [rax + 0x20]
142ccbc5a  movups   xmmword ptr [rcx + 0x20], xmm0
142ccbc5e  movups   xmm1, xmmword ptr [rax + 0x30]
142ccbc62  movups   xmmword ptr [rcx + 0x30], xmm1
142ccbc66  movups   xmm0, xmmword ptr [rax + 0x40]
142ccbc6a  movups   xmmword ptr [rcx + 0x40], xmm0
142ccbc6e  movups   xmm1, xmmword ptr [rax + 0x50]
142ccbc72  movups   xmmword ptr [rcx + 0x50], xmm1
142ccbc76  movups   xmmword ptr [rax], xmm2
142ccbc79  movups   xmmword ptr [rax + 0x10], xmm3
142ccbc7d  movups   xmmword ptr [rax + 0x20], xmm4
142ccbc81  movups   xmmword ptr [rax + 0x30], xmm5
142ccbc85  movups   xmmword ptr [rax + 0x40], xmm6
142ccbc89  movups   xmmword ptr [rax + 0x50], xmm7
142ccbc8d  add      rax, 0x60
142ccbc91  sub      r11, 1
142ccbc95  jne      0x142ccbc23
142ccbc97  lea      ebx, [r15 + 1]
142ccbc9b  mov      qword ptr [rsp + 0x20], r12
142ccbca0  mov      r8d, ebx
142ccbca3  mov      r9, r14
142ccbca6  mov      rdx, r13
142ccbca9  mov      rcx, rbp
142ccbcac  call     0x142ccb1b0
142ccbcb1  mov      r8d, dword ptr [rsp + 0xe0]
142ccbcb9  mov      r9, r14
142ccbcbc  mov      dword ptr [rsi + rdi*8 + 0x34], eax
142ccbcc0  sub      r8d, ebx
142ccbcc3  movsxd   rax, r15d
142ccbcc6  mov      rcx, rbp
142ccbcc9  inc      rax
142ccbccc  mov      qword ptr [rsp + 0x20], r12
142ccbcd1  lea      rdx, [rax + rax*2]
142ccbcd5  shl      rdx, 5
142ccbcd9  add      rdx, r13
142ccbcdc  call     0x142ccb1b0
142ccbce1  movsxd   rcx, dword ptr [rsi + rdi*8 + 0x34]
142ccbce6  movaps   xmm7, xmmword ptr [rsp + 0x70]
142ccbceb  movaps   xmm6, xmmword ptr [rsp + 0x80]
142ccbcf3  mov      dword ptr [rsi + rdi*8 + 0x38], eax
142ccbcf7  mov      r10, qword ptr [rbp + 0x30]
142ccbcfb  lea      r9, [rcx + rcx*4]
142ccbcff  shl      r9, 4
142ccbd03  cdqe     
142ccbd05  lea      r8, [rax + rax*4]
142ccbd09  mov      eax, dword ptr [rsp + 0x34]
142ccbd0d  add      r8, r8
142ccbd10  mov      edx, dword ptr [r10 + r8*8 + 0x40]
142ccbd15  cmp      dword ptr [r9 + r10 + 0x40], edx
142ccbd1a  cmovg    edx, dword ptr [r9 + r10 + 0x40]
142ccbd20  inc      edx
142ccbd22  mov      dword ptr [rsi + rdi*8 + 0x40], edx
142ccbd26  movzx    ecx, word ptr [r10 + r8*8 + 0x44]
142ccbd2c  or       cx, word ptr [r9 + r10 + 0x44]
142ccbd32  mov      word ptr [rsi + rdi*8 + 0x44], cx
### FUNC 0x142ccbd37 0x142ccbd59 len=34
142ccbd37  mov      rsi, qword ptr [rsp + 0xd8]
142ccbd3f  mov      rdi, qword ptr [rsp + 0x90]
142ccbd47  add      rsp, 0x98
142ccbd4e  pop      r15
142ccbd50  pop      r14
142ccbd52  pop      r13
142ccbd54  pop      r12
142ccbd56  pop      rbp
142ccbd57  pop      rbx
142ccbd58  ret      
### FUNC 0x142ccbd60 0x142ccc111 len=945
142ccbd60  mov      qword ptr [rsp + 8], rbx
142ccbd65  mov      qword ptr [rsp + 0x10], rbp
142ccbd6a  mov      qword ptr [rsp + 0x18], rsi
142ccbd6f  mov      qword ptr [rsp + 0x20], rdi
142ccbd74  push     r12
142ccbd76  push     r14
142ccbd78  push     r15
142ccbd7a  sub      rsp, 0x30
142ccbd7e  movups   xmm0, xmmword ptr [rdx]
142ccbd81  mov      rsi, rcx
142ccbd84  lea      r12, [rip + 0x2aec75]
142ccbd8b  mov      rdi, r8
142ccbd8e  mov      qword ptr [rsp + 0x20], r12
142ccbd93  movups   xmmword ptr [rcx], xmm0
142ccbd96  mov      r14, rdx
142ccbd99  xor      r9d, r9d
142ccbd9c  movups   xmm1, xmmword ptr [rdx + 0x10]
142ccbda0  mov      r8, r12
142ccbda3  movups   xmmword ptr [rcx + 0x10], xmm1
142ccbda7  movups   xmm0, xmmword ptr [rdx + 0x20]
142ccbdab  movups   xmmword ptr [rcx + 0x20], xmm0
142ccbdaf  movsxd   rbx, dword ptr [rdx + 0x18]
142ccbdb3  movsxd   rbp, dword ptr [rdx + 0x1c]
142ccbdb7  mov      ecx, ebx
142ccbdb9  movsxd   r15, dword ptr [rdx + 0x20]
142ccbdbd  mov      edx, 0x10
142ccbdc2  shl      ecx, 5
142ccbdc5  call     0x142cadee0
142ccbdca  mov      ecx, ebp
142ccbdcc  mov      qword ptr [rsi], rax
142ccbdcf  shl      ecx, 4
142ccbdd2  xor      r9d, r9d
142ccbdd5  mov      r8, r12
142ccbdd8  mov      qword ptr [rsp + 0x20], r12
142ccbddd  mov      edx, 0x10
142ccbde2  call     0x142cadee0
142ccbde7  mov      ecx, r15d
142ccbdea  mov      qword ptr [rsi + 8], rax
142ccbdee  shl      ecx, 5
142ccbdf1  xor      r9d, r9d
142ccbdf4  mov      r8, r12
142ccbdf7  mov      qword ptr [rsp + 0x20], r12
142ccbdfc  mov      edx, 0x10
142ccbe01  call     0x142cadee0
142ccbe06  mov      rcx, qword ptr [rsi]
142ccbe09  mov      r8, rbx
142ccbe0c  mov      qword ptr [rsi + 0x10], rax
142ccbe10  mov      rdx, qword ptr [r14]
142ccbe13  shl      r8, 5
142ccbe17  call     0x142efe2b0
142ccbe1c  movups   xmm1, xmmword ptr [rdi]
142ccbe1f  xor      edx, edx
142ccbe21  movaps   xmm2, xmm1
142ccbe24  movaps   xmm3, xmm1
142ccbe27  shufps   xmm2, xmm1, 0x55
142ccbe2b  mov      r9d, edx
142ccbe2e  shufps   xmm3, xmm1, 0xaa
142ccbe32  cmp      rbx, 4
142ccbe36  jl       0x142ccc027
142ccbe3c  lea      r8, [rbx - 4]
142ccbe40  mov      ecx, edx
142ccbe42  shr      r8, 2
142ccbe46  mov      r10d, 0x60
142ccbe4c  inc      r8
142ccbe4f  lea      r9, [r8*4]
142ccbe57  nop      word ptr [rax + rax]
142ccbe60  mov      rax, qword ptr [rsi]
142ccbe63  movaps   xmm0, xmm1
142ccbe66  mulss    xmm0, dword ptr [rcx + rax]
142ccbe6b  movss    dword ptr [rcx + rax], xmm0
142ccbe70  movaps   xmm0, xmm2
142ccbe73  mov      rax, qword ptr [rsi]
142ccbe76  mulss    xmm0, dword ptr [rcx + rax + 4]
142ccbe7c  movss    dword ptr [rcx + rax + 4], xmm0
142ccbe82  movaps   xmm0, xmm3
142ccbe85  mov      rax, qword ptr [rsi]
142ccbe88  mulss    xmm0, dword ptr [rcx + rax + 8]
142ccbe8e  movss    dword ptr [rcx + rax + 8], xmm0
142ccbe94  movaps   xmm0, xmm1
142ccbe97  mov      rax, qword ptr [rsi]
142ccbe9a  mulss    xmm0, dword ptr [rcx + rax + 0xc]
142ccbea0  movss    dword ptr [rcx + rax + 0xc], xmm0
142ccbea6  movaps   xmm0, xmm2
142ccbea9  mov      rax, qword ptr [rsi]
142ccbeac  mulss    xmm0, dword ptr [rcx + rax + 0x10]
142ccbeb2  movss    dword ptr [rcx + rax + 0x10], xmm0
142ccbeb8  movaps   xmm0, xmm3
142ccbebb  mov      rax, qword ptr [rsi]
142ccbebe  mulss    xmm0, dword ptr [rcx + rax + 0x14]
142ccbec4  movss    dword ptr [rcx + rax + 0x14], xmm0
142ccbeca  movaps   xmm0, xmm1
142ccbecd  mov      rax, qword ptr [rsi]
142ccbed0  mulss    xmm0, dword ptr [rcx + rax + 0x20]
142ccbed6  movss    dword ptr [rcx + rax + 0x20], xmm0
142ccbedc  movaps   xmm0, xmm2
142ccbedf  mov      rax, qword ptr [rsi]
142ccbee2  mulss    xmm0, dword ptr [rcx + rax + 0x24]
142ccbee8  movss    dword ptr [rcx + rax + 0x24], xmm0
142ccbeee  movaps   xmm0, xmm3
142ccbef1  mov      rax, qword ptr [rsi]
142ccbef4  mulss    xmm0, dword ptr [rcx + rax + 0x28]
142ccbefa  movss    dword ptr [rcx + rax + 0x28], xmm0
142ccbf00  movaps   xmm0, xmm1
142ccbf03  mov      rax, qword ptr [rsi]
142ccbf06  mulss    xmm0, dword ptr [rcx + rax + 0x2c]
142ccbf0c  movss    dword ptr [rcx + rax + 0x2c], xmm0
142ccbf12  movaps   xmm0, xmm2
142ccbf15  mov      rax, qword ptr [rsi]
142ccbf18  mulss    xmm0, dword ptr [rcx + rax + 0x30]
142ccbf1e  movss    dword ptr [rcx + rax + 0x30], xmm0
142ccbf24  movaps   xmm0, xmm3
142ccbf27  mov      rax, qword ptr [rsi]
142ccbf2a  mulss    xmm0, dword ptr [rcx + rax + 0x34]
142ccbf30  movss    dword ptr [rcx + rax + 0x34], xmm0
142ccbf36  movaps   xmm0, xmm1
142ccbf39  mov      rax, qword ptr [rsi]
142ccbf3c  mulss    xmm0, dword ptr [rax + r10 - 0x20]
142ccbf43  movss    dword ptr [rax + rcx + 0x40], xmm0
142ccbf49  movaps   xmm0, xmm2
142ccbf4c  mov      rax, qword ptr [rsi]
142ccbf4f  mulss    xmm0, dword ptr [rcx + rax + 0x44]
142ccbf55  movss    dword ptr [rcx + rax + 0x44], xmm0
142ccbf5b  movaps   xmm0, xmm3
142ccbf5e  mov      rax, qword ptr [rsi]
142ccbf61  mulss    xmm0, dword ptr [rcx + rax + 0x48]
142ccbf67  movss    dword ptr [rcx + rax + 0x48], xmm0
142ccbf6d  movaps   xmm0, xmm1
142ccbf70  mov      rax, qword ptr [rsi]
142ccbf73  mulss    xmm0, dword ptr [rcx + rax + 0x4c]
142ccbf79  movss    dword ptr [rcx + rax + 0x4c], xmm0
142ccbf7f  movaps   xmm0, xmm2
142ccbf82  mov      rax, qword ptr [rsi]
142ccbf85  mulss    xmm0, dword ptr [rcx + rax + 0x50]
142ccbf8b  movss    dword ptr [rcx + rax + 0x50], xmm0
142ccbf91  movaps   xmm0, xmm3
142ccbf94  mov      rax, qword ptr [rsi]
142ccbf97  mulss    xmm0, dword ptr [rcx + rax + 0x54]
142ccbf9d  movss    dword ptr [rcx + rax + 0x54], xmm0
142ccbfa3  movaps   xmm0, xmm1
142ccbfa6  mov      rax, qword ptr [rsi]
142ccbfa9  mulss    xmm0, dword ptr [rcx + rax + 0x60]
142ccbfaf  movss    dword ptr [rcx + rax + 0x60], xmm0
142ccbfb5  movaps   xmm0, xmm2
142ccbfb8  mov      rax, qword ptr [rsi]
142ccbfbb  mulss    xmm0, dword ptr [rcx + rax + 0x64]
142ccbfc1  movss    dword ptr [rcx + rax + 0x64], xmm0
142ccbfc7  mov      rax, qword ptr [rsi]
142ccbfca  lea      rcx, [rcx + 0x80]
142ccbfd1  movaps   xmm0, xmm3
142ccbfd4  mulss    xmm0, dword ptr [rcx + rax - 0x18]
142ccbfda  lea      r10, [r10 + 0x80]
142ccbfe1  movss    dword ptr [rcx + rax - 0x18], xmm0
142ccbfe7  movaps   xmm0, xmm1
142ccbfea  mov      rax, qword ptr [rsi]
142ccbfed  mulss    xmm0, dword ptr [rcx + rax - 0x14]
142ccbff3  movss    dword ptr [rcx + rax - 0x14], xmm0
142ccbff9  movaps   xmm0, xmm2
142ccbffc  mov      rax, qword ptr [rsi]
142ccbfff  mulss    xmm0, dword ptr [rcx + rax - 0x10]
142ccc005  movss    dword ptr [rcx + rax - 0x10], xmm0
142ccc00b  movaps   xmm0, xmm3
142ccc00e  mov      rax, qword ptr [rsi]
142ccc011  mulss    xmm0, dword ptr [rcx + rax - 0xc]
142ccc017  movss    dword ptr [rcx + rax - 0xc], xmm0
142ccc01d  sub      r8, 1
142ccc021  jne      0x142ccbe60
142ccc027  cmp      r9, rbx
142ccc02a  jge      0x142ccc0b0
142ccc030  mov      rcx, r9
142ccc033  shl      rcx, 5
142ccc037  sub      rbx, r9
142ccc03a  mov      rax, qword ptr [rsi]
142ccc03d  movaps   xmm0, xmm1
142ccc040  lea      rcx, [rcx + 0x20]
142ccc044  mulss    xmm0, dword ptr [rcx + rax - 0x20]
142ccc04a  movss    dword ptr [rcx + rax - 0x20], xmm0
142ccc050  movaps   xmm0, xmm2
142ccc053  mov      rax, qword ptr [rsi]
142ccc056  mulss    xmm0, dword ptr [rcx + rax - 0x1c]
142ccc05c  movss    dword ptr [rcx + rax - 0x1c], xmm0
142ccc062  movaps   xmm0, xmm3
142ccc065  mov      rax, qword ptr [rsi]
142ccc068  mulss    xmm0, dword ptr [rcx + rax - 0x18]
142ccc06e  movss    dword ptr [rcx + rax - 0x18], xmm0
142ccc074  movaps   xmm0, xmm1
142ccc077  mov      rax, qword ptr [rsi]
142ccc07a  mulss    xmm0, dword ptr [rcx + rax - 0x14]
142ccc080  movss    dword ptr [rcx + rax - 0x14], xmm0
142ccc086  movaps   xmm0, xmm2
142ccc089  mov      rax, qword ptr [rsi]
142ccc08c  mulss    xmm0, dword ptr [rcx + rax - 0x10]
142ccc092  movss    dword ptr [rcx + rax - 0x10], xmm0
142ccc098  movaps   xmm0, xmm3
142ccc09b  mov      rax, qword ptr [rsi]
142ccc09e  mulss    xmm0, dword ptr [rcx + rax - 0xc]
142ccc0a4  movss    dword ptr [rcx + rax - 0xc], xmm0
142ccc0aa  sub      rbx, 1
142ccc0ae  jne      0x142ccc03a
142ccc0b0  mov      rcx, rbp
142ccc0b3  test     ebp, ebp
142ccc0b5  jle      0x142ccc0df
142ccc0b7  nop      word ptr [rax + rax]
142ccc0c0  mov      rax, qword ptr [r14 + 8]
142ccc0c4  movaps   xmm0, xmm1
142ccc0c7  lea      rdx, [rdx + 0x10]
142ccc0cb  mulps    xmm0, xmmword ptr [rdx + rax - 0x10]
142ccc0d0  mov      rax, qword ptr [rsi + 8]
142ccc0d4  movups   xmmword ptr [rdx + rax - 0x10], xmm0
142ccc0d9  sub      rcx, 1
142ccc0dd  jne      0x142ccc0c0
142ccc0df  mov      rdx, qword ptr [r14 + 0x10]
142ccc0e3  mov      r8, r15
142ccc0e6  mov      rcx, qword ptr [rsi + 0x10]
142ccc0ea  shl      r8, 5
142ccc0ee  mov      rbx, qword ptr [rsp + 0x50]
142ccc0f3  mov      rbp, qword ptr [rsp + 0x58]
142ccc0f8  mov      rsi, qword ptr [rsp + 0x60]
142ccc0fd  mov      rdi, qword ptr [rsp + 0x68]
142ccc102  add      rsp, 0x30
142ccc106  pop      r15
142ccc108  pop      r14
142ccc10a  pop      r12
142ccc10c  jmp      0x142efe2b0
