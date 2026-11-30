; 0x142cd7200..0x142cd75c5 linear .pdata disassembly
0000000142cd7200  488bc4               mov      rax, rsp
0000000142cd7203  48895810             mov      qword ptr [rax + 0x10], rbx
0000000142cd7207  48897818             mov      qword ptr [rax + 0x18], rdi
0000000142cd720b  55                   push     rbp
0000000142cd720c  488da818f3ffff       lea      rbp, [rax - 0xce8]
0000000142cd7213  4881ece00d0000       sub      rsp, 0xde0
0000000142cd721a  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cd721e  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cd7222  488b0517edde00       mov      rax, qword ptr [rip + 0xdeed17]
0000000142cd7229  4833c4               xor      rax, rsp
0000000142cd722c  488985b00c0000       mov      qword ptr [rbp + 0xcb0], rax
0000000142cd7233  f30f100565a52a00     movss    xmm0, dword ptr [rip + 0x2aa565]
0000000142cd723b  498bd9               mov      rbx, r9
0000000142cd723e  410f1020             movups   xmm4, xmmword ptr [r8]
0000000142cd7242  488bf9               mov      rdi, rcx
0000000142cd7245  0f5f2574509100       maxps    xmm4, xmmword ptr [rip + 0x915074]
0000000142cd724c  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd7254  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142cd7259  0f28f4               movaps   xmm6, xmm4
0000000142cd725c  0f28ec               movaps   xmm5, xmm4
0000000142cd725f  0f57e8               xorps    xmm5, xmm0
0000000142cd7262  0fc6f455             shufps   xmm6, xmm4, 0x55
0000000142cd7266  f30f10cd             movss    xmm1, xmm5
0000000142cd726a  0f28d6               movaps   xmm2, xmm6
0000000142cd726d  0f57d0               xorps    xmm2, xmm0
0000000142cd7270  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd7274  f30f10ca             movss    xmm1, xmm2
0000000142cd7278  0f28fc               movaps   xmm7, xmm4
0000000142cd727b  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd727f  0fc6fcaa             shufps   xmm7, xmm4, 0xaa
0000000142cd7283  0f28df               movaps   xmm3, xmm7
0000000142cd7286  0f57d8               xorps    xmm3, xmm0
0000000142cd7289  f30f10cb             movss    xmm1, xmm3
0000000142cd728d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd7291  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cd7296  0f298d300c0000       movaps   xmmword ptr [rbp + 0xc30], xmm1
0000000142cd729d  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd72a5  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd72aa  f30f10c4             movss    xmm0, xmm4
0000000142cd72ae  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd72b2  f30f10c2             movss    xmm0, xmm2
0000000142cd72b6  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd72ba  f30f10c3             movss    xmm0, xmm3
0000000142cd72be  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd72c2  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd72c7  0f2985400c0000       movaps   xmmword ptr [rbp + 0xc40], xmm0
0000000142cd72ce  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd72d6  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142cd72db  f30f10cc             movss    xmm1, xmm4
0000000142cd72df  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd72e3  f30f10ca             movss    xmm1, xmm2
0000000142cd72e7  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd72eb  f30f10cf             movss    xmm1, xmm7
0000000142cd72ef  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd72f3  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cd72f8  0f298d500c0000       movaps   xmmword ptr [rbp + 0xc50], xmm1
0000000142cd72ff  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd7307  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd730c  f30f10c5             movss    xmm0, xmm5
0000000142cd7310  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd7314  f30f10c2             movss    xmm0, xmm2
0000000142cd7318  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd731c  f30f10c7             movss    xmm0, xmm7
0000000142cd7320  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd7324  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd7329  0f2985600c0000       movaps   xmmword ptr [rbp + 0xc60], xmm0
0000000142cd7330  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd7338  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142cd733d  f30f10cd             movss    xmm1, xmm5
0000000142cd7341  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd7345  f30f10ce             movss    xmm1, xmm6
0000000142cd7349  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd734d  f30f10cb             movss    xmm1, xmm3
0000000142cd7351  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd7355  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cd735a  0f298d700c0000       movaps   xmmword ptr [rbp + 0xc70], xmm1
0000000142cd7361  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd7369  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd736e  f30f10c4             movss    xmm0, xmm4
0000000142cd7372  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd7376  f30f10c6             movss    xmm0, xmm6
0000000142cd737a  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd737e  f30f10c3             movss    xmm0, xmm3
0000000142cd7382  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd7386  0f29442420           movaps   xmmword ptr [rsp + 0x20], xmm0
0000000142cd738b  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd7393  0f284c2420           movaps   xmm1, xmmword ptr [rsp + 0x20]
0000000142cd7398  f30f10cc             movss    xmm1, xmm4
0000000142cd739c  0f2985800c0000       movaps   xmmword ptr [rbp + 0xc80], xmm0
0000000142cd73a3  0fc6c9e1             shufps   xmm1, xmm1, 0xe1
0000000142cd73a7  f30f10ce             movss    xmm1, xmm6
0000000142cd73ab  0fc6c9c6             shufps   xmm1, xmm1, 0xc6
0000000142cd73af  0f105a10             movups   xmm3, xmmword ptr [rdx + 0x10]
0000000142cd73b3  488d85500c0000       lea      rax, [rbp + 0xc50]
0000000142cd73ba  f30f10cf             movss    xmm1, xmm7
0000000142cd73be  0f28e3               movaps   xmm4, xmm3
0000000142cd73c1  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd73c5  b902000000           mov      ecx, 2
0000000142cd73ca  0f294c2420           movaps   xmmword ptr [rsp + 0x20], xmm1
0000000142cd73cf  c744242c00000000     mov      dword ptr [rsp + 0x2c], 0
0000000142cd73d7  0f28442420           movaps   xmm0, xmmword ptr [rsp + 0x20]
0000000142cd73dc  f30f10c5             movss    xmm0, xmm5
0000000142cd73e0  0f298d900c0000       movaps   xmmword ptr [rbp + 0xc90], xmm1
0000000142cd73e7  0fc6c0e1             shufps   xmm0, xmm0, 0xe1
0000000142cd73eb  0f28eb               movaps   xmm5, xmm3
0000000142cd73ee  f30f10c6             movss    xmm0, xmm6
0000000142cd73f2  0fc6e3c9             shufps   xmm4, xmm3, 0xc9
0000000142cd73f6  0f1032               movups   xmm6, xmmword ptr [rdx]
0000000142cd73f9  0fc6c0c6             shufps   xmm0, xmm0, 0xc6
0000000142cd73fd  f30f10c7             movss    xmm0, xmm7
0000000142cd7401  0fc6ebff             shufps   xmm5, xmm3, 0xff
0000000142cd7405  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd7409  0f2985a00c0000       movaps   xmmword ptr [rbp + 0xca0], xmm0
0000000142cd7410  0f1050e0             movups   xmm2, xmmword ptr [rax - 0x20]
0000000142cd7414  0f28ca               movaps   xmm1, xmm2
0000000142cd7417  0f28c2               movaps   xmm0, xmm2
0000000142cd741a  0f59c4               mulps    xmm0, xmm4
0000000142cd741d  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd7421  0f59cb               mulps    xmm1, xmm3
0000000142cd7424  0f5cc8               subps    xmm1, xmm0
0000000142cd7427  0f28c2               movaps   xmm0, xmm2
0000000142cd742a  0f59c5               mulps    xmm0, xmm5
0000000142cd742d  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd7431  0f58c8               addps    xmm1, xmm0
0000000142cd7434  0f28c1               movaps   xmm0, xmm1
0000000142cd7437  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd743b  0f59c3               mulps    xmm0, xmm3
0000000142cd743e  0f59cc               mulps    xmm1, xmm4
0000000142cd7441  0f5cc1               subps    xmm0, xmm1
0000000142cd7444  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd7448  0f58c0               addps    xmm0, xmm0
0000000142cd744b  0f58c2               addps    xmm0, xmm2
0000000142cd744e  0f1050f0             movups   xmm2, xmmword ptr [rax - 0x10]
0000000142cd7452  0f28ca               movaps   xmm1, xmm2
0000000142cd7455  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd7459  0f59cb               mulps    xmm1, xmm3
0000000142cd745c  0f58c6               addps    xmm0, xmm6
0000000142cd745f  0f1140e0             movups   xmmword ptr [rax - 0x20], xmm0
0000000142cd7463  0f28c2               movaps   xmm0, xmm2
0000000142cd7466  0f59c4               mulps    xmm0, xmm4
0000000142cd7469  0f5cc8               subps    xmm1, xmm0
0000000142cd746c  0f28c2               movaps   xmm0, xmm2
0000000142cd746f  0f59c5               mulps    xmm0, xmm5
0000000142cd7472  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd7476  0f58c8               addps    xmm1, xmm0
0000000142cd7479  0f28c1               movaps   xmm0, xmm1
0000000142cd747c  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd7480  0f59c3               mulps    xmm0, xmm3
0000000142cd7483  0f59cc               mulps    xmm1, xmm4
0000000142cd7486  0f5cc1               subps    xmm0, xmm1
0000000142cd7489  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd748d  0f58c0               addps    xmm0, xmm0
0000000142cd7490  0f58c2               addps    xmm0, xmm2
0000000142cd7493  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cd7496  0f28ca               movaps   xmm1, xmm2
0000000142cd7499  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd749d  0f59cb               mulps    xmm1, xmm3
0000000142cd74a0  0f58c6               addps    xmm0, xmm6
0000000142cd74a3  0f1140f0             movups   xmmword ptr [rax - 0x10], xmm0
0000000142cd74a7  0f28c2               movaps   xmm0, xmm2
0000000142cd74aa  0f59c4               mulps    xmm0, xmm4
0000000142cd74ad  0f5cc8               subps    xmm1, xmm0
0000000142cd74b0  0f28c2               movaps   xmm0, xmm2
0000000142cd74b3  0f59c5               mulps    xmm0, xmm5
0000000142cd74b6  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd74ba  0f58c8               addps    xmm1, xmm0
0000000142cd74bd  0f28c1               movaps   xmm0, xmm1
0000000142cd74c0  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd74c4  0f59c3               mulps    xmm0, xmm3
0000000142cd74c7  0f59cc               mulps    xmm1, xmm4
0000000142cd74ca  0f5cc1               subps    xmm0, xmm1
0000000142cd74cd  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd74d1  0f58c0               addps    xmm0, xmm0
0000000142cd74d4  0f58c2               addps    xmm0, xmm2
0000000142cd74d7  0f105010             movups   xmm2, xmmword ptr [rax + 0x10]
0000000142cd74db  0f28ca               movaps   xmm1, xmm2
0000000142cd74de  0fc6cac9             shufps   xmm1, xmm2, 0xc9
0000000142cd74e2  0f59cb               mulps    xmm1, xmm3
0000000142cd74e5  0f58c6               addps    xmm0, xmm6
0000000142cd74e8  0f1100               movups   xmmword ptr [rax], xmm0
0000000142cd74eb  0f28c2               movaps   xmm0, xmm2
0000000142cd74ee  0f59c4               mulps    xmm0, xmm4
0000000142cd74f1  0f5cc8               subps    xmm1, xmm0
0000000142cd74f4  0f28c2               movaps   xmm0, xmm2
0000000142cd74f7  0f59c5               mulps    xmm0, xmm5
0000000142cd74fa  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd74fe  0f58c8               addps    xmm1, xmm0
0000000142cd7501  0f28c1               movaps   xmm0, xmm1
0000000142cd7504  0fc6c1c9             shufps   xmm0, xmm1, 0xc9
0000000142cd7508  0f59c3               mulps    xmm0, xmm3
0000000142cd750b  0f59cc               mulps    xmm1, xmm4
0000000142cd750e  0f5cc1               subps    xmm0, xmm1
0000000142cd7511  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd7515  0f58c0               addps    xmm0, xmm0
0000000142cd7518  0f58c2               addps    xmm0, xmm2
0000000142cd751b  0f58c6               addps    xmm0, xmm6
0000000142cd751e  0f114010             movups   xmmword ptr [rax + 0x10], xmm0
0000000142cd7522  4883c040             add      rax, 0x40
0000000142cd7526  4883e901             sub      rcx, 1
0000000142cd752a  0f85e0feffff         jne      0x142cd7410
0000000142cd7530  488d4c2430           lea      rcx, [rsp + 0x30]
0000000142cd7535  e8666e0200           call     0x142cfe3a0
0000000142cd753a  488d85300c0000       lea      rax, [rbp + 0xc30]
0000000142cd7541  c744243808000000     mov      dword ptr [rsp + 0x38], 8
0000000142cd7549  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cd754e  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000142cd7553  c744243c08000000     mov      dword ptr [rsp + 0x3c], 8
0000000142cd755b  e8106e0200           call     0x142cfe370
0000000142cd7560  488d542430           lea      rdx, [rsp + 0x30]
0000000142cd7565  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cd756a  e801750200           call     0x142cfea70
0000000142cd756f  84c0                 test     al, al
0000000142cd7571  7504                 jne      0x142cd7577
0000000142cd7573  32db                 xor      bl, bl
0000000142cd7575  eb13                 jmp      0x142cd758a
0000000142cd7577  4c8bc3               mov      r8, rbx
0000000142cd757a  488d542460           lea      rdx, [rsp + 0x60]
0000000142cd757f  488bcf               mov      rcx, rdi
0000000142cd7582  e8d90c0000           call     0x142cd8260
0000000142cd7587  0fb6d8               movzx    ebx, al
0000000142cd758a  488d4c2460           lea      rcx, [rsp + 0x60]
0000000142cd758f  e84c6e0200           call     0x142cfe3e0
0000000142cd7594  0fb6c3               movzx    eax, bl
0000000142cd7597  488b8db00c0000       mov      rcx, qword ptr [rbp + 0xcb0]
0000000142cd759e  4833cc               xor      rcx, rsp
0000000142cd75a1  e89ac79eff           call     0x1426c3d40
0000000142cd75a6  4c8d9c24e00d0000     lea      r11, [rsp + 0xde0]
0000000142cd75ae  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
0000000142cd75b2  498b7b20             mov      rdi, qword ptr [r11 + 0x20]
0000000142cd75b6  410f2873f0           movaps   xmm6, xmmword ptr [r11 - 0x10]
0000000142cd75bb  410f287be0           movaps   xmm7, xmmword ptr [r11 - 0x20]
0000000142cd75c0  498be3               mov      rsp, r11
0000000142cd75c3  5d                   pop      rbp
0000000142cd75c4  c3                   ret      
