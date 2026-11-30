; 0x1406500e0..0x140650217 linear .pdata disassembly
00000001406500e0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001406500e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001406500ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001406500ef  57                   push     rdi
00000001406500f0  4883ec70             sub      rsp, 0x70
00000001406500f4  83b99806000000       cmp      dword ptr [rcx + 0x698], 0
00000001406500fb  418bf9               mov      edi, r9d
00000001406500fe  418bf0               mov      esi, r8d
0000000140650101  0fb6ea               movzx    ebp, dl
0000000140650104  488bd9               mov      rbx, rcx
0000000140650107  0f84e5000000         je       0x1406501f2
000000014065010d  0f57c0               xorps    xmm0, xmm0
0000000140650110  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140650115  660f2f8178070000     comisd   xmm0, xmmword ptr [rcx + 0x778]
000000014065011d  0f57f6               xorps    xmm6, xmm6
0000000140650120  7316                 jae      0x140650138
0000000140650122  e889e05601           call     0x141bbe1b0
0000000140650127  f20f104040           movsd    xmm0, qword ptr [rax + 0x40]
000000014065012c  f20f5c8378070000     subsd    xmm0, qword ptr [rbx + 0x778]
0000000140650134  660f5af0             cvtpd2ps xmm6, xmm0
0000000140650138  4c8b8c24a0000000     mov      r9, qword ptr [rsp + 0xa0]
0000000140650140  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140650145  448bc7               mov      r8d, edi
0000000140650148  8bd6                 mov      edx, esi
000000014065014a  e8a1ca6500           call     0x140cacbf0
000000014065014f  488bd0               mov      rdx, rax
0000000140650152  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140650156  7603                 jbe      0x14065015b
0000000140650158  488b10               mov      rdx, qword ptr [rax]
000000014065015b  4c8d8360060000       lea      r8, [rbx + 0x660]
0000000140650162  4183781410           cmp      dword ptr [r8 + 0x14], 0x10
0000000140650167  7603                 jbe      0x14065016c
0000000140650169  4d8b00               mov      r8, qword ptr [r8]
000000014065016c  488d8b88060000       lea      rcx, [rbx + 0x688]
0000000140650173  83791410             cmp      dword ptr [rcx + 0x14], 0x10
0000000140650177  7603                 jbe      0x14065017c
0000000140650179  488b09               mov      rcx, qword ptr [rcx]
000000014065017c  f30f5935dc0c9302     mulss    xmm6, dword ptr [rip + 0x2930cdc]
0000000140650184  448bd5               mov      r10d, ebp
0000000140650187  4183f201             xor      r10d, 1
000000014065018b  4533c9               xor      r9d, r9d
000000014065018e  f30f1005025f9302     movss    xmm0, dword ptr [rip + 0x2935f02]
0000000140650196  0f2ff0               comiss   xmm6, xmm0
0000000140650199  7216                 jb       0x1406501b1
000000014065019b  f30f5cf0             subss    xmm6, xmm0
000000014065019f  0f2ff0               comiss   xmm6, xmm0
00000001406501a2  730d                 jae      0x1406501b1
00000001406501a4  48b80000000000000080 movabs   rax, 0x8000000000000000
00000001406501ae  4c8bc8               mov      r9, rax
00000001406501b1  4889542430           mov      qword ptr [rsp + 0x30], rdx
00000001406501b6  33d2                 xor      edx, edx
00000001406501b8  f3480f2cc6           cvttss2si rax, xmm6
00000001406501bd  4489542428           mov      dword ptr [rsp + 0x28], r10d
00000001406501c2  4903c1               add      rax, r9
00000001406501c5  4533c9               xor      r9d, r9d
00000001406501c8  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001406501cd  e81e876c01           call     0x141d188f0
00000001406501d2  488d4c2440           lea      rcx, [rsp + 0x40]
00000001406501d7  e8c48c5601           call     0x141bb8ea0
00000001406501dc  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
00000001406501e1  33c0                 xor      eax, eax
00000001406501e3  48898378070000       mov      qword ptr [rbx + 0x778], rax
00000001406501ea  898380070000         mov      dword ptr [rbx + 0x780], eax
00000001406501f0  eb0f                 jmp      0x140650201
00000001406501f2  33c0                 xor      eax, eax
00000001406501f4  48898178070000       mov      qword ptr [rcx + 0x778], rax
00000001406501fb  898180070000         mov      dword ptr [rcx + 0x780], eax
0000000140650201  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140650206  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
000000014065020a  498b6b18             mov      rbp, qword ptr [r11 + 0x18]
000000014065020e  498b7320             mov      rsi, qword ptr [r11 + 0x20]
0000000140650212  498be3               mov      rsp, r11
0000000140650215  5f                   pop      rdi
0000000140650216  c3                   ret      
