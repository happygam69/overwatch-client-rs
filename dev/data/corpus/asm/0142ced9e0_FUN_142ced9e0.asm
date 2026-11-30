; 0x142ced9e0..0x142cedad2 linear .pdata disassembly
0000000142ced9e0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142ced9e5  57                   push     rdi
0000000142ced9e6  4883ec50             sub      rsp, 0x50
0000000142ced9ea  488b4208             mov      rax, qword ptr [rdx + 8]
0000000142ced9ee  488bf9               mov      rdi, rcx
0000000142ced9f1  833a00               cmp      dword ptr [rdx], 0
0000000142ced9f4  b938000000           mov      ecx, 0x38
0000000142ced9f9  41b920000000         mov      r9d, 0x20
0000000142ced9ff  488bda               mov      rbx, rdx
0000000142ceda02  458bc1               mov      r8d, r9d
0000000142ceda05  488d542420           lea      rdx, [rsp + 0x20]
0000000142ceda0a  440f45c1             cmovne   r8d, ecx
0000000142ceda0e  833f00               cmp      dword ptr [rdi], 0
0000000142ceda11  440f45c9             cmovne   r9d, ecx
0000000142ceda15  488d4c2438           lea      rcx, [rsp + 0x38]
0000000142ceda1a  410f100400           movups   xmm0, xmmword ptr [r8 + rax]
0000000142ceda1f  f2410f104c0010       movsd    xmm1, qword ptr [r8 + rax + 0x10]
0000000142ceda26  488b4708             mov      rax, qword ptr [rdi + 8]
0000000142ceda2a  0f11442420           movups   xmmword ptr [rsp + 0x20], xmm0
0000000142ceda2f  f20f114c2430         movsd    qword ptr [rsp + 0x30], xmm1
0000000142ceda35  410f100401           movups   xmm0, xmmword ptr [r9 + rax]
0000000142ceda3a  f2410f104c0110       movsd    xmm1, qword ptr [r9 + rax + 0x10]
0000000142ceda41  0f11442438           movups   xmmword ptr [rsp + 0x38], xmm0
0000000142ceda46  f20f114c2448         movsd    qword ptr [rsp + 0x48], xmm1
0000000142ceda4c  e82ff0ffff           call     0x142ceca80
0000000142ceda51  83f801               cmp      eax, 1
0000000142ceda54  7411                 je       0x142ceda67
0000000142ceda56  83f8ff               cmp      eax, -1
0000000142ceda59  746a                 je       0x142cedac5
0000000142ceda5b  8b0f                 mov      ecx, dword ptr [rdi]
0000000142ceda5d  83f901               cmp      ecx, 1
0000000142ceda60  7512                 jne      0x142ceda74
0000000142ceda62  833b00               cmp      dword ptr [rbx], 0
0000000142ceda65  7516                 jne      0x142ceda7d
0000000142ceda67  b001                 mov      al, 1
0000000142ceda69  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142ceda6e  4883c450             add      rsp, 0x50
0000000142ceda72  5f                   pop      rdi
0000000142ceda73  c3                   ret      
0000000142ceda74  85c9                 test     ecx, ecx
0000000142ceda76  7505                 jne      0x142ceda7d
0000000142ceda78  833b01               cmp      dword ptr [rbx], 1
0000000142ceda7b  7448                 je       0x142cedac5
0000000142ceda7d  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142ceda81  85c9                 test     ecx, ecx
0000000142ceda83  4c8b4708             mov      r8, qword ptr [rdi + 8]
0000000142ceda87  488d5050             lea      rdx, [rax + 0x50]
0000000142ceda8b  488d4858             lea      rcx, [rax + 0x58]
0000000142ceda8f  751a                 jne      0x142cedaab
0000000142ceda91  4983c058             add      r8, 0x58
0000000142ceda95  e876f0ffff           call     0x142cecb10
0000000142ceda9a  83f8ff               cmp      eax, -1
0000000142ceda9d  0f94c0               sete     al
0000000142cedaa0  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cedaa5  4883c450             add      rsp, 0x50
0000000142cedaa9  5f                   pop      rdi
0000000142cedaaa  c3                   ret      
0000000142cedaab  4983c050             add      r8, 0x50
0000000142cedaaf  e85cf0ffff           call     0x142cecb10
0000000142cedab4  83f8ff               cmp      eax, -1
0000000142cedab7  0f94c0               sete     al
0000000142cedaba  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cedabf  4883c450             add      rsp, 0x50
0000000142cedac3  5f                   pop      rdi
0000000142cedac4  c3                   ret      
0000000142cedac5  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cedaca  32c0                 xor      al, al
0000000142cedacc  4883c450             add      rsp, 0x50
0000000142cedad0  5f                   pop      rdi
0000000142cedad1  c3                   ret      
