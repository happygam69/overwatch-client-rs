; 0x14204d940..0x14204dc34 linear .pdata disassembly
000000014204d940  48895c2408           mov      qword ptr [rsp + 8], rbx
000000014204d945  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014204d94a  57                   push     rdi
000000014204d94b  4883ec70             sub      rsp, 0x70
000000014204d94f  0f29742460           movaps   xmmword ptr [rsp + 0x60], xmm6
000000014204d954  498bd9               mov      rbx, r9
000000014204d957  0f297c2450           movaps   xmmword ptr [rsp + 0x50], xmm7
000000014204d95c  498bf0               mov      rsi, r8
000000014204d95f  f30f10bc24a0000000   movss    xmm7, dword ptr [rsp + 0xa0]
000000014204d968  0f28f1               movaps   xmm6, xmm1
000000014204d96b  0f2f3dc64c3401       comiss   xmm7, dword ptr [rip + 0x1344cc6]
000000014204d972  488bf9               mov      rdi, rcx
000000014204d975  770a                 ja       0x14204d981
000000014204d977  e8c4020000           call     0x14204dc40
000000014204d97c  e997020000           jmp      0x14204dc18
000000014204d981  440f29442440         movaps   xmmword ptr [rsp + 0x40], xmm8
000000014204d987  e8645a0000           call     0x1420533f0
000000014204d98c  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d990  488bd6               mov      rdx, rsi
000000014204d993  488bcf               mov      rcx, rdi
000000014204d996  c680c800000002       mov      byte ptr [rax + 0xc8], 2
000000014204d99d  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d9a1  f30f11b08c000000     movss    dword ptr [rax + 0x8c], xmm6
000000014204d9a9  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204d9ad  f30f11b898000000     movss    dword ptr [rax + 0x98], xmm7
000000014204d9b5  e8960f0000           call     0x14204e950
000000014204d9ba  8b03                 mov      eax, dword ptr [rbx]
000000014204d9bc  4c8d8c24a0000000     lea      r9, [rsp + 0xa0]
000000014204d9c4  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014204d9c8  4c8d442420           lea      r8, [rsp + 0x20]
000000014204d9cd  488d542438           lea      rdx, [rsp + 0x38]
000000014204d9d2  450f57c0             xorps    xmm8, xmm8
000000014204d9d6  f30f58f7             addss    xmm6, xmm7
000000014204d9da  898180000000         mov      dword ptr [rcx + 0x80], eax
000000014204d9e0  8b4304               mov      eax, dword ptr [rbx + 4]
000000014204d9e3  898184000000         mov      dword ptr [rcx + 0x84], eax
000000014204d9e9  8b4308               mov      eax, dword ptr [rbx + 8]
000000014204d9ec  898188000000         mov      dword ptr [rcx + 0x88], eax
000000014204d9f2  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204d9fc  488b5f08             mov      rbx, qword ptr [rdi + 8]
000000014204da00  488d4c2430           lea      rcx, [rsp + 0x30]
000000014204da05  4803d8               add      rbx, rax
000000014204da08  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204da12  48c1cb22             ror      rbx, 0x22
000000014204da16  4833d8               xor      rbx, rax
000000014204da19  48c1cb2b             ror      rbx, 0x2b
000000014204da1d  e85e45fbff           call     0x142001f80
000000014204da22  448b8424a0000000     mov      r8d, dword ptr [rsp + 0xa0]
000000014204da2a  8b4c2420             mov      ecx, dword ptr [rsp + 0x20]
000000014204da2e  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204da36  488bf2               mov      rsi, rdx
000000014204da39  4823542438           and      rdx, qword ptr [rsp + 0x38]
000000014204da3e  4823742430           and      rsi, qword ptr [rsp + 0x30]
000000014204da43  488bc2               mov      rax, rdx
000000014204da46  48d1e8               shr      rax, 1
000000014204da49  48d3ee               shr      rsi, cl
000000014204da4c  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204da56  4823c1               and      rax, rcx
000000014204da59  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204da63  482bd0               sub      rdx, rax
000000014204da66  488bc2               mov      rax, rdx
000000014204da69  4823d1               and      rdx, rcx
000000014204da6c  48c1e802             shr      rax, 2
000000014204da70  4823c1               and      rax, rcx
000000014204da73  4803c2               add      rax, rdx
000000014204da76  488bc8               mov      rcx, rax
000000014204da79  48c1e904             shr      rcx, 4
000000014204da7d  4803c8               add      rcx, rax
000000014204da80  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204da8a  4823c8               and      rcx, rax
000000014204da8d  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204da97  480fafc8             imul     rcx, rax
000000014204da9b  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204daa4  48c1e938             shr      rcx, 0x38
000000014204daa8  4803c8               add      rcx, rax
000000014204daab  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204dab2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204dab6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204dac0  48c1ca38             ror      rdx, 0x38
000000014204dac4  488d4c2428           lea      rcx, [rsp + 0x28]
000000014204dac9  4803d0               add      rdx, rax
000000014204dacc  488b05c5bab201       mov      rax, qword ptr [rip + 0x1b2bac5]
000000014204dad3  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204dada  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204dae4  4833d0               xor      rdx, rax
000000014204dae7  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204daf1  482bd0               sub      rdx, rax
000000014204daf4  0fb605f8a57f01       movzx    eax, byte ptr [rip + 0x17fa5f8]
000000014204dafb  4833d0               xor      rdx, rax
000000014204dafe  4889542428           mov      qword ptr [rsp + 0x28], rdx
000000014204db03  e838594ffe           call     0x140543440
000000014204db08  0f1f840000000000     nop      dword ptr [rax + rax]
000000014204db10  f7c5b252ebc2         test     ebp, 0xc2eb52b2
000000014204db16  8aed                 mov      ch, ch
000000014204db18  7122                 jno      0x14204db3c
000000014204db1a  81c1eaa47de5         add      ecx, 0xe57da4ea
000000014204db20  5b                   pop      rbx
000000014204db21  c7c312a87de5         mov      ebx, 0xe57da812
000000014204db27  f6db                 neg      bl
000000014204db29  0f8a02530000         jp       0x142052e31
000000014204db2f  e8f6240000           call     0x14205002a
000000014204db34  0f31                 rdtsc    
000000014204db36  73d7                 jae      0x14204db0f
000000014204db38  5a                   pop      rdx
000000014204db39  6a32                 push     0x32
000000014204db3b  e871080000           call     0x14204e3b1
000000014204db40  c6c012               mov      al, 0x12
000000014204db43  81e9c0710302         sub      ecx, 0x20371c0
000000014204db49  809e488b442428       sbb      byte ptr [rsi + 0x24448b48], 0x28
000000014204db50  f7de                 neg      esi
000000014204db52  488bd8               mov      rbx, rax
000000014204db55  0f28de               movaps   xmm3, xmm6
000000014204db58  48c1e32b             shl      rbx, 0x2b
000000014204db5c  48c1e815             shr      rax, 0x15
000000014204db60  480bd8               or       rbx, rax
000000014204db63  4863c6               movsxd   rax, esi
000000014204db66  4823d8               and      rbx, rax
000000014204db69  f30f5c5b50           subss    xmm3, dword ptr [rbx + 0x50]
000000014204db6e  f30f104b40           movss    xmm1, dword ptr [rbx + 0x40]
000000014204db73  f30f105344           movss    xmm2, dword ptr [rbx + 0x44]
000000014204db78  f30f104348           movss    xmm0, dword ptr [rbx + 0x48]
000000014204db7d  f30f59c0             mulss    xmm0, xmm0
000000014204db81  f30f59db             mulss    xmm3, xmm3
000000014204db85  f30f59d2             mulss    xmm2, xmm2
000000014204db89  f30f59c9             mulss    xmm1, xmm1
000000014204db8d  f30f58d8             addss    xmm3, xmm0
000000014204db91  f30f58d1             addss    xmm2, xmm1
000000014204db95  f30f58da             addss    xmm3, xmm2
000000014204db99  0f2f1d34cff200       comiss   xmm3, dword ptr [rip + 0xf2cf34]
000000014204dba0  7617                 jbe      0x14204dbb9
000000014204dba2  ba10000000           mov      edx, 0x10
000000014204dba7  f30f117350           movss    dword ptr [rbx + 0x50], xmm6
000000014204dbac  488bcb               mov      rcx, rbx
000000014204dbaf  440f114340           movups   xmmword ptr [rbx + 0x40], xmm8
000000014204dbb4  e8178dfbff           call     0x1420068d0
000000014204dbb9  488bd3               mov      rdx, rbx
000000014204dbbc  488bcf               mov      rcx, rdi
000000014204dbbf  e8bc5a0000           call     0x142053680
000000014204dbc4  8b4728               mov      eax, dword ptr [rdi + 0x28]
000000014204dbc7  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
000000014204dbcb  440f28442440         movaps   xmm8, xmmword ptr [rsp + 0x40]
000000014204dbd1  894744               mov      dword ptr [rdi + 0x44], eax
000000014204dbd4  8b472c               mov      eax, dword ptr [rdi + 0x2c]
000000014204dbd7  894748               mov      dword ptr [rdi + 0x48], eax
000000014204dbda  8b4730               mov      eax, dword ptr [rdi + 0x30]
000000014204dbdd  89474c               mov      dword ptr [rdi + 0x4c], eax
000000014204dbe0  8b8180000000         mov      eax, dword ptr [rcx + 0x80]
000000014204dbe6  894750               mov      dword ptr [rdi + 0x50], eax
000000014204dbe9  8b8184000000         mov      eax, dword ptr [rcx + 0x84]
000000014204dbef  894754               mov      dword ptr [rdi + 0x54], eax
000000014204dbf2  8b8188000000         mov      eax, dword ptr [rcx + 0x88]
000000014204dbf8  894758               mov      dword ptr [rdi + 0x58], eax
000000014204dbfb  8b81ac000000         mov      eax, dword ptr [rcx + 0xac]
000000014204dc01  894764               mov      dword ptr [rdi + 0x64], eax
000000014204dc04  8b81a4000000         mov      eax, dword ptr [rcx + 0xa4]
000000014204dc0a  89475c               mov      dword ptr [rdi + 0x5c], eax
000000014204dc0d  8b81a8000000         mov      eax, dword ptr [rcx + 0xa8]
000000014204dc13  894760               mov      dword ptr [rdi + 0x60], eax
000000014204dc16  b001                 mov      al, 1
000000014204dc18  0f28742460           movaps   xmm6, xmmword ptr [rsp + 0x60]
000000014204dc1d  4c8d5c2470           lea      r11, [rsp + 0x70]
000000014204dc22  498b5b10             mov      rbx, qword ptr [r11 + 0x10]
000000014204dc26  498b7318             mov      rsi, qword ptr [r11 + 0x18]
000000014204dc2a  0f287c2450           movaps   xmm7, xmmword ptr [rsp + 0x50]
000000014204dc2f  498be3               mov      rsp, r11
000000014204dc32  5f                   pop      rdi
000000014204dc33  c3                   ret      
