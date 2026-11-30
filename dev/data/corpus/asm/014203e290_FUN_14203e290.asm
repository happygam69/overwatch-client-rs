; 0x14203e290..0x14203e316 linear .pdata disassembly
000000014203e290  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014203e295  57                   push     rdi
000000014203e296  4883ec20             sub      rsp, 0x20
000000014203e29a  8bfa                 mov      edi, edx
000000014203e29c  488bd9               mov      rbx, rcx
000000014203e29f  3991e4020000         cmp      dword ptr [rcx + 0x2e4], edx
000000014203e2a5  7362                 jae      0x14203e309
000000014203e2a7  80b9f002000000       cmp      byte ptr [rcx + 0x2f0], 0
000000014203e2ae  7459                 je       0x14203e309
000000014203e2b0  488b8998020000       mov      rcx, qword ptr [rcx + 0x298]
000000014203e2b7  4885c9               test     rcx, rcx
000000014203e2ba  7409                 je       0x14203e2c5
000000014203e2bc  e8cfffffff           call     0x14203e290
000000014203e2c1  84c0                 test     al, al
000000014203e2c3  7444                 je       0x14203e309
000000014203e2c5  0fb78348020000       movzx    eax, word ptr [rbx + 0x248]
000000014203e2cc  a804                 test     al, 4
000000014203e2ce  7413                 je       0x14203e2e3
000000014203e2d0  0fbae00b             bt       eax, 0xb
000000014203e2d4  730d                 jae      0x14203e2e3
000000014203e2d6  b001                 mov      al, 1
000000014203e2d8  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014203e2dd  4883c420             add      rsp, 0x20
000000014203e2e1  5f                   pop      rdi
000000014203e2e2  c3                   ret      
000000014203e2e3  0fb683f1020000       movzx    eax, byte ptr [rbx + 0x2f1]
000000014203e2ea  33d2                 xor      edx, edx
000000014203e2ec  0fb68bf0020000       movzx    ecx, byte ptr [rbx + 0x2f0]
000000014203e2f3  03c7                 add      eax, edi
000000014203e2f5  ffc1                 inc      ecx
000000014203e2f7  f7f1                 div      ecx
000000014203e2f9  85d2                 test     edx, edx
000000014203e2fb  0f95c0               setne    al
000000014203e2fe  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014203e303  4883c420             add      rsp, 0x20
000000014203e307  5f                   pop      rdi
000000014203e308  c3                   ret      
000000014203e309  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014203e30e  32c0                 xor      al, al
000000014203e310  4883c420             add      rsp, 0x20
000000014203e314  5f                   pop      rdi
000000014203e315  c3                   ret      
