; 0x140caffe0..0x140cb00d2 linear .pdata disassembly
0000000140caffe0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caffe5  57                   push     rdi
0000000140caffe6  4883ec30             sub      rsp, 0x30
0000000140caffea  c74220ffffffff       mov      dword ptr [rdx + 0x20], 0xffffffff
0000000140cafff1  488bda               mov      rbx, rdx
0000000140cafff4  448b4908             mov      r9d, dword ptr [rcx + 8]
0000000140cafff8  488bf9               mov      rdi, rcx
0000000140cafffb  4183e901             sub      r9d, 1
0000000140caffff  0f8887000000         js       0x140cb008c
0000000140cb0005  448b4208             mov      r8d, dword ptr [rdx + 8]
0000000140cb0009  4963d1               movsxd   rdx, r9d
0000000140cb000c  486bca38             imul     rcx, rdx, 0x38
0000000140cb0010  48030f               add      rcx, qword ptr [rdi]
0000000140cb0013  44394108             cmp      dword ptr [rcx + 8], r8d
0000000140cb0017  750a                 jne      0x140cb0023
0000000140cb0019  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000140cb001d  48394110             cmp      qword ptr [rcx + 0x10], rax
0000000140cb0021  740f                 je       0x140cb0032
0000000140cb0023  41ffc9               dec      r9d
0000000140cb0026  4883e938             sub      rcx, 0x38
0000000140cb002a  4883ea01             sub      rdx, 1
0000000140cb002e  79e3                 jns      0x140cb0013
0000000140cb0030  eb5a                 jmp      0x140cb008c
0000000140cb0032  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140cb0035  39411c               cmp      dword ptr [rcx + 0x1c], eax
0000000140cb0038  7541                 jne      0x140cb007b
0000000140cb003a  44894108             mov      dword ptr [rcx + 8], r8d
0000000140cb003e  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000140cb0042  48894110             mov      qword ptr [rcx + 0x10], rax
0000000140cb0046  8b4318               mov      eax, dword ptr [rbx + 0x18]
0000000140cb0049  894118               mov      dword ptr [rcx + 0x18], eax
0000000140cb004c  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140cb004f  89411c               mov      dword ptr [rcx + 0x1c], eax
0000000140cb0052  8b4320               mov      eax, dword ptr [rbx + 0x20]
0000000140cb0055  894120               mov      dword ptr [rcx + 0x20], eax
0000000140cb0058  8b4328               mov      eax, dword ptr [rbx + 0x28]
0000000140cb005b  894128               mov      dword ptr [rcx + 0x28], eax
0000000140cb005e  8b432c               mov      eax, dword ptr [rbx + 0x2c]
0000000140cb0061  89412c               mov      dword ptr [rcx + 0x2c], eax
0000000140cb0064  8b4330               mov      eax, dword ptr [rbx + 0x30]
0000000140cb0067  894130               mov      dword ptr [rcx + 0x30], eax
0000000140cb006a  8b4334               mov      eax, dword ptr [rbx + 0x34]
0000000140cb006d  894134               mov      dword ptr [rcx + 0x34], eax
0000000140cb0070  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cb0075  4883c430             add      rsp, 0x30
0000000140cb0079  5f                   pop      rdi
0000000140cb007a  c3                   ret      
0000000140cb007b  41b801000000         mov      r8d, 1
0000000140cb0081  418bd1               mov      edx, r9d
0000000140cb0084  488bcf               mov      rcx, rdi
0000000140cb0087  e88465ffff           call     0x140ca6610
0000000140cb008c  48634708             movsxd   rax, dword ptr [rdi + 8]
0000000140cb0090  85c0                 test     eax, eax
0000000140cb0092  7504                 jne      0x140cb0098
0000000140cb0094  33d2                 xor      edx, edx
0000000140cb0096  eb25                 jmp      0x140cb00bd
0000000140cb0098  488b17               mov      rdx, qword ptr [rdi]
0000000140cb009b  488d4c2440           lea      rcx, [rsp + 0x40]
0000000140cb00a0  4c6bc038             imul     r8, rax, 0x38
0000000140cb00a4  488d442440           lea      rax, [rsp + 0x40]
0000000140cb00a9  4c8bcb               mov      r9, rbx
0000000140cb00ac  4c03c2               add      r8, rdx
0000000140cb00af  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000140cb00b4  e8f7080000           call     0x140cb09b0
0000000140cb00b9  8b542440             mov      edx, dword ptr [rsp + 0x40]
0000000140cb00bd  4c8bc3               mov      r8, rbx
0000000140cb00c0  488bcf               mov      rcx, rdi
0000000140cb00c3  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000140cb00c8  4883c430             add      rsp, 0x30
0000000140cb00cc  5f                   pop      rdi
0000000140cb00cd  e9aef5ffff           jmp      0x140caf680
