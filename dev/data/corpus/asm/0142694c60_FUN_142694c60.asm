; 0x142694c60..0x142694dc7 linear .pdata disassembly
0000000142694c60  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142694c65  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142694c6a  48897c2418           mov      qword ptr [rsp + 0x18], rdi
0000000142694c6f  4d8bd8               mov      r11, r8
0000000142694c72  488bda               mov      rbx, rdx
0000000142694c75  488bf9               mov      rdi, rcx
0000000142694c78  488bc1               mov      rax, rcx
0000000142694c7b  41f6c103             test     r9b, 3
0000000142694c7f  0f8530010000         jne      0x142694db5
0000000142694c85  4f8d1449             lea      r10, [r9 + r9*2]
0000000142694c89  49c1ea02             shr      r10, 2
0000000142694c8d  4c3912               cmp      qword ptr [rdx], r10
0000000142694c90  0f821f010000         jb       0x142694db5
0000000142694c96  4983f904             cmp      r9, 4
0000000142694c9a  0f82fd000000         jb       0x142694d9d
0000000142694ca0  488d35595be000       lea      rsi, [rip + 0xe05b59]
0000000142694ca7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142694cb0  410fb60b             movzx    ecx, byte ptr [r11]
0000000142694cb4  0fb61431             movzx    edx, byte ptr [rcx + rsi]
0000000142694cb8  80faff               cmp      dl, 0xff
0000000142694cbb  0f84f4000000         je       0x142694db5
0000000142694cc1  410fb64b01           movzx    ecx, byte ptr [r11 + 1]
0000000142694cc6  440fb61431           movzx    r10d, byte ptr [rcx + rsi]
0000000142694ccb  4180faff             cmp      r10b, 0xff
0000000142694ccf  0f84e0000000         je       0x142694db5
0000000142694cd5  410fb64b02           movzx    ecx, byte ptr [r11 + 2]
0000000142694cda  448bc2               mov      r8d, edx
0000000142694cdd  41c1e006             shl      r8d, 6
0000000142694ce1  450bc2               or       r8d, r10d
0000000142694ce4  41c1e00c             shl      r8d, 0xc
0000000142694ce8  80f93d               cmp      cl, 0x3d
0000000142694ceb  0f849b000000         je       0x142694d8c
0000000142694cf1  0fb61431             movzx    edx, byte ptr [rcx + rsi]
0000000142694cf5  80faff               cmp      dl, 0xff
0000000142694cf8  0f84b7000000         je       0x142694db5
0000000142694cfe  8bca                 mov      ecx, edx
0000000142694d00  c1e106               shl      ecx, 6
0000000142694d03  440bc1               or       r8d, ecx
0000000142694d06  410fb64b03           movzx    ecx, byte ptr [r11 + 3]
0000000142694d0b  80f93d               cmp      cl, 0x3d
0000000142694d0e  7450                 je       0x142694d60
0000000142694d10  0fb61431             movzx    edx, byte ptr [rcx + rsi]
0000000142694d14  80faff               cmp      dl, 0xff
0000000142694d17  0f8498000000         je       0x142694db5
0000000142694d1d  410bd0               or       edx, r8d
0000000142694d20  4983c304             add      r11, 4
0000000142694d24  8bca                 mov      ecx, edx
0000000142694d26  4983e904             sub      r9, 4
0000000142694d2a  c1e910               shr      ecx, 0x10
0000000142694d2d  8808                 mov      byte ptr [rax], cl
0000000142694d2f  8bca                 mov      ecx, edx
0000000142694d31  c1e908               shr      ecx, 8
0000000142694d34  884801               mov      byte ptr [rax + 1], cl
0000000142694d37  885002               mov      byte ptr [rax + 2], dl
0000000142694d3a  4883c003             add      rax, 3
0000000142694d3e  4983f904             cmp      r9, 4
0000000142694d42  0f8368ffffff         jae      0x142694cb0
0000000142694d48  482bc7               sub      rax, rdi
0000000142694d4b  488903               mov      qword ptr [rbx], rax
0000000142694d4e  b001                 mov      al, 1
0000000142694d50  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142694d55  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142694d5a  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142694d5f  c3                   ret      
0000000142694d60  418bc8               mov      ecx, r8d
0000000142694d63  41c1e808             shr      r8d, 8
0000000142694d67  c1e910               shr      ecx, 0x10
0000000142694d6a  8808                 mov      byte ptr [rax], cl
0000000142694d6c  44884001             mov      byte ptr [rax + 1], r8b
0000000142694d70  4883c002             add      rax, 2
0000000142694d74  482bc7               sub      rax, rdi
0000000142694d77  488903               mov      qword ptr [rbx], rax
0000000142694d7a  b001                 mov      al, 1
0000000142694d7c  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142694d81  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142694d86  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142694d8b  c3                   ret      
0000000142694d8c  41807b033d           cmp      byte ptr [r11 + 3], 0x3d
0000000142694d91  7522                 jne      0x142694db5
0000000142694d93  41c1e810             shr      r8d, 0x10
0000000142694d97  448800               mov      byte ptr [rax], r8b
0000000142694d9a  48ffc0               inc      rax
0000000142694d9d  482bc7               sub      rax, rdi
0000000142694da0  488903               mov      qword ptr [rbx], rax
0000000142694da3  b001                 mov      al, 1
0000000142694da5  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142694daa  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142694daf  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142694db4  c3                   ret      
0000000142694db5  488b5c2408           mov      rbx, qword ptr [rsp + 8]
0000000142694dba  32c0                 xor      al, al
0000000142694dbc  488b742410           mov      rsi, qword ptr [rsp + 0x10]
0000000142694dc1  488b7c2418           mov      rdi, qword ptr [rsp + 0x18]
0000000142694dc6  c3                   ret      
