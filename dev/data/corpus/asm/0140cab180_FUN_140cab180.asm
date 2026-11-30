; 0x140cab180..0x140cab29c linear .pdata disassembly
0000000140cab180  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab185  57                   push     rdi
0000000140cab186  4883ec50             sub      rsp, 0x50
0000000140cab18a  f30f108c2480000000   movss    xmm1, dword ptr [rsp + 0x80]
0000000140cab193  488bda               mov      rbx, rdx
0000000140cab196  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cab19b  488bf9               mov      rdi, rcx
0000000140cab19e  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000140cab1a3  0f57ff               xorps    xmm7, xmm7
0000000140cab1a6  0f2ed7               ucomiss  xmm2, xmm7
0000000140cab1a9  440f29442420         movaps   xmmword ptr [rsp + 0x20], xmm8
0000000140cab1af  440f28c3             movaps   xmm8, xmm3
0000000140cab1b3  750a                 jne      0x140cab1bf
0000000140cab1b5  0f2ecf               ucomiss  xmm1, xmm7
0000000140cab1b8  7505                 jne      0x140cab1bf
0000000140cab1ba  0f57f6               xorps    xmm6, xmm6
0000000140cab1bd  eb0b                 jmp      0x140cab1ca
0000000140cab1bf  0f28c2               movaps   xmm0, xmm2
0000000140cab1c2  e81d30a201           call     0x1426ce1e4
0000000140cab1c7  0f28f0               movaps   xmm6, xmm0
0000000140cab1ca  440f2f052e514602     comiss   xmm8, dword ptr [rip + 0x246512e]
0000000140cab1d2  760a                 jbe      0x140cab1de
0000000140cab1d4  f30f100534da2d02     movss    xmm0, dword ptr [rip + 0x22dda34]
0000000140cab1dc  eb34                 jmp      0x140cab212
0000000140cab1de  440f2f0522514602     comiss   xmm8, dword ptr [rip + 0x2465122]
0000000140cab1e6  730a                 jae      0x140cab1f2
0000000140cab1e8  f30f1005e4dd3a02     movss    xmm0, dword ptr [rip + 0x23adde4]
0000000140cab1f0  eb20                 jmp      0x140cab212
0000000140cab1f2  0f57db               xorps    xmm3, xmm3
0000000140cab1f5  f3410f10d8           movss    xmm3, xmm8
0000000140cab1fa  f30f5d1de2f82c02     minss    xmm3, dword ptr [rip + 0x22cf8e2]
0000000140cab202  f30f5f1d2e9f2d02     maxss    xmm3, dword ptr [rip + 0x22d9f2e]
0000000140cab20a  0f28c3               movaps   xmm0, xmm3
0000000140cab20d  e8b62da201           call     0x1426cdfc8
0000000140cab212  f30f59351a9f2d02     mulss    xmm6, dword ptr [rip + 0x22d9f1a]
0000000140cab21a  f30f100dd65d2d02     movss    xmm1, dword ptr [rip + 0x22d5dd6]
0000000140cab222  0f2ff7               comiss   xmm6, xmm7
0000000140cab225  7306                 jae      0x140cab22d
0000000140cab227  f30f5cf1             subss    xmm6, xmm1
0000000140cab22b  eb04                 jmp      0x140cab231
0000000140cab22d  f30f58f1             addss    xmm6, xmm1
0000000140cab231  f30f2cc6             cvttss2si eax, xmm6
0000000140cab235  33d2                 xor      edx, edx
0000000140cab237  b9ffff0000           mov      ecx, 0xffff
0000000140cab23c  0500800000           add      eax, 0x8000
0000000140cab241  7905                 jns      0x140cab248
0000000140cab243  0fb7c2               movzx    eax, dx
0000000140cab246  eb06                 jmp      0x140cab24e
0000000140cab248  3bc1                 cmp      eax, ecx
0000000140cab24a  660f4fc1             cmovg    ax, cx
0000000140cab24e  f30f5905ae504602     mulss    xmm0, dword ptr [rip + 0x24650ae]
0000000140cab256  668907               mov      word ptr [rdi], ax
0000000140cab259  0f2fc7               comiss   xmm0, xmm7
0000000140cab25c  7306                 jae      0x140cab264
0000000140cab25e  f30f5cc1             subss    xmm0, xmm1
0000000140cab262  eb04                 jmp      0x140cab268
0000000140cab264  f30f58c1             addss    xmm0, xmm1
0000000140cab268  f30f2cc0             cvttss2si eax, xmm0
0000000140cab26c  0500800000           add      eax, 0x8000
0000000140cab271  7905                 jns      0x140cab278
0000000140cab273  668913               mov      word ptr [rbx], dx
0000000140cab276  eb09                 jmp      0x140cab281
0000000140cab278  3bc1                 cmp      eax, ecx
0000000140cab27a  660f4fc1             cmovg    ax, cx
0000000140cab27e  668903               mov      word ptr [rbx], ax
0000000140cab281  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cab286  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cab28b  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000140cab290  440f28442420         movaps   xmm8, xmmword ptr [rsp + 0x20]
0000000140cab296  4883c450             add      rsp, 0x50
0000000140cab29a  5f                   pop      rdi
0000000140cab29b  c3                   ret      
