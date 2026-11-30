; 0x14204fda0..0x142050030 linear .pdata disassembly
000000014204fda0  4053                 push     rbx
000000014204fda2  56                   push     rsi
000000014204fda3  57                   push     rdi
000000014204fda4  4883ec40             sub      rsp, 0x40
000000014204fda8  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014204fdac  4c8d4c2468           lea      r9, [rsp + 0x68]
000000014204fdb1  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
000000014204fdbb  0f29742430           movaps   xmmword ptr [rsp + 0x30], xmm6
000000014204fdc0  4803d8               add      rbx, rax
000000014204fdc3  4c8d442460           lea      r8, [rsp + 0x60]
000000014204fdc8  48c1cb22             ror      rbx, 0x22
000000014204fdcc  488d542420           lea      rdx, [rsp + 0x20]
000000014204fdd1  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
000000014204fddb  488bf9               mov      rdi, rcx
000000014204fdde  4833d8               xor      rbx, rax
000000014204fde1  488d4c2478           lea      rcx, [rsp + 0x78]
000000014204fde6  48c1cb2b             ror      rbx, 0x2b
000000014204fdea  0f28f1               movaps   xmm6, xmm1
000000014204fded  e88e21fbff           call     0x142001f80
000000014204fdf2  448b442468           mov      r8d, dword ptr [rsp + 0x68]
000000014204fdf7  8b4c2460             mov      ecx, dword ptr [rsp + 0x60]
000000014204fdfb  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000000014204fe03  488bf2               mov      rsi, rdx
000000014204fe06  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014204fe0b  4823742478           and      rsi, qword ptr [rsp + 0x78]
000000014204fe10  488bc2               mov      rax, rdx
000000014204fe13  48d1e8               shr      rax, 1
000000014204fe16  48d3ee               shr      rsi, cl
000000014204fe19  48b95555555555555555 movabs   rcx, 0x5555555555555555
000000014204fe23  4823c1               and      rax, rcx
000000014204fe26  48b93333333333333333 movabs   rcx, 0x3333333333333333
000000014204fe30  482bd0               sub      rdx, rax
000000014204fe33  488bc2               mov      rax, rdx
000000014204fe36  4823d1               and      rdx, rcx
000000014204fe39  48c1e802             shr      rax, 2
000000014204fe3d  4823c1               and      rax, rcx
000000014204fe40  4803c2               add      rax, rdx
000000014204fe43  488bc8               mov      rcx, rax
000000014204fe46  48c1e904             shr      rcx, 4
000000014204fe4a  4803c8               add      rcx, rax
000000014204fe4d  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
000000014204fe57  4823c8               and      rcx, rax
000000014204fe5a  48b80101010101010101 movabs   rax, 0x101010101010101
000000014204fe64  480fafc8             imul     rcx, rax
000000014204fe68  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
000000014204fe71  48c1e938             shr      rcx, 0x38
000000014204fe75  4803c8               add      rcx, rax
000000014204fe78  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
000000014204fe7f  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
000000014204fe83  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
000000014204fe8d  48c1ca38             ror      rdx, 0x38
000000014204fe91  488d4c2470           lea      rcx, [rsp + 0x70]
000000014204fe96  4803d0               add      rdx, rax
000000014204fe99  488b05f896b201       mov      rax, qword ptr [rip + 0x1b296f8]
000000014204fea0  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014204fea7  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
000000014204feb1  4833d0               xor      rdx, rax
000000014204feb4  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
000000014204febe  482bd0               sub      rdx, rax
000000014204fec1  0fb6052b827f01       movzx    eax, byte ptr [rip + 0x17f822b]
000000014204fec8  4833d0               xor      rdx, rax
000000014204fecb  4889542470           mov      qword ptr [rsp + 0x70], rdx
000000014204fed0  e86b354ffe           call     0x140543440
000000014204fed5  6666660f1f840000000000 nop      word ptr [rax + rax]
000000014204fee0  f9                   stc      
000000014204fee1  c0e200               shl      dl, 0
000000014204fee4  762d                 jbe      0x14204ff13
000000014204fee6  5f                   pop      rdi
000000014204fee7  81e849397983         sub      eax, 0x83793949
000000014204feed  f6d8                 neg      al
000000014204feef  f6df                 neg      bh
000000014204fef1  e8fa230100           call     0x1420622f0
000000014204fef6  76ee                 jbe      0x14204fee6
000000014204fef8  6a4b                 push     0x4b
000000014204fefa  7fe0                 jg       0x14204fedc
000000014204fefc  c6c7ef               mov      bh, 0xef
000000014204feff  81c0755d8dd6         add      eax, 0xd68d5d75
000000014204ff05  80c57e               add      ch, 0x7e
000000014204ff08  0f8dbbba0100         jge      0x14206b9c9
000000014204ff0e  83c678               add      esi, 0x78
000000014204ff11  81e8907603e8         sub      eax, 0xe8037690
000000014204ff17  80a67600488b44       and      byte ptr [rsi - 0x74b7ff8a], 0x44
000000014204ff1e  2470                 and      al, 0x70
000000014204ff20  f7de                 neg      esi
000000014204ff22  488bd8               mov      rbx, rax
000000014204ff25  48c1e815             shr      rax, 0x15
000000014204ff29  48c1e32b             shl      rbx, 0x2b
000000014204ff2d  480bd8               or       rbx, rax
000000014204ff30  4863c6               movsxd   rax, esi
000000014204ff33  4823d8               and      rbx, rax
000000014204ff36  0f2f35d751f300       comiss   xmm6, dword ptr [rip + 0xf351d7]
000000014204ff3d  773c                 ja       0x14204ff7b
000000014204ff3f  488bcf               mov      rcx, rdi
000000014204ff42  e8c9360000           call     0x142053610
000000014204ff47  48ba0000000000200000 movabs   rdx, 0x200000000000
000000014204ff51  488bcb               mov      rcx, rbx
000000014204ff54  e8775d57fe           call     0x1405c5cd0
000000014204ff59  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
000000014204ff60  488bd3               mov      rdx, rbx
000000014204ff63  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
000000014204ff69  e852a5e2ff           call     0x141e7a4c0
000000014204ff6e  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
000000014204ff73  4883c440             add      rsp, 0x40
000000014204ff77  5f                   pop      rdi
000000014204ff78  5e                   pop      rsi
000000014204ff79  5b                   pop      rbx
000000014204ff7a  c3                   ret      
000000014204ff7b  48b80000000000200000 movabs   rax, 0x200000000000
000000014204ff85  48858330020000       test     qword ptr [rbx + 0x230], rax
000000014204ff8c  750b                 jne      0x14204ff99
000000014204ff8e  488bd0               mov      rdx, rax
000000014204ff91  488bcb               mov      rcx, rbx
000000014204ff94  e837c257fe           call     0x1405cc1d0
000000014204ff99  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014204ff9d  0f2eb08c000000       ucomiss  xmm6, dword ptr [rax + 0x8c]
000000014204ffa4  747d                 je       0x142050023
000000014204ffa6  80b8c800000002       cmp      byte ptr [rax + 0xc8], 2
000000014204ffad  0f28e6               movaps   xmm4, xmm6
000000014204ffb0  7508                 jne      0x14204ffba
000000014204ffb2  f30f58a098000000     addss    xmm4, dword ptr [rax + 0x98]
000000014204ffba  f30f104b40           movss    xmm1, dword ptr [rbx + 0x40]
000000014204ffbf  0f28dc               movaps   xmm3, xmm4
000000014204ffc2  f30f5c5b50           subss    xmm3, dword ptr [rbx + 0x50]
000000014204ffc7  f30f105344           movss    xmm2, dword ptr [rbx + 0x44]
000000014204ffcc  0f57ed               xorps    xmm5, xmm5
000000014204ffcf  f30f104348           movss    xmm0, dword ptr [rbx + 0x48]
000000014204ffd4  f30f59c0             mulss    xmm0, xmm0
000000014204ffd8  f30f59db             mulss    xmm3, xmm3
000000014204ffdc  f30f59d2             mulss    xmm2, xmm2
000000014204ffe0  f30f59c9             mulss    xmm1, xmm1
000000014204ffe4  f30f58d8             addss    xmm3, xmm0
000000014204ffe8  f30f58d1             addss    xmm2, xmm1
000000014204ffec  f30f58da             addss    xmm3, xmm2
000000014204fff0  0f2f1dddaaf200       comiss   xmm3, dword ptr [rip + 0xf2aadd]
000000014204fff7  7616                 jbe      0x14205000f
000000014204fff9  ba10000000           mov      edx, 0x10
000000014204fffe  f30f116350           movss    dword ptr [rbx + 0x50], xmm4
0000000142050003  488bcb               mov      rcx, rbx
0000000142050006  0f116b40             movups   xmmword ptr [rbx + 0x40], xmm5
000000014205000a  e8c168fbff           call     0x1420068d0
000000014205000f  488bcf               mov      rcx, rdi
0000000142050012  e8d9330000           call     0x1420533f0
0000000142050017  488b4720             mov      rax, qword ptr [rdi + 0x20]
000000014205001b  f30f11b08c000000     movss    dword ptr [rax + 0x8c], xmm6
0000000142050023  0f28742430           movaps   xmm6, xmmword ptr [rsp + 0x30]
0000000142050028  4883c440             add      rsp, 0x40
000000014205002c  5f                   pop      rdi
000000014205002d  5e                   pop      rsi
000000014205002e  5b                   pop      rbx
000000014205002f  c3                   ret      
