; 0x140a01560..0x140a016a2 linear .pdata disassembly
0000000140a01560  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140a01565  57                   push     rdi
0000000140a01566  4883ec20             sub      rsp, 0x20
0000000140a0156a  488b02               mov      rax, qword ptr [rdx]
0000000140a0156d  488bf9               mov      rdi, rcx
0000000140a01570  488901               mov      qword ptr [rcx], rax
0000000140a01573  488bda               mov      rbx, rdx
0000000140a01576  488b4208             mov      rax, qword ptr [rdx + 8]
0000000140a0157a  48894108             mov      qword ptr [rcx + 8], rax
0000000140a0157e  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000140a01582  48894110             mov      qword ptr [rcx + 0x10], rax
0000000140a01586  0fb64218             movzx    eax, byte ptr [rdx + 0x18]
0000000140a0158a  884118               mov      byte ptr [rcx + 0x18], al
0000000140a0158d  0fb7421a             movzx    eax, word ptr [rdx + 0x1a]
0000000140a01591  6689411a             mov      word ptr [rcx + 0x1a], ax
0000000140a01595  0fb6421c             movzx    eax, byte ptr [rdx + 0x1c]
0000000140a01599  88411c               mov      byte ptr [rcx + 0x1c], al
0000000140a0159c  4883c120             add      rcx, 0x20
0000000140a015a0  c7410800000000       mov      dword ptr [rcx + 8], 0
0000000140a015a7  488d4110             lea      rax, [rcx + 0x10]
0000000140a015ab  488901               mov      qword ptr [rcx], rax
0000000140a015ae  c7410c20000080       mov      dword ptr [rcx + 0xc], 0x80000020
0000000140a015b5  4c8b4220             mov      r8, qword ptr [rdx + 0x20]
0000000140a015b9  8b5228               mov      edx, dword ptr [rdx + 0x28]
0000000140a015bc  e87f7cbaff           call     0x1405a9240
0000000140a015c1  488d8f30010000       lea      rcx, [rdi + 0x130]
0000000140a015c8  c7410800000000       mov      dword ptr [rcx + 8], 0
0000000140a015cf  488d4110             lea      rax, [rcx + 0x10]
0000000140a015d3  488901               mov      qword ptr [rcx], rax
0000000140a015d6  c7410c20000080       mov      dword ptr [rcx + 0xc], 0x80000020
0000000140a015dd  4c8b8330010000       mov      r8, qword ptr [rbx + 0x130]
0000000140a015e4  8b9338010000         mov      edx, dword ptr [rbx + 0x138]
0000000140a015ea  e8517cbaff           call     0x1405a9240
0000000140a015ef  488d8f40020000       lea      rcx, [rdi + 0x240]
0000000140a015f6  c7410800000000       mov      dword ptr [rcx + 8], 0
0000000140a015fd  488d4110             lea      rax, [rcx + 0x10]
0000000140a01601  488901               mov      qword ptr [rcx], rax
0000000140a01604  c7410c20000080       mov      dword ptr [rcx + 0xc], 0x80000020
0000000140a0160b  4c8b8340020000       mov      r8, qword ptr [rbx + 0x240]
0000000140a01612  8b9348020000         mov      edx, dword ptr [rbx + 0x248]
0000000140a01618  e8f300deff           call     0x1407e1710
0000000140a0161d  0f108350040000       movups   xmm0, xmmword ptr [rbx + 0x450]
0000000140a01624  0f118750040000       movups   xmmword ptr [rdi + 0x450], xmm0
0000000140a0162b  0f108b60040000       movups   xmm1, xmmword ptr [rbx + 0x460]
0000000140a01632  0f118f60040000       movups   xmmword ptr [rdi + 0x460], xmm1
0000000140a01639  488b8370040000       mov      rax, qword ptr [rbx + 0x470]
0000000140a01640  48898770040000       mov      qword ptr [rdi + 0x470], rax
0000000140a01647  0f108380040000       movups   xmm0, xmmword ptr [rbx + 0x480]
0000000140a0164e  0f118780040000       movups   xmmword ptr [rdi + 0x480], xmm0
0000000140a01655  488b8390040000       mov      rax, qword ptr [rbx + 0x490]
0000000140a0165c  48898790040000       mov      qword ptr [rdi + 0x490], rax
0000000140a01663  8b8398040000         mov      eax, dword ptr [rbx + 0x498]
0000000140a01669  898798040000         mov      dword ptr [rdi + 0x498], eax
0000000140a0166f  8b839c040000         mov      eax, dword ptr [rbx + 0x49c]
0000000140a01675  89879c040000         mov      dword ptr [rdi + 0x49c], eax
0000000140a0167b  8b83a0040000         mov      eax, dword ptr [rbx + 0x4a0]
0000000140a01681  8987a0040000         mov      dword ptr [rdi + 0x4a0], eax
0000000140a01687  0fb683a4040000       movzx    eax, byte ptr [rbx + 0x4a4]
0000000140a0168e  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140a01693  8887a4040000         mov      byte ptr [rdi + 0x4a4], al
0000000140a01699  488bc7               mov      rax, rdi
0000000140a0169c  4883c420             add      rsp, 0x20
0000000140a016a0  5f                   pop      rdi
0000000140a016a1  c3                   ret      
