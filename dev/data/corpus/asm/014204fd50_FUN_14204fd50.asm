; 0x14204fd50..0x14204fd99 linear .pdata disassembly
000000014204fd50  4053                 push     rbx
000000014204fd52  4883ec30             sub      rsp, 0x30
000000014204fd56  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204fd5a  488bd9               mov      rbx, rcx
000000014204fd5d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204fd62  0f28f1               movaps   xmm6, xmm1
000000014204fd65  0f2eb0a0000000       ucomiss  xmm6, dword ptr [rax + 0xa0]
000000014204fd6c  7420                 je       0x14204fd8e
000000014204fd6e  e87d360000           call     0x1420533f0
000000014204fd73  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204fd77  0f57d2               xorps    xmm2, xmm2
000000014204fd7a  f30f10d6             movss    xmm2, xmm6
000000014204fd7e  f30f5f158253f300     maxss    xmm2, dword ptr [rip + 0xf35382]
000000014204fd86  f30f1190a0000000     movss    dword ptr [rax + 0xa0], xmm2
000000014204fd8e  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204fd93  4883c430             add      rsp, 0x30
000000014204fd97  5b                   pop      rbx
000000014204fd98  c3                   ret      
