; 0x142cec6d0..0x142cec9d4 linear .pdata disassembly
0000000142cec6d0  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000142cec6d5  53                   push     rbx
0000000142cec6d6  55                   push     rbp
0000000142cec6d7  56                   push     rsi
0000000142cec6d8  57                   push     rdi
0000000142cec6d9  4155                 push     r13
0000000142cec6db  4156                 push     r14
0000000142cec6dd  4157                 push     r15
0000000142cec6df  4883ec40             sub      rsp, 0x40
0000000142cec6e3  488bc2               mov      rax, rdx
0000000142cec6e6  498be9               mov      rbp, r9
0000000142cec6e9  482bc1               sub      rax, rcx
0000000142cec6ec  498bd8               mov      rbx, r8
0000000142cec6ef  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cec6f3  4c8bea               mov      r13, rdx
0000000142cec6f6  488bf1               mov      rsi, rcx
0000000142cec6f9  483d00020000         cmp      rax, 0x200
0000000142cec6ff  0f8e8e000000         jle      0x142cec793
0000000142cec705  4885db               test     rbx, rbx
0000000142cec708  0f8ee5000000         jle      0x142cec7f3
0000000142cec70e  4c8bcd               mov      r9, rbp
0000000142cec711  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cec716  4d8bc5               mov      r8, r13
0000000142cec719  488bd6               mov      rdx, rsi
0000000142cec71c  e83ffcffff           call     0x142cec360
0000000142cec721  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000142cec726  488bcb               mov      rcx, rbx
0000000142cec729  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000142cec72e  498bc6               mov      rax, r14
0000000142cec731  48c1f902             sar      rcx, 2
0000000142cec735  482bc6               sub      rax, rsi
0000000142cec738  48d1fb               sar      rbx, 1
0000000142cec73b  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cec73f  4803d9               add      rbx, rcx
0000000142cec742  4c8bcd               mov      r9, rbp
0000000142cec745  498bcd               mov      rcx, r13
0000000142cec748  4c8bc3               mov      r8, rbx
0000000142cec74b  482bcf               sub      rcx, rdi
0000000142cec74e  4883e1f0             and      rcx, 0xfffffffffffffff0
0000000142cec752  483bc1               cmp      rax, rcx
0000000142cec755  7d10                 jge      0x142cec767
0000000142cec757  498bd6               mov      rdx, r14
0000000142cec75a  488bce               mov      rcx, rsi
0000000142cec75d  e86effffff           call     0x142cec6d0
0000000142cec762  488bf7               mov      rsi, rdi
0000000142cec765  eb16                 jmp      0x142cec77d
0000000142cec767  498bd5               mov      rdx, r13
0000000142cec76a  488bcf               mov      rcx, rdi
0000000142cec76d  e85effffff           call     0x142cec6d0
0000000142cec772  4d8bee               mov      r13, r14
0000000142cec775  4c89b42488000000     mov      qword ptr [rsp + 0x88], r14
0000000142cec77d  498bc5               mov      rax, r13
0000000142cec780  482bc6               sub      rax, rsi
0000000142cec783  4883e0f0             and      rax, 0xfffffffffffffff0
0000000142cec787  483d00020000         cmp      rax, 0x200
0000000142cec78d  0f8f72ffffff         jg       0x142cec705
0000000142cec793  493bf5               cmp      rsi, r13
0000000142cec796  0f8429020000         je       0x142cec9c5
0000000142cec79c  4c8d7610             lea      r14, [rsi + 0x10]
0000000142cec7a0  4d3bf5               cmp      r14, r13
0000000142cec7a3  0f841c020000         je       0x142cec9c5
0000000142cec7a9  4c8bfe               mov      r15, rsi
0000000142cec7ac  0f1f4000             nop      dword ptr [rax]
0000000142cec7b0  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142cec7b4  488bd6               mov      rdx, rsi
0000000142cec7b7  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cec7bc  498bfe               mov      rdi, r14
0000000142cec7bf  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000142cec7c4  ffd5                 call     rbp
0000000142cec7c6  84c0                 test     al, al
0000000142cec7c8  0f84b2010000         je       0x142cec980
0000000142cec7ce  4d8bc6               mov      r8, r14
0000000142cec7d1  498bce               mov      rcx, r14
0000000142cec7d4  4c2bc6               sub      r8, rsi
0000000142cec7d7  488bd6               mov      rdx, rsi
0000000142cec7da  492bc8               sub      rcx, r8
0000000142cec7dd  4883c110             add      rcx, 0x10
0000000142cec7e1  e8ca1a2100           call     0x142efe2b0
0000000142cec7e6  0f10442430           movups   xmm0, xmmword ptr [rsp + 0x30]
0000000142cec7eb  0f1106               movups   xmmword ptr [rsi], xmm0
0000000142cec7ee  e9c1010000           jmp      0x142cec9b4
0000000142cec7f3  4d8bfd               mov      r15, r13
0000000142cec7f6  4c2bfe               sub      r15, rsi
0000000142cec7f9  49c1ff04             sar      r15, 4
0000000142cec7fd  4d8bf7               mov      r14, r15
0000000142cec800  4c89bc2480000000     mov      qword ptr [rsp + 0x80], r15
0000000142cec808  49d1fe               sar      r14, 1
0000000142cec80b  4d85f6               test     r14, r14
0000000142cec80e  0f8e0f010000         jle      0x142cec923
0000000142cec814  4c89a42490000000     mov      qword ptr [rsp + 0x90], r12
0000000142cec81c  498d57ff             lea      rdx, [r15 - 1]
0000000142cec820  4c8be2               mov      r12, rdx
0000000142cec823  4d8bee               mov      r13, r14
0000000142cec826  49d1fc               sar      r12, 1
0000000142cec829  49c1e504             shl      r13, 4
0000000142cec82d  4c03ee               add      r13, rsi
0000000142cec830  410f1045f0           movups   xmm0, xmmword ptr [r13 - 0x10]
0000000142cec835  49ffce               dec      r14
0000000142cec838  4d8d6df0             lea      r13, [r13 - 0x10]
0000000142cec83c  498bde               mov      rbx, r14
0000000142cec83f  498bce               mov      rcx, r14
0000000142cec842  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000142cec847  4d3bf4               cmp      r14, r12
0000000142cec84a  7d42                 jge      0x142cec88e
0000000142cec84c  0f1f4000             nop      dword ptr [rax]
0000000142cec850  488d3c09             lea      rdi, [rcx + rcx]
0000000142cec854  488d4f02             lea      rcx, [rdi + 2]
0000000142cec858  48c1e104             shl      rcx, 4
0000000142cec85c  4803ce               add      rcx, rsi
0000000142cec85f  488d51f0             lea      rdx, [rcx - 0x10]
0000000142cec863  ffd5                 call     rbp
0000000142cec865  f6d8                 neg      al
0000000142cec867  481bc9               sbb      rcx, rcx
0000000142cec86a  4803db               add      rbx, rbx
0000000142cec86d  4883c102             add      rcx, 2
0000000142cec871  4803cf               add      rcx, rdi
0000000142cec874  488bc1               mov      rax, rcx
0000000142cec877  4803c0               add      rax, rax
0000000142cec87a  0f1004c6             movups   xmm0, xmmword ptr [rsi + rax*8]
0000000142cec87e  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec882  488bd9               mov      rbx, rcx
0000000142cec885  493bcc               cmp      rcx, r12
0000000142cec888  7cc6                 jl       0x142cec850
0000000142cec88a  498d57ff             lea      rdx, [r15 - 1]
0000000142cec88e  493bdc               cmp      rbx, r12
0000000142cec891  751b                 jne      0x142cec8ae
0000000142cec893  41f6c701             test     r15b, 1
0000000142cec897  7515                 jne      0x142cec8ae
0000000142cec899  498bc7               mov      rax, r15
0000000142cec89c  4803c0               add      rax, rax
0000000142cec89f  4803db               add      rbx, rbx
0000000142cec8a2  0f1044c6f0           movups   xmm0, xmmword ptr [rsi + rax*8 - 0x10]
0000000142cec8a7  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec8ab  488bda               mov      rbx, rdx
0000000142cec8ae  4c3bf3               cmp      r14, rbx
0000000142cec8b1  7d47                 jge      0x142cec8fa
0000000142cec8b3  0f1f4000             nop      dword ptr [rax]
0000000142cec8b7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cec8c0  488d7bff             lea      rdi, [rbx - 1]
0000000142cec8c4  48d1ff               sar      rdi, 1
0000000142cec8c7  488d542430           lea      rdx, [rsp + 0x30]
0000000142cec8cc  4c8bff               mov      r15, rdi
0000000142cec8cf  49c1e704             shl      r15, 4
0000000142cec8d3  4c03fe               add      r15, rsi
0000000142cec8d6  498bcf               mov      rcx, r15
0000000142cec8d9  ffd5                 call     rbp
0000000142cec8db  84c0                 test     al, al
0000000142cec8dd  7413                 je       0x142cec8f2
0000000142cec8df  410f1007             movups   xmm0, xmmword ptr [r15]
0000000142cec8e3  4803db               add      rbx, rbx
0000000142cec8e6  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec8ea  488bdf               mov      rbx, rdi
0000000142cec8ed  4c3bf7               cmp      r14, rdi
0000000142cec8f0  7cce                 jl       0x142cec8c0
0000000142cec8f2  4c8bbc2480000000     mov      r15, qword ptr [rsp + 0x80]
0000000142cec8fa  0f10442430           movups   xmm0, xmmword ptr [rsp + 0x30]
0000000142cec8ff  4803db               add      rbx, rbx
0000000142cec902  498d57ff             lea      rdx, [r15 - 1]
0000000142cec906  0f1104de             movups   xmmword ptr [rsi + rbx*8], xmm0
0000000142cec90a  4d85f6               test     r14, r14
0000000142cec90d  0f8f1dffffff         jg       0x142cec830
0000000142cec913  4c8ba42490000000     mov      r12, qword ptr [rsp + 0x90]
0000000142cec91b  4c8bac2488000000     mov      r13, qword ptr [rsp + 0x88]
0000000142cec923  4983ff02             cmp      r15, 2
0000000142cec927  0f8c98000000         jl       0x142cec9c5
0000000142cec92d  498d7df0             lea      rdi, [r13 - 0x10]
0000000142cec931  0f1007               movups   xmm0, xmmword ptr [rdi]
0000000142cec934  4c8bc7               mov      r8, rdi
0000000142cec937  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cec93c  4c2bc6               sub      r8, rsi
0000000142cec93f  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000142cec944  0f11442430           movups   xmmword ptr [rsp + 0x30], xmm0
0000000142cec949  49c1f804             sar      r8, 4
0000000142cec94d  33d2                 xor      edx, edx
0000000142cec94f  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cec952  488bce               mov      rcx, rsi
0000000142cec955  488bdf               mov      rbx, rdi
0000000142cec958  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cec95b  e850fcffff           call     0x142cec5b0
0000000142cec960  482bde               sub      rbx, rsi
0000000142cec963  4883ef10             sub      rdi, 0x10
0000000142cec967  4883e3f0             and      rbx, 0xfffffffffffffff0
0000000142cec96b  4883fb20             cmp      rbx, 0x20
0000000142cec96f  7dc0                 jge      0x142cec931
0000000142cec971  4883c440             add      rsp, 0x40
0000000142cec975  415f                 pop      r15
0000000142cec977  415e                 pop      r14
0000000142cec979  415d                 pop      r13
0000000142cec97b  5f                   pop      rdi
0000000142cec97c  5e                   pop      rsi
0000000142cec97d  5d                   pop      rbp
0000000142cec97e  5b                   pop      rbx
0000000142cec97f  c3                   ret      
0000000142cec980  498bd7               mov      rdx, r15
0000000142cec983  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cec988  498bdf               mov      rbx, r15
0000000142cec98b  ffd5                 call     rbp
0000000142cec98d  84c0                 test     al, al
0000000142cec98f  741b                 je       0x142cec9ac
0000000142cec991  0f1003               movups   xmm0, xmmword ptr [rbx]
0000000142cec994  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cec999  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cec99c  488bfb               mov      rdi, rbx
0000000142cec99f  4883eb10             sub      rbx, 0x10
0000000142cec9a3  488bd3               mov      rdx, rbx
0000000142cec9a6  ffd5                 call     rbp
0000000142cec9a8  84c0                 test     al, al
0000000142cec9aa  75e5                 jne      0x142cec991
0000000142cec9ac  0f10442430           movups   xmm0, xmmword ptr [rsp + 0x30]
0000000142cec9b1  0f1107               movups   xmmword ptr [rdi], xmm0
0000000142cec9b4  4983c610             add      r14, 0x10
0000000142cec9b8  4983c710             add      r15, 0x10
0000000142cec9bc  4d3bf5               cmp      r14, r13
0000000142cec9bf  0f85ebfdffff         jne      0x142cec7b0
0000000142cec9c5  4883c440             add      rsp, 0x40
0000000142cec9c9  415f                 pop      r15
0000000142cec9cb  415e                 pop      r14
0000000142cec9cd  415d                 pop      r13
0000000142cec9cf  5f                   pop      rdi
0000000142cec9d0  5e                   pop      rsi
0000000142cec9d1  5d                   pop      rbp
0000000142cec9d2  5b                   pop      rbx
0000000142cec9d3  c3                   ret      
