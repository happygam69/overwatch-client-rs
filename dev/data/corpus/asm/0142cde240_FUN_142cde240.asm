; 0x142cde240..0x142cde342 linear .pdata disassembly
0000000142cde240  4053                 push     rbx
0000000142cde242  4883ec30             sub      rsp, 0x30
0000000142cde246  80b92101000000       cmp      byte ptr [rcx + 0x121], 0
0000000142cde24d  48896c2440           mov      qword ptr [rsp + 0x40], rbp
0000000142cde252  488be9               mov      rbp, rcx
0000000142cde255  0f84bc000000         je       0x142cde317
0000000142cde25b  48634124             movsxd   rax, dword ptr [rcx + 0x24]
0000000142cde25f  c6812001000000       mov      byte ptr [rcx + 0x120], 0
0000000142cde266  85c0                 test     eax, eax
0000000142cde268  0f8ea9000000         jle      0x142cde317
0000000142cde26e  4889742448           mov      qword ptr [rsp + 0x48], rsi
0000000142cde273  48897c2450           mov      qword ptr [rsp + 0x50], rdi
0000000142cde278  33ff                 xor      edi, edi
0000000142cde27a  4c89742458           mov      qword ptr [rsp + 0x58], r14
0000000142cde27f  8bf7                 mov      esi, edi
0000000142cde281  4c8bf0               mov      r14, rax
0000000142cde284  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142cde289  0f1f8000000000       nop      dword ptr [rax]
0000000142cde290  488b5d18             mov      rbx, qword ptr [rbp + 0x18]
0000000142cde294  488b5c1e34           mov      rbx, qword ptr [rsi + rbx + 0x34]
0000000142cde299  488bcb               mov      rcx, rbx
0000000142cde29c  e87f66fdff           call     0x142cb4920
0000000142cde2a1  84c0                 test     al, al
0000000142cde2a3  7549                 jne      0x142cde2ee
0000000142cde2a5  0f10b590000000       movups   xmm6, xmmword ptr [rbp + 0x90]
0000000142cde2ac  488bcb               mov      rcx, rbx
0000000142cde2af  e8bc64fdff           call     0x142cb4770
0000000142cde2b4  0f109d30010000       movups   xmm3, xmmword ptr [rbp + 0x130]
0000000142cde2bb  0f58c6               addps    xmm0, xmm6
0000000142cde2be  0f28d3               movaps   xmm2, xmm3
0000000142cde2c1  0fc6dbff             shufps   xmm3, xmm3, 0xff
0000000142cde2c5  0f59d0               mulps    xmm2, xmm0
0000000142cde2c8  0f28ca               movaps   xmm1, xmm2
0000000142cde2cb  0fc6ca99             shufps   xmm1, xmm2, 0x99
0000000142cde2cf  f30f58d1             addss    xmm2, xmm1
0000000142cde2d3  0f28c1               movaps   xmm0, xmm1
0000000142cde2d6  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142cde2da  f30f58d0             addss    xmm2, xmm0
0000000142cde2de  0fc6d200             shufps   xmm2, xmm2, 0
0000000142cde2e2  0fc2da01             cmpltps  xmm3, xmm2
0000000142cde2e6  0f50c3               movmskps eax, xmm3
0000000142cde2e9  83f80f               cmp      eax, 0xf
0000000142cde2ec  740e                 je       0x142cde2fc
0000000142cde2ee  48ffc7               inc      rdi
0000000142cde2f1  4883c640             add      rsi, 0x40
0000000142cde2f5  493bfe               cmp      rdi, r14
0000000142cde2f8  7c96                 jl       0x142cde290
0000000142cde2fa  eb07                 jmp      0x142cde303
0000000142cde2fc  c6852001000001       mov      byte ptr [rbp + 0x120], 1
0000000142cde303  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142cde308  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142cde30d  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cde312  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cde317  488b9d40010000       mov      rbx, qword ptr [rbp + 0x140]
0000000142cde31e  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142cde323  4885db               test     rbx, rbx
0000000142cde326  7414                 je       0x142cde33c
0000000142cde328  488bcb               mov      rcx, rbx
0000000142cde32b  e810ffffff           call     0x142cde240
0000000142cde330  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cde337  4885db               test     rbx, rbx
0000000142cde33a  75ec                 jne      0x142cde328
0000000142cde33c  4883c430             add      rsp, 0x30
0000000142cde340  5b                   pop      rbx
0000000142cde341  c3                   ret      
