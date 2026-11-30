; 0x142cec0d0..0x142cec0eb linear .pdata disassembly
0000000142cec0d0  4883ec38             sub      rsp, 0x38
0000000142cec0d4  0f1002               movups   xmm0, xmmword ptr [rdx]
0000000142cec0d7  488d542420           lea      rdx, [rsp + 0x20]
0000000142cec0dc  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cec0e1  e87a3fffff           call     0x142ce0060
0000000142cec0e6  4883c438             add      rsp, 0x38
0000000142cec0ea  c3                   ret      
