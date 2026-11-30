; 0x140cab2a0..0x140cab3b9 linear .pdata disassembly
0000000140cab2a0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab2a5  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cab2aa  57                   push     rdi
0000000140cab2ab  4883ec20             sub      rsp, 0x20
0000000140cab2af  8b5918               mov      ebx, dword ptr [rcx + 0x18]
0000000140cab2b2  4c8d1d4f78bc02       lea      r11, [rip + 0x2bc784f]
0000000140cab2b9  8bf2                 mov      esi, edx
0000000140cab2bb  4c8bc1               mov      r8, rcx
0000000140cab2be  4533d2               xor      r10d, r10d
0000000140cab2c1  418b401c             mov      eax, dword ptr [r8 + 0x1c]
0000000140cab2c5  418b3b               mov      edi, dword ptr [r11]
0000000140cab2c8  3bc3                 cmp      eax, ebx
0000000140cab2ca  7339                 jae      0x140cab305
0000000140cab2cc  4d8b4808             mov      r9, qword ptr [r8 + 8]
0000000140cab2d0  8d5001               lea      edx, [rax + 1]
0000000140cab2d3  8bc8                 mov      ecx, eax
0000000140cab2d5  4189501c             mov      dword ptr [r8 + 0x1c], edx
0000000140cab2d9  c1ea06               shr      edx, 6
0000000140cab2dc  49d3e9               shr      r9, cl
0000000140cab2df  c1e806               shr      eax, 6
0000000140cab2e2  3bc2                 cmp      eax, edx
0000000140cab2e4  7415                 je       0x140cab2fb
0000000140cab2e6  8d433f               lea      eax, [rbx + 0x3f]
0000000140cab2e9  c1e806               shr      eax, 6
0000000140cab2ec  3bd0                 cmp      edx, eax
0000000140cab2ee  730b                 jae      0x140cab2fb
0000000140cab2f0  498b00               mov      rax, qword ptr [r8]
0000000140cab2f3  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000140cab2f7  49894808             mov      qword ptr [r8 + 8], rcx
0000000140cab2fb  41f6c101             test     r9b, 1
0000000140cab2ff  0f85ad000000         jne      0x140cab3b2
0000000140cab305  41ffc2               inc      r10d
0000000140cab308  4983c304             add      r11, 4
0000000140cab30c  4183fa02             cmp      r10d, 2
0000000140cab310  72af                 jb       0x140cab2c1
0000000140cab312  ba20000000           mov      edx, 0x20
0000000140cab317  498bc8               mov      rcx, r8
0000000140cab31a  e8d17f97ff           call     0x1406232f0
0000000140cab31f  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cab324  488bd0               mov      rdx, rax
0000000140cab327  8d46ff               lea      eax, [rsi - 1]
0000000140cab32a  49b8aaaaaaaaaaaaaaaa movabs   r8, 0xaaaaaaaaaaaaaaaa
0000000140cab334  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140cab339  4863c8               movsxd   rcx, eax
0000000140cab33c  488bc1               mov      rax, rcx
0000000140cab33f  4803c9               add      rcx, rcx
0000000140cab342  48d1e8               shr      rax, 1
0000000140cab345  4833c8               xor      rcx, rax
0000000140cab348  4923c8               and      rcx, r8
0000000140cab34b  49b8cccccccccccccccc movabs   r8, 0xcccccccccccccccc
0000000140cab355  4833c8               xor      rcx, rax
0000000140cab358  488bc1               mov      rax, rcx
0000000140cab35b  48c1e802             shr      rax, 2
0000000140cab35f  488d0c8d00000000     lea      rcx, [rcx*4]
0000000140cab367  4833c8               xor      rcx, rax
0000000140cab36a  4923c8               and      rcx, r8
0000000140cab36d  49b8f0f0f0f0f0f0f0f0 movabs   r8, 0xf0f0f0f0f0f0f0f0
0000000140cab377  4833c8               xor      rcx, rax
0000000140cab37a  488bc1               mov      rax, rcx
0000000140cab37d  48c1e104             shl      rcx, 4
0000000140cab381  48c1e804             shr      rax, 4
0000000140cab385  4833c8               xor      rcx, rax
0000000140cab388  4923c8               and      rcx, r8
0000000140cab38b  4833c8               xor      rcx, rax
0000000140cab38e  488bc1               mov      rax, rcx
0000000140cab391  81e100f00000         and      ecx, 0xf000
0000000140cab397  48c1e010             shl      rax, 0x10
0000000140cab39b  4833c1               xor      rax, rcx
0000000140cab39e  8bca                 mov      ecx, edx
0000000140cab3a0  2500f0ff00           and      eax, 0xfff000
0000000140cab3a5  48c1e024             shl      rax, 0x24
0000000140cab3a9  480bc1               or       rax, rcx
0000000140cab3ac  4883c420             add      rsp, 0x20
0000000140cab3b0  5f                   pop      rdi
0000000140cab3b1  c3                   ret      
0000000140cab3b2  8bd7                 mov      edx, edi
0000000140cab3b4  e95effffff           jmp      0x140cab317
