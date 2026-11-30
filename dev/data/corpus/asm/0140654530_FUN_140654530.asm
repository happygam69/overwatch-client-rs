; 0x140654530..0x14065471f linear .pdata disassembly
0000000140654530  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140654535  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014065453a  48897c2420           mov      qword ptr [rsp + 0x20], rdi
000000014065453f  4156                 push     r14
0000000140654541  4883ec40             sub      rsp, 0x40
0000000140654545  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
000000014065454a  488bf9               mov      rdi, rcx
000000014065454d  488b0dbcae5203       mov      rcx, qword ptr [rip + 0x352aebc]
0000000140654554  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
0000000140654559  0f28f9               movaps   xmm7, xmm1
000000014065455c  4889742450           mov      qword ptr [rsp + 0x50], rsi
0000000140654561  e8fae3ffff           call     0x140652960
0000000140654566  488bf0               mov      rsi, rax
0000000140654569  48bd1e6d2e7b32952b62 movabs   rbp, 0x622b95327b2e6d1e
0000000140654573  49be8144e4d078acc0d6 movabs   r14, 0xd6c0ac78d0e44481
000000014065457d  4885c0               test     rax, rax
0000000140654580  7452                 je       0x1406545d4
0000000140654582  80b87038000000       cmp      byte ptr [rax + 0x3870], 0
0000000140654589  7549                 jne      0x1406545d4
000000014065458b  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014065458f  4803dd               add      rbx, rbp
0000000140654592  4933de               xor      rbx, r14
0000000140654595  743d                 je       0x1406545d4
0000000140654597  488b03               mov      rax, qword ptr [rbx]
000000014065459a  488bcb               mov      rcx, rbx
000000014065459d  ff90f8000000         call     qword ptr [rax + 0xf8]
00000001406545a3  84c0                 test     al, al
00000001406545a5  742d                 je       0x1406545d4
00000001406545a7  488bcb               mov      rcx, rbx
00000001406545aa  e84166efff           call     0x14054abf0
00000001406545af  488bce               mov      rcx, rsi
00000001406545b2  488bd8               mov      rbx, rax
00000001406545b5  e8c65f5e00           call     0x140c3a580
00000001406545ba  488bce               mov      rcx, rsi
00000001406545bd  0f28f0               movaps   xmm6, xmm0
00000001406545c0  e81b5f5e00           call     0x140c3a4e0
00000001406545c5  488d4b50             lea      rcx, [rbx + 0x50]
00000001406545c9  0f28d0               movaps   xmm2, xmm0
00000001406545cc  0f28ce               movaps   xmm1, xmm6
00000001406545cf  e87c135900           call     0x140be5950
00000001406545d4  8b4764               mov      eax, dword ptr [rdi + 0x64]
00000001406545d7  3b050b3bb303         cmp      eax, dword ptr [rip + 0x3b33b0b]
00000001406545dd  488b742450           mov      rsi, qword ptr [rsp + 0x50]
00000001406545e2  7423                 je       0x140654607
00000001406545e4  25ffffff1f           and      eax, 0x1fffffff
00000001406545e9  3dffffff1f           cmp      eax, 0x1fffffff
00000001406545ee  7417                 je       0x140654607
00000001406545f0  f20f107770           movsd    xmm6, qword ptr [rdi + 0x70]
00000001406545f5  0f57c0               xorps    xmm0, xmm0
00000001406545f8  660f5af6             cvtpd2ps xmm6, xmm6
00000001406545fc  0f2ef0               ucomiss  xmm6, xmm0
00000001406545ff  0f85cd000000         jne      0x1406546d2
0000000140654605  eb03                 jmp      0x14065460a
0000000140654607  0f57f6               xorps    xmm6, xmm6
000000014065460a  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014065460e  488b0d93505203       mov      rcx, qword ptr [rip + 0x3525093]
0000000140654615  4803dd               add      rbx, rbp
0000000140654618  4933de               xor      rbx, r14
000000014065461b  e8f081efff           call     0x14054c810
0000000140654620  483bc3               cmp      rax, rbx
0000000140654623  0f85a9000000         jne      0x1406546d2
0000000140654629  488bcb               mov      rcx, rbx
000000014065462c  e82f8bf1ff           call     0x14056d160
0000000140654631  488bc8               mov      rcx, rax
0000000140654634  488bd8               mov      rbx, rax
0000000140654637  e8d4926000           call     0x140c5d910
000000014065463c  4885db               test     rbx, rbx
000000014065463f  7436                 je       0x140654677
0000000140654641  4885c0               test     rax, rax
0000000140654644  7431                 je       0x140654677
0000000140654646  488b4808             mov      rcx, qword ptr [rax + 8]
000000014065464a  b224                 mov      dl, 0x24
000000014065464c  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140654656  4803c8               add      rcx, rax
0000000140654659  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140654663  48c1c922             ror      rcx, 0x22
0000000140654667  4833c8               xor      rcx, rax
000000014065466a  48c1c92b             ror      rcx, 0x2b
000000014065466e  e80d916001           call     0x141c5d780
0000000140654673  84c0                 test     al, al
0000000140654675  755b                 jne      0x1406546d2
0000000140654677  488b0d8ad72103       mov      rcx, qword ptr [rip + 0x321d78a]
000000014065467e  0f57c0               xorps    xmm0, xmm0
0000000140654681  4885c9               test     rcx, rcx
0000000140654684  7807                 js       0x14065468d
0000000140654686  f3480f2ac1           cvtsi2ss xmm0, rcx
000000014065468b  eb15                 jmp      0x1406546a2
000000014065468d  488bc1               mov      rax, rcx
0000000140654690  83e101               and      ecx, 1
0000000140654693  48d1e8               shr      rax, 1
0000000140654696  480bc1               or       rax, rcx
0000000140654699  f3480f2ac0           cvtsi2ss xmm0, rax
000000014065469e  f30f58c0             addss    xmm0, xmm0
00000001406546a2  f30f100d3efb9202     movss    xmm1, dword ptr [rip + 0x292fb3e]
00000001406546aa  8b05383ab303         mov      eax, dword ptr [rip + 0x3b33a38]
00000001406546b0  f30f5ec8             divss    xmm1, xmm0
00000001406546b4  f30f100528649202     movss    xmm0, dword ptr [rip + 0x2926428]
00000001406546bc  f30f5ec1             divss    xmm0, xmm1
00000001406546c0  0f5ac0               cvtps2pd xmm0, xmm0
00000001406546c3  f20f5905350e3803     mulsd    xmm0, qword ptr [rip + 0x3380e35]
00000001406546cb  894764               mov      dword ptr [rdi + 0x64], eax
00000001406546ce  660f5af0             cvtpd2ps xmm6, xmm0
00000001406546d2  0f5ac6               cvtps2pd xmm0, xmm6
00000001406546d5  488bcf               mov      rcx, rdi
00000001406546d8  f20f114768           movsd    qword ptr [rdi + 0x68], xmm0
00000001406546dd  e85e100000           call     0x140655740
00000001406546e2  488bcf               mov      rcx, rdi
00000001406546e5  e8860b0000           call     0x140655270
00000001406546ea  4533c0               xor      r8d, r8d
00000001406546ed  0f28cf               movaps   xmm1, xmm7
00000001406546f0  488bcf               mov      rcx, rdi
00000001406546f3  e8b8220000           call     0x1406569b0
00000001406546f8  488bcf               mov      rcx, rdi
00000001406546fb  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140654700  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140654705  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
000000014065470a  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
000000014065470f  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
0000000140654714  4883c440             add      rsp, 0x40
0000000140654718  415e                 pop      r14
000000014065471a  e911000000           jmp      0x140654730
