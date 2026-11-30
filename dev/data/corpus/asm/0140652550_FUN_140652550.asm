; 0x140652550..0x1406525a2 linear .pdata disassembly
0000000140652550  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140652555  57                   push     rdi
0000000140652556  4883ec20             sub      rsp, 0x20
000000014065255a  488bda               mov      rbx, rdx
000000014065255d  488bf9               mov      rdi, rcx
0000000140652560  e85b536001           call     0x141c578c0
0000000140652565  488d050c549302       lea      rax, [rip + 0x293540c]
000000014065256c  48895f10             mov      qword ptr [rdi + 0x10], rbx
0000000140652570  488907               mov      qword ptr [rdi], rax
0000000140652573  33c0                 xor      eax, eax
0000000140652575  48894718             mov      qword ptr [rdi + 0x18], rax
0000000140652579  48894720             mov      qword ptr [rdi + 0x20], rax
000000014065257d  e83ecf3700           call     0x1409cf4c0
0000000140652582  0fb6d0               movzx    edx, al
0000000140652585  488d4201             lea      rax, [rdx + 1]
0000000140652589  48c1e004             shl      rax, 4
000000014065258d  48894728             mov      qword ptr [rdi + 0x28], rax
0000000140652591  488bc7               mov      rax, rdi
0000000140652594  885730               mov      byte ptr [rdi + 0x30], dl
0000000140652597  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014065259c  4883c420             add      rsp, 0x20
00000001406525a0  5f                   pop      rdi
00000001406525a1  c3                   ret      
