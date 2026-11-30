; 0x14204e7f0..0x14204e82a linear .pdata disassembly
000000014204e7f0  4053                 push     rbx
000000014204e7f2  4883ec30             sub      rsp, 0x30
000000014204e7f6  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204e7fa  488bd9               mov      rbx, rcx
000000014204e7fd  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204e802  0f28f1               movaps   xmm6, xmm1
000000014204e805  0f2eb090000000       ucomiss  xmm6, dword ptr [rax + 0x90]
000000014204e80c  7411                 je       0x14204e81f
000000014204e80e  e8dd4b0000           call     0x1420533f0
000000014204e813  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204e817  f30f11b090000000     movss    dword ptr [rax + 0x90], xmm6
000000014204e81f  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204e824  4883c430             add      rsp, 0x30
000000014204e828  5b                   pop      rbx
000000014204e829  c3                   ret      
