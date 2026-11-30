; 0x142ced1a0..0x142ced359 linear .pdata disassembly
0000000142ced1a0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142ced1a5  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142ced1aa  4156                 push     r14
0000000142ced1ac  4883ec30             sub      rsp, 0x30
0000000142ced1b0  8b4214               mov      eax, dword ptr [rdx + 0x14]
0000000142ced1b3  488d3d46d82800       lea      rdi, [rip + 0x28d846]
0000000142ced1ba  488bd9               mov      rbx, rcx
0000000142ced1bd  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ced1c2  4c8bf2               mov      r14, rdx
0000000142ced1c5  4533c9               xor      r9d, r9d
0000000142ced1c8  4c8bc7               mov      r8, rdi
0000000142ced1cb  ba10000000           mov      edx, 0x10
0000000142ced1d0  8d0c40               lea      ecx, [rax + rax*2]
0000000142ced1d3  c1e105               shl      ecx, 5
0000000142ced1d6  e8050dfcff           call     0x142cadee0
0000000142ced1db  488903               mov      qword ptr [rbx], rax
0000000142ced1de  4533c9               xor      r9d, r9d
0000000142ced1e1  418b4e14             mov      ecx, dword ptr [r14 + 0x14]
0000000142ced1e5  4c8bc7               mov      r8, rdi
0000000142ced1e8  c1e105               shl      ecx, 5
0000000142ced1eb  ba10000000           mov      edx, 0x10
0000000142ced1f0  48897c2420           mov      qword ptr [rsp + 0x20], rdi
0000000142ced1f5  e8e60cfcff           call     0x142cadee0
0000000142ced1fa  4533db               xor      r11d, r11d
0000000142ced1fd  48894308             mov      qword ptr [rbx + 8], rax
0000000142ced201  4c895b10             mov      qword ptr [rbx + 0x10], r11
0000000142ced205  418bfb               mov      edi, r11d
0000000142ced208  44895b18             mov      dword ptr [rbx + 0x18], r11d
0000000142ced20c  45395e14             cmp      dword ptr [r14 + 0x14], r11d
0000000142ced210  0f8e16010000         jle      0x142ced32c
0000000142ced216  4889742440           mov      qword ptr [rsp + 0x40], rsi
0000000142ced21b  418bf3               mov      esi, r11d
0000000142ced21e  6690                 nop      
0000000142ced220  498b5608             mov      rdx, qword ptr [r14 + 8]
0000000142ced224  4863441604           movsxd   rax, dword ptr [rsi + rdx + 4]
0000000142ced229  4c8d0c16             lea      r9, [rsi + rdx]
0000000142ced22d  488d0c80             lea      rcx, [rax + rax*4]
0000000142ced231  4c8d04ca             lea      r8, [rdx + rcx*8]
0000000142ced235  48635310             movsxd   rdx, dword ptr [rbx + 0x10]
0000000142ced239  8d4201               lea      eax, [rdx + 1]
0000000142ced23c  894310               mov      dword ptr [rbx + 0x10], eax
0000000142ced23f  4c8d1452             lea      r10, [rdx + rdx*2]
0000000142ced243  498b4114             mov      rax, qword ptr [r9 + 0x14]
0000000142ced247  49c1e205             shl      r10, 5
0000000142ced24b  4c0313               add      r10, qword ptr [rbx]
0000000142ced24e  49894250             mov      qword ptr [r10 + 0x50], rax
0000000142ced252  498b411c             mov      rax, qword ptr [r9 + 0x1c]
0000000142ced256  49894258             mov      qword ptr [r10 + 0x58], rax
0000000142ced25a  498b06               mov      rax, qword ptr [r14]
0000000142ced25d  49634908             movsxd   rcx, dword ptr [r9 + 8]
0000000142ced261  48c1e105             shl      rcx, 5
0000000142ced265  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142ced269  410f114220           movups   xmmword ptr [r10 + 0x20], xmm0
0000000142ced26e  f20f104c0110         movsd    xmm1, qword ptr [rcx + rax + 0x10]
0000000142ced274  f2410f114a30         movsd    qword ptr [r10 + 0x30], xmm1
0000000142ced27a  498b06               mov      rax, qword ptr [r14]
0000000142ced27d  49634808             movsxd   rcx, dword ptr [r8 + 8]
0000000142ced281  48c1e105             shl      rcx, 5
0000000142ced285  0f100401             movups   xmm0, xmmword ptr [rcx + rax]
0000000142ced289  410f114238           movups   xmmword ptr [r10 + 0x38], xmm0
0000000142ced28e  f20f104c0110         movsd    xmm1, qword ptr [rcx + rax + 0x10]
0000000142ced294  f2410f114a48         movsd    qword ptr [r10 + 0x48], xmm1
0000000142ced29a  45385925             cmp      byte ptr [r9 + 0x25], r11b
0000000142ced29e  7521                 jne      0x142ced2c1
0000000142ced2a0  410f105a20           movups   xmm3, xmmword ptr [r10 + 0x20]
0000000142ced2a5  f2410f105230         movsd    xmm2, qword ptr [r10 + 0x30]
0000000142ced2ab  410f114220           movups   xmmword ptr [r10 + 0x20], xmm0
0000000142ced2b0  f2410f114a30         movsd    qword ptr [r10 + 0x30], xmm1
0000000142ced2b6  410f115a38           movups   xmmword ptr [r10 + 0x38], xmm3
0000000142ced2bb  f2410f115248         movsd    qword ptr [r10 + 0x48], xmm2
0000000142ced2c1  48634b14             movsxd   rcx, dword ptr [rbx + 0x14]
0000000142ced2c5  ffc7                 inc      edi
0000000142ced2c7  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142ced2cb  4803c9               add      rcx, rcx
0000000142ced2ce  4883c628             add      rsi, 0x28
0000000142ced2d2  44891cc8             mov      dword ptr [rax + rcx*8], r11d
0000000142ced2d6  48634b14             movsxd   rcx, dword ptr [rbx + 0x14]
0000000142ced2da  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142ced2de  4803c9               add      rcx, rcx
0000000142ced2e1  4c8954c808           mov      qword ptr [rax + rcx*8 + 8], r10
0000000142ced2e6  48634b14             movsxd   rcx, dword ptr [rbx + 0x14]
0000000142ced2ea  8d4101               lea      eax, [rcx + 1]
0000000142ced2ed  894314               mov      dword ptr [rbx + 0x14], eax
0000000142ced2f0  488d5101             lea      rdx, [rcx + 1]
0000000142ced2f4  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142ced2f8  4803d2               add      rdx, rdx
0000000142ced2fb  c704d001000000       mov      dword ptr [rax + rdx*8], 1
0000000142ced302  48634b14             movsxd   rcx, dword ptr [rbx + 0x14]
0000000142ced306  488b4308             mov      rax, qword ptr [rbx + 8]
0000000142ced30a  4803c9               add      rcx, rcx
0000000142ced30d  4c8954c808           mov      qword ptr [rax + rcx*8 + 8], r10
0000000142ced312  8b4314               mov      eax, dword ptr [rbx + 0x14]
0000000142ced315  ffc0                 inc      eax
0000000142ced317  894314               mov      dword ptr [rbx + 0x14], eax
0000000142ced31a  413b7e14             cmp      edi, dword ptr [r14 + 0x14]
0000000142ced31e  0f8cfcfeffff         jl       0x142ced220
0000000142ced324  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142ced329  448bd8               mov      r11d, eax
0000000142ced32c  488b4b08             mov      rcx, qword ptr [rbx + 8]
0000000142ced330  4c8d0da9060000       lea      r9, [rip + 0x6a9]
0000000142ced337  4d63c3               movsxd   r8, r11d
0000000142ced33a  498bd0               mov      rdx, r8
0000000142ced33d  48c1e204             shl      rdx, 4
0000000142ced341  4803d1               add      rdx, rcx
0000000142ced344  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
0000000142ced349  488b7c2450           mov      rdi, qword ptr [rsp + 0x50]
0000000142ced34e  4883c430             add      rsp, 0x30
0000000142ced352  415e                 pop      r14
0000000142ced354  e977f3ffff           jmp      0x142cec6d0
