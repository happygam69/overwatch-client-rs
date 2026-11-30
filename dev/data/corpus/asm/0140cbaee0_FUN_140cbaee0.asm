; 0x140cbaee0..0x140cbb01f linear .pdata disassembly
0000000140cbaee0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cbaee5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cbaeea  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cbaeef  57                   push     rdi
0000000140cbaef0  4154                 push     r12
0000000140cbaef2  4155                 push     r13
0000000140cbaef4  4156                 push     r14
0000000140cbaef6  4157                 push     r15
0000000140cbaef8  4883ec20             sub      rsp, 0x20
0000000140cbaefc  448b89e4000000       mov      r9d, dword ptr [rcx + 0xe4]
0000000140cbaf03  488bfa               mov      rdi, rdx
0000000140cbaf06  488b5108             mov      rdx, qword ptr [rcx + 8]
0000000140cbaf0a  498bf0               mov      rsi, r8
0000000140cbaf0d  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cbaf17  488bd9               mov      rbx, rcx
0000000140cbaf1a  49be28a398471a42e201 movabs   r14, 0x1e2421a4798a328
0000000140cbaf24  49bf0d1708b33c9e37e1 movabs   r15, 0xe1379e3cb308170d
0000000140cbaf2e  4903d6               add      rdx, r14
0000000140cbaf31  49bc21782cdd67461872 movabs   r12, 0x72184667dd2c7821
0000000140cbaf3b  48c1ca22             ror      rdx, 0x22
0000000140cbaf3f  49bd9937f5229b26f38e movabs   r13, 0x8ef3269b22f53799
0000000140cbaf49  4933d7               xor      rdx, r15
0000000140cbaf4c  4881c1d0100000       add      rcx, 0x10d0
0000000140cbaf53  48c1ca2b             ror      rdx, 0x2b
0000000140cbaf57  4c8b4228             mov      r8, qword ptr [rdx + 0x28]
0000000140cbaf5b  4d2bc4               sub      r8, r12
0000000140cbaf5e  4d33c5               xor      r8, r13
0000000140cbaf61  4c2bc0               sub      r8, rax
0000000140cbaf64  e8d7f6fdff           call     0x140c9a640
0000000140cbaf69  8b8320150000         mov      eax, dword ptr [rbx + 0x1520]
0000000140cbaf6f  3907                 cmp      dword ptr [rdi], eax
0000000140cbaf71  750e                 jne      0x140cbaf81
0000000140cbaf73  8b8324150000         mov      eax, dword ptr [rbx + 0x1524]
0000000140cbaf79  3906                 cmp      dword ptr [rsi], eax
0000000140cbaf7b  0f8481000000         je       0x140cbb002
0000000140cbaf81  488bd7               mov      rdx, rdi
0000000140cbaf84  488bcb               mov      rcx, rbx
0000000140cbaf87  e814f6feff           call     0x140caa5a0
0000000140cbaf8c  84c0                 test     al, al
0000000140cbaf8e  750e                 jne      0x140cbaf9e
0000000140cbaf90  8b0552d14c03         mov      eax, dword ptr [rip + 0x34cd152]
0000000140cbaf96  8907                 mov      dword ptr [rdi], eax
0000000140cbaf98  c70600000000         mov      dword ptr [rsi], 0
0000000140cbaf9e  81a3d0100000ff7fffff and      dword ptr [rbx + 0x10d0], 0xffff7fff
0000000140cbafa8  488bcb               mov      rcx, rbx
0000000140cbafab  e8e0aafeff           call     0x140ca5a90
0000000140cbafb0  4c8b4b08             mov      r9, qword ptr [rbx + 8]
0000000140cbafb4  488d8bd0100000       lea      rcx, [rbx + 0x10d0]
0000000140cbafbb  448b06               mov      r8d, dword ptr [rsi]
0000000140cbafbe  4d03ce               add      r9, r14
0000000140cbafc1  49c1c922             ror      r9, 0x22
0000000140cbafc5  48b8f7bc6eda03141746 movabs   rax, 0x46171403da6ebcf7
0000000140cbafcf  4d33cf               xor      r9, r15
0000000140cbafd2  488bd7               mov      rdx, rdi
0000000140cbafd5  49c1c92b             ror      r9, 0x2b
0000000140cbafd9  4d8b4928             mov      r9, qword ptr [r9 + 0x28]
0000000140cbafdd  4d2bcc               sub      r9, r12
0000000140cbafe0  4d33cd               xor      r9, r13
0000000140cbafe3  4c2bc8               sub      r9, rax
0000000140cbafe6  e82577feff           call     0x140ca2710
0000000140cbafeb  488bcb               mov      rcx, rbx
0000000140cbafee  c683771a000000       mov      byte ptr [rbx + 0x1a77], 0
0000000140cbaff5  e846a9feff           call     0x140ca5940
0000000140cbaffa  488bcb               mov      rcx, rbx
0000000140cbaffd  e87ee6feff           call     0x140ca9680
0000000140cbb002  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cbb007  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140cbb00c  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cbb011  4883c420             add      rsp, 0x20
0000000140cbb015  415f                 pop      r15
0000000140cbb017  415e                 pop      r14
0000000140cbb019  415d                 pop      r13
0000000140cbb01b  415c                 pop      r12
0000000140cbb01d  5f                   pop      rdi
0000000140cbb01e  c3                   ret      
