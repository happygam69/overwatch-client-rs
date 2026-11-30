; 0x1421024b0..0x14210262e linear .pdata disassembly
00000001421024b0  4883ec08             sub      rsp, 8
00000001421024b4  488b8180020000       mov      rax, qword ptr [rcx + 0x280]
00000001421024bb  4c8d9130020000       lea      r10, [rcx + 0x230]
00000001421024c2  48894208             mov      qword ptr [rdx + 8], rax
00000001421024c6  0fb7812c020000       movzx    eax, word ptr [rcx + 0x22c]
00000001421024cd  66894210             mov      word ptr [rdx + 0x10], ax
00000001421024d1  0fb68142020000       movzx    eax, byte ptr [rcx + 0x242]
00000001421024d8  884217               mov      byte ptr [rdx + 0x17], al
00000001421024db  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001421024e0  4584c0               test     r8b, r8b
00000001421024e3  741f                 je       0x142102504
00000001421024e5  48b80000000000080000 movabs   rax, 0x80000000000
00000001421024ef  498502               test     qword ptr [r10], rax
00000001421024f2  7510                 jne      0x142102504
00000001421024f4  440fb74212           movzx    r8d, word ptr [rdx + 0x12]
00000001421024f9  4c8d4a12             lea      r9, [rdx + 0x12]
00000001421024fd  664183c810           or       r8w, 0x10
0000000142102502  eb12                 jmp      0x142102516
0000000142102504  440fb74212           movzx    r8d, word ptr [rdx + 0x12]
0000000142102509  4c8d4a12             lea      r9, [rdx + 0x12]
000000014210250d  b8efff0000           mov      eax, 0xffef
0000000142102512  664423c0             and      r8w, ax
0000000142102516  66458901             mov      word ptr [r9], r8w
000000014210251a  bb00100000           mov      ebx, 0x1000
000000014210251f  4d8b1a               mov      r11, qword ptr [r10]
0000000142102522  498bc3               mov      rax, r11
0000000142102525  2500902000           and      eax, 0x209000
000000014210252a  483bc3               cmp      rax, rbx
000000014210252d  756e                 jne      0x14210259d
000000014210252f  48893c24             mov      qword ptr [rsp], rdi
0000000142102533  498bc3               mov      rax, r11
0000000142102536  bf00200000           mov      edi, 0x2000
000000014210253b  4823c7               and      rax, rdi
000000014210253e  740b                 je       0x14210254b
0000000142102540  4c8d4a12             lea      r9, [rdx + 0x12]
0000000142102544  4c8d9130020000       lea      r10, [rcx + 0x230]
000000014210254b  48f7d8               neg      rax
000000014210254e  498bc3               mov      rax, r11
0000000142102551  661bc9               sbb      cx, cx
0000000142102554  2500400000           and      eax, 0x4000
0000000142102559  6683e120             and      cx, 0x20
000000014210255d  0fb7d1               movzx    edx, cx
0000000142102560  6683ca40             or       dx, 0x40
0000000142102564  4885c0               test     rax, rax
0000000142102567  498bc3               mov      rax, r11
000000014210256a  660f44d1             cmove    dx, cx
000000014210256e  2500000100           and      eax, 0x10000
0000000142102573  0fb7ca               movzx    ecx, dx
0000000142102576  660bcb               or       cx, bx
0000000142102579  4885c0               test     rax, rax
000000014210257c  660f44ca             cmove    cx, dx
0000000142102580  4181e300000200       and      r11d, 0x20000
0000000142102587  0fb7c1               movzx    eax, cx
000000014210258a  660bc7               or       ax, di
000000014210258d  488b3c24             mov      rdi, qword ptr [rsp]
0000000142102591  4d85db               test     r11, r11
0000000142102594  660f44c1             cmove    ax, cx
0000000142102598  6685c0               test     ax, ax
000000014210259b  7505                 jne      0x1421025a2
000000014210259d  b880000000           mov      eax, 0x80
00000001421025a2  488b5c2410           mov      rbx, qword ptr [rsp + 0x10]
00000001421025a7  b91fcf0000           mov      ecx, 0xcf1f
00000001421025ac  664423c1             and      r8w, cx
00000001421025b0  66440bc0             or       r8w, ax
00000001421025b4  66458901             mov      word ptr [r9], r8w
00000001421025b8  498b02               mov      rax, qword ptr [r10]
00000001421025bb  480fbae033           bt       rax, 0x33
00000001421025c0  7311                 jae      0x1421025d3
00000001421025c2  b8fff70000           mov      eax, 0xf7ff
00000001421025c7  664423c0             and      r8w, ax
00000001421025cb  664181c80004         or       r8w, 0x400
00000001421025d1  eb21                 jmp      0x1421025f4
00000001421025d3  480fbae034           bt       rax, 0x34
00000001421025d8  7311                 jae      0x1421025eb
00000001421025da  b8fffb0000           mov      eax, 0xfbff
00000001421025df  664423c0             and      r8w, ax
00000001421025e3  664181c80008         or       r8w, 0x800
00000001421025e9  eb09                 jmp      0x1421025f4
00000001421025eb  b8fff30000           mov      eax, 0xf3ff
00000001421025f0  664423c0             and      r8w, ax
00000001421025f4  498bc1               mov      rax, r9
00000001421025f7  bafffd0000           mov      edx, 0xfdff
00000001421025fc  66448900             mov      word ptr [rax], r8w
0000000142102600  48b80000000000010000 movabs   rax, 0x10000000000
000000014210260a  498b0a               mov      rcx, qword ptr [r10]
000000014210260d  4823c8               and      rcx, rax
0000000142102610  410fb7c0             movzx    eax, r8w
0000000142102614  6623c2               and      ax, dx
0000000142102617  664181c80002         or       r8w, 0x200
000000014210261d  4885c9               test     rcx, rcx
0000000142102620  66440f44c0           cmove    r8w, ax
0000000142102625  66458901             mov      word ptr [r9], r8w
0000000142102629  4883c408             add      rsp, 8
000000014210262d  c3                   ret      
