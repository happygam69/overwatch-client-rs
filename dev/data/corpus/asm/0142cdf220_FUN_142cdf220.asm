; 0x142cdf220..0x142cdf342 linear .pdata disassembly
0000000142cdf220  488bc4               mov      rax, rsp
0000000142cdf223  53                   push     rbx
0000000142cdf224  4883ec60             sub      rsp, 0x60
0000000142cdf228  0f2970d8             movaps   xmmword ptr [rax - 0x28], xmm6
0000000142cdf22c  0f28f1               movaps   xmm6, xmm1
0000000142cdf22f  48897010             mov      qword ptr [rax + 0x10], rsi
0000000142cdf233  48637124             movsxd   rsi, dword ptr [rcx + 0x24]
0000000142cdf237  4c8978e8             mov      qword ptr [rax - 0x18], r15
0000000142cdf23b  4c8bf9               mov      r15, rcx
0000000142cdf23e  4885f6               test     rsi, rsi
0000000142cdf241  0f8eb9000000         jle      0x142cdf300
0000000142cdf247  48896808             mov      qword ptr [rax + 8], rbp
0000000142cdf24b  48897818             mov      qword ptr [rax + 0x18], rdi
0000000142cdf24f  4c896020             mov      qword ptr [rax + 0x20], r12
0000000142cdf253  4533e4               xor      r12d, r12d
0000000142cdf256  418bfc               mov      edi, r12d
0000000142cdf259  4c8970f0             mov      qword ptr [rax - 0x10], r14
0000000142cdf25d  0f1f00               nop      dword ptr [rax]
0000000142cdf260  498b6f18             mov      rbp, qword ptr [r15 + 0x18]
0000000142cdf264  488b5c2f34           mov      rbx, qword ptr [rdi + rbp + 0x34]
0000000142cdf269  488bcb               mov      rcx, rbx
0000000142cdf26c  e8af56fdff           call     0x142cb4920
0000000142cdf271  440fb6f0             movzx    r14d, al
0000000142cdf275  3c02                 cmp      al, 2
0000000142cdf277  745f                 je       0x142cdf2d8
0000000142cdf279  0f280580572a00       movaps   xmm0, xmmword ptr [rip + 0x2a5780]
0000000142cdf280  4c8d442420           lea      r8, [rsp + 0x20]
0000000142cdf285  488d542430           lea      rdx, [rsp + 0x30]
0000000142cdf28a  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cdf28f  488bcb               mov      rcx, rbx
0000000142cdf292  0f29442430           movaps   xmmword ptr [rsp + 0x30], xmm0
0000000142cdf297  e8445efdff           call     0x142cb50e0
0000000142cdf29c  4584f6               test     r14b, r14b
0000000142cdf29f  7537                 jne      0x142cdf2d8
0000000142cdf2a1  488bcb               mov      rcx, rbx
0000000142cdf2a4  4489642f20           mov      dword ptr [rdi + rbp + 0x20], r12d
0000000142cdf2a9  e8124efdff           call     0x142cb40c0
0000000142cdf2ae  488bcb               mov      rcx, rbx
0000000142cdf2b1  f30f11442f24         movss    dword ptr [rdi + rbp + 0x24], xmm0
0000000142cdf2b7  e8c449fdff           call     0x142cb3c80
0000000142cdf2bc  0f28ce               movaps   xmm1, xmm6
0000000142cdf2bf  f30f11442f28         movss    dword ptr [rdi + rbp + 0x28], xmm0
0000000142cdf2c5  488bcb               mov      rcx, rbx
0000000142cdf2c8  e8e35efdff           call     0x142cb51b0
0000000142cdf2cd  0f28ce               movaps   xmm1, xmm6
0000000142cdf2d0  488bcb               mov      rcx, rbx
0000000142cdf2d3  e8085bfdff           call     0x142cb4de0
0000000142cdf2d8  4883c740             add      rdi, 0x40
0000000142cdf2dc  4883ee01             sub      rsi, 1
0000000142cdf2e0  0f857affffff         jne      0x142cdf260
0000000142cdf2e6  4c8b742458           mov      r14, qword ptr [rsp + 0x58]
0000000142cdf2eb  4c8ba42488000000     mov      r12, qword ptr [rsp + 0x88]
0000000142cdf2f3  488bbc2480000000     mov      rdi, qword ptr [rsp + 0x80]
0000000142cdf2fb  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000142cdf300  498b9f40010000       mov      rbx, qword ptr [r15 + 0x140]
0000000142cdf307  4c8b7c2450           mov      r15, qword ptr [rsp + 0x50]
0000000142cdf30c  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000142cdf311  4885db               test     rbx, rbx
0000000142cdf314  7421                 je       0x142cdf337
0000000142cdf316  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cdf320  0f28ce               movaps   xmm1, xmm6
0000000142cdf323  488bcb               mov      rcx, rbx
0000000142cdf326  e8f5feffff           call     0x142cdf220
0000000142cdf32b  488b9b50010000       mov      rbx, qword ptr [rbx + 0x150]
0000000142cdf332  4885db               test     rbx, rbx
0000000142cdf335  75e9                 jne      0x142cdf320
0000000142cdf337  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cdf33c  4883c460             add      rsp, 0x60
0000000142cdf340  5b                   pop      rbx
0000000142cdf341  c3                   ret      
