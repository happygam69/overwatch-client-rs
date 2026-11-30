; 0x142cd4ef0..0x142cd4fe6 linear .pdata disassembly
0000000142cd4ef0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cd4ef5  57                   push     rdi
0000000142cd4ef6  4883ec20             sub      rsp, 0x20
0000000142cd4efa  488bc1               mov      rax, rcx
0000000142cd4efd  4c8bc2               mov      r8, rdx
0000000142cd4f00  48c1e830             shr      rax, 0x30
0000000142cd4f04  baff3f0000           mov      edx, 0x3fff
0000000142cd4f09  663bd0               cmp      dx, ax
0000000142cd4f0c  0f86c2000000         jbe      0x142cd4fd4
0000000142cd4f12  83f9ff               cmp      ecx, -1
0000000142cd4f15  0f84b9000000         je       0x142cd4fd4
0000000142cd4f1b  488bf8               mov      rdi, rax
0000000142cd4f1e  488b059bbc5c01       mov      rax, qword ptr [rip + 0x15cbc9b]
0000000142cd4f25  488b1cf8             mov      rbx, qword ptr [rax + rdi*8]
0000000142cd4f29  48b84ea0b22b7764d94c movabs   rax, 0x4cd964772bb2a04e
0000000142cd4f33  482bd8               sub      rbx, rax
0000000142cd4f36  48b85c26ccada50b6077 movabs   rax, 0x77600ba5adcc265c
0000000142cd4f40  4833d8               xor      rbx, rax
0000000142cd4f43  0f848b000000         je       0x142cd4fd4
0000000142cd4f49  85c9                 test     ecx, ecx
0000000142cd4f4b  0f8883000000         js       0x142cd4fd4
0000000142cd4f51  3b8bac020000         cmp      ecx, dword ptr [rbx + 0x2ac]
0000000142cd4f57  7d7b                 jge      0x142cd4fd4
0000000142cd4f59  4863c1               movsxd   rax, ecx
0000000142cd4f5c  488d1480             lea      rdx, [rax + rax*4]
0000000142cd4f60  488b83a0020000       mov      rax, qword ptr [rbx + 0x2a0]
0000000142cd4f67  48c1e204             shl      rdx, 4
0000000142cd4f6b  394c1020             cmp      dword ptr [rax + rdx + 0x20], ecx
0000000142cd4f6f  7563                 jne      0x142cd4fd4
0000000142cd4f71  48c1e920             shr      rcx, 0x20
0000000142cd4f75  663b4c1034           cmp      cx, word ptr [rax + rdx + 0x34]
0000000142cd4f7a  7558                 jne      0x142cd4fd4
0000000142cd4f7c  8b835c010000         mov      eax, dword ptr [rbx + 0x15c]
0000000142cd4f82  90                   nop      
0000000142cd4f83  85c0                 test     eax, eax
0000000142cd4f85  754d                 jne      0x142cd4fd4
0000000142cd4f87  488b8ba0020000       mov      rcx, qword ptr [rbx + 0x2a0]
0000000142cd4f8e  4803ca               add      rcx, rdx
0000000142cd4f91  488bd3               mov      rdx, rbx
0000000142cd4f94  e8b7f3ffff           call     0x142cd4350
0000000142cd4f99  448bc0               mov      r8d, eax
0000000142cd4f9c  83f8ff               cmp      eax, -1
0000000142cd4f9f  7433                 je       0x142cd4fd4
0000000142cd4fa1  4963c8               movsxd   rcx, r8d
0000000142cd4fa4  48c1e710             shl      rdi, 0x10
0000000142cd4fa8  488d1449             lea      rdx, [rcx + rcx*2]
0000000142cd4fac  488b8bb8020000       mov      rcx, qword ptr [rbx + 0x2b8]
0000000142cd4fb3  48c1e206             shl      rdx, 6
0000000142cd4fb7  0fb7840aa8000000     movzx    eax, word ptr [rdx + rcx + 0xa8]
0000000142cd4fbf  480bc7               or       rax, rdi
0000000142cd4fc2  48c1e020             shl      rax, 0x20
0000000142cd4fc6  490bc0               or       rax, r8
0000000142cd4fc9  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd4fce  4883c420             add      rsp, 0x20
0000000142cd4fd2  5f                   pop      rdi
0000000142cd4fd3  c3                   ret      
0000000142cd4fd4  488b05d57f9100       mov      rax, qword ptr [rip + 0x917fd5]
0000000142cd4fdb  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cd4fe0  4883c420             add      rsp, 0x20
0000000142cd4fe4  5f                   pop      rdi
0000000142cd4fe5  c3                   ret      
