; 0x142cfdc90..0x142cfddeb linear .pdata disassembly
0000000142cfdc90  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cfdc95  55                   push     rbp
0000000142cfdc96  56                   push     rsi
0000000142cfdc97  57                   push     rdi
0000000142cfdc98  4156                 push     r14
0000000142cfdc9a  4157                 push     r15
0000000142cfdc9c  488d6c24a0           lea      rbp, [rsp - 0x60]
0000000142cfdca1  4881ec60010000       sub      rsp, 0x160
0000000142cfdca8  488b059182dc00       mov      rax, qword ptr [rip + 0xdc8291]
0000000142cfdcaf  4833c4               xor      rax, rsp
0000000142cfdcb2  48894550             mov      qword ptr [rbp + 0x50], rax
0000000142cfdcb6  49634120             movsxd   rax, dword ptr [r9 + 0x20]
0000000142cfdcba  4c8bfa               mov      r15, rdx
0000000142cfdcbd  498b90b8020000       mov      rdx, qword ptr [r8 + 0x2b8]
0000000142cfdcc4  498bf8               mov      rdi, r8
0000000142cfdcc7  0f2805326d2800       movaps   xmm0, xmmword ptr [rip + 0x286d32]
0000000142cfdcce  488bb5b0000000       mov      rsi, qword ptr [rbp + 0xb0]
0000000142cfdcd5  4c8bb5b8000000       mov      r14, qword ptr [rbp + 0xb8]
0000000142cfdcdc  488d1c40             lea      rbx, [rax + rax*2]
0000000142cfdce0  33c0                 xor      eax, eax
0000000142cfdce2  48c1e306             shl      rbx, 6
0000000142cfdce6  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cfdceb  4803da               add      rbx, rdx
0000000142cfdcee  89442438             mov      dword ptr [rsp + 0x38], eax
0000000142cfdcf2  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000142cfdcf7  89442458             mov      dword ptr [rsp + 0x58], eax
0000000142cfdcfb  49634114             movsxd   rax, dword ptr [r9 + 0x14]
0000000142cfdcff  0f29442440           movaps   xmmword ptr [rsp + 0x40], xmm0
0000000142cfdd04  0f29442460           movaps   xmmword ptr [rsp + 0x60], xmm0
0000000142cfdd09  c7442424ffffffff     mov      dword ptr [rsp + 0x24], 0xffffffff
0000000142cfdd11  488d0c40             lea      rcx, [rax + rax*2]
0000000142cfdd15  48c1e106             shl      rcx, 6
0000000142cfdd19  4803ca               add      rcx, rdx
0000000142cfdd1c  488d5530             lea      rdx, [rbp + 0x30]
0000000142cfdd20  e82bacfbff           call     0x142cb8950
0000000142cfdd25  4c8bc7               mov      r8, rdi
0000000142cfdd28  488d5530             lea      rdx, [rbp + 0x30]
0000000142cfdd2c  488bcb               mov      rcx, rbx
0000000142cfdd2f  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfdd32  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cfdd37  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfdd3b  0f294c2440           movaps   xmmword ptr [rsp + 0x40], xmm1
0000000142cfdd40  e80bacfbff           call     0x142cb8950
0000000142cfdd45  488d542420           lea      rdx, [rsp + 0x20]
0000000142cfdd4a  498bcf               mov      rcx, r15
0000000142cfdd4d  0f1000               movups   xmm0, xmmword ptr [rax]
0000000142cfdd50  0f29442450           movaps   xmmword ptr [rsp + 0x50], xmm0
0000000142cfdd55  0f104810             movups   xmm1, xmmword ptr [rax + 0x10]
0000000142cfdd59  0f1006               movups   xmm0, xmmword ptr [rsi]
0000000142cfdd5c  0f294c2460           movaps   xmmword ptr [rsp + 0x60], xmm1
0000000142cfdd61  0f104e10             movups   xmm1, xmmword ptr [rsi + 0x10]
0000000142cfdd65  0f294d80             movaps   xmmword ptr [rbp - 0x80], xmm1
0000000142cfdd69  0f104e30             movups   xmm1, xmmword ptr [rsi + 0x30]
0000000142cfdd6d  0f29442470           movaps   xmmword ptr [rsp + 0x70], xmm0
0000000142cfdd72  0f104620             movups   xmm0, xmmword ptr [rsi + 0x20]
0000000142cfdd76  0f294da0             movaps   xmmword ptr [rbp - 0x60], xmm1
0000000142cfdd7a  0f104e50             movups   xmm1, xmmword ptr [rsi + 0x50]
0000000142cfdd7e  0f294590             movaps   xmmword ptr [rbp - 0x70], xmm0
0000000142cfdd82  0f104640             movups   xmm0, xmmword ptr [rsi + 0x40]
0000000142cfdd86  0f294dc0             movaps   xmmword ptr [rbp - 0x40], xmm1
0000000142cfdd8a  410f104e10           movups   xmm1, xmmword ptr [r14 + 0x10]
0000000142cfdd8f  0f2945b0             movaps   xmmword ptr [rbp - 0x50], xmm0
0000000142cfdd93  410f1006             movups   xmm0, xmmword ptr [r14]
0000000142cfdd97  0f294de0             movaps   xmmword ptr [rbp - 0x20], xmm1
0000000142cfdd9b  410f104e30           movups   xmm1, xmmword ptr [r14 + 0x30]
0000000142cfdda0  0f2945d0             movaps   xmmword ptr [rbp - 0x30], xmm0
0000000142cfdda4  410f104620           movups   xmm0, xmmword ptr [r14 + 0x20]
0000000142cfdda9  0f294d00             movaps   xmmword ptr [rbp], xmm1
0000000142cfddad  410f104e50           movups   xmm1, xmmword ptr [r14 + 0x50]
0000000142cfddb2  0f2945f0             movaps   xmmword ptr [rbp - 0x10], xmm0
0000000142cfddb6  410f104640           movups   xmm0, xmmword ptr [r14 + 0x40]
0000000142cfddbb  0f294d20             movaps   xmmword ptr [rbp + 0x20], xmm1
0000000142cfddbf  0f294510             movaps   xmmword ptr [rbp + 0x10], xmm0
0000000142cfddc3  e8c8e90100           call     0x142d1c790
0000000142cfddc8  488b4d50             mov      rcx, qword ptr [rbp + 0x50]
0000000142cfddcc  4833cc               xor      rcx, rsp
0000000142cfddcf  e86c5f9cff           call     0x1426c3d40
0000000142cfddd4  488b9c2490010000     mov      rbx, qword ptr [rsp + 0x190]
0000000142cfdddc  4881c460010000       add      rsp, 0x160
0000000142cfdde3  415f                 pop      r15
0000000142cfdde5  415e                 pop      r14
0000000142cfdde7  5f                   pop      rdi
0000000142cfdde8  5e                   pop      rsi
0000000142cfdde9  5d                   pop      rbp
0000000142cfddea  c3                   ret      
