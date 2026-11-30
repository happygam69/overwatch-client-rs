; 0x14204a660..0x14204a911 linear .pdata disassembly
000000014204a660  48895c2410           mov      qword ptr [rsp + 0x10], rbx
000000014204a665  55                   push     rbp
000000014204a666  56                   push     rsi
000000014204a667  57                   push     rdi
000000014204a668  4156                 push     r14
000000014204a66a  4157                 push     r15
000000014204a66c  4883ec30             sub      rsp, 0x30
000000014204a670  488b7908             mov      rdi, qword ptr [rcx + 8]
000000014204a674  4c8d4c2460           lea      r9, [rsp + 0x60]
000000014204a679  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204a683  4c8d442470           lea      r8, [rsp + 0x70]
000000014204a688  4803f8               add      rdi, rax
000000014204a68b  488bf2               mov      rsi, rdx
000000014204a68e  48c1cf22             ror      rdi, 0x22
000000014204a692  488d542428           lea      rdx, [rsp + 0x28]
000000014204a697  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204a6a1  488bd9               mov      rbx, rcx
000000014204a6a4  4833f8               xor      rdi, rax
000000014204a6a7  488d4c2420           lea      rcx, [rsp + 0x20]
000000014204a6ac  48c1cf2b             ror      rdi, 0x2b
000000014204a6b0  e8cb78fbff           call     0x142001f80
000000014204a6b5  448b442460           mov      r8d, dword ptr [rsp + 0x60]
000000014204a6ba  8b4c2470             mov      ecx, dword ptr [rsp + 0x70]
000000014204a6be  4a8b94c710010000     mov      rdx, qword ptr [rdi + r8*8 + 0x110]
000000014204a6c6  488bea               mov      rbp, rdx
000000014204a6c9  4823542428           and      rdx, qword ptr [rsp + 0x28]
000000014204a6ce  48236c2420           and      rbp, qword ptr [rsp + 0x20]
000000014204a6d3  488bc2               mov      rax, rdx
000000014204a6d6  48d1e8               shr      rax, 1
000000014204a6d9  48d3ed               shr      rbp, cl
000000014204a6dc  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204a6e6  4823c1               and      rax, rcx
000000014204a6e9  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204a6f3  482bd0               sub      rdx, rax
000000014204a6f6  488bc2               mov      rax, rdx
000000014204a6f9  4823d1               and      rdx, rcx
000000014204a6fc  48c1e802             shr      rax, 2
000000014204a700  4823c1               and      rax, rcx
000000014204a703  4803c2               add      rax, rdx
000000014204a706  488bc8               mov      rcx, rax
000000014204a709  48c1e904             shr      rcx, 4
000000014204a70d  4803c8               add      rcx, rax
000000014204a710  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204a71a  4823c8               and      rcx, rax
000000014204a71d  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204a727  480fafc8             imul     rcx, rax
000000014204a72b  410fb6843830010000   movzx    eax, byte ptr [r8 + rdi + 0x130]
000000014204a734  48c1e938             shr      rcx, 0x38
000000014204a738  4803c8               add      rcx, rax
000000014204a73b  488b8780000000       mov      rax, qword ptr [rdi + 0x80]
000000014204a742  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204a746  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204a750  48c1ca38             ror      rdx, 0x38
000000014204a754  488d4c2478           lea      rcx, [rsp + 0x78]
000000014204a759  4803d0               add      rdx, rax
000000014204a75c  488b0535eeb201       mov      rax, qword ptr [rip + 0x1b2ee35]
000000014204a763  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204a76a  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204a774  4833d0               xor      rdx, rax
000000014204a777  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204a781  482bd0               sub      rdx, rax
000000014204a784  0fb60568d97f01       movzx    eax, byte ptr [rip + 0x17fd968]
000000014204a78b  4833d0               xor      rdx, rax
000000014204a78e  4889542478           mov      qword ptr [rsp + 0x78], rdx
000000014204a793  e8a88c4ffe           call     0x140543440
000000014204a798  0f1f840000000000     nop      dword ptr [rax + rax]
000000014204a7a0  761a                 jbe      0x14204a7bc
000000014204a7a2  c0e200               shl      dl, 0
000000014204a7a5  772e                 ja       0x14204a7d5
000000014204a7a7  f6df                 neg      bh
000000014204a7a9  81c04a38a177         add      eax, 0x77a1384a
000000014204a7af  e80eb70100           call     0x142065ec2
000000014204a7b4  0f81b9520000         jno      0x14204fa73
000000014204a7ba  0f85eb1d0000         jne      0x14204c5ab
000000014204a7c0  81c6c21e7a54         add      esi, 0x547a1ec2
000000014204a7c6  e886eb0000           call     0x142059351
000000014204a7cb  c6c15c               mov      cl, 0x5c
000000014204a7ce  f6d9                 neg      cl
000000014204a7d0  c6c035               mov      al, 0x35
000000014204a7d3  81c68aff7702         add      esi, 0x277ff8a
000000014204a7d9  2196488b4424         and      dword ptr [rsi + 0x24448b48], edx
000000014204a7df  78f7                 js       0x14204a7d8
000000014204a7e1  dd488b               fisttp   qword ptr [rax - 0x75]
000000014204a7e4  0d9f479601           or       eax, 0x196479f
000000014204a7e9  488bf8               mov      rdi, rax
000000014204a7ec  48c1e815             shr      rax, 0x15
000000014204a7f0  49bebf4a99c0b8e0d389 movabs   r14, 0x89d3e0b8c0994abf
000000014204a7fa  48c1e72b             shl      rdi, 0x2b
000000014204a7fe  49bfb06eab40e3880b82 movabs   r15, 0x820b88e340ab6eb0
000000014204a808  480bf8               or       rdi, rax
000000014204a80b  4863c5               movsxd   rax, ebp
000000014204a80e  4823f8               and      rdi, rax
000000014204a811  48bd2c1d87cfd15a48b2 movabs   rbp, 0xb2485ad1cf871d2c
000000014204a81b  4803cd               add      rcx, rbp
000000014204a81e  4933ce               xor      rcx, r14
000000014204a821  4903cf               add      rcx, r15
000000014204a824  488b01               mov      rax, qword ptr [rcx]
000000014204a827  ff5068               call     qword ptr [rax + 0x68]
000000014204a82a  3c01                 cmp      al, 1
000000014204a82c  0f84ca000000         je       0x14204a8fc
000000014204a832  f6437020             test     byte ptr [rbx + 0x70], 0x20
000000014204a836  0f84c0000000         je       0x14204a8fc
000000014204a83c  48837b3800           cmp      qword ptr [rbx + 0x38], 0
000000014204a841  0f84b9000000         je       0x14204a900
000000014204a847  f6874802000004       test     byte ptr [rdi + 0x248], 4
000000014204a84e  0f85ac000000         jne      0x14204a900
000000014204a854  488b8f50020000       mov      rcx, qword ptr [rdi + 0x250]
000000014204a85b  4885c9               test     rcx, rcx
000000014204a85e  0f849c000000         je       0x14204a900
000000014204a864  e88757feff           call     0x14202fff0
000000014204a869  83f805               cmp      eax, 5
000000014204a86c  0f858e000000         jne      0x14204a900
000000014204a872  816370fffeffff       and      dword ptr [rbx + 0x70], 0xfffffeff
000000014204a879  488bd3               mov      rdx, rbx
000000014204a87c  488b0d05479601       mov      rcx, qword ptr [rip + 0x1964705]
000000014204a883  4803cd               add      rcx, rbp
000000014204a886  4933ce               xor      rcx, r14
000000014204a889  4903cf               add      rcx, r15
000000014204a88c  488b01               mov      rax, qword ptr [rcx]
000000014204a88f  4885f6               test     rsi, rsi
000000014204a892  7508                 jne      0x14204a89c
000000014204a894  ff90c8070000         call     qword ptr [rax + 0x7c8]
000000014204a89a  eb0d                 jmp      0x14204a8a9
000000014204a89c  448b4e08             mov      r9d, dword ptr [rsi + 8]
000000014204a8a0  4c8b06               mov      r8, qword ptr [rsi]
000000014204a8a3  ff90c0070000         call     qword ptr [rax + 0x7c0]
000000014204a8a9  83f803               cmp      eax, 3
000000014204a8ac  750d                 jne      0x14204a8bb
000000014204a8ae  836370bf             and      dword ptr [rbx + 0x70], 0xffffffbf
000000014204a8b2  814b7000010000       or       dword ptr [rbx + 0x70], 0x100
000000014204a8b9  eb0d                 jmp      0x14204a8c8
000000014204a8bb  83f802               cmp      eax, 2
000000014204a8be  7404                 je       0x14204a8c4
000000014204a8c0  85c0                 test     eax, eax
000000014204a8c2  7504                 jne      0x14204a8c8
000000014204a8c4  836370bf             and      dword ptr [rbx + 0x70], 0xffffffbf
000000014204a8c8  488bcf               mov      rcx, rdi
000000014204a8cb  e88078fbff           call     0x142002150
000000014204a8d0  ff8338010000         inc      dword ptr [rbx + 0x138]
000000014204a8d6  488bd7               mov      rdx, rdi
000000014204a8d9  ff87e4010000         inc      dword ptr [rdi + 0x1e4]
000000014204a8df  488b8f58020000       mov      rcx, qword ptr [rdi + 0x258]
000000014204a8e6  e8d5fbe2ff           call     0x141e7a4c0
000000014204a8eb  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
000000014204a8f0  4883c430             add      rsp, 0x30
000000014204a8f4  415f                 pop      r15
000000014204a8f6  415e                 pop      r14
000000014204a8f8  5f                   pop      rdi
000000014204a8f9  5e                   pop      rsi
000000014204a8fa  5d                   pop      rbp
000000014204a8fb  c3                   ret      
000000014204a8fc  836370bf             and      dword ptr [rbx + 0x70], 0xffffffbf
000000014204a900  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
000000014204a905  4883c430             add      rsp, 0x30
000000014204a909  415f                 pop      r15
000000014204a90b  415e                 pop      r14
000000014204a90d  5f                   pop      rdi
000000014204a90e  5e                   pop      rsi
000000014204a90f  5d                   pop      rbp
000000014204a910  c3                   ret      
