; 0x140cbaad0..0x140cbab20 linear .pdata disassembly
0000000140cbaad0  4053                 push     rbx
0000000140cbaad2  4883ec20             sub      rsp, 0x20
0000000140cbaad6  f781d01000000c008000 test     dword ptr [rcx + 0x10d0], 0x80000c
0000000140cbaae0  488bd9               mov      rbx, rcx
0000000140cbaae3  7505                 jne      0x140cbaaea
0000000140cbaae5  e836e6feff           call     0x140ca9120
0000000140cbaaea  8b05f8d54c03         mov      eax, dword ptr [rip + 0x34cd5f8]
0000000140cbaaf0  4c8d442430           lea      r8, [rsp + 0x30]
0000000140cbaaf5  488d542438           lea      rdx, [rsp + 0x38]
0000000140cbaafa  89442438             mov      dword ptr [rsp + 0x38], eax
0000000140cbaafe  488bcb               mov      rcx, rbx
0000000140cbab01  c744243000000000     mov      dword ptr [rsp + 0x30], 0
0000000140cbab09  e8d2030000           call     0x140cbaee0
0000000140cbab0e  8b83e4000000         mov      eax, dword ptr [rbx + 0xe4]
0000000140cbab14  8983e0100000         mov      dword ptr [rbx + 0x10e0], eax
0000000140cbab1a  4883c420             add      rsp, 0x20
0000000140cbab1e  5b                   pop      rbx
0000000140cbab1f  c3                   ret      
