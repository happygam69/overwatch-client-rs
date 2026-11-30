; 0x14204e8b0..0x14204e8ea linear .pdata disassembly
000000014204e8b0  4053                 push     rbx
000000014204e8b2  4883ec30             sub      rsp, 0x30
000000014204e8b6  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204e8ba  488bd9               mov      rbx, rcx
000000014204e8bd  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204e8c2  0f28f1               movaps   xmm6, xmm1
000000014204e8c5  0f2eb0b4000000       ucomiss  xmm6, dword ptr [rax + 0xb4]
000000014204e8cc  7411                 je       0x14204e8df
000000014204e8ce  e81d4b0000           call     0x1420533f0
000000014204e8d3  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204e8d7  f30f11b0b4000000     movss    dword ptr [rax + 0xb4], xmm6
000000014204e8df  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204e8e4  4883c430             add      rsp, 0x30
000000014204e8e8  5b                   pop      rbx
000000014204e8e9  c3                   ret      
