; 0x142cf2010..0x142cf2397 linear .pdata disassembly
0000000142cf2010  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf2015  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000142cf201a  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000142cf201f  57                   push     rdi
0000000142cf2020  4154                 push     r12
0000000142cf2022  4155                 push     r13
0000000142cf2024  4156                 push     r14
0000000142cf2026  4157                 push     r15
0000000142cf2028  4883ec70             sub      rsp, 0x70
0000000142cf202c  4c635218             movsxd   r10, dword ptr [rdx + 0x18]
0000000142cf2030  488d5a10             lea      rbx, [rdx + 0x10]
0000000142cf2034  48637a08             movsxd   rdi, dword ptr [rdx + 8]
0000000142cf2038  410fb7e9             movzx    ebp, r9w
0000000142cf203c  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
0000000142cf2041  4c8bf2               mov      r14, rdx
0000000142cf2044  0f28f2               movaps   xmm6, xmm2
0000000142cf2047  c744245000000000     mov      dword ptr [rsp + 0x50], 0
0000000142cf204f  0f2f356e772900       comiss   xmm6, dword ptr [rip + 0x29776e]
0000000142cf2056  4c8be1               mov      r12, rcx
0000000142cf2059  498bf2               mov      rsi, r10
0000000142cf205c  410f93c7             setae    r15b
0000000142cf2060  4584ff               test     r15b, r15b
0000000142cf2063  744f                 je       0x142cf20b4
0000000142cf2065  4533c0               xor      r8d, r8d
0000000142cf2068  4585d2               test     r10d, r10d
0000000142cf206b  7e3f                 jle      0x142cf20ac
0000000142cf206d  488b13               mov      rdx, qword ptr [rbx]
0000000142cf2070  4d8bca               mov      r9, r10
0000000142cf2073  4883c20c             add      rdx, 0xc
0000000142cf2077  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cf2080  837af8ff             cmp      dword ptr [rdx - 8], -1
0000000142cf2084  418d4001             lea      eax, [r8 + 1]
0000000142cf2088  488d5218             lea      rdx, [rdx + 0x18]
0000000142cf208c  410f45c0             cmovne   eax, r8d
0000000142cf2090  837ae8ff             cmp      dword ptr [rdx - 0x18], -1
0000000142cf2094  8d4801               lea      ecx, [rax + 1]
0000000142cf2097  0f45c8               cmovne   ecx, eax
0000000142cf209a  837af0ff             cmp      dword ptr [rdx - 0x10], -1
0000000142cf209e  448d4101             lea      r8d, [rcx + 1]
0000000142cf20a2  440f45c1             cmovne   r8d, ecx
0000000142cf20a6  4983e901             sub      r9, 1
0000000142cf20aa  75d4                 jne      0x142cf2080
0000000142cf20ac  438d0410             lea      eax, [r8 + r10]
0000000142cf20b0  03c0                 add      eax, eax
0000000142cf20b2  eb04                 jmp      0x142cf20b8
0000000142cf20b4  438d0412             lea      eax, [r10 + r10]
0000000142cf20b8  8d0c80               lea      ecx, [rax + rax*4]
0000000142cf20bb  89442450             mov      dword ptr [rsp + 0x50], eax
0000000142cf20bf  4c8d2d3a892800       lea      r13, [rip + 0x28893a]
0000000142cf20c6  c1e102               shl      ecx, 2
0000000142cf20c9  4d8bc5               mov      r8, r13
0000000142cf20cc  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cf20d1  4533c9               xor      r9d, r9d
0000000142cf20d4  ba10000000           mov      edx, 0x10
0000000142cf20d9  e802befbff           call     0x142cadee0
0000000142cf20de  8bcf                 mov      ecx, edi
0000000142cf20e0  4889442448           mov      qword ptr [rsp + 0x48], rax
0000000142cf20e5  c1e105               shl      ecx, 5
0000000142cf20e8  4533c9               xor      r9d, r9d
0000000142cf20eb  4d8bc5               mov      r8, r13
0000000142cf20ee  4c896c2420           mov      qword ptr [rsp + 0x20], r13
0000000142cf20f3  ba10000000           mov      edx, 0x10
0000000142cf20f8  e8e3bdfbff           call     0x142cadee0
0000000142cf20fd  4533ed               xor      r13d, r13d
0000000142cf2100  f30f11742438         movss    dword ptr [rsp + 0x38], xmm6
0000000142cf2106  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000142cf210b  488bc8               mov      rcx, rax
0000000142cf210e  48c744243000000000   mov      qword ptr [rsp + 0x30], 0
0000000142cf2117  4c8bc7               mov      r8, rdi
0000000142cf211a  c744243c00000000     mov      dword ptr [rsp + 0x3c], 0
0000000142cf2122  85ff                 test     edi, edi
0000000142cf2124  7e50                 jle      0x142cf2176
0000000142cf2126  0f28542430           movaps   xmm2, xmmword ptr [rsp + 0x30]
0000000142cf212b  4c8bcf               mov      r9, rdi
0000000142cf212e  4d03c9               add      r9, r9
0000000142cf2131  418bd5               mov      edx, r13d
0000000142cf2134  0f1f4000             nop      dword ptr [rax]
0000000142cf2138  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf2140  498b06               mov      rax, qword ptr [r14]
0000000142cf2143  0f100c02             movups   xmm1, xmmword ptr [rdx + rax]
0000000142cf2147  0f28c1               movaps   xmm0, xmm1
0000000142cf214a  0f5cca               subps    xmm1, xmm2
0000000142cf214d  0f58c2               addps    xmm0, xmm2
0000000142cf2150  0f11040a             movups   xmmword ptr [rdx + rcx], xmm0
0000000142cf2154  4a8d0cca             lea      rcx, [rdx + r9*8]
0000000142cf2158  488b442440           mov      rax, qword ptr [rsp + 0x40]
0000000142cf215d  4883c210             add      rdx, 0x10
0000000142cf2161  0f110c01             movups   xmmword ptr [rcx + rax], xmm1
0000000142cf2165  4983e801             sub      r8, 1
0000000142cf2169  7407                 je       0x142cf2172
0000000142cf216b  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cf2170  ebce                 jmp      0x142cf2140
0000000142cf2172  498d5e10             lea      rbx, [r14 + 0x10]
0000000142cf2176  4885f6               test     rsi, rsi
0000000142cf2179  0f8e88000000         jle      0x142cf2207
0000000142cf217f  4c8d14b6             lea      r10, [rsi + rsi*4]
0000000142cf2183  4d8bdd               mov      r11, r13
0000000142cf2186  4d8bcd               mov      r9, r13
0000000142cf2189  488bde               mov      rbx, rsi
0000000142cf218c  0f1f4000             nop      dword ptr [rax]
0000000142cf2190  498b5610             mov      rdx, qword ptr [r14 + 0x10]
0000000142cf2194  4d8d4918             lea      r9, [r9 + 0x18]
0000000142cf2198  4c8b442448           mov      r8, qword ptr [rsp + 0x48]
0000000142cf219d  4d03c3               add      r8, r11
0000000142cf21a0  4983c314             add      r11, 0x14
0000000142cf21a4  428b440ae8           mov      eax, dword ptr [rdx + r9 - 0x18]
0000000142cf21a9  418900               mov      dword ptr [r8], eax
0000000142cf21ac  428b440af0           mov      eax, dword ptr [rdx + r9 - 0x10]
0000000142cf21b1  41894004             mov      dword ptr [r8 + 4], eax
0000000142cf21b5  428b440af8           mov      eax, dword ptr [rdx + r9 - 8]
0000000142cf21ba  41894008             mov      dword ptr [r8 + 8], eax
0000000142cf21be  6641896810           mov      word ptr [r8 + 0x10], bp
0000000142cf21c3  41c7400c00000000     mov      dword ptr [r8 + 0xc], 0
0000000142cf21cb  428b4c0af8           mov      ecx, dword ptr [rdx + r9 - 8]
0000000142cf21d0  03cf                 add      ecx, edi
0000000142cf21d2  43890c90             mov      dword ptr [r8 + r10*4], ecx
0000000142cf21d6  428b4c0af0           mov      ecx, dword ptr [rdx + r9 - 0x10]
0000000142cf21db  03cf                 add      ecx, edi
0000000142cf21dd  43894c9004           mov      dword ptr [r8 + r10*4 + 4], ecx
0000000142cf21e2  428b4c0ae8           mov      ecx, dword ptr [rdx + r9 - 0x18]
0000000142cf21e7  03cf                 add      ecx, edi
0000000142cf21e9  6643896c9010         mov      word ptr [r8 + r10*4 + 0x10], bp
0000000142cf21ef  43894c9008           mov      dword ptr [r8 + r10*4 + 8], ecx
0000000142cf21f4  43c744900c00000000   mov      dword ptr [r8 + r10*4 + 0xc], 0
0000000142cf21fd  4883eb01             sub      rbx, 1
0000000142cf2201  758d                 jne      0x142cf2190
0000000142cf2203  498d5e10             lea      rbx, [r14 + 0x10]
0000000142cf2207  4584ff               test     r15b, r15b
0000000142cf220a  0f8443010000         je       0x142cf2353
0000000142cf2210  4885f6               test     rsi, rsi
0000000142cf2213  0f8e3a010000         jle      0x142cf2353
0000000142cf2219  4c8d14b6             lea      r10, [rsi + rsi*4]
0000000142cf221d  4d8bcd               mov      r9, r13
0000000142cf2220  49c1e203             shl      r10, 3
0000000142cf2224  0f1f4000             nop      dword ptr [rax]
0000000142cf2228  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142cf2230  488b13               mov      rdx, qword ptr [rbx]
0000000142cf2233  4d8b1c11             mov      r11, qword ptr [r9 + rdx]
0000000142cf2237  498bc3               mov      rax, r11
0000000142cf223a  48c1e820             shr      rax, 0x20
0000000142cf223e  83f8ff               cmp      eax, -1
0000000142cf2241  7549                 jne      0x142cf228c
0000000142cf2243  418b541108           mov      edx, dword ptr [r9 + rdx + 8]
0000000142cf2248  418d043b             lea      eax, [r11 + rdi]
0000000142cf224c  4c8b442448           mov      r8, qword ptr [rsp + 0x48]
0000000142cf2251  4d03c2               add      r8, r10
0000000142cf2254  4983c228             add      r10, 0x28
0000000142cf2258  8d0c3a               lea      ecx, [rdx + rdi]
0000000142cf225b  458918               mov      dword ptr [r8], r11d
0000000142cf225e  41894004             mov      dword ptr [r8 + 4], eax
0000000142cf2262  41894808             mov      dword ptr [r8 + 8], ecx
0000000142cf2266  6641896810           mov      word ptr [r8 + 0x10], bp
0000000142cf226b  41c7400c00000000     mov      dword ptr [r8 + 0xc], 0
0000000142cf2273  41894814             mov      dword ptr [r8 + 0x14], ecx
0000000142cf2277  41895018             mov      dword ptr [r8 + 0x18], edx
0000000142cf227b  4589581c             mov      dword ptr [r8 + 0x1c], r11d
0000000142cf227f  6641896824           mov      word ptr [r8 + 0x24], bp
0000000142cf2284  41c7402000000000     mov      dword ptr [r8 + 0x20], 0
0000000142cf228c  488b13               mov      rdx, qword ptr [rbx]
0000000142cf228f  4d8b5c1108           mov      r11, qword ptr [r9 + rdx + 8]
0000000142cf2294  498bc3               mov      rax, r11
0000000142cf2297  48c1e820             shr      rax, 0x20
0000000142cf229b  83f8ff               cmp      eax, -1
0000000142cf229e  7549                 jne      0x142cf22e9
0000000142cf22a0  4c8b442448           mov      r8, qword ptr [rsp + 0x48]
0000000142cf22a5  418d043b             lea      eax, [r11 + rdi]
0000000142cf22a9  418b541110           mov      edx, dword ptr [r9 + rdx + 0x10]
0000000142cf22ae  4d03c2               add      r8, r10
0000000142cf22b1  4983c228             add      r10, 0x28
0000000142cf22b5  458918               mov      dword ptr [r8], r11d
0000000142cf22b8  8d0c3a               lea      ecx, [rdx + rdi]
0000000142cf22bb  41894004             mov      dword ptr [r8 + 4], eax
0000000142cf22bf  41894808             mov      dword ptr [r8 + 8], ecx
0000000142cf22c3  6641896810           mov      word ptr [r8 + 0x10], bp
0000000142cf22c8  41c7400c00000000     mov      dword ptr [r8 + 0xc], 0
0000000142cf22d0  41894814             mov      dword ptr [r8 + 0x14], ecx
0000000142cf22d4  41895018             mov      dword ptr [r8 + 0x18], edx
0000000142cf22d8  4589581c             mov      dword ptr [r8 + 0x1c], r11d
0000000142cf22dc  6641896824           mov      word ptr [r8 + 0x24], bp
0000000142cf22e1  41c7402000000000     mov      dword ptr [r8 + 0x20], 0
0000000142cf22e9  488b13               mov      rdx, qword ptr [rbx]
0000000142cf22ec  4d8b5c1110           mov      r11, qword ptr [r9 + rdx + 0x10]
0000000142cf22f1  498bc3               mov      rax, r11
0000000142cf22f4  48c1e820             shr      rax, 0x20
0000000142cf22f8  83f8ff               cmp      eax, -1
0000000142cf22fb  7548                 jne      0x142cf2345
0000000142cf22fd  4c8b442448           mov      r8, qword ptr [rsp + 0x48]
0000000142cf2302  418d043b             lea      eax, [r11 + rdi]
0000000142cf2306  418b1411             mov      edx, dword ptr [r9 + rdx]
0000000142cf230a  4d03c2               add      r8, r10
0000000142cf230d  4983c228             add      r10, 0x28
0000000142cf2311  458918               mov      dword ptr [r8], r11d
0000000142cf2314  8d0c3a               lea      ecx, [rdx + rdi]
0000000142cf2317  41894004             mov      dword ptr [r8 + 4], eax
0000000142cf231b  41894808             mov      dword ptr [r8 + 8], ecx
0000000142cf231f  6641896810           mov      word ptr [r8 + 0x10], bp
0000000142cf2324  41c7400c00000000     mov      dword ptr [r8 + 0xc], 0
0000000142cf232c  41894814             mov      dword ptr [r8 + 0x14], ecx
0000000142cf2330  41895018             mov      dword ptr [r8 + 0x18], edx
0000000142cf2334  4589581c             mov      dword ptr [r8 + 0x1c], r11d
0000000142cf2338  6641896824           mov      word ptr [r8 + 0x24], bp
0000000142cf233d  41c7402000000000     mov      dword ptr [r8 + 0x20], 0
0000000142cf2345  4983c118             add      r9, 0x18
0000000142cf2349  4883ee01             sub      rsi, 1
0000000142cf234d  0f85ddfeffff         jne      0x142cf2230
0000000142cf2353  488d542440           lea      rdx, [rsp + 0x40]
0000000142cf2358  498bcc               mov      rcx, r12
0000000142cf235b  e8c09dfdff           call     0x142ccc120
0000000142cf2360  488b4c2448           mov      rcx, qword ptr [rsp + 0x48]
0000000142cf2365  e896bbfbff           call     0x142cadf00
0000000142cf236a  488b4c2440           mov      rcx, qword ptr [rsp + 0x40]
0000000142cf236f  e88cbbfbff           call     0x142cadf00
0000000142cf2374  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
0000000142cf2379  4c8d5c2470           lea      r11, [rsp + 0x70]
0000000142cf237e  498b5b30             mov      rbx, qword ptr [r11 + 0x30]
0000000142cf2382  498b6b38             mov      rbp, qword ptr [r11 + 0x38]
0000000142cf2386  498b7340             mov      rsi, qword ptr [r11 + 0x40]
0000000142cf238a  498be3               mov      rsp, r11
0000000142cf238d  415f                 pop      r15
0000000142cf238f  415e                 pop      r14
0000000142cf2391  415d                 pop      r13
0000000142cf2393  415c                 pop      r12
0000000142cf2395  5f                   pop      rdi
0000000142cf2396  c3                   ret      
