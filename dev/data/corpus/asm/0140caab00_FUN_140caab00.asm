; 0x140caab00..0x140caac18 linear .pdata disassembly
0000000140caab00  48895c2418           mov      qword ptr [rsp + 0x18], rbx
0000000140caab05  57                   push     rdi
0000000140caab06  4883ec40             sub      rsp, 0x40
0000000140caab0a  488b052fb4e102       mov      rax, qword ptr [rip + 0x2e1b42f]
0000000140caab11  4833c4               xor      rax, rsp
0000000140caab14  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140caab19  33db                 xor      ebx, ebx
0000000140caab1b  488bf9               mov      rdi, rcx
0000000140caab1e  4885c9               test     rcx, rcx
0000000140caab21  0f84d6000000         je       0x140caabfd
0000000140caab27  e884d1f000           call     0x141bb7cb0
0000000140caab2c  83f808               cmp      eax, 8
0000000140caab2f  760d                 jbe      0x140caab3e
0000000140caab31  488bcf               mov      rcx, rdi
0000000140caab34  e817cef000           call     0x141bb7950
0000000140caab39  e9c2000000           jmp      0x140caac00
0000000140caab3e  803f30               cmp      byte ptr [rdi], 0x30
0000000140caab41  4889742458           mov      qword ptr [rsp + 0x58], rsi
0000000140caab46  be0b000000           mov      esi, 0xb
0000000140caab4b  885c2420             mov      byte ptr [rsp + 0x20], bl
0000000140caab4f  750e                 jne      0x140caab5f
0000000140caab51  0fbe4f01             movsx    ecx, byte ptr [rdi + 1]
0000000140caab55  e86663a301           call     0x1426e0ec0
0000000140caab5a  83f878               cmp      eax, 0x78
0000000140caab5d  746d                 je       0x140caabcc
0000000140caab5f  381d9e7fbc02         cmp      byte ptr [rip + 0x2bc7f9e], bl
0000000140caab65  7441                 je       0x140caaba8
0000000140caab67  f7058f7fbc02ffffff00 test     dword ptr [rip + 0x2bc7f8f], 0xffffff
0000000140caab71  762e                 jbe      0x140caaba1
0000000140caab73  488d157e7fbc02       lea      rdx, [rip + 0x2bc7f7e]
0000000140caab7a  660f1f440000         nop      word ptr [rax + rax]
0000000140caab80  8bc3                 mov      eax, ebx
0000000140caab82  ffc3                 inc      ebx
0000000140caab84  488d0c10             lea      rcx, [rax + rdx]
0000000140caab88  83e007               and      eax, 7
0000000140caab8b  0fb60410             movzx    eax, byte ptr [rax + rdx]
0000000140caab8f  30410c               xor      byte ptr [rcx + 0xc], al
0000000140caab92  8b05687fbc02         mov      eax, dword ptr [rip + 0x2bc7f68]
0000000140caab98  25ffffff00           and      eax, 0xffffff
0000000140caab9d  3bd8                 cmp      ebx, eax
0000000140caab9f  72df                 jb       0x140caab80
0000000140caaba1  c6055b7fbc0200       mov      byte ptr [rip + 0x2bc7f5b], 0
0000000140caaba8  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caabad  e8fed0f000           call     0x141bb7cb0
0000000140caabb2  8bd6                 mov      edx, esi
0000000140caabb4  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caabb9  2bd0                 sub      edx, eax
0000000140caabbb  4c8d05427fbc02       lea      r8, [rip + 0x2bc7f42]
0000000140caabc2  8bc0                 mov      eax, eax
0000000140caabc4  4803c8               add      rcx, rax
0000000140caabc7  e824d0f000           call     0x141bb7bf0
0000000140caabcc  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caabd1  e8dad0f000           call     0x141bb7cb0
0000000140caabd6  2bf0                 sub      esi, eax
0000000140caabd8  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caabdd  8bc0                 mov      eax, eax
0000000140caabdf  4c8bc7               mov      r8, rdi
0000000140caabe2  4803c8               add      rcx, rax
0000000140caabe5  8bd6                 mov      edx, esi
0000000140caabe7  e804d0f000           call     0x141bb7bf0
0000000140caabec  488d4c2420           lea      rcx, [rsp + 0x20]
0000000140caabf1  e85acdf000           call     0x141bb7950
0000000140caabf6  488b742458           mov      rsi, qword ptr [rsp + 0x58]
0000000140caabfb  eb03                 jmp      0x140caac00
0000000140caabfd  488bc3               mov      rax, rbx
0000000140caac00  488b4c2430           mov      rcx, qword ptr [rsp + 0x30]
0000000140caac05  4833cc               xor      rcx, rsp
0000000140caac08  e83391a101           call     0x1426c3d40
0000000140caac0d  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000140caac12  4883c440             add      rsp, 0x40
0000000140caac16  5f                   pop      rdi
0000000140caac17  c3                   ret      
