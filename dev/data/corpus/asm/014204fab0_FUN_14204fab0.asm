; 0x14204fab0..0x14204fd4c linear .pdata disassembly
000000014204fab0  4053                 push     rbx
000000014204fab2  56                   push     rsi
000000014204fab3  57                   push     rdi
000000014204fab4  4883ec40             sub      rsp, 0x40
000000014204fab8  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204fabc  4c8d4c2468           lea      r9, [rsp + 0x68]
000000014204fac1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204facb  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
000000014204fad0  4803d8               add      rbx, rax
000000014204fad3  4c8d442460           lea      r8, [rsp + 0x60]
000000014204fad8  48c1cb22             ror      rbx, 0x22
000000014204fadc  488d542420           lea      rdx, [rsp + 0x20]
000000014204fae1  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204faeb  488bf9               mov      rdi, rcx
000000014204faee  4833d8               xor      rbx, rax
000000014204faf1  488d4c2478           lea      rcx, [rsp + 0x78]
000000014204faf6  48c1cb2b             ror      rbx, 0x2b
000000014204fafa  0f28f1               movaps   xmm6, xmm1
000000014204fafd  e87e24fbff           call     0x142001f80
000000014204fb02  448b442468           mov      r8d, dword ptr [rsp + 0x68]
000000014204fb07  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
000000014204fb0b  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204fb13  488bf2               mov      rsi, rdx
000000014204fb16  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204fb1b  4823742478           and      rsi, qword ptr [rsp + 0x78]
000000014204fb20  488bc2               mov      rax, rdx
000000014204fb23  48d1e8               shr      rax, 1
000000014204fb26  48d3ee               shr      rsi, cl
000000014204fb29  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204fb33  4823c1               and      rax, rcx
000000014204fb36  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204fb40  482bd0               sub      rdx, rax
000000014204fb43  488bc2               mov      rax, rdx
000000014204fb46  4823d1               and      rdx, rcx
000000014204fb49  48c1e802             shr      rax, 2
000000014204fb4d  4823c1               and      rax, rcx
000000014204fb50  4803c2               add      rax, rdx
000000014204fb53  488bc8               mov      rcx, rax
000000014204fb56  48c1e904             shr      rcx, 4
000000014204fb5a  4803c8               add      rcx, rax
000000014204fb5d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204fb67  4823c8               and      rcx, rax
000000014204fb6a  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204fb74  480fafc8             imul     rcx, rax
000000014204fb78  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204fb81  48c1e938             shr      rcx, 0x38
000000014204fb85  4803c8               add      rcx, rax
000000014204fb88  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204fb8f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204fb93  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204fb9d  48c1ca38             ror      rdx, 0x38
000000014204fba1  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204fba6  4803d0               add      rdx, rax
000000014204fba9  488b05e899b201       mov      rax, qword ptr [rip + 0x1b299e8]
000000014204fbb0  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204fbb7  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204fbc1  4833d0               xor      rdx, rax
000000014204fbc4  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204fbce  482bd0               sub      rdx, rax
000000014204fbd1  0fb6051b857f01       movzx    eax, byte ptr [rip + 0x17f851b]
000000014204fbd8  4833d0               xor      rdx, rax
000000014204fbdb  4889542470           mov      qword ptr [rsp + 0x70], rdx
000000014204fbe0  e85b384ffe           call     0x140543440
000000014204fbe5  6666660f1f840000000000 nop      word ptr [rax + rax]
000000014204fbf0  7737                 ja       0x14204fc29
000000014204fbf2  86c9                 xchg     cl, cl
000000014204fbf4  86e4                 xchg     ah, ah
000000014204fbf6  760c                 jbe      0x14204fc04
000000014204fbf8  90                   nop      
000000014204fbf9  90                   nop      
000000014204fbfa  6690                 nop      
000000014204fbfc  80ede4               sub      ch, 0xe4
000000014204fbff  83c773               add      edi, 0x73
000000014204fc02  5c                   pop      rsp
000000014204fc03  e876250000           call     0x14205217e
000000014204fc08  6a9d                 push     -0x63
000000014204fc0a  6af6                 push     -0xa
000000014204fc0c  6a2a                 push     0x2a
000000014204fc0e  81c235403609         add      edx, 0x9364035
000000014204fc14  81e97f85278a         sub      ecx, 0x8a27857f
000000014204fc1a  80c394               add      bl, 0x94
000000014204fc1d  80c520               add      ch, 0x20
000000014204fc20  80e967               sub      cl, 0x67
000000014204fc23  f69309315155         not      byte ptr [rbx + 0x55513109]
000000014204fc29  7700                 ja       0x14204fc2b
000000014204fc2b  488b442470           mov      rax, qword ptr [rsp + 0x70]
000000014204fc30  f7de                 neg      esi
000000014204fc32  488bd8               mov      rbx, rax
000000014204fc35  48c1e815             shr      rax, 0x15
000000014204fc39  48c1e32b             shl      rbx, 0x2b
000000014204fc3d  480bd8               or       rbx, rax
000000014204fc40  4863c6               movsxd   rax, esi
000000014204fc43  4823d8               and      rbx, rax
000000014204fc46  0f2f35eb293401       comiss   xmm6, dword ptr [rip + 0x13429eb]
000000014204fc4d  7751                 ja       0x14204fca0
000000014204fc4f  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204fc53  f30f1005b954f300     movss    xmm0, dword ptr [rip + 0xf354b9]
000000014204fc5b  0f2f808c000000       comiss   xmm0, dword ptr [rax + 0x8c]
000000014204fc62  723c                 jb       0x14204fca0
000000014204fc64  488bcf               mov      rcx, rdi
000000014204fc67  e8a4390000           call     0x142053610
000000014204fc6c  48ba0000000000200000 movabs   rdx, 0x200000000000
000000014204fc76  488bcb               mov      rcx, rbx
000000014204fc79  e8526057fe           call     0x1405c5cd0
000000014204fc7e  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
000000014204fc85  488bd3               mov      rdx, rbx
000000014204fc88  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
000000014204fc8e  e82da8e2ff           call     0x141e7a4c0
000000014204fc93  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
000000014204fc98  4883c440             add      rsp, 0x40
000000014204fc9c  5f                   pop      rdi
000000014204fc9d  5e                   pop      rsi
000000014204fc9e  5b                   pop      rbx
000000014204fc9f  c3                   ret      
000000014204fca0  48b80000000000200000 movabs   rax, 0x200000000000
000000014204fcaa  48858330020000       test     qword ptr [rbx + 0x230], rax
000000014204fcb1  750b                 jne      0x14204fcbe
000000014204fcb3  488bd0               mov      rdx, rax
000000014204fcb6  488bcb               mov      rcx, rbx
000000014204fcb9  e812c557fe           call     0x1405cc1d0
000000014204fcbe  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204fcc2  0f2eb098000000       ucomiss  xmm6, dword ptr [rax + 0x98]
000000014204fcc9  7474                 je       0x14204fd3f
000000014204fccb  f30f104340           movss    xmm0, dword ptr [rbx + 0x40]
000000014204fcd0  0f28e6               movaps   xmm4, xmm6
000000014204fcd3  f30f58a08c000000     addss    xmm4, dword ptr [rax + 0x8c]
000000014204fcdb  f30f105b44           movss    xmm3, dword ptr [rbx + 0x44]
000000014204fce0  0f57ed               xorps    xmm5, xmm5
000000014204fce3  f30f105348           movss    xmm2, dword ptr [rbx + 0x48]
000000014204fce8  f30f59db             mulss    xmm3, xmm3
000000014204fcec  0f28cc               movaps   xmm1, xmm4
000000014204fcef  f30f59c0             mulss    xmm0, xmm0
000000014204fcf3  f30f5c4b50           subss    xmm1, dword ptr [rbx + 0x50]
000000014204fcf8  f30f59d2             mulss    xmm2, xmm2
000000014204fcfc  f30f58d8             addss    xmm3, xmm0
000000014204fd00  f30f59c9             mulss    xmm1, xmm1
000000014204fd04  f30f58d1             addss    xmm2, xmm1
000000014204fd08  f30f58da             addss    xmm3, xmm2
000000014204fd0c  0f2f1dc1adf200       comiss   xmm3, dword ptr [rip + 0xf2adc1]
000000014204fd13  7616                 jbe      0x14204fd2b
000000014204fd15  ba10000000           mov      edx, 0x10
000000014204fd1a  f30f116350           movss    dword ptr [rbx + 0x50], xmm4
000000014204fd1f  488bcb               mov      rcx, rbx
000000014204fd22  0f116b40             movups   xmmword ptr [rbx + 0x40], xmm5
000000014204fd26  e8a56bfbff           call     0x1420068d0
000000014204fd2b  488bcf               mov      rcx, rdi
000000014204fd2e  e8bd360000           call     0x1420533f0
000000014204fd33  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204fd37  f30f11b098000000     movss    dword ptr [rax + 0x98], xmm6
000000014204fd3f  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
000000014204fd44  4883c440             add      rsp, 0x40
000000014204fd48  5f                   pop      rdi
000000014204fd49  5e                   pop      rsi
000000014204fd4a  5b                   pop      rbx
000000014204fd4b  c3                   ret      
