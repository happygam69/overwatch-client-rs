; 0x140651880..0x140651a4b linear .pdata disassembly
0000000140651880  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140651885  48896c2410           mov      qword ptr [rsp + 0x10], rbp
000000014065188a  4889742418           mov      qword ptr [rsp + 0x18], rsi
000000014065188f  57                   push     rdi
0000000140651890  4881ec80000000       sub      rsp, 0x80
0000000140651897  83796000             cmp      dword ptr [rcx + 0x60], 0
000000014065189b  418bf9               mov      edi, r9d
000000014065189e  418bf0               mov      esi, r8d
00000001406518a1  0fb6ea               movzx    ebp, dl
00000001406518a4  488bd9               mov      rbx, rcx
00000001406518a7  0f848a010000         je       0x140651a37
00000001406518ad  0f29742470           movaps   xmmword ptr [rsp + 0x70], xmm6
00000001406518b2  0f57c0               xorps    xmm0, xmm0
00000001406518b5  660f2f81f0020000     comisd   xmm0, xmmword ptr [rcx + 0x2f0]
00000001406518bd  0f297c2460           movaps   xmmword ptr [rsp + 0x60], xmm7
00000001406518c2  0f57f6               xorps    xmm6, xmm6
00000001406518c5  0f57ff               xorps    xmm7, xmm7
00000001406518c8  0f83ac000000         jae      0x14065197a
00000001406518ce  e8ddc85601           call     0x141bbe1b0
00000001406518d3  f20f104040           movsd    xmm0, qword ptr [rax + 0x40]
00000001406518d8  f20f5c83f0020000     subsd    xmm0, qword ptr [rbx + 0x2f0]
00000001406518e0  660f5af0             cvtpd2ps xmm6, xmm0
00000001406518e4  0f2ef7               ucomiss  xmm6, xmm7
00000001406518e7  0f848d000000         je       0x14065197a
00000001406518ed  4c8d0d0c919202       lea      r9, [rip + 0x292910c]
00000001406518f4  448bc7               mov      r8d, edi
00000001406518f7  8bd6                 mov      edx, esi
00000001406518f9  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406518fe  e8edb26500           call     0x140cacbf0
0000000140651903  488bd0               mov      rdx, rax
0000000140651906  83781410             cmp      dword ptr [rax + 0x14], 0x10
000000014065190a  7603                 jbe      0x14065190f
000000014065190c  488b10               mov      rdx, qword ptr [rax]
000000014065190f  837b6410             cmp      dword ptr [rbx + 0x64], 0x10
0000000140651913  488d4b50             lea      rcx, [rbx + 0x50]
0000000140651917  7603                 jbe      0x14065191c
0000000140651919  488b09               mov      rcx, qword ptr [rcx]
000000014065191c  f30f59353cf59202     mulss    xmm6, dword ptr [rip + 0x292f53c]
0000000140651924  448bcd               mov      r9d, ebp
0000000140651927  4183f101             xor      r9d, 1
000000014065192b  4533c0               xor      r8d, r8d
000000014065192e  f30f100562479302     movss    xmm0, dword ptr [rip + 0x2934762]
0000000140651936  0f2ff0               comiss   xmm6, xmm0
0000000140651939  7216                 jb       0x140651951
000000014065193b  f30f5cf0             subss    xmm6, xmm0
000000014065193f  0f2ff0               comiss   xmm6, xmm0
0000000140651942  730d                 jae      0x140651951
0000000140651944  48b80000000000000080 movabs   rax, 0x8000000000000000
000000014065194e  4c8bc0               mov      r8, rax
0000000140651951  4889542430           mov      qword ptr [rsp + 0x30], rdx
0000000140651956  ba02000000           mov      edx, 2
000000014065195b  44894c2428           mov      dword ptr [rsp + 0x28], r9d
0000000140651960  4533c9               xor      r9d, r9d
0000000140651963  f3480f2cc6           cvttss2si rax, xmm6
0000000140651968  4903c0               add      rax, r8
000000014065196b  4533c0               xor      r8d, r8d
000000014065196e  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140651973  e8786f6c01           call     0x141d188f0
0000000140651978  eb7e                 jmp      0x1406519f8
000000014065197a  4c8d0d7f909202       lea      r9, [rip + 0x292907f]
0000000140651981  448bc7               mov      r8d, edi
0000000140651984  8bd6                 mov      edx, esi
0000000140651986  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065198b  e860b26500           call     0x140cacbf0
0000000140651990  488bd0               mov      rdx, rax
0000000140651993  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140651997  7603                 jbe      0x14065199c
0000000140651999  488b10               mov      rdx, qword ptr [rax]
000000014065199c  837b6410             cmp      dword ptr [rbx + 0x64], 0x10
00000001406519a0  488d4b50             lea      rcx, [rbx + 0x50]
00000001406519a4  7603                 jbe      0x1406519a9
00000001406519a6  488b09               mov      rcx, qword ptr [rcx]
00000001406519a9  f30f5935aff49202     mulss    xmm6, dword ptr [rip + 0x292f4af]
00000001406519b1  4533c0               xor      r8d, r8d
00000001406519b4  f30f1005dc469302     movss    xmm0, dword ptr [rip + 0x29346dc]
00000001406519bc  0f2ff0               comiss   xmm6, xmm0
00000001406519bf  7216                 jb       0x1406519d7
00000001406519c1  f30f5cf0             subss    xmm6, xmm0
00000001406519c5  0f2ff0               comiss   xmm6, xmm0
00000001406519c8  730d                 jae      0x1406519d7
00000001406519ca  48b80000000000000080 movabs   rax, 0x8000000000000000
00000001406519d4  4c8bc0               mov      r8, rax
00000001406519d7  4889542428           mov      qword ptr [rsp + 0x28], rdx
00000001406519dc  4533c9               xor      r9d, r9d
00000001406519df  f3480f2cc6           cvttss2si rax, xmm6
00000001406519e4  ba02000000           mov      edx, 2
00000001406519e9  4903c0               add      rax, r8
00000001406519ec  4533c0               xor      r8d, r8d
00000001406519ef  89442420             mov      dword ptr [rsp + 0x20], eax
00000001406519f3  e8386d6c01           call     0x141d18730
00000001406519f8  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406519fd  e89e745601           call     0x141bb8ea0
0000000140651a02  0f28742470           movaps   xmm6, xmmword ptr [rsp + 0x70]
0000000140651a07  0f287c2460           movaps   xmm7, xmmword ptr [rsp + 0x60]
0000000140651a0c  c683ea02000000       mov      byte ptr [rbx + 0x2ea], 0
0000000140651a13  48c783f002000000000000 mov      qword ptr [rbx + 0x2f0], 0
0000000140651a1e  4c8d9c2480000000     lea      r11, [rsp + 0x80]
0000000140651a26  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140651a2a  498b6b18             mov      rbp, qword ptr [r11 + 0x18]
0000000140651a2e  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000140651a32  498be3               mov      rsp, r11
0000000140651a35  5f                   pop      rdi
0000000140651a36  c3                   ret      
0000000140651a37  c681ea02000000       mov      byte ptr [rcx + 0x2ea], 0
0000000140651a3e  48c781f002000000000000 mov      qword ptr [rcx + 0x2f0], 0
0000000140651a49  ebd3                 jmp      0x140651a1e
