; 0x142cdfb40..0x142cdfb5c linear .pdata disassembly
0000000142cdfb40  4883ec28             sub      rsp, 0x28
0000000142cdfb44  4c8bc2               mov      r8, rdx
0000000142cdfb47  0f28da               movaps   xmm3, xmm2
0000000142cdfb4a  488d542448           lea      rdx, [rsp + 0x48]
0000000142cdfb4f  e85cebffff           call     0x142cde6b0
0000000142cdfb54  488b00               mov      rax, qword ptr [rax]
0000000142cdfb57  4883c428             add      rsp, 0x28
0000000142cdfb5b  c3                   ret      
