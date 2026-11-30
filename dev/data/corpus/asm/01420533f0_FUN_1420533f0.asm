; 0x1420533f0..0x142053610 linear .pdata disassembly
00000001420533f0  4057                 push     rdi
00000001420533f2  4883ec50             sub      rsp, 0x50
00000001420533f6  488b4120             mov      rax, qword ptr [rcx + 0x20]
00000001420533fa  488bf9               mov      rdi, rcx
00000001420533fd  4885c0               test     rax, rax
0000000142053400  740a                 je       0x14205340c
0000000142053402  f6401c60             test     byte ptr [rax + 0x1c], 0x60
0000000142053406  0f84fe010000         je       0x14205360a
000000014205340c  48895c2448           mov      qword ptr [rsp + 0x48], rbx
0000000142053411  4c8d4c2460           lea      r9, [rsp + 0x60]
0000000142053416  488b5908             mov      rbx, qword ptr [rcx + 8]
000000014205341a  4c8d442468           lea      r8, [rsp + 0x68]
000000014205341f  48b828a398471a42e201 movabs   rax, 0x1e2421a4798a328
0000000142053429  4889742440           mov      qword ptr [rsp + 0x40], rsi
000000014205342e  4803d8               add      rbx, rax
0000000142053431  488d542420           lea      rdx, [rsp + 0x20]
0000000142053436  48c1cb22             ror      rbx, 0x22
000000014205343a  488d4c2478           lea      rcx, [rsp + 0x78]
000000014205343f  48b80d1708b33c9e37e1 movabs   rax, 0xe1379e3cb308170d
0000000142053449  4833d8               xor      rbx, rax
000000014205344c  48c1cb2b             ror      rbx, 0x2b
0000000142053450  e82bebfaff           call     0x142001f80
0000000142053455  448b442460           mov      r8d, dword ptr [rsp + 0x60]
000000014205345a  8b4c2468             mov      ecx, dword ptr [rsp + 0x68]
000000014205345e  4a8b94c310010000     mov      rdx, qword ptr [rbx + r8*8 + 0x110]
0000000142053466  488bf2               mov      rsi, rdx
0000000142053469  4823542420           and      rdx, qword ptr [rsp + 0x20]
000000014205346e  4823742478           and      rsi, qword ptr [rsp + 0x78]
0000000142053473  488bc2               mov      rax, rdx
0000000142053476  48d1e8               shr      rax, 1
0000000142053479  48d3ee               shr      rsi, cl
000000014205347c  48b95555555555555555 movabs   rcx, 0x5555555555555555
0000000142053486  4823c1               and      rax, rcx
0000000142053489  48b93333333333333333 movabs   rcx, 0x3333333333333333
0000000142053493  482bd0               sub      rdx, rax
0000000142053496  488bc2               mov      rax, rdx
0000000142053499  4823d1               and      rdx, rcx
000000014205349c  48c1e802             shr      rax, 2
00000001420534a0  4823c1               and      rax, rcx
00000001420534a3  4803c2               add      rax, rdx
00000001420534a6  488bc8               mov      rcx, rax
00000001420534a9  48c1e904             shr      rcx, 4
00000001420534ad  4803c8               add      rcx, rax
00000001420534b0  48b80f0f0f0f0f0f0f0f movabs   rax, 0xf0f0f0f0f0f0f0f
00000001420534ba  4823c8               and      rcx, rax
00000001420534bd  48b80101010101010101 movabs   rax, 0x101010101010101
00000001420534c7  480fafc8             imul     rcx, rax
00000001420534cb  410fb6841830010000   movzx    eax, byte ptr [r8 + rbx + 0x130]
00000001420534d4  48c1e938             shr      rcx, 0x38
00000001420534d8  4803c8               add      rcx, rax
00000001420534db  488b8380000000       mov      rax, qword ptr [rbx + 0x80]
00000001420534e2  488b14c8             mov      rdx, qword ptr [rax + rcx*8]
00000001420534e6  48b831946f482d45794d movabs   rax, 0x4d79452d486f9431
00000001420534f0  48c1ca38             ror      rdx, 0x38
00000001420534f4  488d4c2470           lea      rcx, [rsp + 0x70]
00000001420534f9  4803d0               add      rdx, rax
00000001420534fc  488b059560b201       mov      rax, qword ptr [rip + 0x1b26095]
0000000142053503  48339098010000       xor      rdx, qword ptr [rax + 0x198]
000000014205350a  48b8834c4ed683e799ec movabs   rax, 0xec99e783d64e4c83
0000000142053514  4833d0               xor      rdx, rax
0000000142053517  48b86f2419f5c3ec7a32 movabs   rax, 0x327aecc3f519246f
0000000142053521  482bd0               sub      rdx, rax
0000000142053524  0fb605c84b7f01       movzx    eax, byte ptr [rip + 0x17f4bc8]
000000014205352b  4833d0               xor      rdx, rax
000000014205352e  4889542470           mov      qword ptr [rsp + 0x70], rdx
0000000142053533  e808ff4efe           call     0x140543440
0000000142053538  0f1f840000000000     nop      dword ptr [rax + rax]
0000000142053540  3400                 xor      al, 0
0000000142053542  86e4                 xchg     ah, ah
0000000142053544  711a                 jno      0x142053560
0000000142053546  90                   nop      
0000000142053547  90                   nop      
0000000142053548  6690                 nop      
000000014205354a  55                   push     rbp
000000014205354b  0f8c69cc0100         jl       0x1420701ba
0000000142053551  81ea4cb9e8d4         sub      edx, 0xd4e8b94c
0000000142053557  c6c72c               mov      bh, 0x2c
000000014205355a  80c755               add      bh, 0x55
000000014205355d  59                   pop      rcx
000000014205355e  0f8271190000         jb       0x142054ed5
0000000142053564  c6c27f               mov      dl, 0x7f
0000000142053567  83c6e5               add      esi, -0x1b
000000014205356a  f6df                 neg      bh
000000014205356c  81c544fb6fb9         add      ebp, 0xb96ffb44
0000000142053572  5c                   pop      rsp
0000000142053573  4e809c19046c354b48   sbb      byte ptr [rcx + r11 + 0x4b356c04], 0x48
000000014205357c  8b442470             mov      eax, dword ptr [rsp + 0x70]
0000000142053580  f7de                 neg      esi
0000000142053582  488bd8               mov      rbx, rax
0000000142053585  48c1e815             shr      rax, 0x15
0000000142053589  48c1e32b             shl      rbx, 0x2b
000000014205358d  480bd8               or       rbx, rax
0000000142053590  4863c6               movsxd   rax, esi
0000000142053593  4823d8               and      rbx, rax
0000000142053596  488bcb               mov      rcx, rbx
0000000142053599  e882c8faff           call     0x141fffe20
000000014205359e  8b0d44c61602         mov      ecx, dword ptr [rip + 0x216c644]
00000001420535a4  33d2                 xor      edx, edx
00000001420535a6  e8e51eadff           call     0x141b25490
00000001420535ab  488b5720             mov      rdx, qword ptr [rdi + 0x20]
00000001420535af  488bf0               mov      rsi, rax
00000001420535b2  4885d2               test     rdx, rdx
00000001420535b5  7418                 je       0x1420535cf
00000001420535b7  488bc8               mov      rcx, rax
00000001420535ba  e881a80a00           call     0x1420fde40
00000001420535bf  488b4f20             mov      rcx, qword ptr [rdi + 0x20]
00000001420535c3  4885c9               test     rcx, rcx
00000001420535c6  741b                 je       0x1420535e3
00000001420535c8  e8031cadff           call     0x141b251d0
00000001420535cd  eb14                 jmp      0x1420535e3
00000001420535cf  488d542428           lea      rdx, [rsp + 0x28]
00000001420535d4  488bcf               mov      rcx, rdi
00000001420535d7  e864fa95fe           call     0x1409b3040
00000001420535dc  0f1000               movups   xmm0, xmmword ptr [rax]
00000001420535df  0f114650             movups   xmmword ptr [rsi + 0x50], xmm0
00000001420535e3  48897720             mov      qword ptr [rdi + 0x20], rsi
00000001420535e7  488bd3               mov      rdx, rbx
00000001420535ea  488b8b58020000       mov      rcx, qword ptr [rbx + 0x258]
00000001420535f1  ff83e4010000         inc      dword ptr [rbx + 0x1e4]
00000001420535f7  e8c46ee2ff           call     0x141e7a4c0
00000001420535fc  834f3401             or       dword ptr [rdi + 0x34], 1
0000000142053600  488b742440           mov      rsi, qword ptr [rsp + 0x40]
0000000142053605  488b5c2448           mov      rbx, qword ptr [rsp + 0x48]
000000014205360a  4883c450             add      rsp, 0x50
000000014205360e  5f                   pop      rdi
000000014205360f  c3                   ret      
