; 0x140cb63c0..0x140cb67a0 linear .pdata disassembly
0000000140cb63c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cb63c5  55                   push     rbp
0000000140cb63c6  56                   push     rsi
0000000140cb63c7  57                   push     rdi
0000000140cb63c8  4154                 push     r12
0000000140cb63ca  4155                 push     r13
0000000140cb63cc  4156                 push     r14
0000000140cb63ce  4157                 push     r15
0000000140cb63d0  488bec               mov      rbp, rsp
0000000140cb63d3  4883ec60             sub      rsp, 0x60
0000000140cb63d7  488b5908             mov      rbx, qword ptr [rcx + 8]
0000000140cb63db  4c8d4d40             lea      r9, [rbp + 0x40]
0000000140cb63df  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb63e9  4c8d4550             lea      r8, [rbp + 0x50]
0000000140cb63ed  4803d8               add      rbx, rax
0000000140cb63f0  4c8be2               mov      r12, rdx
0000000140cb63f3  48c1cb22             ror      rbx, 0x22
0000000140cb63f7  488d55e0             lea      rdx, [rbp - 0x20]
0000000140cb63fb  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb6405  488bf1               mov      rsi, rcx
0000000140cb6408  4833d8               xor      rbx, rax
0000000140cb640b  488d4dd8             lea      rcx, [rbp - 0x28]
0000000140cb640f  48c1cb2b             ror      rbx, 0x2b
0000000140cb6413  e878253601           call     0x142018990
0000000140cb6418  448b4540             mov      r8d, dword ptr [rbp + 0x40]
0000000140cb641c  49bd3333333333333333 movabs   r13, 0x3333333333333333
0000000140cb6426  8b4d50               mov      ecx, dword ptr [rbp + 0x50]
0000000140cb6429  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb6431  4c8bf2               mov      r14, rdx
0000000140cb6434  482355e0             and      rdx, qword ptr [rbp - 0x20]
0000000140cb6438  4c2375d8             and      r14, qword ptr [rbp - 0x28]
0000000140cb643c  488bc2               mov      rax, rdx
0000000140cb643f  48d1e8               shr      rax, 1
0000000140cb6442  49d3ee               shr      r14, cl
0000000140cb6445  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb644f  4823c1               and      rax, rcx
0000000140cb6452  482bd0               sub      rdx, rax
0000000140cb6455  488bc2               mov      rax, rdx
0000000140cb6458  4923d5               and      rdx, r13
0000000140cb645b  48c1e802             shr      rax, 2
0000000140cb645f  4923c5               and      rax, r13
0000000140cb6462  4803c2               add      rax, rdx
0000000140cb6465  488bc8               mov      rcx, rax
0000000140cb6468  48c1e904             shr      rcx, 4
0000000140cb646c  4803c8               add      rcx, rax
0000000140cb646f  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb6479  4823c8               and      rcx, rax
0000000140cb647c  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb6486  480fafc8             imul     rcx, rax
0000000140cb648a  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb6493  48c1e938             shr      rcx, 0x38
0000000140cb6497  4803c8               add      rcx, rax
0000000140cb649a  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb64a1  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb64a5  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb64af  48c1ca38             ror      rdx, 0x38
0000000140cb64b3  488d4d58             lea      rcx, [rbp + 0x58]
0000000140cb64b7  4803d0               add      rdx, rax
0000000140cb64ba  488b05d730ec02       mov      rax, qword ptr [rip + 0x2ec30d7]
0000000140cb64c1  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb64c8  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb64d2  4833d0               xor      rdx, rax
0000000140cb64d5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb64df  482bd0               sub      rdx, rax
0000000140cb64e2  0fb6050a1cb902       movzx    eax, byte ptr [rip + 0x2b91c0a]
0000000140cb64e9  4833d0               xor      rdx, rax
0000000140cb64ec  48895558             mov      qword ptr [rbp + 0x58], rdx
0000000140cb64f0  e84bcf88ff           call     0x140543440
0000000140cb64f5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140cb6500  722a                 jb       0x140cb652c
0000000140cb6502  8ac9                 mov      cl, cl
0000000140cb6504  732c                 jae      0x140cb6532
0000000140cb6506  51                   push     rcx
0000000140cb6507  81c729a1ba60         add      edi, 0x60baa129
0000000140cb650d  0f8e722a0100         jle      0x140cc8f85
0000000140cb6513  81c257829b5c         add      edx, 0x5c9b8257
0000000140cb6519  81ee1d7bacd6         sub      esi, 0xd6ac7b1d
0000000140cb651f  0f8442590100         je       0x140ccbe67
0000000140cb6525  0f31                 rdtsc    
0000000140cb6527  83c6dd               add      esi, -0x23
0000000140cb652a  0f8272e10000         jb       0x140cc46a2
0000000140cb6530  54                   push     rsp
0000000140cb6531  e873040000           call     0x140cb69a9
0000000140cb6536  69b890eb00488b455841 imul     edi, dword ptr [rax + 0x4800eb90], 0x4158458b
0000000140cb6540  f7de                 neg      esi
0000000140cb6542  488bf8               mov      rdi, rax
0000000140cb6545  48c1e815             shr      rax, 0x15
0000000140cb6549  48c1e72b             shl      rdi, 0x2b
0000000140cb654d  480bf8               or       rdi, rax
0000000140cb6550  4963c6               movsxd   rax, r14d
0000000140cb6553  4823f8               and      rdi, rax
0000000140cb6556  7409                 je       0x140cb6561
0000000140cb6558  0fb787bc000000       movzx    eax, word ptr [rdi + 0xbc]
0000000140cb655f  eb05                 jmp      0x140cb6566
0000000140cb6561  b801000000           mov      eax, 1
0000000140cb6566  448bbed0100000       mov      r15d, dword ptr [rsi + 0x10d0]
0000000140cb656d  66894540             mov      word ptr [rbp + 0x40], ax
0000000140cb6571  410fbae717           bt       r15d, 0x17
0000000140cb6576  0f820c020000         jb       0x140cb6788
0000000140cb657c  488b5e08             mov      rbx, qword ptr [rsi + 8]
0000000140cb6580  4c8d4d58             lea      r9, [rbp + 0x58]
0000000140cb6584  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cb658e  4c8d45d0             lea      r8, [rbp - 0x30]
0000000140cb6592  4803d8               add      rbx, rax
0000000140cb6595  488d55f0             lea      rdx, [rbp - 0x10]
0000000140cb6599  48c1cb22             ror      rbx, 0x22
0000000140cb659d  488d4de8             lea      rcx, [rbp - 0x18]
0000000140cb65a1  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cb65ab  4181e70c008000       and      r15d, 0x80000c
0000000140cb65b2  4833d8               xor      rbx, rax
0000000140cb65b5  48c1cb2b             ror      rbx, 0x2b
0000000140cb65b9  e8526a0900           call     0x140d4d010
0000000140cb65be  448b4558             mov      r8d, dword ptr [rbp + 0x58]
0000000140cb65c2  8b4dd0               mov      ecx, dword ptr [rbp - 0x30]
0000000140cb65c5  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000140cb65cd  4c8bf2               mov      r14, rdx
0000000140cb65d0  482355f0             and      rdx, qword ptr [rbp - 0x10]
0000000140cb65d4  4c2375e8             and      r14, qword ptr [rbp - 0x18]
0000000140cb65d8  488bc2               mov      rax, rdx
0000000140cb65db  48d1e8               shr      rax, 1
0000000140cb65de  49d3ee               shr      r14, cl
0000000140cb65e1  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140cb65eb  4823c1               and      rax, rcx
0000000140cb65ee  482bd0               sub      rdx, rax
0000000140cb65f1  488bc2               mov      rax, rdx
0000000140cb65f4  4923d5               and      rdx, r13
0000000140cb65f7  48c1e802             shr      rax, 2
0000000140cb65fb  4923c5               and      rax, r13
0000000140cb65fe  4803c2               add      rax, rdx
0000000140cb6601  488bc8               mov      rcx, rax
0000000140cb6604  48c1e904             shr      rcx, 4
0000000140cb6608  4803c8               add      rcx, rax
0000000140cb660b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140cb6615  4823c8               and      rcx, rax
0000000140cb6618  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140cb6622  480fafc8             imul     rcx, rax
0000000140cb6626  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
0000000140cb662f  48c1e938             shr      rcx, 0x38
0000000140cb6633  4803c8               add      rcx, rax
0000000140cb6636  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
0000000140cb663d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140cb6641  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140cb664b  48c1ca38             ror      rdx, 0x38
0000000140cb664f  488d4d50             lea      rcx, [rbp + 0x50]
0000000140cb6653  4803d0               add      rdx, rax
0000000140cb6656  488b053b2fec02       mov      rax, qword ptr [rip + 0x2ec2f3b]
0000000140cb665d  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140cb6664  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140cb666e  4833d0               xor      rdx, rax
0000000140cb6671  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140cb667b  482bd0               sub      rdx, rax
0000000140cb667e  0fb6056e1ab902       movzx    eax, byte ptr [rip + 0x2b91a6e]
0000000140cb6685  4833d0               xor      rdx, rax
0000000140cb6688  48895550             mov      qword ptr [rbp + 0x50], rdx
0000000140cb668c  e8afcd88ff           call     0x140543440
0000000140cb6691  7e12                 jle      0x140cb66a5
0000000140cb6693  86e4                 xchg     ah, ah
0000000140cb6695  7f20                 jg       0x140cb66b7
0000000140cb6697  90                   nop      
0000000140cb6698  90                   nop      
0000000140cb6699  6690                 nop      
0000000140cb669b  c7c260cf7881         mov      edx, 0x8178cf60
0000000140cb66a1  83c740               add      edi, 0x40
0000000140cb66a4  e87e250100           call     0x140cc8c27
0000000140cb66a9  81e947054f99         sub      ecx, 0x994f0547
0000000140cb66af  e8cd310000           call     0x140cb9881
0000000140cb66b4  81e8bc907f12         sub      eax, 0x127f90bc
0000000140cb66ba  83c2e9               add      edx, -0x17
0000000140cb66bd  81c0cc7c3889         add      eax, 0x89387ccc
0000000140cb66c3  5d                   pop      rbp
0000000140cb66c4  c0b84acb09afd8       sar      byte ptr [rax - 0x50f634b6], 0xd8
0000000140cb66cb  25488b4550           and      eax, 0x50458b48
0000000140cb66d0  41f7de               neg      r14d
0000000140cb66d3  488bd8               mov      rbx, rax
0000000140cb66d6  48c1e815             shr      rax, 0x15
0000000140cb66da  48c1e32b             shl      rbx, 0x2b
0000000140cb66de  480bd8               or       rbx, rax
0000000140cb66e1  4963c6               movsxd   rax, r14d
0000000140cb66e4  4823d8               and      rbx, rax
0000000140cb66e7  740e                 je       0x140cb66f7
0000000140cb66e9  83bed01a000000       cmp      dword ptr [rsi + 0x1ad0], 0
0000000140cb66f0  7e05                 jle      0x140cb66f7
0000000140cb66f2  41b601               mov      r14b, 1
0000000140cb66f5  eb03                 jmp      0x140cb66fa
0000000140cb66f7  4532f6               xor      r14b, r14b
0000000140cb66fa  4585ff               test     r15d, r15d
0000000140cb66fd  7526                 jne      0x140cb6725
0000000140cb66ff  4584f6               test     r14b, r14b
0000000140cb6702  7521                 jne      0x140cb6725
0000000140cb6704  4885db               test     rbx, rbx
0000000140cb6707  741c                 je       0x140cb6725
0000000140cb6709  4438b3400d0000       cmp      byte ptr [rbx + 0xd40], r14b
0000000140cb6710  7413                 je       0x140cb6725
0000000140cb6712  488b03               mov      rax, qword ptr [rbx]
0000000140cb6715  488bcb               mov      rcx, rbx
0000000140cb6718  8b96e4000000         mov      edx, dword ptr [rsi + 0xe4]
0000000140cb671e  ff5058               call     qword ptr [rax + 0x58]
0000000140cb6721  84c0                 test     al, al
0000000140cb6723  7542                 jne      0x140cb6767
0000000140cb6725  0f57db               xorps    xmm3, xmm3
0000000140cb6728  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cb672d  4c8d4540             lea      r8, [rbp + 0x40]
0000000140cb6731  498bd4               mov      rdx, r12
0000000140cb6734  488bce               mov      rcx, rsi
0000000140cb6737  e8841f0000           call     0x140cb86c0
0000000140cb673c  4885ff               test     rdi, rdi
0000000140cb673f  740b                 je       0x140cb674c
0000000140cb6741  0fb74540             movzx    eax, word ptr [rbp + 0x40]
0000000140cb6745  668987bc000000       mov      word ptr [rdi + 0xbc], ax
0000000140cb674c  4885db               test     rbx, rbx
0000000140cb674f  740c                 je       0x140cb675d
0000000140cb6751  488b03               mov      rax, qword ptr [rbx]
0000000140cb6754  498bd4               mov      rdx, r12
0000000140cb6757  488bcb               mov      rcx, rbx
0000000140cb675a  ff5060               call     qword ptr [rax + 0x60]
0000000140cb675d  4585ff               test     r15d, r15d
0000000140cb6760  7526                 jne      0x140cb6788
0000000140cb6762  4584f6               test     r14b, r14b
0000000140cb6765  7521                 jne      0x140cb6788
0000000140cb6767  4885db               test     rbx, rbx
0000000140cb676a  741c                 je       0x140cb6788
0000000140cb676c  80bb400d000000       cmp      byte ptr [rbx + 0xd40], 0
0000000140cb6773  7413                 je       0x140cb6788
0000000140cb6775  488b03               mov      rax, qword ptr [rbx]
0000000140cb6778  498bd4               mov      rdx, r12
0000000140cb677b  448b86e4000000       mov      r8d, dword ptr [rsi + 0xe4]
0000000140cb6782  488bcb               mov      rcx, rbx
0000000140cb6785  ff5068               call     qword ptr [rax + 0x68]
0000000140cb6788  488b9c24a8000000     mov      rbx, qword ptr [rsp + 0xa8]
0000000140cb6790  4883c460             add      rsp, 0x60
0000000140cb6794  415f                 pop      r15
0000000140cb6796  415e                 pop      r14
0000000140cb6798  415d                 pop      r13
0000000140cb679a  415c                 pop      r12
0000000140cb679c  5f                   pop      rdi
0000000140cb679d  5e                   pop      rsi
0000000140cb679e  5d                   pop      rbp
0000000140cb679f  c3                   ret      
