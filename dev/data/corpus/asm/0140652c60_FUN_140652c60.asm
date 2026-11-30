; 0x140652c60..0x140652d5e linear .pdata disassembly
0000000140652c60  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140652c65  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140652c6a  57                   push     rdi
0000000140652c6b  4883ec20             sub      rsp, 0x20
0000000140652c6f  488bf9               mov      rdi, rcx
0000000140652c72  c74110ffffff7f       mov      dword ptr [rcx + 0x10], 0x7fffffff
0000000140652c79  c74114ffffff7f       mov      dword ptr [rcx + 0x14], 0x7fffffff
0000000140652c80  488bda               mov      rbx, rdx
0000000140652c83  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652c88  e813c85e00           call     0x140c3f4a0
0000000140652c8d  440fb6057e541f03     movzx    r8d, byte ptr [rip + 0x31f547e]
0000000140652c95  0fb630               movzx    esi, byte ptr [rax]
0000000140652c98  488b83b0000000       mov      rax, qword ptr [rbx + 0xb0]
0000000140652c9f  48c1c817             ror      rax, 0x17
0000000140652ca3  4c33c0               xor      r8, rax
0000000140652ca6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000140652cb0  84ff                 test     bh, bh
0000000140652cb2  7104                 jno      0x140652cb8
0000000140652cb4  5b                   pop      rbx
0000000140652cb5  6ac9                 push     -0x37
0000000140652cb7  e8eb1d0100           call     0x140664aa7
0000000140652cbc  80c1c5               add      cl, 0xc5
0000000140652cbf  c7c3916b22ec         mov      ebx, 0xec226b91
0000000140652cc5  68fd146667           push     0x676614fd
0000000140652cca  77cd                 ja       0x140652c99
0000000140652ccc  83c773               add      edi, 0x73
0000000140652ccf  0f8669550100         jbe      0x14066823e
0000000140652cd5  81c28aed710e         add      edx, 0xe71ed8a
0000000140652cdb  0f84a88f0000         je       0x14065bc89
0000000140652ce1  e8c3330000           call     0x1406560a9
0000000140652ce6  a1830a488b05a86852   movabs   eax, dword ptr [0x5268a8058b480a83]
0000000140652cef  03488d               add      ecx, dword ptr [rax - 0x73]
0000000140652cf2  4c2430               and      al, 0x30
0000000140652cf5  4c33404c             xor      r8, qword ptr [rax + 0x4c]
0000000140652cf9  48b816f0e4878c9f7786 movabs   rax, 0x86779f8c87e4f016
0000000140652d03  4c33c0               xor      r8, rax
0000000140652d06  48b8d22fc62585bf9b30 movabs   rax, 0x309bbf8525c62fd2
0000000140652d10  4c03c0               add      r8, rax
0000000140652d13  4c89442430           mov      qword ptr [rsp + 0x30], r8
0000000140652d18  e85306efff           call     0x140543370
0000000140652d1d  488bc6               mov      rax, rsi
0000000140652d20  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140652d25  48c1e004             shl      rax, 4
0000000140652d29  4803442430           add      rax, qword ptr [rsp + 0x30]
0000000140652d2e  488907               mov      qword ptr [rdi], rax
0000000140652d31  488b9bf0000000       mov      rbx, qword ptr [rbx + 0xf0]
0000000140652d38  e863c75e00           call     0x140c3f4a0
0000000140652d3d  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000140652d42  0fb608               movzx    ecx, byte ptr [rax]
0000000140652d45  488bc7               mov      rax, rdi
0000000140652d48  48c1e104             shl      rcx, 4
0000000140652d4c  4803cb               add      rcx, rbx
0000000140652d4f  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140652d54  48894f08             mov      qword ptr [rdi + 8], rcx
0000000140652d58  4883c420             add      rsp, 0x20
0000000140652d5c  5f                   pop      rdi
0000000140652d5d  c3                   ret      
