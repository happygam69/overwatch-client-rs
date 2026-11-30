; 0x142cf7c80..0x142cf7e47 linear .pdata disassembly
0000000142cf7c80  4c8bdc               mov      r11, rsp
0000000142cf7c83  56                   push     rsi
0000000142cf7c84  4883ec60             sub      rsp, 0x60
0000000142cf7c88  80b9d800000000       cmp      byte ptr [rcx + 0xd8], 0
0000000142cf7c8f  488bf1               mov      rsi, rcx
0000000142cf7c92  0f84a9010000         je       0x142cf7e41
0000000142cf7c98  488b01               mov      rax, qword ptr [rcx]
0000000142cf7c9b  4d8963f0             mov      qword ptr [r11 - 0x10], r12
0000000142cf7c9f  4d8973e0             mov      qword ptr [r11 - 0x20], r14
0000000142cf7ca3  4533f6               xor      r14d, r14d
0000000142cf7ca6  4c8ba088020000       mov      r12, qword ptr [rax + 0x288]
0000000142cf7cad  4439b1c0000000       cmp      dword ptr [rcx + 0xc0], r14d
0000000142cf7cb4  0f8e7d010000         jle      0x142cf7e37
0000000142cf7cba  49895b08             mov      qword ptr [r11 + 8], rbx
0000000142cf7cbe  49897b18             mov      qword ptr [r11 + 0x18], rdi
0000000142cf7cc2  bf02000000           mov      edi, 2
0000000142cf7cc7  4d896be8             mov      qword ptr [r11 - 0x18], r13
0000000142cf7ccb  4c8d2d2e2d2800       lea      r13, [rip + 0x282d2e]
0000000142cf7cd2  4d897bd8             mov      qword ptr [r11 - 0x28], r15
0000000142cf7cd6  458bfe               mov      r15d, r14d
0000000142cf7cd9  49896b10             mov      qword ptr [r11 + 0x10], rbp
0000000142cf7cdd  0f1f00               nop      dword ptr [rax]
0000000142cf7ce0  488b8690000000       mov      rax, qword ptr [rsi + 0x90]
0000000142cf7ce7  4a630c38             movsxd   rcx, dword ptr [rax + r15]
0000000142cf7ceb  4869d9c0010000       imul     rbx, rcx, 0x1c0
0000000142cf7cf2  4903dc               add      rbx, r12
0000000142cf7cf5  80bbac01000002       cmp      byte ptr [rbx + 0x1ac], 2
0000000142cf7cfc  0f8405010000         je       0x142cf7e07
0000000142cf7d02  c683b401000000       mov      byte ptr [rbx + 0x1b4], 0
0000000142cf7d09  488bcb               mov      rcx, rbx
0000000142cf7d0c  488b16               mov      rdx, qword ptr [rsi]
0000000142cf7d0f  e81cb6fbff           call     0x142cb3330
0000000142cf7d14  488b06               mov      rax, qword ptr [rsi]
0000000142cf7d17  8b888c040000         mov      ecx, dword ptr [rax + 0x48c]
0000000142cf7d1d  898b94010000         mov      dword ptr [rbx + 0x194], ecx
0000000142cf7d23  488b2e               mov      rbp, qword ptr [rsi]
0000000142cf7d26  8b8d88040000         mov      ecx, dword ptr [rbp + 0x488]
0000000142cf7d2c  398d8c040000         cmp      dword ptr [rbp + 0x48c], ecx
0000000142cf7d32  7563                 jne      0x142cf7d97
0000000142cf7d34  8bc1                 mov      eax, ecx
0000000142cf7d36  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cf7d3b  d1f8                 sar      eax, 1
0000000142cf7d3d  4d8bc5               mov      r8, r13
0000000142cf7d40  03c8                 add      ecx, eax
0000000142cf7d42  ba10000000           mov      edx, 0x10
0000000142cf7d47  83f902               cmp      ecx, 2
0000000142cf7d4a  0f4ccf               cmovl    ecx, edi
0000000142cf7d4d  4533c9               xor      r9d, r9d
0000000142cf7d50  898d88040000         mov      dword ptr [rbp + 0x488], ecx
0000000142cf7d56  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cf7d5d  e87e61fbff           call     0x142cadee0
0000000142cf7d62  4c63858c040000       movsxd   r8, dword ptr [rbp + 0x48c]
0000000142cf7d69  488bc8               mov      rcx, rax
0000000142cf7d6c  488b9580040000       mov      rdx, qword ptr [rbp + 0x480]
0000000142cf7d73  488bf8               mov      rdi, rax
0000000142cf7d76  49c1e002             shl      r8, 2
0000000142cf7d7a  e831652000           call     0x142efe2b0
0000000142cf7d7f  488b8d80040000       mov      rcx, qword ptr [rbp + 0x480]
0000000142cf7d86  e87561fbff           call     0x142cadf00
0000000142cf7d8b  4889bd80040000       mov      qword ptr [rbp + 0x480], rdi
0000000142cf7d92  bf02000000           mov      edi, 2
0000000142cf7d97  4863958c040000       movsxd   rdx, dword ptr [rbp + 0x48c]
0000000142cf7d9e  488b8d80040000       mov      rcx, qword ptr [rbp + 0x480]
0000000142cf7da5  8b03                 mov      eax, dword ptr [rbx]
0000000142cf7da7  890491               mov      dword ptr [rcx + rdx*4], eax
0000000142cf7daa  ff858c040000         inc      dword ptr [rbp + 0x48c]
0000000142cf7db0  80bbac01000000       cmp      byte ptr [rbx + 0x1ac], 0
0000000142cf7db7  c683ae01000001       mov      byte ptr [rbx + 0x1ae], 1
0000000142cf7dbe  7547                 jne      0x142cf7e07
0000000142cf7dc0  0f104650             movups   xmm0, xmmword ptr [rsi + 0x50]
0000000142cf7dc4  488d542430           lea      rdx, [rsp + 0x30]
0000000142cf7dc9  488bcb               mov      rcx, rbx
0000000142cf7dcc  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cf7dd1  e8da90fbff           call     0x142cb0eb0
0000000142cf7dd6  84c0                 test     al, al
0000000142cf7dd8  742d                 je       0x142cf7e07
0000000142cf7dda  c683b401000001       mov      byte ptr [rbx + 0x1b4], 1
0000000142cf7de1  c6839a01000000       mov      byte ptr [rbx + 0x19a], 0
0000000142cf7de8  488b06               mov      rax, qword ptr [rsi]
0000000142cf7deb  48639088010000       movsxd   rdx, dword ptr [rax + 0x188]
0000000142cf7df2  488b8880010000       mov      rcx, qword ptr [rax + 0x180]
0000000142cf7df9  8b03                 mov      eax, dword ptr [rbx]
0000000142cf7dfb  890491               mov      dword ptr [rcx + rdx*4], eax
0000000142cf7dfe  488b06               mov      rax, qword ptr [rsi]
0000000142cf7e01  ff8088010000         inc      dword ptr [rax + 0x188]
0000000142cf7e07  41ffc6               inc      r14d
0000000142cf7e0a  4983c704             add      r15, 4
0000000142cf7e0e  443bb6c0000000       cmp      r14d, dword ptr [rsi + 0xc0]
0000000142cf7e15  0f8cc5feffff         jl       0x142cf7ce0
0000000142cf7e1b  4c8b7c2440           mov      r15, qword ptr [rsp + 0x40]
0000000142cf7e20  4c8b6c2450           mov      r13, qword ptr [rsp + 0x50]
0000000142cf7e25  488bbc2480000000     mov      rdi, qword ptr [rsp + 0x80]
0000000142cf7e2d  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
0000000142cf7e32  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000142cf7e37  4c8b642458           mov      r12, qword ptr [rsp + 0x58]
0000000142cf7e3c  4c8b742448           mov      r14, qword ptr [rsp + 0x48]
0000000142cf7e41  4883c460             add      rsp, 0x60
0000000142cf7e45  5e                   pop      rsi
0000000142cf7e46  c3                   ret      
