; 0x140655740..0x140655ddf linear .pdata disassembly
0000000140655740  4056                 push     rsi
0000000140655742  57                   push     rdi
0000000140655743  4155                 push     r13
0000000140655745  4156                 push     r14
0000000140655747  4157                 push     r15
0000000140655749  4881ec80000000       sub      rsp, 0x80
0000000140655750  4c8b7908             mov      r15, qword ptr [rcx + 8]
0000000140655754  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
000000014065575e  4c03f8               add      r15, rax
0000000140655761  4c8be9               mov      r13, rcx
0000000140655764  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
000000014065576e  488d8c24b0000000     lea      rcx, [rsp + 0xb0]
0000000140655776  4c33f8               xor      r15, rax
0000000140655779  e8320f1800           call     0x1407d66b0
000000014065577e  498b9760010000       mov      rdx, qword ptr [r15 + 0x160]
0000000140655785  33f6                 xor      esi, esi
0000000140655787  48b9a62f19e7c881a93f movabs   rcx, 0x3fa981c8e7192fa6
0000000140655791  4803d1               add      rdx, rcx
0000000140655794  48b98802583a33b48487 movabs   rcx, 0x8784b4333a580288
000000014065579e  48c1ca1f             ror      rdx, 0x1f
00000001406557a2  4833d1               xor      rdx, rcx
00000001406557a5  0fb608               movzx    ecx, byte ptr [rax]
00000001406557a8  48c1ca29             ror      rdx, 0x29
00000001406557ac  48b81452ddeea2e6a937 movabs   rax, 0x37a9e6a2eedd5214
00000001406557b6  4803c2               add      rax, rdx
00000001406557b9  488b3cc8             mov      rdi, qword ptr [rax + rcx*8]
00000001406557bd  488b4718             mov      rax, qword ptr [rdi + 0x18]
00000001406557c1  4885c0               test     rax, rax
00000001406557c4  4c8db050010000       lea      r14, [rax + 0x150]
00000001406557cb  4c0f44f6             cmove    r14, rsi
00000001406557cf  4c89742440           mov      qword ptr [rsp + 0x40], r14
00000001406557d4  4d85f6               test     r14, r14
00000001406557d7  0f84f2050000         je       0x140655dcf
00000001406557dd  41397610             cmp      dword ptr [r14 + 0x10], esi
00000001406557e1  0f84e8050000         je       0x140655dcf
00000001406557e7  48895c2478           mov      qword ptr [rsp + 0x78], rbx
00000001406557ec  498bcf               mov      rcx, r15
00000001406557ef  48896c2470           mov      qword ptr [rsp + 0x70], rbp
00000001406557f4  4c89642468           mov      qword ptr [rsp + 0x68], r12
00000001406557f9  e8e255efff           call     0x14054ade0
00000001406557fe  498bcf               mov      rcx, r15
0000000140655801  8b18                 mov      ebx, dword ptr [rax]
0000000140655803  e8c833f1ff           call     0x140568bd0
0000000140655808  84c0                 test     al, al
000000014065580a  0f8435010000         je       0x140655945
0000000140655810  3b1dd228b303         cmp      ebx, dword ptr [rip + 0x3b328d2]
0000000140655816  0f8429010000         je       0x140655945
000000014065581c  81e3ffffff1f         and      ebx, 0x1fffffff
0000000140655822  81fbffffff1f         cmp      ebx, 0x1fffffff
0000000140655828  0f8417010000         je       0x140655945
000000014065582e  488b4718             mov      rax, qword ptr [rdi + 0x18]
0000000140655832  4885c0               test     rax, rax
0000000140655835  0f840a010000         je       0x140655945
000000014065583b  4839b030010000       cmp      qword ptr [rax + 0x130], rsi
0000000140655842  0f86fd000000         jbe      0x140655945
0000000140655848  49634610             movsxd   rax, dword ptr [r14 + 0x10]
000000014065584c  898424b0000000       mov      dword ptr [rsp + 0xb0], eax
0000000140655853  4138b628010000       cmp      byte ptr [r14 + 0x128], sil
000000014065585a  7508                 jne      0x140655864
000000014065585c  41c6862801000001     mov      byte ptr [r14 + 0x128], 1
0000000140655864  4885c0               test     rax, rax
0000000140655867  0f8eaf000000         jle      0x14065591c
000000014065586d  4c8be6               mov      r12, rsi
0000000140655870  4889b424b8000000     mov      qword ptr [rsp + 0xb8], rsi
0000000140655878  8bc8                 mov      ecx, eax
000000014065587a  660f1f440000         nop      word ptr [rax + rax]
0000000140655880  498b4608             mov      rax, qword ptr [r14 + 8]
0000000140655884  4a8b34e0             mov      rsi, qword ptr [rax + r12*8]
0000000140655888  48636e08             movsxd   rbp, dword ptr [rsi + 8]
000000014065588c  4885ed               test     rbp, rbp
000000014065588f  7e72                 jle      0x140655903
0000000140655891  4533e4               xor      r12d, r12d
0000000140655894  488d9ee0000000       lea      rbx, [rsi + 0xe0]
000000014065589b  418bfc               mov      edi, r12d
000000014065589e  6690                 nop      
00000001406558a0  4c8b0e               mov      r9, qword ptr [rsi]
00000001406558a3  8b4b18               mov      ecx, dword ptr [rbx + 0x18]
00000001406558a6  4c03cf               add      r9, rdi
00000001406558a9  83c13f               add      ecx, 0x3f
00000001406558ac  c1e906               shr      ecx, 6
00000001406558af  418b4104             mov      eax, dword ptr [r9 + 4]
00000001406558b3  83c00c               add      eax, 0xc
00000001406558b6  89431c               mov      dword ptr [rbx + 0x1c], eax
00000001406558b9  c1e806               shr      eax, 6
00000001406558bc  3bc1                 cmp      eax, ecx
00000001406558be  730b                 jae      0x1406558cb
00000001406558c0  8bc8                 mov      ecx, eax
00000001406558c2  488b03               mov      rax, qword ptr [rbx]
00000001406558c5  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001406558c9  eb03                 jmp      0x1406558ce
00000001406558cb  498bd4               mov      rdx, r12
00000001406558ce  48895308             mov      qword ptr [rbx + 8], rdx
00000001406558d2  4d8bc6               mov      r8, r14
00000001406558d5  498bd7               mov      rdx, r15
00000001406558d8  48895c2428           mov      qword ptr [rsp + 0x28], rbx
00000001406558dd  498bcd               mov      rcx, r13
00000001406558e0  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001406558e5  e8f6040000           call     0x140655de0
00000001406558ea  4883c70c             add      rdi, 0xc
00000001406558ee  4883ed01             sub      rbp, 1
00000001406558f2  75ac                 jne      0x1406558a0
00000001406558f4  4c8ba424b8000000     mov      r12, qword ptr [rsp + 0xb8]
00000001406558fc  8b8c24b0000000       mov      ecx, dword ptr [rsp + 0xb0]
0000000140655903  49ffc4               inc      r12
0000000140655906  4863c1               movsxd   rax, ecx
0000000140655909  4c89a424b8000000     mov      qword ptr [rsp + 0xb8], r12
0000000140655911  4c3be0               cmp      r12, rax
0000000140655914  0f8c66ffffff         jl       0x140655880
000000014065591a  33f6                 xor      esi, esi
000000014065591c  498b5e08             mov      rbx, qword ptr [r14 + 8]
0000000140655920  49634610             movsxd   rax, dword ptr [r14 + 0x10]
0000000140655924  488d3cc3             lea      rdi, [rbx + rax*8]
0000000140655928  483bdf               cmp      rbx, rdi
000000014065592b  7414                 je       0x140655941
000000014065592d  0f1f00               nop      dword ptr [rax]
0000000140655930  488bcb               mov      rcx, rbx
0000000140655933  e8c8d4ffff           call     0x140652e00
0000000140655938  4883c308             add      rbx, 8
000000014065593c  483bdf               cmp      rbx, rdi
000000014065593f  75ef                 jne      0x140655930
0000000140655941  41897610             mov      dword ptr [r14 + 0x10], esi
0000000140655945  498bd7               mov      rdx, r15
0000000140655948  488d4c2448           lea      rcx, [rsp + 0x48]
000000014065594d  e80ed2ffff           call     0x140652b60
0000000140655952  488b7c2448           mov      rdi, qword ptr [rsp + 0x48]
0000000140655957  448bfe               mov      r15d, esi
000000014065595a  4c8b642450           mov      r12, qword ptr [rsp + 0x50]
000000014065595f  8bee                 mov      ebp, esi
0000000140655961  48b9a9ff70a0157139ba movabs   rcx, 0xba397115a070ffa9
000000014065596b  4889bc24c0000000     mov      qword ptr [rsp + 0xc0], rdi
0000000140655973  49b8891a91c7a9aa9440 movabs   r8, 0x4094aaa9c7911a89
000000014065597d  49b938dd47fa90a91911 movabs   r9, 0x1119a990fa47dd38
0000000140655987  837f0800             cmp      dword ptr [rdi + 8], 0
000000014065598b  751d                 jne      0x1406559aa
000000014065598d  41837c240800         cmp      dword ptr [r12 + 8], 0
0000000140655993  0f84f7030000         je       0x140655d90
0000000140655999  498b0424             mov      rax, qword ptr [r12]
000000014065599d  bd01000000           mov      ebp, 1
00000001406559a2  488b18               mov      rbx, qword ptr [rax]
00000001406559a5  e9ea000000           jmp      0x140655a94
00000001406559aa  488b07               mov      rax, qword ptr [rdi]
00000001406559ad  41bf01000000         mov      r15d, 1
00000001406559b3  488b10               mov      rdx, qword ptr [rax]
00000001406559b6  4833d1               xor      rdx, rcx
00000001406559b9  4903d0               add      rdx, r8
00000001406559bc  0f1f4000             nop      dword ptr [rax]
00000001406559c0  24ff                 and      al, 0xff
00000001406559c2  7112                 jno      0x1406559d6
00000001406559c4  6690                 nop      
00000001406559c6  6690                 nop      
00000001406559c8  80eb40               sub      bl, 0x40
00000001406559cb  e82a3a0000           call     0x1406593fa
00000001406559d0  80c2d2               add      dl, 0xd2
00000001406559d3  81ed567105cc         sub      ebp, 0xcc057156
00000001406559d9  81e90c38711d         sub      ecx, 0x1d71380c
00000001406559df  81eadc5ed303         sub      edx, 0x3d35edc
00000001406559e5  5a                   pop      rdx
00000001406559e6  81e99d31571e         sub      ecx, 0x1e57319d
00000001406559ec  0f8280d10000         jb       0x140662b72
00000001406559f2  0f31                 rdtsc    
00000001406559f4  819156614ae3c23e0fb6 adc      dword ptr [rcx - 0x1cb59eaa], 0xb60f3ec2
00000001406559fe  05c82c1f03           add      eax, 0x31f2cc8
0000000140655a03  488bca               mov      rcx, rdx
0000000140655a06  48c1e138             shl      rcx, 0x38
0000000140655a0a  48c1ea08             shr      rdx, 8
0000000140655a0e  480bca               or       rcx, rdx
0000000140655a11  4903c9               add      rcx, r9
0000000140655a14  4833c8               xor      rcx, rax
0000000140655a17  48898c24b0000000     mov      qword ptr [rsp + 0xb0], rcx
0000000140655a1f  488d8c24b0000000     lea      rcx, [rsp + 0xb0]
0000000140655a27  e884daeeff           call     0x1405434b0
0000000140655a2c  488b8424b0000000     mov      rax, qword ptr [rsp + 0xb0]
0000000140655a34  488bd8               mov      rbx, rax
0000000140655a37  48c1e021             shl      rax, 0x21
0000000140655a3b  48c1eb1f             shr      rbx, 0x1f
0000000140655a3f  480bd8               or       rbx, rax
0000000140655a42  81fc003b0000         cmp      esp, 0x3b00
0000000140655a48  7703                 ja       0x140655a4d
0000000140655a4a  83ec77               sub      esp, 0x77
0000000140655a4d  7508                 jne      0x140655a57
0000000140655a4f  7406                 je       0x140655a57
0000000140655a51  e800000000           call     0x140655a56
0000000140655a56  c3                   ret      
0000000140655a57  50                   push     rax
0000000140655a58  ebff                 jmp      0x140655a59
0000000140655a5a  c0587416             rcr      byte ptr [rax + 0x74], 0x16
0000000140655a5e  86c9                 xchg     cl, cl
0000000140655a60  7518                 jne      0x140655a7a
0000000140655a62  e8037b0000           call     0x14065d56a
0000000140655a67  c7c2741b2d95         mov      edx, 0x952d1b74
0000000140655a6d  e86a6c0100           call     0x14066c6dc
0000000140655a72  0f8e74f30000         jle      0x140664dec
0000000140655a78  c7c690750901         mov      esi, 0x1097590
0000000140655a7e  56                   push     rsi
0000000140655a7f  83c1c4               add      ecx, -0x3c
0000000140655a82  c0b0f29d488b05       sal      byte ptr [rax - 0x74b7620e], 5
0000000140655a89  0b3b                 or       edi, dword ptr [rbx]
0000000140655a8b  52                   push     rdx
0000000140655a8c  034833               add      ecx, dword ptr [rax + 0x33]
0000000140655a8f  98                   cwde     
0000000140655a90  ac                   lodsb    al, byte ptr [rsi]
0000000140655a91  0000                 add      byte ptr [rax], al
0000000140655a93  004885               add      byte ptr [rax - 0x7b], cl
0000000140655a96  db0f                 fisttp   dword ptr [rdi]
0000000140655a98  84f3                 test     bl, dh
0000000140655a9a  0200                 add      al, byte ptr [rax]
0000000140655a9c  0049be               add      byte ptr [rcx - 0x42], cl
0000000140655a9f  a9ff70a015           test     eax, 0x15a070ff
0000000140655aa4  7139                 jno      0x140655adf
0000000140655aa6  ba488bcbe8           mov      edx, 0xe8cb8b48
0000000140655aab  b108                 mov      cl, 8
0000000140655aad  1300                 adc      eax, dword ptr [rax]
0000000140655aaf  488bf0               mov      rsi, rax
0000000140655ab2  4885c0               test     rax, rax
0000000140655ab5  0f847e010000         je       0x140655c39
0000000140655abb  4c8d8c24b0000000     lea      r9, [rsp + 0xb0]
0000000140655ac3  4c8d8424b8000000     lea      r8, [rsp + 0xb8]
0000000140655acb  488d542438           lea      rdx, [rsp + 0x38]
0000000140655ad0  488d4c2430           lea      rcx, [rsp + 0x30]
0000000140655ad5  e8866e6500           call     0x140cac960
0000000140655ada  448b8424b0000000     mov      r8d, dword ptr [rsp + 0xb0]
0000000140655ae2  8b8c24b8000000       mov      ecx, dword ptr [rsp + 0xb8]
0000000140655ae9  4a8b94c610010000     mov      rdx, qword ptr [rsi + r8*8 + 0x110]
0000000140655af1  488bfa               mov      rdi, rdx
0000000140655af4  4823542438           and      rdx, qword ptr [rsp + 0x38]
0000000140655af9  48237c2430           and      rdi, qword ptr [rsp + 0x30]
0000000140655afe  488bc2               mov      rax, rdx
0000000140655b01  48d1e8               shr      rax, 1
0000000140655b04  48d3ef               shr      rdi, cl
0000000140655b07  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000140655b11  4823c1               and      rax, rcx
0000000140655b14  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000140655b1e  482bd0               sub      rdx, rax
0000000140655b21  488bc2               mov      rax, rdx
0000000140655b24  4823d1               and      rdx, rcx
0000000140655b27  48c1e802             shr      rax, 2
0000000140655b2b  4823c1               and      rax, rcx
0000000140655b2e  4803c2               add      rax, rdx
0000000140655b31  488bc8               mov      rcx, rax
0000000140655b34  48c1e904             shr      rcx, 4
0000000140655b38  4803c8               add      rcx, rax
0000000140655b3b  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
0000000140655b45  4823c8               and      rcx, rax
0000000140655b48  48b80101010101010101 movabs   rax, 0x101010101010101
0000000140655b52  480fafc8             imul     rcx, rax
0000000140655b56  410fb6843030010000   movzx    eax, byte ptr [r8 + rsi + 0x130]
0000000140655b5f  48c1e938             shr      rcx, 0x38
0000000140655b63  4803c8               add      rcx, rax
0000000140655b66  488b8680000000       mov      rax, qword ptr [rsi + 0x80]
0000000140655b6d  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140655b71  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
0000000140655b7b  48c1ca38             ror      rdx, 0x38
0000000140655b7f  488d8c24c8000000     lea      rcx, [rsp + 0xc8]
0000000140655b87  4803d0               add      rdx, rax
0000000140655b8a  488b05073a5203       mov      rax, qword ptr [rip + 0x3523a07]
0000000140655b91  48339098010000       xor      rdx, qword ptr [rax + 0x198]
0000000140655b98  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000140655ba2  4833d0               xor      rdx, rax
0000000140655ba5  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000140655baf  482bd0               sub      rdx, rax
0000000140655bb2  0fb6053a251f03       movzx    eax, byte ptr [rip + 0x31f253a]
0000000140655bb9  4833d0               xor      rdx, rax
0000000140655bbc  48899424c8000000     mov      qword ptr [rsp + 0xc8], rdx
0000000140655bc4  e877d8eeff           call     0x140543440
0000000140655bc9  0f1f8000000000       nop      dword ptr [rax]
0000000140655bd0  f7c57c907335         test     ebp, 0x3573907c
0000000140655bd6  8ad2                 mov      dl, dl
0000000140655bd8  732f                 jae      0x140655c09
0000000140655bda  6690                 nop      
0000000140655bdc  6690                 nop      
0000000140655bde  5d                   pop      rbp
0000000140655bdf  81ef25048ea6         sub      edi, 0xa68e0425
0000000140655be5  80c0f2               add      al, 0xf2
0000000140655be8  80c37c               add      bl, 0x7c
0000000140655beb  7189                 jno      0x140655b76
0000000140655bed  c7c5c3c2890b         mov      ebp, 0xb89c2c3
0000000140655bf3  80c333               add      bl, 0x33
0000000140655bf6  7c57                 jl       0x140655c4f
0000000140655bf8  5e                   pop      rsi
0000000140655bf9  7568                 jne      0x140655c63
0000000140655bfb  54                   push     rsp
0000000140655bfc  e852a60100           call     0x140670253
0000000140655c01  80edeb               sub      ch, 0xeb
0000000140655c04  c0b511fca573c8       sal      byte ptr [rbp + 0x73a5fc11], 0xc8
0000000140655c0b  488b8424c8000000     mov      rax, qword ptr [rsp + 0xc8]
0000000140655c13  f7df                 neg      edi
0000000140655c15  488bc8               mov      rcx, rax
0000000140655c18  48c1e815             shr      rax, 0x15
0000000140655c1c  48c1e12b             shl      rcx, 0x2b
0000000140655c20  480bc8               or       rcx, rax
0000000140655c23  4863c7               movsxd   rax, edi
0000000140655c26  488bbc24c0000000     mov      rdi, qword ptr [rsp + 0xc0]
0000000140655c2e  4823c8               and      rcx, rax
0000000140655c31  741a                 je       0x140655c4d
0000000140655c33  f6415810             test     byte ptr [rcx + 0x58], 0x10
0000000140655c37  7414                 je       0x140655c4d
0000000140655c39  488d8b300e0000       lea      rcx, [rbx + 0xe30]
0000000140655c40  e8ebd95b00           call     0x140c13630
0000000140655c45  41c7455000000000     mov      dword ptr [r13 + 0x50], 0
0000000140655c4d  443b7f08             cmp      r15d, dword ptr [rdi + 8]
0000000140655c51  7521                 jne      0x140655c74
0000000140655c53  413b6c2408           cmp      ebp, dword ptr [r12 + 8]
0000000140655c58  0f842d010000         je       0x140655d8b
0000000140655c5e  4863c5               movsxd   rax, ebp
0000000140655c61  488bc8               mov      rcx, rax
0000000140655c64  8d6801               lea      ebp, [rax + 1]
0000000140655c67  498b0424             mov      rax, qword ptr [r12]
0000000140655c6b  488b1cc8             mov      rbx, qword ptr [rax + rcx*8]
0000000140655c6f  e90e010000           jmp      0x140655d82
0000000140655c74  4963c7               movsxd   rax, r15d
0000000140655c77  488bc8               mov      rcx, rax
0000000140655c7a  448d7801             lea      r15d, [rax + 1]
0000000140655c7e  488b07               mov      rax, qword ptr [rdi]
0000000140655c81  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
0000000140655c85  48b8891a91c7a9aa9440 movabs   rax, 0x4094aaa9c7911a89
0000000140655c8f  4933d6               xor      rdx, r14
0000000140655c92  4803d0               add      rdx, rax
0000000140655c95  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140655ca0  80c900               or       cl, 0
0000000140655ca3  7121                 jno      0x140655cc6
0000000140655ca5  90                   nop      
0000000140655ca6  90                   nop      
0000000140655ca7  6690                 nop      
0000000140655ca9  80e9bd               sub      cl, 0xbd
0000000140655cac  0f8212360000         jb       0x1406592c4
0000000140655cb2  7a79                 jp       0x140655d2d
0000000140655cb4  c6c006               mov      al, 6
0000000140655cb7  f6db                 neg      bl
0000000140655cb9  80c6c1               add      dh, 0xc1
0000000140655cbc  83c196               add      ecx, -0x6a
0000000140655cbf  83c7a7               add      edi, -0x59
0000000140655cc2  c7c6d3757114         mov      esi, 0x147175d3
0000000140655cc8  81ed16bbe6a6         sub      ebp, 0xa6e6bb16
0000000140655cce  81eb80ddbbfd         sub      ebx, 0xfdbbdd80
0000000140655cd4  80b0f06dfe6186       xor      byte ptr [rax + 0x61fe6df0], 0x86
0000000140655cdb  b9488bca48           mov      ecx, 0x48ca8b48
0000000140655ce0  b838dd47fa           mov      eax, 0xfa47dd38
0000000140655ce5  90                   nop      
0000000140655ce6  a9191148c1           test     eax, 0xc1481119
0000000140655ceb  e138                 loope    0x140655d25
0000000140655ced  48c1ea08             shr      rdx, 8
0000000140655cf1  480bca               or       rcx, rdx
0000000140655cf4  4803c8               add      rcx, rax
0000000140655cf7  0fb605cd291f03       movzx    eax, byte ptr [rip + 0x31f29cd]
0000000140655cfe  4833c8               xor      rcx, rax
0000000140655d01  48898c24c8000000     mov      qword ptr [rsp + 0xc8], rcx
0000000140655d09  488d8c24c8000000     lea      rcx, [rsp + 0xc8]
0000000140655d11  e89ad7eeff           call     0x1405434b0
0000000140655d16  488b8424c8000000     mov      rax, qword ptr [rsp + 0xc8]
0000000140655d1e  488bd8               mov      rbx, rax
0000000140655d21  48c1e021             shl      rax, 0x21
0000000140655d25  48c1eb1f             shr      rbx, 0x1f
0000000140655d29  480bd8               or       rbx, rax
0000000140655d2c  0f1f4000             nop      dword ptr [rax]
0000000140655d30  f9                   stc      
0000000140655d31  8adb                 mov      bl, bl
0000000140655d33  7617                 jbe      0x140655d4c
0000000140655d35  59                   pop      rcx
0000000140655d36  81c2672299a7         add      edx, 0xa7992267
0000000140655d3c  c7c1afb449f8         mov      ecx, 0xf849b4af
0000000140655d42  f6dd                 neg      ch
0000000140655d44  83c174               add      ecx, 0x74
0000000140655d47  c6c5da               mov      ch, 0xda
0000000140655d4a  0f8276070100         jb       0x1406664c6
0000000140655d50  6a3a                 push     0x3a
0000000140655d52  6ab8                 push     -0x48
0000000140655d54  e8761d0100           call     0x140667acf
0000000140655d59  c7c585789d6d         mov      ebp, 0x6d9d7885
0000000140655d5f  6a2e                 push     0x2e
0000000140655d61  0f82e71f0000         jb       0x140657d4e
0000000140655d67  6a5a                 push     0x5a
0000000140655d69  7535                 jne      0x140655da0
0000000140655d6b  80efb8               sub      bh, 0xb8
0000000140655d6e  69bdf72ecf56488b051d imul     edi, dword ptr [rbp + 0x56cf2ef7], 0x1d058b48
0000000140655d78  385203               cmp      byte ptr [rdx + 3], dl
0000000140655d7b  483398ac000000       xor      rbx, qword ptr [rax + 0xac]
0000000140655d82  4885db               test     rbx, rbx
0000000140655d85  0f851cfdffff         jne      0x140655aa7
0000000140655d8b  4c8b742440           mov      r14, qword ptr [rsp + 0x40]
0000000140655d90  498b4d08             mov      rcx, qword ptr [r13 + 8]
0000000140655d94  48b81e6d2e7b32952b62 movabs   rax, 0x622b95327b2e6d1e
0000000140655d9e  4803c8               add      rcx, rax
0000000140655da1  48b88144e4d078acc0d6 movabs   rax, 0xd6c0ac78d0e44481
0000000140655dab  4833c8               xor      rcx, rax
0000000140655dae  e83d4eefff           call     0x14054abf0
0000000140655db3  498d4e18             lea      rcx, [r14 + 0x18]
0000000140655db7  488b5028             mov      rdx, qword ptr [rax + 0x28]
0000000140655dbb  e800091800           call     0x1407d66c0
0000000140655dc0  4c8b642468           mov      r12, qword ptr [rsp + 0x68]
0000000140655dc5  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140655dca  488b5c2478           mov      rbx, qword ptr [rsp + 0x78]
0000000140655dcf  4881c480000000       add      rsp, 0x80
0000000140655dd6  415f                 pop      r15
0000000140655dd8  415e                 pop      r14
0000000140655dda  415d                 pop      r13
0000000140655ddc  5f                   pop      rdi
0000000140655ddd  5e                   pop      rsi
0000000140655dde  c3                   ret      
