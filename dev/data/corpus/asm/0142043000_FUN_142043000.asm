; 0x142043000..0x142043143 linear .pdata disassembly
0000000142043000  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142043005  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014204300a  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014204300f  57                   push     rdi
0000000142043010  4883ec20             sub      rsp, 0x20
0000000142043014  488bf9               mov      rdi, rcx
0000000142043017  bb01000000           mov      ebx, 1
000000014204301c  e80f5dadff           call     0x141b18d30
0000000142043021  8bf0                 mov      esi, eax
0000000142043023  8b5720               mov      edx, dword ptr [rdi + 0x20]
0000000142043026  90                   nop      
0000000142043027  8bc2                 mov      eax, edx
0000000142043029  f7c200f0ffff         test     edx, 0xfffff000
000000014204302f  0f85ab000000         jne      0x1420430e0
0000000142043035  8d8e00100000         lea      ecx, [rsi + 0x1000]
000000014204303b  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
0000000142043040  0f85c6000000         jne      0x14204310c
0000000142043046  48634730             movsxd   rax, dword ptr [rdi + 0x30]
000000014204304a  8d68ff               lea      ebp, [rax - 1]
000000014204304d  85c0                 test     eax, eax
000000014204304f  7468                 je       0x1420430b9
0000000142043051  488bf0               mov      rsi, rax
0000000142043054  488d5f38             lea      rbx, [rdi + 0x38]
0000000142043058  488b4728             mov      rax, qword ptr [rdi + 0x28]
000000014204305c  48395cf0f8           cmp      qword ptr [rax + rsi*8 - 8], rbx
0000000142043061  7556                 jne      0x1420430b9
0000000142043063  b8ffffffff           mov      eax, 0xffffffff
0000000142043068  f00fc1430c           lock xadd dword ptr [rbx + 0xc], eax
000000014204306d  83f801               cmp      eax, 1
0000000142043070  751a                 jne      0x14204308c
0000000142043072  488b03               mov      rax, qword ptr [rbx]
0000000142043075  488bcb               mov      rcx, rbx
0000000142043078  ff5030               call     qword ptr [rax + 0x30]
000000014204307b  84c0                 test     al, al
000000014204307d  750d                 jne      0x14204308c
000000014204307f  488b03               mov      rax, qword ptr [rbx]
0000000142043082  ba05000000           mov      edx, 5
0000000142043087  488bcb               mov      rcx, rbx
000000014204308a  ff10                 call     qword ptr [rax]
000000014204308c  488b4728             mov      rax, qword ptr [rdi + 0x28]
0000000142043090  488d14f0             lea      rdx, [rax + rsi*8]
0000000142043094  8b4730               mov      eax, dword ptr [rdi + 0x30]
0000000142043097  2bc5                 sub      eax, ebp
0000000142043099  488d4af8             lea      rcx, [rdx - 8]
000000014204309d  ffc8                 dec      eax
000000014204309f  4c63c0               movsxd   r8, eax
00000001420430a2  49c1e003             shl      r8, 3
00000001420430a6  e805b2eb00           call     0x142efe2b0
00000001420430ab  ff4f30               dec      dword ptr [rdi + 0x30]
00000001420430ae  488bd3               mov      rdx, rbx
00000001420430b1  488bcf               mov      rcx, rdi
00000001420430b4  e837260000           call     0x1420456f0
00000001420430b9  8b4720               mov      eax, dword ptr [rdi + 0x20]
00000001420430bc  90                   nop      
00000001420430bd  0500f0ffff           add      eax, 0xfffff000
00000001420430c2  a900f03f00           test     eax, 0x3ff000
00000001420430c7  7562                 jne      0x14204312b
00000001420430c9  a90000c0ff           test     eax, 0xffc00000
00000001420430ce  7459                 je       0x142043129
00000001420430d0  8b4720               mov      eax, dword ptr [rdi + 0x20]
00000001420430d3  90                   nop      
00000001420430d4  0500004000           add      eax, 0x400000
00000001420430d9  25000cc0ff           and      eax, 0xffc00c00
00000001420430de  eb4b                 jmp      0x14204312b
00000001420430e0  25ff030000           and      eax, 0x3ff
00000001420430e5  3bf0                 cmp      esi, eax
00000001420430e7  7515                 jne      0x1420430fe
00000001420430e9  8d8a00100000         lea      ecx, [rdx + 0x1000]
00000001420430ef  8bc2                 mov      eax, edx
00000001420430f1  f00fb14f20           lock cmpxchg dword ptr [rdi + 0x20], ecx
00000001420430f6  0f844affffff         je       0x142043046
00000001420430fc  eb0e                 jmp      0x14204310c
00000001420430fe  0fbae20a             bt       edx, 0xa
0000000142043102  7208                 jb       0x14204310c
0000000142043104  f0814f2000040000     lock or  dword ptr [rdi + 0x20], 0x400
000000014204310c  83fb10               cmp      ebx, 0x10
000000014204310f  7707                 ja       0x142043118
0000000142043111  03db                 add      ebx, ebx
0000000142043113  e90bffffff           jmp      0x142043023
0000000142043118  33c9                 xor      ecx, ecx
000000014204311a  bb01000000           mov      ebx, 1
000000014204311f  e81c58c0ff           call     0x141c48940
0000000142043124  e9fafeffff           jmp      0x142043023
0000000142043129  33c0                 xor      eax, eax
000000014204312b  874720               xchg     dword ptr [rdi + 0x20], eax
000000014204312e  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000142043133  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
0000000142043138  488b742448           mov      rsi, qword ptr [rsp + 0x48]
000000014204313d  4883c420             add      rsp, 0x20
0000000142043141  5f                   pop      rdi
0000000142043142  c3                   ret      
