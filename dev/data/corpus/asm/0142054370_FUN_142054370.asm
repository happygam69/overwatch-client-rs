; 0x142054370..0x14205461a linear .pdata disassembly
0000000142054370  4053                 push     rbx
0000000142054372  55                   push     rbp
0000000142054373  56                   push     rsi
0000000142054374  57                   push     rdi
0000000142054375  4883ec38             sub      rsp, 0x38
0000000142054379  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014205437d  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142054382  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014205438c  4c8d442468           lea      r8, [rsp + 0x68]
0000000142054391  4803d8               add      rbx, rax
0000000142054394  488d542420           lea      rdx, [rsp + 0x20]
0000000142054399  48c1cb22             ror      rbx, 0x22
000000014205439d  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
00000001420543a7  4833d8               xor      rbx, rax
00000001420543aa  488bf9               mov      rdi, rcx
00000001420543ad  488d4c2478           lea      rcx, [rsp + 0x78]
00000001420543b2  48c1cb2b             ror      rbx, 0x2b
00000001420543b6  e8c5dbfaff           call     0x142001f80
00000001420543bb  448b442460           mov      r8d, dword ptr [rsp + 0x60]
00000001420543c0  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
00000001420543c4  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
00000001420543cc  488bea               mov      rbp, rdx
00000001420543cf  4823542420           and      rdx, qword ptr [rsp + 0x20]
00000001420543d4  48236c2478           and      rbp, qword ptr [rsp + 0x78]
00000001420543d9  488bc2               mov      rax, rdx
00000001420543dc  48d1e8               shr      rax, 1
00000001420543df  48d3ed               shr      rbp, cl
00000001420543e2  48b95555555555555555 movabs   rcx, 0x5555555555555555
00000001420543ec  4823c1               and      rax, rcx
00000001420543ef  48b93333333333333333 movabs   rcx, 0x3333333333333333
00000001420543f9  482bd0               sub      rdx, rax
00000001420543fc  488bc2               mov      rax, rdx
00000001420543ff  4823d1               and      rdx, rcx
0000000142054402  48c1e802             shr      rax, 2
0000000142054406  4823c1               and      rax, rcx
0000000142054409  4803c2               add      rax, rdx
000000014205440c  488bc8               mov      rcx, rax
000000014205440f  48c1e904             shr      rcx, 4
0000000142054413  4803c8               add      rcx, rax
0000000142054416  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000142054420  4823c8               and      rcx, rax
0000000142054423  48b80101010101010101 movabs   rax, 0x101010101010101
000000014205442d  480fafc8             imul     rcx, rax
0000000142054431  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014205443a  48c1e938             shr      rcx, 0x38
000000014205443e  4803c8               add      rcx, rax
0000000142054441  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000142054448  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014205444c  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000142054456  48c1ca38             ror      rdx, 0x38
000000014205445a  488d4c2470           lea      rcx, [rsp + 0x70]
000000014205445f  4803d0               add      rdx, rax
0000000142054462  488b052f51b201       mov      rax, qword ptr [rip + 0x1b2512f]
0000000142054469  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000142054470  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014205447a  4833d0               xor      rdx, rax
000000014205447d  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142054487  482bd0               sub      rdx, rax
000000014205448a  0fb605623c7f01       movzx    eax, byte ptr [rip + 0x17f3c62]
0000000142054491  4833d0               xor      rdx, rax
0000000142054494  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142054499  e8a2ef4efe           call     0x140543440
000000014205449e  6690                 nop      
00000001420544a0  732a                 jae      0x1420544cc
00000001420544a2  8ac0                 mov      al, al
00000001420544a4  7233                 jb       0x1420544d9
00000001420544a6  90                   nop      
00000001420544a7  90                   nop      
00000001420544a8  6690                 nop      
00000001420544aa  80e863               sub      al, 0x63
00000001420544ad  5c                   pop      rsp
00000001420544ae  e86a430100           call     0x14206881d
00000001420544b3  f6d9                 neg      cl
00000001420544b5  0f8705d30000         ja       0x1420617c0
00000001420544bb  83c0bc               add      eax, -0x44
00000001420544be  0f89eb190100         jns      0x142065eaf
00000001420544c4  7e9a                 jle      0x142054460
00000001420544c6  5a                   pop      rdx
00000001420544c7  80c350               add      bl, 0x50
00000001420544ca  0f80730d0100         jo       0x142065243
00000001420544d0  52                   push     rdx
00000001420544d1  80ed84               sub      ch, 0x84
00000001420544d4  8381ccfcaf72e5       add      dword ptr [rcx + 0x72affccc], -0x1b
00000001420544db  488b442470           mov      rax, qword ptr [rsp + 0x70]
00000001420544e0  f7dd                 neg      ebp
00000001420544e2  488bf0               mov      rsi, rax
00000001420544e5  33d2                 xor      edx, edx
00000001420544e7  48c1e815             shr      rax, 0x15
00000001420544eb  b9c0000000           mov      ecx, 0xc0
00000001420544f0  48c1e62b             shl      rsi, 0x2b
00000001420544f4  480bf0               or       rsi, rax
00000001420544f7  4863c5               movsxd   rax, ebp
00000001420544fa  4823f0               and      rsi, rax
00000001420544fd  e82ebab5ff           call     0x141baff30
0000000142054502  488bd8               mov      rbx, rax
0000000142054505  4885c0               test     rax, rax
0000000142054508  0f8494000000         je       0x1420545a2
000000014205450e  c7400804000000       mov      dword ptr [rax + 8], 4
0000000142054515  488d053cb73101       lea      rax, [rip + 0x131b73c]
000000014205451c  488903               mov      qword ptr [rbx], rax
000000014205451f  33c0                 xor      eax, eax
0000000142054521  0f2805f8670101       movaps   xmm0, xmmword ptr [rip + 0x10167f8]
0000000142054528  0f114370             movups   xmmword ptr [rbx + 0x70], xmm0
000000014205452c  0f280ded670101       movaps   xmm1, xmmword ptr [rip + 0x10167ed]
0000000142054533  0f118b80000000       movups   xmmword ptr [rbx + 0x80], xmm1
000000014205453a  48898390000000       mov      qword ptr [rbx + 0x90], rax
0000000142054541  48898398000000       mov      qword ptr [rbx + 0x98], rax
0000000142054548  488983a0000000       mov      qword ptr [rbx + 0xa0], rax
000000014205454f  488983a8000000       mov      qword ptr [rbx + 0xa8], rax
0000000142054556  488983b0000000       mov      qword ptr [rbx + 0xb0], rax
000000014205455d  8983b8000000         mov      dword ptr [rbx + 0xb8], eax
0000000142054563  c783bc000000ffffffff mov      dword ptr [rbx + 0xbc], 0xffffffff
000000014205456d  0f28054c882301       movaps   xmm0, xmmword ptr [rip + 0x123884c]
0000000142054574  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142054578  0f280d51882301       movaps   xmm1, xmmword ptr [rip + 0x1238851]
000000014205457f  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142054583  0f280556882301       movaps   xmm0, xmmword ptr [rip + 0x1238856]
000000014205458a  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
000000014205458e  0f57c0               xorps    xmm0, xmm0
0000000142054591  0f280d58882301       movaps   xmm1, xmmword ptr [rip + 0x1238858]
0000000142054598  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
000000014205459c  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
00000001420545a0  eb03                 jmp      0x1420545a5
00000001420545a2  488bd8               mov      rbx, rax
00000001420545a5  8b6f30               mov      ebp, dword ptr [rdi + 0x30]
00000001420545a8  488d4f28             lea      rcx, [rdi + 0x28]
00000001420545ac  488d542470           lea      rdx, [rsp + 0x70]
00000001420545b1  48895c2470           mov      qword ptr [rsp + 0x70], rbx
00000001420545b6  e8f51751fe           call     0x140565db0
00000001420545bb  f687d000000002       test     byte ptr [rdi + 0xd0], 2
00000001420545c2  742b                 je       0x1420545ef
00000001420545c4  488bce               mov      rcx, rsi
00000001420545c7  e854b8faff           call     0x141fffe20
00000001420545cc  83a7d8000000fe       and      dword ptr [rdi + 0xd8], 0xfffffffe
00000001420545d3  838fd800000002       or       dword ptr [rdi + 0xd8], 2
00000001420545da  85ed                 test     ebp, ebp
00000001420545dc  7511                 jne      0x1420545ef
00000001420545de  488b8e50020000       mov      rcx, qword ptr [rsi + 0x250]
00000001420545e5  4885c9               test     rcx, rcx
00000001420545e8  7405                 je       0x1420545ef
00000001420545ea  e801c9fdff           call     0x142030ef0
00000001420545ef  83bfd400000000       cmp      dword ptr [rdi + 0xd4], 0
00000001420545f6  7616                 jbe      0x14205460e
00000001420545f8  488bce               mov      rcx, rsi
00000001420545fb  e820b8faff           call     0x141fffe20
0000000142054600  83a7d8000000fb       and      dword ptr [rdi + 0xd8], 0xfffffffb
0000000142054607  838fd800000008       or       dword ptr [rdi + 0xd8], 8
000000014205460e  488bc3               mov      rax, rbx
0000000142054611  4883c438             add      rsp, 0x38
0000000142054615  5f                   pop      rdi
0000000142054616  5e                   pop      rsi
0000000142054617  5d                   pop      rbp
0000000142054618  5b                   pop      rbx
0000000142054619  c3                   ret      
