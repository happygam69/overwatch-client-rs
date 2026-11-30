000142caed30  push     rbp
000142caed32  push     rbx
000142caed33  push     rsi
000142caed34  push     r13
000142caed36  push     r14
000142caed38  lea      rbp, [rsp - 0x9d0]
000142caed40  sub      rsp, 0xad0
000142caed47  mov      rax, qword ptr [rip + 0xe171f2]
000142caed4e  xor      rax, rsp
000142caed51  mov      qword ptr [rbp + 0x900], rax
000142caed58  cmp      qword ptr [rcx + 0x20], 0
000142caed5d  mov      rbx, r8
000142caed60  mov      rax, qword ptr [rbp + 0xa28]
000142caed67  mov      rsi, rdx
000142caed6a  mov      r13, qword ptr [rbp + 0xa20]
000142caed71  mov      r14, rcx
000142caed74  mov      qword ptr [rsp + 0x48], rax
000142caed79  mov      qword ptr [rsp + 0x40], r9
000142caed7e  jne      0x142caed87
000142caed80  xor      al, al
000142caed82  jmp      0x142caf6a2
000142caed87  movups   xmm3, xmmword ptr [rcx + 0x10]
000142caed8b  movups   xmm1, xmmword ptr [r8 + 0x10]
000142caed90  subps    xmm1, xmmword ptr [r9]
000142caed94  movaps   xmm4, xmmword ptr [rip + 0x2d5c65]
000142caed9b  mov      qword ptr [rsp + 0xac8], rdi
000142caeda3  mov      qword ptr [rsp + 0xac0], r12
000142caedab  mov      qword ptr [rsp + 0xab8], r15
000142caedb3  movaps   xmmword ptr [rsp + 0xaa0], xmm6
000142caedbb  movaps   xmmword ptr [rsp + 0xa90], xmm7
000142caedc3  movups   xmm7, xmmword ptr [r9 + 0x10]
000142caedc8  movaps   xmmword ptr [rsp + 0xa80], xmm8
000142caedd1  movaps   xmm5, xmm7
000142caedd4  movaps   xmmword ptr [rsp + 0xa70], xmm9
000142caeddd  movaps   xmm2, xmm7
000142caede0  movaps   xmmword ptr [rsp + 0xa60], xmm10
000142caede9  movaps   xmm9, xmm1
000142caeded  movaps   xmmword ptr [rsp + 0xa50], xmm11
000142caedf6  shufps   xmm5, xmm7, 0xc9
000142caedfa  mulps    xmm9, xmm5
000142caedfe  movaps   xmm6, xmm5
000142caee01  movaps   xmmword ptr [rsp + 0xa40], xmm12
000142caee0a  movaps   xmmword ptr [rsp + 0xa30], xmm13
000142caee13  movups   xmm13, xmmword ptr [r8 + 0x50]
000142caee18  movaps   xmmword ptr [rsp + 0xa20], xmm14
000142caee21  movups   xmm14, xmmword ptr [r8]
000142caee25  subps    xmm14, xmmword ptr [r9]
000142caee29  shufps   xmm2, xmm7, 0xff
000142caee2d  mulps    xmm13, xmm3
000142caee31  movaps   xmmword ptr [rsp + 0xa10], xmm15
000142caee3a  movdqa   xmm15, xmmword ptr [rip + 0x93d47d]
000142caee43  movaps   xmm8, xmm14
000142caee47  mulps    xmm6, xmm14
000142caee4b  shufps   xmm8, xmm14, 0xc9
000142caee50  movaps   xmm10, xmm13
000142caee54  movaps   xmm0, xmm8
000142caee58  mulps    xmm0, xmm7
000142caee5b  subps    xmm6, xmm0
000142caee5e  movaps   xmm0, xmm2
000142caee61  mulps    xmm0, xmm14
000142caee65  shufps   xmm6, xmm6, 0xc9
000142caee69  addps    xmm6, xmm0
000142caee6c  movaps   xmm0, xmm6
000142caee6f  shufps   xmm0, xmm6, 0xc9
000142caee73  mulps    xmm0, xmm7
000142caee76  mulps    xmm6, xmm5
000142caee79  subps    xmm6, xmm0
000142caee7c  movaps   xmm0, xmm1
000142caee7f  shufps   xmm0, xmm1, 0xc9
000142caee83  mulps    xmm0, xmm7
000142caee86  shufps   xmm6, xmm6, 0xc9
000142caee8a  addps    xmm6, xmm6
000142caee8d  subps    xmm9, xmm0
000142caee91  movaps   xmm0, xmm1
000142caee94  mulps    xmm0, xmm2
000142caee97  addps    xmm6, xmm14
000142caee9b  shufps   xmm9, xmm9, 0xc9
000142caeea0  addps    xmm9, xmm0
000142caeea4  mulps    xmm6, xmm3
000142caeea7  movaps   xmm0, xmm9
000142caeeab  shufps   xmm0, xmm9, 0xc9
000142caeeb0  mulps    xmm9, xmm5
000142caeeb4  mulps    xmm0, xmm7
000142caeeb7  subps    xmm9, xmm0
000142caeebb  movaps   xmm0, xmm4
000142caeebe  cmpltps  xmm0, xmm13
000142caeec3  movmskps eax, xmm0
000142caeec6  shufps   xmm9, xmm9, 0xc9
000142caeecb  addps    xmm9, xmm9
000142caeecf  addps    xmm9, xmm1
000142caeed3  mulps    xmm9, xmm3
000142caeed7  cmp      eax, 0xf
000142caeeda  jne      0x142caeee4
000142caeedc  movaps   xmm10, xmm15
000142caeee0  addps    xmm10, xmm13
000142caeee4  movsxd   r15, dword ptr [r8 + 0x38]
000142caeee8  lea      rax, [rbp + 0xf0]
000142caeeef  movdqa   xmm5, xmmword ptr [rip + 0x2d55e9]
000142caeef7  xor      r12d, r12d
000142caeefa  mov      qword ptr [rbp + 0x4f0], rax
000142caef01  mov      qword ptr [rbp + 0x4f8], 0x40
000142caef0c  test     r15d, r15d
000142caef0f  jle      0x142caf1aa
000142caef15  movups   xmm3, xmmword ptr [r8 + 0x40]
000142caef1a  movdqa   xmm4, xmmword ptr [rip + 0x461e2e]
000142caef22  movaps   xmm0, xmm3
000142caef25  shufps   xmm0, xmm3, 0
000142caef29  xorps    xmm4, xmm7
000142caef2c  mulps    xmm8, xmm4
000142caef30  movaps   xmm1, xmm3
000142caef33  mov      dword ptr [rbp + 0x4fc], r15d
000142caef3a  shufps   xmm1, xmm3, 0xff
000142caef3e  movaps   xmm5, xmm4
000142caef41  mulps    xmm1, xmm4
000142caef44  movaps   xmm2, xmm4
000142caef47  shufps   xmm5, xmm4, 0x1b
000142caef4b  xorps    xmm5, xmmword ptr [rip + 0x461e1e]
000142caef52  mulps    xmm5, xmm0
000142caef55  movaps   xmm0, xmm3
000142caef58  shufps   xmm0, xmm3, 0x55
000142caef5c  shufps   xmm2, xmm4, 0x4e
000142caef60  xorps    xmm2, xmmword ptr [rip + 0x461df9]
000142caef67  mulps    xmm2, xmm0
000142caef6a  addps    xmm5, xmm1
000142caef6d  shufps   xmm3, xmm3, 0xaa
000142caef71  movaps   xmm0, xmm4
000142caef74  shufps   xmm0, xmm4, 0xb1
000142caef78  movaps   xmm1, xmm4
000142caef7b  xorps    xmm0, xmmword ptr [rip + 0x2d715e]
000142caef82  mulps    xmm0, xmm3
000142caef85  addps    xmm5, xmm2
000142caef88  shufps   xmm1, xmm4, 0xc9
000142caef8c  addps    xmm5, xmm0
000142caef8f  movaps   xmm0, xmm1
000142caef92  mulps    xmm0, xmm14
000142caef96  movaps   xmm3, xmm5
000142caef99  subps    xmm8, xmm0
000142caef9d  movaps   xmm0, xmm4
000142caefa0  shufps   xmm0, xmm4, 0xff
000142caefa4  addps    xmm3, xmm5
000142caefa7  mulps    xmm0, xmm14
000142caefab  shufps   xmm8, xmm8, 0xc9
000142caefb0  movaps   xmm2, xmm3
000142caefb3  addps    xmm0, xmm8
000142caefb7  mulps    xmm2, xmm5
000142caefba  movaps   xmm7, xmm0
000142caefbd  shufps   xmm7, xmm0, 0xc9
000142caefc1  mulps    xmm0, xmm1
000142caefc4  movaps   xmm1, xmm3
000142caefc7  mulps    xmm7, xmm4
000142caefca  movdqa   xmm4, xmmword ptr [rip + 0x3f5c1e]
000142caefd2  shufps   xmm1, xmm3, 0xe6
000142caefd6  shufps   xmm3, xmm3, 0xc9
000142caefda  subps    xmm7, xmm0
000142caefdd  movaps   xmm0, xmm2
000142caefe0  shufps   xmm0, xmm2, 0xc1
000142caefe4  andps    xmm0, xmmword ptr [rip + 0x3f5b55]
000142caefeb  subps    xmm4, xmm0
000142caefee  shufps   xmm2, xmm2, 0xda
000142caeff2  andps    xmm2, xmmword ptr [rip + 0x3f5b47]
000142caeff9  movaps   xmm0, xmm5
000142caeffc  shufps   xmm0, xmm5, 0xd0
000142caf000  mulps    xmm1, xmm0
000142caf003  subps    xmm4, xmm2
000142caf006  shufps   xmm7, xmm7, 0xc9
000142caf00a  shufps   xmm5, xmm5, 0xff
000142caf00e  addps    xmm7, xmm7
000142caf011  mulps    xmm3, xmm5
000142caf014  movaps   xmm11, xmm4
000142caf018  movaps   xmm12, xmm4
000142caf01c  addps    xmm7, xmm14
000142caf020  movaps   xmm8, xmm3
000142caf024  addps    xmm8, xmm1
000142caf028  subps    xmm1, xmm3
000142caf02b  movaps   xmm0, xmm8
000142caf02f  shufps   xmm8, xmm1, 0xa0
000142caf034  shufps   xmm0, xmm1, 0x49
000142caf038  shufps   xmm0, xmm0, 0x78
000142caf03c  shufps   xmm11, xmm0, 0x4c
000142caf041  shufps   xmm12, xmm0, 0xed
000142caf046  shufps   xmm8, xmm8, 0x88
000142caf04b  shufps   xmm11, xmm11, 0x78
000142caf050  shufps   xmm12, xmm12, 0x72
000142caf055  shufps   xmm8, xmm4, 0xe4
000142caf05a  mov      edi, 0x10
000142caf05f  cmp      r15d, 0x40
000142caf063  jle      0x142caf098
000142caf065  mov      ecx, r15d
000142caf068  mov      dword ptr [rbp + 0x4f8], r15d
000142caf06f  lea      r8, [rip + 0x2cb98a]
000142caf076  shl      ecx, 4
000142caf079  xor      r9d, r9d
000142caf07c  mov      qword ptr [rsp + 0x20], r8
000142caf081  mov      edx, edi
000142caf083  call     0x142cadee0
000142caf088  movdqa   xmm15, xmmword ptr [rip + 0x93d22f]
000142caf091  mov      qword ptr [rbp + 0x4f0], rax
000142caf098  mov      rcx, qword ptr [rbx + 0x30]
000142caf09c  mov      rdx, r15
000142caf09f  movups   xmm1, xmmword ptr [rcx]
000142caf0a2  movaps   xmm10, xmm1
000142caf0a6  movaps   xmm0, xmm1
000142caf0a9  shufps   xmm10, xmm1, 0
000142caf0ae  mulps    xmm10, xmm11
000142caf0b2  shufps   xmm0, xmm1, 0x55
000142caf0b6  mulps    xmm0, xmm12
000142caf0ba  shufps   xmm1, xmm1, 0xaa
000142caf0be  addps    xmm10, xmm7
000142caf0c2  mulps    xmm1, xmm8
000142caf0c6  addps    xmm10, xmm0
000142caf0ca  addps    xmm10, xmm1
000142caf0ce  mulps    xmm10, xmmword ptr [r14 + 0x10]
000142caf0d3  movups   xmmword ptr [rax], xmm10
000142caf0d7  movaps   xmm3, xmm10
000142caf0db  cmp      r15, 1
000142caf0df  jle      0x142caf140
000142caf0e1  lea      rcx, [r15 - 1]
000142caf0e5  nop      word ptr [rax + rax]
000142caf0f0  mov      rax, qword ptr [rbx + 0x30]
000142caf0f4  movups   xmm1, xmmword ptr [rdi + rax]
000142caf0f8  mov      rax, qword ptr [rbp + 0x4f0]
000142caf0ff  movaps   xmm2, xmm1
000142caf102  shufps   xmm2, xmm1, 0
000142caf106  movaps   xmm0, xmm1
000142caf109  mulps    xmm2, xmm11
000142caf10d  shufps   xmm0, xmm1, 0x55
000142caf111  mulps    xmm0, xmm12
000142caf115  addps    xmm2, xmm7
000142caf118  shufps   xmm1, xmm1, 0xaa
000142caf11c  mulps    xmm1, xmm8
000142caf120  addps    xmm2, xmm0
000142caf123  addps    xmm2, xmm1
000142caf126  mulps    xmm2, xmmword ptr [r14 + 0x10]
000142caf12b  movups   xmmword ptr [rax + rdi], xmm2
000142caf12f  add      rdi, 0x10
000142caf133  minps    xmm3, xmm2
000142caf136  maxps    xmm10, xmm2
000142caf13a  sub      rcx, 1
000142caf13e  jne      0x142caf0f0
000142caf140  movdqa   xmm5, xmmword ptr [rip + 0x2d5398]
000142caf148  movaps   xmm1, xmm10
000142caf14c  addps    xmm1, xmm3
000142caf14f  mulps    xmm1, xmm5
000142caf152  movaps   xmm0, xmm1
000142caf155  subps    xmm0, xmm6
000142caf158  movaps   xmm6, xmm1
000142caf15b  addps    xmm9, xmm0
000142caf15f  test     r15d, r15d
000142caf162  jle      0x142caf18c
000142caf164  mov      rcx, r12
000142caf167  nop      word ptr [rax + rax]
000142caf170  mov      rax, qword ptr [rbp + 0x4f0]
000142caf177  movups   xmm0, xmmword ptr [rax + rcx]
000142caf17b  subps    xmm0, xmm1
000142caf17e  movups   xmmword ptr [rax + rcx], xmm0
000142caf182  add      rcx, 0x10
000142caf186  sub      rdx, 1
000142caf18a  jne      0x142caf170
000142caf18c  mov      rax, qword ptr [rbp + 0x4f0]
000142caf193  subps    xmm10, xmm3
000142caf197  movaps   xmm4, xmmword ptr [rip + 0x2d5862]
000142caf19e  mulps    xmm10, xmm5
000142caf1a2  addps    xmm10, xmm13
000142caf1a6  addps    xmm10, xmm15
000142caf1aa  movups   xmm1, xmmword ptr [rbx + 0x30]
000142caf1ae  movaps   xmm7, xmm6
000142caf1b1  movups   xmm0, xmmword ptr [rbx + 0x60]
000142caf1b5  movaps   xmm8, xmm6
000142caf1b9  movzx    r8d, word ptr [rbx + 0x70]
000142caf1be  mov      edx, 1
000142caf1c3  movdqa   xmm12, xmmword ptr [rip + 0x2cb924]
000142caf1cc  mov      edi, r12d
000142caf1cf  movaps   xmm15, xmmword ptr [rsp + 0xa10]
000142caf1d8  movaps   xmm11, xmm12
000142caf1dc  movaps   xmm14, xmmword ptr [rsp + 0xa20]
000142caf1e5  mov      r9d, r12d
000142caf1e8  movaps   xmmword ptr [rbp - 0x40], xmm1
000142caf1ec  mov      r15d, edx
000142caf1ef  movups   xmm1, xmmword ptr [rbx + 0x70]
000142caf1f3  movaps   xmmword ptr [rbp], xmm1
000142caf1f7  movups   xmm1, xmmword ptr [rbx + 0x20]
000142caf1fb  xor      bl, bl
000142caf1fd  movaps   xmmword ptr [rbp - 0x10], xmm0
000142caf201  movaps   xmm0, xmmword ptr [rip + 0x2ddb48]
000142caf208  movaps   xmmword ptr [rbp - 0x50], xmm1
000142caf20c  movaps   xmmword ptr [rbp - 0x30], xmm0
000142caf210  mov      qword ptr [rbp - 0x40], rax
000142caf214  mov      rax, qword ptr [r14 + 0x20]
000142caf218  mov      qword ptr [rbp + 0x500], rax
000142caf21f  mov      eax, 0xffffffff
000142caf224  movaps   xmmword ptr [rbp - 0x60], xmm9
000142caf229  subps    xmm9, xmm6
000142caf22d  mov      dword ptr [rbp + 0xdc], eax
000142caf233  mov      eax, 0xffff
000142caf238  movaps   xmmword ptr [rbp - 0x20], xmm13
000142caf23d  movaps   xmm13, xmmword ptr [rsp + 0xa30]
000142caf246  mov      word ptr [rsp + 0x32], r8w
000142caf24c  mulps    xmm1, xmm9
000142caf250  movaps   xmm0, xmm9
000142caf254  mov      byte ptr [rsp + 0x30], bl
000142caf258  shufps   xmm0, xmm9, 0
000142caf25d  andps    xmm11, xmm9
000142caf261  movaps   xmmword ptr [rsp + 0x60], xmm0
000142caf266  movaps   xmm0, xmm9
000142caf26a  shufps   xmm0, xmm9, 0xaa
000142caf26f  addps    xmm1, xmm6
000142caf272  movaps   xmmword ptr [rbp - 0x70], xmm6
000142caf276  movaps   xmmword ptr [rbp - 0x80], xmm0
000142caf27a  mov      dword ptr [rsp + 0x34], r12d
000142caf27f  mov      dword ptr [rsp + 0x38], r12d
000142caf284  movaps   xmmword ptr [rbp + 0x60], xmm4
000142caf288  minps    xmm7, xmm1
000142caf28b  mov      qword ptr [rbp + 0xc0], 0xffffffffffffffff
000142caf296  mov      qword ptr [rbp + 0xc8], 0xffffffffffffffff
000142caf2a1  mov      qword ptr [rbp + 0xd0], 0xffffffffffffffff
000142caf2ac  mov      word ptr [rbp + 0xd8], r12w
000142caf2b4  maxps    xmm8, xmm1
000142caf2b8  mov      byte ptr [rbp + 0xda], bl
000142caf2be  mov      dword ptr [rbp + 0xe0], r12d
000142caf2c5  mov      word ptr [rbp + 0xe4], ax
000142caf2cc  movaps   xmm1, xmm9
000142caf2d0  movaps   xmmword ptr [rbp + 0x70], xmm4
000142caf2d4  shufps   xmm1, xmm9, 0x55
000142caf2d9  movaps   xmmword ptr [rsp + 0x70], xmm1
000142caf2de  movaps   xmmword ptr [rbp + 0x80], xmm4
000142caf2e5  movaps   xmmword ptr [rbp + 0x90], xmm4
000142caf2ec  movaps   xmmword ptr [rbp + 0xa0], xmm4
000142caf2f3  movaps   xmmword ptr [rbp + 0xb0], xmm4
000142caf2fa  nop      word ptr [rax + rax]
000142caf300  mov      rcx, qword ptr [rbp + r15*8 + 0x4f8]
000142caf308  mov      r10, r15
000142caf30b  mov      rbx, r15
000142caf30e  mov      r11d, edx
000142caf311  dec      r15
000142caf314  dec      edx
000142caf316  mov      qword ptr [rsp + 0x50], rdx
000142caf31b  test     word ptr [rcx + 0x1c], r8w
000142caf320  je       0x142caf60a
000142caf326  movups   xmm3, xmmword ptr [rcx + 0xc]
000142caf32a  movups   xmm2, xmmword ptr [rcx]
000142caf32d  movaps   xmm0, xmm8
000142caf331  addps    xmm3, xmm10
000142caf335  subps    xmm2, xmm10
000142caf339  movaps   xmm1, xmm3
000142caf33c  subps    xmm1, xmm7
000142caf33f  subps    xmm0, xmm2
000142caf342  orps     xmm1, xmm0
000142caf345  movmskps eax, xmm1
000142caf348  test     al, 7
000142caf34a  jne      0x142caf60a
000142caf350  movaps   xmm0, xmm3
000142caf353  movaps   xmm1, xmm9
000142caf357  addps    xmm3, xmm2
000142caf35a  shufps   xmm1, xmm9, 0xc9
000142caf35f  subps    xmm0, xmm2
000142caf362  movaps   xmm2, xmm6
000142caf365  mulps    xmm3, xmm5
000142caf368  mulps    xmm0, xmm5
000142caf36b  subps    xmm2, xmm3
000142caf36e  movaps   xmm3, xmm11
000142caf372  shufps   xmm3, xmm11, 0xc9
000142caf377  mulps    xmm3, xmm0
000142caf37a  shufps   xmm0, xmm0, 0xc9
000142caf37e  mulps    xmm1, xmm2
000142caf381  mulps    xmm0, xmm11
000142caf385  shufps   xmm2, xmm2, 0xc9
000142caf389  mulps    xmm2, xmm9
000142caf38d  addps    xmm3, xmm0
000142caf390  movaps   xmm0, xmm4
000142caf393  subps    xmm1, xmm2
000142caf396  shufps   xmm3, xmm3, 0xc9
000142caf39a  shufps   xmm1, xmm1, 0xc9
000142caf39e  andps    xmm1, xmm12
000142caf3a2  subps    xmm1, xmm3
000142caf3a5  cmpltps  xmm0, xmm1
000142caf3a9  movmskps eax, xmm0
000142caf3ac  test     al, 7
000142caf3ae  jne      0x142caf60a
000142caf3b4  movzx    eax, byte ptr [rcx + 0x1f]
000142caf3b8  test     al, al
000142caf3ba  jne      0x142caf425
000142caf3bc  movzx    eax, byte ptr [rcx + 0x1e]
000142caf3c0  movsxd   r9, dword ptr [rcx + 0x18]
000142caf3c4  add      rax, rax
000142caf3c7  cmpltps  xmm4, xmmword ptr [rsp + rax*8 + 0x60]
000142caf3cd  movmskps eax, xmm4
000142caf3d0  cmp      eax, 0xf
000142caf3d3  jne      0x142caf3e3
000142caf3d5  mov      rax, r9
000142caf3d8  mov      edx, 0x20
000142caf3dd  shl      rax, 5
000142caf3e1  jmp      0x142caf3ef
000142caf3e3  mov      rdx, r9
000142caf3e6  mov      eax, 0x20
000142caf3eb  shl      rdx, 5
000142caf3ef  mov      r9d, dword ptr [rsp + 0x38]
000142caf3f4  add      rax, rcx
000142caf3f7  mov      qword ptr [rbp + r15*8 + 0x500], rax
000142caf3ff  inc      edi
000142caf401  lea      rax, [rcx + rdx]
000142caf405  mov      dword ptr [rsp + 0x34], edi
000142caf409  mov      qword ptr [rbp + rbx*8 + 0x500], rax
000142caf411  lea      edx, [r11 + 1]
000142caf415  movaps   xmm4, xmmword ptr [rip + 0x2d55e4]
000142caf41c  lea      r15, [r10 + 1]
000142caf420  jmp      0x142caf60a
000142caf425  mov      r12d, eax
000142caf428  inc      r9d
000142caf42b  movsxd   rax, dword ptr [rcx + 0x18]
000142caf42f  mov      rbx, rax
000142caf432  mov      dword ptr [rsp + 0x3c], eax
000142caf436  shl      rbx, 5
000142caf43a  xor      eax, eax
000142caf43c  add      rbx, qword ptr [r14 + 0x30]
000142caf440  mov      edi, eax
000142caf442  mov      dword ptr [rsp + 0x38], r9d
000142caf447  test     r12d, r12d
000142caf44a  je       0x142caf606
000142caf450  test     word ptr [rbx + 0x1c], r8w
000142caf455  je       0x142caf5ed
000142caf45b  movsxd   rax, dword ptr [rbx]
000142caf45e  lea      r8, [rbp - 0x70]
000142caf462  add      rax, rax
000142caf465  movaps   xmmword ptr [rbp + 0x10], xmm4
000142caf469  movaps   xmmword ptr [rbp + 0x20], xmm4
000142caf46d  lea      rdx, [rbp + 0x10]
000142caf471  movaps   xmmword ptr [rbp + 0x30], xmm4
000142caf475  mov      ecx, 0xffffffff
000142caf47a  mov      dword ptr [rbp + 0x40], ecx
000142caf47d  mov      word ptr [rbp + 0x48], cx
000142caf481  mov      rcx, qword ptr [r14 + 0x28]
000142caf485  mov      dword ptr [rbp + 0x44], 0
000142caf48c  mov      qword ptr [rbp + 0x4c], 0
000142caf494  movups   xmm0, xmmword ptr [rcx + rax*8]
000142caf498  movaps   xmmword ptr [rbp + 0x60], xmm0
000142caf49c  movsxd   rax, dword ptr [rbx + 4]
000142caf4a0  add      rax, rax
000142caf4a3  movups   xmm0, xmmword ptr [rcx + rax*8]
000142caf4a7  movaps   xmmword ptr [rbp + 0x70], xmm0
000142caf4ab  movsxd   rax, dword ptr [rbx + 8]
000142caf4af  add      rax, rax
000142caf4b2  movups   xmm0, xmmword ptr [rcx + rax*8]
000142caf4b6  lea      rcx, [rbp + 0x60]
000142caf4ba  movaps   xmmword ptr [rbp + 0x80], xmm0
000142caf4c1  call     0x142cce430
000142caf4c6  test     al, al
000142caf4c8  je       0x142caf5de
000142caf4ce  movups   xmm4, xmmword ptr [r14]
000142caf4d2  mulps    xmm4, xmmword ptr [rbp + 0x10]
000142caf4d6  mov      rax, qword ptr [rsp + 0x40]
000142caf4db  mov      byte ptr [rsp + 0x30], 1
000142caf4e0  movups   xmm2, xmmword ptr [rax + 0x10]
000142caf4e4  movaps   xmm1, xmm4
000142caf4e7  shufps   xmm1, xmm4, 0xc9
000142caf4eb  movaps   xmm3, xmm2
000142caf4ee  mulps    xmm1, xmm2
000142caf4f1  shufps   xmm3, xmm2, 0xc9
000142caf4f5  movaps   xmm0, xmm3
000142caf4f8  mulps    xmm0, xmm4
000142caf4fb  subps    xmm1, xmm0
000142caf4fe  movaps   xmm0, xmm2
000142caf501  shufps   xmm0, xmm2, 0xff
000142caf505  mulps    xmm0, xmm4
000142caf508  shufps   xmm1, xmm1, 0xc9
000142caf50c  addps    xmm0, xmm1
000142caf50f  movaps   xmm1, xmm0
000142caf512  shufps   xmm1, xmm0, 0xc9
000142caf516  mulps    xmm1, xmm2
000142caf519  mulps    xmm0, xmm3
000142caf51c  subps    xmm1, xmm0
000142caf51f  shufps   xmm1, xmm1, 0xc9
000142caf523  addps    xmm1, xmm1
000142caf526  addps    xmm1, xmm4
000142caf529  movaps   xmm4, xmmword ptr [rbp + 0x20]
000142caf52d  addps    xmm1, xmmword ptr [rax]
000142caf530  movups   xmmword ptr [rsi], xmm1
000142caf533  movaps   xmm1, xmm4
000142caf536  movups   xmm2, xmmword ptr [rax + 0x10]
000142caf53a  mov      eax, dword ptr [rsp + 0x3c]
000142caf53e  movaps   xmm3, xmm2
000142caf541  shufps   xmm1, xmm4, 0xc9
000142caf545  add      eax, edi
000142caf547  mulps    xmm1, xmm2
000142caf54a  mov      dword ptr [rsi + 0x30], eax
000142caf54d  shufps   xmm3, xmm2, 0xc9
000142caf551  movaps   xmm0, xmm3
000142caf554  mulps    xmm0, xmm4
000142caf557  subps    xmm1, xmm0
000142caf55a  movaps   xmm0, xmm2
000142caf55d  shufps   xmm0, xmm2, 0xff
000142caf561  mulps    xmm0, xmm4
000142caf564  shufps   xmm1, xmm1, 0xc9
000142caf568  addps    xmm0, xmm1
000142caf56b  movaps   xmm1, xmm0
000142caf56e  shufps   xmm1, xmm0, 0xc9
000142caf572  mulps    xmm1, xmm2
000142caf575  mulps    xmm0, xmm3
000142caf578  subps    xmm1, xmm0
000142caf57b  movaps   xmm0, xmmword ptr [rbp + 0x30]
000142caf57f  movups   xmmword ptr [rsi + 0x20], xmm0
000142caf583  shufps   xmm1, xmm1, 0xc9
000142caf587  addps    xmm1, xmm1
000142caf58a  addps    xmm1, xmm4
000142caf58d  movups   xmmword ptr [rsi + 0x10], xmm1
000142caf591  movzx    eax, word ptr [rbx + 0x18]
000142caf595  mov      word ptr [rsi + 0x34], ax
000142caf599  movzx    eax, word ptr [rbx + 0x1a]
000142caf59d  mov      word ptr [rsi + 0x36], ax
000142caf5a1  mov      word ptr [rsi + 0x38], 0xffff
000142caf5a7  test     r13, r13
000142caf5aa  je       0x142caf5c5
000142caf5ac  mov      rdx, qword ptr [rsp + 0x48]
000142caf5b1  mov      rcx, rsi
000142caf5b4  call     r13
000142caf5b7  cmp      eax, 1
000142caf5ba  je       0x142caf61b
000142caf5bc  cmp      eax, 2
000142caf5bf  jne      0x142caf5de
000142caf5c1  movaps   xmm0, xmmword ptr [rbp + 0x30]
000142caf5c5  movaps   xmmword ptr [rbp - 0x50], xmm0
000142caf5c9  movaps   xmm7, xmm6
000142caf5cc  mulps    xmm0, xmm9
000142caf5d0  movaps   xmm8, xmm6
000142caf5d4  addps    xmm0, xmm6
000142caf5d7  minps    xmm7, xmm0
000142caf5da  maxps    xmm8, xmm0
000142caf5de  movzx    r8d, word ptr [rsp + 0x32]
000142caf5e4  xor      eax, eax
000142caf5e6  movaps   xmm4, xmmword ptr [rip + 0x2d5413]
000142caf5ed  inc      edi
000142caf5ef  add      rbx, 0x20
000142caf5f3  cmp      edi, r12d
000142caf5f6  jl       0x142caf450
000142caf5fc  mov      rdx, qword ptr [rsp + 0x50]
000142caf601  mov      r9d, dword ptr [rsp + 0x38]
000142caf606  mov      edi, dword ptr [rsp + 0x34]
000142caf60a  test     edx, edx
000142caf60c  jle      0x142caf61f
000142caf60e  movdqa   xmm5, xmmword ptr [rip + 0x2d4eca]
000142caf616  jmp      0x142caf300
000142caf61b  mov      bl, 1
000142caf61d  jmp      0x142caf624
000142caf61f  movzx    ebx, byte ptr [rsp + 0x30]
000142caf624  mov      eax, dword ptr [rsp + 0x34]
000142caf628  mov      dword ptr [rsi + 0x3c], eax
000142caf62b  mov      eax, dword ptr [rsp + 0x38]
000142caf62f  mov      dword ptr [rsi + 0x40], eax
000142caf632  lea      rax, [rbp + 0xf0]
000142caf639  mov      rcx, qword ptr [rbp + 0x4f0]
000142caf640  movaps   xmm12, xmmword ptr [rsp + 0xa40]
000142caf649  movaps   xmm11, xmmword ptr [rsp + 0xa50]
000142caf652  movaps   xmm10, xmmword ptr [rsp + 0xa60]
000142caf65b  movaps   xmm9, xmmword ptr [rsp + 0xa70]
000142caf664  movaps   xmm8, xmmword ptr [rsp + 0xa80]
000142caf66d  movaps   xmm7, xmmword ptr [rsp + 0xa90]
000142caf675  movaps   xmm6, xmmword ptr [rsp + 0xaa0]
000142caf67d  mov      r15, qword ptr [rsp + 0xab8]
000142caf685  mov      r12, qword ptr [rsp + 0xac0]
000142caf68d  mov      rdi, qword ptr [rsp + 0xac8]
000142caf695  cmp      rcx, rax
000142caf698  je       0x142caf69f
000142caf69a  call     0x142cadf00
000142caf69f  movzx    eax, bl
000142caf6a2  mov      rcx, qword ptr [rbp + 0x900]
000142caf6a9  xor      rcx, rsp
