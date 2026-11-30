; 0x142cc3ea0..0x142cc3f4e linear .pdata disassembly
0000000142cc3ea0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cc3ea5  57                   push     rdi
0000000142cc3ea6  4883ec20             sub      rsp, 0x20
0000000142cc3eaa  b8ff3f0000           mov      eax, 0x3fff
0000000142cc3eaf  663bc1               cmp      ax, cx
0000000142cc3eb2  0f8684000000         jbe      0x142cc3f3c
0000000142cc3eb8  488b0501cd5d01       mov      rax, qword ptr [rip + 0x15dcd01]
0000000142cc3ebf  0fb7f9               movzx    edi, cx
0000000142cc3ec2  488b0cf8             mov      rcx, qword ptr [rax + rdi*8]
0000000142cc3ec6  48b8aac67ed91c7039c4 movabs   rax, 0xc439701cd97ec6aa
0000000142cc3ed0  483bc8               cmp      rcx, rax
0000000142cc3ed3  7467                 je       0x142cc3f3c
0000000142cc3ed5  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cc3edf  48bbb25f4dd4889b26b3 movabs   rbx, 0xb3269b88d44d5fb2
0000000142cc3ee9  4803d9               add      rbx, rcx
0000000142cc3eec  4833d8               xor      rbx, rax
0000000142cc3eef  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000142cc3ef5  90                   nop      
0000000142cc3ef6  85c0                 test     eax, eax
0000000142cc3ef8  7542                 jne      0x142cc3f3c
0000000142cc3efa  488bcb               mov      rcx, rbx
0000000142cc3efd  e89ec3ffff           call     0x142cc02a0
0000000142cc3f02  448bc0               mov      r8d, eax
0000000142cc3f05  83f8ff               cmp      eax, -1
0000000142cc3f08  7432                 je       0x142cc3f3c
0000000142cc3f0a  4963c8               movsxd   rcx, r8d
0000000142cc3f0d  4869d1e0000000       imul     rdx, rcx, 0xe0
0000000142cc3f14  488b8b90030000       mov      rcx, qword ptr [rbx + 0x390]
0000000142cc3f1b  48c1e710             shl      rdi, 0x10
0000000142cc3f1f  0fb7840ad0000000     movzx    eax, word ptr [rdx + rcx + 0xd0]
0000000142cc3f27  480bc7               or       rax, rdi
0000000142cc3f2a  48c1e020             shl      rax, 0x20
0000000142cc3f2e  490bc0               or       rax, r8
0000000142cc3f31  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc3f36  4883c420             add      rsp, 0x20
0000000142cc3f3a  5f                   pop      rdi
0000000142cc3f3b  c3                   ret      
0000000142cc3f3c  488b05e58b9200       mov      rax, qword ptr [rip + 0x928be5]
0000000142cc3f43  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cc3f48  4883c420             add      rsp, 0x20
0000000142cc3f4c  5f                   pop      rdi
0000000142cc3f4d  c3                   ret      
