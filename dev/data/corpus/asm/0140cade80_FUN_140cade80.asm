; 0x140cade80..0x140cae044 linear .pdata disassembly
0000000140cade80  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140cade85  55                   push     rbp
0000000140cade86  56                   push     rsi
0000000140cade87  57                   push     rdi
0000000140cade88  4883ec30             sub      rsp, 0x30
0000000140cade8c  807c247000           cmp      byte ptr [rsp + 0x70], 0
0000000140cade91  498bd8               mov      rbx, r8
0000000140cade94  488bf2               mov      rsi, rdx
0000000140cade97  488bf9               mov      rdi, rcx
0000000140cade9a  7460                 je       0x140cadefc
0000000140cade9c  8b6918               mov      ebp, dword ptr [rcx + 0x18]
0000000140cade9f  8b411c               mov      eax, dword ptr [rcx + 0x1c]
0000000140cadea2  3bc5                 cmp      eax, ebp
0000000140cadea4  7339                 jae      0x140cadedf
0000000140cadea6  4c8b5f08             mov      r11, qword ptr [rdi + 8]
0000000140cadeaa  448d4001             lea      r8d, [rax + 1]
0000000140cadeae  8bc8                 mov      ecx, eax
0000000140cadeb0  4489471c             mov      dword ptr [rdi + 0x1c], r8d
0000000140cadeb4  41c1e806             shr      r8d, 6
0000000140cadeb8  49d3eb               shr      r11, cl
0000000140cadebb  c1e806               shr      eax, 6
0000000140cadebe  413bc0               cmp      eax, r8d
0000000140cadec1  7416                 je       0x140caded9
0000000140cadec3  8d453f               lea      eax, [rbp + 0x3f]
0000000140cadec6  c1e806               shr      eax, 6
0000000140cadec9  443bc0               cmp      r8d, eax
0000000140cadecc  730b                 jae      0x140caded9
0000000140cadece  488b07               mov      rax, qword ptr [rdi]
0000000140caded1  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140caded5  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140caded9  41f6c301             test     r11b, 1
0000000140cadedd  751d                 jne      0x140cadefc
0000000140cadedf  8b02                 mov      eax, dword ptr [rdx]
0000000140cadee1  8903                 mov      dword ptr [rbx], eax
0000000140cadee3  8b4204               mov      eax, dword ptr [rdx + 4]
0000000140cadee6  894304               mov      dword ptr [rbx + 4], eax
0000000140cadee9  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140cadeec  894308               mov      dword ptr [rbx + 8], eax
0000000140cadeef  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cadef4  4883c430             add      rsp, 0x30
0000000140cadef8  5f                   pop      rdi
0000000140cadef9  5e                   pop      rsi
0000000140cadefa  5d                   pop      rbp
0000000140cadefb  c3                   ret      
0000000140cadefc  4c89742450           mov      qword ptr [rsp + 0x50], r14
0000000140cadf01  458bd9               mov      r11d, r9d
0000000140cadf04  458bf1               mov      r14d, r9d
0000000140cadf07  4c897c2458           mov      qword ptr [rsp + 0x58], r15
0000000140cadf0c  418be9               mov      ebp, r9d
0000000140cadf0f  4183e609             and      r14d, 9
0000000140cadf13  4183e303             and      r11d, 3
0000000140cadf17  83e505               and      ebp, 5
0000000140cadf1a  41f6c170             test     r9b, 0x70
0000000140cadf1e  0f84c0000000         je       0x140cadfe4
0000000140cadf24  448b7f18             mov      r15d, dword ptr [rdi + 0x18]
0000000140cadf28  8b471c               mov      eax, dword ptr [rdi + 0x1c]
0000000140cadf2b  413bc7               cmp      eax, r15d
0000000140cadf2e  0f83b0000000         jae      0x140cadfe4
0000000140cadf34  4c8b4708             mov      r8, qword ptr [rdi + 8]
0000000140cadf38  448d5001             lea      r10d, [rax + 1]
0000000140cadf3c  8bc8                 mov      ecx, eax
0000000140cadf3e  4489571c             mov      dword ptr [rdi + 0x1c], r10d
0000000140cadf42  41c1ea06             shr      r10d, 6
0000000140cadf46  49d3e8               shr      r8, cl
0000000140cadf49  c1e806               shr      eax, 6
0000000140cadf4c  413bc2               cmp      eax, r10d
0000000140cadf4f  7417                 je       0x140cadf68
0000000140cadf51  418d473f             lea      eax, [r15 + 0x3f]
0000000140cadf55  c1e806               shr      eax, 6
0000000140cadf58  443bd0               cmp      r10d, eax
0000000140cadf5b  730b                 jae      0x140cadf68
0000000140cadf5d  488b07               mov      rax, qword ptr [rdi]
0000000140cadf60  4a8b0cd0             mov      rcx, qword ptr [rax + r10*8]
0000000140cadf64  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140cadf68  41f6c001             test     r8b, 1
0000000140cadf6c  7476                 je       0x140cadfe4
0000000140cadf6e  41f6c110             test     r9b, 0x10
0000000140cadf72  7422                 je       0x140cadf96
0000000140cadf74  f30f100a             movss    xmm1, dword ptr [rdx]
0000000140cadf78  458bcb               mov      r9d, r11d
0000000140cadf7b  4c8bc3               mov      r8, rbx
0000000140cadf7e  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cadf83  488bcf               mov      rcx, rdi
0000000140cadf86  e815fcffff           call     0x140cadba0
0000000140cadf8b  33c0                 xor      eax, eax
0000000140cadf8d  48894304             mov      qword ptr [rbx + 4], rax
0000000140cadf91  e997000000           jmp      0x140cae02d
0000000140cadf96  41f6c120             test     r9b, 0x20
0000000140cadf9a  7422                 je       0x140cadfbe
0000000140cadf9c  f30f104a04           movss    xmm1, dword ptr [rdx + 4]
0000000140cadfa1  4c8d4304             lea      r8, [rbx + 4]
0000000140cadfa5  448bcd               mov      r9d, ebp
0000000140cadfa8  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cadfad  488bcf               mov      rcx, rdi
0000000140cadfb0  e8ebfbffff           call     0x140cadba0
0000000140cadfb5  33c0                 xor      eax, eax
0000000140cadfb7  8903                 mov      dword ptr [rbx], eax
0000000140cadfb9  894308               mov      dword ptr [rbx + 8], eax
0000000140cadfbc  eb6f                 jmp      0x140cae02d
0000000140cadfbe  41f6c140             test     r9b, 0x40
0000000140cadfc2  7420                 je       0x140cadfe4
0000000140cadfc4  f30f104a08           movss    xmm1, dword ptr [rdx + 8]
0000000140cadfc9  4c8d4308             lea      r8, [rbx + 8]
0000000140cadfcd  458bce               mov      r9d, r14d
0000000140cadfd0  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cadfd5  488bcf               mov      rcx, rdi
0000000140cadfd8  e8c3fbffff           call     0x140cadba0
0000000140cadfdd  33c0                 xor      eax, eax
0000000140cadfdf  488903               mov      qword ptr [rbx], rax
0000000140cadfe2  eb49                 jmp      0x140cae02d
0000000140cadfe4  f30f100a             movss    xmm1, dword ptr [rdx]
0000000140cadfe8  458bcb               mov      r9d, r11d
0000000140cadfeb  4c8bc3               mov      r8, rbx
0000000140cadfee  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cadff3  488bcf               mov      rcx, rdi
0000000140cadff6  e8a5fbffff           call     0x140cadba0
0000000140cadffb  f30f104e04           movss    xmm1, dword ptr [rsi + 4]
0000000140cae000  4c8d4304             lea      r8, [rbx + 4]
0000000140cae004  448bcd               mov      r9d, ebp
0000000140cae007  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cae00c  488bcf               mov      rcx, rdi
0000000140cae00f  e88cfbffff           call     0x140cadba0
0000000140cae014  f30f104e08           movss    xmm1, dword ptr [rsi + 8]
0000000140cae019  4c8d4308             lea      r8, [rbx + 8]
0000000140cae01d  458bce               mov      r9d, r14d
0000000140cae020  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140cae025  488bcf               mov      rcx, rdi
0000000140cae028  e873fbffff           call     0x140cadba0
0000000140cae02d  4c8b742450           mov      r14, qword ptr [rsp + 0x50]
0000000140cae032  4c8b7c2458           mov      r15, qword ptr [rsp + 0x58]
0000000140cae037  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140cae03c  4883c430             add      rsp, 0x30
0000000140cae040  5f                   pop      rdi
0000000140cae041  5e                   pop      rsi
0000000140cae042  5d                   pop      rbp
0000000140cae043  c3                   ret      
