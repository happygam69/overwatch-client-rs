; 0x140cc03d0..0x140cc05cd linear .pdata disassembly
0000000140cc03d0  4053                 push     rbx
0000000140cc03d2  55                   push     rbp
0000000140cc03d3  56                   push     rsi
0000000140cc03d4  57                   push     rdi
0000000140cc03d5  4883ec38             sub      rsp, 0x38
0000000140cc03d9  33c0                 xor      eax, eax
0000000140cc03db  c74424700100ffff     mov      dword ptr [rsp + 0x70], 0xffff0001
0000000140cc03e3  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc03e8  6689442474           mov      word ptr [rsp + 0x74], ax
0000000140cc03ed  488bf9               mov      rdi, rcx
0000000140cc03f0  e8ab70ffff           call     0x140cb74a0
0000000140cc03f5  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000140cc03f9  48be28a398471a42e201 movabs   rsi, 0x1e2421a4798a328
0000000140cc0403  0fb7873c020000       movzx    eax, word ptr [rdi + 0x23c]
0000000140cc040a  4803ce               add      rcx, rsi
0000000140cc040d  48c1c922             ror      rcx, 0x22
0000000140cc0411  48bd0d1708b33c9e37e1 movabs   rbp, 0xe1379e3cb308170d
0000000140cc041b  4833cd               xor      rcx, rbp
0000000140cc041e  6689442474           mov      word ptr [rsp + 0x74], ax
0000000140cc0423  48c1c92b             ror      rcx, 0x2b
0000000140cc0427  b25d                 mov      dl, 0x5d
0000000140cc0429  e852d3f900           call     0x141c5d780
0000000140cc042e  84c0                 test     al, al
0000000140cc0430  740a                 je       0x140cc043c
0000000140cc0432  b8feff0000           mov      eax, 0xfffe
0000000140cc0437  6621442472           and      word ptr [rsp + 0x72], ax
0000000140cc043c  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cc0443  488d542470           lea      rdx, [rsp + 0x70]
0000000140cc0448  e833cdff01           call     0x142cbd180
0000000140cc044d  488b5f08             mov      rbx, qword ptr [rdi + 8]
0000000140cc0451  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000140cc0456  4803de               add      rbx, rsi
0000000140cc0459  4c8d442468           lea      r8, [rsp + 0x68]
0000000140cc045e  48c1cb22             ror      rbx, 0x22
0000000140cc0462  488d542428           lea      rdx, [rsp + 0x28]
0000000140cc0467  4833dd               xor      rbx, rbp
0000000140cc046a  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140cc046f  48c1cb2b             ror      rbx, 0x2b
0000000140cc0473  e818853501           call     0x142018990
0000000140cc0478  448b442460           mov      r8d, dword ptr [rsp + 0x60]
0000000140cc047d  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
0000000140cc0481  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cc0489  488bf2               mov      rsi, rdx
0000000140cc048c  4823542428           and      rdx, qword ptr [rsp + 0x28]
0000000140cc0491  4823742420           and      rsi, qword ptr [rsp + 0x20]
0000000140cc0496  488bc2               mov      rax, rdx
0000000140cc0499  48d1e8               shr      rax, 1
0000000140cc049c  48d3ee               shr      rsi, cl
0000000140cc049f  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cc04a9  4823c1               and      rax, rcx
0000000140cc04ac  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140cc04b6  482bd0               sub      rdx, rax
0000000140cc04b9  488bc2               mov      rax, rdx
0000000140cc04bc  4823d1               and      rdx, rcx
0000000140cc04bf  48c1e802             shr      rax, 2
0000000140cc04c3  4823c1               and      rax, rcx
0000000140cc04c6  4803c2               add      rax, rdx
0000000140cc04c9  488bc8               mov      rcx, rax
0000000140cc04cc  48c1e904             shr      rcx, 4
0000000140cc04d0  4803c8               add      rcx, rax
0000000140cc04d3  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cc04dd  4823c8               and      rcx, rax
0000000140cc04e0  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cc04ea  480fafc8             imul     rcx, rax
0000000140cc04ee  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cc04f7  48c1e938             shr      rcx, 0x38
0000000140cc04fb  4803c8               add      rcx, rax
0000000140cc04fe  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cc0505  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cc0509  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cc0513  48c1ca38             ror      rdx, 0x38
0000000140cc0517  488d4c2478           lea      rcx, [rsp + 0x78]
0000000140cc051c  4803d0               add      rdx, rax
0000000140cc051f  488b057290eb02       mov      rax, qword ptr [rip + 0x2eb9072]
0000000140cc0526  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cc052d  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cc0537  4833d0               xor      rdx, rax
0000000140cc053a  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cc0544  482bd0               sub      rdx, rax
0000000140cc0547  0fb605a57bb802       movzx    eax, byte ptr [rip + 0x2b87ba5]
0000000140cc054e  4833d0               xor      rdx, rax
0000000140cc0551  4889542478           mov      qword ptr [rsp + 0x78], rdx
0000000140cc0556  e8e52e88ff           call     0x140543440
0000000140cc055b  0f1f440000           nop      dword ptr [rax + rax]
0000000140cc0560  7f21                 jg       0x140cc0583
0000000140cc0562  c0ee00               shr      dh, 0
0000000140cc0565  86c0                 xchg     al, al
0000000140cc0567  7e11                 jle      0x140cc057a
0000000140cc0569  90                   nop      
0000000140cc056a  90                   nop      
0000000140cc056b  81c6bcde5b08         add      esi, 0x85bdebc
0000000140cc0571  f6de                 neg      dh
0000000140cc0573  0f81a88f0000         jno      0x140cc9521
0000000140cc0579  e87e1f0000           call     0x140cc24fc
0000000140cc057e  f6db                 neg      bl
0000000140cc0580  81c6f8907f0f         add      esi, 0xf7f90f8
0000000140cc0586  e87f120000           call     0x140cc180a
0000000140cc058b  83c2c1               add      edx, -0x3f
0000000140cc058e  6a06                 push     6
0000000140cc0590  766e                 jbe      0x140cc0600
0000000140cc0592  81eec3907fef         sub      esi, 0xef7f90c3
0000000140cc0598  29a9ce488b44         sub      dword ptr [rcx + 0x448b48ce], ebp
0000000140cc059e  2478                 and      al, 0x78
0000000140cc05a0  f7de                 neg      esi
0000000140cc05a2  488bc8               mov      rcx, rax
0000000140cc05a5  48c1e815             shr      rax, 0x15
0000000140cc05a9  48c1e12b             shl      rcx, 0x2b
0000000140cc05ad  480bc8               or       rcx, rax
0000000140cc05b0  4863c6               movsxd   rax, esi
0000000140cc05b3  4823c8               and      rcx, rax
0000000140cc05b6  740c                 je       0x140cc05c4
0000000140cc05b8  0fb7973c020000       movzx    edx, word ptr [rdi + 0x23c]
0000000140cc05bf  e8ec5d3501           call     0x1420163b0
0000000140cc05c4  4883c438             add      rsp, 0x38
0000000140cc05c8  5f                   pop      rdi
0000000140cc05c9  5e                   pop      rsi
0000000140cc05ca  5d                   pop      rbp
0000000140cc05cb  5b                   pop      rbx
0000000140cc05cc  c3                   ret      
