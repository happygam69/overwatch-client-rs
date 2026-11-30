; 0x14204ef20..0x14204efbf linear .pdata disassembly
000000014204ef20  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204ef25  57                   push     rdi
000000014204ef26  4883ec20             sub      rsp, 0x20
000000014204ef2a  488b4120             mov      rax, qword ptr [rcx + 0x20]
000000014204ef2e  488bda               mov      rbx, rdx
000000014204ef31  488bf9               mov      rdi, rcx
000000014204ef34  f30f108080000000     movss    xmm0, dword ptr [rax + 0x80]
000000014204ef3c  0f2e02               ucomiss  xmm0, dword ptr [rdx]
000000014204ef3f  751c                 jne      0x14204ef5d
000000014204ef41  f30f108084000000     movss    xmm0, dword ptr [rax + 0x84]
000000014204ef49  0f2e4204             ucomiss  xmm0, dword ptr [rdx + 4]
000000014204ef4d  750e                 jne      0x14204ef5d
000000014204ef4f  f30f108088000000     movss    xmm0, dword ptr [rax + 0x88]
000000014204ef57  0f2e4208             ucomiss  xmm0, dword ptr [rdx + 8]
000000014204ef5b  7457                 je       0x14204efb4
000000014204ef5d  e88e440000           call     0x1420533f0
000000014204ef62  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204ef66  f30f101576bbf200     movss    xmm2, dword ptr [rip + 0xf2bb76]
000000014204ef6e  f30f5c573c           subss    xmm2, dword ptr [rdi + 0x3c]
000000014204ef73  0f28ca               movaps   xmm1, xmm2
000000014204ef76  0f28c2               movaps   xmm0, xmm2
000000014204ef79  f30f594b04           mulss    xmm1, dword ptr [rbx + 4]
000000014204ef7e  f30f594308           mulss    xmm0, dword ptr [rbx + 8]
000000014204ef83  f30f5913             mulss    xmm2, dword ptr [rbx]
000000014204ef87  f30f118884000000     movss    dword ptr [rax + 0x84], xmm1
000000014204ef8f  f30f118088000000     movss    dword ptr [rax + 0x88], xmm0
000000014204ef97  f30f119080000000     movss    dword ptr [rax + 0x80], xmm2
000000014204ef9f  834f3401             or       dword ptr [rdi + 0x34], 1
000000014204efa3  8b03                 mov      eax, dword ptr [rbx]
000000014204efa5  894750               mov      dword ptr [rdi + 0x50], eax
000000014204efa8  8b4304               mov      eax, dword ptr [rbx + 4]
000000014204efab  894754               mov      dword ptr [rdi + 0x54], eax
000000014204efae  8b4308               mov      eax, dword ptr [rbx + 8]
000000014204efb1  894758               mov      dword ptr [rdi + 0x58], eax
000000014204efb4  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014204efb9  4883c420             add      rsp, 0x20
000000014204efbd  5f                   pop      rdi
000000014204efbe  c3                   ret      
