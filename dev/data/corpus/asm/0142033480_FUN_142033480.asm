; 0x142033480..0x142033613 linear .pdata disassembly
0000000142033480  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142033485  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014203348a  4889742420           mov      qword ptr [rsp + 0x20], rsi
000000014203348f  57                   push     rdi
0000000142033490  4883ec20             sub      rsp, 0x20
0000000142033494  488bea               mov      rbp, rdx
0000000142033497  488bf1               mov      rsi, rcx
000000014203349a  ba00040000           mov      edx, 0x400
000000014203349f  33c0                 xor      eax, eax
00000001420334a1  f00fb1910c060000     lock cmpxchg dword ptr [rcx + 0x60c], edx
00000001420334a9  740c                 je       0x1420334b7
00000001420334ab  4881c10c060000       add      rcx, 0x60c
00000001420334b2  e8198fc2ff           call     0x141c5c3d0
00000001420334b7  488b9640080000       mov      rdx, qword ptr [rsi + 0x840]
00000001420334be  6690                 nop      
00000001420334c0  f8                   clc      
00000001420334c1  8adb                 mov      bl, bl
00000001420334c3  7336                 jae      0x1420334fb
00000001420334c5  90                   nop      
00000001420334c6  90                   nop      
00000001420334c7  6690                 nop      
00000001420334c9  55                   push     rbp
00000001420334ca  f6d9                 neg      cl
00000001420334cc  c7c7fddbd824         mov      edi, 0x24d8dbfd
00000001420334d2  0f8bf5300100         jnp      0x1420465cd
00000001420334d8  76e6                 jbe      0x1420334c0
00000001420334da  83c0fd               add      eax, -3
00000001420334dd  0f87d07b0000         ja       0x14203b0b3
00000001420334e3  e8b3130100           call     0x14204489b
00000001420334e8  c7c157882614         mov      ecx, 0x14268857
00000001420334ee  80ea4e               sub      dl, 0x4e
00000001420334f1  0f31                 rdtsc    
00000001420334f3  81c7b2c47308         add      edi, 0x873c4b2
00000001420334f9  c1b773faffd99e       sal      dword ptr [rdi - 0x2600058d], 0x9e
0000000142033500  5b                   pop      rbx
0000000142033501  488b059060b401       mov      rax, qword ptr [rip + 0x1b46090]
0000000142033508  488bca               mov      rcx, rdx
000000014203350b  48c1e92d             shr      rcx, 0x2d
000000014203350f  48bf35ad8c382737a144 movabs   rdi, 0x44a13727388cad35
0000000142033519  48c1e213             shl      rdx, 0x13
000000014203351d  480bca               or       rcx, rdx
0000000142033520  482bcf               sub      rcx, rdi
0000000142033523  48c1c922             ror      rcx, 0x22
0000000142033527  48338804010000       xor      rcx, qword ptr [rax + 0x104]
000000014203352e  48b825de13085bdcb5d6 movabs   rax, 0xd6b5dc5b0813de25
0000000142033538  4833c8               xor      rcx, rax
000000014203353b  48894c2430           mov      qword ptr [rsp + 0x30], rcx
0000000142033540  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142033545  e8c6d858fe           call     0x1405c0e10
000000014203354a  0fb605f5548101       movzx    eax, byte ptr [rip + 0x18154f5]
0000000142033551  4833442430           xor      rax, qword ptr [rsp + 0x30]
0000000142033556  483be8               cmp      rbp, rax
0000000142033559  7537                 jne      0x142033592
000000014203355b  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142033560  48c74424306b000000   mov      qword ptr [rsp + 0x30], 0x6b
0000000142033569  e852a454fe           call     0x14057d9c0
000000014203356e  488b442430           mov      rax, qword ptr [rsp + 0x30]
0000000142033573  48b9beb03c2b08d6de6a movabs   rcx, 0x6aded6082b3cb0be
000000014203357d  4833c1               xor      rax, rcx
0000000142033580  48c1c81e             ror      rax, 0x1e
0000000142033584  4803c7               add      rax, rdi
0000000142033587  48c1c813             ror      rax, 0x13
000000014203358b  48898640080000       mov      qword ptr [rsi + 0x840], rax
0000000142033592  4c638618060000       movsxd   r8, dword ptr [rsi + 0x618]
0000000142033599  33ff                 xor      edi, edi
000000014203359b  8bd7                 mov      edx, edi
000000014203359d  4585c0               test     r8d, r8d
00000001420335a0  7e21                 jle      0x1420335c3
00000001420335a2  4c8b9610060000       mov      r10, qword ptr [rsi + 0x610]
00000001420335a9  8bcf                 mov      ecx, edi
00000001420335ab  498bc2               mov      rax, r10
00000001420335ae  6690                 nop      
00000001420335b0  483928               cmp      qword ptr [rax], rbp
00000001420335b3  742b                 je       0x1420335e0
00000001420335b5  ffc2                 inc      edx
00000001420335b7  48ffc1               inc      rcx
00000001420335ba  4883c008             add      rax, 8
00000001420335be  493bc8               cmp      rcx, r8
00000001420335c1  7ced                 jl       0x1420335b0
00000001420335c3  32c0                 xor      al, al
00000001420335c5  87be0c060000         xchg     dword ptr [rsi + 0x60c], edi
00000001420335cb  488b742448           mov      rsi, qword ptr [rsp + 0x48]
00000001420335d0  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
00000001420335d5  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
00000001420335da  4883c420             add      rsp, 0x20
00000001420335de  5f                   pop      rdi
00000001420335df  c3                   ret      
00000001420335e0  83faff               cmp      edx, -1
00000001420335e3  74de                 je       0x1420335c3
00000001420335e5  442bc2               sub      r8d, edx
00000001420335e8  4863c2               movsxd   rax, edx
00000001420335eb  41ffc8               dec      r8d
00000001420335ee  4d63c0               movsxd   r8, r8d
00000001420335f1  49c1e003             shl      r8, 3
00000001420335f5  498d0cc2             lea      rcx, [r10 + rax*8]
00000001420335f9  488d5108             lea      rdx, [rcx + 8]
00000001420335fd  e8aeacec00           call     0x142efe2b0
0000000142033602  ff8e18060000         dec      dword ptr [rsi + 0x618]
0000000142033608  b001                 mov      al, 1
000000014203360a  4889bd78020000       mov      qword ptr [rbp + 0x278], rdi
0000000142033611  ebb2                 jmp      0x1420335c5
