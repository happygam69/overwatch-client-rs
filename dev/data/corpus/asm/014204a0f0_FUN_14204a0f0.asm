; 0x14204a0f0..0x14204a2ec linear .pdata disassembly
000000014204a0f0  4053                 push     rbx
000000014204a0f2  56                   push     rsi
000000014204a0f3  57                   push     rdi
000000014204a0f4  4883ec30             sub      rsp, 0x30
000000014204a0f8  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204a0fc  4c8d4c2450           lea      r9, [rsp + 0x50]
000000014204a101  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204a10b  4c8d442458           lea      r8, [rsp + 0x58]
000000014204a110  4803d8               add      rbx, rax
000000014204a113  488d542420           lea      rdx, [rsp + 0x20]
000000014204a118  48c1cb22             ror      rbx, 0x22
000000014204a11c  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204a126  4833d8               xor      rbx, rax
000000014204a129  488bf9               mov      rdi, rcx
000000014204a12c  488d4c2468           lea      rcx, [rsp + 0x68]
000000014204a131  48c1cb2b             ror      rbx, 0x2b
000000014204a135  e8467efbff           call     0x142001f80
000000014204a13a  448b442450           mov      r8d, dword ptr [rsp + 0x50]
000000014204a13f  8b4c2458             mov      ecx, dword ptr [rsp + 0x58]
000000014204a143  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204a14b  488bf2               mov      rsi, rdx
000000014204a14e  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204a153  4823742468           and      rsi, qword ptr [rsp + 0x68]
000000014204a158  488bc2               mov      rax, rdx
000000014204a15b  48d1e8               shr      rax, 1
000000014204a15e  48d3ee               shr      rsi, cl
000000014204a161  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204a16b  4823c1               and      rax, rcx
000000014204a16e  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204a178  482bd0               sub      rdx, rax
000000014204a17b  488bc2               mov      rax, rdx
000000014204a17e  4823d1               and      rdx, rcx
000000014204a181  48c1e802             shr      rax, 2
000000014204a185  4823c1               and      rax, rcx
000000014204a188  4803c2               add      rax, rdx
000000014204a18b  488bc8               mov      rcx, rax
000000014204a18e  48c1e904             shr      rcx, 4
000000014204a192  4803c8               add      rcx, rax
000000014204a195  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204a19f  4823c8               and      rcx, rax
000000014204a1a2  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204a1ac  480fafc8             imul     rcx, rax
000000014204a1b0  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204a1b9  48c1e938             shr      rcx, 0x38
000000014204a1bd  4803c8               add      rcx, rax
000000014204a1c0  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204a1c7  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204a1cb  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204a1d5  48c1ca38             ror      rdx, 0x38
000000014204a1d9  488d4c2460           lea      rcx, [rsp + 0x60]
000000014204a1de  4803d0               add      rdx, rax
000000014204a1e1  488b05b0f3b201       mov      rax, qword ptr [rip + 0x1b2f3b0]
000000014204a1e8  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204a1ef  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204a1f9  4833d0               xor      rdx, rax
000000014204a1fc  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204a206  482bd0               sub      rdx, rax
000000014204a209  0fb605e3de7f01       movzx    eax, byte ptr [rip + 0x17fdee3]
000000014204a210  4833d0               xor      rdx, rax
000000014204a213  4889542460           mov      qword ptr [rsp + 0x60], rdx
000000014204a218  e823924ffe           call     0x140543440
000000014204a21d  0f1f00               nop      dword ptr [rax]
000000014204a220  7c37                 jl       0x14204a259
000000014204a222  86db                 xchg     bl, bl
000000014204a224  7d0e                 jge      0x14204a234
000000014204a226  0f81e14b0000         jno      0x14204ee0d
000000014204a22c  81c1d3b26b85         add      ecx, 0x856bb2d3
000000014204a232  0f877d250000         ja       0x14204c7b5
000000014204a238  80c0fd               add      al, 0xfd
000000014204a23b  0f8bf1920000         jnp      0x142053532
000000014204a241  81eb5c1b3931         sub      ebx, 0x31391b5c
000000014204a247  0f8a47110100         jp       0x14205b394
000000014204a24d  7b68                 jnp      0x14204a2b7
000000014204a24f  54                   push     rsp
000000014204a250  83c614               add      esi, 0x14
000000014204a253  c6c05c               mov      al, 0x5c
000000014204a256  c18f157c00488b       ror      dword ptr [rdi + 0x48007c15], 0x8b
000000014204a25d  442460               and      al, 0x60
000000014204a260  f7de                 neg      esi
000000014204a262  488bd8               mov      rbx, rax
000000014204a265  48c1e815             shr      rax, 0x15
000000014204a269  48c1e32b             shl      rbx, 0x2b
000000014204a26d  480bd8               or       rbx, rax
000000014204a270  4863c6               movsxd   rax, esi
000000014204a273  4823d8               and      rbx, rax
000000014204a276  f7477000010000       test     dword ptr [rdi + 0x70], 0x100
000000014204a27d  7465                 je       0x14204a2e4
000000014204a27f  48b8bf4a99c0b8e0d389 movabs   rax, 0x89d3e0b8c0994abf
000000014204a289  48b92c1d87cfd15a48b2 movabs   rcx, 0xb2485ad1cf871d2c
000000014204a293  48030dee4c9601       add      rcx, qword ptr [rip + 0x1964cee]
000000014204a29a  488bd7               mov      rdx, rdi
000000014204a29d  4833c8               xor      rcx, rax
000000014204a2a0  48b8b06eab40e3880b82 movabs   rax, 0x820b88e340ab6eb0
000000014204a2aa  4803c8               add      rcx, rax
000000014204a2ad  488b01               mov      rax, qword ptr [rcx]
000000014204a2b0  ff90e0070000         call     qword ptr [rax + 0x7e0]
000000014204a2b6  84c0                 test     al, al
000000014204a2b8  740f                 je       0x14204a2c9
000000014204a2ba  816770fffeffff       and      dword ptr [rdi + 0x70], 0xfffffeff
000000014204a2c1  488bcb               mov      rcx, rbx
000000014204a2c4  e8877efbff           call     0x142002150
000000014204a2c9  ff8738010000         inc      dword ptr [rdi + 0x138]
000000014204a2cf  488bd3               mov      rdx, rbx
000000014204a2d2  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
000000014204a2d8  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
000000014204a2df  e8dc01e3ff           call     0x141e7a4c0
000000014204a2e4  4883c430             add      rsp, 0x30
000000014204a2e8  5f                   pop      rdi
000000014204a2e9  5e                   pop      rsi
000000014204a2ea  5b                   pop      rbx
000000014204a2eb  c3                   ret      
