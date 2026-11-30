; 0x14204e0c0..0x14204e15a linear .pdata disassembly
000000014204e0c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
000000014204e0c5  57                   push     rdi
000000014204e0c6  4883ec20             sub      rsp, 0x20
000000014204e0ca  488b5920             mov      rbx, qword ptr [rcx + 0x20]
000000014204e0ce  488bf9               mov      rdi, rcx
000000014204e0d1  4885db               test     rbx, rbx
000000014204e0d4  7479                 je       0x14204e14f
000000014204e0d6  4889742430           mov      qword ptr [rsp + 0x30], rsi
000000014204e0db  0f57d2               xorps    xmm2, xmm2
000000014204e0de  48637368             movsxd   rsi, dword ptr [rbx + 0x68]
000000014204e0e2  85f6                 test     esi, esi
000000014204e0e4  7e5c                 jle      0x14204e142
000000014204e0e6  4c635a08             movsxd   r11, dword ptr [rdx + 8]
000000014204e0ea  4d85db               test     r11, r11
000000014204e0ed  7e42                 jle      0x14204e131
000000014204e0ef  4c8b02               mov      r8, qword ptr [rdx]
000000014204e0f2  4d8b08               mov      r9, qword ptr [r8]
000000014204e0f5  33d2                 xor      edx, edx
000000014204e0f7  488b4360             mov      rax, qword ptr [rbx + 0x60]
000000014204e0fb  33c9                 xor      ecx, ecx
000000014204e0fd  0f1f00               nop      dword ptr [rax]
000000014204e100  4c3908               cmp      qword ptr [rax], r9
000000014204e103  7410                 je       0x14204e115
000000014204e105  ffc2                 inc      edx
000000014204e107  48ffc1               inc      rcx
000000014204e10a  4883c008             add      rax, 8
000000014204e10e  483bce               cmp      rcx, rsi
000000014204e111  7ced                 jl       0x14204e100
000000014204e113  eb12                 jmp      0x14204e127
000000014204e115  83faff               cmp      edx, -1
000000014204e118  740d                 je       0x14204e127
000000014204e11a  f3410f104008         movss    xmm0, dword ptr [r8 + 8]
000000014204e120  f30f5fc2             maxss    xmm0, xmm2
000000014204e124  0f28d0               movaps   xmm2, xmm0
000000014204e127  4983c010             add      r8, 0x10
000000014204e12b  4983eb01             sub      r11, 1
000000014204e12f  75c1                 jne      0x14204e0f2
000000014204e131  f30f100dabc9f200     movss    xmm1, dword ptr [rip + 0xf2c9ab]
000000014204e139  488bcf               mov      rcx, rdi
000000014204e13c  f30f5cca             subss    xmm1, xmm2
000000014204e140  eb03                 jmp      0x14204e145
000000014204e142  0f57c9               xorps    xmm1, xmm1
000000014204e145  e886160000           call     0x14204f7d0
000000014204e14a  488b742430           mov      rsi, qword ptr [rsp + 0x30]
000000014204e14f  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
000000014204e154  4883c420             add      rsp, 0x20
000000014204e158  5f                   pop      rdi
000000014204e159  c3                   ret      
