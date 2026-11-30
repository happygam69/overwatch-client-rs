; 0x140cb6f90..0x140cb749e linear .pdata disassembly
0000000140cb6f90  488bc4               mov      rax, rsp
0000000140cb6f93  48895810             mov      qword ptr [rax + 0x10], rbx
0000000140cb6f97  48896818             mov      qword ptr [rax + 0x18], rbp
0000000140cb6f9b  56                   push     rsi
0000000140cb6f9c  57                   push     rdi
0000000140cb6f9d  4154                 push     r12
0000000140cb6f9f  4156                 push     r14
0000000140cb6fa1  4157                 push     r15
0000000140cb6fa3  4881ec90000000       sub      rsp, 0x90
0000000140cb6faa  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cb6fae  4c8d4808             lea      r9, [rax + 8]
0000000140cb6fb2  498be8               mov      rbp, r8
0000000140cb6fb5  4c8bf2               mov      r14, rdx
0000000140cb6fb8  488bf1               mov      rsi, rcx
0000000140cb6fbb  4c8d4020             lea      r8, [rax + 0x20]
0000000140cb6fbf  49bf28a398471a42e201 movabs   r15, 0x1e2421a4798a328
0000000140cb6fc9  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb6fce  4903df               add      rbx, r15
0000000140cb6fd1  488d4c2428           lea      rcx, [rsp + 0x28]
0000000140cb6fd6  48c1cb22             ror      rbx, 0x22
0000000140cb6fda  49bc0d1708b33c9e37e1 movabs   r12, 0xe1379e3cb308170d
0000000140cb6fe4  4933dc               xor      rbx, r12
0000000140cb6fe7  48c1cb2b             ror      rbx, 0x2b
0000000140cb6feb  e8706ffcff           call     0x140c7df60
0000000140cb6ff0  448b8424c0000000     mov      r8d, dword ptr [rsp + 0xc0]
0000000140cb6ff8  8b8c24d8000000       mov      ecx, dword ptr [rsp + 0xd8]
0000000140cb6fff  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb7007  488bfa               mov      rdi, rdx
0000000140cb700a  4823542430           and      rdx, qword ptr [rsp + 0x30]
0000000140cb700f  48237c2428           and      rdi, qword ptr [rsp + 0x28]
0000000140cb7014  488bc2               mov      rax, rdx
0000000140cb7017  48d1e8               shr      rax, 1
0000000140cb701a  48d3ef               shr      rdi, cl
0000000140cb701d  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb7027  4823c1               and      rax, rcx
0000000140cb702a  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cb7034  482bd0               sub      rdx, rax
0000000140cb7037  488bc2               mov      rax, rdx
0000000140cb703a  4823d1               and      rdx, rcx
0000000140cb703d  48c1e802             shr      rax, 2
0000000140cb7041  4823c1               and      rax, rcx
0000000140cb7044  4803c2               add      rax, rdx
0000000140cb7047  488bc8               mov      rcx, rax
0000000140cb704a  48c1e904             shr      rcx, 4
0000000140cb704e  4803c8               add      rcx, rax
0000000140cb7051  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb705b  4823c8               and      rcx, rax
0000000140cb705e  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb7068  480fafc8             imul     rcx, rax
0000000140cb706c  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb7075  48c1e938             shr      rcx, 0x38
0000000140cb7079  4803c8               add      rcx, rax
0000000140cb707c  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb7083  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb7087  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb7091  48c1ca38             ror      rdx, 0x38
0000000140cb7095  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb709a  4803d0               add      rdx, rax
0000000140cb709d  488b05f424ec02       mov      rax, qword ptr [rip + 0x2ec24f4]
0000000140cb70a4  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb70ab  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb70b5  4833d0               xor      rdx, rax
0000000140cb70b8  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb70c2  482bd0               sub      rdx, rax
0000000140cb70c5  0fb6052710b902       movzx    eax, byte ptr [rip + 0x2b91027]
0000000140cb70cc  4833d0               xor      rdx, rax
0000000140cb70cf  4889542420           mov      qword ptr [rsp + 0x20], rdx
0000000140cb70d4  e867c388ff           call     0x140543440
0000000140cb70d9  0f1f8000000000       nop      dword ptr [rax]
0000000140cb70e0  7d07                 jge      0x140cb70e9
0000000140cb70e2  8ae4                 mov      ah, ah
0000000140cb70e4  7c33                 jl       0x140cb7119
0000000140cb70e6  6a80                 push     -0x80
0000000140cb70e8  e87d280000           call     0x140cb996a
0000000140cb70ed  e87c2b0100           call     0x140cc9c6e
0000000140cb70f2  c6c1a3               mov      cl, 0xa3
0000000140cb70f5  c6c158               mov      cl, 0x58
0000000140cb70f8  80c12f               add      cl, 0x2f
0000000140cb70fb  f6db                 neg      bl
0000000140cb70fd  80c793               add      bh, 0x93
0000000140cb7100  81c7907d16d9         add      edi, 0xd9167d90
0000000140cb7106  7eec                 jle      0x140cb70f4
0000000140cb7108  f6de                 neg      dh
0000000140cb710a  0f31                 rdtsc    
0000000140cb710c  6a05                 push     5
0000000140cb710e  c6c6c7               mov      dh, 0xc7
0000000140cb7111  c7c07ded7bef         mov      eax, 0xef7bed7d
0000000140cb7117  69a1ebd3488b442420f7 imul     esp, dword ptr [rcx - 0x74b72c15], 0xf7202444
0000000140cb7121  df488b               fisttp   word ptr [rax - 0x75]
0000000140cb7124  d80f                 fmul     dword ptr [rdi]
0000000140cb7126  29b42480000000       sub      dword ptr [rsp + 0x80], esi
0000000140cb712d  48c1e815             shr      rax, 0x15
0000000140cb7131  48c1e32b             shl      rbx, 0x2b
0000000140cb7135  480bd8               or       rbx, rax
0000000140cb7138  0f297c2470           movaps   xmmword ptr [rsp + 0x70], xmm7
0000000140cb713d  4863c7               movsxd   rax, edi
0000000140cb7140  440f29442460         movaps   xmmword ptr [rsp + 0x60], xmm8
0000000140cb7146  440f294c2450         movaps   xmmword ptr [rsp + 0x50], xmm9
0000000140cb714c  4823d8               and      rbx, rax
0000000140cb714f  0f8411030000         je       0x140cb7466
0000000140cb7155  488bcb               mov      rcx, rbx
0000000140cb7158  e86362fcff           call     0x140c7d3c0
0000000140cb715d  84c0                 test     al, al
0000000140cb715f  0f8501030000         jne      0x140cb7466
0000000140cb7165  488b03               mov      rax, qword ptr [rbx]
0000000140cb7168  33d2                 xor      edx, edx
0000000140cb716a  488bcb               mov      rcx, rbx
0000000140cb716d  ff5050               call     qword ptr [rax + 0x50]
0000000140cb7170  488d542440           lea      rdx, [rsp + 0x40]
0000000140cb7175  488bce               mov      rcx, rsi
0000000140cb7178  440f28c8             movaps   xmm9, xmm0
0000000140cb717c  e84f01ffff           call     0x140ca72d0
0000000140cb7181  f30f10542440         movss    xmm2, dword ptr [rsp + 0x40]
0000000140cb7187  f30f10442444         movss    xmm0, dword ptr [rsp + 0x44]
0000000140cb718d  f30f104c2448         movss    xmm1, dword ptr [rsp + 0x48]
0000000140cb7193  f30f103535392c02     movss    xmm6, dword ptr [rip + 0x22c3935]
0000000140cb719b  f30f59d2             mulss    xmm2, xmm2
0000000140cb719f  f30f59c0             mulss    xmm0, xmm0
0000000140cb71a3  f30f59c9             mulss    xmm1, xmm1
0000000140cb71a7  f30f58d0             addss    xmm2, xmm0
0000000140cb71ab  f30f58d1             addss    xmm2, xmm1
0000000140cb71af  0f2fd6               comiss   xmm2, xmm6
0000000140cb71b2  0f82ae020000         jb       0x140cb7466
0000000140cb71b8  0f28642440           movaps   xmm4, xmmword ptr [rsp + 0x40]
0000000140cb71bd  0f282d1c964502       movaps   xmm5, xmmword ptr [rip + 0x245961c]
0000000140cb71c4  0f28cc               movaps   xmm1, xmm4
0000000140cb71c7  0f283d32964502       movaps   xmm7, xmmword ptr [rip + 0x2459632]
0000000140cb71ce  0f28dd               movaps   xmm3, xmm5
0000000140cb71d1  0f59cc               mulps    xmm1, xmm4
0000000140cb71d4  0f28d1               movaps   xmm2, xmm1
0000000140cb71d7  0f28c1               movaps   xmm0, xmm1
0000000140cb71da  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb71de  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb71e2  0f58d0               addps    xmm2, xmm0
0000000140cb71e5  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb71e9  0f58d1               addps    xmm2, xmm1
0000000140cb71ec  0f52ca               rsqrtps  xmm1, xmm2
0000000140cb71ef  0f28c1               movaps   xmm0, xmm1
0000000140cb71f2  0f59c1               mulps    xmm0, xmm1
0000000140cb71f5  0f59cf               mulps    xmm1, xmm7
0000000140cb71f8  0f59c2               mulps    xmm0, xmm2
0000000140cb71fb  0f5cd8               subps    xmm3, xmm0
0000000140cb71fe  0f59d9               mulps    xmm3, xmm1
0000000140cb7201  0f59dc               mulps    xmm3, xmm4
0000000140cb7204  0f28d3               movaps   xmm2, xmm3
0000000140cb7207  0f295c2440           movaps   xmmword ptr [rsp + 0x40], xmm3
0000000140cb720c  410f5916             mulps    xmm2, xmmword ptr [r14]
0000000140cb7210  0f28ca               movaps   xmm1, xmm2
0000000140cb7213  0f28c2               movaps   xmm0, xmm2
0000000140cb7216  0fc6ca55             shufps   xmm1, xmm2, 0x55
0000000140cb721a  0fc6c200             shufps   xmm0, xmm2, 0
0000000140cb721e  0f58c8               addps    xmm1, xmm0
0000000140cb7221  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000140cb7225  0f58ca               addps    xmm1, xmm2
0000000140cb7228  0fc6c900             shufps   xmm1, xmm1, 0
0000000140cb722c  0f59cb               mulps    xmm1, xmm3
0000000140cb722f  0f59c9               mulps    xmm1, xmm1
0000000140cb7232  0f28d1               movaps   xmm2, xmm1
0000000140cb7235  0f28c1               movaps   xmm0, xmm1
0000000140cb7238  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000140cb723c  0fc6c100             shufps   xmm0, xmm1, 0
0000000140cb7240  0f58d0               addps    xmm2, xmm0
0000000140cb7243  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000140cb7247  0f58d1               addps    xmm2, xmm1
0000000140cb724a  0f2fd6               comiss   xmm2, xmm6
0000000140cb724d  0f57f6               xorps    xmm6, xmm6
0000000140cb7250  7629                 jbe      0x140cb727b
0000000140cb7252  f30f10f2             movss    xmm6, xmm2
0000000140cb7256  0f28d6               movaps   xmm2, xmm6
0000000140cb7259  0f28ce               movaps   xmm1, xmm6
0000000140cb725c  f30f52d6             rsqrtss  xmm2, xmm6
0000000140cb7260  0f28c2               movaps   xmm0, xmm2
0000000140cb7263  f30f59c2             mulss    xmm0, xmm2
0000000140cb7267  f30f59d7             mulss    xmm2, xmm7
0000000140cb726b  f30f59c8             mulss    xmm1, xmm0
0000000140cb726f  f30f5ce9             subss    xmm5, xmm1
0000000140cb7273  f30f59ea             mulss    xmm5, xmm2
0000000140cb7277  f30f59f5             mulss    xmm6, xmm5
0000000140cb727b  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140cb727f  488d8c24c0000000     lea      rcx, [rsp + 0xc0]
0000000140cb7287  4903df               add      rbx, r15
0000000140cb728a  48b821782cdd67461872 movabs   rax, 0x72184667dd2c7821
0000000140cb7294  48c1cb22             ror      rbx, 0x22
0000000140cb7298  48bf69449125fcebe8b9 movabs   rdi, 0xb9e8ebfc25914469
0000000140cb72a2  4933dc               xor      rbx, r12
0000000140cb72a5  48c1cb2b             ror      rbx, 0x2b
0000000140cb72a9  488b5b28             mov      rbx, qword ptr [rbx + 0x28]
0000000140cb72ad  482bd8               sub      rbx, rax
0000000140cb72b0  48b89937f5229b26f38e movabs   rax, 0x8ef3269b22f53799
0000000140cb72ba  4833d8               xor      rbx, rax
0000000140cb72bd  e8ee9bfbff           call     0x140c70eb0
0000000140cb72c2  488b143b             mov      rdx, qword ptr [rbx + rdi]
0000000140cb72c6  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140cb72d0  4803d1               add      rdx, rcx
0000000140cb72d3  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140cb72dd  48c1ca1f             ror      rdx, 0x1f
0000000140cb72e1  4833d1               xor      rdx, rcx
0000000140cb72e4  0fb608               movzx    ecx, byte ptr [rax]
0000000140cb72e7  48c1ca29             ror      rdx, 0x29
0000000140cb72eb  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
0000000140cb72f5  4803c2               add      rax, rdx
0000000140cb72f8  488b3cc8             mov      rdi, qword ptr [rax + rcx*8]
0000000140cb72fc  4885ff               test     rdi, rdi
0000000140cb72ff  0f8461010000         je       0x140cb7466
0000000140cb7305  488bcf               mov      rcx, rdi
0000000140cb7308  e8139afbff           call     0x140c70d20
0000000140cb730d  488bd8               mov      rbx, rax
0000000140cb7310  4885c0               test     rax, rax
0000000140cb7313  0f844d010000         je       0x140cb7466
0000000140cb7319  488bcf               mov      rcx, rdi
0000000140cb731c  e86f9afbff           call     0x140c70d90
0000000140cb7321  488bcf               mov      rcx, rdi
0000000140cb7324  440f28c0             movaps   xmm8, xmm0
0000000140cb7328  e8839afbff           call     0x140c70db0
0000000140cb732d  0f28f8               movaps   xmm7, xmm0
0000000140cb7330  0f5405b9372c02       andps    xmm0, xmmword ptr [rip + 0x22c37b9]
0000000140cb7337  0f2f0542a42c02       comiss   xmm0, dword ptr [rip + 0x22ca442]
0000000140cb733e  0f8622010000         jbe      0x140cb7466
0000000140cb7344  488bce               mov      rcx, rsi
0000000140cb7347  e8f4fefeff           call     0x140ca7240
0000000140cb734c  4885c0               test     rax, rax
0000000140cb734f  740e                 je       0x140cb735f
0000000140cb7351  488b18               mov      rbx, qword ptr [rax]
0000000140cb7354  f3440f104010         movss    xmm8, dword ptr [rax + 0x10]
0000000140cb735a  f30f10780c           movss    xmm7, dword ptr [rax + 0xc]
0000000140cb735f  0f543d8a372c02       andps    xmm7, xmmword ptr [rip + 0x22c378a]
0000000140cb7366  0f57c0               xorps    xmm0, xmm0
0000000140cb7369  448b4b10             mov      r9d, dword ptr [rbx + 0x10]
0000000140cb736d  488b5308             mov      rdx, qword ptr [rbx + 8]
0000000140cb7371  f30f5ef7             divss    xmm6, xmm7
0000000140cb7375  0f28de               movaps   xmm3, xmm6
0000000140cb7378  f30f5d1d64372c02     minss    xmm3, dword ptr [rip + 0x22c3764]
0000000140cb7380  f30f5fd8             maxss    xmm3, xmm0
0000000140cb7384  4183f901             cmp      r9d, 1
0000000140cb7388  7510                 jne      0x140cb739a
0000000140cb738a  8b4a04               mov      ecx, dword ptr [rdx + 4]
0000000140cb738d  488b03               mov      rax, qword ptr [rbx]
0000000140cb7390  f30f101c88           movss    xmm3, dword ptr [rax + rcx*4]
0000000140cb7395  e9b3000000           jmp      0x140cb744d
0000000140cb739a  f30f1002             movss    xmm0, dword ptr [rdx]
0000000140cb739e  418d41ff             lea      eax, [r9 - 1]
0000000140cb73a2  0f2fd8               comiss   xmm3, xmm0
0000000140cb73a5  8bc8                 mov      ecx, eax
0000000140cb73a7  7710                 ja       0x140cb73b9
0000000140cb73a9  8b4a04               mov      ecx, dword ptr [rdx + 4]
0000000140cb73ac  488b03               mov      rax, qword ptr [rbx]
0000000140cb73af  f30f101c88           movss    xmm3, dword ptr [rax + rcx*4]
0000000140cb73b4  e994000000           jmp      0x140cb744d
0000000140cb73b9  0f2f1cc2             comiss   xmm3, dword ptr [rdx + rax*8]
0000000140cb73bd  7611                 jbe      0x140cb73d0
0000000140cb73bf  8b4cc204             mov      ecx, dword ptr [rdx + rax*8 + 4]
0000000140cb73c3  488b03               mov      rax, qword ptr [rbx]
0000000140cb73c6  f30f101c88           movss    xmm3, dword ptr [rax + rcx*4]
0000000140cb73cb  e97d000000           jmp      0x140cb744d
0000000140cb73d0  4533c0               xor      r8d, r8d
0000000140cb73d3  4183f940             cmp      r9d, 0x40
0000000140cb73d7  7235                 jb       0x140cb740e
0000000140cb73d9  0f1f8000000000       nop      dword ptr [rax]
0000000140cb73e0  498d0408             lea      rax, [r8 + rcx]
0000000140cb73e4  48d1e8               shr      rax, 1
0000000140cb73e7  0f2f1cc2             comiss   xmm3, dword ptr [rdx + rax*8]
0000000140cb73eb  7605                 jbe      0x140cb73f2
0000000140cb73ed  4c8bc0               mov      r8, rax
0000000140cb73f0  eb03                 jmp      0x140cb73f5
0000000140cb73f2  488bc8               mov      rcx, rax
0000000140cb73f5  488bc1               mov      rax, rcx
0000000140cb73f8  492bc0               sub      rax, r8
0000000140cb73fb  4883f840             cmp      rax, 0x40
0000000140cb73ff  73df                 jae      0x140cb73e0
0000000140cb7401  f3420f1004c2         movss    xmm0, dword ptr [rdx + r8*8]
0000000140cb7407  4a8d04c2             lea      rax, [rdx + r8*8]
0000000140cb740b  488bd0               mov      rdx, rax
0000000140cb740e  0f2fc3               comiss   xmm0, xmm3
0000000140cb7411  7309                 jae      0x140cb741c
0000000140cb7413  4883c208             add      rdx, 8
0000000140cb7417  0f2f1a               comiss   xmm3, dword ptr [rdx]
0000000140cb741a  77f7                 ja       0x140cb7413
0000000140cb741c  f30f5c5af8           subss    xmm3, dword ptr [rdx - 8]
0000000140cb7421  488b0b               mov      rcx, qword ptr [rbx]
0000000140cb7424  8b42fc               mov      eax, dword ptr [rdx - 4]
0000000140cb7427  f30f1002             movss    xmm0, dword ptr [rdx]
0000000140cb742b  f30f5c42f8           subss    xmm0, dword ptr [rdx - 8]
0000000140cb7430  f30f101481           movss    xmm2, dword ptr [rcx + rax*4]
0000000140cb7435  8b4204               mov      eax, dword ptr [rdx + 4]
0000000140cb7438  f30f5ed8             divss    xmm3, xmm0
0000000140cb743c  f30f100c81           movss    xmm1, dword ptr [rcx + rax*4]
0000000140cb7441  f30f5cca             subss    xmm1, xmm2
0000000140cb7445  f30f59d9             mulss    xmm3, xmm1
0000000140cb7449  f30f58da             addss    xmm3, xmm2
0000000140cb744d  4885ed               test     rbp, rbp
0000000140cb7450  7405                 je       0x140cb7457
0000000140cb7452  f30f115d00           movss    dword ptr [rbp], xmm3
0000000140cb7457  f3410f59d8           mulss    xmm3, xmm8
0000000140cb745c  f3410f59d9           mulss    xmm3, xmm9
0000000140cb7461  0f28c3               movaps   xmm0, xmm3
0000000140cb7464  eb03                 jmp      0x140cb7469
0000000140cb7466  0f57c0               xorps    xmm0, xmm0
0000000140cb7469  440f284c2450         movaps   xmm9, xmmword ptr [rsp + 0x50]
0000000140cb746f  4c8d9c2490000000     lea      r11, [rsp + 0x90]
0000000140cb7477  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000140cb747b  498b6b40             mov      rbp, qword ptr [r11 + 0x40]
0000000140cb747f  440f28442460         movaps   xmm8, xmmword ptr [rsp + 0x60]
0000000140cb7485  0f287c2470           movaps   xmm7, xmmword ptr [rsp + 0x70]
0000000140cb748a  0f28b42480000000     movaps   xmm6, xmmword ptr [rsp + 0x80]
0000000140cb7492  498be3               mov      rsp, r11
0000000140cb7495  415f                 pop      r15
0000000140cb7497  415e                 pop      r14
0000000140cb7499  415c                 pop      r12
0000000140cb749b  5f                   pop      rdi
0000000140cb749c  5e                   pop      rsi
0000000140cb749d  c3                   ret      
