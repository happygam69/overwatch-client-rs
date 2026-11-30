### FUNC 0x142cf2f60 0x142cf307a len=282
142cf2f60  mov      qword ptr [rsp + 8], rbx
142cf2f65  mov      qword ptr [rsp + 0x10], rbp
142cf2f6a  mov      qword ptr [rsp + 0x18], rsi
142cf2f6f  mov      qword ptr [rsp + 0x20], rdi
142cf2f74  push     r14
142cf2f76  sub      rsp, 0x30
142cf2f7a  xor      r14d, r14d
142cf2f7d  mov      rsi, rcx
142cf2f80  mov      qword ptr [rcx], r14
142cf2f83  mov      qword ptr [rcx + 8], r14
142cf2f87  mov      qword ptr [rcx + 0x10], r14
142cf2f8b  mov      qword ptr [rcx + 0x18], r14
142cf2f8f  add      rcx, 0x30
142cf2f93  call     0x140efd3c0
142cf2f98  lea      rcx, [rsi + 0x58]
142cf2f9c  call     0x140efd3c0
142cf2fa1  lea      rcx, [rsi + 0x80]
142cf2fa8  call     0x140efd3c0
142cf2fad  lea      rcx, [rsi + 0xa8]
142cf2fb4  call     0x140efd3c0
142cf2fb9  xor      ecx, ecx
142cf2fbb  mov      qword ptr [rsi], r14
142cf2fbe  mov      qword ptr [rsi + 8], 0x80
142cf2fc6  call     0x142cadf00
142cf2fcb  mov      ecx, dword ptr [rsi + 8]
142cf2fce  lea      rbp, [rip + 0x287a2b]
142cf2fd5  shl      ecx, 2
142cf2fd8  xor      r9d, r9d
142cf2fdb  mov      r8, rbp
142cf2fde  mov      qword ptr [rsp + 0x20], rbp
142cf2fe3  mov      edx, 0x10
142cf2fe8  call     0x142cadee0
142cf2fed  mov      qword ptr [rsi], rax
142cf2ff0  mov      ecx, r14d
142cf2ff3  mov      qword ptr [rsi + 0x10], r14
142cf2ff7  mov      qword ptr [rsi + 0x18], 0x80
142cf2fff  call     0x142cadf00
142cf3004  mov      ecx, dword ptr [rsi + 0x18]
142cf3007  xor      r9d, r9d
142cf300a  shl      ecx, 3
142cf300d  mov      r8, rbp
142cf3010  mov      edx, 0x10
142cf3015  mov      qword ptr [rsp + 0x20], rbp
142cf301a  call     0x142cadee0
142cf301f  mov      qword ptr [rsi + 0x10], rax
142cf3023  lea      rcx, [rsi + 0x80]
142cf302a  mov      dword ptr [rsi + 0x20], 0xffffffff
142cf3031  mov      qword ptr [rsi + 0x24], r14
142cf3035  call     0x142cbb700
142cf303a  lea      rcx, [rsi + 0x58]
142cf303e  call     0x142cbb700
142cf3043  lea      rcx, [rsi + 0x30]
142cf3047  call     0x142cbb700
142cf304c  lea      rcx, [rsi + 0xa8]
142cf3053  call     0x142cbb700
142cf3058  mov      rbx, qword ptr [rsp + 0x40]
142cf305d  mov      rbp, qword ptr [rsp + 0x48]
142cf3062  mov      rdi, qword ptr [rsp + 0x58]
142cf3067  mov      dword ptr [rsi + 0xd0], r14d
142cf306e  mov      rsi, qword ptr [rsp + 0x50]
142cf3073  add      rsp, 0x30
142cf3077  pop      r14
142cf3079  ret      
### FUNC 0x142cf3080 0x142cf3148 len=200
142cf3080  mov      qword ptr [rsp + 8], rbx
142cf3085  mov      qword ptr [rsp + 0x10], rsi
142cf308a  push     rdi
142cf308b  sub      rsp, 0x30
142cf308f  mov      rdi, rcx
142cf3092  mov      qword ptr [rcx + 8], 0x80
142cf309a  xor      esi, esi
142cf309c  mov      qword ptr [rcx], rsi
142cf309f  xor      ecx, ecx
142cf30a1  call     0x142cadf00
142cf30a6  mov      ecx, dword ptr [rdi + 8]
142cf30a9  lea      rbx, [rip + 0x287950]
142cf30b0  shl      ecx, 2
142cf30b3  xor      r9d, r9d
142cf30b6  mov      r8, rbx
142cf30b9  mov      qword ptr [rsp + 0x20], rbx
142cf30be  mov      edx, 0x10
142cf30c3  call     0x142cadee0
142cf30c8  mov      qword ptr [rdi], rax
142cf30cb  mov      ecx, esi
142cf30cd  mov      qword ptr [rdi + 0x10], rsi
142cf30d1  mov      qword ptr [rdi + 0x18], 0x80
142cf30d9  call     0x142cadf00
142cf30de  mov      ecx, dword ptr [rdi + 0x18]
142cf30e1  xor      r9d, r9d
142cf30e4  shl      ecx, 3
142cf30e7  mov      r8, rbx
142cf30ea  mov      edx, 0x10
142cf30ef  mov      qword ptr [rsp + 0x20], rbx
142cf30f4  call     0x142cadee0
142cf30f9  mov      qword ptr [rdi + 0x10], rax
142cf30fd  lea      rcx, [rdi + 0x80]
142cf3104  mov      dword ptr [rdi + 0x20], 0xffffffff
142cf310b  mov      qword ptr [rdi + 0x24], rsi
142cf310f  call     0x142cbb700
142cf3114  lea      rcx, [rdi + 0x58]
142cf3118  call     0x142cbb700
142cf311d  lea      rcx, [rdi + 0x30]
142cf3121  call     0x142cbb700
142cf3126  lea      rcx, [rdi + 0xa8]
142cf312d  call     0x142cbb700
142cf3132  mov      rbx, qword ptr [rsp + 0x40]
142cf3137  mov      dword ptr [rdi + 0xd0], esi
142cf313d  mov      rsi, qword ptr [rsp + 0x48]
142cf3142  add      rsp, 0x30
142cf3146  pop      rdi
142cf3147  ret      
### FUNC 0x142cf3150 0x142cf3206 len=182
142cf3150  mov      qword ptr [rsp + 8], rbx
142cf3155  mov      qword ptr [rsp + 0x10], rsi
142cf315a  push     rdi
142cf315b  sub      rsp, 0x30
142cf315f  movsxd   rbx, dword ptr [rsp + 0x60]
142cf3164  mov      rdi, rcx
142cf3167  movsxd   r8, r8d
142cf316a  lea      r9, [rbx*4 + 6]
142cf3172  add      r9, rbx
142cf3175  lea      rcx, [rcx + r9*8]
142cf3179  call     0x142cbb720
142cf317e  inc      dword ptr [rdi + 0xd0]
142cf3184  mov      esi, eax
142cf3186  mov      ecx, dword ptr [rdi + 8]
142cf3189  shl      esi, 2
142cf318c  or       esi, ebx
142cf318e  cmp      dword ptr [rdi + 0xc], ecx
142cf3191  jne      0x142cf31e7
142cf3193  mov      eax, ecx
142cf3195  lea      r8, [rip + 0x287864]
142cf319c  sar      eax, 1
142cf319e  mov      edx, 0x10
142cf31a3  add      ecx, eax
142cf31a5  mov      qword ptr [rsp + 0x20], r8
142cf31aa  mov      eax, 2
142cf31af  cmp      ecx, eax
142cf31b1  cmovl    ecx, eax
142cf31b4  xor      r9d, r9d
142cf31b7  mov      dword ptr [rdi + 8], ecx
142cf31ba  lea      ecx, [rcx*4]
142cf31c1  call     0x142cadee0
142cf31c6  movsxd   r8, dword ptr [rdi + 0xc]
142cf31ca  mov      rcx, rax
142cf31cd  mov      rdx, qword ptr [rdi]
142cf31d0  mov      rbx, rax
142cf31d3  shl      r8, 2
142cf31d7  call     0x142efe2b0
142cf31dc  mov      rcx, qword ptr [rdi]
142cf31df  call     0x142cadf00
142cf31e4  mov      qword ptr [rdi], rbx
142cf31e7  movsxd   rdx, dword ptr [rdi + 0xc]
142cf31eb  mov      eax, esi
142cf31ed  mov      rcx, qword ptr [rdi]
142cf31f0  mov      rbx, qword ptr [rsp + 0x40]
142cf31f5  mov      dword ptr [rcx + rdx*4], esi
142cf31f8  inc      dword ptr [rdi + 0xc]
142cf31fb  mov      rsi, qword ptr [rsp + 0x48]
142cf3200  add      rsp, 0x30
142cf3204  pop      rdi
142cf3205  ret      
### FUNC 0x142cf3210 0x142cf3273 len=99
142cf3210  mov      qword ptr [rsp + 8], rbx
142cf3215  push     rdi
142cf3216  sub      rsp, 0x20
142cf321a  mov      rdi, rcx
142cf321d  mov      rcx, qword ptr [rcx]
142cf3220  call     0x142cadf00
142cf3225  xor      ebx, ebx
142cf3227  mov      qword ptr [rdi], rbx
142cf322a  mov      qword ptr [rdi + 8], rbx
142cf322e  mov      rcx, qword ptr [rdi + 0x10]
142cf3232  call     0x142cadf00
142cf3237  lea      rcx, [rdi + 0x80]
142cf323e  mov      qword ptr [rdi + 0x10], rbx
142cf3242  mov      qword ptr [rdi + 0x18], rbx
142cf3246  call     0x140efd3f0
142cf324b  lea      rcx, [rdi + 0x58]
142cf324f  call     0x140efd3f0
142cf3254  lea      rcx, [rdi + 0x30]
142cf3258  call     0x140efd3f0
142cf325d  lea      rcx, [rdi + 0xa8]
142cf3264  mov      rbx, qword ptr [rsp + 0x30]
142cf3269  add      rsp, 0x20
142cf326d  pop      rdi
142cf326e  jmp      0x140efd3f0
### FUNC 0x142cf32d0 0x142cf3323 len=83
142cf32d0  mov      qword ptr [rsp + 8], rbx
142cf32d5  mov      dword ptr [rsp + 0x10], edx
142cf32d9  push     rdi
142cf32da  sub      rsp, 0x20
142cf32de  mov      eax, edx
142cf32e0  mov      r9d, edx
142cf32e3  and      eax, 3
142cf32e6  sar      r9d, 2
142cf32ea  mov      rdi, rcx
142cf32ed  mov      edx, r9d
142cf32f0  lea      rax, [rax + rax*4]
142cf32f4  lea      rax, [rax + 6]
142cf32f8  lea      rcx, [rcx + rax*8]
142cf32fc  call     0x142cbbea0
142cf3301  movzx    ebx, al
142cf3304  test     al, al
142cf3306  je       0x142cf3318
142cf3308  lea      rdx, [rsp + 0x38]
142cf330d  mov      rcx, rdi
142cf3310  call     0x14213bf40
142cf3315  movzx    eax, bl
142cf3318  mov      rbx, qword ptr [rsp + 0x30]
142cf331d  add      rsp, 0x20
142cf3321  pop      rdi
142cf3322  ret      
### FUNC 0x142cf3330 0x142cf3385 len=85
142cf3330  mov      qword ptr [rsp + 8], rbx
142cf3335  push     rdi
142cf3336  sub      rsp, 0x20
142cf333a  mov      rdi, rcx
142cf333d  mov      edx, 0xa
142cf3342  add      rcx, 0x30
142cf3346  call     0x142cbbfe0
142cf334b  lea      rcx, [rdi + 0x80]
142cf3352  mov      edx, 4
142cf3357  call     0x142cbbfe0
142cf335c  lea      rcx, [rdi + 0x58]
142cf3360  mov      edx, 4
142cf3365  call     0x142cbbfe0
142cf336a  lea      rcx, [rdi + 0xa8]
142cf3371  mov      edx, 4
142cf3376  mov      rbx, qword ptr [rsp + 0x30]
142cf337b  add      rsp, 0x20
142cf337f  pop      rdi
142cf3380  jmp      0x142cbbfe0
### FUNC 0x142cf3390 0x142cf33ac len=28
142cf3390  cmp      edx, -1
142cf3393  je       0x142cf33ab
142cf3395  mov      dword ptr [rsp + 0x10], edx
142cf3399  sub      rsp, 0x28
142cf339d  lea      rdx, [rsp + 0x38]
142cf33a2  call     0x14213bf40
142cf33a7  add      rsp, 0x28
142cf33ab  ret      
### FUNC 0x142cf33b0 0x142cf33c1 len=17
142cf33b0  mov      qword ptr [rsp + 0x20], rbx
142cf33b5  push     rdi
142cf33b6  push     r12
142cf33b8  push     r14
142cf33ba  sub      rsp, 0x30
142cf33be  xor      r14d, r14d
### FUNC 0x142cf33c1 0x142cf3446 len=133
142cf33c1  mov      qword ptr [rsp + 0x50], rbp
142cf33c6  lea      r12, [rip + 0x287633]
142cf33cd  mov      rbx, rcx
142cf33d0  mov      dword ptr [rcx + 0x1c], r14d
142cf33d4  cmp      dword ptr [rcx + 0x18], r14d
142cf33d8  jge      0x142cf3406
142cf33da  mov      dword ptr [rcx + 0x18], r14d
142cf33de  mov      rcx, qword ptr [rcx + 0x10]
142cf33e2  call     0x142cadf00
142cf33e7  mov      ecx, dword ptr [rbx + 0x18]
142cf33ea  xor      r9d, r9d
142cf33ed  shl      ecx, 3
142cf33f0  mov      r8, r12
142cf33f3  mov      edx, 0x10
142cf33f8  mov      qword ptr [rsp + 0x20], r12
142cf33fd  call     0x142cadee0
142cf3402  mov      qword ptr [rbx + 0x10], rax
142cf3406  inc      dword ptr [rip + 0x15aea58]
142cf340c  mov      ecx, dword ptr [rbx + 0xc]
142cf340f  cmp      dword ptr [rip + 0x15aea53], ecx
142cf3415  cmovg    ecx, dword ptr [rip + 0x15aea4c]
142cf341c  mov      dword ptr [rip + 0x15aea46], ecx
142cf3422  mov      eax, dword ptr [rbx + 0xc]
142cf3425  add      dword ptr [rip + 0x15aea41], eax
142cf342b  movsxd   rdx, dword ptr [rbx + 0xc]
142cf342f  cmp      dword ptr [rbx + 0x24], edx
142cf3432  mov      eax, edx
142cf3434  mov      rbp, rdx
142cf3437  cmovg    eax, dword ptr [rbx + 0x24]
142cf343b  mov      dword ptr [rbx + 0x24], eax
142cf343e  test     edx, edx
142cf3440  jle      0x142cf351e
### FUNC 0x142cf3446 0x142cf351e len=216
142cf3446  mov      qword ptr [rsp + 0x58], rsi
142cf344b  mov      rsi, r14
142cf344e  mov      qword ptr [rsp + 0x60], r15
142cf3453  lea      r15, [rip + 0x15ad5e6]
142cf345a  nop      word ptr [rax + rax]
142cf3460  mov      rax, qword ptr [rbx]
142cf3463  mov      ecx, dword ptr [rax + rsi*4]
142cf3466  mov      dword ptr [rbx + 0x20], ecx
142cf3469  cmp      ecx, -1
142cf346c  je       0x142cf3508
142cf3472  mov      edx, ecx
142cf3474  and      ecx, 3
142cf3477  sar      edx, 2
142cf347a  lea      rax, [rcx + rcx*4]
142cf347e  test     edx, edx
142cf3480  js       0x142cf3496
142cf3482  cmp      dword ptr [rbx + rax*8 + 0x38], edx
142cf3486  jle      0x142cf3496
142cf3488  movsxd   rdi, edx
142cf348b  shl      rdi, 6
142cf348f  add      rdi, qword ptr [rbx + rax*8 + 0x30]
142cf3494  jmp      0x142cf34ae
142cf3496  movaps   xmm0, xmmword ptr [rip + 0x291563]
142cf349d  mov      rdi, r15
142cf34a0  movaps   xmmword ptr [rip + 0x15ad599], xmm0
142cf34a7  movaps   xmmword ptr [rip + 0x15ad5a2], xmm0
142cf34ae  sub      ecx, 1
142cf34b1  je       0x142cf34e4
142cf34b3  sub      ecx, 1
142cf34b6  je       0x142cf34bd
142cf34b8  cmp      ecx, 1
142cf34bb  jne      0x142cf3508
142cf34bd  lea      rcx, [rbx + 0x80]
142cf34c4  mov      r8, rdi
142cf34c7  mov      rdx, rbx
142cf34ca  call     0x142cf2b00
142cf34cf  lea      rcx, [rbx + 0x58]
142cf34d3  mov      r8, rdi
142cf34d6  mov      rdx, rbx
142cf34d9  call     0x142cf2b00
142cf34de  lea      rcx, [rbx + 0x30]
142cf34e2  jmp      0x142cf34eb
142cf34e4  lea      rcx, [rbx + 0x80]
142cf34eb  mov      r8, rdi
142cf34ee  mov      rdx, rbx
142cf34f1  call     0x142cf2b00
142cf34f6  mov      r8, rdi
142cf34f9  lea      rcx, [rbx + 0xa8]
142cf3500  mov      rdx, rbx
142cf3503  call     0x142cf2b00
142cf3508  inc      rsi
142cf350b  cmp      rsi, rbp
142cf350e  jl       0x142cf3460
142cf3514  mov      r15, qword ptr [rsp + 0x60]
142cf3519  mov      rsi, qword ptr [rsp + 0x58]
### FUNC 0x142cf351e 0x142cf352d len=15
142cf351e  mov      rbp, qword ptr [rsp + 0x50]
142cf3523  mov      dword ptr [rbx + 0xc], r14d
142cf3527  cmp      dword ptr [rbx + 8], r14d
142cf352b  jge      0x142cf3557
### FUNC 0x142cf352d 0x142cf358b len=94
142cf352d  mov      rcx, qword ptr [rbx]
142cf3530  mov      dword ptr [rbx + 8], r14d
142cf3534  call     0x142cadf00
142cf3539  mov      ecx, dword ptr [rbx + 8]
142cf353c  xor      r9d, r9d
142cf353f  shl      ecx, 2
142cf3542  mov      r8, r12
142cf3545  mov      edx, 0x10
142cf354a  mov      qword ptr [rsp + 0x20], r12
142cf354f  call     0x142cadee0
142cf3554  mov      qword ptr [rbx], rax
142cf3557  movsxd   rdi, dword ptr [rbx + 0x1c]
142cf355b  lea      r9, [rip + 0x2e]
142cf3562  mov      rcx, qword ptr [rbx + 0x10]
142cf3566  mov      r8, rdi
142cf3569  lea      rdx, [rcx + rdi*8]
142cf356d  call     0x1424aed90
142cf3572  cmp      dword ptr [rbx + 0x28], edi
142cf3575  cmovg    edi, dword ptr [rbx + 0x28]
142cf3579  mov      dword ptr [rbx + 0x28], edi
142cf357c  mov      rbx, qword ptr [rsp + 0x68]
142cf3581  add      rsp, 0x30
142cf3585  pop      r14
142cf3587  pop      r12
142cf3589  pop      rdi
142cf358a  ret      
### FUNC 0x142cf35a0 0x142cf38ba len=794
142cf35a0  mov      qword ptr [rsp + 0x18], rbx
142cf35a5  mov      qword ptr [rsp + 0x20], rsi
142cf35aa  push     rbp
142cf35ab  push     rdi
142cf35ac  push     r14
142cf35ae  lea      rbp, [rsp - 0x50]
142cf35b3  sub      rsp, 0x150
142cf35ba  mov      rax, qword ptr [rip + 0xdd297f]
142cf35c1  xor      rax, rsp
142cf35c4  mov      qword ptr [rbp + 0x40], rax
142cf35c8  mov      eax, dword ptr [rdx]
142cf35ca  lea      rdi, [rcx + 0x18]
142cf35ce  mov      dword ptr [rcx], eax
142cf35d0  xor      r14d, r14d
142cf35d3  movzx    eax, word ptr [rdx + 0x86]
142cf35da  mov      rsi, rdx
142cf35dd  mov      word ptr [rcx + 4], ax
142cf35e1  mov      rbx, rcx
142cf35e4  mov      rax, qword ptr [rip + 0x8f9c4d]
142cf35eb  mov      qword ptr [rcx + 8], rax
142cf35ef  mov      rax, qword ptr [rip + 0x8f9c3a]
142cf35f6  mov      qword ptr [rcx + 0x10], rax
142cf35fa  lea      rax, [rcx + 0x40]
142cf35fe  mov      qword ptr [rax + 0x400], rax
142cf3605  mov      qword ptr [rax + 0x408], 0x10
142cf3610  lea      rax, [rcx + 0x450]
142cf3617  mov      qword ptr [rax + 0x100], rax
142cf361e  mov      qword ptr [rax + 0x108], 0x10
142cf3629  mov      qword ptr [rdi + 0x10], rdi
142cf362d  mov      qword ptr [rdi + 0x18], 2
142cf3635  movups   xmm0, xmmword ptr [rdx + 0x10]
142cf3639  mov      eax, dword ptr [rcx]
142cf363b  movups   xmmword ptr [rcx + 0x560], xmm0
142cf3642  movups   xmm1, xmmword ptr [rdx + 0x20]
142cf3646  movups   xmmword ptr [rcx + 0x570], xmm1
142cf364d  movups   xmm0, xmmword ptr [rdx + 0x30]
142cf3651  movups   xmmword ptr [rcx + 0x580], xmm0
142cf3658  test     eax, eax
142cf365a  jne      0x142cf3815
142cf3660  mov      rax, qword ptr [rdx + 0x98]
142cf3667  movups   xmm0, xmmword ptr [rdx + 0x40]
142cf366b  movups   xmm1, xmmword ptr [rdx + 0x50]
142cf366f  movzx    ecx, word ptr [rcx + 4]
142cf3673  mov      qword ptr [rsp + 0x50], rax
142cf3678  movzx    eax, word ptr [rdx + 0x8c]
142cf367f  mov      word ptr [rbp - 0x80], ax
142cf3683  movzx    eax, word ptr [rdx + 0x8e]
142cf368a  lea      rdx, [rsp + 0x50]
142cf368f  mov      word ptr [rbp - 0x7e], ax
142cf3693  mov      byte ptr [rbp - 0x7c], 1
142cf3697  mov      qword ptr [rbp - 0x78], r14
142cf369b  movaps   xmmword ptr [rsp + 0x60], xmm0
142cf36a0  movaps   xmmword ptr [rsp + 0x70], xmm1
142cf36a5  call     0x142cc3f50
142cf36aa  movdqa   xmm0, xmmword ptr [rip + 0x671dde]
142cf36b2  movdqa   xmm1, xmmword ptr [rip + 0x41cc16]
142cf36ba  mov      qword ptr [rbx + 8], rax
142cf36be  mov      eax, 0xffffffff
142cf36c3  movups   xmm2, xmmword ptr [rsi + 0x20]
142cf36c7  movups   xmm3, xmmword ptr [rsi + 0x10]
142cf36cb  movaps   xmmword ptr [rbp + 0x20], xmm2
142cf36cf  subps    xmm2, xmm3
142cf36d2  movaps   xmmword ptr [rbp - 0x40], xmm0
142cf36d6  movss    xmm0, dword ptr [rsi + 0x30]
142cf36db  movss    dword ptr [rbp + 0x30], xmm0
142cf36e0  movss    xmm0, dword ptr [rsi + 0x88]
142cf36e8  mulps    xmm2, xmm2
142cf36eb  mov      dword ptr [rbp - 0x44], eax
142cf36ee  mov      eax, dword ptr [rsi + 0x80]
142cf36f4  movaps   xmmword ptr [rbp - 0x30], xmm1
142cf36f8  movss    dword ptr [rbp - 0x14], xmm0
142cf36fd  movaps   xmm1, xmm2
142cf3700  mov      dword ptr [rbp - 8], eax
142cf3703  movzx    eax, word ptr [rsi + 0x84]
142cf370a  shufps   xmm1, xmm2, 0x99
142cf370e  addss    xmm2, xmm1
142cf3712  mov      word ptr [rbp - 4], ax
142cf3716  movzx    eax, word ptr [rsi + 0x90]
142cf371d  movaps   xmm0, xmm1
142cf3720  shufps   xmm0, xmm1, 0x55
142cf3724  mov      qword ptr [rbp - 0x60], r14
142cf3728  mov      qword ptr [rbp - 0x58], 0x42c80000
142cf3730  addss    xmm2, xmm0
142cf3734  mov      word ptr [rbp - 0x50], 1
142cf373a  mov      qword ptr [rbp - 0x4c], 0xffffffffffffffff
142cf3742  mov      qword ptr [rbp - 0x20], 0x3f800000
142cf374a  mov      dword ptr [rbp - 0x18], 0x3dcccccd
142cf3751  mov      dword ptr [rbp - 0x10], 0x41200000
142cf3758  comiss   xmm2, dword ptr [rip + 0x41d0b9]
142cf375f  mov      dword ptr [rbp - 0xc], 0x3f333333
142cf3766  mov      word ptr [rbp - 2], r14w
142cf376b  mov      dword ptr [rbp + 2], 0x100ffff
142cf3772  mov      word ptr [rbp + 6], 0x100
142cf3778  mov      word ptr [rbp], ax
142cf377c  movaps   xmmword ptr [rbp + 0x10], xmm3
142cf3780  ja       0x142cf379e
142cf3782  movaps   xmm0, xmmword ptr [rip + 0x8f9a87]
142cf3789  mulps    xmm0, xmmword ptr [rip + 0x8f9a90]
142cf3790  mulps    xmm0, xmmword ptr [rip + 0x8f9109]
142cf3797  addps    xmm0, xmm3
142cf379a  movaps   xmmword ptr [rbp + 0x20], xmm0
142cf379e  mov      rcx, qword ptr [rbx + 8]
142cf37a2  lea      rdx, [rbp - 0x60]
142cf37a6  call     0x142cd4ef0
142cf37ab  mov      ecx, dword ptr [rdi + 0x18]
142cf37ae  mov      rbx, rax
142cf37b1  cmp      dword ptr [rdi + 0x1c], ecx
142cf37b4  jne      0x142cf3801
142cf37b6  lea      eax, [rcx + rcx]
142cf37b9  xor      r9d, r9d
142cf37bc  lea      r8, [rip + 0x28723d]
142cf37c3  shl      ecx, 4
142cf37c6  mov      edx, 0x10
142cf37cb  mov      dword ptr [rdi + 0x18], eax
142cf37ce  mov      qword ptr [rsp + 0x20], r8
142cf37d3  call     0x142cadee0
142cf37d8  movsxd   r8, dword ptr [rdi + 0x1c]
142cf37dc  mov      rcx, rax
142cf37df  mov      rdx, qword ptr [rdi + 0x10]
142cf37e3  mov      rsi, rax
142cf37e6  shl      r8, 3
142cf37ea  call     0x142efe2b0
142cf37ef  mov      rcx, qword ptr [rdi + 0x10]
142cf37f3  cmp      rcx, rdi
142cf37f6  je       0x142cf37fd
142cf37f8  call     0x142cadf00
142cf37fd  mov      qword ptr [rdi + 0x10], rsi
142cf3801  movsxd   rcx, dword ptr [rdi + 0x1c]
142cf3805  mov      rax, qword ptr [rdi + 0x10]
142cf3809  mov      qword ptr [rax + rcx*8], rbx
142cf380d  inc      dword ptr [rdi + 0x1c]
142cf3810  jmp      0x142cf3896
142cf3815  cmp      eax, 1
142cf3818  jne      0x142cf3896
142cf381a  movups   xmm0, xmmword ptr [rdx + 0x40]
142cf381e  mov      eax, 0xffffffff
142cf3823  movups   xmm1, xmmword ptr [rdx + 0x50]
142cf3827  lea      rdx, [rsp + 0x50]
142cf382c  movzx    ecx, word ptr [rcx + 4]
142cf3830  mov      dword ptr [rbp - 0x7c], eax
142cf3833  movaps   xmmword ptr [rsp + 0x50], xmm0
142cf3838  movaps   xmmword ptr [rsp + 0x60], xmm1
142cf383d  mov      qword ptr [rbp - 0x68], r14
142cf3841  mov      qword ptr [rsp + 0x74], r14
142cf3846  mov      qword ptr [rsp + 0x7c], 0x3f800000
142cf384f  mov      dword ptr [rbp - 0x78], 0x1010101
142cf3856  mov      qword ptr [rbp - 0x70], r14
142cf385a  mov      word ptr [rbp - 0x73], 0x101
142cf3860  mov      byte ptr [rsp + 0x70], r14b
142cf3865  mov      byte ptr [rbp - 0x74], 1
142cf3869  call     0x142cc3d90
142cf386e  mov      qword ptr [rbx + 0x10], rax
142cf3872  lea      r8, [rsp + 0x30]
142cf3877  movups   xmm0, xmmword ptr [rsi + 0x70]
142cf387b  lea      rdx, [rsp + 0x40]
142cf3880  movups   xmm1, xmmword ptr [rsi + 0x60]
142cf3884  mov      rcx, rax
142cf3887  movaps   xmmword ptr [rsp + 0x30], xmm0
142cf388c  movaps   xmmword ptr [rsp + 0x40], xmm1
142cf3891  call     0x142cb50e0
142cf3896  mov      rcx, qword ptr [rbp + 0x40]
142cf389a  xor      rcx, rsp
142cf389d  call     0x1426c3d40
142cf38a2  lea      r11, [rsp + 0x150]
142cf38aa  mov      rbx, qword ptr [r11 + 0x30]
142cf38ae  mov      rsi, qword ptr [r11 + 0x38]
142cf38b2  mov      rsp, r11
142cf38b5  pop      r14
142cf38b7  pop      rdi
142cf38b8  pop      rbp
142cf38b9  ret      
### FUNC 0x142cf38c0 0x142cf3f75 len=1717
142cf38c0  mov      rax, rsp
142cf38c3  mov      qword ptr [rax + 0x10], rbx
142cf38c7  mov      qword ptr [rax + 8], rcx
142cf38cb  push     rbp
142cf38cc  push     rsi
142cf38cd  push     rdi
142cf38ce  push     r12
142cf38d0  push     r13
142cf38d2  push     r14
142cf38d4  push     r15
142cf38d6  sub      rsp, 0xe0
142cf38dd  cmp      dword ptr [rcx], 1
142cf38e0  mov      r14, rdx
142cf38e3  movsxd   rsi, dword ptr [rcx + 0x34]
142cf38e7  mov      rdi, rcx
142cf38ea  movaps   xmmword ptr [rax - 0x48], xmm6
142cf38ee  movaps   xmmword ptr [rax - 0x58], xmm7
142cf38f2  movaps   xmmword ptr [rax - 0x68], xmm8
142cf38f7  movaps   xmmword ptr [rax - 0x78], xmm9
142cf38fc  mov      qword ptr [rsp + 0x48], rsi
142cf3901  jne      0x142cf3bdd
142cf3907  mov      rcx, qword ptr [rcx + 0x10]
142cf390b  call     0x142cb4770
142cf3910  mov      rcx, qword ptr [rdi + 0x10]
142cf3914  movaps   xmm8, xmm0
142cf3918  call     0x142cb38b0
142cf391d  test     rsi, rsi
142cf3920  jle      0x142cf3f46
142cf3926  movdqa   xmm9, xmmword ptr [rip + 0x28de71]
142cf392f  xor      ebx, ebx
142cf3931  mov      qword ptr [rsp + 0x138], rbx
142cf3939  nop      dword ptr [rax]
142cf3940  mov      rbp, qword ptr [rdi + 0x28]
142cf3944  mov      rbp, qword ptr [rbp + rbx*8]
142cf3949  mov      rcx, rbp
142cf394c  mov      qword ptr [rsp + 0x130], rbp
142cf3954  call     0x142cb9d60
142cf3959  movzx    r13d, word ptr [rsp + 0x134]
142cf3962  mov      rdi, rax
142cf3965  shr      rax, 0x30
142cf3969  cmp      eax, 0xffff
142cf396e  jne      0x142cf3985
142cf3970  cmp      edi, -1
142cf3973  jne      0x142cf3985
142cf3975  mov      rax, rdi
142cf3978  shr      rax, 0x20
142cf397c  test     ax, ax
142cf397f  je       0x142cf3bb2
142cf3985  mov      rcx, rdi
142cf3988  call     0x142cc5730
142cf398d  mov      rcx, rdi
142cf3990  mov      rbx, rax
142cf3993  call     0x142cc57e0
142cf3998  mov      rsi, rax
142cf399b  mov      rax, rbx
142cf399e  shr      rax, 0x30
142cf39a2  cmp      word ptr [rsp + 0x136], ax
142cf39aa  jne      0x142cf39ca
142cf39ac  cmp      ebp, ebx
142cf39ae  jne      0x142cf39ca
142cf39b0  mov      rax, rbx
142cf39b3  shr      rax, 0x20
142cf39b7  cmp      r13w, ax
142cf39bb  jne      0x142cf39ca
142cf39bd  movaps   xmm7, xmm9
142cf39c1  xorps    xmm7, xmmword ptr [rip + 0x377358]
142cf39c8  jmp      0x142cf39d4
142cf39ca  movaps   xmm7, xmmword ptr [rip + 0x37734f]
142cf39d1  mov      rsi, rbx
142cf39d4  mov      rcx, rdi
142cf39d7  call     0x142cc5920
142cf39dc  xor      r15d, r15d
142cf39df  mov      r12d, eax
142cf39e2  test     eax, eax
142cf39e4  jle      0x142cf3ba2
142cf39ea  lea      r13, [rip + 0x28700f]
142cf39f1  mov      edx, r15d
142cf39f4  mov      rcx, rdi
142cf39f7  call     0x142cc5890
142cf39fc  mov      r8d, 1
142cf3a02  movaps   xmm6, xmm7
142cf3a05  mov      r9, rax
142cf3a08  movsx    rcx, word ptr [rax + 0xf6]
142cf3a10  movss    xmm3, dword ptr [rax + 0x18]
142cf3a15  mulps    xmm6, xmmword ptr [rax + 0xc0]
142cf3a1c  shufps   xmm3, xmm3, 0
142cf3a20  cmp      rcx, r8
142cf3a23  jle      0x142cf3abb
142cf3a29  cmp      rcx, 5
142cf3a2d  jl       0x142cf3a94
142cf3a2f  lea      rdx, [rcx - 5]
142cf3a33  add      rax, 0x78
142cf3a37  shr      rdx, 2
142cf3a3b  inc      rdx
142cf3a3e  lea      r8, [rdx*4 + 1]
142cf3a46  nop      word ptr [rax + rax]
142cf3a50  movss    xmm0, dword ptr [rax - 0x30]
142cf3a55  movss    xmm1, dword ptr [rax]
142cf3a59  lea      rax, [rax + 0xc0]
142cf3a60  shufps   xmm0, xmm0, 0
142cf3a64  shufps   xmm1, xmm1, 0
142cf3a68  minps    xmm3, xmm0
142cf3a6b  movss    xmm0, dword ptr [rax - 0x90]
142cf3a73  shufps   xmm0, xmm0, 0
142cf3a77  minps    xmm3, xmm1
142cf3a7a  movss    xmm1, dword ptr [rax - 0x60]
142cf3a7f  shufps   xmm1, xmm1, 0
142cf3a83  minps    xmm3, xmm0
142cf3a86  minps    xmm3, xmm1
142cf3a89  sub      rdx, 1
142cf3a8d  jne      0x142cf3a50
142cf3a8f  cmp      r8, rcx
142cf3a92  jge      0x142cf3abb
142cf3a94  lea      rdx, [r8 + r8*2]
142cf3a98  shl      rdx, 4
142cf3a9c  add      rdx, 0x18
142cf3aa0  add      rdx, r9
142cf3aa3  sub      rcx, r8
142cf3aa6  movss    xmm0, dword ptr [rdx]
142cf3aaa  lea      rdx, [rdx + 0x30]
142cf3aae  shufps   xmm0, xmm0, 0
142cf3ab2  minps    xmm3, xmm0
142cf3ab5  sub      rcx, 1
142cf3ab9  jne      0x142cf3aa6
142cf3abb  mov      ecx, dword ptr [r14 + 0x208]
142cf3ac2  movaps   xmm2, xmm6
142cf3ac5  mulps    xmm2, xmm8
142cf3ac9  mov      dword ptr [rsp + 0x70], 0
142cf3ad1  shufps   xmm6, xmm6, 0x27
142cf3ad5  mov      qword ptr [rsp + 0x74], rsi
142cf3ada  mov      word ptr [rsp + 0x7c], 0
142cf3ae1  movaps   xmm1, xmm2
142cf3ae4  shufps   xmm1, xmm2, 0x99
142cf3ae8  addss    xmm2, xmm1
142cf3aec  movaps   xmm0, xmm1
142cf3aef  shufps   xmm0, xmm1, 0x55
142cf3af3  addss    xmm2, xmm0
142cf3af7  shufps   xmm2, xmm2, 0
142cf3afb  subps    xmm2, xmm3
142cf3afe  movss    xmm6, xmm2
142cf3b02  shufps   xmm6, xmm6, 0x27
142cf3b06  cmp      dword ptr [r14 + 0x20c], ecx
142cf3b0d  jne      0x142cf3b66
142cf3b0f  lea      eax, [rcx + rcx]
142cf3b12  mov      qword ptr [rsp + 0x20], r13
142cf3b17  shl      ecx, 6
142cf3b1a  xor      r9d, r9d
142cf3b1d  mov      r8, r13
142cf3b20  mov      dword ptr [r14 + 0x208], eax
142cf3b27  mov      edx, 0x10
142cf3b2c  call     0x142cadee0
142cf3b31  movsxd   r8, dword ptr [r14 + 0x20c]
142cf3b38  mov      rcx, rax
142cf3b3b  mov      rdx, qword ptr [r14 + 0x200]
142cf3b42  mov      rbx, rax
142cf3b45  shl      r8, 5
142cf3b49  call     0x142efe2b0
142cf3b4e  mov      rcx, qword ptr [r14 + 0x200]
142cf3b55  cmp      rcx, r14
142cf3b58  je       0x142cf3b5f
142cf3b5a  call     0x142cadf00
142cf3b5f  mov      qword ptr [r14 + 0x200], rbx
142cf3b66  movsxd   rcx, dword ptr [r14 + 0x20c]
142cf3b6d  inc      r15d
142cf3b70  mov      rax, qword ptr [r14 + 0x200]
142cf3b77  movaps   xmm0, xmmword ptr [rsp + 0x70]
142cf3b7c  shl      rcx, 5
142cf3b80  movups   xmmword ptr [rcx + rax], xmm6
142cf3b84  movups   xmmword ptr [rcx + rax + 0x10], xmm0
142cf3b89  inc      dword ptr [r14 + 0x20c]
142cf3b90  cmp      r15d, r12d
142cf3b93  jl       0x142cf39f1
142cf3b99  movzx    r13d, word ptr [rsp + 0x134]
142cf3ba2  mov      rdx, rdi
142cf3ba5  mov      rcx, rbp
142cf3ba8  call     0x142cba180
142cf3bad  jmp      0x142cf3962
142cf3bb2  mov      rbx, qword ptr [rsp + 0x138]
142cf3bba  mov      rdi, qword ptr [rsp + 0x120]
142cf3bc2  inc      rbx
142cf3bc5  mov      qword ptr [rsp + 0x138], rbx
142cf3bcd  cmp      rbx, qword ptr [rsp + 0x48]
142cf3bd2  jl       0x142cf3940
142cf3bd8  jmp      0x142cf3f46
142cf3bdd  mov      rcx, qword ptr [rcx + 8]
142cf3be1  call     0x142cd4ff0
142cf3be6  mov      rcx, qword ptr [rdi + 8]
142cf3bea  movaps   xmm8, xmm0
142cf3bee  call     0x142cd5170
142cf3bf3  mov      rcx, qword ptr [rdi + 8]
142cf3bf7  movzx    r15d, ax
142cf3bfb  mov      word ptr [rsp + 0x138], ax
142cf3c03  call     0x142cd5070
142cf3c08  mov      rcx, qword ptr [rdi + 8]
142cf3c0c  movzx    r12d, ax
142cf3c10  mov      word ptr [rsp + 0x30], ax
142cf3c15  call     0x142cd4d90
142cf3c1a  test     rsi, rsi
142cf3c1d  jle      0x142cf3f46
142cf3c23  movdqa   xmm9, xmmword ptr [rip + 0x28db74]
142cf3c2c  xor      ebx, ebx
142cf3c2e  mov      qword ptr [rsp + 0x40], rbx
142cf3c33  mov      rbp, qword ptr [rdi + 0x28]
142cf3c37  mov      rbp, qword ptr [rbp + rbx*8]
142cf3c3c  mov      rcx, rbp
142cf3c3f  mov      qword ptr [rsp + 0x50], rbp
142cf3c44  mov      qword ptr [rsp + 0x38], rbp
142cf3c49  call     0x142cb9d60
142cf3c4e  mov      rdi, rax
142cf3c51  shr      rax, 0x30
142cf3c55  cmp      eax, 0xffff
142cf3c5a  jne      0x142cf3c71
142cf3c5c  cmp      edi, -1
142cf3c5f  jne      0x142cf3c71
142cf3c61  mov      rax, rdi
142cf3c64  shr      rax, 0x20
142cf3c68  test     ax, ax
142cf3c6b  je       0x142cf3f26
142cf3c71  mov      rcx, rdi
142cf3c74  call     0x142cc5730
142cf3c79  mov      rcx, rdi
142cf3c7c  mov      rbx, rax
142cf3c7f  call     0x142cc57e0
142cf3c84  mov      rsi, rax
142cf3c87  mov      rax, rbx
142cf3c8a  shr      rax, 0x30
142cf3c8e  cmp      word ptr [rsp + 0x3e], ax
142cf3c93  jne      0x142cf3cb4
142cf3c95  cmp      ebp, ebx
142cf3c97  jne      0x142cf3cb4
142cf3c99  mov      rax, rbx
142cf3c9c  shr      rax, 0x20
142cf3ca0  cmp      word ptr [rsp + 0x3c], ax
142cf3ca5  jne      0x142cf3cb4
142cf3ca7  movaps   xmm7, xmm9
142cf3cab  xorps    xmm7, xmmword ptr [rip + 0x37706e]
142cf3cb2  jmp      0x142cf3cbe
142cf3cb4  movaps   xmm7, xmmword ptr [rip + 0x377065]
142cf3cbb  mov      rsi, rbx
142cf3cbe  mov      rcx, rsi
142cf3cc1  call     0x142cba420
142cf3cc6  xor      bl, bl
142cf3cc8  xor      r13b, r13b
142cf3ccb  mov      byte ptr [rsp + 0x130], bl
142cf3cd2  cmp      al, 2
142cf3cd4  jne      0x142cf3d24
142cf3cd6  mov      r13b, 1
142cf3cd9  cmp      r15w, -1
142cf3cde  je       0x142cf3cfe
142cf3ce0  mov      rcx, rsi
142cf3ce3  call     0x142cba360
142cf3ce8  mov      rcx, rax
142cf3ceb  call     0x142cd5170
142cf3cf0  cmp      ax, r15w
142cf3cf4  sete     bl
142cf3cf7  mov      byte ptr [rsp + 0x130], bl
142cf3cfe  mov      rcx, rsi
142cf3d01  call     0x142cba360
142cf3d06  mov      rcx, rax
142cf3d09  call     0x142cd5070
142cf3d0e  cmp      ax, r12w
142cf3d12  jge      0x142cf3d24
142cf3d14  mov      rdx, rdi
142cf3d17  mov      rcx, rbp
142cf3d1a  call     0x142cba180
142cf3d1f  jmp      0x142cf3c4e
142cf3d24  mov      rcx, rdi
142cf3d27  call     0x142cc5920
142cf3d2c  xor      r15d, r15d
142cf3d2f  mov      r12d, eax
142cf3d32  test     eax, eax
142cf3d34  jle      0x142cf3f07
142cf3d3a  lea      rbp, [rip + 0x286cbf]
142cf3d41  mov      edx, r15d
142cf3d44  mov      rcx, rdi
142cf3d47  call     0x142cc5890
142cf3d4c  mov      r8d, 1
142cf3d52  movaps   xmm6, xmm7
142cf3d55  mov      r9, rax
142cf3d58  movsx    rcx, word ptr [rax + 0xf6]
142cf3d60  movss    xmm3, dword ptr [rax + 0x18]
142cf3d65  mulps    xmm6, xmmword ptr [rax + 0xc0]
142cf3d6c  shufps   xmm3, xmm3, 0
142cf3d70  cmp      rcx, r8
142cf3d73  jle      0x142cf3e0b
142cf3d79  cmp      rcx, 5
142cf3d7d  jl       0x142cf3de4
142cf3d7f  lea      rdx, [rcx - 5]
142cf3d83  add      rax, 0x78
142cf3d87  shr      rdx, 2
142cf3d8b  inc      rdx
142cf3d8e  lea      r8, [rdx*4 + 1]
142cf3d96  nop      word ptr [rax + rax]
142cf3da0  movss    xmm0, dword ptr [rax - 0x30]
142cf3da5  movss    xmm1, dword ptr [rax]
142cf3da9  lea      rax, [rax + 0xc0]
142cf3db0  shufps   xmm0, xmm0, 0
142cf3db4  shufps   xmm1, xmm1, 0
142cf3db8  minps    xmm3, xmm0
142cf3dbb  movss    xmm0, dword ptr [rax - 0x90]
142cf3dc3  shufps   xmm0, xmm0, 0
142cf3dc7  minps    xmm3, xmm1
142cf3dca  movss    xmm1, dword ptr [rax - 0x60]
142cf3dcf  shufps   xmm1, xmm1, 0
142cf3dd3  minps    xmm3, xmm0
142cf3dd6  minps    xmm3, xmm1
142cf3dd9  sub      rdx, 1
142cf3ddd  jne      0x142cf3da0
142cf3ddf  cmp      r8, rcx
142cf3de2  jge      0x142cf3e0b
142cf3de4  lea      rdx, [r8 + r8*2]
142cf3de8  shl      rdx, 4
142cf3dec  add      rdx, 0x18
142cf3df0  add      rdx, r9
142cf3df3  sub      rcx, r8
142cf3df6  movss    xmm0, dword ptr [rdx]
142cf3dfa  lea      rdx, [rdx + 0x30]
142cf3dfe  shufps   xmm0, xmm0, 0
142cf3e02  minps    xmm3, xmm0
142cf3e05  sub      rcx, 1
142cf3e09  jne      0x142cf3df6
142cf3e0b  mov      ecx, dword ptr [r14 + 0x208]
142cf3e12  movaps   xmm2, xmm6
142cf3e15  mulps    xmm2, xmm8
142cf3e19  mov      dword ptr [rsp + 0x90], 0
142cf3e24  shufps   xmm6, xmm6, 0x27
142cf3e28  mov      qword ptr [rsp + 0x94], rsi
142cf3e30  mov      byte ptr [rsp + 0x9c], bl
142cf3e37  movaps   xmm1, xmm2
142cf3e3a  mov      byte ptr [rsp + 0x9d], r13b
142cf3e42  shufps   xmm1, xmm2, 0x99
142cf3e46  addss    xmm2, xmm1
142cf3e4a  movaps   xmm0, xmm1
142cf3e4d  shufps   xmm0, xmm1, 0x55
142cf3e51  addss    xmm2, xmm0
142cf3e55  shufps   xmm2, xmm2, 0
142cf3e59  subps    xmm2, xmm3
142cf3e5c  movss    xmm6, xmm2
142cf3e60  shufps   xmm6, xmm6, 0x27
142cf3e64  cmp      dword ptr [r14 + 0x20c], ecx
142cf3e6b  jne      0x142cf3ecc
142cf3e6d  lea      eax, [rcx + rcx]
142cf3e70  mov      qword ptr [rsp + 0x20], rbp
142cf3e75  shl      ecx, 6
142cf3e78  xor      r9d, r9d
142cf3e7b  mov      r8, rbp
142cf3e7e  mov      dword ptr [r14 + 0x208], eax
142cf3e85  mov      edx, 0x10
142cf3e8a  call     0x142cadee0
142cf3e8f  movsxd   r8, dword ptr [r14 + 0x20c]
142cf3e96  mov      rcx, rax
142cf3e99  mov      rdx, qword ptr [r14 + 0x200]
142cf3ea0  mov      rbx, rax
142cf3ea3  shl      r8, 5
142cf3ea7  call     0x142efe2b0
142cf3eac  mov      rcx, qword ptr [r14 + 0x200]
142cf3eb3  cmp      rcx, r14
142cf3eb6  je       0x142cf3ebd
142cf3eb8  call     0x142cadf00
142cf3ebd  mov      qword ptr [r14 + 0x200], rbx
142cf3ec4  movzx    ebx, byte ptr [rsp + 0x130]
142cf3ecc  movsxd   rcx, dword ptr [r14 + 0x20c]
142cf3ed3  inc      r15d
142cf3ed6  mov      rax, qword ptr [r14 + 0x200]
142cf3edd  movaps   xmm0, xmmword ptr [rsp + 0x90]
142cf3ee5  shl      rcx, 5
142cf3ee9  movups   xmmword ptr [rcx + rax], xmm6
142cf3eed  movups   xmmword ptr [rcx + rax + 0x10], xmm0
142cf3ef2  inc      dword ptr [r14 + 0x20c]
142cf3ef9  cmp      r15d, r12d
142cf3efc  jl       0x142cf3d41
142cf3f02  mov      rbp, qword ptr [rsp + 0x50]
142cf3f07  mov      rdx, rdi
142cf3f0a  mov      rcx, rbp
142cf3f0d  call     0x142cba180
142cf3f12  movzx    r15d, word ptr [rsp + 0x138]
142cf3f1b  movzx    r12d, word ptr [rsp + 0x30]
142cf3f21  jmp      0x142cf3c4e
142cf3f26  mov      rbx, qword ptr [rsp + 0x40]
142cf3f2b  mov      rdi, qword ptr [rsp + 0x120]
142cf3f33  inc      rbx
142cf3f36  mov      qword ptr [rsp + 0x40], rbx
142cf3f3b  cmp      rbx, qword ptr [rsp + 0x48]
142cf3f40  jl       0x142cf3c33
142cf3f46  lea      r11, [rsp + 0xe0]
142cf3f4e  mov      rbx, qword ptr [r11 + 0x48]
142cf3f52  movaps   xmm6, xmmword ptr [r11 - 0x10]
142cf3f57  movaps   xmm7, xmmword ptr [r11 - 0x20]
142cf3f5c  movaps   xmm8, xmmword ptr [r11 - 0x30]
142cf3f61  movaps   xmm9, xmmword ptr [r11 - 0x40]
142cf3f66  mov      rsp, r11
142cf3f69  pop      r15
142cf3f6b  pop      r14
142cf3f6d  pop      r13
142cf3f6f  pop      r12
142cf3f71  pop      rdi
142cf3f72  pop      rsi
142cf3f73  pop      rbp
142cf3f74  ret      
