; 0x142ccf330..0x142ccf455 linear .pdata disassembly
0000000142ccf330  4053                 push     rbx
0000000142ccf332  4883ec10             sub      rsp, 0x10
0000000142ccf336  f30f106a08           movss    xmm5, dword ptr [rdx + 8]
0000000142ccf33b  4c8bd9               mov      r11, rcx
0000000142ccf33e  f30f116908           movss    dword ptr [rcx + 8], xmm5
0000000142ccf343  8b1a                 mov      ebx, dword ptr [rdx]
0000000142ccf345  8919                 mov      dword ptr [rcx], ebx
0000000142ccf347  448b4a04             mov      r9d, dword ptr [rdx + 4]
0000000142ccf34b  44894904             mov      dword ptr [rcx + 4], r9d
0000000142ccf34f  488b4230             mov      rax, qword ptr [rdx + 0x30]
0000000142ccf353  48894138             mov      qword ptr [rcx + 0x38], rax
0000000142ccf357  6644894130           mov      word ptr [rcx + 0x30], r8w
0000000142ccf35c  418d41ff             lea      eax, [r9 - 1]
0000000142ccf360  49c7434000000000     mov      qword ptr [r11 + 0x40], 0
0000000142ccf368  8d0c5dfeffffff       lea      ecx, [rbx*2 - 2]
0000000142ccf36f  0fafc8               imul     ecx, eax
0000000142ccf372  41894b0c             mov      dword ptr [r11 + 0xc], ecx
0000000142ccf376  0f104210             movups   xmm0, xmmword ptr [rdx + 0x10]
0000000142ccf37a  410f114310           movups   xmmword ptr [r11 + 0x10], xmm0
0000000142ccf37f  0f104a20             movups   xmm1, xmmword ptr [rdx + 0x20]
0000000142ccf383  0f28c1               movaps   xmm0, xmm1
0000000142ccf386  410f114b20           movups   xmmword ptr [r11 + 0x20], xmm1
0000000142ccf38b  410fc2431002         cmpleps  xmm0, xmmword ptr [r11 + 0x10]
0000000142ccf391  0f50c0               movmskps eax, xmm0
0000000142ccf394  a807                 test     al, 7
0000000142ccf396  0f84b3000000         je       0x142ccf44f
0000000142ccf39c  660f6f1d4c0f4400     movdqa   xmm3, xmmword ptr [rip + 0x440f4c]
0000000142ccf3a4  4533c0               xor      r8d, r8d
0000000142ccf3a7  660f6f2511de6400     movdqa   xmm4, xmmword ptr [rip + 0x64de11]
0000000142ccf3af  85db                 test     ebx, ebx
0000000142ccf3b1  0f8e80000000         jle      0x142ccf437
0000000142ccf3b7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ccf3c0  66410f6ec0           movd     xmm0, r8d
0000000142ccf3c5  33d2                 xor      edx, edx
0000000142ccf3c7  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142ccf3ca  f30f59c5             mulss    xmm0, xmm5
0000000142ccf3ce  4585c9               test     r9d, r9d
0000000142ccf3d1  7e5c                 jle      0x142ccf42f
0000000142ccf3d3  4d8b5338             mov      r10, qword ptr [r11 + 0x38]
0000000142ccf3d7  418bc9               mov      ecx, r9d
0000000142ccf3da  410fafc8             imul     ecx, r8d
0000000142ccf3de  f30f110424           movss    dword ptr [rsp], xmm0
0000000142ccf3e3  8954240c             mov      dword ptr [rsp + 0xc], edx
0000000142ccf3e7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ccf3f0  0f281424             movaps   xmm2, xmmword ptr [rsp]
0000000142ccf3f4  0f57c0               xorps    xmm0, xmm0
0000000142ccf3f7  0fc6d2e1             shufps   xmm2, xmm2, 0xe1
0000000142ccf3fb  f30f2ac2             cvtsi2ss xmm0, edx
0000000142ccf3ff  4863c1               movsxd   rax, ecx
0000000142ccf402  ffc2                 inc      edx
0000000142ccf404  ffc1                 inc      ecx
0000000142ccf406  f3410f100cc2         movss    xmm1, dword ptr [r10 + rax*8]
0000000142ccf40c  f30f59c5             mulss    xmm0, xmm5
0000000142ccf410  f30f10d0             movss    xmm2, xmm0
0000000142ccf414  0fc6d2c6             shufps   xmm2, xmm2, 0xc6
0000000142ccf418  f30f10d1             movss    xmm2, xmm1
0000000142ccf41c  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142ccf420  0f291424             movaps   xmmword ptr [rsp], xmm2
0000000142ccf424  0f5dda               minps    xmm3, xmm2
0000000142ccf427  0f5fe2               maxps    xmm4, xmm2
0000000142ccf42a  413bd1               cmp      edx, r9d
0000000142ccf42d  7cc1                 jl       0x142ccf3f0
0000000142ccf42f  41ffc0               inc      r8d
0000000142ccf432  443bc3               cmp      r8d, ebx
0000000142ccf435  7c89                 jl       0x142ccf3c0
0000000142ccf437  660f6f05a1d99100     movdqa   xmm0, xmmword ptr [rip + 0x91d9a1]
0000000142ccf43f  0f5cd8               subps    xmm3, xmm0
0000000142ccf442  0f58c4               addps    xmm0, xmm4
0000000142ccf445  410f115b10           movups   xmmword ptr [r11 + 0x10], xmm3
0000000142ccf44a  410f114320           movups   xmmword ptr [r11 + 0x20], xmm0
0000000142ccf44f  4883c410             add      rsp, 0x10
0000000142ccf453  5b                   pop      rbx
0000000142ccf454  c3                   ret      
