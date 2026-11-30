000140554220  mov      qword ptr [rsp + 0x10], rbx
000140554225  mov      qword ptr [rsp + 0x18], rbp
00014055422a  mov      qword ptr [rsp + 0x20], rsi
00014055422f  push     rdi
000140554230  sub      rsp, 0x20
000140554234  mov      rbx, rdx
000140554237  mov      rsi, rcx
00014055423a  xor      edx, edx
00014055423c  mov      ecx, 0x10
000140554241  call     0x141baff30
000140554246  xor      ebp, ebp
000140554248  mov      rdi, rax
00014055424b  test     rax, rax
00014055424e  je       0x140554264
000140554250  mov      rcx, rax
000140554253  call     0x141c578c0
000140554258  lea      rax, [rip + 0x2a29d29]
00014055425f  mov      qword ptr [rdi], rax
000140554262  jmp      0x140554267
000140554264  mov      rdi, rbp
000140554267  mov      rdx, rdi
00014055426a  mov      rcx, rbx
00014055426d  call     0x141c52d10
000140554272  xor      edx, edx
000140554274  mov      ecx, 0x10
000140554279  call     0x141baff30
00014055427e  mov      rdi, rax
000140554281  test     rax, rax
000140554284  je       0x14055429a
000140554286  mov      rcx, rax
000140554289  call     0x141c578c0
00014055428e  lea      rax, [rip + 0x2a2cafb]
000140554295  mov      qword ptr [rdi], rax
000140554298  jmp      0x14055429d
00014055429a  mov      rdi, rbp
00014055429d  mov      rdx, rdi
0001405542a0  mov      rcx, rbx
0001405542a3  call     0x141c52d10
0001405542a8  xor      edx, edx
0001405542aa  mov      ecx, 0x100
0001405542af  call     0x141baff30
0001405542b4  test     rax, rax
0001405542b7  je       0x1405542c3
0001405542b9  mov      rcx, rax
0001405542bc  call     0x140662760
0001405542c1  jmp      0x1405542c6
0001405542c3  mov      rax, rbp
0001405542c6  mov      rdx, rax
0001405542c9  mov      qword ptr [rbx + 0x408], rax
0001405542d0  mov      rcx, rbx
0001405542d3  call     0x141c52d10
0001405542d8  xor      edx, edx
0001405542da  mov      ecx, 0x20
0001405542df  call     0x141baff30
0001405542e4  test     rax, rax
0001405542e7  je       0x1405542f3
0001405542e9  mov      rcx, rax
0001405542ec  call     0x14064cb40
0001405542f1  jmp      0x1405542f6
0001405542f3  mov      rax, rbp
0001405542f6  mov      rdx, rax
0001405542f9  mov      rcx, rbx
0001405542fc  call     0x141c52d10
000140554301  mov      rax, qword ptr [rip + 0x3625290]
000140554308  mov      rcx, qword ptr [rax + 0x1b2]
00014055430f  movabs   rax, 0x7a4f79f62f45d148
000140554319  xor      rcx, qword ptr [rsi + 8]
00014055431d  sub      rcx, rax
000140554320  mov      qword ptr [rsp + 0x30], rcx
000140554325  nop      word ptr [rax + rax]
000140554330  jge      0x14055436c
000140554332  mov      cl, cl
000140554334  jl       0x14055434a
000140554336  push     rax
000140554337  push     rsp
000140554338  sub      ebx, 0xc0409bb7
00014055433e  mov      bl, 0x48
000140554341  jbe      0x14055f52b
000140554347  add      ebx, 0xf8207c32
00014055434d  call     0x1405726e6
000140554352  add      ecx, -0x60
000140554355  jae      0x14055b09b
00014055435b  sub      bl, 0x9f
00014055435e  sub      bh, 0xf
000140554361  sub      edi, 0xd239b4e9
000140554367  idiv     byte ptr [r9 - 0x72b71a5b]
00014055436e  and      al, 0x30
000140554371  call     0x1405435a0
000140554376  mov      rax, qword ptr [rsp + 0x30]
00014055437b  mov      rcx, rax
00014055437e  shl      rax, 0x1e
000140554382  shr      rcx, 0x22
000140554386  or       rcx, rax
000140554389  movabs   rax, 0x9fbdb095d2bf9578
000140554393  ror      rcx, 0x2e
000140554397  xor      rcx, rax
00014055439a  nop      word ptr [rax + rax]
0001405543a0  and      dl, 0xff
0001405543a3  xchg     bh, bh
0001405543a5  jae      0x1405543b4
0001405543a7  add      bl, 0x18
0001405543aa  neg      bh
0001405543ac  add      eax, 0x82a0e479
0001405543b2  jl       0x140568a2b
0001405543b8  push     0x71
0001405543ba  mov      ch, 0xc0
0001405543bd  mov      edi, 0x4d4cb5db
0001405543c3  call     0x14056e66e
0001405543c8  call     0x1405554bd
0001405543cd  sub      esi, 0xa6d7b8b7
0001405543d3  add      bl, 0xb3
0001405543d6  sub      ch, 0x12
0001405543d9  push     rsi
0001405543da  neg      ch
0001405543dc  add      dh, 0xa9
0001405543df  add      al, 0xc3
0001405543e2  pop      rdx
0001405543e3  mov      ecx, 0xe3377995
0001405543e9  add      edx, 0xb3846442
0001405543ef  jg       0x14056c5cd
0001405543f5  js       0x14055441b
0001405543f7  add      esi, -0x37
0001405543fa  or       byte ptr [rbp - 0x49f0ff8d], 5
000140554401  insd     dword ptr [rdi], dx
000140554402  .byte 40
000140554403  .byte 2f
000140554404  add      ecx, dword ptr [rax - 0x46]
000140554407  repne stosb byte ptr [rdi], al
000140554409  push     rbp
00014055440a  out      dx, al
00014055440b  stosd    dword ptr [rdi], eax
00014055440c  fsub     qword ptr [r8 + r9*2]
000140554410  add      edx, ecx
000140554412  mov      rcx, rbx
000140554415  xor      rdx, rax
000140554418  call     0x141c52d10
00014055441d  xor      edx, edx
00014055441f  mov      ecx, 0x2f8
000140554424  call     0x141baff30
000140554429  test     rax, rax
00014055442c  je       0x140554438
00014055442e  mov      rcx, rax
000140554431  call     0x140651630
000140554436  jmp      0x14055443b
000140554438  mov      rax, rbp
00014055443b  mov      rdx, rax
00014055443e  mov      qword ptr [rbx + 0x2e8], rax
000140554445  mov      rcx, rbx
000140554448  call     0x141c52d10
00014055444d  xor      edx, edx
00014055444f  mov      ecx, 0x7d0
000140554454  call     0x141baff30
000140554459  test     rax, rax
00014055445c  je       0x140554476
00014055445e  lea      r8, [rip + 0x3625e9b]
000140554465  mov      rcx, rax
000140554468  lea      rdx, [rip + 0x3625cf1]
00014055446f  call     0x14064f080
000140554474  jmp      0x140554479
000140554476  mov      rax, rbp
000140554479  mov      rdx, rax
00014055447c  mov      qword ptr [rbx + 0x238], rax
000140554483  mov      rcx, rbx
000140554486  call     0x141c52d10
00014055448b  xor      edx, edx
00014055448d  mov      ecx, 0x90
000140554492  call     0x141baff30
000140554497  test     rax, rax
00014055449a  je       0x1405544a6
00014055449c  mov      rcx, rax
00014055449f  call     0x14060fd30
0001405544a4  jmp      0x1405544a9
0001405544a6  mov      rax, rbp
0001405544a9  mov      rdx, rax
0001405544ac  mov      qword ptr [rbx + 0x290], rax
0001405544b3  mov      rcx, rbx
0001405544b6  call     0x141c52d10
0001405544bb  xor      edx, edx
0001405544bd  mov      ecx, 0x18
0001405544c2  call     0x141baff30
0001405544c7  mov      rdi, rax
0001405544ca  test     rax, rax
0001405544cd  je       0x1405544ee
0001405544cf  mov      rcx, rax
0001405544d2  call     0x141c578c0
0001405544d7  lea      rax, [rip + 0x2a2b7b2]
0001405544de  mov      qword ptr [rdi], rax
0001405544e1  lea      rax, [rip + 0x2a2b820]
0001405544e8  mov      qword ptr [rdi + 0x10], rax
0001405544ec  jmp      0x1405544f1
0001405544ee  mov      rdi, rbp
0001405544f1  mov      rdx, rdi
0001405544f4  mov      qword ptr [rbx + 0x250], rdi
0001405544fb  mov      rcx, rbx
0001405544fe  call     0x141c52d10
000140554503  xor      edx, edx
000140554505  mov      ecx, 0x88
00014055450a  call     0x141baff30
00014055450f  test     rax, rax
000140554512  je       0x14055451e
000140554514  mov      rcx, rax
000140554517  call     0x1406c0580
00014055451c  jmp      0x140554521
00014055451e  mov      rax, rbp
000140554521  mov      rdx, rax
000140554524  mov      qword ptr [rbx + 0x240], rax
00014055452b  mov      rcx, rbx
00014055452e  call     0x141c52d10
000140554533  xor      edx, edx
000140554535  mov      ecx, 0x70
00014055453a  call     0x141baff30
00014055453f  test     rax, rax
000140554542  je       0x14055454e
000140554544  mov      rcx, rax
000140554547  call     0x14073fc00
00014055454c  jmp      0x140554551
00014055454e  mov      rax, rbp
000140554551  mov      rdx, rax
000140554554  mov      qword ptr [rbx + 0x258], rax
00014055455b  mov      rcx, rbx
00014055455e  call     0x141c52d10
000140554563  xor      edx, edx
000140554565  mov      ecx, 0xc0
00014055456a  call     0x141baff30
00014055456f  test     rax, rax
000140554572  je       0x14055457e
000140554574  mov      rcx, rax
000140554577  call     0x14055cc60
00014055457c  jmp      0x140554581
00014055457e  mov      rax, rbp
000140554581  mov      rdx, rax
000140554584  mov      qword ptr [rbx + 0x248], rax
00014055458b  mov      rcx, rbx
00014055458e  call     0x141c52d10
000140554593  xor      edx, edx
000140554595  mov      ecx, 0x18
00014055459a  call     0x141baff30
00014055459f  test     rax, rax
0001405545a2  je       0x1405545ae
0001405545a4  mov      rcx, rax
0001405545a7  call     0x1406b5000
0001405545ac  jmp      0x1405545b1
0001405545ae  mov      rax, rbp
0001405545b1  mov      rdx, rax
0001405545b4  mov      qword ptr [rbx + 0x2d8], rax
0001405545bb  mov      rcx, rbx
0001405545be  call     0x141c52d10
0001405545c3  xor      edx, edx
0001405545c5  mov      ecx, 0x58
0001405545ca  call     0x141baff30
0001405545cf  test     rax, rax
0001405545d2  je       0x1405545de
0001405545d4  mov      rcx, rax
0001405545d7  call     0x1406a4de0
0001405545dc  jmp      0x1405545e1
0001405545de  mov      rax, rbp
0001405545e1  mov      rdx, rax
0001405545e4  mov      qword ptr [rbx + 0x2e0], rax
0001405545eb  mov      rcx, rbx
0001405545ee  call     0x141c52d10
0001405545f3  xor      edx, edx
0001405545f5  mov      ecx, 0x390
0001405545fa  call     0x141baff30
0001405545ff  test     rax, rax
000140554602  je       0x14055460e
000140554604  mov      rcx, rax
000140554607  call     0x14072c560
00014055460c  jmp      0x140554611
00014055460e  mov      rax, rbp
000140554611  mov      rdx, rax
000140554614  mov      qword ptr [rbx + 0x2f0], rax
00014055461b  mov      rcx, rbx
00014055461e  call     0x141c52d10
000140554623  xor      edx, edx
000140554625  mov      ecx, 0x88
00014055462a  call     0x141baff30
00014055462f  test     rax, rax
000140554632  je       0x14055463e
000140554634  mov      rcx, rax
000140554637  call     0x140598900
00014055463c  jmp      0x140554641
00014055463e  mov      rax, rbp
000140554641  mov      rdx, rax
000140554644  mov      qword ptr [rbx + 0x2f8], rax
00014055464b  mov      rcx, rbx
00014055464e  call     0x141c52d10
000140554653  xor      edx, edx
000140554655  mov      ecx, 0x18
00014055465a  call     0x141baff30
00014055465f  mov      rdi, rax
000140554662  test     rax, rax
000140554665  je       0x140554686
000140554667  mov      rcx, rax
00014055466a  call     0x141c578c0
00014055466f  lea      rax, [rip + 0x2a2a51a]
000140554676  mov      qword ptr [rdi], rax
000140554679  lea      rax, [rip + 0x2a2a588]
000140554680  mov      qword ptr [rdi + 0x10], rax
000140554684  jmp      0x140554689
000140554686  mov      rdi, rbp
000140554689  mov      rdx, rdi
00014055468c  mov      qword ptr [rbx + 0x300], rdi
000140554693  mov      rcx, rbx
000140554696  call     0x141c52d10
00014055469b  xor      edx, edx
00014055469d  mov      ecx, 0x30
0001405546a2  call     0x141baff30
0001405546a7  mov      rdi, rax
0001405546aa  test     rax, rax
0001405546ad  je       0x1405546c3
0001405546af  mov      rcx, rax
0001405546b2  call     0x140bdf740
0001405546b7  lea      rax, [rip + 0x2a2abda]
0001405546be  mov      qword ptr [rdi], rax
0001405546c1  jmp      0x1405546c6
0001405546c3  mov      rdi, rbp
0001405546c6  mov      rdx, rdi
0001405546c9  mov      qword ptr [rbx + 0x308], rdi
0001405546d0  mov      rcx, rbx
0001405546d3  call     0x141c52d10
0001405546d8  xor      edx, edx
0001405546da  mov      ecx, 0x68
0001405546df  call     0x141baff30
0001405546e4  test     rax, rax
0001405546e7  je       0x1405546f3
0001405546e9  mov      rcx, rax
0001405546ec  call     0x140657b40
0001405546f1  jmp      0x1405546f6
0001405546f3  mov      rax, rbp
0001405546f6  mov      rdx, rax
0001405546f9  mov      qword ptr [rbx + 0x310], rax
000140554700  mov      rcx, rbx
000140554703  call     0x141c52d10
000140554708  xor      edx, edx
00014055470a  mov      ecx, 0x10
00014055470f  call     0x141baff30
000140554714  mov      rdi, rax
000140554717  test     rax, rax
00014055471a  je       0x140554730
00014055471c  mov      rcx, rax
00014055471f  call     0x141c578c0
000140554724  lea      rax, [rip + 0x2a2ae9d]
00014055472b  mov      qword ptr [rdi], rax
00014055472e  jmp      0x140554733
000140554730  mov      rdi, rbp
000140554733  mov      rdx, rdi
000140554736  mov      qword ptr [rbx + 0x318], rdi
00014055473d  mov      rcx, rbx
000140554740  call     0x141c52d10
000140554745  xor      edx, edx
000140554747  mov      ecx, 0x10
00014055474c  call     0x141baff30
000140554751  test     rax, rax
000140554754  je       0x140554760
000140554756  mov      rcx, rax
000140554759  call     0x1406928b0
00014055475e  jmp      0x140554763
000140554760  mov      rax, rbp
000140554763  mov      rdx, rax
000140554766  mov      qword ptr [rbx + 0x320], rax
00014055476d  mov      rcx, rbx
000140554770  call     0x141c52d10
000140554775  xor      edx, edx
000140554777  mov      ecx, 0x10
00014055477c  call     0x141baff30
000140554781  mov      rdi, rax
000140554784  test     rax, rax
000140554787  je       0x14055479d
000140554789  mov      rcx, rax
00014055478c  call     0x141c578c0
000140554791  lea      rax, [rip + 0x2a2b8f0]
000140554798  mov      qword ptr [rdi], rax
00014055479b  jmp      0x1405547a0
00014055479d  mov      rdi, rbp
0001405547a0  mov      rdx, rdi
0001405547a3  mov      qword ptr [rbx + 0x328], rdi
0001405547aa  mov      rcx, rbx
0001405547ad  call     0x141c52d10
0001405547b2  xor      edx, edx
0001405547b4  mov      ecx, 0x10
0001405547b9  call     0x141baff30
0001405547be  mov      rdi, rax
0001405547c1  test     rax, rax
0001405547c4  je       0x1405547da
0001405547c6  mov      rcx, rax
0001405547c9  call     0x141c578c0
0001405547ce  lea      rax, [rip + 0x2a2ae6b]
0001405547d5  mov      qword ptr [rdi], rax
0001405547d8  jmp      0x1405547dd
0001405547da  mov      rdi, rbp
0001405547dd  mov      rax, qword ptr [rip + 0x362ac2c]
0001405547e4  mov      rdx, rdi
0001405547e7  mov      qword ptr [rax + 0x388], rdi
0001405547ee  mov      rcx, qword ptr [rip + 0x362ac1b]
0001405547f5  call     0x141c52d10
0001405547fa  xor      edx, edx
0001405547fc  mov      ecx, 0x10
000140554801  call     0x141baff30
000140554806  mov      rdi, rax
000140554809  test     rax, rax
00014055480c  je       0x140554822
00014055480e  mov      rcx, rax
000140554811  call     0x141c578c0
000140554816  lea      rax, [rip + 0x2a2ab7b]
00014055481d  mov      qword ptr [rdi], rax
000140554820  jmp      0x140554825
000140554822  mov      rdi, rbp
000140554825  mov      rdx, rdi
000140554828  mov      qword ptr [rbx + 0x390], rdi
00014055482f  mov      rcx, rbx
000140554832  call     0x141c52d10
000140554837  xor      edx, edx
000140554839  mov      ecx, 0x18
00014055483e  call     0x141baff30
000140554843  mov      rdi, rax
000140554846  test     rax, rax
000140554849  je       0x14055486a
00014055484b  mov      rcx, rax
00014055484e  call     0x141c578c0
000140554853  lea      rax, [rip + 0x2a2a446]
00014055485a  mov      qword ptr [rdi], rax
00014055485d  lea      rax, [rip + 0x2a2a4b4]
000140554864  mov      qword ptr [rdi + 0x10], rax
000140554868  jmp      0x14055486d
00014055486a  mov      rdi, rbp
00014055486d  mov      rdx, rdi
000140554870  mov      qword ptr [rbx + 0x398], rdi
000140554877  mov      rcx, rbx
00014055487a  call     0x141c52d10
00014055487f  cmp      qword ptr [rsi + 0xe0], rbp
000140554886  je       0x1405548e8
000140554888  xor      edx, edx
00014055488a  mov      ecx, 0x40
00014055488f  call     0x141baff30
000140554894  test     rax, rax
000140554897  je       0x1405548a3
000140554899  mov      rcx, rax
00014055489c  call     0x1406735c0
0001405548a1  jmp      0x1405548a6
0001405548a3  mov      rax, rbp
0001405548a6  mov      rdx, rax
0001405548a9  mov      qword ptr [rbx + 0x260], rax
0001405548b0  mov      rcx, rbx
0001405548b3  call     0x141c52d10
0001405548b8  xor      edx, edx
0001405548ba  mov      ecx, 0x58
0001405548bf  call     0x141baff30
0001405548c4  test     rax, rax
0001405548c7  je       0x1405548d3
0001405548c9  mov      rcx, rax
0001405548cc  call     0x1405dac00
0001405548d1  jmp      0x1405548d6
0001405548d3  mov      rax, rbp
0001405548d6  mov      rdx, rax
0001405548d9  mov      qword ptr [rbx + 0x268], rax
0001405548e0  mov      rcx, rbx
0001405548e3  call     0x141c52d10
0001405548e8  xor      edx, edx
0001405548ea  mov      ecx, 0x10
0001405548ef  call     0x141baff30
0001405548f4  mov      rdi, rax
0001405548f7  test     rax, rax
0001405548fa  je       0x140554910
0001405548fc  mov      rcx, rax
0001405548ff  call     0x141c578c0
000140554904  lea      rax, [rip + 0x2a2af15]
00014055490b  mov      qword ptr [rdi], rax
00014055490e  jmp      0x140554913
000140554910  mov      rdi, rbp
000140554913  mov      rdx, rdi
000140554916  mov      qword ptr [rbx + 0x298], rdi
00014055491d  mov      rcx, rbx
000140554920  call     0x141c52d10
000140554925  xor      edx, edx
000140554927  mov      ecx, 0x10
00014055492c  call     0x141baff30
000140554931  mov      rdi, rax
000140554934  test     rax, rax
000140554937  je       0x14055494d
000140554939  mov      rcx, rax
00014055493c  call     0x141c578c0
000140554941  lea      rax, [rip + 0x2a2ae60]
000140554948  mov      qword ptr [rdi], rax
00014055494b  jmp      0x140554950
00014055494d  mov      rdi, rbp
000140554950  mov      rdx, rdi
000140554953  mov      qword ptr [rbx + 0x2a0], rdi
00014055495a  mov      rcx, rbx
00014055495d  call     0x141c52d10
000140554962  xor      edx, edx
000140554964  mov      ecx, 0x18
000140554969  call     0x141baff30
00014055496e  mov      rdi, rax
000140554971  test     rax, rax
000140554974  je       0x140554995
000140554976  mov      rcx, rax
000140554979  call     0x141c578c0
00014055497e  lea      rax, [rip + 0x2a2aa8b]
000140554985  mov      qword ptr [rdi], rax
000140554988  lea      rax, [rip + 0x2a2aaf9]
00014055498f  mov      qword ptr [rdi + 0x10], rax
000140554993  jmp      0x140554998
000140554995  mov      rdi, rbp
000140554998  mov      rdx, rdi
00014055499b  mov      qword ptr [rbx + 0x2a8], rdi
0001405549a2  mov      rcx, rbx
0001405549a5  call     0x141c52d10
0001405549aa  xor      edx, edx
0001405549ac  mov      ecx, 0x18
0001405549b1  call     0x141baff30
0001405549b6  test     rax, rax
0001405549b9  je       0x1405549c5
0001405549bb  mov      rcx, rax
0001405549be  call     0x1406b58d0
0001405549c3  jmp      0x1405549c8
0001405549c5  mov      rax, rbp
0001405549c8  mov      rdx, rax
0001405549cb  mov      qword ptr [rbx + 0x2b0], rax
0001405549d2  mov      rcx, rbx
0001405549d5  call     0x141c52d10
0001405549da  xor      edx, edx
0001405549dc  mov      ecx, 0x10
0001405549e1  call     0x141baff30
0001405549e6  mov      rdi, rax
0001405549e9  test     rax, rax
0001405549ec  je       0x140554a02
0001405549ee  mov      rcx, rax
0001405549f1  call     0x141c578c0
0001405549f6  lea      rax, [rip + 0x2a2b21b]
0001405549fd  mov      qword ptr [rdi], rax
000140554a00  jmp      0x140554a05
000140554a02  mov      rdi, rbp
000140554a05  mov      rdx, rdi
000140554a08  mov      qword ptr [rbx + 0x2b8], rdi
000140554a0f  mov      rcx, rbx
000140554a12  call     0x141c52d10
000140554a17  xor      edx, edx
000140554a19  mov      ecx, 0x10
000140554a1e  call     0x141baff30
000140554a23  mov      rdi, rax
000140554a26  test     rax, rax
000140554a29  je       0x140554a3f
000140554a2b  mov      rcx, rax
000140554a2e  call     0x141c578c0
000140554a33  lea      rax, [rip + 0x2a2ae5e]
000140554a3a  mov      qword ptr [rdi], rax
000140554a3d  jmp      0x140554a42
000140554a3f  mov      rdi, rbp
000140554a42  mov      rdx, rdi
000140554a45  mov      qword ptr [rbx + 0x2c0], rdi
000140554a4c  mov      rcx, rbx
000140554a4f  call     0x141c52d10
000140554a54  xor      edx, edx
000140554a56  mov      ecx, 0x10
000140554a5b  call     0x141baff30
000140554a60  mov      rdi, rax
000140554a63  test     rax, rax
000140554a66  je       0x140554a7c
000140554a68  mov      rcx, rax
000140554a6b  call     0x141c578c0
000140554a70  lea      rax, [rip + 0x2a2a3b9]
000140554a77  mov      qword ptr [rdi], rax
000140554a7a  jmp      0x140554a7f
000140554a7c  mov      rdi, rbp
000140554a7f  mov      rdx, rdi
000140554a82  mov      qword ptr [rbx + 0x2c8], rdi
000140554a89  mov      rcx, rbx
000140554a8c  call     0x141c52d10
000140554a91  xor      edx, edx
000140554a93  mov      ecx, 0x10
000140554a98  call     0x141baff30
000140554a9d  test     rax, rax
000140554aa0  je       0x140554aac
000140554aa2  mov      rcx, rax
000140554aa5  call     0x1407493c0
000140554aaa  jmp      0x140554aaf
000140554aac  mov      rax, rbp
000140554aaf  mov      rdx, rax
000140554ab2  mov      qword ptr [rbx + 0x2d0], rax
000140554ab9  mov      rcx, rbx
000140554abc  call     0x141c52d10
000140554ac1  call     0x140594090
000140554ac6  mov      qword ptr [rbx + 0x340], rax
000140554acd  call     0x1406cc990
000140554ad2  mov      rdx, qword ptr [rbx + 0x340]
000140554ad9  mov      rcx, rbx
000140554adc  mov      qword ptr [rbx + 0x358], rax
000140554ae3  call     0x141c52d10
000140554ae8  mov      rdx, qword ptr [rbx + 0x358]
000140554aef  mov      rcx, rbx
000140554af2  call     0x141c52d10
000140554af7  xor      edx, edx
000140554af9  mov      ecx, 0x10
000140554afe  call     0x141baff30
000140554b03  mov      rdi, rax
000140554b06  test     rax, rax
000140554b09  je       0x140554b1f
000140554b0b  mov      rcx, rax
000140554b0e  call     0x141c578c0
000140554b13  lea      rax, [rip + 0x2a296f6]
000140554b1a  mov      qword ptr [rdi], rax
000140554b1d  jmp      0x140554b22
000140554b1f  mov      rdi, rbp
000140554b22  mov      rax, qword ptr [rip + 0x362a8e7]
000140554b29  mov      rdx, rdi
000140554b2c  mov      qword ptr [rax + 0x348], rdi
000140554b33  mov      rcx, qword ptr [rip + 0x362a8d6]
000140554b3a  call     0x141c52d10
000140554b3f  xor      edx, edx
000140554b41  mov      ecx, 0x10
000140554b46  call     0x141baff30
000140554b4b  test     rax, rax
000140554b4e  je       0x140554b5a
000140554b50  mov      rcx, rax
000140554b53  call     0x140587030
000140554b58  jmp      0x140554b5d
000140554b5a  mov      rax, rbp
000140554b5d  mov      rdx, rax
000140554b60  mov      rcx, rbx
000140554b63  call     0x141c52d10
000140554b68  xor      edx, edx
000140554b6a  mov      ecx, 0x68
000140554b6f  call     0x141baff30
000140554b74  test     rax, rax
000140554b77  je       0x140554baa
000140554b79  mov      edx, 1
000140554b7e  mov      rcx, rax
000140554b81  call     0x140723890
000140554b86  mov      rdx, rax
000140554b89  mov      rcx, rbx
000140554b8c  mov      rdi, rax
000140554b8f  call     0x141c52d10
000140554b94  test     rdi, rdi
000140554b97  je       0x140554bb7
000140554b99  mov      rcx, qword ptr [rdi + 0x10]
000140554b9d  movsxd   rax, dword ptr [rcx + 4]
000140554ba1  add      rax, 0x10
000140554ba5  add      rax, rdi
000140554ba8  jmp      0x140554bba
000140554baa  xor      edx, edx
000140554bac  mov      rcx, rbx
000140554baf  mov      rdi, rbp
000140554bb2  call     0x141c52d10
000140554bb7  mov      rax, rbp
000140554bba  mov      qword ptr [rbx + 0x448], rax
000140554bc1  mov      rdx, rbx
000140554bc4  mov      rcx, qword ptr [rip + 0x3624add]
000140554bcb  call     0x14054acf0
000140554bd0  test     rax, rax
000140554bd3  je       0x140554be8
000140554bd5  test     rdi, rdi
000140554bd8  lea      rdx, [rdi + 0x20]
000140554bdc  mov      rcx, rax
000140554bdf  cmove    rdx, rbp
000140554be3  call     0x140c155d0
000140554be8  xor      edx, edx
000140554bea  mov      ecx, 0x10
000140554bef  call     0x141baff30
000140554bf4  test     rax, rax
000140554bf7  je       0x140554c03
000140554bf9  mov      rcx, rax
000140554bfc  call     0x1406be8c0
000140554c01  jmp      0x140554c06
000140554c03  mov      rax, rbp
000140554c06  mov      rdx, rax
000140554c09  mov      rcx, rbx
000140554c0c  call     0x141c52d10
000140554c11  xor      edx, edx
000140554c13  mov      ecx, 0x18
000140554c18  call     0x141baff30
000140554c1d  mov      rdi, rax
000140554c20  test     rax, rax
000140554c23  je       0x140554c44
000140554c25  mov      rcx, rax
000140554c28  call     0x141c578c0
000140554c2d  lea      rax, [rip + 0x2a2a354]
000140554c34  mov      qword ptr [rdi], rax
000140554c37  lea      rax, [rip + 0x2a2a3c2]
000140554c3e  mov      qword ptr [rdi + 0x10], rax
000140554c42  jmp      0x140554c47
000140554c44  mov      rdi, rbp
000140554c47  mov      rdx, rdi
000140554c4a  mov      qword ptr [rbx + 0x270], rdi
000140554c51  mov      rcx, rbx
000140554c54  call     0x141c52d10
000140554c59  xor      edx, edx
000140554c5b  mov      ecx, 0xb0
000140554c60  call     0x141baff30
000140554c65  mov      rdi, rax
000140554c68  test     rax, rax
000140554c6b  je       0x140554cf9
000140554c71  mov      rcx, rax
000140554c74  call     0x141c578c0
000140554c79  lea      rax, [rip + 0x2a29ad8]
000140554c80  mov      qword ptr [rdi], rax
000140554c83  lea      rax, [rip + 0x2a29a3e]
000140554c8a  mov      qword ptr [rdi + 0x10], rax
000140554c8e  lea      rax, [rip + 0x2a29a63]
000140554c95  mov      qword ptr [rdi + 0x38], rax
000140554c99  lea      rax, [rip + 0x2a29a88]
000140554ca0  mov      qword ptr [rdi + 0x60], rax
000140554ca4  lea      rax, [rip + 0x2a29a95]
000140554cab  mov      qword ptr [rdi + 0x88], rax
000140554cb2  mov      qword ptr [rdi + 0x18], rbp
000140554cb6  mov      qword ptr [rdi + 0x20], rbp
000140554cba  mov      dword ptr [rdi + 0x28], 0x4b18967f
000140554cc1  mov      qword ptr [rdi + 0x40], rbp
000140554cc5  mov      qword ptr [rdi + 0x48], rbp
000140554cc9  mov      dword ptr [rdi + 0x50], 0x4b18967f
000140554cd0  mov      qword ptr [rdi + 0x68], rbp
000140554cd4  mov      qword ptr [rdi + 0x70], rbp
000140554cd8  mov      dword ptr [rdi + 0x78], 0x4b18967f
000140554cdf  mov      qword ptr [rdi + 0x90], rbp
000140554ce6  mov      qword ptr [rdi + 0x98], rbp
000140554ced  mov      dword ptr [rdi + 0xa0], 0x4b18967f
000140554cf7  jmp      0x140554cfc
000140554cf9  mov      rdi, rbp
000140554cfc  mov      rdx, rdi
000140554cff  mov      qword ptr [rbx + 0x278], rdi
000140554d06  mov      rcx, rbx
000140554d09  call     0x141c52d10
000140554d0e  xor      edx, edx
000140554d10  mov      ecx, 0x38
000140554d15  call     0x141baff30
000140554d1a  mov      rdi, rax
000140554d1d  test     rax, rax
000140554d20  je       0x140554d50
000140554d22  mov      rcx, rax
000140554d25  call     0x141c578c0
000140554d2a  lea      rax, [rip + 0x2a29907]
000140554d31  mov      qword ptr [rdi], rax
000140554d34  lea      rax, [rip + 0x2a298e5]
000140554d3b  mov      qword ptr [rdi + 0x10], rax
000140554d3f  mov      qword ptr [rdi + 0x18], rbp
000140554d43  mov      qword ptr [rdi + 0x20], rbp
000140554d47  mov      dword ptr [rdi + 0x28], 0x4b18967f
000140554d4e  jmp      0x140554d53
000140554d50  mov      rdi, rbp
000140554d53  mov      rdx, rdi
000140554d56  mov      qword ptr [rbx + 0x280], rdi
000140554d5d  mov      rcx, rbx
000140554d60  call     0x141c52d10
000140554d65  xor      edx, edx
000140554d67  mov      ecx, 0x18
000140554d6c  call     0x141baff30
000140554d71  test     rax, rax
000140554d74  je       0x140554d80
000140554d76  mov      rcx, rax
000140554d79  call     0x1405bc5c0
000140554d7e  jmp      0x140554d83
000140554d80  mov      rax, rbp
000140554d83  mov      qword ptr [rbx + 0x288], rax
000140554d8a  mov      rcx, rbx
000140554d8d  mov      rdx, qword ptr [rip + 0x362a67c]
000140554d94  mov      rdx, qword ptr [rdx + 0x288]
000140554d9b  call     0x141c52d10
000140554da0  xor      edx, edx
000140554da2  mov      ecx, 0x10
000140554da7  call     0x141baff30
000140554dac  mov      rdi, rax
000140554daf  test     rax, rax
000140554db2  je       0x140554dc8
000140554db4  mov      rcx, rax
000140554db7  call     0x141c578c0
000140554dbc  lea      rax, [rip + 0x2a294c5]
000140554dc3  mov      qword ptr [rdi], rax
000140554dc6  jmp      0x140554dcb
000140554dc8  mov      rdi, rbp
000140554dcb  mov      rdx, rdi
000140554dce  mov      rcx, rbx
000140554dd1  call     0x141c52d10
000140554dd6  xor      edx, edx
000140554dd8  mov      ecx, 0x10
000140554ddd  call     0x141baff30
000140554de2  mov      rdi, rax
000140554de5  test     rax, rax
000140554de8  je       0x140554dfe
000140554dea  mov      rcx, rax
000140554ded  call     0x141c578c0
000140554df2  lea      rax, [rip + 0x2a2abaf]
000140554df9  mov      qword ptr [rdi], rax
000140554dfc  jmp      0x140554e01
000140554dfe  mov      rdi, rbp
000140554e01  mov      rdx, rdi
000140554e04  mov      rcx, rbx
000140554e07  call     0x141c52d10
000140554e0c  xor      edx, edx
000140554e0e  mov      ecx, 0x10
000140554e13  call     0x141baff30
000140554e18  mov      rdi, rax
000140554e1b  test     rax, rax
000140554e1e  je       0x140554e34
000140554e20  mov      rcx, rax
000140554e23  call     0x141c578c0
000140554e28  lea      rax, [rip + 0x2a2ac69]
000140554e2f  mov      qword ptr [rdi], rax
000140554e32  jmp      0x140554e37
000140554e34  mov      rdi, rbp
000140554e37  mov      rdx, rdi
000140554e3a  mov      rcx, rbx
000140554e3d  call     0x141c52d10
000140554e42  xor      edx, edx
000140554e44  mov      ecx, 0x10
000140554e49  call     0x141baff30
000140554e4e  mov      rdi, rax
000140554e51  test     rax, rax
000140554e54  je       0x140554e6a
000140554e56  mov      rcx, rax
000140554e59  call     0x141c578c0
000140554e5e  lea      rax, [rip + 0x2a2abbb]
000140554e65  mov      qword ptr [rdi], rax
000140554e68  jmp      0x140554e6d
000140554e6a  mov      rdi, rbp
000140554e6d  mov      rdx, rdi
000140554e70  mov      rcx, rbx
000140554e73  call     0x141c52d10
000140554e78  xor      edx, edx
000140554e7a  mov      ecx, 0x1b8
000140554e7f  call     0x141baff30
000140554e84  test     rax, rax
000140554e87  je       0x140554e93
000140554e89  mov      rcx, rax
000140554e8c  call     0x14066b100
000140554e91  jmp      0x140554e96
000140554e93  mov      rax, rbp
000140554e96  mov      rdx, rax
000140554e99  mov      qword ptr [rbx + 0x360], rax
000140554ea0  mov      rcx, rbx
000140554ea3  call     0x141c52d10
000140554ea8  xor      edx, edx
000140554eaa  mov      ecx, 0x40
000140554eaf  call     0x141baff30
000140554eb4  test     rax, rax
000140554eb7  je       0x140554ec3
000140554eb9  mov      rcx, rax
000140554ebc  call     0x14061c0a0
000140554ec1  jmp      0x140554ec6
000140554ec3  mov      rax, rbp
000140554ec6  mov      rdx, rax
000140554ec9  mov      qword ptr [rbx + 0x368], rax
000140554ed0  mov      rcx, rbx
000140554ed3  call     0x141c52d10
000140554ed8  xor      edx, edx
000140554eda  mov      ecx, 0x20
000140554edf  call     0x141baff30
000140554ee4  mov      rdi, rax
000140554ee7  test     rax, rax
000140554eea  je       0x140554f12
000140554eec  xorps    xmm0, xmm0
000140554eef  mov      rcx, rax
000140554ef2  movups   xmmword ptr [rax], xmm0
000140554ef5  movups   xmmword ptr [rax + 0x10], xmm0
000140554ef9  call     0x141c578c0
000140554efe  lea      rax, [rip + 0x2a2b093]
000140554f05  mov      qword ptr [rdi], rax
000140554f08  mov      qword ptr [rdi + 0x10], rbp
000140554f0c  mov      qword ptr [rdi + 0x18], rbp
000140554f10  jmp      0x140554f15
000140554f12  mov      rdi, rbp
000140554f15  mov      rdx, rdi
000140554f18  mov      rcx, rbx
000140554f1b  call     0x141c52d10
000140554f20  xor      edx, edx
000140554f22  mov      ecx, 0x20
000140554f27  call     0x141baff30
000140554f2c  mov      rdi, rax
000140554f2f  test     rax, rax
000140554f32  je       0x140554f5a
000140554f34  xorps    xmm0, xmm0
000140554f37  mov      rcx, rax
000140554f3a  movups   xmmword ptr [rax], xmm0
000140554f3d  movups   xmmword ptr [rax + 0x10], xmm0
000140554f41  call     0x141c578c0
000140554f46  lea      rax, [rip + 0x2a2afd3]
000140554f4d  mov      qword ptr [rdi], rax
000140554f50  mov      qword ptr [rdi + 0x10], rbp
000140554f54  mov      qword ptr [rdi + 0x18], rbp
000140554f58  jmp      0x140554f5d
000140554f5a  mov      rdi, rbp
000140554f5d  mov      rdx, rdi
000140554f60  mov      rcx, rbx
000140554f63  call     0x141c52d10
000140554f68  xor      edx, edx
000140554f6a  mov      ecx, 0x10
000140554f6f  call     0x141baff30
000140554f74  test     rax, rax
000140554f77  je       0x140554f83
000140554f79  mov      rcx, rax
000140554f7c  call     0x1406c5380
000140554f81  jmp      0x140554f86
000140554f83  mov      rax, rbp
000140554f86  mov      qword ptr [rbx + 0x378], rax
000140554f8d  mov      rdx, rax
000140554f90  mov      rcx, qword ptr [rip + 0x362a479]
000140554f97  call     0x141c52d10
000140554f9c  xor      edx, edx
000140554f9e  mov      ecx, 0x18
000140554fa3  call     0x141baff30
000140554fa8  mov      rdi, rax
000140554fab  test     rax, rax
000140554fae  je       0x140554fdb
000140554fb0  xorps    xmm0, xmm0
000140554fb3  xor      eax, eax
000140554fb5  movups   xmmword ptr [rdi], xmm0
000140554fb8  mov      rcx, rdi
000140554fbb  mov      qword ptr [rdi + 0x10], rax
000140554fbf  call     0x141c578c0
000140554fc4  lea      rax, [rip + 0x2a2a4cd]
000140554fcb  mov      qword ptr [rdi], rax
000140554fce  lea      rax, [rip + 0x2a2a53b]
000140554fd5  mov      qword ptr [rdi + 0x10], rax
000140554fd9  jmp      0x140554fde
000140554fdb  mov      rdi, rbp
000140554fde  mov      rdx, rdi
000140554fe1  mov      rcx, rbx
000140554fe4  call     0x141c52d10
000140554fe9  xor      edx, edx
000140554feb  mov      ecx, 0x18
000140554ff0  call     0x141baff30
000140554ff5  test     rax, rax
000140554ff8  je       0x140555004
000140554ffa  mov      rcx, rax
000140554ffd  call     0x14061d1e0
000140555002  jmp      0x140555007
000140555004  mov      rax, rbp
000140555007  mov      rdx, rax
00014055500a  mov      qword ptr [rbx + 0x3a0], rax
000140555011  mov      rcx, rbx
000140555014  call     0x141c52d10
000140555019  xor      edx, edx
00014055501b  mov      ecx, 0x10
000140555020  call     0x141baff30
000140555025  test     rax, rax
000140555028  je       0x140555034
00014055502a  mov      rcx, rax
00014055502d  call     0x1405cf4f0
000140555032  jmp      0x140555037
000140555034  mov      rax, rbp
000140555037  mov      rdx, rax
00014055503a  mov      qword ptr [rbx + 0x3a8], rax
000140555041  mov      rcx, rbx
000140555044  call     0x141c52d10
000140555049  xor      edx, edx
00014055504b  mov      ecx, 0x18
000140555050  call     0x141baff30
000140555055  test     rax, rax
000140555058  je       0x140555064
00014055505a  mov      rcx, rax
00014055505d  call     0x1406c6d10
000140555062  jmp      0x140555067
000140555064  mov      rax, rbp
000140555067  mov      rdx, rax
00014055506a  mov      qword ptr [rbx + 0x3b0], rax
000140555071  mov      rcx, rbx
000140555074  call     0x141c52d10
000140555079  xor      edx, edx
00014055507b  mov      ecx, 0x10
000140555080  call     0x141baff30
000140555085  mov      rdi, rax
000140555088  test     rax, rax
00014055508b  je       0x1405550a1
00014055508d  mov      rcx, rax
000140555090  call     0x141c578c0
000140555095  lea      rax, [rip + 0x2a2bb8c]
00014055509c  mov      qword ptr [rdi], rax
00014055509f  jmp      0x1405550a4
0001405550a1  mov      rdi, rbp
0001405550a4  mov      rdx, rdi
0001405550a7  mov      qword ptr [rbx + 0x3c8], rdi
0001405550ae  mov      rcx, rbx
0001405550b1  call     0x141c52d10
0001405550b6  xor      edx, edx
0001405550b8  mov      ecx, 0x10
0001405550bd  call     0x141baff30
0001405550c2  mov      rdi, rax
0001405550c5  test     rax, rax
0001405550c8  je       0x1405550de
0001405550ca  mov      rcx, rax
0001405550cd  call     0x141c578c0
0001405550d2  lea      rax, [rip + 0x2a2ba5f]
0001405550d9  mov      qword ptr [rdi], rax
0001405550dc  jmp      0x1405550e1
0001405550de  mov      rdi, rbp
0001405550e1  mov      rdx, rdi
0001405550e4  mov      qword ptr [rbx + 0x3d0], rdi
0001405550eb  mov      rcx, rbx
0001405550ee  call     0x141c52d10
0001405550f3  xor      edx, edx
0001405550f5  mov      ecx, 0x10
0001405550fa  call     0x141baff30
0001405550ff  mov      rdi, rax
000140555102  test     rax, rax
000140555105  je       0x14055511b
000140555107  mov      rcx, rax
00014055510a  call     0x141c578c0
00014055510f  lea      rax, [rip + 0x2a2bb8a]
000140555116  mov      qword ptr [rdi], rax
000140555119  jmp      0x14055511e
00014055511b  mov      rdi, rbp
00014055511e  mov      rdx, rdi
000140555121  mov      qword ptr [rbx + 0x3d8], rdi
000140555128  mov      rcx, rbx
00014055512b  call     0x141c52d10
000140555130  xor      edx, edx
000140555132  mov      ecx, 0x18
000140555137  call     0x141baff30
00014055513c  mov      rdi, rax
00014055513f  test     rax, rax
000140555142  je       0x140555163
000140555144  mov      rcx, rax
000140555147  call     0x141c578c0
00014055514c  lea      rax, [rip + 0x2a28f9d]
000140555153  mov      qword ptr [rdi], rax
000140555156  lea      rax, [rip + 0x2a2900b]
00014055515d  mov      qword ptr [rdi + 0x10], rax
000140555161  jmp      0x140555166
000140555163  mov      rdi, rbp
000140555166  mov      rdx, rdi
000140555169  mov      qword ptr [rbx + 0x3f8], rdi
000140555170  mov      rcx, rbx
000140555173  call     0x141c52d10
000140555178  xor      edx, edx
00014055517a  mov      ecx, 0x18
00014055517f  call     0x141baff30
000140555184  mov      rdi, rax
000140555187  test     rax, rax
00014055518a  je       0x1405551ab
00014055518c  mov      rcx, rax
00014055518f  call     0x141c578c0
000140555194  lea      rax, [rip + 0x2a29165]
00014055519b  mov      qword ptr [rdi], rax
00014055519e  lea      rax, [rip + 0x2a291d3]
0001405551a5  mov      qword ptr [rdi + 0x10], rax
0001405551a9  jmp      0x1405551ae
0001405551ab  mov      rdi, rbp
0001405551ae  mov      rdx, rdi
0001405551b1  mov      qword ptr [rbx + 0x400], rdi
0001405551b8  mov      rcx, rbx
0001405551bb  call     0x141c52d10
0001405551c0  xor      edx, edx
0001405551c2  mov      ecx, 0x18
0001405551c7  call     0x141baff30
0001405551cc  mov      rdi, rax
0001405551cf  test     rax, rax
0001405551d2  je       0x1405551f3
0001405551d4  mov      rcx, rax
0001405551d7  call     0x141c578c0
0001405551dc  lea      rax, [rip + 0x2a29a35]
0001405551e3  mov      qword ptr [rdi], rax
0001405551e6  lea      rax, [rip + 0x2a29aa3]
0001405551ed  mov      qword ptr [rdi + 0x10], rax
0001405551f1  jmp      0x1405551f6
0001405551f3  mov      rdi, rbp
0001405551f6  mov      rdx, rdi
0001405551f9  mov      qword ptr [rbx + 0x410], rdi
000140555200  mov      rcx, rbx
000140555203  call     0x141c52d10
000140555208  xor      edx, edx
00014055520a  mov      ecx, 0x38
00014055520f  call     0x141baff30
000140555214  mov      rdi, rax
000140555217  test     rax, rax
00014055521a  je       0x140555244
00014055521c  mov      rcx, rax
00014055521f  call     0x141c578c0
000140555224  lea      rax, [rip + 0x2a2ade5]
00014055522b  mov      byte ptr [rdi + 0x30], bpl
00014055522f  mov      qword ptr [rdi], rax
000140555232  mov      qword ptr [rdi + 0x10], rbp
000140555236  mov      qword ptr [rdi + 0x18], rbp
00014055523a  mov      qword ptr [rdi + 0x20], rbp
00014055523e  mov      qword ptr [rdi + 0x28], rbp
000140555242  jmp      0x140555247
000140555244  mov      rdi, rbp
000140555247  mov      rdx, rdi
00014055524a  mov      rcx, rbx
00014055524d  call     0x141c52d10
000140555252  xor      edx, edx
000140555254  mov      ecx, 0xd0
000140555259  call     0x141baff30
00014055525e  test     rax, rax
000140555261  je       0x14055526d
000140555263  mov      rcx, rax
000140555266  call     0x14074a300
00014055526b  jmp      0x140555270
00014055526d  mov      rax, rbp
000140555270  mov      rdx, rax
000140555273  mov      qword ptr [rbx + 0x338], rax
00014055527a  mov      rcx, rbx
00014055527d  call     0x141c52d10
000140555282  mov      rcx, qword ptr [rip + 0x362441f]
000140555289  mov      rdx, rbx
00014055528c  mov      rdi, qword ptr [rbx + 0x338]
000140555293  call     0x14054acf0
000140555298  test     rax, rax
00014055529b  je       0x1405552b0
00014055529d  test     rdi, rdi
0001405552a0  lea      rdx, [rdi + 0x20]
0001405552a4  mov      rcx, rax
0001405552a7  cmove    rdx, rbp
0001405552ab  call     0x140c155d0
0001405552b0  xor      edx, edx
0001405552b2  mov      ecx, 0x68
0001405552b7  call     0x141baff30
0001405552bc  test     rax, rax
0001405552bf  je       0x1405552cb
0001405552c1  mov      rcx, rax
0001405552c4  call     0x14074c5a0
0001405552c9  jmp      0x1405552ce
0001405552cb  mov      rax, rbp
0001405552ce  mov      rdx, rax
0001405552d1  mov      qword ptr [rbx + 0x330], rax
0001405552d8  mov      rcx, rbx
0001405552db  call     0x141c52d10
0001405552e0  xor      edx, edx
0001405552e2  mov      ecx, 0x10
0001405552e7  call     0x141baff30
0001405552ec  test     rax, rax
0001405552ef  je       0x1405552fb
0001405552f1  mov      rcx, rax
0001405552f4  call     0x1406cc9c0
0001405552f9  jmp      0x1405552fe
0001405552fb  mov      rax, rbp
0001405552fe  mov      rdx, rax
000140555301  mov      rcx, rbx
000140555304  call     0x141c52d10
000140555309  mov      rax, qword ptr [rbx + 0x330]
000140555310  test     rax, rax
000140555313  lea      rcx, [rax + 0x60]
000140555317  cmove    rcx, rbp
00014055531b  mov      qword ptr [rsp + 0x30], rcx
000140555320  lea      rcx, [rsp + 0x30]
000140555325  call     0x1405437f0
00014055532a  mov      rax, qword ptr [rsp + 0x30]
00014055532f  movabs   rcx, 0x6c5df24a0815916e
000140555339  xor      rax, 0x6e
00014055533d  xor      edx, edx
00014055533f  add      rax, rcx
000140555342  movabs   rcx, 0x3c1986ede8c2b44a
00014055534c  xor      rax, rcx
00014055534f  movabs   rcx, 0xc2300451bcb9e837
000140555359  ror      rax, 0x10
00014055535d  xor      rax, rcx
000140555360  movabs   rcx, 0x5c04429ca265e813
00014055536a  add      rax, rcx
00014055536d  mov      ecx, 0x980
000140555372  mov      qword ptr [rbx + 0x220], rax
000140555379  call     0x141baff30
00014055537e  test     rax, rax
000140555381  je       0x14055538d
000140555383  mov      rcx, rax
000140555386  call     0x140750b70
00014055538b  jmp      0x140555390
00014055538d  mov      rax, rbp
000140555390  mov      rdx, rax
000140555393  mov      rcx, rbx
000140555396  call     0x141c52d10
00014055539b  xor      edx, edx
00014055539d  mov      ecx, 0x28
0001405553a2  call     0x141baff30
0001405553a7  test     rax, rax
0001405553aa  je       0x1405553b6
0001405553ac  mov      rcx, rax
0001405553af  call     0x1406b4570
0001405553b4  jmp      0x1405553b9
0001405553b6  mov      rax, rbp
0001405553b9  mov      qword ptr [rbx + 0x370], rax
0001405553c0  mov      rdx, rax
0001405553c3  mov      rcx, qword ptr [rip + 0x362a046]
0001405553ca  call     0x141c52d10
0001405553cf  xor      edx, edx
0001405553d1  mov      ecx, 0x10
0001405553d6  call     0x141baff30
0001405553db  test     rax, rax
0001405553de  je       0x1405553ea
0001405553e0  mov      rcx, rax
0001405553e3  call     0x140741560
0001405553e8  jmp      0x1405553ed
0001405553ea  mov      rax, rbp
0001405553ed  mov      qword ptr [rbx + 0x380], rax
0001405553f4  mov      rdx, rax
0001405553f7  mov      rcx, qword ptr [rip + 0x362a012]
0001405553fe  call     0x141c52d10
000140555403  xor      edx, edx
000140555405  mov      ecx, 0x10
00014055540a  call     0x141baff30
00014055540f  mov      rdi, rax
000140555412  test     rax, rax
000140555415  je       0x14055542b
000140555417  mov      rcx, rax
00014055541a  call     0x141c578c0
00014055541f  lea      rax, [rip + 0x2a2a292]
000140555426  mov      qword ptr [rdi], rax
000140555429  jmp      0x14055542e
00014055542b  mov      rdi, rbp
00014055542e  mov      rdx, rdi
000140555431  mov      qword ptr [rbx + 0x3c0], rdi
000140555438  mov      rcx, rbx
00014055543b  call     0x141c52d10
000140555440  xor      edx, edx
000140555442  mov      ecx, 0x10
000140555447  call     0x141baff30
00014055544c  mov      rdi, rax
00014055544f  test     rax, rax
000140555452  je       0x140555468
000140555454  mov      rcx, rax
000140555457  call     0x141c578c0
00014055545c  lea      rax, [rip + 0x2a2a2cd]
000140555463  mov      qword ptr [rdi], rax
000140555466  jmp      0x14055546b
000140555468  mov      rdi, rbp
00014055546b  mov      rdx, rdi
00014055546e  mov      qword ptr [rbx + 0x3b8], rdi
000140555475  mov      rcx, rbx
000140555478  call     0x141c52d10
00014055547d  xor      edx, edx
00014055547f  mov      ecx, 0x30
000140555484  call     0x141baff30
000140555489  test     rax, rax
00014055548c  je       0x140555498
00014055548e  mov      rcx, rax
000140555491  call     0x14061c4c0
000140555496  jmp      0x14055549b
000140555498  mov      rax, rbp
00014055549b  mov      rdx, rax
00014055549e  mov      qword ptr [rbx + 0x3e0], rax
0001405554a5  mov      rcx, rbx
0001405554a8  call     0x141c52d10
0001405554ad  xor      edx, edx
0001405554af  mov      ecx, 0x18
0001405554b4  call     0x141baff30
0001405554b9  mov      rdi, rax
0001405554bc  test     rax, rax
0001405554bf  je       0x1405554e0
0001405554c1  mov      rcx, rax
0001405554c4  call     0x141c578c0
0001405554c9  lea      rax, [rip + 0x2a29638]
0001405554d0  mov      qword ptr [rdi], rax
0001405554d3  lea      rax, [rip + 0x2a296a6]
0001405554da  mov      qword ptr [rdi + 0x10], rax
0001405554de  jmp      0x1405554e3
0001405554e0  mov      rdi, rbp
0001405554e3  mov      rdx, rdi
0001405554e6  mov      qword ptr [rbx + 0x3e8], rdi
0001405554ed  mov      rcx, rbx
0001405554f0  call     0x141c52d10
0001405554f5  xor      edx, edx
0001405554f7  mov      ecx, 0x18
0001405554fc  call     0x141baff30
000140555501  mov      rdi, rax
000140555504  test     rax, rax
000140555507  je       0x140555528
000140555509  mov      rcx, rax
00014055550c  call     0x141c578c0
000140555511  lea      rax, [rip + 0x2a28e70]
000140555518  mov      qword ptr [rdi], rax
00014055551b  lea      rax, [rip + 0x2a28ede]
000140555522  mov      qword ptr [rdi + 0x10], rax
000140555526  jmp      0x14055552b
000140555528  mov      rdi, rbp
00014055552b  mov      rdx, rdi
00014055552e  mov      qword ptr [rbx + 0x3f0], rdi
000140555535  mov      rcx, rbx
000140555538  call     0x141c52d10
00014055553d  xor      edx, edx
00014055553f  mov      ecx, 0x18
000140555544  call     0x141baff30
000140555549  mov      rdi, rax
00014055554c  test     rax, rax
00014055554f  je       0x14055557c
000140555551  xorps    xmm0, xmm0
000140555554  xor      eax, eax
000140555556  movups   xmmword ptr [rdi], xmm0
000140555559  mov      rcx, rdi
00014055555c  mov      qword ptr [rdi + 0x10], rax
000140555560  call     0x141c578c0
000140555565  lea      rax, [rip + 0x2a28c0c]
00014055556c  mov      qword ptr [rdi], rax
00014055556f  lea      rax, [rip + 0x2a28c7a]
000140555576  mov      qword ptr [rdi + 0x10], rax
00014055557a  jmp      0x14055557f
00014055557c  mov      rdi, rbp
00014055557f  mov      rdx, rdi
000140555582  mov      rcx, rbx
000140555585  call     0x141c52d10
00014055558a  xor      edx, edx
00014055558c  mov      ecx, 0x10
000140555591  call     0x141baff30
000140555596  mov      rdi, rax
000140555599  test     rax, rax
00014055559c  je       0x1405555b2
00014055559e  mov      rcx, rax
0001405555a1  call     0x141c578c0
0001405555a6  lea      rax, [rip + 0x2a28a53]
0001405555ad  mov      qword ptr [rdi], rax
0001405555b0  jmp      0x1405555b5
0001405555b2  mov      rdi, rbp
0001405555b5  mov      rdx, rdi
0001405555b8  mov      rcx, rbx
0001405555bb  call     0x141c52d10
0001405555c0  xor      edx, edx
0001405555c2  mov      ecx, 0x10
0001405555c7  call     0x141baff30
0001405555cc  test     rax, rax
0001405555cf  je       0x1405555db
0001405555d1  mov      rcx, rax
0001405555d4  call     0x14071a570
0001405555d9  jmp      0x1405555de
0001405555db  mov      rax, rbp
0001405555de  mov      rdx, rax
0001405555e1  mov      rcx, rbx
0001405555e4  call     0x141c52d10
0001405555e9  xor      edx, edx
0001405555eb  mov      ecx, 0x18
0001405555f0  call     0x141baff30
0001405555f5  mov      rdi, rax
0001405555f8  test     rax, rax
0001405555fb  je       0x14055561c
0001405555fd  mov      rcx, rax
000140555600  call     0x141c578c0
000140555605  lea      rax, [rip + 0x2a29484]
00014055560c  mov      qword ptr [rdi], rax
00014055560f  lea      rax, [rip + 0x2a28b52]
000140555616  mov      qword ptr [rdi + 0x10], rax
00014055561a  jmp      0x14055561f
00014055561c  mov      rdi, rbp
00014055561f  mov      rdx, rdi
000140555622  mov      qword ptr [rbx + 0x420], rdi
000140555629  mov      rcx, rbx
00014055562c  call     0x141c52d10
000140555631  xor      edx, edx
000140555633  mov      ecx, 0x10
000140555638  call     0x141baff30
00014055563d  mov      rdi, rax
000140555640  test     rax, rax
000140555643  je       0x140555659
000140555645  mov      rcx, rax
000140555648  call     0x141c578c0
00014055564d  lea      rax, [rip + 0x2a2b55c]
000140555654  mov      qword ptr [rdi], rax
000140555657  jmp      0x14055565c
000140555659  mov      rdi, rbp
00014055565c  mov      rdx, rdi
00014055565f  mov      qword ptr [rbx + 0x428], rdi
000140555666  mov      rcx, rbx
000140555669  call     0x141c52d10
00014055566e  xor      edx, edx
000140555670  mov      ecx, 0x10
000140555675  call     0x141baff30
00014055567a  mov      rdi, rax
00014055567d  test     rax, rax
000140555680  je       0x140555696
000140555682  mov      rcx, rax
000140555685  call     0x141c578c0
00014055568a  lea      rax, [rip + 0x2a29c8f]
000140555691  mov      qword ptr [rdi], rax
000140555694  jmp      0x140555699
000140555696  mov      rdi, rbp
000140555699  mov      rdx, rdi
00014055569c  mov      qword ptr [rbx + 0x430], rdi
0001405556a3  mov      rcx, rbx
0001405556a6  call     0x141c52d10
0001405556ab  xor      edx, edx
0001405556ad  mov      ecx, 0x10
0001405556b2  call     0x141baff30
0001405556b7  mov      rdi, rax
0001405556ba  test     rax, rax
0001405556bd  je       0x1405556d3
0001405556bf  mov      rcx, rax
0001405556c2  call     0x141c578c0
0001405556c7  lea      rax, [rip + 0x2a29b02]
0001405556ce  mov      qword ptr [rdi], rax
0001405556d1  jmp      0x1405556d6
0001405556d3  mov      rdi, rbp
0001405556d6  mov      rdx, rdi
0001405556d9  mov      qword ptr [rbx + 0x438], rdi
0001405556e0  mov      rcx, rbx
0001405556e3  call     0x141c52d10
0001405556e8  mov      rax, qword ptr [rip + 0x3629d21]
0001405556ef  mov      rcx, qword ptr [rax + 0x368]
0001405556f6  test     rcx, rcx
0001405556f9  lea      rdx, [rcx + 0x10]
0001405556fd  mov      rcx, rbx
000140555700  cmove    rdx, rbp
000140555704  call     0x140bc7590
000140555709  mov      rax, qword ptr [rip + 0x3629d00]
000140555710  mov      rcx, qword ptr [rax + 0x288]
000140555717  test     rcx, rcx
00014055571a  lea      rdx, [rcx + 0x10]
00014055571e  mov      rcx, rbx
000140555721  cmove    rdx, rbp
000140555725  call     0x140bc7590
00014055572a  mov      rax, qword ptr [rip + 0x3629cdf]
000140555731  mov      rcx, qword ptr [rax + 0x2e8]
000140555738  test     rcx, rcx
00014055573b  lea      rdx, [rcx + 0x10]
00014055573f  mov      rcx, rbx
000140555742  cmove    rdx, rbp
000140555746  call     0x140bc7590
00014055574b  mov      rax, qword ptr [rip + 0x3629cbe]
000140555752  mov      rcx, qword ptr [rax + 0x2d8]
000140555759  test     rcx, rcx
00014055575c  lea      rdx, [rcx + 0x10]
000140555760  mov      rcx, rbx
000140555763  cmove    rdx, rbp
000140555767  call     0x140bc7590
00014055576c  mov      rax, qword ptr [rip + 0x3629c9d]
000140555773  mov      rcx, qword ptr [rax + 0x300]
00014055577a  test     rcx, rcx
00014055577d  lea      rdx, [rcx + 0x10]
000140555781  mov      rcx, rbx
000140555784  cmove    rdx, rbp
000140555788  call     0x140bc7590
00014055578d  mov      rax, qword ptr [rip + 0x3629c7c]
000140555794  mov      rcx, qword ptr [rax + 0x2e0]
00014055579b  test     rcx, rcx
00014055579e  lea      rdx, [rcx + 0x10]
0001405557a2  mov      rcx, rbx
0001405557a5  cmove    rdx, rbp
0001405557a9  call     0x140bc7590
0001405557ae  mov      rax, qword ptr [rip + 0x3629c5b]
0001405557b5  mov      rcx, qword ptr [rax + 0x270]
0001405557bc  test     rcx, rcx
0001405557bf  lea      rdx, [rcx + 0x10]
0001405557c3  mov      rcx, rbx
0001405557c6  cmove    rdx, rbp
0001405557ca  call     0x140bc7590
0001405557cf  mov      rax, qword ptr [rip + 0x3629c3a]
0001405557d6  mov      rcx, qword ptr [rax + 0x238]
0001405557dd  test     rcx, rcx
0001405557e0  lea      rdx, [rcx + 0x10]
0001405557e4  mov      rcx, rbx
0001405557e7  cmove    rdx, rbp
0001405557eb  call     0x140bc7590
0001405557f0  mov      rax, qword ptr [rip + 0x3629c19]
0001405557f7  mov      rcx, qword ptr [rax + 0x3b0]
0001405557fe  test     rcx, rcx
000140555801  lea      rdx, [rcx + 0x10]
000140555805  mov      rcx, rbx
000140555808  cmove    rdx, rbp
00014055580c  call     0x140bc7590
000140555811  mov      rax, qword ptr [rip + 0x3629bf8]
000140555818  mov      rcx, qword ptr [rax + 0x250]
00014055581f  test     rcx, rcx
000140555822  lea      rdx, [rcx + 0x10]
000140555826  mov      rcx, rbx
000140555829  cmove    rdx, rbp
00014055582d  call     0x140bc7590
000140555832  mov      rax, qword ptr [rip + 0x3629bd7]
000140555839  mov      rcx, qword ptr [rax + 0x240]
000140555840  test     rcx, rcx
000140555843  lea      rdx, [rcx + 0x10]
000140555847  mov      rcx, rbx
00014055584a  cmove    rdx, rbp
00014055584e  call     0x140bc7590
000140555853  mov      rax, qword ptr [rip + 0x3629bb6]
00014055585a  mov      rcx, qword ptr [rax + 0x290]
000140555861  test     rcx, rcx
000140555864  lea      rdx, [rcx + 0x10]
000140555868  mov      rcx, rbx
00014055586b  cmove    rdx, rbp
00014055586f  call     0x140bc7590
000140555874  mov      rax, qword ptr [rip + 0x3629b95]
00014055587b  mov      rcx, qword ptr [rax + 0x248]
000140555882  test     rcx, rcx
000140555885  lea      rdx, [rcx + 0x10]
000140555889  mov      rcx, rbx
00014055588c  cmove    rdx, rbp
000140555890  call     0x140bc7590
000140555895  mov      rax, qword ptr [rip + 0x3629b74]
00014055589c  mov      rcx, qword ptr [rax + 0x398]
0001405558a3  test     rcx, rcx
0001405558a6  lea      rdx, [rcx + 0x10]
0001405558aa  mov      rcx, rbx
0001405558ad  cmove    rdx, rbp
0001405558b1  call     0x140bc7590
0001405558b6  mov      rax, qword ptr [rip + 0x3629b53]
0001405558bd  mov      rcx, qword ptr [rax + 0x3e0]
0001405558c4  test     rcx, rcx
0001405558c7  lea      rdx, [rcx + 0x10]
0001405558cb  mov      rcx, rbx
0001405558ce  cmove    rdx, rbp
0001405558d2  call     0x140bc7590
0001405558d7  mov      rax, qword ptr [rip + 0x3629b32]
0001405558de  mov      rcx, qword ptr [rax + 0x3e8]
0001405558e5  test     rcx, rcx
0001405558e8  lea      rdx, [rcx + 0x10]
0001405558ec  mov      rcx, rbx
0001405558ef  cmove    rdx, rbp
0001405558f3  call     0x140bc7590
0001405558f8  mov      rax, qword ptr [rip + 0x3629b11]
0001405558ff  mov      rcx, qword ptr [rax + 0x3f0]
000140555906  test     rcx, rcx
000140555909  lea      rdx, [rcx + 0x10]
00014055590d  mov      rcx, rbx
000140555910  cmove    rdx, rbp
000140555914  call     0x140bc7590
000140555919  mov      rax, qword ptr [rip + 0x3629af0]
000140555920  mov      rcx, qword ptr [rax + 0x3f8]
000140555927  test     rcx, rcx
00014055592a  lea      rdx, [rcx + 0x10]
00014055592e  mov      rcx, rbx
000140555931  cmove    rdx, rbp
000140555935  call     0x140bc7590
00014055593a  mov      rax, qword ptr [rip + 0x3629acf]
000140555941  mov      rcx, qword ptr [rax + 0x400]
000140555948  test     rcx, rcx
00014055594b  lea      rdx, [rcx + 0x10]
00014055594f  mov      rcx, rbx
000140555952  cmove    rdx, rbp
000140555956  call     0x140bc7590
00014055595b  mov      rax, qword ptr [rip + 0x3629aae]
000140555962  mov      rcx, qword ptr [rax + 0x410]
000140555969  test     rcx, rcx
00014055596c  lea      rdx, [rcx + 0x10]
000140555970  mov      rcx, rbx
000140555973  cmove    rdx, rbp
000140555977  call     0x140bc7590
00014055597c  cmp      qword ptr [rsi + 0xe0], rbp
000140555983  je       0x1405559a4
000140555985  mov      rax, qword ptr [rip + 0x3629a84]
00014055598c  mov      rdx, qword ptr [rax + 0x268]
000140555993  test     rdx, rdx
000140555996  je       0x1405559a4
000140555998  add      rdx, 0x10
00014055599c  mov      rcx, rbx
00014055599f  call     0x140bc7590
0001405559a4  mov      rbx, qword ptr [rsp + 0x38]
0001405559a9  mov      rbp, qword ptr [rsp + 0x40]
0001405559ae  mov      rsi, qword ptr [rsp + 0x48]
0001405559b3  add      rsp, 0x20
0001405559b7  pop      rdi
0001405559b8  ret      
