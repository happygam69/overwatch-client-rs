; 0x14204ed90..0x14204edec linear .pdata disassembly
000000014204ed90  4053                 push     rbx
000000014204ed92  4883ec40             sub      rsp, 0x40
000000014204ed96  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204ed9a  0f57c0               xorps    xmm0, xmm0
000000014204ed9d  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
000000014204eda2  488bd9               mov      rbx, rcx
000000014204eda5  0f57f6               xorps    xmm6, xmm6
000000014204eda8  0f297c2420           movaps   xmmword ptr [rsp + 0x20], xmm7
000000014204edad  0f28f8               movaps   xmm7, xmm0
000000014204edb0  f30f10f1             movss    xmm6, xmm1
000000014204edb4  f30f5ff7             maxss    xmm6, xmm7
000000014204edb8  0f28c1               movaps   xmm0, xmm1
000000014204edbb  0f2eb0bc000000       ucomiss  xmm6, dword ptr [rax + 0xbc]
000000014204edc2  7418                 je       0x14204eddc
000000014204edc4  e827460000           call     0x1420533f0
000000014204edc9  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204edcd  0f28c6               movaps   xmm0, xmm6
000000014204edd0  f30f5fc7             maxss    xmm0, xmm7
000000014204edd4  f30f1180bc000000     movss    dword ptr [rax + 0xbc], xmm0
000000014204eddc  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
000000014204ede1  0f287c2420           movaps   xmm7, xmmword ptr [rsp + 0x20]
000000014204ede6  4883c440             add      rsp, 0x40
000000014204edea  5b                   pop      rbx
000000014204edeb  c3                   ret      
