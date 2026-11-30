; 0x140cb7610..0x140cb76f8 linear .pdata disassembly
0000000140cb7610  4885d2               test     rdx, rdx
0000000140cb7613  0f84de000000         je       0x140cb76f7
0000000140cb7619  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140cb761e  57                   push     rdi
0000000140cb761f  4883ec50             sub      rsp, 0x50
0000000140cb7623  488bda               mov      rbx, rdx
0000000140cb7626  488bf9               mov      rdi, rcx
0000000140cb7629  8b5230               mov      edx, dword ptr [rdx + 0x30]
0000000140cb762c  3b15b60a4d03         cmp      edx, dword ptr [rip + 0x34d0ab6]
0000000140cb7632  0f84aa000000         je       0x140cb76e2
0000000140cb7638  8bc2                 mov      eax, edx
0000000140cb763a  25ffffff1f           and      eax, 0x1fffffff
0000000140cb763f  3dffffff1f           cmp      eax, 0x1fffffff
0000000140cb7644  0f8498000000         je       0x140cb76e2
0000000140cb764a  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000140cb764f  3b9120150000         cmp      edx, dword ptr [rcx + 0x1520]
0000000140cb7655  756f                 jne      0x140cb76c6
0000000140cb7657  8b8124150000         mov      eax, dword ptr [rcx + 0x1524]
0000000140cb765d  394334               cmp      dword ptr [rbx + 0x34], eax
0000000140cb7660  7564                 jne      0x140cb76c6
0000000140cb7662  488d542430           lea      rdx, [rsp + 0x30]
0000000140cb7667  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cb766c  4881c1d0100000       add      rcx, 0x10d0
0000000140cb7673  e8f86ffeff           call     0x140c9e670
0000000140cb7678  488b8fd81a0000       mov      rcx, qword ptr [rdi + 0x1ad8]
0000000140cb767f  e83c580002           call     0x142cbcec0
0000000140cb7684  4c8d87d0100000       lea      r8, [rdi + 0x10d0]
0000000140cb768b  488bcf               mov      rcx, rdi
0000000140cb768e  488d542420           lea      rdx, [rsp + 0x20]
0000000140cb7693  0f28f0               movaps   xmm6, xmm0
0000000140cb7696  e815fffeff           call     0x140ca75b0
0000000140cb769b  0f5c742420           subps    xmm6, xmmword ptr [rsp + 0x20]
0000000140cb76a0  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cb76a5  32c0                 xor      al, al
0000000140cb76a7  0f5cc6               subps    xmm0, xmm6
0000000140cb76aa  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cb76af  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cb76b3  884343               mov      byte ptr [rbx + 0x43], al
0000000140cb76b6  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cb76bb  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140cb76c0  4883c450             add      rsp, 0x50
0000000140cb76c4  5f                   pop      rdi
0000000140cb76c5  c3                   ret      
0000000140cb76c6  0f57c0               xorps    xmm0, xmm0
0000000140cb76c9  b001                 mov      al, 1
0000000140cb76cb  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cb76cf  884343               mov      byte ptr [rbx + 0x43], al
0000000140cb76d2  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140cb76d7  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140cb76dc  4883c450             add      rsp, 0x50
0000000140cb76e0  5f                   pop      rdi
0000000140cb76e1  c3                   ret      
0000000140cb76e2  0f57c0               xorps    xmm0, xmm0
0000000140cb76e5  0f114320             movups   xmmword ptr [rbx + 0x20], xmm0
0000000140cb76e9  c6434300             mov      byte ptr [rbx + 0x43], 0
0000000140cb76ed  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140cb76f2  4883c450             add      rsp, 0x50
0000000140cb76f6  5f                   pop      rdi
0000000140cb76f7  c3                   ret      
