; 0x14204df50..0x14204e0b1 linear .pdata disassembly
000000014204df50  48896c2420           mov      qword ptr [rsp + 0x20], rbp
000000014204df55  4156                 push     r14
000000014204df57  4883ec30             sub      rsp, 0x30
000000014204df5b  488b8250020000       mov      rax, qword ptr [rdx + 0x250]
000000014204df62  4c8bf2               mov      r14, rdx
000000014204df65  488be9               mov      rbp, rcx
000000014204df68  4c8b80a8060000       mov      r8, qword ptr [rax + 0x6a8]
000000014204df6f  48b83c5c868c8656be4b movabs   rax, 0x4bbe56868c865c3c
000000014204df79  4c2bc0               sub      r8, rax
000000014204df7c  48b88e000c5cd2fc064d movabs   rax, 0x4d06fcd25c0c008e
000000014204df86  4c33c0               xor      r8, rax
000000014204df89  48b86a3e573863a13a6c movabs   rax, 0x6c3aa16338573e6a
000000014204df93  4903c0               add      rax, r8
000000014204df96  0f84fe000000         je       0x14204e09a
000000014204df9c  48b90241573863a13a6c movabs   rcx, 0x6c3aa16338574102
000000014204dfa6  498b0c08             mov      rcx, qword ptr [r8 + rcx]
000000014204dfaa  4885c9               test     rcx, rcx
000000014204dfad  0f84e7000000         je       0x14204e09a
000000014204dfb3  48895c2440           mov      qword ptr [rsp + 0x40], rbx
000000014204dfb8  488d542420           lea      rdx, [rsp + 0x20]
000000014204dfbd  4889742448           mov      qword ptr [rsp + 0x48], rsi
000000014204dfc2  48c744242000000000   mov      qword ptr [rsp + 0x20], 0
000000014204dfcb  48c744242800000000   mov      qword ptr [rsp + 0x28], 0
000000014204dfd4  e8e7fa0b00           call     0x14210dac0
000000014204dfd9  488b5d08             mov      rbx, qword ptr [rbp + 8]
000000014204dfdd  4885db               test     rbx, rbx
000000014204dfe0  0f848a000000         je       0x14204e070
000000014204dfe6  48897c2450           mov      qword ptr [rsp + 0x50], rdi
000000014204dfeb  0f57d2               xorps    xmm2, xmm2
000000014204dfee  48637b68             movsxd   rdi, dword ptr [rbx + 0x68]
000000014204dff2  85ff                 test     edi, edi
000000014204dff4  7e69                 jle      0x14204e05f
000000014204dff6  8b442428             mov      eax, dword ptr [rsp + 0x28]
000000014204dffa  85c0                 test     eax, eax
000000014204dffc  7e53                 jle      0x14204e051
000000014204dffe  4c8b442420           mov      r8, qword ptr [rsp + 0x20]
000000014204e003  448bd8               mov      r11d, eax
000000014204e006  66660f1f840000000000 nop      word ptr [rax + rax]
000000014204e010  4d8b08               mov      r9, qword ptr [r8]
000000014204e013  33d2                 xor      edx, edx
000000014204e015  488b4360             mov      rax, qword ptr [rbx + 0x60]
000000014204e019  33c9                 xor      ecx, ecx
000000014204e01b  0f1f440000           nop      dword ptr [rax + rax]
000000014204e020  4c3908               cmp      qword ptr [rax], r9
000000014204e023  7410                 je       0x14204e035
000000014204e025  ffc2                 inc      edx
000000014204e027  48ffc1               inc      rcx
000000014204e02a  4883c008             add      rax, 8
000000014204e02e  483bcf               cmp      rcx, rdi
000000014204e031  7ced                 jl       0x14204e020
000000014204e033  eb12                 jmp      0x14204e047
000000014204e035  83faff               cmp      edx, -1
000000014204e038  740d                 je       0x14204e047
000000014204e03a  f3410f104008         movss    xmm0, dword ptr [r8 + 8]
000000014204e040  f30f5fc2             maxss    xmm0, xmm2
000000014204e044  0f28d0               movaps   xmm2, xmm0
000000014204e047  4983c010             add      r8, 0x10
000000014204e04b  4983eb01             sub      r11, 1
000000014204e04f  75bf                 jne      0x14204e010
000000014204e051  f30f100d8bcaf200     movss    xmm1, dword ptr [rip + 0xf2ca8b]
000000014204e059  f30f5cca             subss    xmm1, xmm2
000000014204e05d  eb03                 jmp      0x14204e062
000000014204e05f  0f57c9               xorps    xmm1, xmm1
000000014204e062  488d4de8             lea      rcx, [rbp - 0x18]
000000014204e066  e865170000           call     0x14204f7d0
000000014204e06b  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
000000014204e070  488b542420           mov      rdx, qword ptr [rsp + 0x20]
000000014204e075  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204e07a  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
000000014204e07f  4885d2               test     rdx, rdx
000000014204e082  7416                 je       0x14204e09a
000000014204e084  f744242c00000080     test     dword ptr [rsp + 0x2c], 0x80000000
000000014204e08c  750c                 jne      0x14204e09a
000000014204e08e  488d0d833c9b01       lea      rcx, [rip + 0x19b3c83]
000000014204e095  e8f6a052fe           call     0x140578190
000000014204e09a  488d4de8             lea      rcx, [rbp - 0x18]
000000014204e09e  498bd6               mov      rdx, r14
000000014204e0a1  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
000000014204e0a6  4883c430             add      rsp, 0x30
000000014204e0aa  415e                 pop      r14
000000014204e0ac  e9cf550000           jmp      0x142053680
