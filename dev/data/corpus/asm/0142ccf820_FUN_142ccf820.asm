; 0x142ccf820..0x142cd00be linear .pdata disassembly
0000000142ccf820  4c8bdc               mov      r11, rsp
0000000142ccf823  53                   push     rbx
0000000142ccf824  55                   push     rbp
0000000142ccf825  56                   push     rsi
0000000142ccf826  57                   push     rdi
0000000142ccf827  4154                 push     r12
0000000142ccf829  4155                 push     r13
0000000142ccf82b  4156                 push     r14
0000000142ccf82d  4881ecf0000000       sub      rsp, 0xf0
0000000142ccf834  488bf9               mov      rdi, rcx
0000000142ccf837  488bda               mov      rbx, rdx
0000000142ccf83a  418bf0               mov      esi, r8d
0000000142ccf83d  458be0               mov      r12d, r8d
0000000142ccf840  448b4104             mov      r8d, dword ptr [rcx + 4]
0000000142ccf844  d1fe                 sar      esi, 1
0000000142ccf846  8bc6                 mov      eax, esi
0000000142ccf848  99                   cdq      
0000000142ccf849  418d48ff             lea      ecx, [r8 - 1]
0000000142ccf84d  f7f9                 idiv     ecx
0000000142ccf84f  898c2440010000       mov      dword ptr [rsp + 0x140], ecx
0000000142ccf856  0fafc8               imul     ecx, eax
0000000142ccf859  448be8               mov      r13d, eax
0000000142ccf85c  450fafe8             imul     r13d, r8d
0000000142ccf860  8be8                 mov      ebp, eax
0000000142ccf862  448d7001             lea      r14d, [rax + 1]
0000000142ccf866  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142ccf86a  2bf1                 sub      esi, ecx
0000000142ccf86c  428d0c2e             lea      ecx, [rsi + r13]
0000000142ccf870  4863c9               movsxd   rcx, ecx
0000000142ccf873  8d5601               lea      edx, [rsi + 1]
0000000142ccf876  48894c2440           mov      qword ptr [rsp + 0x40], rcx
0000000142ccf87b  807cc80704           cmp      byte ptr [rax + rcx*8 + 7], 4
0000000142ccf880  0f8426080000         je       0x142cd00ac
0000000142ccf886  4d897b10             mov      qword ptr [r11 + 0x10], r15
0000000142ccf88a  8d4a01               lea      ecx, [rdx + 1]
0000000142ccf88d  410f2973b8           movaps   xmmword ptr [r11 - 0x48], xmm6
0000000142ccf892  8d46ff               lea      eax, [rsi - 1]
0000000142ccf895  410f297ba8           movaps   xmmword ptr [r11 - 0x58], xmm7
0000000142ccf89a  458d7e01             lea      r15d, [r14 + 1]
0000000142ccf89e  448bc9               mov      r9d, ecx
0000000142ccf8a1  450f294398           movaps   xmmword ptr [r11 - 0x68], xmm8
0000000142ccf8a6  4533c0               xor      r8d, r8d
0000000142ccf8a9  450f294b88           movaps   xmmword ptr [r11 - 0x78], xmm9
0000000142ccf8ae  85c0                 test     eax, eax
0000000142ccf8b0  450f299378ffffff     movaps   xmmword ptr [r11 - 0x88], xmm10
0000000142ccf8b8  450f299b68ffffff     movaps   xmmword ptr [r11 - 0x98], xmm11
0000000142ccf8c0  458bd0               mov      r10d, r8d
0000000142ccf8c3  440f4fd0             cmovg    r10d, eax
0000000142ccf8c7  450f29a358ffffff     movaps   xmmword ptr [r11 - 0xa8], xmm12
0000000142ccf8cf  448b1f               mov      r11d, dword ptr [rdi]
0000000142ccf8d2  428d042a             lea      eax, [rdx + r13]
0000000142ccf8d6  8b5704               mov      edx, dword ptr [rdi + 4]
0000000142ccf8d9  41ffcb               dec      r11d
0000000142ccf8dc  398c2440010000       cmp      dword ptr [rsp + 0x140], ecx
0000000142ccf8e3  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142ccf8e8  440f4c8c2440010000   cmovl    r9d, dword ptr [rsp + 0x140]
0000000142ccf8f1  89842448010000       mov      dword ptr [rsp + 0x148], eax
0000000142ccf8f8  410fafd6             imul     edx, r14d
0000000142ccf8fc  440f296c2470         movaps   xmmword ptr [rsp + 0x70], xmm13
0000000142ccf902  440f29742460         movaps   xmmword ptr [rsp + 0x60], xmm14
0000000142ccf908  440f297c2450         movaps   xmmword ptr [rsp + 0x50], xmm15
0000000142ccf90e  8d0432               lea      eax, [rdx + rsi]
0000000142ccf911  89842430010000       mov      dword ptr [rsp + 0x130], eax
0000000142ccf918  8d4601               lea      eax, [rsi + 1]
0000000142ccf91b  03c2                 add      eax, edx
0000000142ccf91d  89842440010000       mov      dword ptr [rsp + 0x140], eax
0000000142ccf924  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142ccf928  f30f1034c8           movss    xmm6, dword ptr [rax + rcx*8]
0000000142ccf92d  488b4f38             mov      rcx, qword ptr [rdi + 0x38]
0000000142ccf931  4863842448010000     movsxd   rax, dword ptr [rsp + 0x148]
0000000142ccf939  f30f103cc1           movss    xmm7, dword ptr [rcx + rax*8]
0000000142ccf93e  8d0432               lea      eax, [rdx + rsi]
0000000142ccf941  4898                 cdqe     
0000000142ccf943  f3440f1004c1         movss    xmm8, dword ptr [rcx + rax*8]
0000000142ccf949  4863842440010000     movsxd   rax, dword ptr [rsp + 0x140]
0000000142ccf951  f3440f100cc1         movss    xmm9, dword ptr [rcx + rax*8]
0000000142ccf957  8d4dff               lea      ecx, [rbp - 1]
0000000142ccf95a  85c9                 test     ecx, ecx
0000000142ccf95c  440f4fc1             cmovg    r8d, ecx
0000000142ccf960  440faf4704           imul     r8d, dword ptr [rdi + 4]
0000000142ccf965  418d0430             lea      eax, [r8 + rsi]
0000000142ccf969  4863c8               movsxd   rcx, eax
0000000142ccf96c  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142ccf970  f30f1004c8           movss    xmm0, dword ptr [rax + rcx*8]
0000000142ccf975  418d4001             lea      eax, [r8 + 1]
0000000142ccf979  4c8b4738             mov      r8, qword ptr [rdi + 0x38]
0000000142ccf97d  03c6                 add      eax, esi
0000000142ccf97f  4863c8               movsxd   rcx, eax
0000000142ccf982  453bdf               cmp      r11d, r15d
0000000142ccf985  f30f11442428         movss    dword ptr [rsp + 0x28], xmm0
0000000142ccf98b  438d042a             lea      eax, [r10 + r13]
0000000142ccf98f  f3410f1004c8         movss    xmm0, dword ptr [r8 + rcx*8]
0000000142ccf995  4863c8               movsxd   rcx, eax
0000000142ccf998  438d0429             lea      eax, [r9 + r13]
0000000142ccf99c  f30f11442420         movss    dword ptr [rsp + 0x20], xmm0
0000000142ccf9a2  f3410f1004c8         movss    xmm0, dword ptr [r8 + rcx*8]
0000000142ccf9a8  4863c8               movsxd   rcx, eax
0000000142ccf9ab  418d0412             lea      eax, [r10 + rdx]
0000000142ccf9af  f30f11442424         movss    dword ptr [rsp + 0x24], xmm0
0000000142ccf9b5  f3410f1004c8         movss    xmm0, dword ptr [r8 + rcx*8]
0000000142ccf9bb  4863c8               movsxd   rcx, eax
0000000142ccf9be  428d040a             lea      eax, [rdx + r9]
0000000142ccf9c2  418bd7               mov      edx, r15d
0000000142ccf9c5  f30f11842448010000   movss    dword ptr [rsp + 0x148], xmm0
0000000142ccf9ce  410f4cd3             cmovl    edx, r11d
0000000142ccf9d2  0faf5704             imul     edx, dword ptr [rdi + 4]
0000000142ccf9d6  f3450f1034c8         movss    xmm14, dword ptr [r8 + rcx*8]
0000000142ccf9dc  4863c8               movsxd   rcx, eax
0000000142ccf9df  f3410f1004c8         movss    xmm0, dword ptr [r8 + rcx*8]
0000000142ccf9e5  f30f11442430         movss    dword ptr [rsp + 0x30], xmm0
0000000142ccf9eb  8d0432               lea      eax, [rdx + rsi]
0000000142ccf9ee  4863c8               movsxd   rcx, eax
0000000142ccf9f1  f3450f103cc8         movss    xmm15, dword ptr [r8 + rcx*8]
0000000142ccf9f7  448d4601             lea      r8d, [rsi + 1]
0000000142ccf9fb  428d0402             lea      eax, [rdx + r8]
0000000142ccf9ff  660f6edd             movd     xmm3, ebp
0000000142ccfa03  488b5738             mov      rdx, qword ptr [rdi + 0x38]
0000000142ccfa07  4863c8               movsxd   rcx, eax
0000000142ccfa0a  0f5bdb               cvtdq2ps xmm3, xmm3
0000000142ccfa0d  f30f1004ca           movss    xmm0, dword ptr [rdx + rcx*8]
0000000142ccfa12  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142ccfa17  660f6ed6             movd     xmm2, esi
0000000142ccfa1b  0f5bd2               cvtdq2ps xmm2, xmm2
0000000142ccfa1e  0fb644ca07           movzx    eax, byte ptr [rdx + rcx*8 + 7]
0000000142ccfa23  f30f1144242c         movss    dword ptr [rsp + 0x2c], xmm0
0000000142ccfa29  f30f104708           movss    xmm0, dword ptr [rdi + 8]
0000000142ccfa2e  f30f59d8             mulss    xmm3, xmm0
0000000142ccfa32  f30f59d0             mulss    xmm2, xmm0
0000000142ccfa36  0f28e3               movaps   xmm4, xmm3
0000000142ccfa39  440f28db             movaps   xmm11, xmm3
0000000142ccfa3d  f30f58e0             addss    xmm4, xmm0
0000000142ccfa41  f3440f5cd8           subss    xmm11, xmm0
0000000142ccfa46  0f28ea               movaps   xmm5, xmm2
0000000142ccfa49  f30f58e8             addss    xmm5, xmm0
0000000142ccfa4d  440f28d2             movaps   xmm10, xmm2
0000000142ccfa51  f3440f5cd0           subss    xmm10, xmm0
0000000142ccfa56  440f28e4             movaps   xmm12, xmm4
0000000142ccfa5a  f3440f58e0           addss    xmm12, xmm0
0000000142ccfa5f  440f28ed             movaps   xmm13, xmm5
0000000142ccfa63  f3440f58e8           addss    xmm13, xmm0
0000000142ccfa68  85c0                 test     eax, eax
0000000142ccfa6a  750d                 jne      0x142ccfa79
0000000142ccfa6c  400fb6c5             movzx    eax, bpl
0000000142ccfa70  f6d0                 not      al
0000000142ccfa72  4032c6               xor      al, sil
0000000142ccfa75  2401                 and      al, 1
0000000142ccfa77  eb06                 jmp      0x142ccfa7f
0000000142ccfa79  83f801               cmp      eax, 1
0000000142ccfa7c  0f94c0               sete     al
0000000142ccfa7f  418bcc               mov      ecx, r12d
0000000142ccfa82  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfa8a  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfa8f  83e101               and      ecx, 1
0000000142ccfa92  84c0                 test     al, al
0000000142ccfa94  0f8499020000         je       0x142ccfd33
0000000142ccfa9a  f30f10cb             movss    xmm1, xmm3
0000000142ccfa9e  85c9                 test     ecx, ecx
0000000142ccfaa0  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfaa4  428d0c2e             lea      ecx, [rsi + r13]
0000000142ccfaa8  f30f10ca             movss    xmm1, xmm2
0000000142ccfaac  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfab0  f30f10ce             movss    xmm1, xmm6
0000000142ccfab4  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfab8  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfabd  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfac5  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfaca  f30f10c4             movss    xmm0, xmm4
0000000142ccface  0f110b               movups   xmmword ptr [rbx], xmm1
0000000142ccfad1  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfad5  0f8522010000         jne      0x142ccfbfd
0000000142ccfadb  f30f10c2             movss    xmm0, xmm2
0000000142ccfadf  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfae3  f3410f10c0           movss    xmm0, xmm8
0000000142ccfae8  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfaec  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142ccfaf0  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfaf5  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfafd  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfb02  f30f10cc             movss    xmm1, xmm4
0000000142ccfb06  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfb0a  f30f10cd             movss    xmm1, xmm5
0000000142ccfb0e  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfb12  f3410f10c9           movss    xmm1, xmm9
0000000142ccfb17  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfb1b  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142ccfb1f  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccfb22  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfb27  ffc0                 inc      eax
0000000142ccfb29  03c8                 add      ecx, eax
0000000142ccfb2b  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfb33  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfb38  418bc7               mov      eax, r15d
0000000142ccfb3b  f30f10c4             movss    xmm0, xmm4
0000000142ccfb3f  894b60               mov      dword ptr [rbx + 0x60], ecx
0000000142ccfb42  8b8c2430010000       mov      ecx, dword ptr [rsp + 0x130]
0000000142ccfb49  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfb4d  ffc1                 inc      ecx
0000000142ccfb4f  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccfb52  f3410f10c2           movss    xmm0, xmm10
0000000142ccfb57  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfb5b  f3410f10c6           movss    xmm0, xmm14
0000000142ccfb60  894b64               mov      dword ptr [rbx + 0x64], ecx
0000000142ccfb63  8b8c2440010000       mov      ecx, dword ptr [rsp + 0x140]
0000000142ccfb6a  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfb6e  ffc1                 inc      ecx
0000000142ccfb70  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccfb73  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfb78  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142ccfb7c  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfb84  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfb89  f3410f10cc           movss    xmm1, xmm12
0000000142ccfb8e  894b68               mov      dword ptr [rbx + 0x68], ecx
0000000142ccfb91  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfb95  f30f10ca             movss    xmm1, xmm2
0000000142ccfb99  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfb9d  f3410f10cf           movss    xmm1, xmm15
0000000142ccfba2  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfba6  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
0000000142ccfbaa  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfbaf  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfbb7  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfbbc  f30f10c3             movss    xmm0, xmm3
0000000142ccfbc0  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfbc4  f30f10c5             movss    xmm0, xmm5
0000000142ccfbc8  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfbcc  f30f10c7             movss    xmm0, xmm7
0000000142ccfbd0  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfbd4  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142ccfbd8  0faf4704             imul     eax, dword ptr [rdi + 4]
0000000142ccfbdc  03c6                 add      eax, esi
0000000142ccfbde  89436c               mov      dword ptr [rbx + 0x6c], eax
0000000142ccfbe1  418d4701             lea      eax, [r15 + 1]
0000000142ccfbe5  0faf4704             imul     eax, dword ptr [rdi + 4]
0000000142ccfbe9  ffc0                 inc      eax
0000000142ccfbeb  03c6                 add      eax, esi
0000000142ccfbed  894370               mov      dword ptr [rbx + 0x70], eax
0000000142ccfbf0  440faf7704           imul     r14d, dword ptr [rdi + 4]
0000000142ccfbf5  4503f0               add      r14d, r8d
0000000142ccfbf8  e9f6030000           jmp      0x142ccfff3
0000000142ccfbfd  f30f10c5             movss    xmm0, xmm5
0000000142ccfc01  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfc05  f3410f10c1           movss    xmm0, xmm9
0000000142ccfc0a  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfc0e  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142ccfc12  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfc17  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfc1f  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfc24  f30f10cb             movss    xmm1, xmm3
0000000142ccfc28  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfc2c  f30f10cd             movss    xmm1, xmm5
0000000142ccfc30  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfc34  f30f10cf             movss    xmm1, xmm7
0000000142ccfc38  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfc3c  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142ccfc40  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccfc43  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfc48  ffc0                 inc      eax
0000000142ccfc4a  03c8                 add      ecx, eax
0000000142ccfc4c  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfc54  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfc59  f30f10c4             movss    xmm0, xmm4
0000000142ccfc5d  894b60               mov      dword ptr [rbx + 0x60], ecx
0000000142ccfc60  8b8c2440010000       mov      ecx, dword ptr [rsp + 0x140]
0000000142ccfc67  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfc6b  ffc1                 inc      ecx
0000000142ccfc6d  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccfc70  f30f10c2             movss    xmm0, xmm2
0000000142ccfc74  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfc78  f3410f10c0           movss    xmm0, xmm8
0000000142ccfc7d  894b64               mov      dword ptr [rbx + 0x64], ecx
0000000142ccfc80  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccfc83  438d0c28             lea      ecx, [r8 + r13]
0000000142ccfc87  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfc8b  ffc0                 inc      eax
0000000142ccfc8d  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfc92  03c8                 add      ecx, eax
0000000142ccfc94  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142ccfc98  f30f10842448010000   movss    xmm0, dword ptr [rsp + 0x148]
0000000142ccfca1  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfca9  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfcae  f30f10cb             movss    xmm1, xmm3
0000000142ccfcb2  894b68               mov      dword ptr [rbx + 0x68], ecx
0000000142ccfcb5  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfcb9  f3410f10cd           movss    xmm1, xmm13
0000000142ccfcbe  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfcc2  f30f10c8             movss    xmm1, xmm0
0000000142ccfcc6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfcca  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
0000000142ccfcce  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfcd3  f30f104c2420         movss    xmm1, dword ptr [rsp + 0x20]
0000000142ccfcd9  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfce1  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfce6  f3410f10c3           movss    xmm0, xmm11
0000000142ccfceb  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfcef  f30f10c5             movss    xmm0, xmm5
0000000142ccfcf3  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfcf7  f30f10c1             movss    xmm0, xmm1
0000000142ccfcfb  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfcff  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142ccfd03  440faf7f04           imul     r15d, dword ptr [rdi + 4]
0000000142ccfd08  418d4701             lea      eax, [r15 + 1]
0000000142ccfd0c  03c6                 add      eax, esi
0000000142ccfd0e  89436c               mov      dword ptr [rbx + 0x6c], eax
0000000142ccfd11  418d4001             lea      eax, [r8 + 1]
0000000142ccfd15  440faf7704           imul     r14d, dword ptr [rdi + 4]
0000000142ccfd1a  41ffc6               inc      r14d
0000000142ccfd1d  4103c6               add      eax, r14d
0000000142ccfd20  448bf5               mov      r14d, ebp
0000000142ccfd23  894370               mov      dword ptr [rbx + 0x70], eax
0000000142ccfd26  440faf7704           imul     r14d, dword ptr [rdi + 4]
0000000142ccfd2b  4503f0               add      r14d, r8d
0000000142ccfd2e  e9c0020000           jmp      0x142ccfff3
0000000142ccfd33  85c9                 test     ecx, ecx
0000000142ccfd35  0f8554010000         jne      0x142ccfe8f
0000000142ccfd3b  f30f10cb             movss    xmm1, xmm3
0000000142ccfd3f  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfd43  f30f10ca             movss    xmm1, xmm2
0000000142ccfd47  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfd4b  f30f10ce             movss    xmm1, xmm6
0000000142ccfd4f  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfd53  0f110b               movups   xmmword ptr [rbx], xmm1
0000000142ccfd56  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfd5b  894c244c             mov      dword ptr [rsp + 0x4c], ecx
0000000142ccfd5f  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfd64  f30f10c4             movss    xmm0, xmm4
0000000142ccfd68  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfd6c  f30f10c2             movss    xmm0, xmm2
0000000142ccfd70  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfd74  f3410f10c0           movss    xmm0, xmm8
0000000142ccfd79  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfd7d  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142ccfd81  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfd86  894c244c             mov      dword ptr [rsp + 0x4c], ecx
0000000142ccfd8a  428d0c2e             lea      ecx, [rsi + r13]
0000000142ccfd8e  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfd93  f30f10cb             movss    xmm1, xmm3
0000000142ccfd97  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfd9b  f30f10cd             movss    xmm1, xmm5
0000000142ccfd9f  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfda3  f30f10cf             movss    xmm1, xmm7
0000000142ccfda7  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfdab  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142ccfdaf  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccfdb2  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfdb7  ffc0                 inc      eax
0000000142ccfdb9  f30f104c2424         movss    xmm1, dword ptr [rsp + 0x24]
0000000142ccfdbf  03c8                 add      ecx, eax
0000000142ccfdc1  894b60               mov      dword ptr [rbx + 0x60], ecx
0000000142ccfdc4  8b8c2430010000       mov      ecx, dword ptr [rsp + 0x130]
0000000142ccfdcb  ffc1                 inc      ecx
0000000142ccfdcd  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfdd5  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccfdd8  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfddd  f30f10c3             movss    xmm0, xmm3
0000000142ccfde1  894b64               mov      dword ptr [rbx + 0x64], ecx
0000000142ccfde4  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccfde7  438d0c28             lea      ecx, [r8 + r13]
0000000142ccfdeb  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfdef  ffc0                 inc      eax
0000000142ccfdf1  f3410f10c2           movss    xmm0, xmm10
0000000142ccfdf6  03c8                 add      ecx, eax
0000000142ccfdf8  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfdfc  f30f10c1             movss    xmm0, xmm1
0000000142ccfe00  894b68               mov      dword ptr [rbx + 0x68], ecx
0000000142ccfe03  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfe07  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfe0c  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142ccfe10  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfe18  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfe1d  f30f10cc             movss    xmm1, xmm4
0000000142ccfe21  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfe25  f30f10cd             movss    xmm1, xmm5
0000000142ccfe29  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfe2d  f3410f10c9           movss    xmm1, xmm9
0000000142ccfe32  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfe36  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfe3b  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
0000000142ccfe3f  f30f104c2428         movss    xmm1, dword ptr [rsp + 0x28]
0000000142ccfe45  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfe4d  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfe52  f3410f10c3           movss    xmm0, xmm11
0000000142ccfe57  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfe5b  f30f10c2             movss    xmm0, xmm2
0000000142ccfe5f  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfe63  f30f10c1             movss    xmm0, xmm1
0000000142ccfe67  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfe6b  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142ccfe6f  440faf7704           imul     r14d, dword ptr [rdi + 4]
0000000142ccfe74  4403f6               add      r14d, esi
0000000142ccfe77  4489736c             mov      dword ptr [rbx + 0x6c], r14d
0000000142ccfe7b  448bf5               mov      r14d, ebp
0000000142ccfe7e  440faf7f04           imul     r15d, dword ptr [rdi + 4]
0000000142ccfe83  418d4701             lea      eax, [r15 + 1]
0000000142ccfe87  4103c0               add      eax, r8d
0000000142ccfe8a  e959010000           jmp      0x142ccffe8
0000000142ccfe8f  8b8c2430010000       mov      ecx, dword ptr [rsp + 0x130]
0000000142ccfe96  f30f10cc             movss    xmm1, xmm4
0000000142ccfe9a  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfe9e  ffc1                 inc      ecx
0000000142ccfea0  f30f10ca             movss    xmm1, xmm2
0000000142ccfea4  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccfea8  f3410f10c8           movss    xmm1, xmm8
0000000142ccfead  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccfeb1  0f110b               movups   xmmword ptr [rbx], xmm1
0000000142ccfeb4  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccfeb9  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfec1  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccfec6  f30f10c4             movss    xmm0, xmm4
0000000142ccfeca  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccfece  f30f10c5             movss    xmm0, xmm5
0000000142ccfed2  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccfed6  f3410f10c1           movss    xmm0, xmm9
0000000142ccfedb  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccfedf  0f114310             movups   xmmword ptr [rbx + 0x10], xmm0
0000000142ccfee3  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccfee8  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccfef0  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccfef5  f30f10cb             movss    xmm1, xmm3
0000000142ccfef9  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccfefd  f30f10cd             movss    xmm1, xmm5
0000000142ccff01  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccff05  f30f10cf             movss    xmm1, xmm7
0000000142ccff09  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccff0d  0f114b20             movups   xmmword ptr [rbx + 0x20], xmm1
0000000142ccff11  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccff14  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccff19  f30f104c242c         movss    xmm1, dword ptr [rsp + 0x2c]
0000000142ccff1f  894b60               mov      dword ptr [rbx + 0x60], ecx
0000000142ccff22  8b8c2440010000       mov      ecx, dword ptr [rsp + 0x140]
0000000142ccff29  ffc1                 inc      ecx
0000000142ccff2b  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccff33  034f04               add      ecx, dword ptr [rdi + 4]
0000000142ccff36  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccff3b  f3410f10c4           movss    xmm0, xmm12
0000000142ccff40  894b64               mov      dword ptr [rbx + 0x64], ecx
0000000142ccff43  8b4704               mov      eax, dword ptr [rdi + 4]
0000000142ccff46  438d0c28             lea      ecx, [r8 + r13]
0000000142ccff4a  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccff4e  ffc0                 inc      eax
0000000142ccff50  f30f10c5             movss    xmm0, xmm5
0000000142ccff54  03c8                 add      ecx, eax
0000000142ccff56  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccff5a  418d4701             lea      eax, [r15 + 1]
0000000142ccff5e  f30f10c1             movss    xmm0, xmm1
0000000142ccff62  894b68               mov      dword ptr [rbx + 0x68], ecx
0000000142ccff65  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccff69  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142ccff6e  0f114330             movups   xmmword ptr [rbx + 0x30], xmm0
0000000142ccff72  f30f10442430         movss    xmm0, dword ptr [rsp + 0x30]
0000000142ccff78  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccff80  0f284c2440           movaps   xmm1, xmmword ptr [rsp + 0x40]
0000000142ccff85  f30f10cc             movss    xmm1, xmm4
0000000142ccff89  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142ccff8d  f3410f10cd           movss    xmm1, xmm13
0000000142ccff92  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142ccff96  f30f10c8             movss    xmm1, xmm0
0000000142ccff9a  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142ccff9e  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142ccffa3  0f114b40             movups   xmmword ptr [rbx + 0x40], xmm1
0000000142ccffa7  c744244c00000000     mov      dword ptr [rsp + 0x4c], 0
0000000142ccffaf  0f28442440           movaps   xmm0, xmmword ptr [rsp + 0x40]
0000000142ccffb4  f30f10c3             movss    xmm0, xmm3
0000000142ccffb8  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142ccffbc  f30f10c2             movss    xmm0, xmm2
0000000142ccffc0  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142ccffc4  f30f10c6             movss    xmm0, xmm6
0000000142ccffc8  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142ccffcc  0f114350             movups   xmmword ptr [rbx + 0x50], xmm0
0000000142ccffd0  0faf4704             imul     eax, dword ptr [rdi + 4]
0000000142ccffd4  ffc0                 inc      eax
0000000142ccffd6  4103c0               add      eax, r8d
0000000142ccffd9  89436c               mov      dword ptr [rbx + 0x6c], eax
0000000142ccffdc  418d4002             lea      eax, [r8 + 2]
0000000142ccffe0  440faf7f04           imul     r15d, dword ptr [rdi + 4]
0000000142ccffe5  4103c7               add      eax, r15d
0000000142ccffe8  894370               mov      dword ptr [rbx + 0x70], eax
0000000142ccffeb  440faf7704           imul     r14d, dword ptr [rdi + 4]
0000000142ccfff0  4403f6               add      r14d, esi
0000000142ccfff3  418d4601             lea      eax, [r14 + 1]
0000000142ccfff7  894374               mov      dword ptr [rbx + 0x74], eax
0000000142ccfffa  8bc5                 mov      eax, ebp
0000000142ccfffc  440f287c2450         movaps   xmm15, xmmword ptr [rsp + 0x50]
0000000142cd0002  440f28742460         movaps   xmm14, xmmword ptr [rsp + 0x60]
0000000142cd0008  440f286c2470         movaps   xmm13, xmmword ptr [rsp + 0x70]
0000000142cd000e  440f28a42480000000   movaps   xmm12, xmmword ptr [rsp + 0x80]
0000000142cd0017  440f289c2490000000   movaps   xmm11, xmmword ptr [rsp + 0x90]
0000000142cd0020  440f289424a0000000   movaps   xmm10, xmmword ptr [rsp + 0xa0]
0000000142cd0029  440f288c24b0000000   movaps   xmm9, xmmword ptr [rsp + 0xb0]
0000000142cd0032  440f288424c0000000   movaps   xmm8, xmmword ptr [rsp + 0xc0]
0000000142cd003b  0f28bc24d0000000     movaps   xmm7, xmmword ptr [rsp + 0xd0]
0000000142cd0043  0f28b424e0000000     movaps   xmm6, xmmword ptr [rsp + 0xe0]
0000000142cd004b  4c8bbc2438010000     mov      r15, qword ptr [rsp + 0x138]
0000000142cd0053  66c743780101         mov      word ptr [rbx + 0x78], 0x101
0000000142cd0059  c6437a01             mov      byte ptr [rbx + 0x7a], 1
0000000142cd005d  4489637c             mov      dword ptr [rbx + 0x7c], r12d
0000000142cd0061  0faf4704             imul     eax, dword ptr [rdi + 4]
0000000142cd0065  03c6                 add      eax, esi
0000000142cd0067  4863c8               movsxd   rcx, eax
0000000142cd006a  488b4738             mov      rax, qword ptr [rdi + 0x38]
0000000142cd006e  0fb74cc804           movzx    ecx, word ptr [rax + rcx*8 + 4]
0000000142cd0073  66898b80000000       mov      word ptr [rbx + 0x80], cx
0000000142cd007a  4c8b4f40             mov      r9, qword ptr [rdi + 0x40]
0000000142cd007e  4d85c9               test     r9, r9
0000000142cd0081  741e                 je       0x142cd00a1
0000000142cd0083  0faf6f04             imul     ebp, dword ptr [rdi + 4]
0000000142cd0087  418bd4               mov      edx, r12d
0000000142cd008a  4c8b4738             mov      r8, qword ptr [rdi + 0x38]
0000000142cd008e  488bcf               mov      rcx, rdi
0000000142cd0091  8d042e               lea      eax, [rsi + rbp]
0000000142cd0094  4898                 cdqe     
0000000142cd0096  450fb644c006         movzx    r8d, byte ptr [r8 + rax*8 + 6]
0000000142cd009c  41ffd1               call     r9
0000000142cd009f  eb04                 jmp      0x142cd00a5
0000000142cd00a1  0fb74730             movzx    eax, word ptr [rdi + 0x30]
0000000142cd00a5  66898382000000       mov      word ptr [rbx + 0x82], ax
0000000142cd00ac  4881c4f0000000       add      rsp, 0xf0
0000000142cd00b3  415e                 pop      r14
0000000142cd00b5  415d                 pop      r13
0000000142cd00b7  415c                 pop      r12
0000000142cd00b9  5f                   pop      rdi
0000000142cd00ba  5e                   pop      rsi
0000000142cd00bb  5d                   pop      rbp
0000000142cd00bc  5b                   pop      rbx
0000000142cd00bd  c3                   ret      
