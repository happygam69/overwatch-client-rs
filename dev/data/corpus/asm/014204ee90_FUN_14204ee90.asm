; 0x14204ee90..0x14204ef11 linear .pdata disassembly
000000014204ee90  4053                 push     rbx
000000014204ee92  4883ec50             sub      rsp, 0x50
000000014204ee96  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204ee9a  0f57c0               xorps    xmm0, xmm0
000000014204ee9d  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
000000014204eea2  488bd9               mov      rbx, rcx
000000014204eea5  0f57f6               xorps    xmm6, xmm6
000000014204eea8  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
000000014204eead  0f28f8               movaps   xmm7, xmm0
000000014204eeb0  440f29442420         movaps   xmmword ptr [rsp + 0x20], xmm8
000000014204eeb6  f30f100526bcf200     movss    xmm0, dword ptr [rip + 0xf2bc26]
000000014204eebe  f30f10f1             movss    xmm6, xmm1
000000014204eec2  440f28c0             movaps   xmm8, xmm0
000000014204eec6  0f28c1               movaps   xmm0, xmm1
000000014204eec9  f3410f5df0           minss    xmm6, xmm8
000000014204eece  f30f5ff7             maxss    xmm6, xmm7
000000014204eed2  0f2eb0c0000000       ucomiss  xmm6, dword ptr [rax + 0xc0]
000000014204eed9  7420                 je       0x14204eefb
000000014204eedb  e810450000           call     0x1420533f0
000000014204eee0  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204eee4  0f28c6               movaps   xmm0, xmm6
000000014204eee7  0f28c8               movaps   xmm1, xmm0
000000014204eeea  f3410f5dc8           minss    xmm1, xmm8
000000014204eeef  f30f5fcf             maxss    xmm1, xmm7
000000014204eef3  f30f1188c0000000     movss    dword ptr [rax + 0xc0], xmm1
000000014204eefb  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
000000014204ef00  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
000000014204ef05  440f28442420         movaps   xmm8, xmmword ptr [rsp + 0x20]
000000014204ef0b  4883c450             add      rsp, 0x50
000000014204ef0f  5b                   pop      rbx
000000014204ef10  c3                   ret      
