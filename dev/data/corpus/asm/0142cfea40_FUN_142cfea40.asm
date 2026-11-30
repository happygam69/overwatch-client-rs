; 0x142cfea40..0x142cfea6e linear .pdata disassembly
0000000142cfea40  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000142cfea45  4c89442418           mov      qword ptr [rsp + 0x18], r8
0000000142cfea4a  4c894c2420           mov      qword ptr [rsp + 0x20], r9
0000000142cfea4f  4883ec28             sub      rsp, 0x28
0000000142cfea53  488b89b80c0000       mov      rcx, qword ptr [rcx + 0xcb8]
0000000142cfea5a  4885c9               test     rcx, rcx
0000000142cfea5d  740a                 je       0x142cfea69
0000000142cfea5f  4c8d442440           lea      r8, [rsp + 0x40]
0000000142cfea64  e8278c99ff           call     0x142697690
0000000142cfea69  4883c428             add      rsp, 0x28
0000000142cfea6d  c3                   ret      
