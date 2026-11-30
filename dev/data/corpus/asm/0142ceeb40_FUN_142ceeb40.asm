; 0x142ceeb40..0x142ceee22 linear .pdata disassembly
0000000142ceeb40  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142ceeb45  4889542410           mov      qword ptr [rsp + 0x10], rdx
0000000142ceeb4a  55                   push     rbp
0000000142ceeb4b  56                   push     rsi
0000000142ceeb4c  57                   push     rdi
0000000142ceeb4d  4154                 push     r12
0000000142ceeb4f  4155                 push     r13
0000000142ceeb51  4156                 push     r14
0000000142ceeb53  4157                 push     r15
0000000142ceeb55  4883ec40             sub      rsp, 0x40
0000000142ceeb59  488bc2               mov      rax, rdx
0000000142ceeb5c  498be9               mov      rbp, r9
0000000142ceeb5f  482bc1               sub      rax, rcx
0000000142ceeb62  498bf8               mov      rdi, r8
0000000142ceeb65  4883e0f8             and      rax, 0xfffffffffffffff8
0000000142ceeb69  4c8bea               mov      r13, rdx
0000000142ceeb6c  488bd9               mov      rbx, rcx
0000000142ceeb6f  483d00010000         cmp      rax, 0x100
0000000142ceeb75  0f8e93000000         jle      0x142ceec0e
0000000142ceeb7b  0f1f440000           nop      dword ptr [rax + rax]
0000000142ceeb80  4885ff               test     rdi, rdi
0000000142ceeb83  0f8eeb000000         jle      0x142ceec74
0000000142ceeb89  4c8bcd               mov      r9, rbp
0000000142ceeb8c  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142ceeb91  4d8bc5               mov      r8, r13
0000000142ceeb94  488bd3               mov      rdx, rbx
0000000142ceeb97  e864fcffff           call     0x142cee800
0000000142ceeb9c  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000142ceeba1  488bcf               mov      rcx, rdi
0000000142ceeba4  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142ceeba9  498bc6               mov      rax, r14
0000000142ceebac  48c1f902             sar      rcx, 2
0000000142ceebb0  482bc3               sub      rax, rbx
0000000142ceebb3  48d1ff               sar      rdi, 1
0000000142ceebb6  4883e0f8             and      rax, 0xfffffffffffffff8
0000000142ceebba  4803f9               add      rdi, rcx
0000000142ceebbd  4c8bcd               mov      r9, rbp
0000000142ceebc0  498bcd               mov      rcx, r13
0000000142ceebc3  4c8bc7               mov      r8, rdi
0000000142ceebc6  482bce               sub      rcx, rsi
0000000142ceebc9  4883e1f8             and      rcx, 0xfffffffffffffff8
0000000142ceebcd  483bc1               cmp      rax, rcx
0000000142ceebd0  7d10                 jge      0x142ceebe2
0000000142ceebd2  498bd6               mov      rdx, r14
0000000142ceebd5  488bcb               mov      rcx, rbx
0000000142ceebd8  e863ffffff           call     0x142ceeb40
0000000142ceebdd  488bde               mov      rbx, rsi
0000000142ceebe0  eb16                 jmp      0x142ceebf8
0000000142ceebe2  498bd5               mov      rdx, r13
0000000142ceebe5  488bce               mov      rcx, rsi
0000000142ceebe8  e853ffffff           call     0x142ceeb40
0000000142ceebed  4d8bee               mov      r13, r14
0000000142ceebf0  4c89b42488000000     mov      qword ptr [rsp + 0x88], r14
0000000142ceebf8  498bc5               mov      rax, r13
0000000142ceebfb  482bc3               sub      rax, rbx
0000000142ceebfe  4883e0f8             and      rax, 0xfffffffffffffff8
0000000142ceec02  483d00010000         cmp      rax, 0x100
0000000142ceec08  0f8f72ffffff         jg       0x142ceeb80
0000000142ceec0e  493bdd               cmp      rbx, r13
0000000142ceec11  0f84f3010000         je       0x142ceee0a
0000000142ceec17  4c8d6308             lea      r12, [rbx + 8]
0000000142ceec1b  4d8bf4               mov      r14, r12
0000000142ceec1e  4d3be5               cmp      r12, r13
0000000142ceec21  0f84e3010000         je       0x142ceee0a
0000000142ceec27  4c8bfb               mov      r15, rbx
0000000142ceec2a  660f1f440000         nop      word ptr [rax + rax]
0000000142ceec30  498b06               mov      rax, qword ptr [r14]
0000000142ceec33  488d8c2488000000     lea      rcx, [rsp + 0x88]
0000000142ceec3b  488bd3               mov      rdx, rbx
0000000142ceec3e  4889842488000000     mov      qword ptr [rsp + 0x88], rax
0000000142ceec46  498bf6               mov      rsi, r14
0000000142ceec49  ffd5                 call     rbp
0000000142ceec4b  84c0                 test     al, al
0000000142ceec4d  0f8466010000         je       0x142ceedb9
0000000142ceec53  4d8bc6               mov      r8, r14
0000000142ceec56  488bd3               mov      rdx, rbx
0000000142ceec59  4c2bc3               sub      r8, rbx
0000000142ceec5c  498bcc               mov      rcx, r12
0000000142ceec5f  e84cf62000           call     0x142efe2b0
0000000142ceec64  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000142ceec6c  488903               mov      qword ptr [rbx], rax
0000000142ceec6f  e985010000           jmp      0x142ceedf9
0000000142ceec74  4d8bfd               mov      r15, r13
0000000142ceec77  4c2bfb               sub      r15, rbx
0000000142ceec7a  49c1ff03             sar      r15, 3
0000000142ceec7e  4d8bf7               mov      r14, r15
0000000142ceec81  4c897c2430           mov      qword ptr [rsp + 0x30], r15
0000000142ceec86  49d1fe               sar      r14, 1
0000000142ceec89  4d85f6               test     r14, r14
0000000142ceec8c  0f8ecb000000         jle      0x142ceed5d
0000000142ceec92  4d8d6fff             lea      r13, [r15 - 1]
0000000142ceec96  4d8be5               mov      r12, r13
0000000142ceec99  49d1fc               sar      r12, 1
0000000142ceec9c  0f1f4000             nop      dword ptr [rax]
0000000142ceeca0  4a8b44f3f8           mov      rax, qword ptr [rbx + r14*8 - 8]
0000000142ceeca5  49ffce               dec      r14
0000000142ceeca8  4889842480000000     mov      qword ptr [rsp + 0x80], rax
0000000142ceecb0  498bf6               mov      rsi, r14
0000000142ceecb3  498bce               mov      rcx, r14
0000000142ceecb6  4d3bf4               cmp      r14, r12
0000000142ceecb9  7d33                 jge      0x142ceecee
0000000142ceecbb  0f1f440000           nop      dword ptr [rax + rax]
0000000142ceecc0  488d3c09             lea      rdi, [rcx + rcx]
0000000142ceecc4  488d4f02             lea      rcx, [rdi + 2]
0000000142ceecc8  488d0ccb             lea      rcx, [rbx + rcx*8]
0000000142ceeccc  488d51f8             lea      rdx, [rcx - 8]
0000000142ceecd0  ffd5                 call     rbp
0000000142ceecd2  f6d8                 neg      al
0000000142ceecd4  481bc9               sbb      rcx, rcx
0000000142ceecd7  4883c102             add      rcx, 2
0000000142ceecdb  4803cf               add      rcx, rdi
0000000142ceecde  488b04cb             mov      rax, qword ptr [rbx + rcx*8]
0000000142ceece2  488904f3             mov      qword ptr [rbx + rsi*8], rax
0000000142ceece6  488bf1               mov      rsi, rcx
0000000142ceece9  493bcc               cmp      rcx, r12
0000000142ceecec  7cd2                 jl       0x142ceecc0
0000000142ceecee  493bf4               cmp      rsi, r12
0000000142ceecf1  7512                 jne      0x142ceed05
0000000142ceecf3  41f6c701             test     r15b, 1
0000000142ceecf7  750c                 jne      0x142ceed05
0000000142ceecf9  4a8b44fbf8           mov      rax, qword ptr [rbx + r15*8 - 8]
0000000142ceecfe  488904f3             mov      qword ptr [rbx + rsi*8], rax
0000000142ceed02  498bf5               mov      rsi, r13
0000000142ceed05  4c3bf6               cmp      r14, rsi
0000000142ceed08  7d36                 jge      0x142ceed40
0000000142ceed0a  660f1f440000         nop      word ptr [rax + rax]
0000000142ceed10  488d7eff             lea      rdi, [rsi - 1]
0000000142ceed14  48d1ff               sar      rdi, 1
0000000142ceed17  488d942480000000     lea      rdx, [rsp + 0x80]
0000000142ceed1f  4c8d3cfb             lea      r15, [rbx + rdi*8]
0000000142ceed23  498bcf               mov      rcx, r15
0000000142ceed26  ffd5                 call     rbp
0000000142ceed28  84c0                 test     al, al
0000000142ceed2a  740f                 je       0x142ceed3b
0000000142ceed2c  498b07               mov      rax, qword ptr [r15]
0000000142ceed2f  488904f3             mov      qword ptr [rbx + rsi*8], rax
0000000142ceed33  488bf7               mov      rsi, rdi
0000000142ceed36  4c3bf7               cmp      r14, rdi
0000000142ceed39  7cd5                 jl       0x142ceed10
0000000142ceed3b  4c8b7c2430           mov      r15, qword ptr [rsp + 0x30]
0000000142ceed40  488b842480000000     mov      rax, qword ptr [rsp + 0x80]
0000000142ceed48  488904f3             mov      qword ptr [rbx + rsi*8], rax
0000000142ceed4c  4d85f6               test     r14, r14
0000000142ceed4f  0f8f4bffffff         jg       0x142ceeca0
0000000142ceed55  4c8bac2488000000     mov      r13, qword ptr [rsp + 0x88]
0000000142ceed5d  4983ff02             cmp      r15, 2
0000000142ceed61  0f8ca3000000         jl       0x142ceee0a
0000000142ceed67  be08000000           mov      esi, 8
0000000142ceed6c  498d7df8             lea      rdi, [r13 - 8]
0000000142ceed70  482bf3               sub      rsi, rbx
0000000142ceed73  488b07               mov      rax, qword ptr [rdi]
0000000142ceed76  4c8d8c2488000000     lea      r9, [rsp + 0x88]
0000000142ceed7e  4889842488000000     mov      qword ptr [rsp + 0x88], rax
0000000142ceed86  4c8bc7               mov      r8, rdi
0000000142ceed89  488b03               mov      rax, qword ptr [rbx]
0000000142ceed8c  4c2bc3               sub      r8, rbx
0000000142ceed8f  49c1f803             sar      r8, 3
0000000142ceed93  33d2                 xor      edx, edx
0000000142ceed95  488bcb               mov      rcx, rbx
0000000142ceed98  488907               mov      qword ptr [rdi], rax
0000000142ceed9b  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142ceeda0  e89bfcffff           call     0x142ceea40
0000000142ceeda5  4883ef08             sub      rdi, 8
0000000142ceeda9  488d043e             lea      rax, [rsi + rdi]
0000000142ceedad  4883e0f8             and      rax, 0xfffffffffffffff8
0000000142ceedb1  4883f810             cmp      rax, 0x10
0000000142ceedb5  7dbc                 jge      0x142ceed73
0000000142ceedb7  eb51                 jmp      0x142ceee0a
0000000142ceedb9  498bd7               mov      rdx, r15
0000000142ceedbc  488d8c2488000000     lea      rcx, [rsp + 0x88]
0000000142ceedc4  498bff               mov      rdi, r15
0000000142ceedc7  ffd5                 call     rbp
0000000142ceedc9  84c0                 test     al, al
0000000142ceedcb  7421                 je       0x142ceedee
0000000142ceedcd  0f1f00               nop      dword ptr [rax]
0000000142ceedd0  488b07               mov      rax, qword ptr [rdi]
0000000142ceedd3  488d8c2488000000     lea      rcx, [rsp + 0x88]
0000000142ceeddb  488906               mov      qword ptr [rsi], rax
0000000142ceedde  488bf7               mov      rsi, rdi
0000000142ceede1  4883ef08             sub      rdi, 8
0000000142ceede5  488bd7               mov      rdx, rdi
0000000142ceede8  ffd5                 call     rbp
0000000142ceedea  84c0                 test     al, al
0000000142ceedec  75e2                 jne      0x142ceedd0
0000000142ceedee  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
0000000142ceedf6  488906               mov      qword ptr [rsi], rax
0000000142ceedf9  4983c608             add      r14, 8
0000000142ceedfd  4983c708             add      r15, 8
0000000142ceee01  4d3bf5               cmp      r14, r13
0000000142ceee04  0f8526feffff         jne      0x142ceec30
0000000142ceee0a  488b9c2490000000     mov      rbx, qword ptr [rsp + 0x90]
0000000142ceee12  4883c440             add      rsp, 0x40
0000000142ceee16  415f                 pop      r15
0000000142ceee18  415e                 pop      r14
0000000142ceee1a  415d                 pop      r13
0000000142ceee1c  415c                 pop      r12
0000000142ceee1e  5f                   pop      rdi
0000000142ceee1f  5e                   pop      rsi
0000000142ceee20  5d                   pop      rbp
0000000142ceee21  c3                   ret      
