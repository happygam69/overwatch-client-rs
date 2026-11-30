; 0x140cab3c0..0x140cab46c linear .pdata disassembly
0000000140cab3c0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab3c5  57                   push     rdi
0000000140cab3c6  4883ec20             sub      rsp, 0x20
0000000140cab3ca  8bfa                 mov      edi, edx
0000000140cab3cc  498bd8               mov      rbx, r8
0000000140cab3cf  ba20000000           mov      edx, 0x20
0000000140cab3d4  e8177f97ff           call     0x1406232f0
0000000140cab3d9  8bc8                 mov      ecx, eax
0000000140cab3db  4c8bc0               mov      r8, rax
0000000140cab3de  c1e91f               shr      ecx, 0x1f
0000000140cab3e1  48b8aaaaaaaaaaaaaaaa movabs   rax, 0xaaaaaaaaaaaaaaaa
0000000140cab3eb  880b                 mov      byte ptr [rbx], cl
0000000140cab3ed  410fbaf01f           btr      r8d, 0x1f
0000000140cab3f2  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cab3f7  8d4fff               lea      ecx, [rdi - 1]
0000000140cab3fa  4863d1               movsxd   rdx, ecx
0000000140cab3fd  488bca               mov      rcx, rdx
0000000140cab400  4803d2               add      rdx, rdx
0000000140cab403  48d1e9               shr      rcx, 1
0000000140cab406  4833d1               xor      rdx, rcx
0000000140cab409  4823d0               and      rdx, rax
0000000140cab40c  4833d1               xor      rdx, rcx
0000000140cab40f  48b9cccccccccccccccc movabs   rcx, 0xcccccccccccccccc
0000000140cab419  488bc2               mov      rax, rdx
0000000140cab41c  48c1e802             shr      rax, 2
0000000140cab420  488d149500000000     lea      rdx, [rdx*4]
0000000140cab428  4833d0               xor      rdx, rax
0000000140cab42b  4823d1               and      rdx, rcx
0000000140cab42e  4833d0               xor      rdx, rax
0000000140cab431  48b8f0f0f0f0f0f0f0f0 movabs   rax, 0xf0f0f0f0f0f0f0f0
0000000140cab43b  488bca               mov      rcx, rdx
0000000140cab43e  48c1e204             shl      rdx, 4
0000000140cab442  48c1e904             shr      rcx, 4
0000000140cab446  4833d1               xor      rdx, rcx
0000000140cab449  4823d0               and      rdx, rax
0000000140cab44c  48b8000000000000ff0f movabs   rax, 0xfff000000000000
0000000140cab456  4833d1               xor      rdx, rcx
0000000140cab459  480fca               bswap    rdx
0000000140cab45c  48c1ea04             shr      rdx, 4
0000000140cab460  4823c2               and      rax, rdx
0000000140cab463  490bc0               or       rax, r8
0000000140cab466  4883c420             add      rsp, 0x20
0000000140cab46a  5f                   pop      rdi
0000000140cab46b  c3                   ret      
