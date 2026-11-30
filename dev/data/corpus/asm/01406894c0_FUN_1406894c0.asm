; 0x1406894c0..0x140689557 linear .pdata disassembly
00000001406894c0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001406894c5  57                   push     rdi
00000001406894c6  4883ec20             sub      rsp, 0x20
00000001406894ca  488b19               mov      rbx, qword ptr [rcx]
00000001406894cd  488bf9               mov      rdi, rcx
00000001406894d0  4885db               test     rbx, rbx
00000001406894d3  7472                 je       0x140689547
00000001406894d5  48634108             movsxd   rax, dword ptr [rcx + 8]
00000001406894d9  4889742430           mov      qword ptr [rsp + 0x30], rsi
00000001406894de  488d3440             lea      rsi, [rax + rax*2]
00000001406894e2  48c1e604             shl      rsi, 4
00000001406894e6  4803f3               add      rsi, rbx
00000001406894e9  483bde               cmp      rbx, rsi
00000001406894ec  7415                 je       0x140689503
00000001406894ee  6690                 nop      
00000001406894f0  488b03               mov      rax, qword ptr [rbx]
00000001406894f3  33d2                 xor      edx, edx
00000001406894f5  488bcb               mov      rcx, rbx
00000001406894f8  ff10                 call     qword ptr [rax]
00000001406894fa  4883c330             add      rbx, 0x30
00000001406894fe  483bde               cmp      rbx, rsi
0000000140689501  75ed                 jne      0x1406894f0
0000000140689503  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140689507  488b742430           mov      rsi, qword ptr [rsp + 0x30]
000000014068950c  7c29                 jl       0x140689537
000000014068950e  488b17               mov      rdx, qword ptr [rdi]
0000000140689511  488d0d00883703       lea      rcx, [rip + 0x3378800]
0000000140689518  e873eceeff           call     0x140578190
000000014068951d  33c0                 xor      eax, eax
000000014068951f  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
0000000140689526  488907               mov      qword ptr [rdi], rax
0000000140689529  894708               mov      dword ptr [rdi + 8], eax
000000014068952c  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140689531  4883c420             add      rsp, 0x20
0000000140689535  5f                   pop      rdi
0000000140689536  c3                   ret      
0000000140689537  33c0                 xor      eax, eax
0000000140689539  894708               mov      dword ptr [rdi + 8], eax
000000014068953c  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
0000000140689541  4883c420             add      rsp, 0x20
0000000140689545  5f                   pop      rdi
0000000140689546  c3                   ret      
0000000140689547  488b5c2438           mov      rbx, qword ptr [rsp + 0x38]
000000014068954c  33c0                 xor      eax, eax
000000014068954e  894108               mov      dword ptr [rcx + 8], eax
0000000140689551  4883c420             add      rsp, 0x20
0000000140689555  5f                   pop      rdi
0000000140689556  c3                   ret      
