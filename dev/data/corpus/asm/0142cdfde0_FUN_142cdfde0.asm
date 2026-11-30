; 0x142cdfde0..0x142cdfe30 linear .pdata disassembly
0000000142cdfde0  4053                 push     rbx
0000000142cdfde2  4883ec40             sub      rsp, 0x40
0000000142cdfde6  4883b94801000000     cmp      qword ptr [rcx + 0x148], 0
0000000142cdfdee  488bd9               mov      rbx, rcx
0000000142cdfdf1  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
0000000142cdfdf6  0f28f1               movaps   xmm6, xmm1
0000000142cdfdf9  752a                 jne      0x142cdfe25
0000000142cdfdfb  e8e0e3ffff           call     0x142cde1e0
0000000142cdfe00  84c0                 test     al, al
0000000142cdfe02  7421                 je       0x142cdfe25
0000000142cdfe04  448b4b0c             mov      r9d, dword ptr [rbx + 0xc]
0000000142cdfe08  0f28ce               movaps   xmm1, xmm6
0000000142cdfe0b  448b4308             mov      r8d, dword ptr [rbx + 8]
0000000142cdfe0f  0fb74b58             movzx    ecx, word ptr [rbx + 0x58]
0000000142cdfe13  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000142cdfe18  e8934dfeff           call     0x142cc4bb0
0000000142cdfe1d  488bcb               mov      rcx, rbx
0000000142cdfe20  e81be4ffff           call     0x142cde240
0000000142cdfe25  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142cdfe2a  4883c440             add      rsp, 0x40
0000000142cdfe2e  5b                   pop      rbx
0000000142cdfe2f  c3                   ret      
