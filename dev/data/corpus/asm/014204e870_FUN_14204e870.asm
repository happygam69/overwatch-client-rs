; 0x14204e870..0x14204e8aa linear .pdata disassembly
000000014204e870  4053                 push     rbx
000000014204e872  4883ec30             sub      rsp, 0x30
000000014204e876  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204e87a  488bd9               mov      rbx, rcx
000000014204e87d  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204e882  0f28f1               movaps   xmm6, xmm1
000000014204e885  0f2eb0b0000000       ucomiss  xmm6, dword ptr [rax + 0xb0]
000000014204e88c  7411                 je       0x14204e89f
000000014204e88e  e85d4b0000           call     0x1420533f0
000000014204e893  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204e897  f30f11b0b0000000     movss    dword ptr [rax + 0xb0], xmm6
000000014204e89f  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204e8a4  4883c430             add      rsp, 0x30
000000014204e8a8  5b                   pop      rbx
000000014204e8a9  c3                   ret      
