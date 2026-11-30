; 0x142cd17a0..0x142cd1bad linear .pdata disassembly
0000000142cd17a0  488bc4               mov      rax, rsp
0000000142cd17a3  4881eca8000000       sub      rsp, 0xa8
0000000142cd17aa  0f2970e8             movaps   xmmword ptr [rax - 0x18], xmm6
0000000142cd17ae  0f2978d8             movaps   xmmword ptr [rax - 0x28], xmm7
0000000142cd17b2  440f2940c8           movaps   xmmword ptr [rax - 0x38], xmm8
0000000142cd17b7  440f2948b8           movaps   xmmword ptr [rax - 0x48], xmm9
0000000142cd17bc  440f2950a8           movaps   xmmword ptr [rax - 0x58], xmm10
0000000142cd17c1  440f295898           movaps   xmmword ptr [rax - 0x68], xmm11
0000000142cd17c6  450f1018             movups   xmm11, xmmword ptr [r8]
0000000142cd17ca  440f296088           movaps   xmmword ptr [rax - 0x78], xmm12
0000000142cd17cf  488b8424e0000000     mov      rax, qword ptr [rsp + 0xe0]
0000000142cd17d7  440f296c2420         movaps   xmmword ptr [rsp + 0x20], xmm13
0000000142cd17dd  450f1029             movups   xmm13, xmmword ptr [r9]
0000000142cd17e1  440f29742410         movaps   xmmword ptr [rsp + 0x10], xmm14
0000000142cd17e7  410f28cd             movaps   xmm1, xmm13
0000000142cd17eb  0f1030               movups   xmm6, xmmword ptr [rax]
0000000142cd17ee  410f5ccb             subps    xmm1, xmm11
0000000142cd17f2  488b8424d8000000     mov      rax, qword ptr [rsp + 0xd8]
0000000142cd17fa  440f2835fe312b00     movaps   xmm14, xmmword ptr [rip + 0x2b31fe]
0000000142cd1802  440f293c24           movaps   xmmword ptr [rsp], xmm15
0000000142cd1807  440f103a             movups   xmm15, xmmword ptr [rdx]
0000000142cd180b  440f1010             movups   xmm10, xmmword ptr [rax]
0000000142cd180f  488b8424e8000000     mov      rax, qword ptr [rsp + 0xe8]
0000000142cd1817  410f28c2             movaps   xmm0, xmm10
0000000142cd181b  0f5cc6               subps    xmm0, xmm6
0000000142cd181e  450f28c2             movaps   xmm8, xmm10
0000000142cd1822  0f1010               movups   xmm2, xmmword ptr [rax]
0000000142cd1825  488b8424d0000000     mov      rax, qword ptr [rsp + 0xd0]
0000000142cd182d  440f5ec0             divps    xmm8, xmm0
0000000142cd1831  440f1020             movups   xmm12, xmmword ptr [rax]
0000000142cd1835  410f28c2             movaps   xmm0, xmm10
0000000142cd1839  440f59c1             mulps    xmm8, xmm1
0000000142cd183d  0f28ca               movaps   xmm1, xmm2
0000000142cd1840  410fc2c601           cmpltps  xmm0, xmm14
0000000142cd1845  0f50c0               movmskps eax, xmm0
0000000142cd1848  410fc2ce01           cmpltps  xmm1, xmm14
0000000142cd184d  450f58c3             addps    xmm8, xmm11
0000000142cd1851  83f80f               cmp      eax, 0xf
0000000142cd1854  0f50c1               movmskps eax, xmm1
0000000142cd1857  0f8562010000         jne      0x142cd19bf
0000000142cd185d  83f80f               cmp      eax, 0xf
0000000142cd1860  0f8507010000         jne      0x142cd196d
0000000142cd1866  0f283d83b69100       movaps   xmm7, xmmword ptr [rip + 0x91b683]
0000000142cd186d  0f28c6               movaps   xmm0, xmm6
0000000142cd1870  0f5cc2               subps    xmm0, xmm2
0000000142cd1873  410f28cc             movaps   xmm1, xmm12
0000000142cd1877  410f5ccd             subps    xmm1, xmm13
0000000142cd187b  0f28e7               movaps   xmm4, xmm7
0000000142cd187e  0f59255bb69100       mulps    xmm4, xmmword ptr [rip + 0x91b65b]
0000000142cd1885  0f59ff               mulps    xmm7, xmm7
0000000142cd1888  0f5ef0               divps    xmm6, xmm0
0000000142cd188b  0f59f1               mulps    xmm6, xmm1
0000000142cd188e  410f28cb             movaps   xmm1, xmm11
0000000142cd1892  410f5cc8             subps    xmm1, xmm8
0000000142cd1896  410f58f5             addps    xmm6, xmm13
0000000142cd189a  0f28d9               movaps   xmm3, xmm1
0000000142cd189d  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd18a1  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000142cd18a5  0f28d6               movaps   xmm2, xmm6
0000000142cd18a8  410f5cd0             subps    xmm2, xmm8
0000000142cd18ac  0f28c2               movaps   xmm0, xmm2
0000000142cd18af  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142cd18b3  0f59d8               mulps    xmm3, xmm0
0000000142cd18b6  410f28c7             movaps   xmm0, xmm15
0000000142cd18ba  410f5cc0             subps    xmm0, xmm8
0000000142cd18be  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd18c2  0f59ca               mulps    xmm1, xmm2
0000000142cd18c5  410f28d4             movaps   xmm2, xmm12
0000000142cd18c9  0f5cd6               subps    xmm2, xmm6
0000000142cd18cc  0f5cd9               subps    xmm3, xmm1
0000000142cd18cf  410f28cb             movaps   xmm1, xmm11
0000000142cd18d3  0f5cce               subps    xmm1, xmm6
0000000142cd18d6  0f59d8               mulps    xmm3, xmm0
0000000142cd18d9  0f28eb               movaps   xmm5, xmm3
0000000142cd18dc  0f28c3               movaps   xmm0, xmm3
0000000142cd18df  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd18e3  0fc6eb55             shufps   xmm5, xmm3, 0x55
0000000142cd18e7  0f58e8               addps    xmm5, xmm0
0000000142cd18ea  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd18ee  0f28c2               movaps   xmm0, xmm2
0000000142cd18f1  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142cd18f5  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd18f9  0f58eb               addps    xmm5, xmm3
0000000142cd18fc  0f28d9               movaps   xmm3, xmm1
0000000142cd18ff  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd1903  0f59d8               mulps    xmm3, xmm0
0000000142cd1906  410f28c7             movaps   xmm0, xmm15
0000000142cd190a  0f5cc6               subps    xmm0, xmm6
0000000142cd190d  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000142cd1911  0f59ca               mulps    xmm1, xmm2
0000000142cd1914  0f59ec               mulps    xmm5, xmm4
0000000142cd1917  0f5cd9               subps    xmm3, xmm1
0000000142cd191a  0f28cd               movaps   xmm1, xmm5
0000000142cd191d  0f59ef               mulps    xmm5, xmm7
0000000142cd1920  410f58ce             addps    xmm1, xmm14
0000000142cd1924  0f59d8               mulps    xmm3, xmm0
0000000142cd1927  440f28cb             movaps   xmm9, xmm3
0000000142cd192b  0f28c3               movaps   xmm0, xmm3
0000000142cd192e  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd1932  440fc6cb55           shufps   xmm9, xmm3, 0x55
0000000142cd1937  440f58c8             addps    xmm9, xmm0
0000000142cd193b  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd193f  0f28c6               movaps   xmm0, xmm6
0000000142cd1942  410f58f4             addps    xmm6, xmm12
0000000142cd1946  410f58c0             addps    xmm0, xmm8
0000000142cd194a  440f58cb             addps    xmm9, xmm3
0000000142cd194e  410f58f3             addps    xmm6, xmm11
0000000142cd1952  410f58c3             addps    xmm0, xmm11
0000000142cd1956  440f59cc             mulps    xmm9, xmm4
0000000142cd195a  410f58c7             addps    xmm0, xmm15
0000000142cd195e  410f28d1             movaps   xmm2, xmm9
0000000142cd1962  0f59c5               mulps    xmm0, xmm5
0000000142cd1965  0f5801               addps    xmm0, xmmword ptr [rcx]
0000000142cd1968  e9e8010000           jmp      0x142cd1b55
0000000142cd196d  410f28c2             movaps   xmm0, xmm10
0000000142cd1971  450f5ce3             subps    xmm12, xmm11
0000000142cd1975  0f5cc2               subps    xmm0, xmm2
0000000142cd1978  410f28f2             movaps   xmm6, xmm10
0000000142cd197c  410f28d3             movaps   xmm2, xmm11
0000000142cd1980  410f5cd0             subps    xmm2, xmm8
0000000142cd1984  0f5ef0               divps    xmm6, xmm0
0000000142cd1987  0f28c2               movaps   xmm0, xmm2
0000000142cd198a  410f59f4             mulps    xmm6, xmm12
0000000142cd198e  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142cd1992  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd1996  410f58f3             addps    xmm6, xmm11
0000000142cd199a  0f28de               movaps   xmm3, xmm6
0000000142cd199d  410f58f0             addps    xmm6, xmm8
0000000142cd19a1  410f5cd8             subps    xmm3, xmm8
0000000142cd19a5  410f58f3             addps    xmm6, xmm11
0000000142cd19a9  0f28cb               movaps   xmm1, xmm3
0000000142cd19ac  0fc6cbc9             shufps   xmm1, xmm3, 0xc9
0000000142cd19b0  0fc6dbd2             shufps   xmm3, xmm3, 0xd2
0000000142cd19b4  0f59da               mulps    xmm3, xmm2
0000000142cd19b7  0f59c8               mulps    xmm1, xmm0
0000000142cd19ba  e94f010000           jmp      0x142cd1b0e
0000000142cd19bf  83f80f               cmp      eax, 0xf
0000000142cd19c2  0f85f8000000         jne      0x142cd1ac0
0000000142cd19c8  0f283d21b59100       movaps   xmm7, xmmword ptr [rip + 0x91b521]
0000000142cd19cf  410f28c2             movaps   xmm0, xmm10
0000000142cd19d3  0f5cc2               subps    xmm0, xmm2
0000000142cd19d6  410f28cc             movaps   xmm1, xmm12
0000000142cd19da  410f5ccb             subps    xmm1, xmm11
0000000142cd19de  410f28e4             movaps   xmm4, xmm12
0000000142cd19e2  410f5ce0             subps    xmm4, xmm8
0000000142cd19e6  410f28ef             movaps   xmm5, xmm15
0000000142cd19ea  410f5ce8             subps    xmm5, xmm8
0000000142cd19ee  0f28d7               movaps   xmm2, xmm7
0000000142cd19f1  0f5915e8b49100       mulps    xmm2, xmmword ptr [rip + 0x91b4e8]
0000000142cd19f8  440f5ed0             divps    xmm10, xmm0
0000000142cd19fc  0f28dc               movaps   xmm3, xmm4
0000000142cd19ff  0f59ff               mulps    xmm7, xmm7
0000000142cd1a02  440f59d1             mulps    xmm10, xmm1
0000000142cd1a06  410f28c5             movaps   xmm0, xmm13
0000000142cd1a0a  410f5cc0             subps    xmm0, xmm8
0000000142cd1a0e  0fc6dcd2             shufps   xmm3, xmm4, 0xd2
0000000142cd1a12  0fc6e4c9             shufps   xmm4, xmm4, 0xc9
0000000142cd1a16  450f58d3             addps    xmm10, xmm11
0000000142cd1a1a  0f28c8               movaps   xmm1, xmm0
0000000142cd1a1d  0fc6c8d2             shufps   xmm1, xmm0, 0xd2
0000000142cd1a21  0fc6c0c9             shufps   xmm0, xmm0, 0xc9
0000000142cd1a25  0f59c3               mulps    xmm0, xmm3
0000000142cd1a28  0f59cc               mulps    xmm1, xmm4
0000000142cd1a2b  0f5cc8               subps    xmm1, xmm0
0000000142cd1a2e  0f59cd               mulps    xmm1, xmm5
0000000142cd1a31  0f28f1               movaps   xmm6, xmm1
0000000142cd1a34  0f28c1               movaps   xmm0, xmm1
0000000142cd1a37  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cd1a3b  0fc6f155             shufps   xmm6, xmm1, 0x55
0000000142cd1a3f  0f58f0               addps    xmm6, xmm0
0000000142cd1a42  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd1a46  0f58f1               addps    xmm6, xmm1
0000000142cd1a49  410f28ca             movaps   xmm1, xmm10
0000000142cd1a4d  410f5cc8             subps    xmm1, xmm8
0000000142cd1a51  0f59f2               mulps    xmm6, xmm2
0000000142cd1a54  0f28c1               movaps   xmm0, xmm1
0000000142cd1a57  0fc6c1d2             shufps   xmm0, xmm1, 0xd2
0000000142cd1a5b  0f59c4               mulps    xmm0, xmm4
0000000142cd1a5e  0fc6c9c9             shufps   xmm1, xmm1, 0xc9
0000000142cd1a62  0f59cb               mulps    xmm1, xmm3
0000000142cd1a65  0f5cc8               subps    xmm1, xmm0
0000000142cd1a68  0f59cd               mulps    xmm1, xmm5
0000000142cd1a6b  440f28c9             movaps   xmm9, xmm1
0000000142cd1a6f  0f28c1               movaps   xmm0, xmm1
0000000142cd1a72  0fc6c100             shufps   xmm0, xmm1, 0
0000000142cd1a76  440fc6c955           shufps   xmm9, xmm1, 0x55
0000000142cd1a7b  440f58c8             addps    xmm9, xmm0
0000000142cd1a7f  0fc6c9aa             shufps   xmm1, xmm1, 0xaa
0000000142cd1a83  410f28c5             movaps   xmm0, xmm13
0000000142cd1a87  410f58c0             addps    xmm0, xmm8
0000000142cd1a8b  440f58c9             addps    xmm9, xmm1
0000000142cd1a8f  0f28ce               movaps   xmm1, xmm6
0000000142cd1a92  0f59f7               mulps    xmm6, xmm7
0000000142cd1a95  410f58ce             addps    xmm1, xmm14
0000000142cd1a99  410f58c4             addps    xmm0, xmm12
0000000142cd1a9d  440f59ca             mulps    xmm9, xmm2
0000000142cd1aa1  410f58c7             addps    xmm0, xmm15
0000000142cd1aa5  410f28d1             movaps   xmm2, xmm9
0000000142cd1aa9  0f59c6               mulps    xmm0, xmm6
0000000142cd1aac  410f28f4             movaps   xmm6, xmm12
0000000142cd1ab0  410f58f0             addps    xmm6, xmm8
0000000142cd1ab4  0f5801               addps    xmm0, xmmword ptr [rcx]
0000000142cd1ab7  410f58f2             addps    xmm6, xmm10
0000000142cd1abb  e995000000           jmp      0x142cd1b55
0000000142cd1ac0  0f28c6               movaps   xmm0, xmm6
0000000142cd1ac3  450f5ce5             subps    xmm12, xmm13
0000000142cd1ac7  0f5cc2               subps    xmm0, xmm2
0000000142cd1aca  410f28d5             movaps   xmm2, xmm13
0000000142cd1ace  410f5cd0             subps    xmm2, xmm8
0000000142cd1ad2  0f5ef0               divps    xmm6, xmm0
0000000142cd1ad5  0f28c2               movaps   xmm0, xmm2
0000000142cd1ad8  410f59f4             mulps    xmm6, xmm12
0000000142cd1adc  0fc6c2d2             shufps   xmm0, xmm2, 0xd2
0000000142cd1ae0  0fc6d2c9             shufps   xmm2, xmm2, 0xc9
0000000142cd1ae4  410f58f5             addps    xmm6, xmm13
0000000142cd1ae8  0f28ce               movaps   xmm1, xmm6
0000000142cd1aeb  0f28e6               movaps   xmm4, xmm6
0000000142cd1aee  410f5cc8             subps    xmm1, xmm8
0000000142cd1af2  410f28f5             movaps   xmm6, xmm13
0000000142cd1af6  410f58f0             addps    xmm6, xmm8
0000000142cd1afa  0f28d9               movaps   xmm3, xmm1
0000000142cd1afd  0fc6d9c9             shufps   xmm3, xmm1, 0xc9
0000000142cd1b01  0f58f4               addps    xmm6, xmm4
0000000142cd1b04  0fc6c9d2             shufps   xmm1, xmm1, 0xd2
0000000142cd1b08  0f59ca               mulps    xmm1, xmm2
0000000142cd1b0b  0f59d8               mulps    xmm3, xmm0
0000000142cd1b0e  0f283ddbb39100       movaps   xmm7, xmmword ptr [rip + 0x91b3db]
0000000142cd1b15  0f5cd9               subps    xmm3, xmm1
0000000142cd1b18  410f28c7             movaps   xmm0, xmm15
0000000142cd1b1c  450f28ce             movaps   xmm9, xmm14
0000000142cd1b20  410f5cc0             subps    xmm0, xmm8
0000000142cd1b24  0f59d8               mulps    xmm3, xmm0
0000000142cd1b27  0f28c3               movaps   xmm0, xmm3
0000000142cd1b2a  0f28cb               movaps   xmm1, xmm3
0000000142cd1b2d  0fc6c300             shufps   xmm0, xmm3, 0
0000000142cd1b31  0fc6cb55             shufps   xmm1, xmm3, 0x55
0000000142cd1b35  0f58c8               addps    xmm1, xmm0
0000000142cd1b38  0fc6dbaa             shufps   xmm3, xmm3, 0xaa
0000000142cd1b3c  0f28c7               movaps   xmm0, xmm7
0000000142cd1b3f  0f59ff               mulps    xmm7, xmm7
0000000142cd1b42  0f590597b39100       mulps    xmm0, xmmword ptr [rip + 0x91b397]
0000000142cd1b49  0f58cb               addps    xmm1, xmm3
0000000142cd1b4c  0f59c8               mulps    xmm1, xmm0
0000000142cd1b4f  0f1001               movups   xmm0, xmmword ptr [rcx]
0000000142cd1b52  0f28d1               movaps   xmm2, xmm1
0000000142cd1b55  440f286c2420         movaps   xmm13, xmmword ptr [rsp + 0x20]
0000000142cd1b5b  4c8d9c24a8000000     lea      r11, [rsp + 0xa8]
0000000142cd1b63  450f2843c8           movaps   xmm8, xmmword ptr [r11 - 0x38]
0000000142cd1b68  410f58f7             addps    xmm6, xmm15
0000000142cd1b6c  450f2853a8           movaps   xmm10, xmmword ptr [r11 - 0x58]
0000000142cd1b71  440f58c9             addps    xmm9, xmm1
0000000142cd1b75  450f285b98           movaps   xmm11, xmmword ptr [r11 - 0x68]
0000000142cd1b7a  450f286388           movaps   xmm12, xmmword ptr [r11 - 0x78]
0000000142cd1b7f  440f28742410         movaps   xmm14, xmmword ptr [rsp + 0x10]
0000000142cd1b85  440f283c24           movaps   xmm15, xmmword ptr [rsp]
0000000142cd1b8a  0f59fa               mulps    xmm7, xmm2
0000000142cd1b8d  0f59fe               mulps    xmm7, xmm6
0000000142cd1b90  410f2873e8           movaps   xmm6, xmmword ptr [r11 - 0x18]
0000000142cd1b95  0f58f8               addps    xmm7, xmm0
0000000142cd1b98  410f28c1             movaps   xmm0, xmm9
0000000142cd1b9c  450f284bb8           movaps   xmm9, xmmword ptr [r11 - 0x48]
0000000142cd1ba1  0f1139               movups   xmmword ptr [rcx], xmm7
0000000142cd1ba4  410f287bd8           movaps   xmm7, xmmword ptr [r11 - 0x28]
0000000142cd1ba9  498be3               mov      rsp, r11
0000000142cd1bac  c3                   ret      
