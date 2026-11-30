; 0x1424faa20..0x1424fab45 linear .pdata disassembly
00000001424faa20  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001424faa25  48896c2410           mov      qword ptr [rsp + 0x10], rbp
00000001424faa2a  4889742418           mov      qword ptr [rsp + 0x18], rsi
00000001424faa2f  48897c2420           mov      qword ptr [rsp + 0x20], rdi
00000001424faa34  4155                 push     r13
00000001424faa36  4156                 push     r14
00000001424faa38  4157                 push     r15
00000001424faa3a  4883ec20             sub      rsp, 0x20
00000001424faa3e  8b710c               mov      esi, dword ptr [rcx + 0xc]
00000001424faa41  4c8be9               mov      r13, rcx
00000001424faa44  488b4a10             mov      rcx, qword ptr [rdx + 0x10]
00000001424faa48  48ffce               dec      rsi
00000001424faa4b  4c8b7c2460           mov      r15, qword ptr [rsp + 0x60]
00000001424faa50  48f7d6               not      rsi
00000001424faa53  8b7c2468             mov      edi, dword ptr [rsp + 0x68]
00000001424faa57  4923f7               and      rsi, r15
00000001424faa5a  488bda               mov      rbx, rdx
00000001424faa5d  498be9               mov      rbp, r9
00000001424faa60  498d550c             lea      rdx, [r13 + 0xc]
00000001424faa64  4c3bc1               cmp      r8, rcx
00000001424faa67  7435                 je       0x1424faa9e
00000001424faa69  4c894310             mov      qword ptr [rbx + 0x10], r8
00000001424faa6d  498d550c             lea      rdx, [r13 + 0xc]
00000001424faa71  4d85c0               test     r8, r8
00000001424faa74  7409                 je       0x1424faa7f
00000001424faa76  f041ff4008           lock inc dword ptr [r8 + 8]
00000001424faa7b  498d550c             lea      rdx, [r13 + 0xc]
00000001424faa7f  4885c9               test     rcx, rcx
00000001424faa82  741a                 je       0x1424faa9e
00000001424faa84  b8ffffffff           mov      eax, 0xffffffff
00000001424faa89  f00fc14108           lock xadd dword ptr [rcx + 8], eax
00000001424faa8e  83f801               cmp      eax, 1
00000001424faa91  750b                 jne      0x1424faa9e
00000001424faa93  90                   nop      
00000001424faa94  488b01               mov      rax, qword ptr [rcx]
00000001424faa97  ff5008               call     qword ptr [rax + 8]
00000001424faa9a  498d550c             lea      rdx, [r13 + 0xc]
00000001424faa9e  4c3bfe               cmp      r15, rsi
00000001424faaa1  762c                 jbe      0x1424faacf
00000001424faaa3  442bfe               sub      r15d, esi
00000001424faaa6  48897338             mov      qword ptr [rbx + 0x38], rsi
00000001424faaaa  418b450c             mov      eax, dword ptr [r13 + 0xc]
00000001424faaae  412bc7               sub      eax, r15d
00000001424faab1  48896b30             mov      qword ptr [rbx + 0x30], rbp
00000001424faab5  3bf8                 cmp      edi, eax
00000001424faab7  44897b50             mov      dword ptr [rbx + 0x50], r15d
00000001424faabb  0f42c7               cmovb    eax, edi
00000001424faabe  8bc8                 mov      ecx, eax
00000001424faac0  894b40               mov      dword ptr [rbx + 0x40], ecx
00000001424faac3  4803e9               add      rbp, rcx
00000001424faac6  418b450c             mov      eax, dword ptr [r13 + 0xc]
00000001424faaca  4803f0               add      rsi, rax
00000001424faacd  2bf9                 sub      edi, ecx
00000001424faacf  413b7d0c             cmp      edi, dword ptr [r13 + 0xc]
00000001424faad3  721f                 jb       0x1424faaf4
00000001424faad5  48897360             mov      qword ptr [rbx + 0x60], rsi
00000001424faad9  8b02                 mov      eax, dword ptr [rdx]
00000001424faadb  f7d8                 neg      eax
00000001424faadd  48896b68             mov      qword ptr [rbx + 0x68], rbp
00000001424faae1  23c7                 and      eax, edi
00000001424faae3  c6435800             mov      byte ptr [rbx + 0x58], 0
00000001424faae7  8bc8                 mov      ecx, eax
00000001424faae9  4803e9               add      rbp, rcx
00000001424faaec  894b70               mov      dword ptr [rbx + 0x70], ecx
00000001424faaef  4803f1               add      rsi, rcx
00000001424faaf2  2bf8                 sub      edi, eax
00000001424faaf4  33c0                 xor      eax, eax
00000001424faaf6  85ff                 test     edi, edi
00000001424faaf8  7417                 je       0x1424fab11
00000001424faafa  4889b380000000       mov      qword ptr [rbx + 0x80], rsi
00000001424fab01  89bb88000000         mov      dword ptr [rbx + 0x88], edi
00000001424fab07  48896b78             mov      qword ptr [rbx + 0x78], rbp
00000001424fab0b  898398000000         mov      dword ptr [rbx + 0x98], eax
00000001424fab11  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
00000001424fab16  488b742450           mov      rsi, qword ptr [rsp + 0x50]
00000001424fab1b  488b7c2458           mov      rdi, qword ptr [rsp + 0x58]
00000001424fab20  488903               mov      qword ptr [rbx], rax
00000001424fab23  488b442470           mov      rax, qword ptr [rsp + 0x70]
00000001424fab28  48894320             mov      qword ptr [rbx + 0x20], rax
00000001424fab2c  488b442478           mov      rax, qword ptr [rsp + 0x78]
00000001424fab31  48894328             mov      qword ptr [rbx + 0x28], rax
00000001424fab35  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
00000001424fab3a  4883c420             add      rsp, 0x20
00000001424fab3e  415f                 pop      r15
00000001424fab40  415e                 pop      r14
00000001424fab42  415d                 pop      r13
00000001424fab44  c3                   ret      
