; 0x14204efc0..0x14204effa linear .pdata disassembly
000000014204efc0  4053                 push     rbx
000000014204efc2  4883ec30             sub      rsp, 0x30
000000014204efc6  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204efca  488bd9               mov      rbx, rcx
000000014204efcd  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204efd2  0f28f1               movaps   xmm6, xmm1
000000014204efd5  0f2eb094000000       ucomiss  xmm6, dword ptr [rax + 0x94]
000000014204efdc  7411                 je       0x14204efef
000000014204efde  e80d440000           call     0x1420533f0
000000014204efe3  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204efe7  f30f11b094000000     movss    dword ptr [rax + 0x94], xmm6
000000014204efef  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204eff4  4883c430             add      rsp, 0x30
000000014204eff8  5b                   pop      rbx
000000014204eff9  c3                   ret      
