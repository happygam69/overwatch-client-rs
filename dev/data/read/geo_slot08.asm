000142136800  mov      rax, rsp
000142136803  push     rbp
000142136804  push     rbx
000142136805  push     rsi
000142136806  push     r12
000142136808  push     r14
00014213680a  push     r15
00014213680c  lea      rbp, [rax - 0x5f]
000142136810  sub      rsp, 0xc8
000142136817  cmp      dword ptr [rdx + 0x54], 1
00014213681b  mov      rsi, rdx
00014213681e  movaps   xmmword ptr [rax - 0x48], xmm6
000142136822  mov      r14, rcx
000142136825  movaps   xmmword ptr [rax - 0x58], xmm7
000142136829  movaps   xmm7, xmmword ptr [rip + 0x1156510]
000142136830  movaps   xmmword ptr [rax - 0x68], xmm8
000142136835  movaps   xmm8, xmm7
000142136839  movaps   xmmword ptr [rax - 0x78], xmm9
00014213683e  movss    xmm9, dword ptr [rdx + 0x30]
000142136844  movaps   xmmword ptr [rsp + 0x70], xmm10
00014213684a  movss    xmm10, dword ptr [rdx + 0x44]
000142136850  movaps   xmmword ptr [rbp - 0x69], xmm7
000142136854  jne      0x14213685b
000142136856  movups   xmm8, xmmword ptr [rdx + 0x10]
00014213685b  movss    xmm6, dword ptr [rdx + 0x38]
000142136860  xor      ebx, ebx
000142136862  mov      r12d, 0xffffffff
000142136868  mov      qword ptr [rsp + 0xc0], rdi
000142136870  mov      r15d, r12d
000142136873  cmp      dword ptr [rcx + 0xc0], ebx
000142136879  jle      0x142136c4b
00014213687f  xor      edi, edi
000142136881  nop      dword ptr [rax]
000142136885  nop      word ptr [rax + rax]
000142136890  mov      rcx, qword ptr [r14 + 0xb0]
000142136897  cmp      dword ptr [rdi + rcx + 0xa0], ebx
00014213689e  jne      0x14213690d
0001421368a0  movups   xmm0, xmmword ptr [rsi]
0001421368a3  lea      rdx, [rbp - 0x79]
0001421368a7  mov      rcx, qword ptr [rdi + rcx + 0x50]
0001421368ac  movaps   xmmword ptr [rbp - 0x79], xmm0
0001421368b0  call     0x142cb9a50
0001421368b5  movaps   xmm5, xmm0
0001421368b8  movaps   xmm3, xmm0
0001421368bb  subps    xmm5, xmmword ptr [rsi]
0001421368be  movaps   xmm2, xmm5
0001421368c1  mulps    xmm2, xmm5
0001421368c4  movaps   xmm4, xmm2
0001421368c7  movaps   xmm1, xmm2
0001421368ca  shufps   xmm4, xmm2, 0x55
0001421368ce  shufps   xmm1, xmm2, 0
0001421368d2  addps    xmm4, xmm1
0001421368d5  shufps   xmm2, xmm2, 0xaa
0001421368d9  addps    xmm4, xmm2
0001421368dc  comiss   xmm4, xmm6
0001421368df  jae      0x14213690d
0001421368e1  movaps   xmm1, xmm3
0001421368e4  movss    dword ptr [rbp - 0x69], xmm3
0001421368e9  shufps   xmm1, xmm3, 0xaa
0001421368ed  movaps   xmm7, xmm5
0001421368f0  shufps   xmm3, xmm3, 0xff
0001421368f4  movaps   xmm6, xmm4
0001421368f7  shufps   xmm0, xmm0, 0x55
0001421368fb  mov      r15d, ebx
0001421368fe  movss    dword ptr [rbp - 0x5d], xmm3
000142136903  movss    dword ptr [rbp - 0x65], xmm0
000142136908  movss    dword ptr [rbp - 0x61], xmm1
00014213690d  inc      ebx
00014213690f  add      rdi, 0xb0
000142136916  cmp      ebx, dword ptr [r14 + 0xc0]
00014213691d  jl       0x142136890
000142136923  cmp      r15d, r12d
000142136926  je       0x142136c44
00014213692c  movsxd   rax, r15d
00014213692f  imul     rbx, rax, 0xb0
000142136936  mov      rax, qword ptr [r14 + 0xb0]
00014213693d  cmp      dword ptr [rbx + rax + 0xa0], r15d
000142136945  jne      0x142136952
000142136947  cmp      byte ptr [rbx + rax + 0x59], 0
00014213694c  jne      0x14213707f
000142136952  mov      rcx, qword ptr [r14 + 0xa0]
000142136959  call     0x142cb4770
00014213695e  mov      rcx, qword ptr [r14 + 0xa0]
000142136965  movaps   xmm6, xmm0
000142136968  call     0x142cb48a0
00014213696d  cmp      dword ptr [rsi + 0x54], 1
000142136971  movaps   xmm2, xmm0
000142136974  movaps   xmm4, xmmword ptr [rbp - 0x69]
000142136978  movaps   xmm3, xmm0
00014213697b  subps    xmm4, xmm6
00014213697e  shufps   xmm2, xmm0, 0xc9
000142136982  movaps   xmmword ptr [rbp - 0x79], xmm0
000142136986  shufps   xmm3, xmm3, 0xd2
00014213698a  movaps   xmm1, xmm4
00014213698d  movaps   xmm0, xmm4
000142136990  shufps   xmm1, xmm4, 0xc9
000142136994  shufps   xmm0, xmm4, 0xd2
000142136998  mulps    xmm1, xmm3
00014213699b  mulps    xmm0, xmm2
00014213699e  subps    xmm1, xmm0
0001421369a1  movss    xmm0, dword ptr [rbp - 0x6d]
0001421369a6  shufps   xmm0, xmm0, 0
0001421369aa  mulps    xmm0, xmm4
0001421369ad  addps    xmm1, xmm0
0001421369b0  movaps   xmm6, xmm1
0001421369b3  shufps   xmm6, xmm1, 0xc9
0001421369b7  mulps    xmm6, xmm3
0001421369ba  shufps   xmm1, xmm1, 0xd2
0001421369be  mulps    xmm1, xmm2
0001421369c1  subps    xmm6, xmm1
0001421369c4  mulps    xmm6, xmmword ptr [rip + 0x11563b5]
0001421369cb  addps    xmm6, xmm4
0001421369ce  je       0x142136a40
0001421369d0  movaps   xmm2, xmm7
0001421369d3  movaps   xmm0, xmm7
0001421369d6  shufps   xmm2, xmm7, 0x55
0001421369da  movaps   xmm1, xmm7
0001421369dd  mulss    xmm2, xmm2
0001421369e1  mulss    xmm0, xmm7
0001421369e5  shufps   xmm1, xmm7, 0xaa
0001421369e9  mulss    xmm1, xmm1
0001421369ed  addss    xmm2, xmm0
0001421369f1  addss    xmm2, xmm1
0001421369f5  comiss   xmm2, dword ptr [rip + 0xe440d4]
0001421369fc  jb       0x142136a38
0001421369fe  movaps   xmm3, xmm2
000142136a01  movaps   xmm8, xmm7
000142136a05  movaps   xmm2, xmmword ptr [rip + 0x125e684]
000142136a0c  shufps   xmm3, xmm3, 0
000142136a10  rsqrtps  xmm1, xmm3
000142136a13  movaps   xmm0, xmm1
000142136a16  mulps    xmm0, xmm1
000142136a19  mulps    xmm1, xmmword ptr [rip + 0x125e680]
000142136a20  mulps    xmm0, xmm3
000142136a23  subps    xmm2, xmm0
000142136a26  xorps    xmm0, xmm0
000142136a29  mulps    xmm2, xmm1
000142136a2c  mulps    xmm8, xmm2
000142136a30  mulps    xmm2, xmm3
000142136a33  comiss   xmm2, xmm0
000142136a36  jae      0x142136a40
000142136a38  movaps   xmm8, xmmword ptr [rip + 0x1156390]
000142136a40  movss    xmm1, dword ptr [rip + 0xe4e0ec]
000142136a48  movss    xmm0, dword ptr [rip + 0xf4e5e8]
000142136a50  mov      rdi, qword ptr [r14 + 0x10]
000142136a54  call     0x14099ea20
000142136a59  cmp      byte ptr [r14 + 0x78], 0
000142136a5e  movss    xmm1, dword ptr [rip + 0x18e4012]
000142136a66  movss    xmm2, dword ptr [rip + 0x18e400e]
000142136a6e  je       0x142136ae4
000142136a70  mov      rax, qword ptr [r14 + 0xb0]
000142136a77  cmp      dword ptr [rbx + rax + 0xa0], r15d
000142136a7f  jne      0x142136ae4
000142136a81  movss    dword ptr [rbx + rax + 0x84], xmm1
000142136a8a  movaps   xmm1, xmm10
000142136a8e  movss    dword ptr [rbx + rax + 0x80], xmm0
000142136a97  movaps   xmm0, xmm9
000142136a9b  movss    dword ptr [rbx + rax + 0x78], xmm6
000142136aa1  shufps   xmm1, xmm1, 0
000142136aa5  movss    dword ptr [rbx + rax + 0x88], xmm2
000142136aae  mov      byte ptr [rbx + rax + 0x59], 1
000142136ab3  mov      qword ptr [rbx + rax + 0x70], rdi
000142136ab8  mov      dword ptr [rbx + rax + 0x8c], 0
000142136ac3  shufps   xmm6, xmm6, 0x55
000142136ac7  movss    dword ptr [rbx + rax + 0x7c], xmm6
000142136acd  mulps    xmm1, xmmword ptr [rip + 0x11562fc]
000142136ad4  shufps   xmm0, xmm0, 0
000142136ad8  addps    xmm1, xmm8
000142136adc  mulps    xmm1, xmm0
000142136adf  movups   xmmword ptr [rbx + rax + 0x60], xmm1
000142136ae4  mov      rax, qword ptr [r14 + 0x80]
000142136aeb  lea      r9, [rbp + 0x67]
000142136aef  lea      r8, [rbp + 0x6f]
000142136af3  lea      rdx, [rbp - 0x79]
000142136af7  lea      rcx, [rbp + 0x7f]
000142136afb  mov      rbx, qword ptr [rax + 8]
000142136aff  movabs   rax, 0x1e2421a4798a328
000142136b09  add      rbx, rax
000142136b0c  movabs   rax, 0xe1379e3cb308170d
000142136b16  ror      rbx, 0x22
000142136b1a  xor      rbx, rax
000142136b1d  ror      rbx, 0x2b
000142136b21  call     0x142001f80
000142136b26  mov      edx, dword ptr [rbp + 0x67]
000142136b29  movabs   r9, 0x5555555555555555
000142136b33  mov      ecx, dword ptr [rbp + 0x6f]
000142136b36  mov      rdi, qword ptr [rbp + 0x7f]
000142136b3a  mov      rax, qword ptr [rbx + rdx*8 + 0x110]
000142136b42  and      rdi, rax
000142136b45  shr      rdi, cl
000142136b48  mov      rcx, qword ptr [rbp - 0x79]
000142136b4c  and      rcx, rax
000142136b4f  mov      rax, rcx
000142136b52  shr      rax, 1
000142136b55  and      rax, r9
000142136b58  movabs   r9, 0x3333333333333333
000142136b62  sub      rcx, rax
000142136b65  mov      rax, rcx
000142136b68  and      rcx, r9
000142136b6b  shr      rax, 2
000142136b6f  and      rax, r9
000142136b72  add      rax, rcx
000142136b75  mov      rcx, rax
000142136b78  shr      rcx, 4
000142136b7c  add      rcx, rax
000142136b7f  movabs   rax, 0xf0f0f0f0f0f0f0f
000142136b89  and      rcx, rax
000142136b8c  movabs   rax, 0x101010101010101
000142136b96  imul     rcx, rax
000142136b9a  movzx    eax, byte ptr [rdx + rbx + 0x130]
000142136ba2  shr      rcx, 0x38
000142136ba6  add      rcx, rax
000142136ba9  mov      rax, qword ptr [rbx + 0x80]
000142136bb0  mov      rdx, qword ptr [rax + rcx*8]
000142136bb4  movabs   rax, 0x4d79452d486f9431
000142136bbe  ror      rdx, 0x38
000142136bc2  lea      rcx, [rbp + 0x77]
000142136bc6  add      rdx, rax
000142136bc9  mov      rax, qword ptr [rip + 0x1a429c8]
000142136bd0  xor      rdx, qword ptr [rax + 0x198]
000142136bd7  movabs   rax, 0xec99e783d64e4c83
000142136be1  xor      rdx, rax
000142136be4  movabs   rax, 0x327aecc3f519246f
000142136bee  sub      rdx, rax
000142136bf1  movzx    eax, byte ptr [rip + 0x17114fb]
000142136bf8  xor      rdx, rax
000142136bfb  mov      qword ptr [rbp + 0x77], rdx
000142136bff  call     0x140543440
000142136c04  je       0x142136c20
000142136c06  mov      ch, ch
000142136c08  jne      0x142136c39
000142136c0a  nop      
000142136c0b  nop      
000142136c0c  neg      bl
000142136c0e  pop      rdi
000142136c0f  add      ebp, 0xcd65a8d1
000142136c15  push     rbp
000142136c16  push     -0x45
000142136c18  add      esi, -0x48
000142136c1b  push     rcx
000142136c1c  sub      ebx, 0x1d740144
000142136c22  neg      ch
000142136c24  add      edi, 0xfae8ea4e
000142136c2a  je       0x142136c3d
000142136c2c  jo       0x142136c06
000142136c2e  sub      ch, 0x71
000142136c31  sub      esi, 0xdb3885a3
000142136c37  mov      eax, 0x4390475
000142136c3d  and      bh, byte ptr [rbp + 0x417e9]
000142136c43  add      byte ptr [rdi], cl
000142136c45  sub      byte ptr [rip + 0x11560f5], bh
000142136c4b  movss    xmm6, dword ptr [rsi + 0x38]
000142136c50  xor      edi, edi
000142136c52  cmp      dword ptr [r14 + 0xd8], edi
000142136c59  jle      0x14213707f
000142136c5f  xor      r15d, r15d
000142136c62  nop      dword ptr [rax]
000142136c66  nop      word ptr [rax + rax]
000142136c70  mov      rcx, qword ptr [r14 + 0xc8]
000142136c77  cmp      dword ptr [rcx + r15 + 0xa8], edi
000142136c7f  jne      0x142136d32
000142136c85  cmp      byte ptr [rcx + r15 + 0x24], 0
000142136c8b  jne      0x142136d32
000142136c91  mov      rcx, qword ptr [rcx + r15 + 0x2c]
000142136c96  call     0x142cb3e80
000142136c9b  mov      rbx, rax
000142136c9e  shr      rax, 0x30
000142136ca2  cmp      eax, 0xffff
000142136ca7  jne      0x142136cba
000142136ca9  cmp      ebx, -1
000142136cac  jne      0x142136cba
000142136cae  mov      rax, rbx
000142136cb1  shr      rax, 0x20
000142136cb5  test     ax, ax
000142136cb8  je       0x142136d32
000142136cba  movups   xmm0, xmmword ptr [rsi]
000142136cbd  lea      rdx, [rbp - 0x79]
000142136cc1  mov      rcx, rbx
000142136cc4  movaps   xmmword ptr [rbp - 0x79], xmm0
000142136cc8  call     0x142cb9a50
000142136ccd  movaps   xmm5, xmm0
000142136cd0  movaps   xmm3, xmm0
000142136cd3  subps    xmm5, xmmword ptr [rsi]
000142136cd6  movaps   xmm2, xmm5
000142136cd9  mulps    xmm2, xmm5
000142136cdc  movaps   xmm4, xmm2
000142136cdf  movaps   xmm1, xmm2
000142136ce2  shufps   xmm4, xmm2, 0x55
000142136ce6  shufps   xmm1, xmm2, 0
000142136cea  addps    xmm4, xmm1
000142136ced  shufps   xmm2, xmm2, 0xaa
000142136cf1  addps    xmm4, xmm2
000142136cf4  comiss   xmm4, xmm6
000142136cf7  jae      0x142136d25
000142136cf9  movaps   xmm1, xmm3
000142136cfc  movss    dword ptr [rbp - 0x69], xmm3
000142136d01  shufps   xmm1, xmm3, 0xaa
000142136d05  movaps   xmm7, xmm5
000142136d08  shufps   xmm3, xmm3, 0xff
000142136d0c  movaps   xmm6, xmm4
000142136d0f  shufps   xmm0, xmm0, 0x55
000142136d13  mov      r12d, edi
000142136d16  movss    dword ptr [rbp - 0x5d], xmm3
000142136d1b  movss    dword ptr [rbp - 0x65], xmm0
000142136d20  movss    dword ptr [rbp - 0x61], xmm1
000142136d25  mov      rcx, rbx
000142136d28  call     0x142cb46b0
000142136d2d  jmp      0x142136c9b
000142136d32  inc      edi
000142136d34  add      r15, 0xb0
000142136d3b  cmp      edi, dword ptr [r14 + 0xd8]
000142136d42  jl       0x142136c70
000142136d48  cmp      r12d, -1
000142136d4c  je       0x14213707f
000142136d52  mov      rcx, qword ptr [r14 + 0xc8]
000142136d59  movsxd   rax, r12d
000142136d5c  imul     rbx, rax, 0xb0
000142136d63  cmp      dword ptr [rcx + rbx + 0xa8], r12d
000142136d6b  jne      0x142136d78
000142136d6d  cmp      byte ptr [rcx + rbx + 0x35], 0
000142136d72  jne      0x14213707f
000142136d78  mov      rcx, qword ptr [rcx + rbx + 0x2c]
000142136d7d  call     0x142cb4770
000142136d82  mov      rcx, qword ptr [r14 + 0xc8]
000142136d89  movaps   xmm6, xmm0
000142136d8c  mov      rcx, qword ptr [rcx + rbx + 0x2c]
000142136d91  call     0x142cb48a0
000142136d96  cmp      dword ptr [rsi + 0x54], 1
000142136d9a  movaps   xmm2, xmm0
000142136d9d  movaps   xmm4, xmmword ptr [rbp - 0x69]
000142136da1  movaps   xmm3, xmm0
000142136da4  subps    xmm4, xmm6
000142136da7  shufps   xmm2, xmm0, 0xc9
000142136dab  movaps   xmmword ptr [rbp - 0x79], xmm0
000142136daf  shufps   xmm3, xmm3, 0xd2
000142136db3  movaps   xmm1, xmm4
000142136db6  movaps   xmm0, xmm4
000142136db9  shufps   xmm1, xmm4, 0xc9
000142136dbd  shufps   xmm0, xmm4, 0xd2
000142136dc1  mulps    xmm1, xmm3
000142136dc4  mulps    xmm0, xmm2
000142136dc7  subps    xmm1, xmm0
000142136dca  movss    xmm0, dword ptr [rbp - 0x6d]
000142136dcf  shufps   xmm0, xmm0, 0
000142136dd3  mulps    xmm0, xmm4
000142136dd6  addps    xmm1, xmm0
000142136dd9  movaps   xmm6, xmm1
000142136ddc  shufps   xmm6, xmm1, 0xc9
000142136de0  mulps    xmm6, xmm3
000142136de3  shufps   xmm1, xmm1, 0xd2
000142136de7  mulps    xmm1, xmm2
000142136dea  subps    xmm6, xmm1
000142136ded  mulps    xmm6, xmmword ptr [rip + 0x1155f8c]
000142136df4  addps    xmm6, xmm4
000142136df7  je       0x142136e69
000142136df9  movaps   xmm2, xmm7
000142136dfc  movaps   xmm0, xmm7
000142136dff  shufps   xmm2, xmm7, 0x55
000142136e03  movaps   xmm1, xmm7
000142136e06  mulss    xmm2, xmm2
000142136e0a  mulss    xmm0, xmm7
000142136e0e  shufps   xmm1, xmm7, 0xaa
000142136e12  mulss    xmm1, xmm1
000142136e16  addss    xmm2, xmm0
000142136e1a  addss    xmm2, xmm1
000142136e1e  comiss   xmm2, dword ptr [rip + 0xe43cab]
000142136e25  jb       0x142136e61
000142136e27  movaps   xmm3, xmm2
000142136e2a  movaps   xmm8, xmm7
000142136e2e  movaps   xmm2, xmmword ptr [rip + 0x125e25b]
000142136e35  shufps   xmm3, xmm3, 0
000142136e39  rsqrtps  xmm1, xmm3
000142136e3c  movaps   xmm0, xmm1
000142136e3f  mulps    xmm0, xmm1
000142136e42  mulps    xmm1, xmmword ptr [rip + 0x125e257]
000142136e49  mulps    xmm0, xmm3
000142136e4c  subps    xmm2, xmm0
000142136e4f  xorps    xmm0, xmm0
000142136e52  mulps    xmm2, xmm1
000142136e55  mulps    xmm8, xmm2
000142136e59  mulps    xmm2, xmm3
000142136e5c  comiss   xmm2, xmm0
000142136e5f  jae      0x142136e69
000142136e61  movaps   xmm8, xmmword ptr [rip + 0x1155f67]
000142136e69  movss    xmm1, dword ptr [rip + 0xe4dcc3]
000142136e71  movss    xmm0, dword ptr [rip + 0xf4e1bf]
000142136e79  mov      rdi, qword ptr [r14 + 0x10]
000142136e7d  call     0x14099ea20
000142136e82  mov      rax, qword ptr [r14 + 0xc8]
000142136e89  movss    xmm1, dword ptr [rip + 0x18e3be7]
000142136e91  movss    xmm2, dword ptr [rip + 0x18e3be3]
000142136e99  cmp      dword ptr [rax + rbx + 0xa8], r12d
000142136ea1  jne      0x142136f01
000142136ea3  cmp      byte ptr [rax + rbx + 0x24], 0
000142136ea8  jne      0x142136f01
000142136eaa  movss    dword ptr [rax + rbx + 0x64], xmm1
000142136eb0  movaps   xmm1, xmm10
000142136eb4  movss    dword ptr [rax + rbx + 0x60], xmm0
000142136eba  movaps   xmm0, xmm9
000142136ebe  movss    dword ptr [rax + rbx + 0x58], xmm6
000142136ec4  shufps   xmm1, xmm1, 0
000142136ec8  movss    dword ptr [rax + rbx + 0x68], xmm2
000142136ece  mov      byte ptr [rax + rbx + 0x35], 1
000142136ed3  mov      qword ptr [rax + rbx + 0x50], rdi
000142136ed8  mov      dword ptr [rax + rbx + 0x6c], 0
000142136ee0  shufps   xmm6, xmm6, 0x55
000142136ee4  movss    dword ptr [rax + rbx + 0x5c], xmm6
000142136eea  mulps    xmm1, xmmword ptr [rip + 0x1155edf]
000142136ef1  shufps   xmm0, xmm0, 0
000142136ef5  addps    xmm1, xmm8
000142136ef9  mulps    xmm1, xmm0
000142136efc  movups   xmmword ptr [rax + rbx + 0x40], xmm1
000142136f01  mov      rax, qword ptr [r14 + 0x80]
000142136f08  lea      r9, [rbp + 0x67]
000142136f0c  lea      r8, [rbp + 0x6f]
000142136f10  lea      rdx, [rbp - 0x79]
000142136f14  lea      rcx, [rbp + 0x7f]
000142136f18  mov      rbx, qword ptr [rax + 8]
000142136f1c  movabs   rax, 0x1e2421a4798a328
000142136f26  add      rbx, rax
000142136f29  movabs   rax, 0xe1379e3cb308170d
000142136f33  ror      rbx, 0x22
000142136f37  xor      rbx, rax
000142136f3a  ror      rbx, 0x2b
000142136f3e  call     0x142001f80
000142136f43  mov      r8d, dword ptr [rbp + 0x67]
000142136f47  movabs   r9, 0x5555555555555555
000142136f51  mov      ecx, dword ptr [rbp + 0x6f]
000142136f54  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
000142136f5c  mov      rdi, rdx
000142136f5f  and      rdx, qword ptr [rbp - 0x79]
000142136f63  and      rdi, qword ptr [rbp + 0x7f]
000142136f67  mov      rax, rdx
000142136f6a  shr      rax, 1
000142136f6d  and      rax, r9
000142136f70  shr      rdi, cl
000142136f73  sub      rdx, rax
000142136f76  movabs   r9, 0x3333333333333333
000142136f80  mov      rax, rdx
000142136f83  and      rdx, r9
000142136f86  shr      rax, 2
000142136f8a  and      rax, r9
000142136f8d  add      rax, rdx
000142136f90  mov      rcx, rax
000142136f93  shr      rcx, 4
000142136f97  add      rcx, rax
000142136f9a  movabs   rax, 0xf0f0f0f0f0f0f0f
000142136fa4  and      rcx, rax
000142136fa7  movabs   rax, 0x101010101010101
000142136fb1  imul     rcx, rax
000142136fb5  movzx    eax, byte ptr [r8 + rbx + 0x130]
000142136fbe  shr      rcx, 0x38
000142136fc2  add      rcx, rax
000142136fc5  mov      rax, qword ptr [rbx + 0x80]
000142136fcc  mov      rdx, qword ptr [rax + rcx*8]
000142136fd0  movabs   rax, 0x4d79452d486f9431
000142136fda  ror      rdx, 0x38
000142136fde  lea      rcx, [rbp + 0x77]
000142136fe2  add      rdx, rax
000142136fe5  mov      rax, qword ptr [rip + 0x1a425ac]
000142136fec  xor      rdx, qword ptr [rax + 0x198]
000142136ff3  movabs   rax, 0xec99e783d64e4c83
000142136ffd  xor      rdx, rax
000142137000  movabs   rax, 0x327aecc3f519246f
00014213700a  sub      rdx, rax
00014213700d  movzx    eax, byte ptr [rip + 0x17110df]
000142137014  xor      rdx, rax
000142137017  mov      qword ptr [rbp + 0x77], rdx
00014213701b  call     0x140543440
000142137020  jne      0x142137041
000142137022  mov      ah, ah
000142137024  je       0x142137027
000142137026  call     0x14214a29f
00014213702b  push     0x7890170f
000142137030  jnp      0x142141839
000142137036  call     0x142140faa
00014213703b  push     rbx
00014213703c  neg      dl
00014213703e  pop      rdi
00014213703f  jb       0x1421488ba
000142137045  sub      bl, 0x15
000142137048  call     0x1421423dd
00014213704d  pop      rdx
00014213704e  sub      ecx, 0xbdc6e1ec
000142137054  sub      dl, 0x78
000142137057  adc      sil, byte ptr [r8 + 0x458b489d]
00014213705e  ja       0x142137057
000142137060  fisttp   word ptr [rax - 0x75]
000142137063  enter    0x4ba, 0
000142137067  add      byte ptr [rax], al
000142137069  shl      rcx, 0x2b
00014213706d  shr      rax, 0x15
000142137071  or       rcx, rax
000142137074  movsxd   rax, edi
000142137077  and      rcx, rax
00014213707a  call     0x141fffdb0
00014213707f  mov      rdi, qword ptr [rsp + 0xc0]
000142137087  lea      r11, [rsp + 0xc8]
00014213708f  movaps   xmm6, xmmword ptr [r11 - 0x18]
000142137094  movaps   xmm7, xmmword ptr [r11 - 0x28]
000142137099  movaps   xmm8, xmmword ptr [r11 - 0x38]
00014213709e  movaps   xmm9, xmmword ptr [r11 - 0x48]
0001421370a3  movaps   xmm10, xmmword ptr [r11 - 0x58]
0001421370a8  mov      rsp, r11
0001421370ab  pop      r15
0001421370ad  pop      r14
0001421370af  pop      r12
0001421370b1  pop      rsi
0001421370b2  pop      rbx
0001421370b3  pop      rbp
0001421370b4  ret      
