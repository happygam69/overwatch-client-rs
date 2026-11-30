; 0x142ccad80..0x142ccb052 linear .pdata disassembly
0000000142ccad80  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000142ccad85  55                   push     rbp
0000000142ccad86  56                   push     rsi
0000000142ccad87  57                   push     rdi
0000000142ccad88  4154                 push     r12
0000000142ccad8a  4155                 push     r13
0000000142ccad8c  4156                 push     r14
0000000142ccad8e  4157                 push     r15
0000000142ccad90  4881ec40020000       sub      rsp, 0x240
0000000142ccad97  488b05a2b1df00       mov      rax, qword ptr [rip + 0xdfb1a2]
0000000142ccad9e  4833c4               xor      rax, rsp
0000000142ccada1  4889842430020000     mov      qword ptr [rsp + 0x230], rax
0000000142ccada9  4863592c             movsxd   rbx, dword ptr [rcx + 0x2c]
0000000142ccadad  488d3d4cfc2a00       lea      rdi, [rip + 0x2afc4c]
0000000142ccadb4  488be9               mov      rbp, rcx
0000000142ccadb7  895a20               mov      dword ptr [rdx + 0x20], ebx
0000000142ccadba  8bcb                 mov      ecx, ebx
0000000142ccadbc  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ccadc1  458be0               mov      r12d, r8d
0000000142ccadc4  c1e105               shl      ecx, 5
0000000142ccadc7  4c8bfa               mov      r15, rdx
0000000142ccadca  4533c9               xor      r9d, r9d
0000000142ccadcd  4c8bc7               mov      r8, rdi
0000000142ccadd0  ba10000000           mov      edx, 0x10
0000000142ccadd5  e80631feff           call     0x142cadee0
0000000142ccadda  4c8bc3               mov      r8, rbx
0000000142ccaddd  49894710             mov      qword ptr [r15 + 0x10], rax
0000000142ccade1  49c1e005             shl      r8, 5
0000000142ccade5  33d2                 xor      edx, edx
0000000142ccade7  488bc8               mov      rcx, rax
0000000142ccadea  e8613b2300           call     0x142efe950
0000000142ccadef  8b4d38               mov      ecx, dword ptr [rbp + 0x38]
0000000142ccadf2  4533c9               xor      r9d, r9d
0000000142ccadf5  498b5f10             mov      rbx, qword ptr [r15 + 0x10]
0000000142ccadf9  4c8bc7               mov      r8, rdi
0000000142ccadfc  41894f18             mov      dword ptr [r15 + 0x18], ecx
0000000142ccae00  ba10000000           mov      edx, 0x10
0000000142ccae05  c1e105               shl      ecx, 5
0000000142ccae08  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ccae0d  e8ce30feff           call     0x142cadee0
0000000142ccae12  4d634718             movsxd   r8, dword ptr [r15 + 0x18]
0000000142ccae16  33d2                 xor      edx, edx
0000000142ccae18  49c1e005             shl      r8, 5
0000000142ccae1c  488bc8               mov      rcx, rax
0000000142ccae1f  498907               mov      qword ptr [r15], rax
0000000142ccae22  e8293b2300           call     0x142efe950
0000000142ccae27  660f6f1d91324500     movdqa   xmm3, xmmword ptr [rip + 0x453291]
0000000142ccae2f  41bb01000000         mov      r11d, 1
0000000142ccae35  0f5f1dd41e9200       maxps    xmm3, xmmword ptr [rip + 0x921ed4]
0000000142ccae3c  4d8b0f               mov      r9, qword ptr [r15]
0000000142ccae3f  4533ed               xor      r13d, r13d
0000000142ccae42  458bf3               mov      r14d, r11d
0000000142ccae45  4489642430           mov      dword ptr [rsp + 0x30], r12d
0000000142ccae4a  418bf5               mov      esi, r13d
0000000142ccae4d  418bfb               mov      edi, r11d
0000000142ccae50  486344bc2c           movsxd   rax, dword ptr [rsp + rdi*4 + 0x2c]
0000000142ccae55  488bcf               mov      rcx, rdi
0000000142ccae58  4c8b4530             mov      r8, qword ptr [rbp + 0x30]
0000000142ccae5c  48ffcf               dec      rdi
0000000142ccae5f  488d1480             lea      rdx, [rax + rax*4]
0000000142ccae63  4803d2               add      rdx, rdx
0000000142ccae66  418b44d040           mov      eax, dword ptr [r8 + rdx*8 + 0x40]
0000000142ccae6b  3bf0                 cmp      esi, eax
0000000142ccae6d  0f4fc6               cmovg    eax, esi
0000000142ccae70  8bf0                 mov      esi, eax
0000000142ccae72  418b44d03c           mov      eax, dword ptr [r8 + rdx*8 + 0x3c]
0000000142ccae77  85c0                 test     eax, eax
0000000142ccae79  0f8e95000000         jle      0x142ccaf14
0000000142ccae7f  498b4cd028           mov      rcx, qword ptr [r8 + rdx*8 + 0x28]
0000000142ccae84  458bd5               mov      r10d, r13d
0000000142ccae87  4188411f             mov      byte ptr [r9 + 0x1f], al
0000000142ccae8b  488bc3               mov      rax, rbx
0000000142ccae8e  492b4710             sub      rax, qword ptr [r15 + 0x10]
0000000142ccae92  48c1f805             sar      rax, 5
0000000142ccae96  41894118             mov      dword ptr [r9 + 0x18], eax
0000000142ccae9a  41c6411e03           mov      byte ptr [r9 + 0x1e], 3
0000000142ccae9f  410fb744d044         movzx    eax, word ptr [r8 + rdx*8 + 0x44]
0000000142ccaea5  664189411c           mov      word ptr [r9 + 0x1c], ax
0000000142ccaeaa  45396cd03c           cmp      dword ptr [r8 + rdx*8 + 0x3c], r13d
0000000142ccaeaf  7e5c                 jle      0x142ccaf0d
0000000142ccaeb1  4883c13c             add      rcx, 0x3c
0000000142ccaeb5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000142ccaec0  8b41fc               mov      eax, dword ptr [rcx - 4]
0000000142ccaec3  488d4960             lea      rcx, [rcx + 0x60]
0000000142ccaec7  8903                 mov      dword ptr [rbx], eax
0000000142ccaec9  41ffc2               inc      r10d
0000000142ccaecc  8b41a0               mov      eax, dword ptr [rcx - 0x60]
0000000142ccaecf  894304               mov      dword ptr [rbx + 4], eax
0000000142ccaed2  8b41a4               mov      eax, dword ptr [rcx - 0x5c]
0000000142ccaed5  894308               mov      dword ptr [rbx + 8], eax
0000000142ccaed8  8b41a8               mov      eax, dword ptr [rcx - 0x58]
0000000142ccaedb  89430c               mov      dword ptr [rbx + 0xc], eax
0000000142ccaede  8b41ac               mov      eax, dword ptr [rcx - 0x54]
0000000142ccaee1  894310               mov      dword ptr [rbx + 0x10], eax
0000000142ccaee4  8b41b0               mov      eax, dword ptr [rcx - 0x50]
0000000142ccaee7  894314               mov      dword ptr [rbx + 0x14], eax
0000000142ccaeea  0fb741b4             movzx    eax, word ptr [rcx - 0x4c]
0000000142ccaeee  66894318             mov      word ptr [rbx + 0x18], ax
0000000142ccaef2  0fb741b6             movzx    eax, word ptr [rcx - 0x4a]
0000000142ccaef6  6689431a             mov      word ptr [rbx + 0x1a], ax
0000000142ccaefa  0fb741b8             movzx    eax, word ptr [rcx - 0x48]
0000000142ccaefe  6689431c             mov      word ptr [rbx + 0x1c], ax
0000000142ccaf02  4883c320             add      rbx, 0x20
0000000142ccaf06  453b54d03c           cmp      r10d, dword ptr [r8 + rdx*8 + 0x3c]
0000000142ccaf0b  7cb3                 jl       0x142ccaec0
0000000142ccaf0d  b8ffffffff           mov      eax, 0xffffffff
0000000142ccaf12  eb36                 jmp      0x142ccaf4a
0000000142ccaf14  45896918             mov      dword ptr [r9 + 0x18], r13d
0000000142ccaf18  4588691f             mov      byte ptr [r9 + 0x1f], r13b
0000000142ccaf1c  410fb644d030         movzx    eax, byte ptr [r8 + rdx*8 + 0x30]
0000000142ccaf22  4188411e             mov      byte ptr [r9 + 0x1e], al
0000000142ccaf26  410fb744d044         movzx    eax, word ptr [r8 + rdx*8 + 0x44]
0000000142ccaf2c  664189411c           mov      word ptr [r9 + 0x1c], ax
0000000142ccaf31  418b44d038           mov      eax, dword ptr [r8 + rdx*8 + 0x38]
0000000142ccaf36  8944bc30             mov      dword ptr [rsp + rdi*4 + 0x30], eax
0000000142ccaf3a  488d7901             lea      rdi, [rcx + 1]
0000000142ccaf3e  418b44d034           mov      eax, dword ptr [r8 + rdx*8 + 0x34]
0000000142ccaf43  89448c30             mov      dword ptr [rsp + rcx*4 + 0x30], eax
0000000142ccaf47  418bc3               mov      eax, r11d
0000000142ccaf4a  410f100cd0           movups   xmm1, xmmword ptr [r8 + rdx*8]
0000000142ccaf4f  4403f0               add      r14d, eax
0000000142ccaf52  0f5ccb               subps    xmm1, xmm3
0000000142ccaf55  498bc1               mov      rax, r9
0000000142ccaf58  0f28d3               movaps   xmm2, xmm3
0000000142ccaf5b  410f5854d010         addps    xmm2, xmmword ptr [r8 + rdx*8 + 0x10]
0000000142ccaf61  f3410f1109           movss    dword ptr [r9], xmm1
0000000142ccaf66  0f28c1               movaps   xmm0, xmm1
0000000142ccaf69  0fc6c155             shufps   xmm0, xmm1, 0x55
0000000142ccaf6d  f3410f114104         movss    dword ptr [r9 + 4], xmm0
0000000142ccaf73  0f28c2               movaps   xmm0, xmm2
0000000142ccaf76  f3410f11510c         movss    dword ptr [r9 + 0xc], xmm2
0000000142ccaf7c  0fc6c255             shufps   xmm0, xmm2, 0x55
0000000142ccaf80  f3410f114110         movss    dword ptr [r9 + 0x10], xmm0
0000000142ccaf86  0fc6d2aa             shufps   xmm2, xmm2, 0xaa
0000000142ccaf8a  f3410f115114         movss    dword ptr [r9 + 0x14], xmm2
0000000142ccaf90  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142ccaf94  f3410f114908         movss    dword ptr [r9 + 8], xmm1
0000000142ccaf9a  4983c120             add      r9, 0x20
0000000142ccaf9e  498944d020           mov      qword ptr [r8 + rdx*8 + 0x20], rax
0000000142ccafa3  4585f6               test     r14d, r14d
0000000142ccafa6  0f85a4feffff         jne      0x142ccae50
0000000142ccafac  4489642430           mov      dword ptr [rsp + 0x30], r12d
0000000142ccafb1  4d8bd3               mov      r10, r11
0000000142ccafb4  0f1f4000             nop      dword ptr [rax]
0000000142ccafb8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142ccafc0  4a6344942c           movsxd   rax, dword ptr [rsp + r10*4 + 0x2c]
0000000142ccafc5  498bda               mov      rbx, r10
0000000142ccafc8  4c8b4d30             mov      r9, qword ptr [rbp + 0x30]
0000000142ccafcc  49ffca               dec      r10
0000000142ccafcf  418bfb               mov      edi, r11d
0000000142ccafd2  41ffcb               dec      r11d
0000000142ccafd5  4c8d0480             lea      r8, [rax + rax*4]
0000000142ccafd9  4d03c0               add      r8, r8
0000000142ccafdc  47396cc13c           cmp      dword ptr [r9 + r8*8 + 0x3c], r13d
0000000142ccafe1  7f3b                 jg       0x142ccb01e
0000000142ccafe3  4b6344c138           movsxd   rax, dword ptr [r9 + r8*8 + 0x38]
0000000142ccafe8  448d5f01             lea      r11d, [rdi + 1]
0000000142ccafec  4b8b54c120           mov      rdx, qword ptr [r9 + r8*8 + 0x20]
0000000142ccaff1  488d0c80             lea      rcx, [rax + rax*4]
0000000142ccaff5  4803c9               add      rcx, rcx
0000000142ccaff8  498b44c920           mov      rax, qword ptr [r9 + rcx*8 + 0x20]
0000000142ccaffd  482bc2               sub      rax, rdx
0000000142ccb000  48c1f805             sar      rax, 5
0000000142ccb004  894218               mov      dword ptr [rdx + 0x18], eax
0000000142ccb007  438b44c138           mov      eax, dword ptr [r9 + r8*8 + 0x38]
0000000142ccb00c  4289449430           mov      dword ptr [rsp + r10*4 + 0x30], eax
0000000142ccb011  4c8d5301             lea      r10, [rbx + 1]
0000000142ccb015  438b44c134           mov      eax, dword ptr [r9 + r8*8 + 0x34]
0000000142ccb01a  89449c30             mov      dword ptr [rsp + rbx*4 + 0x30], eax
0000000142ccb01e  4585db               test     r11d, r11d
0000000142ccb021  759d                 jne      0x142ccafc0
0000000142ccb023  41897724             mov      dword ptr [r15 + 0x24], esi
0000000142ccb027  488b8c2430020000     mov      rcx, qword ptr [rsp + 0x230]
0000000142ccb02f  4833cc               xor      rcx, rsp
0000000142ccb032  e8098d9fff           call     0x1426c3d40
0000000142ccb037  488b9c2490020000     mov      rbx, qword ptr [rsp + 0x290]
0000000142ccb03f  4881c440020000       add      rsp, 0x240
0000000142ccb046  415f                 pop      r15
0000000142ccb048  415e                 pop      r14
0000000142ccb04a  415d                 pop      r13
0000000142ccb04c  415c                 pop      r12
0000000142ccb04e  5f                   pop      rdi
0000000142ccb04f  5e                   pop      rsi
0000000142ccb050  5d                   pop      rbp
0000000142ccb051  c3                   ret      
