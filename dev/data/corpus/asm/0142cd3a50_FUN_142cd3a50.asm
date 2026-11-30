; 0x142cd3a50..0x142cd3b03 linear .pdata disassembly
0000000142cd3a50  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cd3a55  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cd3a5a  57                   push     rdi
0000000142cd3a5b  8b6934               mov      ebp, dword ptr [rcx + 0x34]
0000000142cd3a5e  4533c9               xor      r9d, r9d
0000000142cd3a61  f30f101def532e00     movss    xmm3, dword ptr [rip + 0x2e53ef]
0000000142cd3a69  458bd8               mov      r11d, r8d
0000000142cd3a6c  488bf9               mov      rdi, rcx
0000000142cd3a6f  beffffffff           mov      esi, 0xffffffff
0000000142cd3a74  85ed                 test     ebp, ebp
0000000142cd3a76  7e7d                 jle      0x142cd3af5
0000000142cd3a78  0f1022               movups   xmm4, xmmword ptr [rdx]
0000000142cd3a7b  458bd1               mov      r10d, r9d
0000000142cd3a7e  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cd3a83  488b5918             mov      rbx, qword ptr [rcx + 0x18]
0000000142cd3a87  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cd3a90  0f28cc               movaps   xmm1, xmm4
0000000142cd3a93  0f590b               mulps    xmm1, xmmword ptr [rbx]
0000000142cd3a96  0f28d1               movaps   xmm2, xmm1
0000000142cd3a99  0f28c1               movaps   xmm0, xmm1
0000000142cd3a9c  0fc6d155             shufps   xmm2, xmm1, 0x55
0000000142cd3aa0  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cd3aa4  0f58d0               addps    xmm2, xmm0
0000000142cd3aa7  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd3aab  0f58d1               addps    xmm2, xmm1
0000000142cd3aae  0f2fd3               comiss   xmm2, xmm3
0000000142cd3ab1  762e                 jbe      0x142cd3ae1
0000000142cd3ab3  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000142cd3ab7  488b5728             mov      rdx, qword ptr [rdi + 0x28]
0000000142cd3abb  460fb60410           movzx    r8d, byte ptr [rax + r10]
0000000142cd3ac0  418bc0               mov      eax, r8d
0000000142cd3ac3  8bc8                 mov      ecx, eax
0000000142cd3ac5  0fb6448a01           movzx    eax, byte ptr [rdx + rcx*4 + 1]
0000000142cd3aca  413bc3               cmp      eax, r11d
0000000142cd3acd  740c                 je       0x142cd3adb
0000000142cd3acf  0fb6448a03           movzx    eax, byte ptr [rdx + rcx*4 + 3]
0000000142cd3ad4  413bc0               cmp      eax, r8d
0000000142cd3ad7  75ea                 jne      0x142cd3ac3
0000000142cd3ad9  eb06                 jmp      0x142cd3ae1
0000000142cd3adb  0f28da               movaps   xmm3, xmm2
0000000142cd3ade  418bf1               mov      esi, r9d
0000000142cd3ae1  41ffc1               inc      r9d
0000000142cd3ae4  49ffc2               inc      r10
0000000142cd3ae7  4883c310             add      rbx, 0x10
0000000142cd3aeb  443bcd               cmp      r9d, ebp
0000000142cd3aee  7ca0                 jl       0x142cd3a90
0000000142cd3af0  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
0000000142cd3af5  488b6c2418           mov      rbp, qword ptr [rsp + 0x18]
0000000142cd3afa  8bc6                 mov      eax, esi
0000000142cd3afc  488b742420           mov      rsi, qword ptr [rsp + 0x20]
0000000142cd3b01  5f                   pop      rdi
0000000142cd3b02  c3                   ret      
