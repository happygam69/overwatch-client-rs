; 0x142521ec0..0x142522050 linear .pdata disassembly
0000000142521ec0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142521ec5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142521eca  56                   push     rsi
0000000142521ecb  57                   push     rdi
0000000142521ecc  4154                 push     r12
0000000142521ece  4156                 push     r14
0000000142521ed0  4157                 push     r15
0000000142521ed2  4881ec50020000       sub      rsp, 0x250
0000000142521ed9  488b0560405a01       mov      rax, qword ptr [rip + 0x15a4060]
0000000142521ee0  4833c4               xor      rax, rsp
0000000142521ee3  4889842440020000     mov      qword ptr [rsp + 0x240], rax
0000000142521eeb  4c8bf9               mov      r15, rcx
0000000142521eee  488d0dbb36f500       lea      rcx, [rip + 0xf536bb]
0000000142521ef5  e8268501fe           call     0x14053a420
0000000142521efa  4533e4               xor      r12d, r12d
0000000142521efd  0f1f00               nop      dword ptr [rax]
0000000142521f00  498b4f10             mov      rcx, qword ptr [r15 + 0x10]
0000000142521f04  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000142521f09  4489642428           mov      dword ptr [rsp + 0x28], r12d
0000000142521f0e  488d542440           lea      rdx, [rsp + 0x40]
0000000142521f13  41b810000000         mov      r8d, 0x10
0000000142521f19  c7442420ffffffff     mov      dword ptr [rsp + 0x20], 0xffffffff
0000000142521f21  4489642430           mov      dword ptr [rsp + 0x30], r12d
0000000142521f26  ff15acb6a000         call     qword ptr [rip + 0xa0b6ac]
0000000142521f2c  85c0                 test     eax, eax
0000000142521f2e  7512                 jne      0x142521f42
0000000142521f30  ff150ab7a000         call     qword ptr [rip + 0xa0b70a]
0000000142521f36  3d02010000           cmp      eax, 0x102
0000000142521f3b  75c3                 jne      0x142521f00
0000000142521f3d  e9d3000000           jmp      0x142522015
0000000142521f42  418bfc               mov      edi, r12d
0000000142521f45  4439642430           cmp      dword ptr [rsp + 0x30], r12d
0000000142521f4a  0f86c5000000         jbe      0x142522015
0000000142521f50  8bcf                 mov      ecx, edi
0000000142521f52  48c1e105             shl      rcx, 5
0000000142521f56  488b440c40           mov      rax, qword ptr [rsp + rcx + 0x40]
0000000142521f5b  4883e801             sub      rax, 1
0000000142521f5f  745f                 je       0x142521fc0
0000000142521f61  4883f801             cmp      rax, 1
0000000142521f65  0f859e000000         jne      0x142522009
0000000142521f6b  488b4c0c48           mov      rcx, qword ptr [rsp + rcx + 0x48]
0000000142521f70  0fb66932             movzx    ebp, byte ptr [rcx + 0x32]
0000000142521f74  488b7120             mov      rsi, qword ptr [rcx + 0x20]
0000000142521f78  4c8b7128             mov      r14, qword ptr [rcx + 0x28]
0000000142521f7c  488b5938             mov      rbx, qword ptr [rcx + 0x38]
0000000142521f80  403ae8               cmp      bpl, al
0000000142521f83  750d                 jne      0x142521f92
0000000142521f85  4c8bc3               mov      r8, rbx
0000000142521f88  498bd7               mov      rdx, r15
0000000142521f8b  498bce               mov      rcx, r14
0000000142521f8e  ffd6                 call     rsi
0000000142521f90  eb77                 jmp      0x142522009
0000000142521f92  4084ed               test     bpl, bpl
0000000142521f95  7507                 jne      0x142521f9e
0000000142521f97  90                   nop      
0000000142521f98  c6413301             mov      byte ptr [rcx + 0x33], 1
0000000142521f9c  eb6b                 jmp      0x142522009
0000000142521f9e  488b4948             mov      rcx, qword ptr [rcx + 0x48]
0000000142521fa2  ff1550b6a000         call     qword ptr [rip + 0xa0b650]
0000000142521fa8  4080fd03             cmp      bpl, 3
0000000142521fac  755b                 jne      0x142522009
0000000142521fae  4885f6               test     rsi, rsi
0000000142521fb1  7456                 je       0x142522009
0000000142521fb3  4c8bc3               mov      r8, rbx
0000000142521fb6  498bd7               mov      rdx, r15
0000000142521fb9  498bce               mov      rcx, r14
0000000142521fbc  ffd6                 call     rsi
0000000142521fbe  eb49                 jmp      0x142522009
0000000142521fc0  488b5c0c48           mov      rbx, qword ptr [rsp + rcx + 0x48]
0000000142521fc5  4c8d442434           lea      r8, [rsp + 0x34]
0000000142521fca  488bd3               mov      rdx, rbx
0000000142521fcd  4489642434           mov      dword ptr [rsp + 0x34], r12d
0000000142521fd2  4533c9               xor      r9d, r9d
0000000142521fd5  33c9                 xor      ecx, ecx
0000000142521fd7  ff1513baa000         call     qword ptr [rip + 0xa0ba13]
0000000142521fdd  85c0                 test     eax, eax
0000000142521fdf  750f                 jne      0x142521ff0
0000000142521fe1  ff1559b6a000         call     qword ptr [rip + 0xa0b659]
0000000142521fe7  8bc8                 mov      ecx, eax
0000000142521fe9  e832120000           call     0x142523220
0000000142521fee  eb02                 jmp      0x142521ff2
0000000142521ff0  33c0                 xor      eax, eax
0000000142521ff2  448b442434           mov      r8d, dword ptr [rsp + 0x34]
0000000142521ff7  488bd3               mov      rdx, rbx
0000000142521ffa  498bcf               mov      rcx, r15
0000000142521ffd  4c894308             mov      qword ptr [rbx + 8], r8
0000000142522001  884330               mov      byte ptr [rbx + 0x30], al
0000000142522004  e8e7fcffff           call     0x142521cf0
0000000142522009  ffc7                 inc      edi
000000014252200b  3b7c2430             cmp      edi, dword ptr [rsp + 0x30]
000000014252200f  0f823bffffff         jb       0x142521f50
0000000142522015  410fb64730           movzx    eax, byte ptr [r15 + 0x30]
000000014252201a  84c0                 test     al, al
000000014252201c  0f84defeffff         je       0x142521f00
0000000142522022  33c0                 xor      eax, eax
0000000142522024  488b8c2440020000     mov      rcx, qword ptr [rsp + 0x240]
000000014252202c  4833cc               xor      rcx, rsp
000000014252202f  e80c1d1a00           call     0x1426c3d40
0000000142522034  4c8d9c2450020000     lea      r11, [rsp + 0x250]
000000014252203c  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000142522040  498b6b40             mov      rbp, qword ptr [r11 + 0x40]
0000000142522044  498be3               mov      rsp, r11
0000000142522047  415f                 pop      r15
0000000142522049  415e                 pop      r14
000000014252204b  415c                 pop      r12
000000014252204d  5f                   pop      rdi
000000014252204e  5e                   pop      rsi
000000014252204f  c3                   ret      
