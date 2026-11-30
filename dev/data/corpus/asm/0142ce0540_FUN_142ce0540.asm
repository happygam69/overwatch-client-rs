; 0x142ce0540..0x142ce073d linear .pdata disassembly
0000000142ce0540  4053                 push     rbx
0000000142ce0542  4883ec30             sub      rsp, 0x30
0000000142ce0546  6683b9fa00000000     cmp      word ptr [rcx + 0xfa], 0
0000000142ce054e  488bd9               mov      rbx, rcx
0000000142ce0551  4c0fbf99ea000000     movsx    r11, word ptr [rcx + 0xea]
0000000142ce0559  0fbf81e4000000       movsx    eax, word ptr [rcx + 0xe4]
0000000142ce0560  0f8e96010000         jle      0x142ce06fc
0000000142ce0566  443bd8               cmp      r11d, eax
0000000142ce0569  0f8dc8010000         jge      0x142ce0737
0000000142ce056f  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142ce0574  4a8d34dd00000000     lea      rsi, [r11*8]
0000000142ce057c  48897c2448           mov      qword ptr [rsp + 0x48], rdi
0000000142ce0581  498bfb               mov      rdi, r11
0000000142ce0584  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
0000000142ce0589  0f297c2410           movaps   xmmword ptr [rsp + 0x10], xmm7
0000000142ce058e  440f290424           movaps   xmmword ptr [rsp], xmm8
0000000142ce0593  48c1e704             shl      rdi, 4
0000000142ce0597  660f1f840000000000   nop      word ptr [rax + rax]
0000000142ce05a0  488b9378010000       mov      rdx, qword ptr [rbx + 0x178]
0000000142ce05a7  41ffc3               inc      r11d
0000000142ce05aa  488b4358             mov      rax, qword ptr [rbx + 0x58]
0000000142ce05ae  488b4b60             mov      rcx, qword ptr [rbx + 0x60]
0000000142ce05b2  4803ce               add      rcx, rsi
0000000142ce05b5  4883c608             add      rsi, 8
0000000142ce05b9  440f100407           movups   xmm8, xmmword ptr [rdi + rax]
0000000142ce05be  488b03               mov      rax, qword ptr [rbx]
0000000142ce05c1  4c0fbf01             movsx    r8, word ptr [rcx]
0000000142ce05c5  4c0fbf4902           movsx    r9, word ptr [rcx + 2]
0000000142ce05ca  4c0fbf5104           movsx    r10, word ptr [rcx + 4]
0000000142ce05cf  0f103c07             movups   xmm7, xmmword ptr [rdi + rax]
0000000142ce05d3  480fbf4906           movsx    rcx, word ptr [rcx + 6]
0000000142ce05d8  0f28ef               movaps   xmm5, xmm7
0000000142ce05db  488b8348010000       mov      rax, qword ptr [rbx + 0x148]
0000000142ce05e2  0f28e7               movaps   xmm4, xmm7
0000000142ce05e5  0fc6efaa             shufps   xmm5, xmm7, 0xaa
0000000142ce05e9  0fc6e755             shufps   xmm4, xmm7, 0x55
0000000142ce05ed  0f28cd               movaps   xmm1, xmm5
0000000142ce05f0  0fc6ff00             shufps   xmm7, xmm7, 0
0000000142ce05f4  0f28c4               movaps   xmm0, xmm4
0000000142ce05f7  0f28f7               movaps   xmm6, xmm7
0000000142ce05fa  49c1e006             shl      r8, 6
0000000142ce05fe  0f28d7               movaps   xmm2, xmm7
0000000142ce0601  49c1e106             shl      r9, 6
0000000142ce0605  4c03c2               add      r8, rdx
0000000142ce0608  49c1e206             shl      r10, 6
0000000142ce060c  0f28df               movaps   xmm3, xmm7
0000000142ce060f  48c1e106             shl      rcx, 6
0000000142ce0613  4c03ca               add      r9, rdx
0000000142ce0616  4c03d2               add      r10, rdx
0000000142ce0619  4803ca               add      rcx, rdx
0000000142ce061c  410f594010           mulps    xmm0, xmmword ptr [r8 + 0x10]
0000000142ce0621  410f5930             mulps    xmm6, xmmword ptr [r8]
0000000142ce0625  410f594820           mulps    xmm1, xmmword ptr [r8 + 0x20]
0000000142ce062a  410f5911             mulps    xmm2, xmmword ptr [r9]
0000000142ce062e  410f587030           addps    xmm6, xmmword ptr [r8 + 0x30]
0000000142ce0633  410f591a             mulps    xmm3, xmmword ptr [r10]
0000000142ce0637  0f5939               mulps    xmm7, xmmword ptr [rcx]
0000000142ce063a  410f585130           addps    xmm2, xmmword ptr [r9 + 0x30]
0000000142ce063f  410f585a30           addps    xmm3, xmmword ptr [r10 + 0x30]
0000000142ce0644  0f58f0               addps    xmm6, xmm0
0000000142ce0647  410f28c0             movaps   xmm0, xmm8
0000000142ce064b  0f587930             addps    xmm7, xmmword ptr [rcx + 0x30]
0000000142ce064f  410fc6c000           shufps   xmm0, xmm8, 0
0000000142ce0654  0f58f1               addps    xmm6, xmm1
0000000142ce0657  0f28cd               movaps   xmm1, xmm5
0000000142ce065a  410f594920           mulps    xmm1, xmmword ptr [r9 + 0x20]
0000000142ce065f  0f59f0               mulps    xmm6, xmm0
0000000142ce0662  0f28c4               movaps   xmm0, xmm4
0000000142ce0665  410f594110           mulps    xmm0, xmmword ptr [r9 + 0x10]
0000000142ce066a  0f58358f432a00       addps    xmm6, xmmword ptr [rip + 0x2a438f]
0000000142ce0671  0f58d0               addps    xmm2, xmm0
0000000142ce0674  410f28c0             movaps   xmm0, xmm8
0000000142ce0678  410fc6c055           shufps   xmm0, xmm8, 0x55
0000000142ce067d  0f58d1               addps    xmm2, xmm1
0000000142ce0680  0f28cd               movaps   xmm1, xmm5
0000000142ce0683  410f594a20           mulps    xmm1, xmmword ptr [r10 + 0x20]
0000000142ce0688  0f596920             mulps    xmm5, xmmword ptr [rcx + 0x20]
0000000142ce068c  0f59d0               mulps    xmm2, xmm0
0000000142ce068f  0f28c4               movaps   xmm0, xmm4
0000000142ce0692  410f594210           mulps    xmm0, xmmword ptr [r10 + 0x10]
0000000142ce0697  0f596110             mulps    xmm4, xmmword ptr [rcx + 0x10]
0000000142ce069b  0f58f2               addps    xmm6, xmm2
0000000142ce069e  0f58d8               addps    xmm3, xmm0
0000000142ce06a1  410f28c0             movaps   xmm0, xmm8
0000000142ce06a5  410fc6c0aa           shufps   xmm0, xmm8, 0xaa
0000000142ce06aa  0f58fc               addps    xmm7, xmm4
0000000142ce06ad  450fc6c0ff           shufps   xmm8, xmm8, 0xff
0000000142ce06b2  0f58d9               addps    xmm3, xmm1
0000000142ce06b5  0f58fd               addps    xmm7, xmm5
0000000142ce06b8  0f59d8               mulps    xmm3, xmm0
0000000142ce06bb  410f59f8             mulps    xmm7, xmm8
0000000142ce06bf  0f58f3               addps    xmm6, xmm3
0000000142ce06c2  0f58f7               addps    xmm6, xmm7
0000000142ce06c5  0f113407             movups   xmmword ptr [rdi + rax], xmm6
0000000142ce06c9  4883c710             add      rdi, 0x10
0000000142ce06cd  0fbf83e4000000       movsx    eax, word ptr [rbx + 0xe4]
0000000142ce06d4  443bd8               cmp      r11d, eax
0000000142ce06d7  0f8cc3feffff         jl       0x142ce05a0
0000000142ce06dd  440f280424           movaps   xmm8, xmmword ptr [rsp]
0000000142ce06e2  0f287c2410           movaps   xmm7, xmmword ptr [rsp + 0x10]
0000000142ce06e7  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
0000000142ce06ec  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000142ce06f1  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142ce06f6  4883c430             add      rsp, 0x30
0000000142ce06fa  5b                   pop      rbx
0000000142ce06fb  c3                   ret      
0000000142ce06fc  443bd8               cmp      r11d, eax
0000000142ce06ff  7d36                 jge      0x142ce0737
0000000142ce0701  498bc3               mov      rax, r11
0000000142ce0704  48c1e004             shl      rax, 4
0000000142ce0708  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ce0710  488b0b               mov      rcx, qword ptr [rbx]
0000000142ce0713  488d4010             lea      rax, [rax + 0x10]
0000000142ce0717  488b9348010000       mov      rdx, qword ptr [rbx + 0x148]
0000000142ce071e  41ffc3               inc      r11d
0000000142ce0721  0f104408f0           movups   xmm0, xmmword ptr [rax + rcx - 0x10]
0000000142ce0726  0f114410f0           movups   xmmword ptr [rax + rdx - 0x10], xmm0
0000000142ce072b  0fbf8be4000000       movsx    ecx, word ptr [rbx + 0xe4]
0000000142ce0732  443bd9               cmp      r11d, ecx
0000000142ce0735  7cd9                 jl       0x142ce0710
0000000142ce0737  4883c430             add      rsp, 0x30
0000000142ce073b  5b                   pop      rbx
0000000142ce073c  c3                   ret      
