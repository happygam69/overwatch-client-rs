; 0x140653490..0x14065356f linear .pdata disassembly
0000000140653490  4885d2               test     rdx, rdx
0000000140653493  0f84d5000000         je       0x14065356e
0000000140653499  56                   push     rsi
000000014065349a  4883ec20             sub      rsp, 0x20
000000014065349e  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001406534a3  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
00000001406534ad  488bf2               mov      rsi, rdx
00000001406534b0  48896c2440           mov      qword ptr [rsp + 0x40], rbp
00000001406534b5  48897c2448           mov      qword ptr [rsp + 0x48], rdi
00000001406534ba  488d15af765203       lea      rdx, [rip + 0x35276af]
00000001406534c1  488b79f0             mov      rdi, qword ptr [rcx - 0x10]
00000001406534c5  4803f8               add      rdi, rax
00000001406534c8  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
00000001406534d2  4833f8               xor      rdi, rax
00000001406534d5  488bcf               mov      rcx, rdi
00000001406534d8  488b07               mov      rax, qword ptr [rdi]
00000001406534db  ff5008               call     qword ptr [rax + 8]
00000001406534de  33ed                 xor      ebp, ebp
00000001406534e0  488d4c2438           lea      rcx, [rsp + 0x38]
00000001406534e5  84c0                 test     al, al
00000001406534e7  8bdd                 mov      ebx, ebp
00000001406534e9  480f45df             cmovne   rbx, rdi
00000001406534ed  e8be311800           call     0x1407d66b0
00000001406534f2  488b9360010000       mov      rdx, qword ptr [rbx + 0x160]
00000001406534f9  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140653503  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000140653508  4803d1               add      rdx, rcx
000000014065350b  48c1ca1f             ror      rdx, 0x1f
000000014065350f  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
0000000140653519  4833d1               xor      rdx, rcx
000000014065351c  0fb608               movzx    ecx, byte ptr [rax]
000000014065351f  48c1ca29             ror      rdx, 0x29
0000000140653523  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
000000014065352d  4803c2               add      rax, rdx
0000000140653530  488b0cc8             mov      rcx, qword ptr [rax + rcx*8]
0000000140653534  488b4118             mov      rax, qword ptr [rcx + 0x18]
0000000140653538  4885c0               test     rax, rax
000000014065353b  488d9850010000       lea      rbx, [rax + 0x150]
0000000140653542  480f44dd             cmove    rbx, rbp
0000000140653546  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
000000014065354b  4885db               test     rbx, rbx
000000014065354e  7414                 je       0x140653564
0000000140653550  488bce               mov      rcx, rsi
0000000140653553  e82872efff           call     0x14054a780
0000000140653558  488bd0               mov      rdx, rax
000000014065355b  488d4b18             lea      rcx, [rbx + 0x18]
000000014065355f  e8dc301800           call     0x1407d6640
0000000140653564  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140653569  4883c420             add      rsp, 0x20
000000014065356d  5e                   pop      rsi
000000014065356e  c3                   ret      
