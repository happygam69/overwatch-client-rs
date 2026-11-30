; 0x142cc00d0..0x142cc029c linear .pdata disassembly
0000000142cc00d0  4055                 push     rbp
0000000142cc00d2  4156                 push     r14
0000000142cc00d4  4883ec48             sub      rsp, 0x48
0000000142cc00d8  4c8b91b8020000       mov      r10, qword ptr [rcx + 0x2b8]
0000000142cc00df  4c8bf1               mov      r14, rcx
0000000142cc00e2  4863ea               movsxd   rbp, edx
0000000142cc00e5  4963c0               movsxd   rax, r8d
0000000142cc00e8  4c8d0c6d00000000     lea      r9, [rbp*2]
0000000142cc00f0  4c03cd               add      r9, rbp
0000000142cc00f3  49c1e106             shl      r9, 6
0000000142cc00f7  470fb65c1120         movzx    r11d, byte ptr [r9 + r10 + 0x20]
0000000142cc00fd  4c8d0c40             lea      r9, [rax + rax*2]
0000000142cc0101  49c1e106             shl      r9, 6
0000000142cc0105  430fb64c1120         movzx    ecx, byte ptr [r9 + r10 + 0x20]
0000000142cc010b  4180fb03             cmp      r11b, 3
0000000142cc010f  740a                 je       0x142cc011b
0000000142cc0111  4180fb04             cmp      r11b, 4
0000000142cc0115  7404                 je       0x142cc011b
0000000142cc0117  32d2                 xor      dl, dl
0000000142cc0119  eb02                 jmp      0x142cc011d
0000000142cc011b  b201                 mov      dl, 1
0000000142cc011d  8d41fd               lea      eax, [rcx - 3]
0000000142cc0120  3c01                 cmp      al, 1
0000000142cc0122  0f96c0               setbe    al
0000000142cc0125  84d2                 test     dl, dl
0000000142cc0127  7408                 je       0x142cc0131
0000000142cc0129  84c0                 test     al, al
0000000142cc012b  0f8563010000         jne      0x142cc0294
0000000142cc0131  48895c2468           mov      qword ptr [rsp + 0x68], rbx
0000000142cc0136  443ad9               cmp      r11b, cl
0000000142cc0139  4889742470           mov      qword ptr [rsp + 0x70], rsi
0000000142cc013e  498d9e48030000       lea      rbx, [r14 + 0x348]
0000000142cc0145  48897c2440           mov      qword ptr [rsp + 0x40], rdi
0000000142cc014a  4c89642438           mov      qword ptr [rsp + 0x38], r12
0000000142cc014f  458be0               mov      r12d, r8d
0000000142cc0152  440f4de5             cmovge   r12d, ebp
0000000142cc0156  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142cc015b  410f4de8             cmovge   ebp, r8d
0000000142cc015f  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cc0163  0f85b9000000         jne      0x142cc0222
0000000142cc0169  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cc016c  4c8d058da82b00       lea      r8, [rip + 0x2ba88d]
0000000142cc0173  8bc1                 mov      eax, ecx
0000000142cc0175  4c89442420           mov      qword ptr [rsp + 0x20], r8
0000000142cc017a  99                   cdq      
0000000142cc017b  2bc2                 sub      eax, edx
0000000142cc017d  ba10000000           mov      edx, 0x10
0000000142cc0182  d1f8                 sar      eax, 1
0000000142cc0184  448d3c08             lea      r15d, [rax + rcx]
0000000142cc0188  b802000000           mov      eax, 2
0000000142cc018d  443bf8               cmp      r15d, eax
0000000142cc0190  440f4cf8             cmovl    r15d, eax
0000000142cc0194  4533c9               xor      r9d, r9d
0000000142cc0197  416bcf58             imul     ecx, r15d, 0x58
0000000142cc019b  e840ddfeff           call     0x142cadee0
0000000142cc01a0  4963ff               movsxd   rdi, r15d
0000000142cc01a3  33d2                 xor      edx, edx
0000000142cc01a5  4c6bc758             imul     r8, rdi, 0x58
0000000142cc01a9  488bc8               mov      rcx, rax
0000000142cc01ac  488bf0               mov      rsi, rax
0000000142cc01af  e89ce72300           call     0x142efe950
0000000142cc01b4  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cc01b8  488b13               mov      rdx, qword ptr [rbx]
0000000142cc01bb  4c6bc158             imul     r8, rcx, 0x58
0000000142cc01bf  488bce               mov      rcx, rsi
0000000142cc01c2  e8e9e02300           call     0x142efe2b0
0000000142cc01c7  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cc01cb  4c8d4fff             lea      r9, [rdi - 1]
0000000142cc01cf  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cc01d2  4c8bc1               mov      r8, rcx
0000000142cc01d5  488bfb               mov      rdi, rbx
0000000142cc01d8  493bc9               cmp      rcx, r9
0000000142cc01db  7d28                 jge      0x142cc0205
0000000142cc01dd  496bd058             imul     rdx, r8, 0x58
0000000142cc01e1  ffc1                 inc      ecx
0000000142cc01e3  498bc1               mov      rax, r9
0000000142cc01e6  4883c20c             add      rdx, 0xc
0000000142cc01ea  4803d6               add      rdx, rsi
0000000142cc01ed  492bc0               sub      rax, r8
0000000142cc01f0  890a                 mov      dword ptr [rdx], ecx
0000000142cc01f2  488d5258             lea      rdx, [rdx + 0x58]
0000000142cc01f6  ffc1                 inc      ecx
0000000142cc01f8  4883e801             sub      rax, 1
0000000142cc01fc  75f2                 jne      0x142cc01f0
0000000142cc01fe  498dbe48030000       lea      rdi, [r14 + 0x348]
0000000142cc0205  496bc158             imul     rax, r9, 0x58
0000000142cc0209  c744300cffffffff     mov      dword ptr [rax + rsi + 0xc], 0xffffffff
0000000142cc0211  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc0214  e8e7dcfeff           call     0x142cadf00
0000000142cc0219  488933               mov      qword ptr [rbx], rsi
0000000142cc021c  44897b0c             mov      dword ptr [rbx + 0xc], r15d
0000000142cc0220  eb03                 jmp      0x142cc0225
0000000142cc0222  488bfb               mov      rdi, rbx
0000000142cc0225  48637314             movsxd   rsi, dword ptr [rbx + 0x14]
0000000142cc0229  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc022c  4c6bfe58             imul     r15, rsi, 0x58
0000000142cc0230  428b44390c           mov      eax, dword ptr [rcx + r15 + 0xc]
0000000142cc0235  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cc0238  428974390c           mov      dword ptr [rcx + r15 + 0xc], esi
0000000142cc023d  8d4e01               lea      ecx, [rsi + 1]
0000000142cc0240  ff4308               inc      dword ptr [rbx + 8]
0000000142cc0243  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cc0246  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cc024a  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cc024d  83feff               cmp      esi, -1
0000000142cc0250  7429                 je       0x142cc027b
0000000142cc0252  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc0255  448bcd               mov      r9d, ebp
0000000142cc0258  4903cf               add      rcx, r15
0000000142cc025b  458bc4               mov      r8d, r12d
0000000142cc025e  498bd6               mov      rdx, r14
0000000142cc0261  e8ea4c0000           call     0x142cc4f50
0000000142cc0266  84c0                 test     al, al
0000000142cc0268  7511                 jne      0x142cc027b
0000000142cc026a  8b4714               mov      eax, dword ptr [rdi + 0x14]
0000000142cc026d  488b0f               mov      rcx, qword ptr [rdi]
0000000142cc0270  428944390c           mov      dword ptr [rcx + r15 + 0xc], eax
0000000142cc0275  ff4b08               dec      dword ptr [rbx + 8]
0000000142cc0278  897714               mov      dword ptr [rdi + 0x14], esi
0000000142cc027b  4c8b642438           mov      r12, qword ptr [rsp + 0x38]
0000000142cc0280  488b7c2440           mov      rdi, qword ptr [rsp + 0x40]
0000000142cc0285  488b742470           mov      rsi, qword ptr [rsp + 0x70]
0000000142cc028a  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000142cc028f  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142cc0294  4883c448             add      rsp, 0x48
0000000142cc0298  415e                 pop      r14
0000000142cc029a  5d                   pop      rbp
0000000142cc029b  c3                   ret      
