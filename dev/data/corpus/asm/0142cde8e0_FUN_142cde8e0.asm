; 0x142cde8e0..0x142cdeaf1 linear .pdata disassembly
0000000142cde8e0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cde8e5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cde8ea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cde8ef  57                   push     rdi
0000000142cde8f0  4156                 push     r14
0000000142cde8f2  4157                 push     r15
0000000142cde8f4  4883ec20             sub      rsp, 0x20
0000000142cde8f8  488bf9               mov      rdi, rcx
0000000142cde8fb  4533ff               xor      r15d, r15d
0000000142cde8fe  4c897910             mov      qword ptr [rcx + 0x10], r15
0000000142cde902  440fb6f2             movzx    r14d, dl
0000000142cde906  488b4938             mov      rcx, qword ptr [rcx + 0x38]
0000000142cde90a  e8f1f5fcff           call     0x142cadf00
0000000142cde90f  488d4f40             lea      rcx, [rdi + 0x40]
0000000142cde913  4c897f38             mov      qword ptr [rdi + 0x38], r15
0000000142cde917  e854360300           call     0x142d11f70
0000000142cde91c  488b4f78             mov      rcx, qword ptr [rdi + 0x78]
0000000142cde920  e8dbf5fcff           call     0x142cadf00
0000000142cde925  8b4734               mov      eax, dword ptr [rdi + 0x34]
0000000142cde928  4c897f78             mov      qword ptr [rdi + 0x78], r15
0000000142cde92c  85c0                 test     eax, eax
0000000142cde92e  7e27                 jle      0x142cde957
0000000142cde930  418bdf               mov      ebx, r15d
0000000142cde933  8be8                 mov      ebp, eax
0000000142cde935  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142cde940  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000142cde944  488b0c0b             mov      rcx, qword ptr [rbx + rcx]
0000000142cde948  e8e358feff           call     0x142cc4230
0000000142cde94d  488d5b08             lea      rbx, [rbx + 8]
0000000142cde951  4883ed01             sub      rbp, 1
0000000142cde955  75e9                 jne      0x142cde940
0000000142cde957  488b4f28             mov      rcx, qword ptr [rdi + 0x28]
0000000142cde95b  e8a0f5fcff           call     0x142cadf00
0000000142cde960  4c897f28             mov      qword ptr [rdi + 0x28], r15
0000000142cde964  418bf7               mov      esi, r15d
0000000142cde967  4c897f30             mov      qword ptr [rdi + 0x30], r15
0000000142cde96b  48636f24             movsxd   rbp, dword ptr [rdi + 0x24]
0000000142cde96f  4885ed               test     rbp, rbp
0000000142cde972  7e4e                 jle      0x142cde9c2
0000000142cde974  498bdf               mov      rbx, r15
0000000142cde977  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cde980  488b8f58010000       mov      rcx, qword ptr [rdi + 0x158]
0000000142cde987  4885c9               test     rcx, rcx
0000000142cde98a  7415                 je       0x142cde9a1
0000000142cde98c  488b5718             mov      rdx, qword ptr [rdi + 0x18]
0000000142cde990  488b01               mov      rax, qword ptr [rcx]
0000000142cde993  440fbf441a30         movsx    r8d, word ptr [rdx + rbx + 0x30]
0000000142cde999  488b541a34           mov      rdx, qword ptr [rdx + rbx + 0x34]
0000000142cde99e  ff5010               call     qword ptr [rax + 0x10]
0000000142cde9a1  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000142cde9a5  4863c6               movsxd   rax, esi
0000000142cde9a8  48c1e006             shl      rax, 6
0000000142cde9ac  488b4c0834           mov      rcx, qword ptr [rax + rcx + 0x34]
0000000142cde9b1  e89a57feff           call     0x142cc4150
0000000142cde9b6  ffc6                 inc      esi
0000000142cde9b8  4883c340             add      rbx, 0x40
0000000142cde9bc  4883ed01             sub      rbp, 1
0000000142cde9c0  75be                 jne      0x142cde980
0000000142cde9c2  488b4f18             mov      rcx, qword ptr [rdi + 0x18]
0000000142cde9c6  e835f5fcff           call     0x142cadf00
0000000142cde9cb  4c897f18             mov      qword ptr [rdi + 0x18], r15
0000000142cde9cf  4c897f20             mov      qword ptr [rdi + 0x20], r15
0000000142cde9d3  488b8f48010000       mov      rcx, qword ptr [rdi + 0x148]
0000000142cde9da  4885c9               test     rcx, rcx
0000000142cde9dd  7451                 je       0x142cdea30
0000000142cde9df  488b8140010000       mov      rax, qword ptr [rcx + 0x140]
0000000142cde9e6  483bc7               cmp      rax, rdi
0000000142cde9e9  7510                 jne      0x142cde9fb
0000000142cde9eb  488b8750010000       mov      rax, qword ptr [rdi + 0x150]
0000000142cde9f2  48898140010000       mov      qword ptr [rcx + 0x140], rax
0000000142cde9f9  eb35                 jmp      0x142cdea30
0000000142cde9fb  488d8850010000       lea      rcx, [rax + 0x150]
0000000142cdea02  488b01               mov      rax, qword ptr [rcx]
0000000142cdea05  4885c0               test     rax, rax
0000000142cdea08  7426                 je       0x142cdea30
0000000142cdea0a  660f1f440000         nop      word ptr [rax + rax]
0000000142cdea10  483bc7               cmp      rax, rdi
0000000142cdea13  7411                 je       0x142cdea26
0000000142cdea15  488d8850010000       lea      rcx, [rax + 0x150]
0000000142cdea1c  488b01               mov      rax, qword ptr [rcx]
0000000142cdea1f  4885c0               test     rax, rax
0000000142cdea22  75ec                 jne      0x142cdea10
0000000142cdea24  eb0a                 jmp      0x142cdea30
0000000142cdea26  488b8750010000       mov      rax, qword ptr [rdi + 0x150]
0000000142cdea2d  488901               mov      qword ptr [rcx], rax
0000000142cdea30  488b0511e69000       mov      rax, qword ptr [rip + 0x90e611]
0000000142cdea37  488b8f58010000       mov      rcx, qword ptr [rdi + 0x158]
0000000142cdea3e  48894768             mov      qword ptr [rdi + 0x68], rax
0000000142cdea42  488b05f7e59000       mov      rax, qword ptr [rip + 0x90e5f7]
0000000142cdea49  48894760             mov      qword ptr [rdi + 0x60], rax
0000000142cdea4d  4488bf88000000       mov      byte ptr [rdi + 0x88], r15b
0000000142cdea54  44897f70             mov      dword ptr [rdi + 0x70], r15d
0000000142cdea58  4885c9               test     rcx, rcx
0000000142cdea5b  740a                 je       0x142cdea67
0000000142cdea5d  488b01               mov      rax, qword ptr [rcx]
0000000142cdea60  410fb6d6             movzx    edx, r14b
0000000142cdea64  ff5008               call     qword ptr [rax + 8]
0000000142cdea67  488bb740010000       mov      rsi, qword ptr [rdi + 0x140]
0000000142cdea6e  4885f6               test     rsi, rsi
0000000142cdea71  7421                 je       0x142cdea94
0000000142cdea73  488b9e50010000       mov      rbx, qword ptr [rsi + 0x150]
0000000142cdea7a  b201                 mov      dl, 1
0000000142cdea7c  488bce               mov      rcx, rsi
0000000142cdea7f  e85cfeffff           call     0x142cde8e0
0000000142cdea84  488bce               mov      rcx, rsi
0000000142cdea87  e874f4fcff           call     0x142cadf00
0000000142cdea8c  488bf3               mov      rsi, rbx
0000000142cdea8f  4885db               test     rbx, rbx
0000000142cdea92  75df                 jne      0x142cdea73
0000000142cdea94  bbffff0000           mov      ebx, 0xffff
0000000142cdea99  4c39bf48010000       cmp      qword ptr [rdi + 0x148], r15
0000000142cdeaa0  750f                 jne      0x142cdeab1
0000000142cdeaa2  66395f58             cmp      word ptr [rdi + 0x58], bx
0000000142cdeaa6  7409                 je       0x142cdeab1
0000000142cdeaa8  0fb74f58             movzx    ecx, word ptr [rdi + 0x58]
0000000142cdeaac  e8cf55feff           call     0x142cc4080
0000000142cdeab1  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
0000000142cdeab6  488b742450           mov      rsi, qword ptr [rsp + 0x50]
0000000142cdeabb  66895f58             mov      word ptr [rdi + 0x58], bx
0000000142cdeabf  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cdeac4  4c89bf40010000       mov      qword ptr [rdi + 0x140], r15
0000000142cdeacb  4c89bf48010000       mov      qword ptr [rdi + 0x148], r15
0000000142cdead2  4c89bf50010000       mov      qword ptr [rdi + 0x150], r15
0000000142cdead9  4c89bf58010000       mov      qword ptr [rdi + 0x158], r15
0000000142cdeae0  4488bf60010000       mov      byte ptr [rdi + 0x160], r15b
0000000142cdeae7  4883c420             add      rsp, 0x20
0000000142cdeaeb  415f                 pop      r15
0000000142cdeaed  415e                 pop      r14
0000000142cdeaef  5f                   pop      rdi
0000000142cdeaf0  c3                   ret      
