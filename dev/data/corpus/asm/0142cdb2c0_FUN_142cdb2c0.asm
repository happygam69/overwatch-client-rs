; 0x142cdb2c0..0x142cdb463 linear .pdata disassembly
0000000142cdb2c0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cdb2c5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cdb2ca  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cdb2cf  57                   push     rdi
0000000142cdb2d0  4156                 push     r14
0000000142cdb2d2  4157                 push     r15
0000000142cdb2d4  4883ec30             sub      rsp, 0x30
0000000142cdb2d8  4963f0               movsxd   rsi, r8d
0000000142cdb2db  488d2d1ef72900       lea      rbp, [rip + 0x29f71e]
0000000142cdb2e2  4c8bfa               mov      r15, rdx
0000000142cdb2e5  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cdb2ea  488bf9               mov      rdi, rcx
0000000142cdb2ed  4533c9               xor      r9d, r9d
0000000142cdb2f0  4c8bc5               mov      r8, rbp
0000000142cdb2f3  ba10000000           mov      edx, 0x10
0000000142cdb2f8  8d0cf500000000       lea      ecx, [rsi*8]
0000000142cdb2ff  e8dc2bfdff           call     0x142cadee0
0000000142cdb304  488d1c36             lea      rbx, [rsi + rsi]
0000000142cdb308  488907               mov      qword ptr [rdi], rax
0000000142cdb30b  4c8bc8               mov      r9, rax
0000000142cdb30e  897720               mov      dword ptr [rdi + 0x20], esi
0000000142cdb311  4c8bc3               mov      r8, rbx
0000000142cdb314  498bd7               mov      rdx, r15
0000000142cdb317  488d0c03             lea      rcx, [rbx + rax]
0000000142cdb31b  48894f08             mov      qword ptr [rdi + 8], rcx
0000000142cdb31f  488d0c58             lea      rcx, [rax + rbx*2]
0000000142cdb323  488d0458             lea      rax, [rax + rbx*2]
0000000142cdb327  48894f10             mov      qword ptr [rdi + 0x10], rcx
0000000142cdb32b  4803c3               add      rax, rbx
0000000142cdb32e  498bc9               mov      rcx, r9
0000000142cdb331  48894718             mov      qword ptr [rdi + 0x18], rax
0000000142cdb335  e8762f2200           call     0x142efe2b0
0000000142cdb33a  8d0cb500000000       lea      ecx, [rsi*4]
0000000142cdb341  48896c2420           mov      qword ptr [rsp + 0x20], rbp
0000000142cdb346  4533c9               xor      r9d, r9d
0000000142cdb349  4c8bc5               mov      r8, rbp
0000000142cdb34c  ba10000000           mov      edx, 0x10
0000000142cdb351  e88a2bfdff           call     0x142cadee0
0000000142cdb356  4c8bf0               mov      r14, rax
0000000142cdb359  4c8d1c03             lea      r11, [rbx + rax]
0000000142cdb35d  33db                 xor      ebx, ebx
0000000142cdb35f  0fb7d3               movzx    edx, bx
0000000142cdb362  85f6                 test     esi, esi
0000000142cdb364  0f8ed9000000         jle      0x142cdb443
0000000142cdb36a  41b9ffffffff         mov      r9d, 0xffffffff
0000000142cdb370  480fbfca             movsx    rcx, dx
0000000142cdb374  4d8d044b             lea      r8, [r11 + rcx*2]
0000000142cdb378  6645890c4e           mov      word ptr [r14 + rcx*2], r9w
0000000142cdb37d  66458908             mov      word ptr [r8], r9w
0000000142cdb381  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cdb385  66891c48             mov      word ptr [rax + rcx*2], bx
0000000142cdb389  490fbf044f           movsx    rax, word ptr [r15 + rcx*2]
0000000142cdb38e  66413bc1             cmp      ax, r9w
0000000142cdb392  741a                 je       0x142cdb3ae
0000000142cdb394  488d0c00             lea      rcx, [rax + rax]
0000000142cdb398  420fb70431           movzx    eax, word ptr [rcx + r14]
0000000142cdb39d  66418900             mov      word ptr [r8], ax
0000000142cdb3a1  6642891431           mov      word ptr [rcx + r14], dx
0000000142cdb3a6  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cdb3aa  66ff0401             inc      word ptr [rcx + rax]
0000000142cdb3ae  66ffc2               inc      dx
0000000142cdb3b1  0fbfc2               movsx    eax, dx
0000000142cdb3b4  3bc6                 cmp      eax, esi
0000000142cdb3b6  7cb8                 jl       0x142cdb370
0000000142cdb3b8  440fb7c3             movzx    r8d, bx
0000000142cdb3bc  0fb7d3               movzx    edx, bx
0000000142cdb3bf  90                   nop      
0000000142cdb3c0  480fbfc2             movsx    rax, dx
0000000142cdb3c4  66ffc2               inc      dx
0000000142cdb3c7  488d0c00             lea      rcx, [rax + rax]
0000000142cdb3cb  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142cdb3cf  6644890401           mov      word ptr [rcx + rax], r8w
0000000142cdb3d4  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000142cdb3d8  6644030401           add      r8w, word ptr [rcx + rax]
0000000142cdb3dd  0fbfc2               movsx    eax, dx
0000000142cdb3e0  3bc6                 cmp      eax, esi
0000000142cdb3e2  7cdc                 jl       0x142cdb3c0
0000000142cdb3e4  440fb7d3             movzx    r10d, bx
0000000142cdb3e8  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cdb3f0  490fbfc2             movsx    rax, r10w
0000000142cdb3f4  440fb7c3             movzx    r8d, bx
0000000142cdb3f8  488d0c00             lea      rcx, [rax + rax]
0000000142cdb3fc  488b4710             mov      rax, qword ptr [rdi + 0x10]
0000000142cdb400  0fbf1401             movsx    edx, word ptr [rcx + rax]
0000000142cdb404  420fb70431           movzx    eax, word ptr [rcx + r14]
0000000142cdb409  6683f8ff             cmp      ax, -1
0000000142cdb40d  7428                 je       0x142cdb437
0000000142cdb40f  448bca               mov      r9d, edx
0000000142cdb412  410fbfc8             movsx    ecx, r8w
0000000142cdb416  6641ffc0             inc      r8w
0000000142cdb41a  4103c9               add      ecx, r9d
0000000142cdb41d  4863d1               movsxd   rdx, ecx
0000000142cdb420  488b4f08             mov      rcx, qword ptr [rdi + 8]
0000000142cdb424  66890451             mov      word ptr [rcx + rdx*2], ax
0000000142cdb428  480fbfc0             movsx    rax, ax
0000000142cdb42c  410fb70443           movzx    eax, word ptr [r11 + rax*2]
0000000142cdb431  6683f8ff             cmp      ax, -1
0000000142cdb435  75db                 jne      0x142cdb412
0000000142cdb437  6641ffc2             inc      r10w
0000000142cdb43b  410fbfc2             movsx    eax, r10w
0000000142cdb43f  3bc6                 cmp      eax, esi
0000000142cdb441  7cad                 jl       0x142cdb3f0
0000000142cdb443  498bce               mov      rcx, r14
0000000142cdb446  488b5c2450           mov      rbx, qword ptr [rsp + 0x50]
0000000142cdb44b  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000142cdb450  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000142cdb455  4883c430             add      rsp, 0x30
0000000142cdb459  415f                 pop      r15
0000000142cdb45b  415e                 pop      r14
0000000142cdb45d  5f                   pop      rdi
0000000142cdb45e  e99d2afdff           jmp      0x142cadf00
