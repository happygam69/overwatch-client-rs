; 0x1424ce680..0x1424cebc5 linear .pdata disassembly
00000001424ce680  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424ce685  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424ce68a  4c894c2420           mov      qword ptr [rsp + 0x20], r9
00000001424ce68f  55                   push     rbp
00000001424ce690  57                   push     rdi
00000001424ce691  4156                 push     r14
00000001424ce693  488bec               mov      rbp, rsp
00000001424ce696  4883ec20             sub      rsp, 0x20
00000001424ce69a  0fb602               movzx    eax, byte ptr [rdx]
00000001424ce69d  442bc2               sub      r8d, edx
00000001424ce6a0  488b7d40             mov      rdi, qword ptr [rbp + 0x40]
00000001424ce6a4  498bd9               mov      rbx, r9
00000001424ce6a7  4c8bda               mov      r11, rdx
00000001424ce6aa  488bf1               mov      rsi, rcx
00000001424ce6ad  3c61                 cmp      al, 0x61
00000001424ce6af  0f8448030000         je       0x1424ce9fd
00000001424ce6b5  3c66                 cmp      al, 0x66
00000001424ce6b7  0f8473020000         je       0x1424ce930
00000001424ce6bd  3c70                 cmp      al, 0x70
00000001424ce6bf  0f854d040000         jne      0x1424ceb12
00000001424ce6c5  458bc8               mov      r9d, r8d
00000001424ce6c8  4c8d35393ffa00       lea      r14, [rip + 0xfa3f39]
00000001424ce6cf  418bc8               mov      ecx, r8d
00000001424ce6d2  498bc6               mov      rax, r14
00000001424ce6d5  4585c0               test     r8d, r8d
00000001424ce6d8  741e                 je       0x1424ce6f8
00000001424ce6da  4c8bd2               mov      r10, rdx
00000001424ce6dd  4d2bd6               sub      r10, r14
00000001424ce6e0  420fb61410           movzx    edx, byte ptr [rax + r10]
00000001424ce6e5  48ffc9               dec      rcx
00000001424ce6e8  3a10                 cmp      dl, byte ptr [rax]
00000001424ce6ea  7519                 jne      0x1424ce705
00000001424ce6ec  84d2                 test     dl, dl
00000001424ce6ee  7408                 je       0x1424ce6f8
00000001424ce6f0  48ffc0               inc      rax
00000001424ce6f3  4885c9               test     rcx, rcx
00000001424ce6f6  75e8                 jne      0x1424ce6e0
00000001424ce6f8  4c8b4e08             mov      r9, qword ptr [rsi + 8]
00000001424ce6fc  4983c130             add      r9, 0x30
00000001424ce700  e937030000           jmp      0x1424cea3c
00000001424ce705  4c8d350c3ffa00       lea      r14, [rip + 0xfa3f0c]
00000001424ce70c  4d8bd3               mov      r10, r11
00000001424ce70f  498bc6               mov      rax, r14
00000001424ce712  4d2bd6               sub      r10, r14
00000001424ce715  498bd1               mov      rdx, r9
00000001424ce718  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424ce720  420fb60c10           movzx    ecx, byte ptr [rax + r10]
00000001424ce725  48ffca               dec      rdx
00000001424ce728  3a08                 cmp      cl, byte ptr [rax]
00000001424ce72a  7528                 jne      0x1424ce754
00000001424ce72c  84c9                 test     cl, cl
00000001424ce72e  7408                 je       0x1424ce738
00000001424ce730  48ffc0               inc      rax
00000001424ce733  4885d2               test     rdx, rdx
00000001424ce736  75e8                 jne      0x1424ce720
00000001424ce738  4c8b4e08             mov      r9, qword ptr [rsi + 8]
00000001424ce73c  488d5538             lea      rdx, [rbp + 0x38]
00000001424ce740  4983c148             add      r9, 0x48
00000001424ce744  4c8bc7               mov      r8, rdi
00000001424ce747  498bce               mov      rcx, r14
00000001424ce74a  e841ddffff           call     0x1424cc490
00000001424ce74f  e9f7020000           jmp      0x1424cea4b
00000001424ce754  488d05dd3efa00       lea      rax, [rip + 0xfa3edd]
00000001424ce75b  4d8bd3               mov      r10, r11
00000001424ce75e  4c2bd0               sub      r10, rax
00000001424ce761  498bd1               mov      rdx, r9
00000001424ce764  420fb60c10           movzx    ecx, byte ptr [rax + r10]
00000001424ce769  48ffca               dec      rdx
00000001424ce76c  3a08                 cmp      cl, byte ptr [rax]
00000001424ce76e  7575                 jne      0x1424ce7e5
00000001424ce770  84c9                 test     cl, cl
00000001424ce772  7408                 je       0x1424ce77c
00000001424ce774  48ffc0               inc      rax
00000001424ce777  4885d2               test     rdx, rdx
00000001424ce77a  75e8                 jne      0x1424ce764
00000001424ce77c  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce780  4983c078             add      r8, 0x78
00000001424ce784  483bdf               cmp      rbx, rdi
00000001424ce787  0f83e1030000         jae      0x1424ceb6e
00000001424ce78d  0f1f00               nop      dword ptr [rax]
00000001424ce790  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce793  3c20                 cmp      al, 0x20
00000001424ce795  7406                 je       0x1424ce79d
00000001424ce797  2c09                 sub      al, 9
00000001424ce799  3c04                 cmp      al, 4
00000001424ce79b  770f                 ja       0x1424ce7ac
00000001424ce79d  48ffc3               inc      rbx
00000001424ce7a0  483bdf               cmp      rbx, rdi
00000001424ce7a3  72eb                 jb       0x1424ce790
00000001424ce7a5  32c0                 xor      al, al
00000001424ce7a7  e99f020000           jmp      0x1424cea4b
00000001424ce7ac  483bdf               cmp      rbx, rdi
00000001424ce7af  0f83b9030000         jae      0x1424ceb6e
00000001424ce7b5  482bfb               sub      rdi, rbx
00000001424ce7b8  c6452800             mov      byte ptr [rbp + 0x28], 0
00000001424ce7bc  488bd7               mov      rdx, rdi
00000001424ce7bf  4c8d4d28             lea      r9, [rbp + 0x28]
00000001424ce7c3  488bcb               mov      rcx, rbx
00000001424ce7c6  e80508fcff           call     0x14248efd0
00000001424ce7cb  807d2800             cmp      byte ptr [rbp + 0x28], 0
00000001424ce7cf  0f8599030000         jne      0x1424ceb6e
00000001424ce7d5  4885c0               test     rax, rax
00000001424ce7d8  0f8490030000         je       0x1424ceb6e
00000001424ce7de  b001                 mov      al, 1
00000001424ce7e0  e966020000           jmp      0x1424cea4b
00000001424ce7e5  488d05643efa00       lea      rax, [rip + 0xfa3e64]
00000001424ce7ec  4d8bd3               mov      r10, r11
00000001424ce7ef  4c2bd0               sub      r10, rax
00000001424ce7f2  498bd1               mov      rdx, r9
00000001424ce7f5  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001424ce800  410fb60c02           movzx    ecx, byte ptr [r10 + rax]
00000001424ce805  48ffca               dec      rdx
00000001424ce808  3a08                 cmp      cl, byte ptr [rax]
00000001424ce80a  7564                 jne      0x1424ce870
00000001424ce80c  84c9                 test     cl, cl
00000001424ce80e  7408                 je       0x1424ce818
00000001424ce810  48ffc0               inc      rax
00000001424ce813  4885d2               test     rdx, rdx
00000001424ce816  75e8                 jne      0x1424ce800
00000001424ce818  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce81c  4981c088000000       add      r8, 0x88
00000001424ce823  483bdf               cmp      rbx, rdi
00000001424ce826  0f8342030000         jae      0x1424ceb6e
00000001424ce82c  0f1f4000             nop      dword ptr [rax]
00000001424ce830  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce833  3c20                 cmp      al, 0x20
00000001424ce835  7406                 je       0x1424ce83d
00000001424ce837  2c09                 sub      al, 9
00000001424ce839  3c04                 cmp      al, 4
00000001424ce83b  770f                 ja       0x1424ce84c
00000001424ce83d  48ffc3               inc      rbx
00000001424ce840  483bdf               cmp      rbx, rdi
00000001424ce843  72eb                 jb       0x1424ce830
00000001424ce845  32c0                 xor      al, al
00000001424ce847  e9ff010000           jmp      0x1424cea4b
00000001424ce84c  483bdf               cmp      rbx, rdi
00000001424ce84f  0f8319030000         jae      0x1424ceb6e
00000001424ce855  482bfb               sub      rdi, rbx
00000001424ce858  c6452800             mov      byte ptr [rbp + 0x28], 0
00000001424ce85c  488bd7               mov      rdx, rdi
00000001424ce85f  4c8d4d28             lea      r9, [rbp + 0x28]
00000001424ce863  488bcb               mov      rcx, rbx
00000001424ce866  e8b5261d00           call     0x1426a0f20
00000001424ce86b  e95bffffff           jmp      0x1424ce7cb
00000001424ce870  488d05f93dfa00       lea      rax, [rip + 0xfa3df9]
00000001424ce877  4d8bd3               mov      r10, r11
00000001424ce87a  4c2bd0               sub      r10, rax
00000001424ce87d  498bd1               mov      rdx, r9
00000001424ce880  410fb60c02           movzx    ecx, byte ptr [r10 + rax]
00000001424ce885  48ffca               dec      rdx
00000001424ce888  3a08                 cmp      cl, byte ptr [rax]
00000001424ce88a  7544                 jne      0x1424ce8d0
00000001424ce88c  84c9                 test     cl, cl
00000001424ce88e  7408                 je       0x1424ce898
00000001424ce890  48ffc0               inc      rax
00000001424ce893  4885d2               test     rdx, rdx
00000001424ce896  75e8                 jne      0x1424ce880
00000001424ce898  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce89c  4981c0a8000000       add      r8, 0xa8
00000001424ce8a3  483bdf               cmp      rbx, rdi
00000001424ce8a6  0f83c2020000         jae      0x1424ceb6e
00000001424ce8ac  0f1f4000             nop      dword ptr [rax]
00000001424ce8b0  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce8b3  3c20                 cmp      al, 0x20
00000001424ce8b5  740a                 je       0x1424ce8c1
00000001424ce8b7  2c09                 sub      al, 9
00000001424ce8b9  3c04                 cmp      al, 4
00000001424ce8bb  0f87ebfeffff         ja       0x1424ce7ac
00000001424ce8c1  48ffc3               inc      rbx
00000001424ce8c4  483bdf               cmp      rbx, rdi
00000001424ce8c7  72e7                 jb       0x1424ce8b0
00000001424ce8c9  32c0                 xor      al, al
00000001424ce8cb  e97b010000           jmp      0x1424cea4b
00000001424ce8d0  488d05b13dfa00       lea      rax, [rip + 0xfa3db1]
00000001424ce8d7  4c2bd8               sub      r11, rax
00000001424ce8da  660f1f440000         nop      word ptr [rax + rax]
00000001424ce8e0  410fb60c03           movzx    ecx, byte ptr [r11 + rax]
00000001424ce8e5  49ffc9               dec      r9
00000001424ce8e8  3a08                 cmp      cl, byte ptr [rax]
00000001424ce8ea  0f8522020000         jne      0x1424ceb12
00000001424ce8f0  84c9                 test     cl, cl
00000001424ce8f2  7408                 je       0x1424ce8fc
00000001424ce8f4  48ffc0               inc      rax
00000001424ce8f7  4d85c9               test     r9, r9
00000001424ce8fa  75e4                 jne      0x1424ce8e0
00000001424ce8fc  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce900  4981c0b8000000       add      r8, 0xb8
00000001424ce907  483bdf               cmp      rbx, rdi
00000001424ce90a  0f835e020000         jae      0x1424ceb6e
00000001424ce910  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce913  3c20                 cmp      al, 0x20
00000001424ce915  740a                 je       0x1424ce921
00000001424ce917  2c09                 sub      al, 9
00000001424ce919  3c04                 cmp      al, 4
00000001424ce91b  0f872bffffff         ja       0x1424ce84c
00000001424ce921  48ffc3               inc      rbx
00000001424ce924  483bdf               cmp      rbx, rdi
00000001424ce927  72e7                 jb       0x1424ce910
00000001424ce929  32c0                 xor      al, al
00000001424ce92b  e91b010000           jmp      0x1424cea4b
00000001424ce930  418bd0               mov      edx, r8d
00000001424ce933  488d05ae3cfa00       lea      rax, [rip + 0xfa3cae]
00000001424ce93a  418bc8               mov      ecx, r8d
00000001424ce93d  4585c0               test     r8d, r8d
00000001424ce940  7428                 je       0x1424ce96a
00000001424ce942  4d8bd3               mov      r10, r11
00000001424ce945  4c2bd0               sub      r10, rax
00000001424ce948  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424ce950  450fb60402           movzx    r8d, byte ptr [r10 + rax]
00000001424ce955  48ffc9               dec      rcx
00000001424ce958  443a00               cmp      r8b, byte ptr [rax]
00000001424ce95b  7543                 jne      0x1424ce9a0
00000001424ce95d  4584c0               test     r8b, r8b
00000001424ce960  7408                 je       0x1424ce96a
00000001424ce962  48ffc0               inc      rax
00000001424ce965  4885c9               test     rcx, rcx
00000001424ce968  75e6                 jne      0x1424ce950
00000001424ce96a  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce96e  4981c090000000       add      r8, 0x90
00000001424ce975  483bdf               cmp      rbx, rdi
00000001424ce978  0f83f0010000         jae      0x1424ceb6e
00000001424ce97e  6690                 nop      
00000001424ce980  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce983  3c20                 cmp      al, 0x20
00000001424ce985  740a                 je       0x1424ce991
00000001424ce987  2c09                 sub      al, 9
00000001424ce989  3c04                 cmp      al, 4
00000001424ce98b  0f871bfeffff         ja       0x1424ce7ac
00000001424ce991  48ffc3               inc      rbx
00000001424ce994  483bdf               cmp      rbx, rdi
00000001424ce997  72e7                 jb       0x1424ce980
00000001424ce999  32c0                 xor      al, al
00000001424ce99b  e9ab000000           jmp      0x1424cea4b
00000001424ce9a0  488d05513cfa00       lea      rax, [rip + 0xfa3c51]
00000001424ce9a7  4c2bd8               sub      r11, rax
00000001424ce9aa  660f1f440000         nop      word ptr [rax + rax]
00000001424ce9b0  410fb60c03           movzx    ecx, byte ptr [r11 + rax]
00000001424ce9b5  48ffca               dec      rdx
00000001424ce9b8  3a08                 cmp      cl, byte ptr [rax]
00000001424ce9ba  0f8552010000         jne      0x1424ceb12
00000001424ce9c0  84c9                 test     cl, cl
00000001424ce9c2  7408                 je       0x1424ce9cc
00000001424ce9c4  48ffc0               inc      rax
00000001424ce9c7  4885d2               test     rdx, rdx
00000001424ce9ca  75e4                 jne      0x1424ce9b0
00000001424ce9cc  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ce9d0  4981c0a0000000       add      r8, 0xa0
00000001424ce9d7  483bdf               cmp      rbx, rdi
00000001424ce9da  0f838e010000         jae      0x1424ceb6e
00000001424ce9e0  0fb603               movzx    eax, byte ptr [rbx]
00000001424ce9e3  3c20                 cmp      al, 0x20
00000001424ce9e5  740a                 je       0x1424ce9f1
00000001424ce9e7  2c09                 sub      al, 9
00000001424ce9e9  3c04                 cmp      al, 4
00000001424ce9eb  0f875bfeffff         ja       0x1424ce84c
00000001424ce9f1  48ffc3               inc      rbx
00000001424ce9f4  483bdf               cmp      rbx, rdi
00000001424ce9f7  72e7                 jb       0x1424ce9e0
00000001424ce9f9  32c0                 xor      al, al
00000001424ce9fb  eb4e                 jmp      0x1424cea4b
00000001424ce9fd  4c8d358c3bfa00       lea      r14, [rip + 0xfa3b8c]
00000001424cea04  498bc8               mov      rcx, r8
00000001424cea07  498bc6               mov      rax, r14
00000001424cea0a  4d85c0               test     r8, r8
00000001424cea0d  7429                 je       0x1424cea38
00000001424cea0f  4d8bd3               mov      r10, r11
00000001424cea12  4d2bd6               sub      r10, r14
00000001424cea15  6666660f1f840000000000 nop      word ptr [rax + rax]
00000001424cea20  410fb61402           movzx    edx, byte ptr [r10 + rax]
00000001424cea25  48ffc9               dec      rcx
00000001424cea28  3a10                 cmp      dl, byte ptr [rax]
00000001424cea2a  7532                 jne      0x1424cea5e
00000001424cea2c  84d2                 test     dl, dl
00000001424cea2e  7408                 je       0x1424cea38
00000001424cea30  48ffc0               inc      rax
00000001424cea33  4885c9               test     rcx, rcx
00000001424cea36  75e8                 jne      0x1424cea20
00000001424cea38  4c8b4e08             mov      r9, qword ptr [rsi + 8]
00000001424cea3c  4c8bc7               mov      r8, rdi
00000001424cea3f  488d5538             lea      rdx, [rbp + 0x38]
00000001424cea43  498bce               mov      rcx, r14
00000001424cea46  e845d9ffff           call     0x1424cc390
00000001424cea4b  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001424cea50  488b742450           mov      rsi, qword ptr [rsp + 0x50]
00000001424cea55  4883c420             add      rsp, 0x20
00000001424cea59  415e                 pop      r14
00000001424cea5b  5f                   pop      rdi
00000001424cea5c  5d                   pop      rbp
00000001424cea5d  c3                   ret      
00000001424cea5e  488d053b3bfa00       lea      rax, [rip + 0xfa3b3b]
00000001424cea65  4d8bd3               mov      r10, r11
00000001424cea68  4c2bd0               sub      r10, rax
00000001424cea6b  498bd0               mov      rdx, r8
00000001424cea6e  6690                 nop      
00000001424cea70  410fb60c02           movzx    ecx, byte ptr [r10 + rax]
00000001424cea75  48ffca               dec      rdx
00000001424cea78  3a08                 cmp      cl, byte ptr [rax]
00000001424cea7a  0f8599000000         jne      0x1424ceb19
00000001424cea80  84c9                 test     cl, cl
00000001424cea82  7408                 je       0x1424cea8c
00000001424cea84  48ffc0               inc      rax
00000001424cea87  4885d2               test     rdx, rdx
00000001424cea8a  75e4                 jne      0x1424cea70
00000001424cea8c  488b7608             mov      rsi, qword ptr [rsi + 8]
00000001424cea90  483bdf               cmp      rbx, rdi
00000001424cea93  737d                 jae      0x1424ceb12
00000001424cea95  8b5628               mov      edx, dword ptr [rsi + 0x28]
00000001424cea98  3b562c               cmp      edx, dword ptr [rsi + 0x2c]
00000001424cea9b  750b                 jne      0x1424ceaa8
00000001424cea9d  ffc2                 inc      edx
00000001424cea9f  488d4e18             lea      rcx, [rsi + 0x18]
00000001424ceaa3  e86897ebff           call     0x142388210
00000001424ceaa8  8b4e28               mov      ecx, dword ptr [rsi + 0x28]
00000001424ceaab  488b4620             mov      rax, qword ptr [rsi + 0x20]
00000001424ceaaf  4c8d04c8             lea      r8, [rax + rcx*8]
00000001424ceab3  33c0                 xor      eax, eax
00000001424ceab5  498900               mov      qword ptr [r8], rax
00000001424ceab8  ff4628               inc      dword ptr [rsi + 0x28]
00000001424ceabb  483bdf               cmp      rbx, rdi
00000001424ceabe  0f83aa000000         jae      0x1424ceb6e
00000001424ceac4  0fb603               movzx    eax, byte ptr [rbx]
00000001424ceac7  3c20                 cmp      al, 0x20
00000001424ceac9  7406                 je       0x1424cead1
00000001424ceacb  2c09                 sub      al, 9
00000001424ceacd  3c04                 cmp      al, 4
00000001424ceacf  770f                 ja       0x1424ceae0
00000001424cead1  48ffc3               inc      rbx
00000001424cead4  483bdf               cmp      rbx, rdi
00000001424cead7  72eb                 jb       0x1424ceac4
00000001424cead9  32c0                 xor      al, al
00000001424ceadb  e96bffffff           jmp      0x1424cea4b
00000001424ceae0  483bdf               cmp      rbx, rdi
00000001424ceae3  0f8385000000         jae      0x1424ceb6e
00000001424ceae9  488bd7               mov      rdx, rdi
00000001424ceaec  c6452800             mov      byte ptr [rbp + 0x28], 0
00000001424ceaf0  482bd3               sub      rdx, rbx
00000001424ceaf3  4c8d4d28             lea      r9, [rbp + 0x28]
00000001424ceaf7  488bcb               mov      rcx, rbx
00000001424ceafa  e821241d00           call     0x1426a0f20
00000001424ceaff  807d2800             cmp      byte ptr [rbp + 0x28], 0
00000001424ceb03  7569                 jne      0x1424ceb6e
00000001424ceb05  4885c0               test     rax, rax
00000001424ceb08  7464                 je       0x1424ceb6e
00000001424ceb0a  4803d8               add      rbx, rax
00000001424ceb0d  483bdf               cmp      rbx, rdi
00000001424ceb10  7283                 jb       0x1424cea95
00000001424ceb12  b001                 mov      al, 1
00000001424ceb14  e932ffffff           jmp      0x1424cea4b
00000001424ceb19  488d05983afa00       lea      rax, [rip + 0xfa3a98]
00000001424ceb20  4d8bd3               mov      r10, r11
00000001424ceb23  4c2bd0               sub      r10, rax
00000001424ceb26  498bd0               mov      rdx, r8
00000001424ceb29  0f1f8000000000       nop      dword ptr [rax]
00000001424ceb30  410fb60c02           movzx    ecx, byte ptr [r10 + rax]
00000001424ceb35  48ffca               dec      rdx
00000001424ceb38  3a08                 cmp      cl, byte ptr [rax]
00000001424ceb3a  7539                 jne      0x1424ceb75
00000001424ceb3c  84c9                 test     cl, cl
00000001424ceb3e  7408                 je       0x1424ceb48
00000001424ceb40  48ffc0               inc      rax
00000001424ceb43  4885d2               test     rdx, rdx
00000001424ceb46  75e8                 jne      0x1424ceb30
00000001424ceb48  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ceb4c  4983c060             add      r8, 0x60
00000001424ceb50  483bdf               cmp      rbx, rdi
00000001424ceb53  7319                 jae      0x1424ceb6e
00000001424ceb55  0fb603               movzx    eax, byte ptr [rbx]
00000001424ceb58  3c20                 cmp      al, 0x20
00000001424ceb5a  740a                 je       0x1424ceb66
00000001424ceb5c  2c09                 sub      al, 9
00000001424ceb5e  3c04                 cmp      al, 4
00000001424ceb60  0f8746fcffff         ja       0x1424ce7ac
00000001424ceb66  48ffc3               inc      rbx
00000001424ceb69  483bdf               cmp      rbx, rdi
00000001424ceb6c  72e7                 jb       0x1424ceb55
00000001424ceb6e  32c0                 xor      al, al
00000001424ceb70  e9d6feffff           jmp      0x1424cea4b
00000001424ceb75  488d054c3afa00       lea      rax, [rip + 0xfa3a4c]
00000001424ceb7c  4c2bd8               sub      r11, rax
00000001424ceb7f  90                   nop      
00000001424ceb80  410fb60c03           movzx    ecx, byte ptr [r11 + rax]
00000001424ceb85  49ffc8               dec      r8
00000001424ceb88  3a08                 cmp      cl, byte ptr [rax]
00000001424ceb8a  7586                 jne      0x1424ceb12
00000001424ceb8c  84c9                 test     cl, cl
00000001424ceb8e  7408                 je       0x1424ceb98
00000001424ceb90  48ffc0               inc      rax
00000001424ceb93  4d85c0               test     r8, r8
00000001424ceb96  75e8                 jne      0x1424ceb80
00000001424ceb98  4c8b4608             mov      r8, qword ptr [rsi + 8]
00000001424ceb9c  4983c070             add      r8, 0x70
00000001424ceba0  483bdf               cmp      rbx, rdi
00000001424ceba3  73c9                 jae      0x1424ceb6e
00000001424ceba5  0fb603               movzx    eax, byte ptr [rbx]
00000001424ceba8  3c20                 cmp      al, 0x20
00000001424cebaa  740a                 je       0x1424cebb6
00000001424cebac  2c09                 sub      al, 9
00000001424cebae  3c04                 cmp      al, 4
00000001424cebb0  0f8796fcffff         ja       0x1424ce84c
00000001424cebb6  48ffc3               inc      rbx
00000001424cebb9  483bdf               cmp      rbx, rdi
00000001424cebbc  72e7                 jb       0x1424ceba5
00000001424cebbe  32c0                 xor      al, al
00000001424cebc0  e986feffff           jmp      0x1424cea4b
