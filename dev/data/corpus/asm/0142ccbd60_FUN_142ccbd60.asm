; 0x142ccbd60..0x142ccc111 linear .pdata disassembly
0000000142ccbd60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142ccbd65  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142ccbd6a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142ccbd6f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ccbd74  4154                 push     r12
0000000142ccbd76  4156                 push     r14
0000000142ccbd78  4157                 push     r15
0000000142ccbd7a  4883ec30             sub      rsp, 0x30
0000000142ccbd7e  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142ccbd81  488bf1               mov      rsi, rcx
0000000142ccbd84  4c8d2575ec2a00       lea      r12, [rip + 0x2aec75]
0000000142ccbd8b  498bf8               mov      rdi, r8
0000000142ccbd8e  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccbd93  0f1101               movups   xmmword ptr [rcx], xmm0
0000000142ccbd96  4c8bf2               mov      r14, rdx
0000000142ccbd99  4533c9               xor      r9d, r9d
0000000142ccbd9c  0f104a10             movups   xmm1, xmmword ptr [rdx + 0x10]
0000000142ccbda0  4d8bc4               mov      r8, r12
0000000142ccbda3  0f114910             movups   xmmword ptr [rcx + 0x10], xmm1
0000000142ccbda7  0f104220             movups   xmm0, xmmword ptr [rdx + 0x20]
0000000142ccbdab  0f114120             movups   xmmword ptr [rcx + 0x20], xmm0
0000000142ccbdaf  48635a18             movsxd   rbx, dword ptr [rdx + 0x18]
0000000142ccbdb3  48636a1c             movsxd   rbp, dword ptr [rdx + 0x1c]
0000000142ccbdb7  8bcb                 mov      ecx, ebx
0000000142ccbdb9  4c637a20             movsxd   r15, dword ptr [rdx + 0x20]
0000000142ccbdbd  ba10000000           mov      edx, 0x10
0000000142ccbdc2  c1e105               shl      ecx, 5
0000000142ccbdc5  e81621feff           call     0x142cadee0
0000000142ccbdca  8bcd                 mov      ecx, ebp
0000000142ccbdcc  488906               mov      qword ptr [rsi], rax
0000000142ccbdcf  c1e104               shl      ecx, 4
0000000142ccbdd2  4533c9               xor      r9d, r9d
0000000142ccbdd5  4d8bc4               mov      r8, r12
0000000142ccbdd8  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccbddd  ba10000000           mov      edx, 0x10
0000000142ccbde2  e8f920feff           call     0x142cadee0
0000000142ccbde7  418bcf               mov      ecx, r15d
0000000142ccbdea  48894608             mov      qword ptr [rsi + 8], rax
0000000142ccbdee  c1e105               shl      ecx, 5
0000000142ccbdf1  4533c9               xor      r9d, r9d
0000000142ccbdf4  4d8bc4               mov      r8, r12
0000000142ccbdf7  4c89642420           mov      qword ptr [rsp + 0x20], r12
0000000142ccbdfc  ba10000000           mov      edx, 0x10
0000000142ccbe01  e8da20feff           call     0x142cadee0
0000000142ccbe06  488b0e               mov      rcx, qword ptr [rsi]
0000000142ccbe09  4c8bc3               mov      r8, rbx
0000000142ccbe0c  48894610             mov      qword ptr [rsi + 0x10], rax
0000000142ccbe10  498b16               mov      rdx, qword ptr [r14]
0000000142ccbe13  49c1e005             shl      r8, 5
0000000142ccbe17  e894242300           call     0x142efe2b0
0000000142ccbe1c  0f100f               movups   xmm1, xmmword ptr [rdi]
0000000142ccbe1f  33d2                 xor      edx, edx
0000000142ccbe21  0f28d1               movaps   xmm2, xmm1
0000000142ccbe24  0f28d9               movaps   xmm3, xmm1
0000000142ccbe27  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142ccbe2b  448bca               mov      r9d, edx
0000000142ccbe2e  0fc6d9aa             shufps   xmm3, xmm1, 0xaa
0000000142ccbe32  4883fb04             cmp      rbx, 4
0000000142ccbe36  0f8ceb010000         jl       0x142ccc027
0000000142ccbe3c  4c8d43fc             lea      r8, [rbx - 4]
0000000142ccbe40  8bca                 mov      ecx, edx
0000000142ccbe42  49c1e802             shr      r8, 2
0000000142ccbe46  41ba60000000         mov      r10d, 0x60
0000000142ccbe4c  49ffc0               inc      r8
0000000142ccbe4f  4e8d0c8500000000     lea      r9, [r8*4]
0000000142ccbe57  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ccbe60  488b06               mov      rax, qword ptr [rsi]
0000000142ccbe63  0f28c1               movaps   xmm0, xmm1
0000000142ccbe66  f30f590401           mulss    xmm0, dword ptr [rcx + rax]
0000000142ccbe6b  f30f110401           movss    dword ptr [rcx + rax], xmm0
0000000142ccbe70  0f28c2               movaps   xmm0, xmm2
0000000142ccbe73  488b06               mov      rax, qword ptr [rsi]
0000000142ccbe76  f30f59440104         mulss    xmm0, dword ptr [rcx + rax + 4]
0000000142ccbe7c  f30f11440104         movss    dword ptr [rcx + rax + 4], xmm0
0000000142ccbe82  0f28c3               movaps   xmm0, xmm3
0000000142ccbe85  488b06               mov      rax, qword ptr [rsi]
0000000142ccbe88  f30f59440108         mulss    xmm0, dword ptr [rcx + rax + 8]
0000000142ccbe8e  f30f11440108         movss    dword ptr [rcx + rax + 8], xmm0
0000000142ccbe94  0f28c1               movaps   xmm0, xmm1
0000000142ccbe97  488b06               mov      rax, qword ptr [rsi]
0000000142ccbe9a  f30f5944010c         mulss    xmm0, dword ptr [rcx + rax + 0xc]
0000000142ccbea0  f30f1144010c         movss    dword ptr [rcx + rax + 0xc], xmm0
0000000142ccbea6  0f28c2               movaps   xmm0, xmm2
0000000142ccbea9  488b06               mov      rax, qword ptr [rsi]
0000000142ccbeac  f30f59440110         mulss    xmm0, dword ptr [rcx + rax + 0x10]
0000000142ccbeb2  f30f11440110         movss    dword ptr [rcx + rax + 0x10], xmm0
0000000142ccbeb8  0f28c3               movaps   xmm0, xmm3
0000000142ccbebb  488b06               mov      rax, qword ptr [rsi]
0000000142ccbebe  f30f59440114         mulss    xmm0, dword ptr [rcx + rax + 0x14]
0000000142ccbec4  f30f11440114         movss    dword ptr [rcx + rax + 0x14], xmm0
0000000142ccbeca  0f28c1               movaps   xmm0, xmm1
0000000142ccbecd  488b06               mov      rax, qword ptr [rsi]
0000000142ccbed0  f30f59440120         mulss    xmm0, dword ptr [rcx + rax + 0x20]
0000000142ccbed6  f30f11440120         movss    dword ptr [rcx + rax + 0x20], xmm0
0000000142ccbedc  0f28c2               movaps   xmm0, xmm2
0000000142ccbedf  488b06               mov      rax, qword ptr [rsi]
0000000142ccbee2  f30f59440124         mulss    xmm0, dword ptr [rcx + rax + 0x24]
0000000142ccbee8  f30f11440124         movss    dword ptr [rcx + rax + 0x24], xmm0
0000000142ccbeee  0f28c3               movaps   xmm0, xmm3
0000000142ccbef1  488b06               mov      rax, qword ptr [rsi]
0000000142ccbef4  f30f59440128         mulss    xmm0, dword ptr [rcx + rax + 0x28]
0000000142ccbefa  f30f11440128         movss    dword ptr [rcx + rax + 0x28], xmm0
0000000142ccbf00  0f28c1               movaps   xmm0, xmm1
0000000142ccbf03  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf06  f30f5944012c         mulss    xmm0, dword ptr [rcx + rax + 0x2c]
0000000142ccbf0c  f30f1144012c         movss    dword ptr [rcx + rax + 0x2c], xmm0
0000000142ccbf12  0f28c2               movaps   xmm0, xmm2
0000000142ccbf15  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf18  f30f59440130         mulss    xmm0, dword ptr [rcx + rax + 0x30]
0000000142ccbf1e  f30f11440130         movss    dword ptr [rcx + rax + 0x30], xmm0
0000000142ccbf24  0f28c3               movaps   xmm0, xmm3
0000000142ccbf27  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf2a  f30f59440134         mulss    xmm0, dword ptr [rcx + rax + 0x34]
0000000142ccbf30  f30f11440134         movss    dword ptr [rcx + rax + 0x34], xmm0
0000000142ccbf36  0f28c1               movaps   xmm0, xmm1
0000000142ccbf39  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf3c  f3420f594410e0       mulss    xmm0, dword ptr [rax + r10 - 0x20]
0000000142ccbf43  f30f11440840         movss    dword ptr [rax + rcx + 0x40], xmm0
0000000142ccbf49  0f28c2               movaps   xmm0, xmm2
0000000142ccbf4c  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf4f  f30f59440144         mulss    xmm0, dword ptr [rcx + rax + 0x44]
0000000142ccbf55  f30f11440144         movss    dword ptr [rcx + rax + 0x44], xmm0
0000000142ccbf5b  0f28c3               movaps   xmm0, xmm3
0000000142ccbf5e  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf61  f30f59440148         mulss    xmm0, dword ptr [rcx + rax + 0x48]
0000000142ccbf67  f30f11440148         movss    dword ptr [rcx + rax + 0x48], xmm0
0000000142ccbf6d  0f28c1               movaps   xmm0, xmm1
0000000142ccbf70  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf73  f30f5944014c         mulss    xmm0, dword ptr [rcx + rax + 0x4c]
0000000142ccbf79  f30f1144014c         movss    dword ptr [rcx + rax + 0x4c], xmm0
0000000142ccbf7f  0f28c2               movaps   xmm0, xmm2
0000000142ccbf82  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf85  f30f59440150         mulss    xmm0, dword ptr [rcx + rax + 0x50]
0000000142ccbf8b  f30f11440150         movss    dword ptr [rcx + rax + 0x50], xmm0
0000000142ccbf91  0f28c3               movaps   xmm0, xmm3
0000000142ccbf94  488b06               mov      rax, qword ptr [rsi]
0000000142ccbf97  f30f59440154         mulss    xmm0, dword ptr [rcx + rax + 0x54]
0000000142ccbf9d  f30f11440154         movss    dword ptr [rcx + rax + 0x54], xmm0
0000000142ccbfa3  0f28c1               movaps   xmm0, xmm1
0000000142ccbfa6  488b06               mov      rax, qword ptr [rsi]
0000000142ccbfa9  f30f59440160         mulss    xmm0, dword ptr [rcx + rax + 0x60]
0000000142ccbfaf  f30f11440160         movss    dword ptr [rcx + rax + 0x60], xmm0
0000000142ccbfb5  0f28c2               movaps   xmm0, xmm2
0000000142ccbfb8  488b06               mov      rax, qword ptr [rsi]
0000000142ccbfbb  f30f59440164         mulss    xmm0, dword ptr [rcx + rax + 0x64]
0000000142ccbfc1  f30f11440164         movss    dword ptr [rcx + rax + 0x64], xmm0
0000000142ccbfc7  488b06               mov      rax, qword ptr [rsi]
0000000142ccbfca  488d8980000000       lea      rcx, [rcx + 0x80]
0000000142ccbfd1  0f28c3               movaps   xmm0, xmm3
0000000142ccbfd4  f30f594401e8         mulss    xmm0, dword ptr [rcx + rax - 0x18]
0000000142ccbfda  4d8d9280000000       lea      r10, [r10 + 0x80]
0000000142ccbfe1  f30f114401e8         movss    dword ptr [rcx + rax - 0x18], xmm0
0000000142ccbfe7  0f28c1               movaps   xmm0, xmm1
0000000142ccbfea  488b06               mov      rax, qword ptr [rsi]
0000000142ccbfed  f30f594401ec         mulss    xmm0, dword ptr [rcx + rax - 0x14]
0000000142ccbff3  f30f114401ec         movss    dword ptr [rcx + rax - 0x14], xmm0
0000000142ccbff9  0f28c2               movaps   xmm0, xmm2
0000000142ccbffc  488b06               mov      rax, qword ptr [rsi]
0000000142ccbfff  f30f594401f0         mulss    xmm0, dword ptr [rcx + rax - 0x10]
0000000142ccc005  f30f114401f0         movss    dword ptr [rcx + rax - 0x10], xmm0
0000000142ccc00b  0f28c3               movaps   xmm0, xmm3
0000000142ccc00e  488b06               mov      rax, qword ptr [rsi]
0000000142ccc011  f30f594401f4         mulss    xmm0, dword ptr [rcx + rax - 0xc]
0000000142ccc017  f30f114401f4         movss    dword ptr [rcx + rax - 0xc], xmm0
0000000142ccc01d  4983e801             sub      r8, 1
0000000142ccc021  0f8539feffff         jne      0x142ccbe60
0000000142ccc027  4c3bcb               cmp      r9, rbx
0000000142ccc02a  0f8d80000000         jge      0x142ccc0b0
0000000142ccc030  498bc9               mov      rcx, r9
0000000142ccc033  48c1e105             shl      rcx, 5
0000000142ccc037  492bd9               sub      rbx, r9
0000000142ccc03a  488b06               mov      rax, qword ptr [rsi]
0000000142ccc03d  0f28c1               movaps   xmm0, xmm1
0000000142ccc040  488d4920             lea      rcx, [rcx + 0x20]
0000000142ccc044  f30f594401e0         mulss    xmm0, dword ptr [rcx + rax - 0x20]
0000000142ccc04a  f30f114401e0         movss    dword ptr [rcx + rax - 0x20], xmm0
0000000142ccc050  0f28c2               movaps   xmm0, xmm2
0000000142ccc053  488b06               mov      rax, qword ptr [rsi]
0000000142ccc056  f30f594401e4         mulss    xmm0, dword ptr [rcx + rax - 0x1c]
0000000142ccc05c  f30f114401e4         movss    dword ptr [rcx + rax - 0x1c], xmm0
0000000142ccc062  0f28c3               movaps   xmm0, xmm3
0000000142ccc065  488b06               mov      rax, qword ptr [rsi]
0000000142ccc068  f30f594401e8         mulss    xmm0, dword ptr [rcx + rax - 0x18]
0000000142ccc06e  f30f114401e8         movss    dword ptr [rcx + rax - 0x18], xmm0
0000000142ccc074  0f28c1               movaps   xmm0, xmm1
0000000142ccc077  488b06               mov      rax, qword ptr [rsi]
0000000142ccc07a  f30f594401ec         mulss    xmm0, dword ptr [rcx + rax - 0x14]
0000000142ccc080  f30f114401ec         movss    dword ptr [rcx + rax - 0x14], xmm0
0000000142ccc086  0f28c2               movaps   xmm0, xmm2
0000000142ccc089  488b06               mov      rax, qword ptr [rsi]
0000000142ccc08c  f30f594401f0         mulss    xmm0, dword ptr [rcx + rax - 0x10]
0000000142ccc092  f30f114401f0         movss    dword ptr [rcx + rax - 0x10], xmm0
0000000142ccc098  0f28c3               movaps   xmm0, xmm3
0000000142ccc09b  488b06               mov      rax, qword ptr [rsi]
0000000142ccc09e  f30f594401f4         mulss    xmm0, dword ptr [rcx + rax - 0xc]
0000000142ccc0a4  f30f114401f4         movss    dword ptr [rcx + rax - 0xc], xmm0
0000000142ccc0aa  4883eb01             sub      rbx, 1
0000000142ccc0ae  758a                 jne      0x142ccc03a
0000000142ccc0b0  488bcd               mov      rcx, rbp
0000000142ccc0b3  85ed                 test     ebp, ebp
0000000142ccc0b5  7e28                 jle      0x142ccc0df
0000000142ccc0b7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ccc0c0  498b4608             mov      rax, qword ptr [r14 + 8]
0000000142ccc0c4  0f28c1               movaps   xmm0, xmm1
0000000142ccc0c7  488d5210             lea      rdx, [rdx + 0x10]
0000000142ccc0cb  0f594402f0           mulps    xmm0, xmmword ptr [rdx + rax - 0x10]
0000000142ccc0d0  488b4608             mov      rax, qword ptr [rsi + 8]
0000000142ccc0d4  0f114402f0           movups   xmmword ptr [rdx + rax - 0x10], xmm0
0000000142ccc0d9  4883e901             sub      rcx, 1
0000000142ccc0dd  75e1                 jne      0x142ccc0c0
0000000142ccc0df  498b5610             mov      rdx, qword ptr [r14 + 0x10]
0000000142ccc0e3  4d8bc7               mov      r8, r15
0000000142ccc0e6  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
0000000142ccc0ea  49c1e005             shl      r8, 5
0000000142ccc0ee  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142ccc0f3  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142ccc0f8  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142ccc0fd  488b7c2468           mov      rdi, qword ptr [rsp + 0x68]
0000000142ccc102  4883c430             add      rsp, 0x30
0000000142ccc106  415f                 pop      r15
0000000142ccc108  415e                 pop      r14
0000000142ccc10a  415c                 pop      r12
0000000142ccc10c  e99f212300           jmp      0x142efe2b0
