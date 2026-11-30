; 0x140cb67a0..0x140cb687a linear .pdata disassembly
0000000140cb67a0  4053                 push     rbx
0000000140cb67a2  4883ec40             sub      rsp, 0x40
0000000140cb67a6  4883b9d81a000000     cmp      qword ptr [rcx + 0x1ad8], 0
0000000140cb67ae  488bda               mov      rbx, rdx
0000000140cb67b1  4c8bc1               mov      r8, rcx
0000000140cb67b4  0f84ba000000         je       0x140cb6874
0000000140cb67ba  8b8198060000         mov      eax, dword ptr [rcx + 0x698]
0000000140cb67c0  83e801               sub      eax, 1
0000000140cb67c3  783d                 js       0x140cb6802
0000000140cb67c5  448b0a               mov      r9d, dword ptr [rdx]
0000000140cb67c8  4863d0               movsxd   rdx, eax
0000000140cb67cb  488d0c52             lea      rcx, [rdx + rdx*2]
0000000140cb67cf  48c1e104             shl      rcx, 4
0000000140cb67d3  49038890060000       add      rcx, qword ptr [r8 + 0x690]
0000000140cb67da  660f1f440000         nop      word ptr [rax + rax]
0000000140cb67e0  44394908             cmp      dword ptr [rcx + 8], r9d
0000000140cb67e4  750a                 jne      0x140cb67f0
0000000140cb67e6  488b4308             mov      rax, qword ptr [rbx + 8]
0000000140cb67ea  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cb67ee  740c                 je       0x140cb67fc
0000000140cb67f0  4883e930             sub      rcx, 0x30
0000000140cb67f4  4883ea01             sub      rdx, 1
0000000140cb67f8  79e6                 jns      0x140cb67e0
0000000140cb67fa  eb06                 jmp      0x140cb6802
0000000140cb67fc  8b4310               mov      eax, dword ptr [rbx + 0x10]
0000000140cb67ff  894120               mov      dword ptr [rcx + 0x20], eax
0000000140cb6802  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb6807  e87426f000           call     0x141bb8e80
0000000140cb680c  803de8c4bb0200       cmp      byte ptr [rip + 0x2bbc4e8], 0
0000000140cb6813  4c8b4308             mov      r8, qword ptr [rbx + 8]
0000000140cb6817  7440                 je       0x140cb6859
0000000140cb6819  33d2                 xor      edx, edx
0000000140cb681b  f705d3c4bb02ffffff00 test     dword ptr [rip + 0x2bbc4d3], 0xffffff
0000000140cb6825  762b                 jbe      0x140cb6852
0000000140cb6827  4c8d0dc2c4bb02       lea      r9, [rip + 0x2bbc4c2]
0000000140cb682e  6690                 nop      
0000000140cb6830  8bc2                 mov      eax, edx
0000000140cb6832  4a8d0c0a             lea      rcx, [rdx + r9]
0000000140cb6836  83e007               and      eax, 7
0000000140cb6839  ffc2                 inc      edx
0000000140cb683b  420fb60408           movzx    eax, byte ptr [rax + r9]
0000000140cb6840  30410c               xor      byte ptr [rcx + 0xc], al
0000000140cb6843  8b05afc4bb02         mov      eax, dword ptr [rip + 0x2bbc4af]
0000000140cb6849  25ffffff00           and      eax, 0xffffff
0000000140cb684e  3bd0                 cmp      edx, eax
0000000140cb6850  72de                 jb       0x140cb6830
0000000140cb6852  c605a2c4bb0200       mov      byte ptr [rip + 0x2bbc4a2], 0
0000000140cb6859  488d159cc4bb02       lea      rdx, [rip + 0x2bbc49c]
0000000140cb6860  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb6865  e8662ef000           call     0x141bb96d0
0000000140cb686a  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cb686f  e82c26f000           call     0x141bb8ea0
0000000140cb6874  4883c440             add      rsp, 0x40
0000000140cb6878  5b                   pop      rbx
0000000140cb6879  c3                   ret      
