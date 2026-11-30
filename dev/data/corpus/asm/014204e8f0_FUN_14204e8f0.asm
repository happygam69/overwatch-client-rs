; 0x14204e8f0..0x14204e950 linear .pdata disassembly
000000014204e8f0  4053                 push     rbx
000000014204e8f2  4883ec30             sub      rsp, 0x30
000000014204e8f6  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204e8fa  488bd9               mov      rbx, rcx
000000014204e8fd  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204e902  0f28f1               movaps   xmm6, xmm1
000000014204e905  0f2eb0a4000000       ucomiss  xmm6, dword ptr [rax + 0xa4]
000000014204e90c  7437                 je       0x14204e945
000000014204e90e  e8dd4a0000           call     0x1420533f0
000000014204e913  f30f1015c9c1f200     movss    xmm2, dword ptr [rip + 0xf2c1c9]
000000014204e91b  0f57c0               xorps    xmm0, xmm0
000000014204e91e  f30f5c533c           subss    xmm2, dword ptr [rbx + 0x3c]
000000014204e923  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204e927  f30f59d6             mulss    xmm2, xmm6
000000014204e92b  0f2fd0               comiss   xmm2, xmm0
000000014204e92e  7308                 jae      0x14204e938
000000014204e930  f30f10150068f300     movss    xmm2, dword ptr [rip + 0xf36800]
000000014204e938  f30f1190a4000000     movss    dword ptr [rax + 0xa4], xmm2
000000014204e940  f30f11735c           movss    dword ptr [rbx + 0x5c], xmm6
000000014204e945  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204e94a  4883c430             add      rsp, 0x30
000000014204e94e  5b                   pop      rbx
000000014204e94f  c3                   ret      
