; 0x140650320..0x1406504ce linear .pdata disassembly
0000000140650320  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140650325  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014065032a  57                   push     rdi
000000014065032b  4883ec70             sub      rsp, 0x70
000000014065032f  83b99806000000       cmp      dword ptr [rcx + 0x698], 0
0000000140650336  418bf9               mov      edi, r9d
0000000140650339  418bf0               mov      esi, r8d
000000014065033c  488bd9               mov      rbx, rcx
000000014065033f  0f8468010000         je       0x1406504ad
0000000140650345  84d2                 test     dl, dl
0000000140650347  0f84e1000000         je       0x14065042e
000000014065034d  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000140650352  e859de5601           call     0x141bbe1b0
0000000140650357  4c8b8c24a0000000     mov      r9, qword ptr [rsp + 0xa0]
000000014065035f  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140650364  448bc7               mov      r8d, edi
0000000140650367  8bd6                 mov      edx, esi
0000000140650369  f20f104040           movsd    xmm0, qword ptr [rax + 0x40]
000000014065036e  f20f5c8378070000     subsd    xmm0, qword ptr [rbx + 0x778]
0000000140650376  660f5af0             cvtpd2ps xmm6, xmm0
000000014065037a  e871c86500           call     0x140cacbf0
000000014065037f  488bd0               mov      rdx, rax
0000000140650382  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140650386  7603                 jbe      0x14065038b
0000000140650388  488b10               mov      rdx, qword ptr [rax]
000000014065038b  4c8d8360060000       lea      r8, [rbx + 0x660]
0000000140650392  4183781410           cmp      dword ptr [r8 + 0x14], 0x10
0000000140650397  7603                 jbe      0x14065039c
0000000140650399  4d8b00               mov      r8, qword ptr [r8]
000000014065039c  488d8b88060000       lea      rcx, [rbx + 0x688]
00000001406503a3  83791410             cmp      dword ptr [rcx + 0x14], 0x10
00000001406503a7  7603                 jbe      0x1406503ac
00000001406503a9  488b09               mov      rcx, qword ptr [rcx]
00000001406503ac  f30f5935ac0a9302     mulss    xmm6, dword ptr [rip + 0x2930aac]
00000001406503b4  4533c9               xor      r9d, r9d
00000001406503b7  f30f1005d95c9302     movss    xmm0, dword ptr [rip + 0x2935cd9]
00000001406503bf  0f2ff0               comiss   xmm6, xmm0
00000001406503c2  7216                 jb       0x1406503da
00000001406503c4  f30f5cf0             subss    xmm6, xmm0
00000001406503c8  0f2ff0               comiss   xmm6, xmm0
00000001406503cb  730d                 jae      0x1406503da
00000001406503cd  48b80000000000000080 movabs   rax, 0x8000000000000000
00000001406503d7  4c8bc8               mov      r9, rax
00000001406503da  4889542430           mov      qword ptr [rsp + 0x30], rdx
00000001406503df  33d2                 xor      edx, edx
00000001406503e1  f3480f2cc6           cvttss2si rax, xmm6
00000001406503e6  c744242802000000     mov      dword ptr [rsp + 0x28], 2
00000001406503ee  4903c1               add      rax, r9
00000001406503f1  4533c9               xor      r9d, r9d
00000001406503f4  4889442420           mov      qword ptr [rsp + 0x20], rax
00000001406503f9  e8f2846c01           call     0x141d188f0
00000001406503fe  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140650403  e8988a5601           call     0x141bb8ea0
0000000140650408  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
000000014065040d  33ff                 xor      edi, edi
000000014065040f  4889bb78070000       mov      qword ptr [rbx + 0x778], rdi
0000000140650416  89bb80070000         mov      dword ptr [rbx + 0x780], edi
000000014065041c  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000140650421  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
0000000140650425  498b7318             mov      rsi, qword ptr [r11 + 0x18]
0000000140650429  498be3               mov      rsp, r11
000000014065042c  5f                   pop      rdi
000000014065042d  c3                   ret      
000000014065042e  4c8b8c24a0000000     mov      r9, qword ptr [rsp + 0xa0]
0000000140650436  488d4c2440           lea      rcx, [rsp + 0x40]
000000014065043b  448bc7               mov      r8d, edi
000000014065043e  8bd6                 mov      edx, esi
0000000140650440  e8abc76500           call     0x140cacbf0
0000000140650445  83781410             cmp      dword ptr [rax + 0x14], 0x10
0000000140650449  7603                 jbe      0x14065044e
000000014065044b  488b00               mov      rax, qword ptr [rax]
000000014065044e  4c8d8360060000       lea      r8, [rbx + 0x660]
0000000140650455  4183781410           cmp      dword ptr [r8 + 0x14], 0x10
000000014065045a  7603                 jbe      0x14065045f
000000014065045c  4d8b00               mov      r8, qword ptr [r8]
000000014065045f  488d8b88060000       lea      rcx, [rbx + 0x688]
0000000140650466  83791410             cmp      dword ptr [rcx + 0x14], 0x10
000000014065046a  7603                 jbe      0x14065046f
000000014065046c  488b09               mov      rcx, qword ptr [rcx]
000000014065046f  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000140650474  33ff                 xor      edi, edi
0000000140650476  4533c9               xor      r9d, r9d
0000000140650479  897c2420             mov      dword ptr [rsp + 0x20], edi
000000014065047d  33d2                 xor      edx, edx
000000014065047f  e8ac826c01           call     0x141d18730
0000000140650484  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140650489  e8128a5601           call     0x141bb8ea0
000000014065048e  4889bb78070000       mov      qword ptr [rbx + 0x778], rdi
0000000140650495  89bb80070000         mov      dword ptr [rbx + 0x780], edi
000000014065049b  4c8d5c2470           lea      r11, [rsp + 0x70]
00000001406504a0  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
00000001406504a4  498b7318             mov      rsi, qword ptr [r11 + 0x18]
00000001406504a8  498be3               mov      rsp, r11
00000001406504ab  5f                   pop      rdi
00000001406504ac  c3                   ret      
00000001406504ad  33ff                 xor      edi, edi
00000001406504af  4c8d5c2470           lea      r11, [rsp + 0x70]
00000001406504b4  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
00000001406504b8  498b7318             mov      rsi, qword ptr [r11 + 0x18]
00000001406504bc  4889b978070000       mov      qword ptr [rcx + 0x778], rdi
00000001406504c3  89b980070000         mov      dword ptr [rcx + 0x780], edi
00000001406504c9  498be3               mov      rsp, r11
00000001406504cc  5f                   pop      rdi
00000001406504cd  c3                   ret      
