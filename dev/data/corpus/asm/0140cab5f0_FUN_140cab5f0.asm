; 0x140cab5f0..0x140cab86a linear .pdata disassembly
0000000140cab5f0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cab5f5  48896c2410           mov      qword ptr [rsp + 0x10], rbp
0000000140cab5fa  4889742418           mov      qword ptr [rsp + 0x18], rsi
0000000140cab5ff  57                   push     rdi
0000000140cab600  4156                 push     r14
0000000140cab602  4157                 push     r15
0000000140cab604  4883ec50             sub      rsp, 0x50
0000000140cab608  448b8114040000       mov      r8d, dword ptr [rcx + 0x414]
0000000140cab60f  33f6                 xor      esi, esi
0000000140cab611  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000140cab616  488bea               mov      rbp, rdx
0000000140cab619  488d9114040000       lea      rdx, [rcx + 0x414]
0000000140cab620  458bf1               mov      r14d, r9d
0000000140cab623  0f28f2               movaps   xmm6, xmm2
0000000140cab626  488bf9               mov      rdi, rcx
0000000140cab629  4585c0               test     r8d, r8d
0000000140cab62c  0f8e07010000         jle      0x140cab739
0000000140cab632  8b8110040000         mov      eax, dword ptr [rcx + 0x410]
0000000140cab638  85c0                 test     eax, eax
0000000140cab63a  7911                 jns      0x140cab64d
0000000140cab63c  8b8900040000         mov      ecx, dword ptr [rcx + 0x400]
0000000140cab642  443bc1               cmp      r8d, ecx
0000000140cab645  7d04                 jge      0x140cab64b
0000000140cab647  8bde                 mov      ebx, esi
0000000140cab649  eb0c                 jmp      0x140cab657
0000000140cab64b  03c1                 add      eax, ecx
0000000140cab64d  4863d8               movsxd   rbx, eax
0000000140cab650  48c1e304             shl      rbx, 4
0000000140cab654  4803df               add      rbx, rdi
0000000140cab657  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cab65a  394308               cmp      dword ptr [rbx + 8], eax
0000000140cab65d  721c                 jb       0x140cab67b
0000000140cab65f  4038b7682c0100       cmp      byte ptr [rdi + 0x12c68], sil
0000000140cab666  7413                 je       0x140cab67b
0000000140cab668  488bd5               mov      rdx, rbp
0000000140cab66b  488bcf               mov      rcx, rdi
0000000140cab66e  e82d0d0000           call     0x140cac3a0
0000000140cab673  85c0                 test     eax, eax
0000000140cab675  0f84cc010000         je       0x140cab847
0000000140cab67b  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cab67e  394308               cmp      dword ptr [rbx + 8], eax
0000000140cab681  755c                 jne      0x140cab6df
0000000140cab683  4881c720040000       add      rdi, 0x420
0000000140cab68a  39b7141c0100         cmp      dword ptr [rdi + 0x11c14], esi
0000000140cab690  7411                 je       0x140cab6a3
0000000140cab692  486387101c0100       movsxd   rax, dword ptr [rdi + 0x11c10]
0000000140cab699  4869f070040000       imul     rsi, rax, 0x470
0000000140cab6a0  4803f7               add      rsi, rdi
0000000140cab6a3  8b460c               mov      eax, dword ptr [rsi + 0xc]
0000000140cab6a6  39450c               cmp      dword ptr [rbp + 0xc], eax
0000000140cab6a9  727d                 jb       0x140cab728
0000000140cab6ab  807e4100             cmp      byte ptr [rsi + 0x41], 0
0000000140cab6af  740a                 je       0x140cab6bb
0000000140cab6b1  b807000000           mov      eax, 7
0000000140cab6b6  e98e010000           jmp      0x140cab849
0000000140cab6bb  488bd5               mov      rdx, rbp
0000000140cab6be  488bce               mov      rcx, rsi
0000000140cab6c1  e8aa779aff           call     0x140652e70
0000000140cab6c6  c6464100             mov      byte ptr [rsi + 0x41], 0
0000000140cab6ca  4584f6               test     r14b, r14b
0000000140cab6cd  0f8974010000         jns      0x140cab847
0000000140cab6d3  838e6004000007       or       dword ptr [rsi + 0x460], 7
0000000140cab6da  e968010000           jmp      0x140cab847
0000000140cab6df  720a                 jb       0x140cab6eb
0000000140cab6e1  b802000000           mov      eax, 2
0000000140cab6e6  e95e010000           jmp      0x140cab849
0000000140cab6eb  660f2f33             comisd   xmm6, xmmword ptr [rbx]
0000000140cab6ef  770a                 ja       0x140cab6fb
0000000140cab6f1  b804000000           mov      eax, 4
0000000140cab6f6  e94e010000           jmp      0x140cab849
0000000140cab6fb  39b734200100         cmp      dword ptr [rdi + 0x12034], esi
0000000140cab701  488d9720040000       lea      rdx, [rdi + 0x420]
0000000140cab708  7505                 jne      0x140cab70f
0000000140cab70a  488bce               mov      rcx, rsi
0000000140cab70d  eb11                 jmp      0x140cab720
0000000140cab70f  486382101c0100       movsxd   rax, dword ptr [rdx + 0x11c10]
0000000140cab716  4869c870040000       imul     rcx, rax, 0x470
0000000140cab71d  4803ca               add      rcx, rdx
0000000140cab720  8b450c               mov      eax, dword ptr [rbp + 0xc]
0000000140cab723  39410c               cmp      dword ptr [rcx + 0xc], eax
0000000140cab726  760a                 jbe      0x140cab732
0000000140cab728  b803000000           mov      eax, 3
0000000140cab72d  e917010000           jmp      0x140cab849
0000000140cab732  488d9714040000       lea      rdx, [rdi + 0x414]
0000000140cab739  41f6c620             test     r14b, 0x20
0000000140cab73d  0f8591000000         jne      0x140cab7d4
0000000140cab743  8b8f00040000         mov      ecx, dword ptr [rdi + 0x400]
0000000140cab749  8b8714040000         mov      eax, dword ptr [rdi + 0x414]
0000000140cab74f  3bc1                 cmp      eax, ecx
0000000140cab751  7d04                 jge      0x140cab757
0000000140cab753  ffc0                 inc      eax
0000000140cab755  8902                 mov      dword ptr [rdx], eax
0000000140cab757  ff8710040000         inc      dword ptr [rdi + 0x410]
0000000140cab75d  8b8710040000         mov      eax, dword ptr [rdi + 0x410]
0000000140cab763  3bc1                 cmp      eax, ecx
0000000140cab765  7c08                 jl       0x140cab76f
0000000140cab767  89b710040000         mov      dword ptr [rdi + 0x410], esi
0000000140cab76d  8bc6                 mov      eax, esi
0000000140cab76f  4863c8               movsxd   rcx, eax
0000000140cab772  4803c9               add      rcx, rcx
0000000140cab775  f20f1134cf           movsd    qword ptr [rdi + rcx*8], xmm6
0000000140cab77a  8b4508               mov      eax, dword ptr [rbp + 8]
0000000140cab77d  8944cf08             mov      dword ptr [rdi + rcx*8 + 8], eax
0000000140cab781  8b8f20200100         mov      ecx, dword ptr [rdi + 0x12020]
0000000140cab787  8b8734200100         mov      eax, dword ptr [rdi + 0x12034]
0000000140cab78d  3bc1                 cmp      eax, ecx
0000000140cab78f  7d08                 jge      0x140cab799
0000000140cab791  ffc0                 inc      eax
0000000140cab793  898734200100         mov      dword ptr [rdi + 0x12034], eax
0000000140cab799  ff8730200100         inc      dword ptr [rdi + 0x12030]
0000000140cab79f  8b8730200100         mov      eax, dword ptr [rdi + 0x12030]
0000000140cab7a5  3bc1                 cmp      eax, ecx
0000000140cab7a7  7c08                 jl       0x140cab7b1
0000000140cab7a9  89b730200100         mov      dword ptr [rdi + 0x12030], esi
0000000140cab7af  8bc6                 mov      eax, esi
0000000140cab7b1  4898                 cdqe     
0000000140cab7b3  488d8f20040000       lea      rcx, [rdi + 0x420]
0000000140cab7ba  4869d870040000       imul     rbx, rax, 0x470
0000000140cab7c1  488bd5               mov      rdx, rbp
0000000140cab7c4  4803cb               add      rcx, rbx
0000000140cab7c7  e8a4769aff           call     0x140652e70
0000000140cab7cc  4088b43b61040000     mov      byte ptr [rbx + rdi + 0x461], sil
0000000140cab7d4  8b8f402c0100         mov      ecx, dword ptr [rdi + 0x12c40]
0000000140cab7da  8b87542c0100         mov      eax, dword ptr [rdi + 0x12c54]
0000000140cab7e0  3bc1                 cmp      eax, ecx
0000000140cab7e2  7d08                 jge      0x140cab7ec
0000000140cab7e4  ffc0                 inc      eax
0000000140cab7e6  8987542c0100         mov      dword ptr [rdi + 0x12c54], eax
0000000140cab7ec  ff87502c0100         inc      dword ptr [rdi + 0x12c50]
0000000140cab7f2  8b87502c0100         mov      eax, dword ptr [rdi + 0x12c50]
0000000140cab7f8  3bc1                 cmp      eax, ecx
0000000140cab7fa  7c08                 jl       0x140cab804
0000000140cab7fc  89b7502c0100         mov      dword ptr [rdi + 0x12c50], esi
0000000140cab802  8bc6                 mov      eax, esi
0000000140cab804  4898                 cdqe     
0000000140cab806  488d542420           lea      rdx, [rsp + 0x20]
0000000140cab80b  488bcd               mov      rcx, rbp
0000000140cab80e  488d1c40             lea      rbx, [rax + rax*2]
0000000140cab812  4803db               add      rbx, rbx
0000000140cab815  e866e9feff           call     0x140c9a180
0000000140cab81a  0f28442430           movaps   xmm0, xmmword ptr [rsp + 0x30]
0000000140cab81f  0f1184df40200100     movups   xmmword ptr [rdi + rbx*8 + 0x12040], xmm0
0000000140cab827  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000140cab82c  0f118cdf50200100     movups   xmmword ptr [rdi + rbx*8 + 0x12050], xmm1
0000000140cab834  f20f11b4df60200100   movsd    qword ptr [rdi + rbx*8 + 0x12060], xmm6
0000000140cab83d  8b450c               mov      eax, dword ptr [rbp + 0xc]
0000000140cab840  8984df68200100       mov      dword ptr [rdi + rbx*8 + 0x12068], eax
0000000140cab847  33c0                 xor      eax, eax
0000000140cab849  488b5c2470           mov      rbx, qword ptr [rsp + 0x70]
0000000140cab84e  488b6c2478           mov      rbp, qword ptr [rsp + 0x78]
0000000140cab853  488bb42480000000     mov      rsi, qword ptr [rsp + 0x80]
0000000140cab85b  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000140cab860  4883c450             add      rsp, 0x50
0000000140cab864  415f                 pop      r15
0000000140cab866  415e                 pop      r14
0000000140cab868  5f                   pop      rdi
0000000140cab869  c3                   ret      
