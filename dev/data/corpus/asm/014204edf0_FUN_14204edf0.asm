; 0x14204edf0..0x14204ee3d linear .pdata disassembly
000000014204edf0  4053                 push     rbx
000000014204edf2  4883ec30             sub      rsp, 0x30
000000014204edf6  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204edfa  0f57c0               xorps    xmm0, xmm0
000000014204edfd  0f29742420           movaps   xmmword ptr [rsp + 0x20], xmm6
000000014204ee02  488bd9               mov      rbx, rcx
000000014204ee05  0f57f6               xorps    xmm6, xmm6
000000014204ee08  f30f10f1             movss    xmm6, xmm1
000000014204ee0c  f30f5d35d0bcf200     minss    xmm6, dword ptr [rip + 0xf2bcd0]
000000014204ee14  f30f5ff0             maxss    xmm6, xmm0
000000014204ee18  0f2eb0b8000000       ucomiss  xmm6, dword ptr [rax + 0xb8]
000000014204ee1f  7411                 je       0x14204ee32
000000014204ee21  e8ca450000           call     0x1420533f0
000000014204ee26  488b4320             mov      rax, qword ptr [rbx + 0x20]
000000014204ee2a  f30f11b0b8000000     movss    dword ptr [rax + 0xb8], xmm6
000000014204ee32  0f28742420           movaps   xmm6, xmmword ptr [rsp + 0x20]
000000014204ee37  4883c430             add      rsp, 0x30
000000014204ee3b  5b                   pop      rbx
000000014204ee3c  c3                   ret      
