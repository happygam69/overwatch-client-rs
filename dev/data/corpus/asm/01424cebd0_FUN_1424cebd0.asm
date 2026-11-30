; 0x1424cebd0..0x1424cedb1 linear .pdata disassembly
00000001424cebd0  48895c2418           mov      qword ptr [rsp + 0x18], rbx
00000001424cebd5  56                   push     rsi
00000001424cebd6  57                   push     rdi
00000001424cebd7  4156                 push     r14
00000001424cebd9  4883ec20             sub      rsp, 0x20
00000001424cebdd  803a6b               cmp      byte ptr [rdx], 0x6b
00000001424cebe0  4d8bf1               mov      r14, r9
00000001424cebe3  0f852c010000         jne      0x1424ced15
00000001424cebe9  418bc0               mov      eax, r8d
00000001424cebec  c74424486b65792d     mov      dword ptr [rsp + 0x48], 0x2d79656b
00000001424cebf4  2bc2                 sub      eax, edx
00000001424cebf6  c644244c00           mov      byte ptr [rsp + 0x4c], 0
00000001424cebfb  83f804               cmp      eax, 4
00000001424cebfe  0f8611010000         jbe      0x1424ced15
00000001424cec04  8b02                 mov      eax, dword ptr [rdx]
00000001424cec06  3b442448             cmp      eax, dword ptr [rsp + 0x48]
00000001424cec0a  0f8505010000         jne      0x1424ced15
00000001424cec10  488d7204             lea      rsi, [rdx + 4]
00000001424cec14  4c897c2440           mov      qword ptr [rsp + 0x40], r15
00000001424cec19  488bde               mov      rbx, rsi
00000001424cec1c  493bf0               cmp      rsi, r8
00000001424cec1f  7315                 jae      0x1424cec36
00000001424cec21  0fb603               movzx    eax, byte ptr [rbx]
00000001424cec24  3c20                 cmp      al, 0x20
00000001424cec26  740e                 je       0x1424cec36
00000001424cec28  2c09                 sub      al, 9
00000001424cec2a  3c04                 cmp      al, 4
00000001424cec2c  7608                 jbe      0x1424cec36
00000001424cec2e  48ffc3               inc      rbx
00000001424cec31  493bd8               cmp      rbx, r8
00000001424cec34  72eb                 jb       0x1424cec21
00000001424cec36  4c8b7908             mov      r15, qword ptr [rcx + 8]
00000001424cec3a  418b4f14             mov      ecx, dword ptr [r15 + 0x14]
00000001424cec3e  418b4710             mov      eax, dword ptr [r15 + 0x10]
00000001424cec42  3bc1                 cmp      eax, ecx
00000001424cec44  0f8583000000         jne      0x1424ceccd
00000001424cec4a  448d4001             lea      r8d, [rax + 1]
00000001424cec4e  443bc1               cmp      r8d, ecx
00000001424cec51  767a                 jbe      0x1424ceccd
00000001424cec53  8bd1                 mov      edx, ecx
00000001424cec55  b808000000           mov      eax, 8
00000001424cec5a  d1ea                 shr      edx, 1
00000001424cec5c  41b901000000         mov      r9d, 1
00000001424cec62  03d1                 add      edx, ecx
00000001424cec64  498b0f               mov      rcx, qword ptr [r15]
00000001424cec67  443bc2               cmp      r8d, edx
00000001424cec6a  410f47d0             cmova    edx, r8d
00000001424cec6e  3bd0                 cmp      edx, eax
00000001424cec70  0f42d0               cmovb    edx, eax
00000001424cec73  488b01               mov      rax, qword ptr [rcx]
00000001424cec76  4c8d0452             lea      r8, [rdx + rdx*2]
00000001424cec7a  49c1e003             shl      r8, 3
00000001424cec7e  488d542448           lea      rdx, [rsp + 0x48]
00000001424cec83  ff5010               call     qword ptr [rax + 0x10]
00000001424cec86  418b4f10             mov      ecx, dword ptr [r15 + 0x10]
00000001424cec8a  498b5708             mov      rdx, qword ptr [r15 + 8]
00000001424cec8e  4c8d0449             lea      r8, [rcx + rcx*2]
00000001424cec92  488bc8               mov      rcx, rax
00000001424cec95  49c1e003             shl      r8, 3
00000001424cec99  e812f6a200           call     0x142efe2b0
00000001424cec9e  498b0f               mov      rcx, qword ptr [r15]
00000001424ceca1  488bf8               mov      rdi, rax
00000001424ceca4  488b11               mov      rdx, qword ptr [rcx]
00000001424ceca7  4c8b4230             mov      r8, qword ptr [rdx + 0x30]
00000001424cecab  498b5708             mov      rdx, qword ptr [r15 + 8]
00000001424cecaf  41ffd0               call     r8
00000001424cecb2  48b8abaaaaaaaaaaaaaa movabs   rax, 0xaaaaaaaaaaaaaaab
00000001424cecbc  49897f08             mov      qword ptr [r15 + 8], rdi
00000001424cecc0  48f7642448           mul      qword ptr [rsp + 0x48]
00000001424cecc5  48c1ea04             shr      rdx, 4
00000001424cecc9  41895714             mov      dword ptr [r15 + 0x14], edx
00000001424ceccd  418b4710             mov      eax, dword ptr [r15 + 0x10]
00000001424cecd1  0f57c0               xorps    xmm0, xmm0
00000001424cecd4  488d0c40             lea      rcx, [rax + rax*2]
00000001424cecd8  498b4708             mov      rax, qword ptr [r15 + 8]
00000001424cecdc  4c8d04c8             lea      r8, [rax + rcx*8]
00000001424cece0  33c0                 xor      eax, eax
00000001424cece2  498900               mov      qword ptr [r8], rax
00000001424cece5  498d7808             lea      rdi, [r8 + 8]
00000001424cece9  0f1107               movups   xmmword ptr [rdi], xmm0
00000001424cecec  41ff4710             inc      dword ptr [r15 + 0x10]
00000001424cecf0  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
00000001424cecf5  483bf3               cmp      rsi, rbx
00000001424cecf8  731b                 jae      0x1424ced15
00000001424cecfa  660f1f440000         nop      word ptr [rax + rax]
00000001424ced00  0fb606               movzx    eax, byte ptr [rsi]
00000001424ced03  3c20                 cmp      al, 0x20
00000001424ced05  7406                 je       0x1424ced0d
00000001424ced07  2c09                 sub      al, 9
00000001424ced09  3c04                 cmp      al, 4
00000001424ced0b  7718                 ja       0x1424ced25
00000001424ced0d  48ffc6               inc      rsi
00000001424ced10  483bf3               cmp      rsi, rbx
00000001424ced13  72eb                 jb       0x1424ced00
00000001424ced15  b001                 mov      al, 1
00000001424ced17  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424ced1c  4883c420             add      rsp, 0x20
00000001424ced20  415e                 pop      r14
00000001424ced22  5f                   pop      rdi
00000001424ced23  5e                   pop      rsi
00000001424ced24  c3                   ret      
00000001424ced25  482bde               sub      rbx, rsi
00000001424ced28  c644244800           mov      byte ptr [rsp + 0x48], 0
00000001424ced2d  488bd3               mov      rdx, rbx
00000001424ced30  4c8d4c2448           lea      r9, [rsp + 0x48]
00000001424ced35  488bce               mov      rcx, rsi
00000001424ced38  e80303fcff           call     0x14248f040
00000001424ced3d  807c244800           cmp      byte ptr [rsp + 0x48], 0
00000001424ced42  75d1                 jne      0x1424ced15
00000001424ced44  4885c0               test     rax, rax
00000001424ced47  74cc                 je       0x1424ced15
00000001424ced49  488b542460           mov      rdx, qword ptr [rsp + 0x60]
00000001424ced4e  4c3bf2               cmp      r14, rdx
00000001424ced51  734e                 jae      0x1424ceda1
00000001424ced53  410fb606             movzx    eax, byte ptr [r14]
00000001424ced57  3c20                 cmp      al, 0x20
00000001424ced59  7406                 je       0x1424ced61
00000001424ced5b  2c09                 sub      al, 9
00000001424ced5d  3c04                 cmp      al, 4
00000001424ced5f  7718                 ja       0x1424ced79
00000001424ced61  49ffc6               inc      r14
00000001424ced64  4c3bf2               cmp      r14, rdx
00000001424ced67  72ea                 jb       0x1424ced53
00000001424ced69  32c0                 xor      al, al
00000001424ced6b  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424ced70  4883c420             add      rsp, 0x20
00000001424ced74  415e                 pop      r14
00000001424ced76  5f                   pop      rdi
00000001424ced77  5e                   pop      rsi
00000001424ced78  c3                   ret      
00000001424ced79  492bd6               sub      rdx, r14
00000001424ced7c  c644244800           mov      byte ptr [rsp + 0x48], 0
00000001424ced81  4c8d4c2448           lea      r9, [rsp + 0x48]
00000001424ced86  4c8bc7               mov      r8, rdi
00000001424ced89  498bce               mov      rcx, r14
00000001424ced8c  e83f02fcff           call     0x14248efd0
00000001424ced91  807c244800           cmp      byte ptr [rsp + 0x48], 0
00000001424ced96  7509                 jne      0x1424ceda1
00000001424ced98  4885c0               test     rax, rax
00000001424ced9b  0f8574ffffff         jne      0x1424ced15
00000001424ceda1  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
00000001424ceda6  32c0                 xor      al, al
00000001424ceda8  4883c420             add      rsp, 0x20
00000001424cedac  415e                 pop      r14
00000001424cedae  5f                   pop      rdi
00000001424cedaf  5e                   pop      rsi
00000001424cedb0  c3                   ret      
