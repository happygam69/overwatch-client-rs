; 0x14203dae0..0x14203e0ff linear .pdata disassembly
000000014203dae0  4055                 push     rbp
000000014203dae2  53                   push     rbx
000000014203dae3  57                   push     rdi
000000014203dae4  4154                 push     r12
000000014203dae6  4155                 push     r13
000000014203dae8  4156                 push     r14
000000014203daea  4157                 push     r15
000000014203daec  488d6c24d9           lea      rbp, [rsp - 0x27]
000000014203daf1  4881ecd0000000       sub      rsp, 0xd0
000000014203daf8  488b054184a801       mov      rax, qword ptr [rip + 0x1a88441]
000000014203daff  4833c4               xor      rax, rsp
000000014203db02  48894507             mov      qword ptr [rbp + 7], rax
000000014203db06  4c8bf1               mov      r14, rcx
000000014203db09  4d8bf8               mov      r15, r8
000000014203db0c  488b4d5f             mov      rcx, qword ptr [rbp + 0x5f]
000000014203db10  4c8bea               mov      r13, rdx
000000014203db13  81fc00260000         cmp      esp, 0x2600
000000014203db19  7703                 ja       0x14203db1e
000000014203db1b  83ec08               sub      esp, 8
000000014203db1e  7508                 jne      0x14203db28
000000014203db20  7406                 je       0x14203db28
000000014203db22  e800000000           call     0x14203db27
000000014203db27  c3                   ret      
000000014203db28  50                   push     rax
000000014203db29  ebff                 jmp      0x14203db2a
000000014203db2b  c0587f1c             rcr      byte ptr [rax + 0x7f], 0x1c
000000014203db2f  c0f400               sal      ah, 0
000000014203db32  7e34                 jle      0x14203db68
000000014203db34  90                   nop      
000000014203db35  90                   nop      
000000014203db36  6690                 nop      
000000014203db38  83c318               add      ebx, 0x18
000000014203db3b  5d                   pop      rbp
000000014203db3c  80ee18               sub      dh, 0x18
000000014203db3f  7315                 jae      0x14203db56
000000014203db41  0f89cb8f0000         jns      0x142046b12
000000014203db47  7c81                 jl       0x14203daca
000000014203db49  c7c7907f2443         mov      edi, 0x43247f90
000000014203db4f  80effd               sub      bh, 0xfd
000000014203db52  81efd7b738a7         sub      edi, 0xa738b7d7
000000014203db58  80effa               sub      bh, 0xfa
000000014203db5b  81ebc5d26996         sub      ebx, 0x9669d2c5
000000014203db61  80ed84               sub      ch, 0x84
000000014203db64  c7c2f4c47e08         mov      edx, 0x87ec4f4
000000014203db6a  c0b5a5ab18146c       sal      byte ptr [rbp + 0x1418aba5], 0x6c
000000014203db71  9b                   wait     
000000014203db72  488b1d37bab301       mov      rbx, qword ptr [rip + 0x1b3ba37]
000000014203db79  4533e4               xor      r12d, r12d
000000014203db7c  4889b42428010000     mov      qword ptr [rsp + 0x128], rsi
000000014203db84  4885db               test     rbx, rbx
000000014203db87  7554                 jne      0x14203dbdd
000000014203db89  0f1f8000000000       nop      dword ptr [rax]
000000014203db90  81fc002c0000         cmp      esp, 0x2c00
000000014203db96  7703                 ja       0x14203db9b
000000014203db98  83ec91               sub      esp, -0x6f
000000014203db9b  7408                 je       0x14203dba5
000000014203db9d  7506                 jne      0x14203dba5
000000014203db9f  e800000000           call     0x14203dba4
000000014203dba4  c3                   ret      
000000014203dba5  50                   push     rax
000000014203dba6  ebff                 jmp      0x14203dba7
000000014203dba8  c05880f0             rcr      byte ptr [rax - 0x80], 0xf0
000000014203dbac  0086f6731b90         add      byte ptr [rsi - 0x6fe48c0a], al
000000014203dbb2  90                   nop      
000000014203dbb3  6690                 nop      
000000014203dbb5  c7c201fda707         mov      edx, 0x7a7fd01
000000014203dbbb  0f31                 rdtsc    
000000014203dbbd  e873180100           call     0x14204f435
000000014203dbc2  80ead6               sub      dl, 0xd6
000000014203dbc5  f6d8                 neg      al
000000014203dbc7  80c677               add      dh, 0x77
000000014203dbca  c7c69073ef2e         mov      esi, 0x2eef7390
000000014203dbd0  c0bbc6250410e4       sar      byte ptr [rbx + 0x100425c6], 0xe4
000000014203dbd7  79e9                 jns      0x14203dbc2
000000014203dbd9  7402                 je       0x14203dbdd
000000014203dbdb  0000                 add      byte ptr [rax], al
000000014203dbdd  488b05bcb9b301       mov      rax, qword ptr [rip + 0x1b3b9bc]
000000014203dbe4  4885c0               test     rax, rax
000000014203dbe7  7568                 jne      0x14203dc51
000000014203dbe9  0f1f8000000000       nop      dword ptr [rax]
000000014203dbf0  f7c1ff99b776         test     ecx, 0x76b799ff
000000014203dbf6  8af6                 mov      dh, dh
000000014203dbf8  711e                 jno      0x14203dc18
000000014203dbfa  81c15be9abfa         add      ecx, 0xfaabe95b
000000014203dc00  54                   push     rsp
000000014203dc01  f6da                 neg      dl
000000014203dc03  81c1a741a023         add      ecx, 0x23a041a7
000000014203dc09  80c56d               add      ch, 0x6d
000000014203dc0c  50                   push     rax
000000014203dc0d  57                   push     rdi
000000014203dc0e  80e92b               sub      cl, 0x2b
000000014203dc11  80c3ef               add      bl, 0xef
000000014203dc14  80c146               add      cl, 0x46
000000014203dc17  e8710d0000           call     0x14203e98d
000000014203dc1c  81c539cba50f         add      ebp, 0xfa5cb39
000000014203dc22  80c56b               add      ch, 0x6b
000000014203dc25  0f89711f0000         jns      0x14203fb9c
000000014203dc2b  c6c108               mov      cl, 8
000000014203dc2e  83c0b1               add      eax, -0x4f
000000014203dc31  55                   push     rbp
000000014203dc32  80ef18               sub      bh, 0x18
000000014203dc35  c7c257db27d6         mov      edx, 0xd627db57
000000014203dc3b  83c12e               add      ecx, 0x2e
000000014203dc3e  81ef15443b52         sub      edi, 0x523b4415
000000014203dc44  81ef67727102         sub      edi, 0x2717267
000000014203dc4a  23a2e9000200         and      esp, dword ptr [rdx + 0x200e9]
000000014203dc50  002b                 add      byte ptr [rbx], ch
000000014203dc52  4808894c242848       or       byte ptr [rcx + 0x4828244c], cl
000000014203dc59  8d4c2428             lea      ecx, [rsp + 0x28]
000000014203dc5d  e87e5b50fe           call     0x1405437e0
000000014203dc62  8b33                 mov      esi, dword ptr [rbx]
000000014203dc64  488d4c2428           lea      rcx, [rsp + 0x28]
000000014203dc69  488b7b08             mov      rdi, qword ptr [rbx + 8]
000000014203dc6d  8b5c2428             mov      ebx, dword ptr [rsp + 0x28]
000000014203dc71  488b0520b9b301       mov      rax, qword ptr [rip + 0x1b3b920]
000000014203dc78  81f3eb000000         xor      ebx, 0xeb
000000014203dc7e  81c305771d2d         add      ebx, 0x2d1d7705
000000014203dc84  c1cb0b               ror      ebx, 0xb
000000014203dc87  3398b5000000         xor      ebx, dword ptr [rax + 0xb5]
000000014203dc8d  0fb60576a28001       movzx    eax, byte ptr [rip + 0x180a276]
000000014203dc94  81f339ae8f99         xor      ebx, 0x998fae39
000000014203dc9a  c1cb15               ror      ebx, 0x15
000000014203dc9d  81eb05771d2d         sub      ebx, 0x2d1d7705
000000014203dca3  33d8                 xor      ebx, eax
000000014203dca5  895c2428             mov      dword ptr [rsp + 0x28], ebx
000000014203dca9  e8825650fe           call     0x140543330
000000014203dcae  85f6                 test     esi, esi
000000014203dcb0  0f8e3b010000         jle      0x14203ddf1
000000014203dcb6  448b542428           mov      r10d, dword ptr [rsp + 0x28]
000000014203dcbb  448d46ff             lea      r8d, [rsi - 1]
000000014203dcbf  458bcc               mov      r9d, r12d
000000014203dcc2  4183f801             cmp      r8d, 1
000000014203dcc6  7e2c                 jle      0x14203dcf4
000000014203dcc8  438d1408             lea      edx, [r8 + r9]
000000014203dccc  85d2                 test     edx, edx
000000014203dcce  7902                 jns      0x14203dcd2
000000014203dcd0  ffc2                 inc      edx
000000014203dcd2  d1fa                 sar      edx, 1
000000014203dcd4  4863c2               movsxd   rax, edx
000000014203dcd7  44391487             cmp      dword ptr [rdi + rax*4], r10d
000000014203dcdb  8d4201               lea      eax, [rdx + 1]
000000014203dcde  410f43c1             cmovae   eax, r9d
000000014203dce2  440f43c2             cmovae   r8d, edx
000000014203dce6  448bc8               mov      r9d, eax
000000014203dce9  418bc0               mov      eax, r8d
000000014203dcec  412bc1               sub      eax, r9d
000000014203dcef  83f801               cmp      eax, 1
000000014203dcf2  7fd4                 jg       0x14203dcc8
000000014203dcf4  4963c1               movsxd   rax, r9d
000000014203dcf7  44391487             cmp      dword ptr [rdi + rax*4], r10d
000000014203dcfb  7410                 je       0x14203dd0d
000000014203dcfd  4963c0               movsxd   rax, r8d
000000014203dd00  44391487             cmp      dword ptr [rdi + rax*4], r10d
000000014203dd04  0f85e7000000         jne      0x14203ddf1
000000014203dd0a  458bc8               mov      r9d, r8d
000000014203dd0d  4183f9ff             cmp      r9d, -1
000000014203dd11  0f84da000000         je       0x14203ddf1
000000014203dd17  488d4c2428           lea      rcx, [rsp + 0x28]
000000014203dd1c  895c2428             mov      dword ptr [rsp + 0x28], ebx
000000014203dd20  e80b5650fe           call     0x140543330
000000014203dd25  488b157cb8b301       mov      rdx, qword ptr [rip + 0x1b3b87c]
000000014203dd2c  0f1f4000             nop      dword ptr [rax]
000000014203dd30  81fc00460000         cmp      esp, 0x4600
000000014203dd36  7703                 ja       0x14203dd3b
000000014203dd38  83ec68               sub      esp, 0x68
000000014203dd3b  7408                 je       0x14203dd45
000000014203dd3d  7506                 jne      0x14203dd45
000000014203dd3f  e800000000           call     0x14203dd44
000000014203dd44  c3                   ret      
000000014203dd45  50                   push     rax
000000014203dd46  ebff                 jmp      0x14203dd47
000000014203dd48  c0587c39             rcr      byte ptr [rax + 0x7c], 0x39
000000014203dd4c  86c0                 xchg     al, al
000000014203dd4e  7d02                 jge      0x14203dd52
000000014203dd50  0f807d190100         jo       0x14204f6d3
000000014203dd56  6a2b                 push     0x2b
000000014203dd58  83c20c               add      edx, 0xc
000000014203dd5b  0f31                 rdtsc    
000000014203dd5d  f6d9                 neg      cl
000000014203dd5f  81c68ac07c25         add      esi, 0x257cc08a
000000014203dd65  f6dd                 neg      ch
000000014203dd67  50                   push     rax
000000014203dd68  c6c363               mov      bl, 0x63
000000014203dd6b  81c28aed7d08         add      edx, 0x87ded8a
000000014203dd71  52                   push     rdx
000000014203dd72  80e8b2               sub      al, 0xb2
000000014203dd75  81c36a537d0f         add      ebx, 0xf7d536a
000000014203dd7b  81c760fe466c         add      edi, 0x6c46fe60
000000014203dd81  c7c19b867cda         mov      ecx, 0xda7c869b
000000014203dd87  33a3104885d2         xor      esp, dword ptr [rbx - 0x2d7ab7f0]
000000014203dd8d  7544                 jne      0x14203ddd3
000000014203dd8f  90                   nop      
000000014203dd90  80ca00               or       dl, 0
000000014203dd93  7131                 jno      0x14203ddc6
000000014203dd95  90                   nop      
000000014203dd96  90                   nop      
000000014203dd97  5a                   pop      rdx
000000014203dd98  73ac                 jae      0x14203dd46
000000014203dd9a  7ad3                 jp       0x14203dd6f
000000014203dd9c  5b                   pop      rbx
000000014203dd9d  80eb69               sub      bl, 0x69
000000014203dda0  81c1bb14e644         add      ecx, 0x44e614bb
000000014203dda6  c6c055               mov      al, 0x55
000000014203dda9  e8ab270100           call     0x142050559
000000014203ddae  0f80f7810100         jo       0x142055fab
000000014203ddb4  7eff                 jle      0x14203ddb5
000000014203ddb6  e8842a0100           call     0x14205083f
000000014203ddbb  83c00c               add      eax, 0xc
000000014203ddbe  f6d9                 neg      cl
000000014203ddc0  80edff               sub      ch, 0xff
000000014203ddc3  4ef6b0907100c6       div      byte ptr [rax - 0x39ff8e70]
000000014203ddca  442420               and      al, 0x20
000000014203ddcd  23e9                 and      ebp, ecx
000000014203ddcf  830000               add      dword ptr [rax], 0
000000014203ddd2  00b901000000         add      byte ptr [rcx + 1], bh
000000014203ddd8  f00fc10a             lock xadd dword ptr [rdx], ecx
000000014203dddc  8b442428             mov      eax, dword ptr [rsp + 0x28]
000000014203dde0  81e1ff0f0000         and      ecx, 0xfff
000000014203dde6  c644242023           mov      byte ptr [rsp + 0x20], 0x23
000000014203ddeb  89448a04             mov      dword ptr [rdx + rcx*4 + 4], eax
000000014203ddef  eb65                 jmp      0x14203de56
000000014203ddf1  7f45                 jg       0x14203de38
000000014203ddf3  c0e300               shl      bl, 0
000000014203ddf6  7e10                 jle      0x14203de08
000000014203ddf8  83c69a               add      esi, -0x66
000000014203ddfb  7d20                 jge      0x14203de1d
000000014203ddfd  e8f78f0000           call     0x142046df9
000000014203de02  e8326b0000           call     0x142044939
000000014203de07  e87e1f0100           call     0x14204fd8a
000000014203de0c  c7c11040b69d         mov      ecx, 0x9db64010
000000014203de12  f6d9                 neg      cl
000000014203de14  c7c1d8310e0e         mov      ecx, 0xe0e31d8
000000014203de1a  80c70c               add      bh, 0xc
000000014203de1d  f6de                 neg      dh
000000014203de1f  80c1b1               add      cl, 0xb1
000000014203de22  83c59a               add      ebp, -0x66
000000014203de25  80c09e               add      al, 0x9e
000000014203de28  e87e260000           call     0x1420404ab
000000014203de2d  5b                   pop      rbx
000000014203de2e  0f31                 rdtsc    
000000014203de30  c7c32656aed6         mov      ebx, 0xd6ae5626
000000014203de36  0f817f170000         jno      0x14203f5bb
000000014203de3c  81eb923bff6a         sub      ebx, 0x6aff3b92
000000014203de42  e8ab650100           call     0x1420543f2
000000014203de47  55                   push     rbp
000000014203de48  6a83                 push     -0x7d
000000014203de4a  0f85f91b0100         jne      0x14204fa49
000000014203de50  bdc6442420           mov      ebp, 0x202444c6
000000014203de55  26488d4c2420         lea      rcx, es:[rsp + 0x20]
000000014203de5b  e8300050fe           call     0x14053de90
000000014203de60  0fb6442420           movzx    eax, byte ptr [rsp + 0x20]
000000014203de65  488d4c2420           lea      rcx, [rsp + 0x20]
000000014203de6a  2c48                 sub      al, 0x48
000000014203de6c  0448                 add      al, 0x48
000000014203de6e  88442420             mov      byte ptr [rsp + 0x20], al
000000014203de72  e899df4ffe           call     0x14053be10
000000014203de77  0fb64c2420           movzx    ecx, byte ptr [rsp + 0x20]
000000014203de7c  4c8d05d5f2f300       lea      r8, [rip + 0xf3f2d5]
000000014203de83  8bc1                 mov      eax, ecx
000000014203de85  83e10f               and      ecx, 0xf
000000014203de88  48c1e804             shr      rax, 4
000000014203de8c  420fb61400           movzx    edx, byte ptr [rax + r8]
000000014203de91  488b0500b7b301       mov      rax, qword ptr [rip + 0x1b3b700]
000000014203de98  c0e204               shl      dl, 4
000000014203de9b  420a1401             or       dl, byte ptr [rcx + r8]
000000014203de9f  c0ca04               ror      dl, 4
000000014203dea2  3215949e8001         xor      dl, byte ptr [rip + 0x1809e94]
000000014203dea8  c0ca05               ror      dl, 5
000000014203deab  3290d00d0000         xor      dl, byte ptr [rax + 0xdd0]
000000014203deb1  80fa40               cmp      dl, 0x40
000000014203deb4  7505                 jne      0x14203debb
000000014203deb6  410fb60424           movzx    eax, byte ptr [r12]
000000014203debb  498b4608             mov      rax, qword ptr [r14 + 8]
000000014203debf  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014203dec9  498b7d08             mov      rdi, qword ptr [r13 + 8]
000000014203decd  4803c1               add      rax, rcx
000000014203ded0  498b5d10             mov      rbx, qword ptr [r13 + 0x10]
000000014203ded4  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
000000014203dede  48c1c822             ror      rax, 0x22
000000014203dee2  4833c1               xor      rax, rcx
000000014203dee5  48b921782cdd67461872 movabs   rcx, 0x72184667dd2c7821
000000014203deef  48c1c82b             ror      rax, 0x2b
000000014203def3  488b4028             mov      rax, qword ptr [rax + 0x28]
000000014203def7  482bc1               sub      rax, rcx
000000014203defa  48b99937f5229b26f38e movabs   rcx, 0x8ef3269b22f53799
000000014203df04  4833c1               xor      rax, rcx
000000014203df07  48b971449125fcebe8b9 movabs   rcx, 0xb9e8ebfc25914471
000000014203df11  488b0408             mov      rax, qword ptr [rax + rcx]
000000014203df15  49398628070000       cmp      qword ptr [r14 + 0x728], rax
000000014203df1c  7515                 jne      0x14203df33
000000014203df1e  b101                 mov      cl, 1
000000014203df20  e84bef50fe           call     0x14054ce70
000000014203df25  4c397020             cmp      qword ptr [rax + 0x20], r14
000000014203df29  7408                 je       0x14203df33
000000014203df2b  498bce               mov      rcx, r14
000000014203df2e  e89d2c0000           call     0x142040bd0
000000014203df33  498b8620060000       mov      rax, qword ptr [r14 + 0x620]
000000014203df3a  4885c0               test     rax, rax
000000014203df3d  0f8493010000         je       0x14203e0d6
000000014203df43  b9ffff0000           mov      ecx, 0xffff
000000014203df48  663988f8310000       cmp      word ptr [rax + 0x31f8], cx
000000014203df4f  0f8481010000         je       0x14203e0d6
000000014203df55  0f2805e4ed2401       movaps   xmm0, xmmword ptr [rip + 0x124ede4]
000000014203df5c  4032f6               xor      sil, sil
000000014203df5f  488b05aa953201       mov      rax, qword ptr [rip + 0x13295aa]
000000014203df66  0f29b424c0000000     movaps   xmmword ptr [rsp + 0xc0], xmm6
000000014203df6e  f30f10b79c040000     movss    xmm6, dword ptr [rdi + 0x49c]
000000014203df76  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
000000014203df7a  0f280dbfed2401       movaps   xmm1, xmmword ptr [rip + 0x124edbf]
000000014203df81  0f110b               movups   xmmword ptr [rbx], xmm1
000000014203df84  48894328             mov      qword ptr [rbx + 0x28], rax
000000014203df88  c743300000803f       mov      dword ptr [rbx + 0x30], 0x3f800000
000000014203df8f  48c74334ffffffff     mov      qword ptr [rbx + 0x34], 0xffffffffffffffff
000000014203df97  4c896340             mov      qword ptr [rbx + 0x40], r12
000000014203df9b  c7433c01000000       mov      dword ptr [rbx + 0x3c], 1
000000014203dfa2  40887348             mov      byte ptr [rbx + 0x48], sil
000000014203dfa6  4c896320             mov      qword ptr [rbx + 0x20], r12
000000014203dfaa  6644396702           cmp      word ptr [rdi + 2], r12w
000000014203dfaf  0f8493000000         je       0x14203e048
000000014203dfb5  488b07               mov      rax, qword ptr [rdi]
000000014203dfb8  4c8d4587             lea      r8, [rbp - 0x79]
000000014203dfbc  0f28058dedf400       movaps   xmm0, xmmword ptr [rip + 0xf4ed8d]
000000014203dfc3  488d15b6e5feff       lea      rdx, [rip - 0x11a4a]
000000014203dfca  0f108f50040000       movups   xmm1, xmmword ptr [rdi + 0x450]
000000014203dfd1  498b8e20060000       mov      rcx, qword ptr [r14 + 0x620]
000000014203dfd8  488945df             mov      qword ptr [rbp - 0x21], rax
000000014203dfdc  0fb687a4040000       movzx    eax, byte ptr [rdi + 0x4a4]
000000014203dfe3  8845f7               mov      byte ptr [rbp - 9], al
000000014203dfe6  488b8790040000       mov      rax, qword ptr [rdi + 0x490]
000000014203dfed  0f2945c7             movaps   xmmword ptr [rbp - 0x39], xmm0
000000014203dff1  0f108760040000       movups   xmm0, xmmword ptr [rdi + 0x460]
000000014203dff8  0f294d87             movaps   xmmword ptr [rbp - 0x79], xmm1
000000014203dffc  f30f108f80040000     movss    xmm1, dword ptr [rdi + 0x480]
000000014203e004  488945af             mov      qword ptr [rbp - 0x51], rax
000000014203e008  8b8798040000         mov      eax, dword ptr [rdi + 0x498]
000000014203e00e  8945b7               mov      dword ptr [rbp - 0x49], eax
000000014203e011  f30f114dd7           movss    dword ptr [rbp - 0x29], xmm1
000000014203e016  f30f1175a7           movss    dword ptr [rbp - 0x59], xmm6
000000014203e01b  c745db0ad7a33b       mov      dword ptr [rbp - 0x25], 0x3ba3d70a
000000014203e022  408875f8             mov      byte ptr [rbp - 8], sil
000000014203e026  0f294597             movaps   xmmword ptr [rbp - 0x69], xmm0
000000014203e02a  4c896de7             mov      qword ptr [rbp - 0x19], r13
000000014203e02e  0fb789f8310000       movzx    ecx, word ptr [rcx + 0x31f8]
000000014203e035  e86665c800           call     0x142cc45a0
000000014203e03a  41387539             cmp      byte ptr [r13 + 0x39], sil
000000014203e03e  7408                 je       0x14203e048
000000014203e040  f30f107330           movss    xmm6, dword ptr [rbx + 0x30]
000000014203e045  40b601               mov      sil, 1
000000014203e048  498b86a8060000       mov      rax, qword ptr [r14 + 0x6a8]
000000014203e04f  48b93c5c868c8656be4b movabs   rcx, 0x4bbe56868c865c3c
000000014203e059  482bc1               sub      rax, rcx
000000014203e05c  48b98e000c5cd2fc064d movabs   rcx, 0x4d06fcd25c0c008e
000000014203e066  4833c1               xor      rax, rcx
000000014203e069  48b96a3e573863a13a6c movabs   rcx, 0x6c3aa16338573e6a
000000014203e073  4803c8               add      rcx, rax
000000014203e076  7450                 je       0x14203e0c8
000000014203e078  44386718             cmp      byte ptr [rdi + 0x18], r12b
000000014203e07c  744a                 je       0x14203e0c8
000000014203e07e  4438671c             cmp      byte ptr [rdi + 0x1c], r12b
000000014203e082  7444                 je       0x14203e0c8
000000014203e084  410f104f10           movups   xmm1, xmmword ptr [r15 + 0x10]
000000014203e089  488d5587             lea      rdx, [rbp - 0x79]
000000014203e08d  410f1007             movups   xmm0, xmmword ptr [r15]
000000014203e091  0f114d97             movups   xmmword ptr [rbp - 0x69], xmm1
000000014203e095  410f104f30           movups   xmm1, xmmword ptr [r15 + 0x30]
000000014203e09a  0f114587             movups   xmmword ptr [rbp - 0x79], xmm0
000000014203e09e  410f104720           movups   xmm0, xmmword ptr [r15 + 0x20]
000000014203e0a3  0f114db7             movups   xmmword ptr [rbp - 0x49], xmm1
000000014203e0a7  f30f1175bb           movss    dword ptr [rbp - 0x45], xmm6
000000014203e0ac  0f1145a7             movups   xmmword ptr [rbp - 0x59], xmm0
000000014203e0b0  488b09               mov      rcx, qword ptr [rcx]
000000014203e0b3  e8c8fa0e00           call     0x14212db80
000000014203e0b8  443865bf             cmp      byte ptr [rbp - 0x41], r12b
000000014203e0bc  b801000000           mov      eax, 1
000000014203e0c1  400fb6f6             movzx    esi, sil
000000014203e0c5  0f45f0               cmovne   esi, eax
000000014203e0c8  0f28b424c0000000     movaps   xmm6, xmmword ptr [rsp + 0xc0]
000000014203e0d0  400fb6c6             movzx    eax, sil
000000014203e0d4  eb02                 jmp      0x14203e0d8
000000014203e0d6  32c0                 xor      al, al
000000014203e0d8  488bb42428010000     mov      rsi, qword ptr [rsp + 0x128]
000000014203e0e0  488b4d07             mov      rcx, qword ptr [rbp + 7]
000000014203e0e4  4833cc               xor      rcx, rsp
000000014203e0e7  e8545c6800           call     0x1426c3d40
000000014203e0ec  4881c4d0000000       add      rsp, 0xd0
000000014203e0f3  415f                 pop      r15
000000014203e0f5  415e                 pop      r14
000000014203e0f7  415d                 pop      r13
000000014203e0f9  415c                 pop      r12
000000014203e0fb  5f                   pop      rdi
000000014203e0fc  5b                   pop      rbx
000000014203e0fd  5d                   pop      rbp
000000014203e0fe  c3                   ret      
