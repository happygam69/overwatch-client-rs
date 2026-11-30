; 0x142cf0900..0x142cf0ad7 linear .pdata disassembly
0000000142cf0900  4c8bdc               mov      r11, rsp
0000000142cf0903  53                   push     rbx
0000000142cf0904  4156                 push     r14
0000000142cf0906  4881eca8000000       sub      rsp, 0xa8
0000000142cf090d  488b052c56dd00       mov      rax, qword ptr [rip + 0xdd562c]
0000000142cf0914  4833c4               xor      rax, rsp
0000000142cf0917  4889842488000000     mov      qword ptr [rsp + 0x88], rax
0000000142cf091f  4d8bf0               mov      r14, r8
0000000142cf0922  488bda               mov      rbx, rdx
0000000142cf0925  4885d2               test     rdx, rdx
0000000142cf0928  0f8479010000         je       0x142cf0aa7
0000000142cf092e  49896b08             mov      qword ptr [r11 + 8], rbp
0000000142cf0932  498973e8             mov      qword ptr [r11 - 0x18], rsi
0000000142cf0936  49897be0             mov      qword ptr [r11 - 0x20], rdi
0000000142cf093a  4d897bd8             mov      qword ptr [r11 - 0x28], r15
0000000142cf093e  6690                 nop      
0000000142cf0940  488b4330             mov      rax, qword ptr [rbx + 0x30]
0000000142cf0944  488b7b38             mov      rdi, qword ptr [rbx + 0x38]
0000000142cf0948  498b7638             mov      rsi, qword ptr [r14 + 0x38]
0000000142cf094c  488bcf               mov      rcx, rdi
0000000142cf094f  4c8b7838             mov      r15, qword ptr [rax + 0x38]
0000000142cf0953  498b4630             mov      rax, qword ptr [r14 + 0x30]
0000000142cf0957  498bd7               mov      rdx, r15
0000000142cf095a  488b6838             mov      rbp, qword ptr [rax + 0x38]
0000000142cf095e  e8edcaffff           call     0x142ced450
0000000142cf0963  84c0                 test     al, al
0000000142cf0965  488bd5               mov      rdx, rbp
0000000142cf0968  488bce               mov      rcx, rsi
0000000142cf096b  4c0f44ff             cmove    r15, rdi
0000000142cf096f  e8dccaffff           call     0x142ced450
0000000142cf0974  84c0                 test     al, al
0000000142cf0976  498bcf               mov      rcx, r15
0000000142cf0979  480f44ee             cmove    rbp, rsi
0000000142cf097d  488bd5               mov      rdx, rbp
0000000142cf0980  e89bc0ffff           call     0x142ceca20
0000000142cf0985  84c0                 test     al, al
0000000142cf0987  743e                 je       0x142cf09c7
0000000142cf0989  488b4b48             mov      rcx, qword ptr [rbx + 0x48]
0000000142cf098d  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cf0992  488d542428           lea      rdx, [rsp + 0x28]
0000000142cf0997  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142cf099b  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cf09a0  488b01               mov      rax, qword ptr [rcx]
0000000142cf09a3  4889442428           mov      qword ptr [rsp + 0x28], rax
0000000142cf09a8  498b4648             mov      rax, qword ptr [r14 + 0x48]
0000000142cf09ac  488b4808             mov      rcx, qword ptr [rax + 8]
0000000142cf09b0  48894c2420           mov      qword ptr [rsp + 0x20], rcx
0000000142cf09b5  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cf09ba  e851c1ffff           call     0x142cecb10
0000000142cf09bf  83f801               cmp      eax, 1
0000000142cf09c2  e995000000           jmp      0x142cf0a5c
0000000142cf09c7  498bd7               mov      rdx, r15
0000000142cf09ca  488bcd               mov      rcx, rbp
0000000142cf09cd  e87ecaffff           call     0x142ced450
0000000142cf09d2  84c0                 test     al, al
0000000142cf09d4  7442                 je       0x142cf0a18
0000000142cf09d6  488b4b48             mov      rcx, qword ptr [rbx + 0x48]
0000000142cf09da  4c8d442458           lea      r8, [rsp + 0x58]
0000000142cf09df  0f104500             movups   xmm0, xmmword ptr [rbp]
0000000142cf09e3  488d542438           lea      rdx, [rsp + 0x38]
0000000142cf09e8  f20f104d10           movsd    xmm1, qword ptr [rbp + 0x10]
0000000142cf09ed  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142cf09f1  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf09f6  488b01               mov      rax, qword ptr [rcx]
0000000142cf09f9  488d4c2440           lea      rcx, [rsp + 0x40]
0000000142cf09fe  4889442438           mov      qword ptr [rsp + 0x38], rax
0000000142cf0a03  0f11442458           movups   xmmword ptr [rsp + 0x58], xmm0
0000000142cf0a08  f20f114c2468         movsd    qword ptr [rsp + 0x68], xmm1
0000000142cf0a0e  e84dc1ffff           call     0x142cecb60
0000000142cf0a13  83f801               cmp      eax, 1
0000000142cf0a16  eb44                 jmp      0x142cf0a5c
0000000142cf0a18  498b4e48             mov      rcx, qword ptr [r14 + 0x48]
0000000142cf0a1c  4c8d442470           lea      r8, [rsp + 0x70]
0000000142cf0a21  488d542448           lea      rdx, [rsp + 0x48]
0000000142cf0a26  488b4108             mov      rax, qword ptr [rcx + 8]
0000000142cf0a2a  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cf0a2f  488b01               mov      rax, qword ptr [rcx]
0000000142cf0a32  488d4c2450           lea      rcx, [rsp + 0x50]
0000000142cf0a37  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cf0a3c  410f1007             movups   xmm0, xmmword ptr [r15]
0000000142cf0a40  0f11442470           movups   xmmword ptr [rsp + 0x70], xmm0
0000000142cf0a45  f2410f104f10         movsd    xmm1, qword ptr [r15 + 0x10]
0000000142cf0a4b  f20f118c2480000000   movsd    qword ptr [rsp + 0x80], xmm1
0000000142cf0a54  e807c1ffff           call     0x142cecb60
0000000142cf0a59  83f8ff               cmp      eax, -1
0000000142cf0a5c  0f94c0               sete     al
0000000142cf0a5f  84c0                 test     al, al
0000000142cf0a61  740f                 je       0x142cf0a72
0000000142cf0a63  488b4310             mov      rax, qword ptr [rbx + 0x10]
0000000142cf0a67  4885c0               test     rax, rax
0000000142cf0a6a  750f                 jne      0x142cf0a7b
0000000142cf0a6c  4c897310             mov      qword ptr [rbx + 0x10], r14
0000000142cf0a70  eb15                 jmp      0x142cf0a87
0000000142cf0a72  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142cf0a76  4885c0               test     rax, rax
0000000142cf0a79  7408                 je       0x142cf0a83
0000000142cf0a7b  488bd8               mov      rbx, rax
0000000142cf0a7e  e9bdfeffff           jmp      0x142cf0940
0000000142cf0a83  4c897308             mov      qword ptr [rbx + 8], r14
0000000142cf0a87  488bbc2498000000     mov      rdi, qword ptr [rsp + 0x98]
0000000142cf0a8f  488bb424a0000000     mov      rsi, qword ptr [rsp + 0xa0]
0000000142cf0a97  488bac24c0000000     mov      rbp, qword ptr [rsp + 0xc0]
0000000142cf0a9f  4c8bbc2490000000     mov      r15, qword ptr [rsp + 0x90]
0000000142cf0aa7  33c0                 xor      eax, eax
0000000142cf0aa9  49891e               mov      qword ptr [r14], rbx
0000000142cf0aac  49894608             mov      qword ptr [r14 + 8], rax
0000000142cf0ab0  49894610             mov      qword ptr [r14 + 0x10], rax
0000000142cf0ab4  41c7461802000000     mov      dword ptr [r14 + 0x18], 2
0000000142cf0abc  488b8c2488000000     mov      rcx, qword ptr [rsp + 0x88]
0000000142cf0ac4  4833cc               xor      rcx, rsp
0000000142cf0ac7  e874329dff           call     0x1426c3d40
0000000142cf0acc  4881c4a8000000       add      rsp, 0xa8
0000000142cf0ad3  415e                 pop      r14
0000000142cf0ad5  5b                   pop      rbx
0000000142cf0ad6  c3                   ret      
