; 0x14204def0..0x14204df41 linear .pdata disassembly
000000014204def0  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204def5  57                   push     rdi
000000014204def6  4883ec20             sub      rsp, 0x20
000000014204defa  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204defe  488bd9               mov      rbx, rcx
000000014204df01  0fb6fa               movzx    edi, dl
000000014204df04  448b80c8000000       mov      r8d, dword ptr [rax + 0xc8]
000000014204df0b  41c1e80d             shr      r8d, 0xd
000000014204df0f  4180e001             and      r8b, 1
000000014204df13  443ac7               cmp      r8b, dil
000000014204df16  741e                 je       0x14204df36
000000014204df18  e8d3540000           call     0x1420533f0
000000014204df1d  488b4b20             mov      rcx, qword ptr [rbx + 0x20]
000000014204df21  8bc7                 mov      eax, edi
000000014204df23  c1e00d               shl      eax, 0xd
000000014204df26  81a1c8000000ffdfffff and      dword ptr [rcx + 0xc8], 0xffffdfff
000000014204df30  0981c8000000         or       dword ptr [rcx + 0xc8], eax
000000014204df36  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204df3b  4883c420             add      rsp, 0x20
000000014204df3f  5f                   pop      rdi
000000014204df40  c3                   ret      
