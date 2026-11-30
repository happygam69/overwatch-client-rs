; 0x14203fe30..0x14203fec7 linear .pdata disassembly
000000014203fe30  48896c2418           mov      qword ptr [rsp + 0x18], rbp
000000014203fe35  57                   push     rdi
000000014203fe36  4883ec20             sub      rsp, 0x20
000000014203fe3a  4863a930010000       movsxd   rbp, dword ptr [rcx + 0x130]
000000014203fe41  488bf9               mov      rdi, rcx
000000014203fe44  4885ed               test     rbp, rbp
000000014203fe47  7e69                 jle      0x14203feb2
000000014203fe49  48895c2430           mov      qword ptr [rsp + 0x30], rbx
000000014203fe4e  33db                 xor      ebx, ebx
000000014203fe50  4889742438           mov      qword ptr [rsp + 0x38], rsi
000000014203fe55  6666660f1f840000000000 nop      word ptr [rax + rax]
000000014203fe60  488b8728010000       mov      rax, qword ptr [rdi + 0x128]
000000014203fe67  f30f108fec060000     movss    xmm1, dword ptr [rdi + 0x6ec]
000000014203fe6f  488b34d8             mov      rsi, qword ptr [rax + rbx*8]
000000014203fe73  488bce               mov      rcx, rsi
000000014203fe76  e81548fcff           call     0x142004690
000000014203fe7b  83f801               cmp      eax, 1
000000014203fe7e  750b                 jne      0x14203fe8b
000000014203fe80  488bd6               mov      rdx, rsi
000000014203fe83  488bcf               mov      rcx, rdi
000000014203fe86  e875c8ffff           call     0x14203c700
000000014203fe8b  48ffc3               inc      rbx
000000014203fe8e  483bdd               cmp      rbx, rbp
000000014203fe91  7ccd                 jl       0x14203fe60
000000014203fe93  488b742438           mov      rsi, qword ptr [rsp + 0x38]
000000014203fe98  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
000000014203fe9d  c7873001000000000000 mov      dword ptr [rdi + 0x130], 0
000000014203fea7  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
000000014203feac  4883c420             add      rsp, 0x20
000000014203feb0  5f                   pop      rdi
000000014203feb1  c3                   ret      
000000014203feb2  488b6c2440           mov      rbp, qword ptr [rsp + 0x40]
000000014203feb7  c7813001000000000000 mov      dword ptr [rcx + 0x130], 0
000000014203fec1  4883c420             add      rsp, 0x20
000000014203fec5  5f                   pop      rdi
000000014203fec6  c3                   ret      
