; 0x140b3e410..0x140b3e51c linear .pdata disassembly
0000000140b3e410  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140b3e415  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140b3e41a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140b3e41f  57                   push     rdi
0000000140b3e420  4883ec20             sub      rsp, 0x20
0000000140b3e424  488bf9               mov      rdi, rcx
0000000140b3e427  e894f86001           call     0x14214dcc0
0000000140b3e42c  488bcf               mov      rcx, rdi
0000000140b3e42f  488bd8               mov      rbx, rax
0000000140b3e432  e809f56001           call     0x14214d940
0000000140b3e437  488bcf               mov      rcx, rdi
0000000140b3e43a  8bf0                 mov      esi, eax
0000000140b3e43c  e8bf723600           call     0x140ea5700
0000000140b3e441  4883bb1001000000     cmp      qword ptr [rbx + 0x110], 0
0000000140b3e449  0fb6afc0010000       movzx    ebp, byte ptr [rdi + 0x1c0]
0000000140b3e450  0f849c000000         je       0x140b3e4f2
0000000140b3e456  448b87d0010000       mov      r8d, dword ptr [rdi + 0x1d0]
0000000140b3e45d  8d9ea8fdffff         lea      ebx, [rsi - 0x258]
0000000140b3e463  33d2                 xor      edx, edx
0000000140b3e465  85db                 test     ebx, ebx
0000000140b3e467  0f48da               cmovs    ebx, edx
0000000140b3e46a  4183e801             sub      r8d, 1
0000000140b3e46e  4d63c8               movsxd   r9, r8d
0000000140b3e471  7845                 js       0x140b3e4b8
0000000140b3e473  0f1f4000             nop      dword ptr [rax]
0000000140b3e477  660f1f840000000000   nop      word ptr [rax + rax]
0000000140b3e480  488b8fc8010000       mov      rcx, qword ptr [rdi + 0x1c8]
0000000140b3e487  42391cc9             cmp      dword ptr [rcx + r9*8], ebx
0000000140b3e48b  4e8d14c9             lea      r10, [rcx + r9*8]
0000000140b3e48f  731e                 jae      0x140b3e4af
0000000140b3e491  4c639fd0010000       movsxd   r11, dword ptr [rdi + 0x1d0]
0000000140b3e498  418d43ff             lea      eax, [r11 - 1]
0000000140b3e49c  443bc0               cmp      r8d, eax
0000000140b3e49f  7408                 je       0x140b3e4a9
0000000140b3e4a1  4a8b4cd9f8           mov      rcx, qword ptr [rcx + r11*8 - 8]
0000000140b3e4a6  49890a               mov      qword ptr [r10], rcx
0000000140b3e4a9  ff8fd0010000         dec      dword ptr [rdi + 0x1d0]
0000000140b3e4af  41ffc8               dec      r8d
0000000140b3e4b2  4983e901             sub      r9, 1
0000000140b3e4b6  79c8                 jns      0x140b3e480
0000000140b3e4b8  486387d0010000       movsxd   rax, dword ptr [rdi + 0x1d0]
0000000140b3e4bf  85c0                 test     eax, eax
0000000140b3e4c1  7e1d                 jle      0x140b3e4e0
0000000140b3e4c3  488bc8               mov      rcx, rax
0000000140b3e4c6  488b87c8010000       mov      rax, qword ptr [rdi + 0x1c8]
0000000140b3e4cd  0f1f00               nop      dword ptr [rax]
0000000140b3e4d0  3930                 cmp      dword ptr [rax], esi
0000000140b3e4d2  741e                 je       0x140b3e4f2
0000000140b3e4d4  48ffc2               inc      rdx
0000000140b3e4d7  4883c008             add      rax, 8
0000000140b3e4db  483bd1               cmp      rdx, rcx
0000000140b3e4de  7cf0                 jl       0x140b3e4d0
0000000140b3e4e0  488d8fc8010000       lea      rcx, [rdi + 0x1c8]
0000000140b3e4e7  e88433aaff           call     0x1405e1870
0000000140b3e4ec  8930                 mov      dword ptr [rax], esi
0000000140b3e4ee  40886804             mov      byte ptr [rax + 4], bpl
0000000140b3e4f2  8b87f8010000         mov      eax, dword ptr [rdi + 0x1f8]
0000000140b3e4f8  83f8ff               cmp      eax, -1
0000000140b3e4fb  7404                 je       0x140b3e501
0000000140b3e4fd  3bf0                 cmp      esi, eax
0000000140b3e4ff  7606                 jbe      0x140b3e507
0000000140b3e501  89b7f8010000         mov      dword ptr [rdi + 0x1f8], esi
0000000140b3e507  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140b3e50c  488b6c2438           mov      rbp, qword ptr [rsp + 0x38]
0000000140b3e511  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140b3e516  4883c420             add      rsp, 0x20
0000000140b3e51a  5f                   pop      rdi
0000000140b3e51b  c3                   ret      
