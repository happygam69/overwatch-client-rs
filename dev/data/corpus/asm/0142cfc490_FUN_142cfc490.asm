; 0x142cfc490..0x142cfcb93 linear .pdata disassembly
0000000142cfc490  488bc4               mov      rax, rsp
0000000142cfc493  55                   push     rbp
0000000142cfc494  53                   push     rbx
0000000142cfc495  56                   push     rsi
0000000142cfc496  57                   push     rdi
0000000142cfc497  4154                 push     r12
0000000142cfc499  4155                 push     r13
0000000142cfc49b  4156                 push     r14
0000000142cfc49d  4157                 push     r15
0000000142cfc49f  488d6c2498           lea      rbp, [rsp - 0x68]
0000000142cfc4a4  4881ec68010000       sub      rsp, 0x168
0000000142cfc4ab  0f2970a8             movaps   xmmword ptr [rax - 0x58], xmm6
0000000142cfc4af  0f297898             movaps   xmmword ptr [rax - 0x68], xmm7
0000000142cfc4b3  488b05869adc00       mov      rax, qword ptr [rip + 0xdc9a86]
0000000142cfc4ba  4833c4               xor      rax, rsp
0000000142cfc4bd  488945e0             mov      qword ptr [rbp - 0x20], rax
0000000142cfc4c1  49634014             movsxd   rax, dword ptr [r8 + 0x14]
0000000142cfc4c5  488bf2               mov      rsi, rdx
0000000142cfc4c8  488b92b8020000       mov      rdx, qword ptr [rdx + 0x2b8]
0000000142cfc4cf  4d8bf0               mov      r14, r8
0000000142cfc4d2  4c89442460           mov      qword ptr [rsp + 0x60], r8
0000000142cfc4d7  488bf9               mov      rdi, rcx
0000000142cfc4da  498bd9               mov      rbx, r9
0000000142cfc4dd  4c8d2c40             lea      r13, [rax + rax*2]
0000000142cfc4e1  49634020             movsxd   rax, dword ptr [r8 + 0x20]
0000000142cfc4e5  49c1e506             shl      r13, 6
0000000142cfc4e9  4c8bc6               mov      r8, rsi
0000000142cfc4ec  4c03ea               add      r13, rdx
0000000142cfc4ef  498bcd               mov      rcx, r13
0000000142cfc4f2  4c8d3c40             lea      r15, [rax + rax*2]
0000000142cfc4f6  49c1e706             shl      r15, 6
0000000142cfc4fa  410fb64520           movzx    eax, byte ptr [r13 + 0x20]
0000000142cfc4ff  4c03fa               add      r15, rdx
0000000142cfc502  88442450             mov      byte ptr [rsp + 0x50], al
0000000142cfc506  488d542470           lea      rdx, [rsp + 0x70]
0000000142cfc50b  418b4524             mov      eax, dword ptr [r13 + 0x24]
0000000142cfc50f  89442458             mov      dword ptr [rsp + 0x58], eax
0000000142cfc513  418b4724             mov      eax, dword ptr [r15 + 0x24]
0000000142cfc517  450fb66720           movzx    r12d, byte ptr [r15 + 0x20]
0000000142cfc51c  89442454             mov      dword ptr [rsp + 0x54], eax
0000000142cfc520  4c897c2468           mov      qword ptr [rsp + 0x68], r15
0000000142cfc525  e856c6fbff           call     0x142cb8b80
0000000142cfc52a  4c8bc6               mov      r8, rsi
0000000142cfc52d  488d55c0             lea      rdx, [rbp - 0x40]
0000000142cfc531  498bcf               mov      rcx, r15
0000000142cfc534  e847c6fbff           call     0x142cb8b80
0000000142cfc539  410fb787aa000000     movzx    eax, word ptr [r15 + 0xaa]
0000000142cfc541  440fb67c2450         movzx    r15d, byte ptr [rsp + 0x50]
0000000142cfc547  6689442452           mov      word ptr [rsp + 0x52], ax
0000000142cfc54c  4180ff03             cmp      r15b, 3
0000000142cfc550  740a                 je       0x142cfc55c
0000000142cfc552  4180ff04             cmp      r15b, 4
0000000142cfc556  0f85ff050000         jne      0x142cfcb5b
0000000142cfc55c  4584e4               test     r12b, r12b
0000000142cfc55f  0f8518010000         jne      0x142cfc67d
0000000142cfc565  4c8bcb               mov      r9, rbx
0000000142cfc568  4d8bc6               mov      r8, r14
0000000142cfc56b  488bd6               mov      rdx, rsi
0000000142cfc56e  488bcf               mov      rcx, rdi
0000000142cfc571  e82a060000           call     0x142cfcba0
0000000142cfc576  837f3000             cmp      dword ptr [rdi + 0x30], 0
0000000142cfc57a  0f846c040000         je       0x142cfc9ec
0000000142cfc580  0f2855d0             movaps   xmm2, xmmword ptr [rbp - 0x30]
0000000142cfc584  4d8bcd               mov      r9, r13
0000000142cfc587  488b86d0020000       mov      rax, qword ptr [rsi + 0x2d0]
0000000142cfc58e  0f28da               movaps   xmm3, xmm2
0000000142cfc591  48634c2454           movsxd   rcx, dword ptr [rsp + 0x54]
0000000142cfc596  4d8bc6               mov      r8, r14
0000000142cfc599  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfc59d  488bd6               mov      rdx, rsi
0000000142cfc5a0  48c1e105             shl      rcx, 5
0000000142cfc5a4  48895c2438           mov      qword ptr [rsp + 0x38], rbx
0000000142cfc5a9  0f102401             movups   xmm4, xmmword ptr [rcx + rax]
0000000142cfc5ad  0f28cc               movaps   xmm1, xmm4
0000000142cfc5b0  0f28c4               movaps   xmm0, xmm4
0000000142cfc5b3  0fc6ccc9             shufps   xmm1, xmm4, 0xc9
0000000142cfc5b7  0f59c3               mulps    xmm0, xmm3
0000000142cfc5ba  0f59ca               mulps    xmm1, xmm2
0000000142cfc5bd  0f5cc8               subps    xmm1, xmm0
0000000142cfc5c0  0f28c2               movaps   xmm0, xmm2
0000000142cfc5c3  0fc6c2ff             shufps   xmm0, xmm2, 0xff
0000000142cfc5c7  0f59c4               mulps    xmm0, xmm4
0000000142cfc5ca  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc5ce  0f58c1               addps    xmm0, xmm1
0000000142cfc5d1  0f28e8               movaps   xmm5, xmm0
0000000142cfc5d4  0fc6e8c9             shufps   xmm5, xmm0, 0xc9
0000000142cfc5d8  0f59c3               mulps    xmm0, xmm3
0000000142cfc5db  0f59ea               mulps    xmm5, xmm2
0000000142cfc5de  0f285580             movaps   xmm2, xmmword ptr [rbp - 0x80]
0000000142cfc5e2  0f28da               movaps   xmm3, xmm2
0000000142cfc5e5  0fc6dac9             shufps   xmm3, xmm2, 0xc9
0000000142cfc5e9  0f5ce8               subps    xmm5, xmm0
0000000142cfc5ec  0fc6edc9             shufps   xmm5, xmm5, 0xc9
0000000142cfc5f0  0f58ed               addps    xmm5, xmm5
0000000142cfc5f3  0f58ec               addps    xmm5, xmm4
0000000142cfc5f6  0f28e2               movaps   xmm4, xmm2
0000000142cfc5f9  0fc6e2ff             shufps   xmm4, xmm2, 0xff
0000000142cfc5fd  0f586dc0             addps    xmm5, xmmword ptr [rbp - 0x40]
0000000142cfc601  0f5c6c2470           subps    xmm5, xmmword ptr [rsp + 0x70]
0000000142cfc606  0f59e5               mulps    xmm4, xmm5
0000000142cfc609  0f28c5               movaps   xmm0, xmm5
0000000142cfc60c  0fc6c5c9             shufps   xmm0, xmm5, 0xc9
0000000142cfc610  0f28cd               movaps   xmm1, xmm5
0000000142cfc613  0f59c2               mulps    xmm0, xmm2
0000000142cfc616  0f59cb               mulps    xmm1, xmm3
0000000142cfc619  0f5cc8               subps    xmm1, xmm0
0000000142cfc61c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc620  0f58e1               addps    xmm4, xmm1
0000000142cfc623  0f28c4               movaps   xmm0, xmm4
0000000142cfc626  0fc6c4c9             shufps   xmm0, xmm4, 0xc9
0000000142cfc62a  0f59e3               mulps    xmm4, xmm3
0000000142cfc62d  0f59c2               mulps    xmm0, xmm2
0000000142cfc630  0f5ce0               subps    xmm4, xmm0
0000000142cfc633  f30f10440110         movss    xmm0, dword ptr [rcx + rax + 0x10]
0000000142cfc639  488d442470           lea      rax, [rsp + 0x70]
0000000142cfc63e  f30f1145a0           movss    dword ptr [rbp - 0x60], xmm0
0000000142cfc643  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfc648  488bcf               mov      rcx, rdi
0000000142cfc64b  0fb7442452           movzx    eax, word ptr [rsp + 0x52]
0000000142cfc650  6689442428           mov      word ptr [rsp + 0x28], ax
0000000142cfc655  488d4590             lea      rax, [rbp - 0x70]
0000000142cfc659  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cfc65d  0f58e4               addps    xmm4, xmm4
0000000142cfc660  c745a4ffffffff       mov      dword ptr [rbp - 0x5c], 0xffffffff
0000000142cfc667  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfc66c  0f58e5               addps    xmm4, xmm5
0000000142cfc66f  0f296590             movaps   xmmword ptr [rbp - 0x70], xmm4
0000000142cfc673  e878ddffff           call     0x142cfa3f0
0000000142cfc678  e96b030000           jmp      0x142cfc9e8
0000000142cfc67d  4180fc01             cmp      r12b, 1
0000000142cfc681  0f852a020000         jne      0x142cfc8b1
0000000142cfc687  4c8bcb               mov      r9, rbx
0000000142cfc68a  4d8bc6               mov      r8, r14
0000000142cfc68d  488bd6               mov      rdx, rsi
0000000142cfc690  488bcf               mov      rcx, rdi
0000000142cfc693  e808050000           call     0x142cfcba0
0000000142cfc698  837f3000             cmp      dword ptr [rdi + 0x30], 0
0000000142cfc69c  0f844a030000         je       0x142cfc9ec
0000000142cfc6a2  0f287d80             movaps   xmm7, xmmword ptr [rbp - 0x80]
0000000142cfc6a6  4863442454           movsxd   rax, dword ptr [rsp + 0x54]
0000000142cfc6ab  0f28e7               movaps   xmm4, xmm7
0000000142cfc6ae  440f29842430010000   movaps   xmmword ptr [rsp + 0x130], xmm8
0000000142cfc6b7  440f28c7             movaps   xmm8, xmm7
0000000142cfc6bb  440f298c2420010000   movaps   xmmword ptr [rsp + 0x120], xmm9
0000000142cfc6c4  440f29942410010000   movaps   xmmword ptr [rsp + 0x110], xmm10
0000000142cfc6cd  440f2855d0           movaps   xmm10, xmmword ptr [rbp - 0x30]
0000000142cfc6d2  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfc6d6  488b86e8020000       mov      rax, qword ptr [rsi + 0x2e8]
0000000142cfc6dd  4803c9               add      rcx, rcx
0000000142cfc6e0  440f299c2400010000   movaps   xmmword ptr [rsp + 0x100], xmm11
0000000142cfc6e9  410f28da             movaps   xmm3, xmm10
0000000142cfc6ed  410fc6daff           shufps   xmm3, xmm10, 0xff
0000000142cfc6f2  450f28da             movaps   xmm11, xmm10
0000000142cfc6f6  440f29a424f0000000   movaps   xmmword ptr [rsp + 0xf0], xmm12
0000000142cfc6ff  0f1014c8             movups   xmm2, xmmword ptr [rax + rcx*8]
0000000142cfc703  450fc6dac9           shufps   xmm11, xmm10, 0xc9
0000000142cfc708  0f28ca               movaps   xmm1, xmm2
0000000142cfc70b  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfc70f  0f28c2               movaps   xmm0, xmm2
0000000142cfc712  410f59c3             mulps    xmm0, xmm11
0000000142cfc716  410f59ca             mulps    xmm1, xmm10
0000000142cfc71a  440fc6c7c9           shufps   xmm8, xmm7, 0xc9
0000000142cfc71f  0fc6e7ff             shufps   xmm4, xmm7, 0xff
0000000142cfc723  0f5cc8               subps    xmm1, xmm0
0000000142cfc726  0f28c2               movaps   xmm0, xmm2
0000000142cfc729  0f59c3               mulps    xmm0, xmm3
0000000142cfc72c  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc730  0f58c8               addps    xmm1, xmm0
0000000142cfc733  440f28e1             movaps   xmm12, xmm1
0000000142cfc737  440fc6e1c9           shufps   xmm12, xmm1, 0xc9
0000000142cfc73c  410f59cb             mulps    xmm1, xmm11
0000000142cfc740  450f59e2             mulps    xmm12, xmm10
0000000142cfc744  440f5ce1             subps    xmm12, xmm1
0000000142cfc748  450fc6e4c9           shufps   xmm12, xmm12, 0xc9
0000000142cfc74d  450f58e4             addps    xmm12, xmm12
0000000142cfc751  440f58e2             addps    xmm12, xmm2
0000000142cfc755  0f1054c810           movups   xmm2, xmmword ptr [rax + rcx*8 + 0x10]
0000000142cfc75a  0f28ca               movaps   xmm1, xmm2
0000000142cfc75d  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cfc761  410f59ca             mulps    xmm1, xmm10
0000000142cfc765  440f5865c0           addps    xmm12, xmmword ptr [rbp - 0x40]
0000000142cfc76a  440f5c642470         subps    xmm12, xmmword ptr [rsp + 0x70]
0000000142cfc770  410f28c4             movaps   xmm0, xmm12
0000000142cfc774  450f28cc             movaps   xmm9, xmm12
0000000142cfc778  410fc6c4c9           shufps   xmm0, xmm12, 0xc9
0000000142cfc77d  0f59c7               mulps    xmm0, xmm7
0000000142cfc780  450f59c8             mulps    xmm9, xmm8
0000000142cfc784  440f5cc8             subps    xmm9, xmm0
0000000142cfc788  410f28c4             movaps   xmm0, xmm12
0000000142cfc78c  0f59c4               mulps    xmm0, xmm4
0000000142cfc78f  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cfc794  440f58c8             addps    xmm9, xmm0
0000000142cfc798  410f28c1             movaps   xmm0, xmm9
0000000142cfc79c  410fc6c1c9           shufps   xmm0, xmm9, 0xc9
0000000142cfc7a1  0f59c7               mulps    xmm0, xmm7
0000000142cfc7a4  450f59c8             mulps    xmm9, xmm8
0000000142cfc7a8  440f5cc8             subps    xmm9, xmm0
0000000142cfc7ac  0f28c2               movaps   xmm0, xmm2
0000000142cfc7af  410f59c3             mulps    xmm0, xmm11
0000000142cfc7b3  450fc6c9c9           shufps   xmm9, xmm9, 0xc9
0000000142cfc7b8  0f5cc8               subps    xmm1, xmm0
0000000142cfc7bb  0f28c2               movaps   xmm0, xmm2
0000000142cfc7be  0f59c3               mulps    xmm0, xmm3
0000000142cfc7c1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc7c5  0f58c8               addps    xmm1, xmm0
0000000142cfc7c8  0f28d9               movaps   xmm3, xmm1
0000000142cfc7cb  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cfc7cf  410f59da             mulps    xmm3, xmm10
0000000142cfc7d3  410f59cb             mulps    xmm1, xmm11
0000000142cfc7d7  0f5cd9               subps    xmm3, xmm1
0000000142cfc7da  0fc6dbc9             shufps   xmm3, xmm3, 0xc9
0000000142cfc7de  0f58db               addps    xmm3, xmm3
0000000142cfc7e1  0f58da               addps    xmm3, xmm2
0000000142cfc7e4  0f585dc0             addps    xmm3, xmmword ptr [rbp - 0x40]
0000000142cfc7e8  0f5c5c2470           subps    xmm3, xmmword ptr [rsp + 0x70]
0000000142cfc7ed  0f28c3               movaps   xmm0, xmm3
0000000142cfc7f0  0f28cb               movaps   xmm1, xmm3
0000000142cfc7f3  0fc6c3c9             shufps   xmm0, xmm3, 0xc9
0000000142cfc7f7  0f59c7               mulps    xmm0, xmm7
0000000142cfc7fa  410f59c8             mulps    xmm1, xmm8
0000000142cfc7fe  450f58c9             addps    xmm9, xmm9
0000000142cfc802  48895c2438           mov      qword ptr [rsp + 0x38], rbx
0000000142cfc807  4d8bcd               mov      r9, r13
0000000142cfc80a  4d8bc6               mov      r8, r14
0000000142cfc80d  488bd6               mov      rdx, rsi
0000000142cfc810  0f5cc8               subps    xmm1, xmm0
0000000142cfc813  0f28c3               movaps   xmm0, xmm3
0000000142cfc816  0f59c4               mulps    xmm0, xmm4
0000000142cfc819  450f58cc             addps    xmm9, xmm12
0000000142cfc81d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc821  0f58c8               addps    xmm1, xmm0
0000000142cfc824  0f28c1               movaps   xmm0, xmm1
0000000142cfc827  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cfc82b  410f59c8             mulps    xmm1, xmm8
0000000142cfc82f  0f59c7               mulps    xmm0, xmm7
0000000142cfc832  0f5cc8               subps    xmm1, xmm0
0000000142cfc835  f30f1044c820         movss    xmm0, dword ptr [rax + rcx*8 + 0x20]
0000000142cfc83b  488d442470           lea      rax, [rsp + 0x70]
0000000142cfc840  f30f1145b0           movss    dword ptr [rbp - 0x50], xmm0
0000000142cfc845  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfc84a  488bcf               mov      rcx, rdi
0000000142cfc84d  0fb7442452           movzx    eax, word ptr [rsp + 0x52]
0000000142cfc852  6689442428           mov      word ptr [rsp + 0x28], ax
0000000142cfc857  488d4590             lea      rax, [rbp - 0x70]
0000000142cfc85b  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc85f  0f58c9               addps    xmm1, xmm1
0000000142cfc862  440f294d90           movaps   xmmword ptr [rbp - 0x70], xmm9
0000000142cfc867  c745b4ffffffff       mov      dword ptr [rbp - 0x4c], 0xffffffff
0000000142cfc86e  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142cfc873  0f58cb               addps    xmm1, xmm3
0000000142cfc876  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
0000000142cfc87a  e831d1ffff           call     0x142cf99b0
0000000142cfc87f  440f28a424f0000000   movaps   xmm12, xmmword ptr [rsp + 0xf0]
0000000142cfc888  440f289c2400010000   movaps   xmm11, xmmword ptr [rsp + 0x100]
0000000142cfc891  440f28942410010000   movaps   xmm10, xmmword ptr [rsp + 0x110]
0000000142cfc89a  440f288c2420010000   movaps   xmm9, xmmword ptr [rsp + 0x120]
0000000142cfc8a3  440f28842430010000   movaps   xmm8, xmmword ptr [rsp + 0x130]
0000000142cfc8ac  e937010000           jmp      0x142cfc9e8
0000000142cfc8b1  4180fc02             cmp      r12b, 2
0000000142cfc8b5  0f85a0020000         jne      0x142cfcb5b
0000000142cfc8bb  4c8bcb               mov      r9, rbx
0000000142cfc8be  4d8bc6               mov      r8, r14
0000000142cfc8c1  488bd6               mov      rdx, rsi
0000000142cfc8c4  488bcf               mov      rcx, rdi
0000000142cfc8c7  e8d4020000           call     0x142cfcba0
0000000142cfc8cc  837f3000             cmp      dword ptr [rdi + 0x30], 0
0000000142cfc8d0  0f8416010000         je       0x142cfc9ec
0000000142cfc8d6  0f285dc0             movaps   xmm3, xmmword ptr [rbp - 0x40]
0000000142cfc8da  4d8bcd               mov      r9, r13
0000000142cfc8dd  0f5c5c2470           subps    xmm3, xmmword ptr [rsp + 0x70]
0000000142cfc8e2  660f6f2d66444100     movdqa   xmm5, xmmword ptr [rip + 0x414466]
0000000142cfc8ea  4d8bc6               mov      r8, r14
0000000142cfc8ed  0f576d80             xorps    xmm5, xmmword ptr [rbp - 0x80]
0000000142cfc8f1  488bd6               mov      rdx, rsi
0000000142cfc8f4  4863442454           movsxd   rax, dword ptr [rsp + 0x54]
0000000142cfc8f9  0f28d5               movaps   xmm2, xmm5
0000000142cfc8fc  0fc6d5c9             shufps   xmm2, xmm5, 0xc9
0000000142cfc900  0f28e5               movaps   xmm4, xmm5
0000000142cfc903  0fc6e51b             shufps   xmm4, xmm5, 0x1b
0000000142cfc907  0f28c2               movaps   xmm0, xmm2
0000000142cfc90a  0f57255f444100       xorps    xmm4, xmmword ptr [rip + 0x41445f]
0000000142cfc911  0f28cb               movaps   xmm1, xmm3
0000000142cfc914  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cfc918  488d0c80             lea      rcx, [rax + rax*4]
0000000142cfc91c  0fb685d0000000       movzx    eax, byte ptr [rbp + 0xd0]
0000000142cfc923  0f59cd               mulps    xmm1, xmm5
0000000142cfc926  88442448             mov      byte ptr [rsp + 0x48], al
0000000142cfc92a  488d442470           lea      rax, [rsp + 0x70]
0000000142cfc92f  0f59c3               mulps    xmm0, xmm3
0000000142cfc932  48895c2440           mov      qword ptr [rsp + 0x40], rbx
0000000142cfc937  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cfc93c  488d4590             lea      rax, [rbp - 0x70]
0000000142cfc940  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfc945  0fb7442452           movzx    eax, word ptr [rsp + 0x52]
0000000142cfc94a  0f5cc8               subps    xmm1, xmm0
0000000142cfc94d  48c1e104             shl      rcx, 4
0000000142cfc951  48038e00030000       add      rcx, qword ptr [rsi + 0x300]
0000000142cfc958  0f28c5               movaps   xmm0, xmm5
0000000142cfc95b  0fc6c5ff             shufps   xmm0, xmm5, 0xff
0000000142cfc95f  0f59c3               mulps    xmm0, xmm3
0000000142cfc962  6689442428           mov      word ptr [rsp + 0x28], ax
0000000142cfc967  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc96b  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cfc970  488bcf               mov      rcx, rdi
0000000142cfc973  0f58c1               addps    xmm0, xmm1
0000000142cfc976  0f28c8               movaps   xmm1, xmm0
0000000142cfc979  0fc6c8c9             shufps   xmm1, xmm0, 0xc9
0000000142cfc97d  0f59cd               mulps    xmm1, xmm5
0000000142cfc980  0f59c2               mulps    xmm0, xmm2
0000000142cfc983  0f28d5               movaps   xmm2, xmm5
0000000142cfc986  0fc6d54e             shufps   xmm2, xmm5, 0x4e
0000000142cfc98a  0f5715cf434100       xorps    xmm2, xmmword ptr [rip + 0x4143cf]
0000000142cfc991  0f5cc8               subps    xmm1, xmm0
0000000142cfc994  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cfc998  0f58c9               addps    xmm1, xmm1
0000000142cfc99b  0f58cb               addps    xmm1, xmm3
0000000142cfc99e  0f285dd0             movaps   xmm3, xmmword ptr [rbp - 0x30]
0000000142cfc9a2  0f28c3               movaps   xmm0, xmm3
0000000142cfc9a5  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cfc9a9  0f59e0               mulps    xmm4, xmm0
0000000142cfc9ac  0f28c3               movaps   xmm0, xmm3
0000000142cfc9af  0f294d90             movaps   xmmword ptr [rbp - 0x70], xmm1
0000000142cfc9b3  0f28cb               movaps   xmm1, xmm3
0000000142cfc9b6  0fc6cbff             shufps   xmm1, xmm3, 0xff
0000000142cfc9ba  0f59cd               mulps    xmm1, xmm5
0000000142cfc9bd  0fc6c355             shufps   xmm0, xmm3, 0x55
0000000142cfc9c1  0fc6edb1             shufps   xmm5, xmm5, 0xb1
0000000142cfc9c5  0f572d14972800       xorps    xmm5, xmmword ptr [rip + 0x289714]
0000000142cfc9cc  0f58e1               addps    xmm4, xmm1
0000000142cfc9cf  0f59d0               mulps    xmm2, xmm0
0000000142cfc9d2  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cfc9d6  0f59eb               mulps    xmm5, xmm3
0000000142cfc9d9  0f58e2               addps    xmm4, xmm2
0000000142cfc9dc  0f58e5               addps    xmm4, xmm5
0000000142cfc9df  0f2965a0             movaps   xmmword ptr [rbp - 0x60], xmm4
0000000142cfc9e3  e8d8d4ffff           call     0x142cf9ec0
0000000142cfc9e8  84c0                 test     al, al
0000000142cfc9ea  754d                 jne      0x142cfca39
0000000142cfc9ec  49837e3000           cmp      qword ptr [r14 + 0x30], 0
0000000142cfc9f1  0f8464010000         je       0x142cfcb5b
0000000142cfc9f7  4885db               test     rbx, rbx
0000000142cfc9fa  7408                 je       0x142cfca04
0000000142cfc9fc  488bcb               mov      rcx, rbx
0000000142cfc9ff  e81c8299ff           call     0x142694c20
0000000142cfca04  498b5630             mov      rdx, qword ptr [r14 + 0x30]
0000000142cfca08  4885d2               test     rdx, rdx
0000000142cfca0b  7414                 je       0x142cfca21
0000000142cfca0d  458b4638             mov      r8d, dword ptr [r14 + 0x38]
0000000142cfca11  488bce               mov      rcx, rsi
0000000142cfca14  e82740fcff           call     0x142cc0a40
0000000142cfca19  33ff                 xor      edi, edi
0000000142cfca1b  49897e30             mov      qword ptr [r14 + 0x30], rdi
0000000142cfca1f  eb02                 jmp      0x142cfca23
0000000142cfca21  33ff                 xor      edi, edi
0000000142cfca23  4885db               test     rbx, rbx
0000000142cfca26  0f8431010000         je       0x142cfcb5d
0000000142cfca2c  488bcb               mov      rcx, rbx
0000000142cfca2f  e81c8299ff           call     0x142694c50
0000000142cfca34  e924010000           jmp      0x142cfcb5d
0000000142cfca39  4180ff04             cmp      r15b, 4
0000000142cfca3d  0f850e010000         jne      0x142cfcb51
0000000142cfca43  83bec004000000       cmp      dword ptr [rsi + 0x4c0], 0
0000000142cfca4a  0f8e01010000         jle      0x142cfcb51
0000000142cfca50  4863442458           movsxd   rax, dword ptr [rsp + 0x58]
0000000142cfca55  0f57f6               xorps    xmm6, xmm6
0000000142cfca58  0f57ff               xorps    xmm7, xmm7
0000000142cfca5b  488d0c80             lea      rcx, [rax + rax*4]
0000000142cfca5f  48c1e104             shl      rcx, 4
0000000142cfca63  48038e30030000       add      rcx, qword ptr [rsi + 0x330]
0000000142cfca6a  48894c2458           mov      qword ptr [rsp + 0x58], rcx
0000000142cfca6f  33c9                 xor      ecx, ecx
0000000142cfca71  448bf9               mov      r15d, ecx
0000000142cfca74  8bc1                 mov      eax, ecx
0000000142cfca76  894c2454             mov      dword ptr [rsp + 0x54], ecx
0000000142cfca7a  41394e38             cmp      dword ptr [r14 + 0x38], ecx
0000000142cfca7e  0f8ecd000000         jle      0x142cfcb51
0000000142cfca84  448be1               mov      r12d, ecx
0000000142cfca87  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cfca90  4d8b6e30             mov      r13, qword ptr [r14 + 0x30]
0000000142cfca94  8bf9                 mov      edi, ecx
0000000142cfca96  66433b8c2cf6000000   cmp      cx, word ptr [r12 + r13 + 0xf6]
0000000142cfca9f  7d57                 jge      0x142cfcaf8
0000000142cfcaa1  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cfcaa6  498d5d14             lea      rbx, [r13 + 0x14]
0000000142cfcaaa  4903dc               add      rbx, r12
0000000142cfcaad  0f1f00               nop      dword ptr [rax]
0000000142cfcab0  8b13                 mov      edx, dword ptr [rbx]
0000000142cfcab2  498bce               mov      rcx, r14
0000000142cfcab5  e8562afdff           call     0x142ccf510
0000000142cfcaba  3b86c0040000         cmp      eax, dword ptr [rsi + 0x4c0]
0000000142cfcac0  7d18                 jge      0x142cfcada
0000000142cfcac2  4863c8               movsxd   rcx, eax
0000000142cfcac5  41ffc7               inc      r15d
0000000142cfcac8  488b86b8040000       mov      rax, qword ptr [rsi + 0x4b8]
0000000142cfcacf  f30f5834c8           addss    xmm6, dword ptr [rax + rcx*8]
0000000142cfcad4  f30f587cc804         addss    xmm7, dword ptr [rax + rcx*8 + 4]
0000000142cfcada  430fbf842cf6000000   movsx    eax, word ptr [r12 + r13 + 0xf6]
0000000142cfcae3  ffc7                 inc      edi
0000000142cfcae5  4883c330             add      rbx, 0x30
0000000142cfcae9  3bf8                 cmp      edi, eax
0000000142cfcaeb  7cc3                 jl       0x142cfcab0
0000000142cfcaed  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000142cfcaf2  33c9                 xor      ecx, ecx
0000000142cfcaf4  8b442454             mov      eax, dword ptr [rsp + 0x54]
0000000142cfcaf8  ffc0                 inc      eax
0000000142cfcafa  4981c400010000       add      r12, 0x100
0000000142cfcb01  89442454             mov      dword ptr [rsp + 0x54], eax
0000000142cfcb05  413b4638             cmp      eax, dword ptr [r14 + 0x38]
0000000142cfcb09  7c85                 jl       0x142cfca90
0000000142cfcb0b  4585ff               test     r15d, r15d
0000000142cfcb0e  7e41                 jle      0x142cfcb51
0000000142cfcb10  f30f1015ccdf2700     movss    xmm2, dword ptr [rip + 0x27dfcc]
0000000142cfcb18  488b442468           mov      rax, qword ptr [rsp + 0x68]
0000000142cfcb1d  66410f6ec7           movd     xmm0, r15d
0000000142cfcb22  0f5bc0               cvtdq2ps xmm0, xmm0
0000000142cfcb25  f30f5ed0             divss    xmm2, xmm0
0000000142cfcb29  0f57c0               xorps    xmm0, xmm0
0000000142cfcb2c  0f28ca               movaps   xmm1, xmm2
0000000142cfcb2f  f30f59d7             mulss    xmm2, xmm7
0000000142cfcb33  f30f594864           mulss    xmm1, dword ptr [rax + 0x64]
0000000142cfcb38  f30f59ce             mulss    xmm1, xmm6
0000000142cfcb3c  f30f51c1             sqrtss   xmm0, xmm1
0000000142cfcb40  f3410f114640         movss    dword ptr [r14 + 0x40], xmm0
0000000142cfcb46  f30f5f5068           maxss    xmm2, dword ptr [rax + 0x68]
0000000142cfcb4b  f3410f115644         movss    dword ptr [r14 + 0x44], xmm2
0000000142cfcb51  41837e3800           cmp      dword ptr [r14 + 0x38], 0
0000000142cfcb56  0f9fc0               setg     al
0000000142cfcb59  eb08                 jmp      0x142cfcb63
0000000142cfcb5b  33ff                 xor      edi, edi
0000000142cfcb5d  41897e38             mov      dword ptr [r14 + 0x38], edi
0000000142cfcb61  32c0                 xor      al, al
0000000142cfcb63  488b4de0             mov      rcx, qword ptr [rbp - 0x20]
0000000142cfcb67  4833cc               xor      rcx, rsp
0000000142cfcb6a  e8d1719cff           call     0x1426c3d40
0000000142cfcb6f  0f28b42450010000     movaps   xmm6, xmmword ptr [rsp + 0x150]
0000000142cfcb77  0f28bc2440010000     movaps   xmm7, xmmword ptr [rsp + 0x140]
0000000142cfcb7f  4881c468010000       add      rsp, 0x168
0000000142cfcb86  415f                 pop      r15
0000000142cfcb88  415e                 pop      r14
0000000142cfcb8a  415d                 pop      r13
0000000142cfcb8c  415c                 pop      r12
0000000142cfcb8e  5f                   pop      rdi
0000000142cfcb8f  5e                   pop      rsi
0000000142cfcb90  5b                   pop      rbx
0000000142cfcb91  5d                   pop      rbp
0000000142cfcb92  c3                   ret      
