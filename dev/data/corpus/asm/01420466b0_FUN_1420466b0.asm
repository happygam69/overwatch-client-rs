; 0x1420466b0..0x1420468b0 linear .pdata disassembly
00000001420466b0  4056                 push     rsi
00000001420466b2  57                   push     rdi
00000001420466b3  4157                 push     r15
00000001420466b5  4883ec50             sub      rsp, 0x50
00000001420466b9  8bc2                 mov      eax, edx
00000001420466bb  4c8d8110030000       lea      r8, [rcx + 0x310]
00000001420466c2  83e00f               and      eax, 0xf
00000001420466c5  33f6                 xor      esi, esi
00000001420466c7  8bfa                 mov      edi, edx
00000001420466c9  4c8bf9               mov      r15, rcx
00000001420466cc  4d85c0               test     r8, r8
00000001420466cf  7449                 je       0x14204671a
00000001420466d1  448bc8               mov      r9d, eax
00000001420466d4  0f1f4000             nop      dword ptr [rax]
00000001420466d8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001420466e0  430fb68c0180020000   movzx    ecx, byte ptr [r9 + r8 + 0x280]
00000001420466e9  8bd6                 mov      edx, esi
00000001420466eb  85c9                 test     ecx, ecx
00000001420466ed  741f                 je       0x14204670e
00000001420466ef  498bc1               mov      rax, r9
00000001420466f2  48c1e005             shl      rax, 5
00000001420466f6  4903c0               add      rax, r8
00000001420466f9  0f1f8000000000       nop      dword ptr [rax]
0000000142046700  3938                 cmp      dword ptr [rax], edi
0000000142046702  747e                 je       0x142046782
0000000142046704  ffc2                 inc      edx
0000000142046706  4883c004             add      rax, 4
000000014204670a  3bd1                 cmp      edx, ecx
000000014204670c  72f2                 jb       0x142046700
000000014204670e  4d8b8090020000       mov      r8, qword ptr [r8 + 0x290]
0000000142046715  4d85c0               test     r8, r8
0000000142046718  75c6                 jne      0x1420466e0
000000014204671a  498b4708             mov      rax, qword ptr [r15 + 8]
000000014204671e  4c8d4c2470           lea      r9, [rsp + 0x70]
0000000142046723  48b928a398471a42e201 movabs   rcx, 0x1e2421a4798a328
000000014204672d  48896c2448           mov      qword ptr [rsp + 0x48], rbp
0000000142046732  4803c1               add      rax, rcx
0000000142046735  4c8d442430           lea      r8, [rsp + 0x30]
000000014204673a  48c1c822             ror      rax, 0x22
000000014204673e  48b90d1708b33c9e37e1 movabs   rcx, 0xe1379e3cb308170d
0000000142046748  4833c1               xor      rax, rcx
000000014204674b  8bd7                 mov      edx, edi
000000014204674d  48c1c82b             ror      rax, 0x2b
0000000142046751  498bcf               mov      rcx, r15
0000000142046754  4889442420           mov      qword ptr [rsp + 0x20], rax
0000000142046759  e852ddffff           call     0x1420444b0
000000014204675e  8be8                 mov      ebp, eax
0000000142046760  83f801               cmp      eax, 1
0000000142046763  7f28                 jg       0x14204678d
0000000142046765  4c8b442470           mov      r8, qword ptr [rsp + 0x70]
000000014204676a  4c8d4c2430           lea      r9, [rsp + 0x30]
000000014204676f  8bd7                 mov      edx, edi
0000000142046771  89442420             mov      dword ptr [rsp + 0x20], eax
0000000142046775  498bcf               mov      rcx, r15
0000000142046778  e8e3d8ffff           call     0x142044060
000000014204677d  e9b3000000           jmp      0x142046835
0000000142046782  b001                 mov      al, 1
0000000142046784  4883c450             add      rsp, 0x50
0000000142046788  415f                 pop      r15
000000014204678a  5f                   pop      rdi
000000014204678b  5e                   pop      rsi
000000014204678c  c3                   ret      
000000014204678d  83f804               cmp      eax, 4
0000000142046790  0f849f000000         je       0x142046835
0000000142046796  48899c2480000000     mov      qword ptr [rsp + 0x80], rbx
000000014204679e  bb01000000           mov      ebx, 1
00000001420467a3  4c89742440           mov      qword ptr [rsp + 0x40], r14
00000001420467a8  4d8db710020000       lea      r14, [r15 + 0x210]
00000001420467af  90                   nop      
00000001420467b0  418b06               mov      eax, dword ptr [r14]
00000001420467b3  90                   nop      
00000001420467b4  a9000c0000           test     eax, 0xc00
00000001420467b9  0f858a000000         jne      0x142046849
00000001420467bf  8d8800100000         lea      ecx, [rax + 0x1000]
00000001420467c5  f0410fb10e           lock cmpxchg dword ptr [r14], ecx
00000001420467ca  75e4                 jne      0x1420467b0
00000001420467cc  49638778020000       movsxd   rax, dword ptr [r15 + 0x278]
00000001420467d3  488b9c2480000000     mov      rbx, qword ptr [rsp + 0x80]
00000001420467db  85c0                 test     eax, eax
00000001420467dd  7e23                 jle      0x142046802
00000001420467df  488bd0               mov      rdx, rax
00000001420467e2  488bce               mov      rcx, rsi
00000001420467e5  498b8770020000       mov      rax, qword ptr [r15 + 0x270]
00000001420467ec  0f1f4000             nop      dword ptr [rax]
00000001420467f0  3938                 cmp      dword ptr [rax], edi
00000001420467f2  7472                 je       0x142046866
00000001420467f4  ffc6                 inc      esi
00000001420467f6  48ffc1               inc      rcx
00000001420467f9  4883c004             add      rax, 4
00000001420467fd  483bca               cmp      rcx, rdx
0000000142046800  7cee                 jl       0x1420467f0
0000000142046802  f041810600f0ffff     lock add dword ptr [r14], 0xfffff000
000000014204680a  8bd7                 mov      edx, edi
000000014204680c  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142046811  e81ad4c9ff           call     0x141ce3c30
0000000142046816  c744242005000000     mov      dword ptr [rsp + 0x20], 5
000000014204681e  4c8d4c2430           lea      r9, [rsp + 0x30]
0000000142046823  4533c0               xor      r8d, r8d
0000000142046826  8bd7                 mov      edx, edi
0000000142046828  498bcf               mov      rcx, r15
000000014204682b  e830d8ffff           call     0x142044060
0000000142046830  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000142046835  83fd04               cmp      ebp, 4
0000000142046838  488b6c2448           mov      rbp, qword ptr [rsp + 0x48]
000000014204683d  0f95c0               setne    al
0000000142046840  4883c450             add      rsp, 0x50
0000000142046844  415f                 pop      r15
0000000142046846  5f                   pop      rdi
0000000142046847  5e                   pop      rsi
0000000142046848  c3                   ret      
0000000142046849  83fb10               cmp      ebx, 0x10
000000014204684c  7707                 ja       0x142046855
000000014204684e  03db                 add      ebx, ebx
0000000142046850  e95bffffff           jmp      0x1420467b0
0000000142046855  33c9                 xor      ecx, ecx
0000000142046857  bb01000000           mov      ebx, 1
000000014204685c  e8df20c0ff           call     0x141c48940
0000000142046861  e94affffff           jmp      0x1420467b0
0000000142046866  83feff               cmp      esi, -1
0000000142046869  7497                 je       0x142046802
000000014204686b  498b8720020000       mov      rax, qword ptr [r15 + 0x220]
0000000142046872  4c63c6               movsxd   r8, esi
0000000142046875  498bd0               mov      rdx, r8
0000000142046878  4803d2               add      rdx, rdx
000000014204687b  0f2804d0             movaps   xmm0, xmmword ptr [rax + rdx*8]
000000014204687f  498b8790020000       mov      rax, qword ptr [r15 + 0x290]
0000000142046886  660f7f442430         movdqa   xmmword ptr [rsp + 0x30], xmm0
000000014204688c  420fb62c00           movzx    ebp, byte ptr [rax + r8]
0000000142046891  f041810600f0ffff     lock add dword ptr [r14], 0xfffff000
0000000142046899  8bd7                 mov      edx, edi
000000014204689b  498bce               mov      rcx, r14
000000014204689e  e8edc5ffff           call     0x142042e90
00000001420468a3  c744242003000000     mov      dword ptr [rsp + 0x20], 3
00000001420468ab  e96effffff           jmp      0x14204681e
