; 0x142cee800..0x142ceea3c linear .pdata disassembly
0000000142cee800  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142cee805  48894c2408           mov      qword ptr [rsp + 8], rcx
0000000142cee80a  55                   push     rbp
0000000142cee80b  56                   push     rsi
0000000142cee80c  57                   push     rdi
0000000142cee80d  4154                 push     r12
0000000142cee80f  4155                 push     r13
0000000142cee811  4156                 push     r14
0000000142cee813  4157                 push     r15
0000000142cee815  4883ec20             sub      rsp, 0x20
0000000142cee819  498bc0               mov      rax, r8
0000000142cee81c  498be9               mov      rbp, r9
0000000142cee81f  482bc2               sub      rax, rdx
0000000142cee822  4d8be8               mov      r13, r8
0000000142cee825  48c1f804             sar      rax, 4
0000000142cee829  4c8be2               mov      r12, rdx
0000000142cee82c  488bca               mov      rcx, rdx
0000000142cee82f  488d1cc2             lea      rbx, [rdx + rax*8]
0000000142cee833  498d40f8             lea      rax, [r8 - 8]
0000000142cee837  482bc2               sub      rax, rdx
0000000142cee83a  48c1f803             sar      rax, 3
0000000142cee83e  4883f828             cmp      rax, 0x28
0000000142cee842  7e64                 jle      0x142cee8a8
0000000142cee844  48ffc0               inc      rax
0000000142cee847  48c1f803             sar      rax, 3
0000000142cee84b  488bf0               mov      rsi, rax
0000000142cee84e  48c1e604             shl      rsi, 4
0000000142cee852  488d3cc500000000     lea      rdi, [rax*8]
0000000142cee85a  488d0417             lea      rax, [rdi + rdx]
0000000142cee85e  4c8d0416             lea      r8, [rsi + rdx]
0000000142cee862  4889442468           mov      qword ptr [rsp + 0x68], rax
0000000142cee867  488bd0               mov      rdx, rax
0000000142cee86a  e811ffffff           call     0x142cee780
0000000142cee86f  488bcb               mov      rcx, rbx
0000000142cee872  4c8d041f             lea      r8, [rdi + rbx]
0000000142cee876  482bcf               sub      rcx, rdi
0000000142cee879  4c8bcd               mov      r9, rbp
0000000142cee87c  488bd3               mov      rdx, rbx
0000000142cee87f  e8fcfeffff           call     0x142cee780
0000000142cee884  4d8d7df8             lea      r15, [r13 - 8]
0000000142cee888  4c8bcd               mov      r9, rbp
0000000142cee88b  4c2bff               sub      r15, rdi
0000000142cee88e  498d4df8             lea      rcx, [r13 - 8]
0000000142cee892  498bd7               mov      rdx, r15
0000000142cee895  4d8d45f8             lea      r8, [r13 - 8]
0000000142cee899  482bce               sub      rcx, rsi
0000000142cee89c  e8dffeffff           call     0x142cee780
0000000142cee8a1  488b4c2468           mov      rcx, qword ptr [rsp + 0x68]
0000000142cee8a6  eb04                 jmp      0x142cee8ac
0000000142cee8a8  4d8d78f8             lea      r15, [r8 - 8]
0000000142cee8ac  4c8bcd               mov      r9, rbp
0000000142cee8af  4d8bc7               mov      r8, r15
0000000142cee8b2  488bd3               mov      rdx, rbx
0000000142cee8b5  e8c6feffff           call     0x142cee780
0000000142cee8ba  488d7308             lea      rsi, [rbx + 8]
0000000142cee8be  4c3be3               cmp      r12, rbx
0000000142cee8c1  7329                 jae      0x142cee8ec
0000000142cee8c3  488d7bf8             lea      rdi, [rbx - 8]
0000000142cee8c7  488bd3               mov      rdx, rbx
0000000142cee8ca  488bcf               mov      rcx, rdi
0000000142cee8cd  ffd5                 call     rbp
0000000142cee8cf  84c0                 test     al, al
0000000142cee8d1  7519                 jne      0x142cee8ec
0000000142cee8d3  488bd7               mov      rdx, rdi
0000000142cee8d6  488bcb               mov      rcx, rbx
0000000142cee8d9  ffd5                 call     rbp
0000000142cee8db  84c0                 test     al, al
0000000142cee8dd  750d                 jne      0x142cee8ec
0000000142cee8df  4883eb08             sub      rbx, 8
0000000142cee8e3  4883ef08             sub      rdi, 8
0000000142cee8e7  4c3be3               cmp      r12, rbx
0000000142cee8ea  72db                 jb       0x142cee8c7
0000000142cee8ec  493bf5               cmp      rsi, r13
0000000142cee8ef  7321                 jae      0x142cee912
0000000142cee8f1  488bd3               mov      rdx, rbx
0000000142cee8f4  488bce               mov      rcx, rsi
0000000142cee8f7  ffd5                 call     rbp
0000000142cee8f9  84c0                 test     al, al
0000000142cee8fb  7515                 jne      0x142cee912
0000000142cee8fd  488bd6               mov      rdx, rsi
0000000142cee900  488bcb               mov      rcx, rbx
0000000142cee903  ffd5                 call     rbp
0000000142cee905  84c0                 test     al, al
0000000142cee907  7509                 jne      0x142cee912
0000000142cee909  4883c608             add      rsi, 8
0000000142cee90d  493bf5               cmp      rsi, r13
0000000142cee910  72df                 jb       0x142cee8f1
0000000142cee912  488bfe               mov      rdi, rsi
0000000142cee915  4c8bfb               mov      r15, rbx
0000000142cee918  493bfd               cmp      rdi, r13
0000000142cee91b  7339                 jae      0x142cee956
0000000142cee91d  0f1f00               nop      dword ptr [rax]
0000000142cee920  488bd7               mov      rdx, rdi
0000000142cee923  488bcb               mov      rcx, rbx
0000000142cee926  ffd5                 call     rbp
0000000142cee928  84c0                 test     al, al
0000000142cee92a  7521                 jne      0x142cee94d
0000000142cee92c  488bd3               mov      rdx, rbx
0000000142cee92f  488bcf               mov      rcx, rdi
0000000142cee932  ffd5                 call     rbp
0000000142cee934  84c0                 test     al, al
0000000142cee936  751e                 jne      0x142cee956
0000000142cee938  483bf7               cmp      rsi, rdi
0000000142cee93b  740c                 je       0x142cee949
0000000142cee93d  488b07               mov      rax, qword ptr [rdi]
0000000142cee940  488b0e               mov      rcx, qword ptr [rsi]
0000000142cee943  488906               mov      qword ptr [rsi], rax
0000000142cee946  48890f               mov      qword ptr [rdi], rcx
0000000142cee949  4883c608             add      rsi, 8
0000000142cee94d  4883c708             add      rdi, 8
0000000142cee951  493bfd               cmp      rdi, r13
0000000142cee954  72ca                 jb       0x142cee920
0000000142cee956  4d3bfc               cmp      r15, r12
0000000142cee959  7642                 jbe      0x142cee99d
0000000142cee95b  4d8d77f8             lea      r14, [r15 - 8]
0000000142cee95f  90                   nop      
0000000142cee960  488bd3               mov      rdx, rbx
0000000142cee963  498bce               mov      rcx, r14
0000000142cee966  ffd5                 call     rbp
0000000142cee968  84c0                 test     al, al
0000000142cee96a  7521                 jne      0x142cee98d
0000000142cee96c  498bd6               mov      rdx, r14
0000000142cee96f  488bcb               mov      rcx, rbx
0000000142cee972  ffd5                 call     rbp
0000000142cee974  84c0                 test     al, al
0000000142cee976  7522                 jne      0x142cee99a
0000000142cee978  4883eb08             sub      rbx, 8
0000000142cee97c  493bde               cmp      rbx, r14
0000000142cee97f  740c                 je       0x142cee98d
0000000142cee981  498b06               mov      rax, qword ptr [r14]
0000000142cee984  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee987  488903               mov      qword ptr [rbx], rax
0000000142cee98a  49890e               mov      qword ptr [r14], rcx
0000000142cee98d  4983ef08             sub      r15, 8
0000000142cee991  4983ee08             sub      r14, 8
0000000142cee995  4d3be7               cmp      r12, r15
0000000142cee998  72c6                 jb       0x142cee960
0000000142cee99a  4d3bfc               cmp      r15, r12
0000000142cee99d  7533                 jne      0x142cee9d2
0000000142cee99f  493bfd               cmp      rdi, r13
0000000142cee9a2  7477                 je       0x142ceea1b
0000000142cee9a4  483bf7               cmp      rsi, rdi
0000000142cee9a7  740c                 je       0x142cee9b5
0000000142cee9a9  488b06               mov      rax, qword ptr [rsi]
0000000142cee9ac  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee9af  488903               mov      qword ptr [rbx], rax
0000000142cee9b2  48890e               mov      qword ptr [rsi], rcx
0000000142cee9b5  488b07               mov      rax, qword ptr [rdi]
0000000142cee9b8  4883c608             add      rsi, 8
0000000142cee9bc  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee9bf  488903               mov      qword ptr [rbx], rax
0000000142cee9c2  4883c308             add      rbx, 8
0000000142cee9c6  48890f               mov      qword ptr [rdi], rcx
0000000142cee9c9  4883c708             add      rdi, 8
0000000142cee9cd  e946ffffff           jmp      0x142cee918
0000000142cee9d2  4983c7f8             add      r15, -8
0000000142cee9d6  493bfd               cmp      rdi, r13
0000000142cee9d9  752b                 jne      0x142ceea06
0000000142cee9db  4883eb08             sub      rbx, 8
0000000142cee9df  4c3bfb               cmp      r15, rbx
0000000142cee9e2  740c                 je       0x142cee9f0
0000000142cee9e4  488b03               mov      rax, qword ptr [rbx]
0000000142cee9e7  498b0f               mov      rcx, qword ptr [r15]
0000000142cee9ea  498907               mov      qword ptr [r15], rax
0000000142cee9ed  48890b               mov      qword ptr [rbx], rcx
0000000142cee9f0  488b46f8             mov      rax, qword ptr [rsi - 8]
0000000142cee9f4  4883ee08             sub      rsi, 8
0000000142cee9f8  488b0b               mov      rcx, qword ptr [rbx]
0000000142cee9fb  488903               mov      qword ptr [rbx], rax
0000000142cee9fe  48890e               mov      qword ptr [rsi], rcx
0000000142ceea01  e912ffffff           jmp      0x142cee918
0000000142ceea06  488b0f               mov      rcx, qword ptr [rdi]
0000000142ceea09  498b07               mov      rax, qword ptr [r15]
0000000142ceea0c  488907               mov      qword ptr [rdi], rax
0000000142ceea0f  4883c708             add      rdi, 8
0000000142ceea13  49890f               mov      qword ptr [r15], rcx
0000000142ceea16  e9fdfeffff           jmp      0x142cee918
0000000142ceea1b  488b442460           mov      rax, qword ptr [rsp + 0x60]
0000000142ceea20  488918               mov      qword ptr [rax], rbx
0000000142ceea23  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142ceea28  48897008             mov      qword ptr [rax + 8], rsi
0000000142ceea2c  4883c420             add      rsp, 0x20
0000000142ceea30  415f                 pop      r15
0000000142ceea32  415e                 pop      r14
0000000142ceea34  415d                 pop      r13
0000000142ceea36  415c                 pop      r12
0000000142ceea38  5f                   pop      rdi
0000000142ceea39  5e                   pop      rsi
0000000142ceea3a  5d                   pop      rbp
0000000142ceea3b  c3                   ret      
