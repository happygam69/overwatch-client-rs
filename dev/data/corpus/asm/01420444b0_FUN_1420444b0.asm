; 0x1420444b0..0x1420445ed linear .pdata disassembly
00000001420444b0  4c894c2420           mov      qword ptr [rsp + 0x20], r9
00000001420444b5  4c89442418           mov      qword ptr [rsp + 0x18], r8
00000001420444ba  89542410             mov      dword ptr [rsp + 0x10], edx
00000001420444be  55                   push     rbp
00000001420444bf  57                   push     rdi
00000001420444c0  4155                 push     r13
00000001420444c2  4156                 push     r14
00000001420444c4  4157                 push     r15
00000001420444c6  4883ec40             sub      rsp, 0x40
00000001420444ca  448b1557501e02       mov      r10d, dword ptr [rip + 0x21e5057]
00000001420444d1  4c8be9               mov      r13, rcx
00000001420444d4  65488b042558000000   mov      rax, qword ptr gs:[0x58]
00000001420444dd  4032ed               xor      bpl, bpl
00000001420444e0  b918000000           mov      ecx, 0x18
00000001420444e5  bf07000000           mov      edi, 7
00000001420444ea  41beffffffff         mov      r14d, 0xffffffff
00000001420444f0  4e8b3cd0             mov      r15, qword ptr [rax + r10*8]
00000001420444f4  4c03f9               add      r15, rcx
00000001420444f7  4c897c2420           mov      qword ptr [rsp + 0x20], r15
00000001420444fc  41ff07               inc      dword ptr [r15]
00000001420444ff  41833f10             cmp      dword ptr [r15], 0x10
0000000142044503  0f8fd2000000         jg       0x1420445db
0000000142044509  48895c2470           mov      qword ptr [rsp + 0x70], rbx
000000014204450e  498d5520             lea      rdx, [r13 + 0x20]
0000000142044512  488d4c2428           lea      rcx, [rsp + 0x28]
0000000142044517  4c89642430           mov      qword ptr [rsp + 0x30], r12
000000014204451c  e80fe6e7ff           call     0x141ec2b30
0000000142044521  4d636530             movsxd   r12, dword ptr [r13 + 0x30]
0000000142044525  33db                 xor      ebx, ebx
0000000142044527  4d85e4               test     r12, r12
000000014204452a  0f8e95000000         jle      0x1420445c5
0000000142044530  4d8b4528             mov      r8, qword ptr [r13 + 0x28]
0000000142044534  4c8bbc2480000000     mov      r15, qword ptr [rsp + 0x80]
000000014204453c  4889742438           mov      qword ptr [rsp + 0x38], rsi
0000000142044541  8bf3                 mov      esi, ebx
0000000142044543  498b0cf0             mov      rcx, qword ptr [r8 + rsi*8]
0000000142044547  4d8bcf               mov      r9, r15
000000014204454a  448b442478           mov      r8d, dword ptr [rsp + 0x78]
000000014204454f  488b942490000000     mov      rdx, qword ptr [rsp + 0x90]
0000000142044557  488b01               mov      rax, qword ptr [rcx]
000000014204455a  ff5008               call     qword ptr [rax + 8]
000000014204455d  4d8b4528             mov      r8, qword ptr [r13 + 0x28]
0000000142044561  498b0cf0             mov      rcx, qword ptr [r8 + rsi*8]
0000000142044565  0fb65108             movzx    edx, byte ptr [rcx + 8]
0000000142044569  80e201               and      dl, 1
000000014204456c  3bc7                 cmp      eax, edi
000000014204456e  7d13                 jge      0x142044583
0000000142044570  8bf8                 mov      edi, eax
0000000142044572  448bf3               mov      r14d, ebx
0000000142044575  0fb6ea               movzx    ebp, dl
0000000142044578  83f803               cmp      eax, 3
000000014204457b  7f1c                 jg       0x142044599
000000014204457d  84d2                 test     dl, dl
000000014204457f  7422                 je       0x1420445a3
0000000142044581  eb16                 jmp      0x142044599
0000000142044583  7514                 jne      0x142044599
0000000142044585  4084ed               test     bpl, bpl
0000000142044588  740f                 je       0x142044599
000000014204458a  84d2                 test     dl, dl
000000014204458c  750b                 jne      0x142044599
000000014204458e  4032ed               xor      bpl, bpl
0000000142044591  448bf3               mov      r14d, ebx
0000000142044594  83ff03               cmp      edi, 3
0000000142044597  7e0a                 jle      0x1420445a3
0000000142044599  ffc3                 inc      ebx
000000014204459b  48ffc6               inc      rsi
000000014204459e  493bf4               cmp      rsi, r12
00000001420445a1  7ca0                 jl       0x142044543
00000001420445a3  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001420445a8  4c8b7c2420           mov      r15, qword ptr [rsp + 0x20]
00000001420445ad  4183feff             cmp      r14d, -1
00000001420445b1  7412                 je       0x1420445c5
00000001420445b3  488b842488000000     mov      rax, qword ptr [rsp + 0x88]
00000001420445bb  4963ce               movsxd   rcx, r14d
00000001420445be  498b14c8             mov      rdx, qword ptr [r8 + rcx*8]
00000001420445c2  488910               mov      qword ptr [rax], rdx
00000001420445c5  488b4c2428           mov      rcx, qword ptr [rsp + 0x28]
00000001420445ca  f081010000c0ff       lock add dword ptr [rcx], 0xffc00000
00000001420445d1  4c8b642430           mov      r12, qword ptr [rsp + 0x30]
00000001420445d6  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
00000001420445db  41ff0f               dec      dword ptr [r15]
00000001420445de  8bc7                 mov      eax, edi
00000001420445e0  4883c440             add      rsp, 0x40
00000001420445e4  415f                 pop      r15
00000001420445e6  415e                 pop      r14
00000001420445e8  415d                 pop      r13
00000001420445ea  5f                   pop      rdi
00000001420445eb  5d                   pop      rbp
00000001420445ec  c3                   ret      
