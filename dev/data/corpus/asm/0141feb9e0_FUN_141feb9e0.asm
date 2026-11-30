; 0x141feb9e0..0x141febae3 linear .pdata disassembly
0000000141feb9e0  4883ec28             sub      rsp, 0x28
0000000141feb9e4  448b5250             mov      r10d, dword ptr [rdx + 0x50]
0000000141feb9e8  418bd2               mov      edx, r10d
0000000141feb9eb  418bc2               mov      eax, r10d
0000000141feb9ee  c1ea18               shr      edx, 0x18
0000000141feb9f1  25ffffff00           and      eax, 0xffffff
0000000141feb9f6  3d67727400           cmp      eax, 0x747267
0000000141feb9fb  746d                 je       0x141feba6a
0000000141feb9fd  803dd734a90100       cmp      byte ptr [rip + 0x1a934d7], 0
0000000141feba04  744b                 je       0x141feba51
0000000141feba06  4533c0               xor      r8d, r8d
0000000141feba09  f705c534a901ffffff00 test     dword ptr [rip + 0x1a934c5], 0xffffff
0000000141feba13  7635                 jbe      0x141feba4a
0000000141feba15  4c8d0de44501fe       lea      r9, [rip - 0x1feba1c]
0000000141feba1c  0f1f4000             nop      dword ptr [rax]
0000000141feba20  418bc0               mov      eax, r8d
0000000141feba23  83e007               and      eax, 7
0000000141feba26  420fb68408d0eea703   movzx    eax, byte ptr [rax + r9 + 0x3a7eed0]
0000000141feba2f  43308408dceea703     xor      byte ptr [r8 + r9 + 0x3a7eedc], al
0000000141feba37  41ffc0               inc      r8d
0000000141feba3a  8b059834a901         mov      eax, dword ptr [rip + 0x1a93498]
0000000141feba40  25ffffff00           and      eax, 0xffffff
0000000141feba45  443bc0               cmp      r8d, eax
0000000141feba48  72d6                 jb       0x141feba20
0000000141feba4a  c6058a34a90100       mov      byte ptr [rip + 0x1a9348a], 0
0000000141feba51  418bd2               mov      edx, r10d
0000000141feba54  488d0d8134a901       lea      rcx, [rip + 0x1a93481]
0000000141feba5b  e81074ffff           call     0x141fe2e70
0000000141feba60  b805000000           mov      eax, 5
0000000141feba65  4883c428             add      rsp, 0x28
0000000141feba69  c3                   ret      
0000000141feba6a  83fa0e               cmp      edx, 0xe
0000000141feba6d  7468                 je       0x141febad7
0000000141feba6f  803d9534a90100       cmp      byte ptr [rip + 0x1a93495], 0
0000000141feba76  7449                 je       0x141febac1
0000000141feba78  4533c0               xor      r8d, r8d
0000000141feba7b  f7058334a901ffffff00 test     dword ptr [rip + 0x1a93483], 0xffffff
0000000141feba85  7633                 jbe      0x141febaba
0000000141feba87  4c8d0d724501fe       lea      r9, [rip - 0x1feba8e]
0000000141feba8e  6690                 nop      
0000000141feba90  418bc0               mov      eax, r8d
0000000141feba93  83e007               and      eax, 7
0000000141feba96  420fb6840800efa703   movzx    eax, byte ptr [rax + r9 + 0x3a7ef00]
0000000141feba9f  433084080cefa703     xor      byte ptr [r8 + r9 + 0x3a7ef0c], al
0000000141febaa7  41ffc0               inc      r8d
0000000141febaaa  8b055834a901         mov      eax, dword ptr [rip + 0x1a93458]
0000000141febab0  25ffffff00           and      eax, 0xffffff
0000000141febab5  443bc0               cmp      r8d, eax
0000000141febab8  72d6                 jb       0x141feba90
0000000141febaba  c6054a34a90100       mov      byte ptr [rip + 0x1a9344a], 0
0000000141febac1  488d0d4434a901       lea      rcx, [rip + 0x1a93444]
0000000141febac8  e8a373ffff           call     0x141fe2e70
0000000141febacd  b805000000           mov      eax, 5
0000000141febad2  4883c428             add      rsp, 0x28
0000000141febad6  c3                   ret      
0000000141febad7  e8a4fdc7ff           call     0x141c6b880
0000000141febadc  33c0                 xor      eax, eax
0000000141febade  4883c428             add      rsp, 0x28
0000000141febae2  c3                   ret      
