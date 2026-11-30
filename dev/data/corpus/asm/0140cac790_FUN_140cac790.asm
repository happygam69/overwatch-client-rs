; 0x140cac790..0x140cac951 linear .pdata disassembly
0000000140cac790  4155                 push     r13
0000000140cac792  4883ec40             sub      rsp, 0x40
0000000140cac796  48895c2450           mov      qword ptr [rsp + 0x50], rbx
0000000140cac79b  498bd8               mov      rbx, r8
0000000140cac79e  48897c2438           mov      qword ptr [rsp + 0x38], rdi
0000000140cac7a3  488bfa               mov      rdi, rdx
0000000140cac7a6  4c89642430           mov      qword ptr [rsp + 0x30], r12
0000000140cac7ab  4885c9               test     rcx, rcx
0000000140cac7ae  742c                 je       0x140cac7dc
0000000140cac7b0  4c8b5158             mov      r10, qword ptr [rcx + 0x58]
0000000140cac7b4  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000140cac7be  488b4908             mov      rcx, qword ptr [rcx + 8]
0000000140cac7c2  4803c8               add      rcx, rax
0000000140cac7c5  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000140cac7cf  48c1c922             ror      rcx, 0x22
0000000140cac7d3  4833c8               xor      rcx, rax
0000000140cac7d6  48c1c92b             ror      rcx, 0x2b
0000000140cac7da  eb06                 jmp      0x140cac7e2
0000000140cac7dc  4533d2               xor      r10d, r10d
0000000140cac7df  418bca               mov      ecx, r10d
0000000140cac7e2  4d85d1               test     r9, r10
0000000140cac7e5  750e                 jne      0x140cac7f5
0000000140cac7e7  4981f9ffffff3f       cmp      r9, 0x3fffffff
0000000140cac7ee  7405                 je       0x140cac7f5
0000000140cac7f0  4532e4               xor      r12b, r12b
0000000140cac7f3  eb03                 jmp      0x140cac7f8
0000000140cac7f5  41b401               mov      r12b, 1
0000000140cac7f8  488b542470           mov      rdx, qword ptr [rsp + 0x70]
0000000140cac7fd  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000140cac802  4885d2               test     rdx, rdx
0000000140cac805  7410                 je       0x140cac817
0000000140cac807  498bc2               mov      rax, r10
0000000140cac80a  4823c2               and      rax, rdx
0000000140cac80d  483bc2               cmp      rax, rdx
0000000140cac810  7405                 je       0x140cac817
0000000140cac812  4532ff               xor      r15b, r15b
0000000140cac815  eb03                 jmp      0x140cac81a
0000000140cac817  41b701               mov      r15b, 1
0000000140cac81a  4c85542478           test     qword ptr [rsp + 0x78], r10
0000000140cac81f  410f95c5             setne    r13b
0000000140cac823  4885db               test     rbx, rbx
0000000140cac826  0f84eb000000         je       0x140cac917
0000000140cac82c  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000140cac831  488bac2488000000     mov      rbp, qword ptr [rsp + 0x88]
0000000140cac839  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000140cac83e  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000140cac846  488bc6               mov      rax, rsi
0000000140cac849  4c89742428           mov      qword ptr [rsp + 0x28], r14
0000000140cac84e  4c8bb42490000000     mov      r14, qword ptr [rsp + 0x90]
0000000140cac856  480bc5               or       rax, rbp
0000000140cac859  490bc6               or       rax, r14
0000000140cac85c  0f84a6000000         je       0x140cac908
0000000140cac862  490fbae21c           bt       r10, 0x1c
0000000140cac867  7319                 jae      0x140cac882
0000000140cac869  e8e224fcff           call     0x140c6ed50
0000000140cac86e  440fb6c0             movzx    r8d, al
0000000140cac872  4533c9               xor      r9d, r9d
0000000140cac875  488bd7               mov      rdx, rdi
0000000140cac878  488bcb               mov      rcx, rbx
0000000140cac87b  e88004fcff           call     0x140c6cd00
0000000140cac880  eb11                 jmp      0x140cac893
0000000140cac882  4533c9               xor      r9d, r9d
0000000140cac885  4533c0               xor      r8d, r8d
0000000140cac888  488bd7               mov      rdx, rdi
0000000140cac88b  488bcb               mov      rcx, rbx
0000000140cac88e  e8bd10fcff           call     0x140c6d950
0000000140cac893  84c0                 test     al, al
0000000140cac895  7409                 je       0x140cac8a0
0000000140cac897  483bdf               cmp      rbx, rdi
0000000140cac89a  7404                 je       0x140cac8a0
0000000140cac89c  32c0                 xor      al, al
0000000140cac89e  eb02                 jmp      0x140cac8a2
0000000140cac8a0  b001                 mov      al, 1
0000000140cac8a2  40f6c601             test     sil, 1
0000000140cac8a6  7404                 je       0x140cac8ac
0000000140cac8a8  84c0                 test     al, al
0000000140cac8aa  7515                 jne      0x140cac8c1
0000000140cac8ac  40f6c602             test     sil, 2
0000000140cac8b0  7404                 je       0x140cac8b6
0000000140cac8b2  84c0                 test     al, al
0000000140cac8b4  740b                 je       0x140cac8c1
0000000140cac8b6  40f6c604             test     sil, 4
0000000140cac8ba  7408                 je       0x140cac8c4
0000000140cac8bc  483bdf               cmp      rbx, rdi
0000000140cac8bf  7503                 jne      0x140cac8c4
0000000140cac8c1  41b401               mov      r12b, 1
0000000140cac8c4  40f6c501             test     bpl, 1
0000000140cac8c8  7404                 je       0x140cac8ce
0000000140cac8ca  84c0                 test     al, al
0000000140cac8cc  7415                 je       0x140cac8e3
0000000140cac8ce  40f6c502             test     bpl, 2
0000000140cac8d2  7404                 je       0x140cac8d8
0000000140cac8d4  84c0                 test     al, al
0000000140cac8d6  750b                 jne      0x140cac8e3
0000000140cac8d8  40f6c504             test     bpl, 4
0000000140cac8dc  7408                 je       0x140cac8e6
0000000140cac8de  483bdf               cmp      rbx, rdi
0000000140cac8e1  7403                 je       0x140cac8e6
0000000140cac8e3  4532ff               xor      r15b, r15b
0000000140cac8e6  41f6c601             test     r14b, 1
0000000140cac8ea  7404                 je       0x140cac8f0
0000000140cac8ec  84c0                 test     al, al
0000000140cac8ee  7515                 jne      0x140cac905
0000000140cac8f0  41f6c602             test     r14b, 2
0000000140cac8f4  7404                 je       0x140cac8fa
0000000140cac8f6  84c0                 test     al, al
0000000140cac8f8  740b                 je       0x140cac905
0000000140cac8fa  41f6c604             test     r14b, 4
0000000140cac8fe  7408                 je       0x140cac908
0000000140cac900  483bdf               cmp      rbx, rdi
0000000140cac903  7503                 jne      0x140cac908
0000000140cac905  41b501               mov      r13b, 1
0000000140cac908  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cac90d  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140cac912  4c8b742428           mov      r14, qword ptr [rsp + 0x28]
0000000140cac917  488b7c2438           mov      rdi, qword ptr [rsp + 0x38]
0000000140cac91c  4584e4               test     r12b, r12b
0000000140cac91f  4c8b642430           mov      r12, qword ptr [rsp + 0x30]
0000000140cac924  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000140cac929  7418                 je       0x140cac943
0000000140cac92b  4584ff               test     r15b, r15b
0000000140cac92e  7413                 je       0x140cac943
0000000140cac930  4584ed               test     r13b, r13b
0000000140cac933  750e                 jne      0x140cac943
0000000140cac935  b001                 mov      al, 1
0000000140cac937  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000140cac93c  4883c440             add      rsp, 0x40
0000000140cac940  415d                 pop      r13
0000000140cac942  c3                   ret      
0000000140cac943  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
0000000140cac948  32c0                 xor      al, al
0000000140cac94a  4883c440             add      rsp, 0x40
0000000140cac94e  415d                 pop      r13
0000000140cac950  c3                   ret      
