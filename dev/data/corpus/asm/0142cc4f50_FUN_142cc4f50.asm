; 0x142cc4f50..0x142cc5396 linear .pdata disassembly
0000000142cc4f50  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000142cc4f55  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000142cc4f5a  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000142cc4f5f  57                   push     rdi
0000000142cc4f60  4154                 push     r12
0000000142cc4f62  4155                 push     r13
0000000142cc4f64  4156                 push     r14
0000000142cc4f66  4157                 push     r15
0000000142cc4f68  4883ec50             sub      rsp, 0x50
0000000142cc4f6c  44894114             mov      dword ptr [rcx + 0x14], r8d
0000000142cc4f70  488d5951             lea      rbx, [rcx + 0x51]
0000000142cc4f74  44894920             mov      dword ptr [rcx + 0x20], r9d
0000000142cc4f78  488bf2               mov      rsi, rdx
0000000142cc4f7b  4c8b92b8020000       mov      r10, qword ptr [rdx + 0x2b8]
0000000142cc4f82  488bf9               mov      rdi, rcx
0000000142cc4f85  4963c0               movsxd   rax, r8d
0000000142cc4f88  0f29742440           movaps   xmmword ptr [rsp + 0x40], xmm6
0000000142cc4f8d  0f297c2430           movaps   xmmword ptr [rsp + 0x30], xmm7
0000000142cc4f92  4c8d3440             lea      r14, [rax + rax*2]
0000000142cc4f96  4963c1               movsxd   rax, r9d
0000000142cc4f99  49c1e606             shl      r14, 6
0000000142cc4f9d  4d03f2               add      r14, r10
0000000142cc4fa0  488d2c40             lea      rbp, [rax + rax*2]
0000000142cc4fa4  48c1e506             shl      rbp, 6
0000000142cc4fa8  450fb66620           movzx    r12d, byte ptr [r14 + 0x20]
0000000142cc4fad  4903ea               add      rbp, r10
0000000142cc4fb0  440fb66d20           movzx    r13d, byte ptr [rbp + 0x20]
0000000142cc4fb5  c60301               mov      byte ptr [rbx], 1
0000000142cc4fb8  c6415200             mov      byte ptr [rcx + 0x52], 0
0000000142cc4fbc  4180beb100000000     cmp      byte ptr [r14 + 0xb1], 0
0000000142cc4fc4  750c                 jne      0x142cc4fd2
0000000142cc4fc6  80bdb100000000       cmp      byte ptr [rbp + 0xb1], 0
0000000142cc4fcd  4c8bfb               mov      r15, rbx
0000000142cc4fd0  7407                 je       0x142cc4fd9
0000000142cc4fd2  c60300               mov      byte ptr [rbx], 0
0000000142cc4fd5  4c8d7951             lea      r15, [rcx + 0x51]
0000000142cc4fd9  33c0                 xor      eax, eax
0000000142cc4fdb  48894130             mov      qword ptr [rcx + 0x30], rax
0000000142cc4fdf  894138               mov      dword ptr [rcx + 0x38], eax
0000000142cc4fe2  f30f104564           movss    xmm0, dword ptr [rbp + 0x64]
0000000142cc4fe7  f3410f594664         mulss    xmm0, dword ptr [r14 + 0x64]
0000000142cc4fed  f30f51c0             sqrtss   xmm0, xmm0
0000000142cc4ff1  f30f114140           movss    dword ptr [rcx + 0x40], xmm0
0000000142cc4ff6  0f57c0               xorps    xmm0, xmm0
0000000142cc4ff9  f30f104d68           movss    xmm1, dword ptr [rbp + 0x68]
0000000142cc4ffe  f3410f584e68         addss    xmm1, dword ptr [r14 + 0x68]
0000000142cc5004  0f2fc8               comiss   xmm1, xmm0
0000000142cc5007  720b                 jb       0x142cc5014
0000000142cc5009  0f28c1               movaps   xmm0, xmm1
0000000142cc500c  f30f5d05d05a2b00     minss    xmm0, dword ptr [rip + 0x2b5ad0]
0000000142cc5014  f30f114144           movss    dword ptr [rcx + 0x44], xmm0
0000000142cc5019  0f57ff               xorps    xmm7, xmm7
0000000142cc501c  f30f10456c           movss    xmm0, dword ptr [rbp + 0x6c]
0000000142cc5021  488bcd               mov      rcx, rbp
0000000142cc5024  f3410f59466c         mulss    xmm0, dword ptr [r14 + 0x6c]
0000000142cc502a  f30f51f8             sqrtss   xmm7, xmm0
0000000142cc502e  e8fd3affff           call     0x142cb8b30
0000000142cc5033  488bd6               mov      rdx, rsi
0000000142cc5036  498bce               mov      rcx, r14
0000000142cc5039  0f28f0               movaps   xmm6, xmm0
0000000142cc503c  e8ef3affff           call     0x142cb8b30
0000000142cc5041  f30f5fc6             maxss    xmm0, xmm6
0000000142cc5045  41b902000000         mov      r9d, 2
0000000142cc504b  0f28742440           movaps   xmm6, xmmword ptr [rsp + 0x40]
0000000142cc5050  4c8d15a9592b00       lea      r10, [rip + 0x2b59a9]
0000000142cc5057  f30f59c7             mulss    xmm0, xmm7
0000000142cc505b  0f287c2430           movaps   xmm7, xmmword ptr [rsp + 0x30]
0000000142cc5060  f30f114748           movss    dword ptr [rdi + 0x48], xmm0
0000000142cc5065  410fb686b0000000     movzx    eax, byte ptr [r14 + 0xb0]
0000000142cc506d  0fb68db0000000       movzx    ecx, byte ptr [rbp + 0xb0]
0000000142cc5074  c7474cffffffff       mov      dword ptr [rdi + 0x4c], 0xffffffff
0000000142cc507b  413ac1               cmp      al, r9b
0000000142cc507e  0f84e4000000         je       0x142cc5168
0000000142cc5084  498bdf               mov      rbx, r15
0000000142cc5087  413ac9               cmp      cl, r9b
0000000142cc508a  0f84d8000000         je       0x142cc5168
0000000142cc5090  49634650             movsxd   rax, dword ptr [r14 + 0x50]
0000000142cc5094  488b9688020000       mov      rdx, qword ptr [rsi + 0x288]
0000000142cc509b  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cc50a2  48634550             movsxd   rax, dword ptr [rbp + 0x50]
0000000142cc50a6  440fb68411ae010000   movzx    r8d, byte ptr [rcx + rdx + 0x1ae]
0000000142cc50af  4869c8c0010000       imul     rcx, rax, 0x1c0
0000000142cc50b6  80bc11ae01000000     cmp      byte ptr [rcx + rdx + 0x1ae], 0
0000000142cc50be  7509                 jne      0x142cc50c9
0000000142cc50c0  4584c0               test     r8b, r8b
0000000142cc50c3  0f84a2000000         je       0x142cc516b
0000000142cc50c9  8b869c040000         mov      eax, dword ptr [rsi + 0x49c]
0000000142cc50cf  89474c               mov      dword ptr [rdi + 0x4c], eax
0000000142cc50d2  8b8e98040000         mov      ecx, dword ptr [rsi + 0x498]
0000000142cc50d8  398e9c040000         cmp      dword ptr [rsi + 0x49c], ecx
0000000142cc50de  756c                 jne      0x142cc514c
0000000142cc50e0  8bc1                 mov      eax, ecx
0000000142cc50e2  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000142cc50e7  d1f8                 sar      eax, 1
0000000142cc50e9  4d8bc2               mov      r8, r10
0000000142cc50ec  03c8                 add      ecx, eax
0000000142cc50ee  ba10000000           mov      edx, 0x10
0000000142cc50f3  413bc9               cmp      ecx, r9d
0000000142cc50f6  410f4cc9             cmovl    ecx, r9d
0000000142cc50fa  4533c9               xor      r9d, r9d
0000000142cc50fd  898e98040000         mov      dword ptr [rsi + 0x498], ecx
0000000142cc5103  8d0c8d00000000       lea      ecx, [rcx*4]
0000000142cc510a  e8d18dfeff           call     0x142cadee0
0000000142cc510f  4c63869c040000       movsxd   r8, dword ptr [rsi + 0x49c]
0000000142cc5116  488bc8               mov      rcx, rax
0000000142cc5119  488b9690040000       mov      rdx, qword ptr [rsi + 0x490]
0000000142cc5120  488bd8               mov      rbx, rax
0000000142cc5123  49c1e002             shl      r8, 2
0000000142cc5127  e884912300           call     0x142efe2b0
0000000142cc512c  488b8e90040000       mov      rcx, qword ptr [rsi + 0x490]
0000000142cc5133  e8c88dfeff           call     0x142cadf00
0000000142cc5138  4c8d15c1582b00       lea      r10, [rip + 0x2b58c1]
0000000142cc513f  48899e90040000       mov      qword ptr [rsi + 0x490], rbx
0000000142cc5146  41b902000000         mov      r9d, 2
0000000142cc514c  4863969c040000       movsxd   rdx, dword ptr [rsi + 0x49c]
0000000142cc5153  8b470c               mov      eax, dword ptr [rdi + 0xc]
0000000142cc5156  488b8e90040000       mov      rcx, qword ptr [rsi + 0x490]
0000000142cc515d  890491               mov      dword ptr [rcx + rdx*4], eax
0000000142cc5160  ff869c040000         inc      dword ptr [rsi + 0x49c]
0000000142cc5166  eb03                 jmp      0x142cc516b
0000000142cc5168  c60300               mov      byte ptr [rbx], 0
0000000142cc516b  418d4424fd           lea      eax, [r12 - 3]
0000000142cc5170  c7470800000000       mov      dword ptr [rdi + 8], 0
0000000142cc5177  48c707ffffffff       mov      qword ptr [rdi], 0xffffffffffffffff
0000000142cc517e  3c01                 cmp      al, 1
0000000142cc5180  763f                 jbe      0x142cc51c1
0000000142cc5182  488d8e60030000       lea      rcx, [rsi + 0x360]
0000000142cc5189  c6475000             mov      byte ptr [rdi + 0x50], 0
0000000142cc518d  e82efcffff           call     0x142cc4dc0
0000000142cc5192  89473c               mov      dword ptr [rdi + 0x3c], eax
0000000142cc5195  83f8ff               cmp      eax, -1
0000000142cc5198  0f842c010000         je       0x142cc52ca
0000000142cc519e  4898                 cdqe     
0000000142cc51a0  450fb6c5             movzx    r8d, r13b
0000000142cc51a4  410fb6d4             movzx    edx, r12b
0000000142cc51a8  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc51ac  488b8660030000       mov      rax, qword ptr [rsi + 0x360]
0000000142cc51b3  488d0cc8             lea      rcx, [rax + rcx*8]
0000000142cc51b7  e8b48a0300           call     0x142cfdc70
0000000142cc51bc  e91b010000           jmp      0x142cc52dc
0000000142cc51c1  488d9e78030000       lea      rbx, [rsi + 0x378]
0000000142cc51c8  c6475001             mov      byte ptr [rdi + 0x50], 1
0000000142cc51cc  837b14ff             cmp      dword ptr [rbx + 0x14], -1
0000000142cc51d0  0f85c0000000         jne      0x142cc5296
0000000142cc51d6  8b4b0c               mov      ecx, dword ptr [rbx + 0xc]
0000000142cc51d9  4d8bc2               mov      r8, r10
0000000142cc51dc  8bc1                 mov      eax, ecx
0000000142cc51de  4c89542420           mov      qword ptr [rsp + 0x20], r10
0000000142cc51e3  99                   cdq      
0000000142cc51e4  2bc2                 sub      eax, edx
0000000142cc51e6  ba10000000           mov      edx, 0x10
0000000142cc51eb  d1f8                 sar      eax, 1
0000000142cc51ed  448d2c08             lea      r13d, [rax + rcx]
0000000142cc51f1  4183fd02             cmp      r13d, 2
0000000142cc51f5  450f4ce9             cmovl    r13d, r9d
0000000142cc51f9  4533c9               xor      r9d, r9d
0000000142cc51fc  418bcd               mov      ecx, r13d
0000000142cc51ff  c1e106               shl      ecx, 6
0000000142cc5202  e8d98cfeff           call     0x142cadee0
0000000142cc5207  4d63c5               movsxd   r8, r13d
0000000142cc520a  33d2                 xor      edx, edx
0000000142cc520c  49c1e006             shl      r8, 6
0000000142cc5210  488bc8               mov      rcx, rax
0000000142cc5213  4c8be0               mov      r12, rax
0000000142cc5216  e835972300           call     0x142efe950
0000000142cc521b  4c63430c             movsxd   r8, dword ptr [rbx + 0xc]
0000000142cc521f  498bcc               mov      rcx, r12
0000000142cc5222  488b13               mov      rdx, qword ptr [rbx]
0000000142cc5225  49c1e006             shl      r8, 6
0000000142cc5229  e882902300           call     0x142efe2b0
0000000142cc522e  48634b0c             movsxd   rcx, dword ptr [rbx + 0xc]
0000000142cc5232  418d45ff             lea      eax, [r13 - 1]
0000000142cc5236  4863d0               movsxd   rdx, eax
0000000142cc5239  4c8bc1               mov      r8, rcx
0000000142cc523c  894b14               mov      dword ptr [rbx + 0x14], ecx
0000000142cc523f  4c8bfb               mov      r15, rbx
0000000142cc5242  483bca               cmp      rcx, rdx
0000000142cc5245  7d2e                 jge      0x142cc5275
0000000142cc5247  498bc0               mov      rax, r8
0000000142cc524a  ffc1                 inc      ecx
0000000142cc524c  48c1e006             shl      rax, 6
0000000142cc5250  4903c4               add      rax, r12
0000000142cc5253  492bd0               sub      rdx, r8
0000000142cc5256  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cc5260  8908                 mov      dword ptr [rax], ecx
0000000142cc5262  488d4040             lea      rax, [rax + 0x40]
0000000142cc5266  ffc1                 inc      ecx
0000000142cc5268  4883ea01             sub      rdx, 1
0000000142cc526c  75f2                 jne      0x142cc5260
0000000142cc526e  4c8dbe78030000       lea      r15, [rsi + 0x378]
0000000142cc5275  4963c5               movsxd   rax, r13d
0000000142cc5278  48c1e006             shl      rax, 6
0000000142cc527c  42c74420c0ffffffff   mov      dword ptr [rax + r12 - 0x40], 0xffffffff
0000000142cc5285  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc5288  e8738cfeff           call     0x142cadf00
0000000142cc528d  4c8923               mov      qword ptr [rbx], r12
0000000142cc5290  44896b0c             mov      dword ptr [rbx + 0xc], r13d
0000000142cc5294  eb03                 jmp      0x142cc5299
0000000142cc5296  4c8bfb               mov      r15, rbx
0000000142cc5299  48635314             movsxd   rdx, dword ptr [rbx + 0x14]
0000000142cc529d  488b0b               mov      rcx, qword ptr [rbx]
0000000142cc52a0  4c8bc2               mov      r8, rdx
0000000142cc52a3  49c1e006             shl      r8, 6
0000000142cc52a7  428b0401             mov      eax, dword ptr [rcx + r8]
0000000142cc52ab  894314               mov      dword ptr [rbx + 0x14], eax
0000000142cc52ae  42891401             mov      dword ptr [rcx + r8], edx
0000000142cc52b2  8d4a01               lea      ecx, [rdx + 1]
0000000142cc52b5  ff4308               inc      dword ptr [rbx + 8]
0000000142cc52b8  394b10               cmp      dword ptr [rbx + 0x10], ecx
0000000142cc52bb  0f4f4b10             cmovg    ecx, dword ptr [rbx + 0x10]
0000000142cc52bf  894b10               mov      dword ptr [rbx + 0x10], ecx
0000000142cc52c2  89573c               mov      dword ptr [rdi + 0x3c], edx
0000000142cc52c5  83faff               cmp      edx, -1
0000000142cc52c8  7507                 jne      0x142cc52d1
0000000142cc52ca  32c0                 xor      al, al
0000000142cc52cc  e9a7000000           jmp      0x142cc5378
0000000142cc52d1  498b0f               mov      rcx, qword ptr [r15]
0000000142cc52d4  4903c8               add      rcx, r8
0000000142cc52d7  e824560300           call     0x142cfa900
0000000142cc52dc  8b470c               mov      eax, dword ptr [rdi + 0xc]
0000000142cc52df  c74718ffffffff       mov      dword ptr [rdi + 0x18], 0xffffffff
0000000142cc52e6  448d0400             lea      r8d, [rax + rax]
0000000142cc52ea  418b4648             mov      eax, dword ptr [r14 + 0x48]
0000000142cc52ee  89471c               mov      dword ptr [rdi + 0x1c], eax
0000000142cc52f1  45894648             mov      dword ptr [r14 + 0x48], r8d
0000000142cc52f5  4863471c             movsxd   rax, dword ptr [rdi + 0x1c]
0000000142cc52f9  83f8ff               cmp      eax, -1
0000000142cc52fc  7424                 je       0x142cc5322
0000000142cc52fe  488bd0               mov      rdx, rax
0000000142cc5301  83e001               and      eax, 1
0000000142cc5304  4883c002             add      rax, 2
0000000142cc5308  48d1fa               sar      rdx, 1
0000000142cc530b  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc530f  486bc258             imul     rax, rdx, 0x58
0000000142cc5313  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cc5317  488b8648030000       mov      rax, qword ptr [rsi + 0x348]
0000000142cc531e  44890401             mov      dword ptr [rcx + rax], r8d
0000000142cc5322  41ff464c             inc      dword ptr [r14 + 0x4c]
0000000142cc5326  8b470c               mov      eax, dword ptr [rdi + 0xc]
0000000142cc5329  c74724ffffffff       mov      dword ptr [rdi + 0x24], 0xffffffff
0000000142cc5330  448d044501000000     lea      r8d, [rax*2 + 1]
0000000142cc5338  8b4548               mov      eax, dword ptr [rbp + 0x48]
0000000142cc533b  894728               mov      dword ptr [rdi + 0x28], eax
0000000142cc533e  44894548             mov      dword ptr [rbp + 0x48], r8d
0000000142cc5342  48634728             movsxd   rax, dword ptr [rdi + 0x28]
0000000142cc5346  83f8ff               cmp      eax, -1
0000000142cc5349  7424                 je       0x142cc536f
0000000142cc534b  488bd0               mov      rdx, rax
0000000142cc534e  83e001               and      eax, 1
0000000142cc5351  4883c002             add      rax, 2
0000000142cc5355  48d1fa               sar      rdx, 1
0000000142cc5358  488d0c40             lea      rcx, [rax + rax*2]
0000000142cc535c  486bc258             imul     rax, rdx, 0x58
0000000142cc5360  488d0c88             lea      rcx, [rax + rcx*4]
0000000142cc5364  488b8648030000       mov      rax, qword ptr [rsi + 0x348]
0000000142cc536b  44890401             mov      dword ptr [rcx + rax], r8d
0000000142cc536f  ff454c               inc      dword ptr [rbp + 0x4c]
0000000142cc5372  b001                 mov      al, 1
0000000142cc5374  66ff4710             inc      word ptr [rdi + 0x10]
0000000142cc5378  4c8d5c2450           lea      r11, [rsp + 0x50]
0000000142cc537d  498b5b38             mov      rbx, qword ptr [r11 + 0x38]
0000000142cc5381  498b6b40             mov      rbp, qword ptr [r11 + 0x40]
0000000142cc5385  498b7348             mov      rsi, qword ptr [r11 + 0x48]
0000000142cc5389  498be3               mov      rsp, r11
0000000142cc538c  415f                 pop      r15
0000000142cc538e  415e                 pop      r14
0000000142cc5390  415d                 pop      r13
0000000142cc5392  415c                 pop      r12
0000000142cc5394  5f                   pop      rdi
0000000142cc5395  c3                   ret      
