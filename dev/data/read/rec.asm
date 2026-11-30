### FUNC 0x1421362f3 0x142136352 len=95
1421362f3  imul     rdx, r8, 0xb0
1421362fa  inc      ecx
1421362fc  mov      rax, r9
1421362ff  add      rdx, 0xa0
142136306  add      rdx, rbp
142136309  sub      rax, r8
14213630c  nop      dword ptr [rax]
142136310  mov      dword ptr [rdx], ecx
142136312  lea      rdx, [rdx + 0xb0]
142136319  inc      ecx
14213631b  sub      rax, 1
14213631f  jne      0x142136310
142136321  lea      rsi, [rbx + 0x14]
142136325  imul     rax, r9, 0xb0
14213632c  mov      dword ptr [rax + rbp + 0xa0], 0xffffffff
142136337  mov      rcx, qword ptr [rbx]
14213633a  call     0x142cadf00
14213633f  mov      qword ptr [rbx], rbp
142136342  mov      rbp, qword ptr [rsp + 0x50]
142136347  mov      dword ptr [rbx + 0xc], r14d
14213634b  mov      r14, qword ptr [rsp + 0x58]
142136350  jmp      0x142136356
### FUNC 0x142136352 0x142136392 len=64
142136352  lea      rsi, [rcx + 0x14]
142136356  movsxd   r9, dword ptr [rbx + 0x14]
14213635a  mov      rdx, qword ptr [rbx]
14213635d  mov      eax, r9d
142136360  imul     r8, r9, 0xb0
142136367  mov      ecx, dword ptr [r8 + rdx + 0xa0]
14213636f  mov      dword ptr [rsi], ecx
142136371  mov      dword ptr [r8 + rdx + 0xa0], r9d
142136379  lea      edx, [r9 + 1]
14213637d  inc      dword ptr [rbx + 8]
142136380  cmp      dword ptr [rbx + 0x10], edx
142136383  cmovg    edx, dword ptr [rbx + 0x10]
142136387  mov      dword ptr [rbx + 0x10], edx
14213638a  add      rsp, 0x30
14213638e  pop      rdi
14213638f  pop      rsi
142136390  pop      rbx
142136391  ret      
### FUNC 0x1421363a0 0x1421363be len=30
1421363a0  push     rbx
1421363a2  push     rdi
1421363a3  push     r14
1421363a5  sub      rsp, 0x30
1421363a9  cmp      dword ptr [rcx + 0x14], -1
1421363ad  mov      rbx, rcx
1421363b0  jne      0x1421365c1
1421363b6  mov      r8d, dword ptr [rcx + 0xc]
1421363ba  mov      eax, r8d
1421363bd  cdq      
### FUNC 0x1421363be 0x1421363d1 len=19
1421363be  mov      qword ptr [rsp + 0x50], rbp
1421363c3  sub      eax, edx
1421363c5  mov      qword ptr [rsp + 0x58], rsi
1421363ca  sar      eax, 1
1421363cc  mov      edx, 0x10
### FUNC 0x1421363d1 0x142136564 len=403
1421363d1  mov      qword ptr [rsp + 0x60], r15
1421363d6  lea      ebp, [rax + r8]
1421363da  mov      eax, 2
1421363df  cmp      ebp, eax
1421363e1  lea      r8, [rip + 0xe44618]
1421363e8  mov      qword ptr [rsp + 0x20], r8
1421363ed  cmovl    ebp, eax
1421363f0  xor      r9d, r9d
1421363f3  imul     ecx, ebp, 0xb0
1421363f9  call     0x142cadee0
1421363fe  movsxd   r15, ebp
142136401  xor      edx, edx
142136403  imul     r8, r15, 0xb0
14213640a  mov      rcx, rax
14213640d  mov      rsi, rax
142136410  call     0x142efe950
142136415  movsxd   rcx, dword ptr [rbx + 0xc]
142136419  lea      r14, [rbx + 0x14]
14213641d  mov      r8, qword ptr [rbx]
142136420  imul     r9, rcx, 0xb0
142136427  add      r9, rsi
14213642a  cmp      rsi, r9
14213642d  je       0x14213654c
142136433  lea      rdx, [rsi + 0x24]
142136437  nop      word ptr [rax + rax]
142136440  mov      rcx, r8
142136443  lea      rdx, [rdx + 0xb0]
14213644a  mov      rax, r8
14213644d  add      r8, 0xb0
142136454  movups   xmm0, xmmword ptr [rcx]
142136457  movups   xmmword ptr [rdx - 0xd4], xmm0
14213645e  movups   xmm1, xmmword ptr [rcx + 0x10]
142136462  movups   xmmword ptr [rdx - 0xc4], xmm1
142136469  mov      eax, dword ptr [rcx + 0x20]
14213646c  mov      dword ptr [rdx - 0xb4], eax
142136472  movzx    eax, byte ptr [rcx + 0x24]
142136476  mov      byte ptr [rdx - 0xb0], al
14213647c  mov      eax, dword ptr [rcx + 0x28]
14213647f  mov      dword ptr [rdx - 0xac], eax
142136485  mov      rax, qword ptr [rcx + 0x2c]
142136489  mov      qword ptr [rdx - 0xa8], rax
142136490  movzx    eax, byte ptr [rcx + 0x34]
142136494  mov      byte ptr [rdx - 0xa0], al
14213649a  movzx    eax, byte ptr [rcx + 0x35]
14213649e  mov      byte ptr [rdx - 0x9f], al
1421364a4  movups   xmm0, xmmword ptr [rcx + 0x40]
1421364a8  movups   xmmword ptr [rdx - 0x94], xmm0
1421364af  mov      rax, qword ptr [rcx + 0x50]
1421364b3  mov      qword ptr [rdx - 0x84], rax
1421364ba  mov      eax, dword ptr [rcx + 0x58]
1421364bd  mov      dword ptr [rdx - 0x7c], eax
1421364c0  mov      eax, dword ptr [rcx + 0x5c]
1421364c3  mov      dword ptr [rdx - 0x78], eax
1421364c6  mov      eax, dword ptr [rcx + 0x60]
1421364c9  mov      dword ptr [rdx - 0x74], eax
1421364cc  mov      eax, dword ptr [rcx + 0x64]
1421364cf  mov      dword ptr [rdx - 0x70], eax
1421364d2  mov      eax, dword ptr [rcx + 0x68]
1421364d5  mov      dword ptr [rdx - 0x6c], eax
1421364d8  mov      eax, dword ptr [rcx + 0x6c]
1421364db  mov      dword ptr [rdx - 0x68], eax
1421364de  movups   xmm0, xmmword ptr [rcx + 0x70]
1421364e2  movups   xmmword ptr [rdx - 0x64], xmm0
1421364e6  mov      eax, dword ptr [rcx + 0x80]
1421364ec  mov      dword ptr [rdx - 0x54], eax
1421364ef  mov      rax, qword ptr [rcx + 0x90]
1421364f6  mov      qword ptr [rdx - 0x44], rax
1421364fa  mov      eax, dword ptr [rcx + 0x98]
142136500  mov      dword ptr [rdx - 0x3c], eax
142136503  movzx    eax, byte ptr [rcx + 0x9c]
14213650a  mov      byte ptr [rdx - 0x38], al
14213650d  mov      eax, dword ptr [rcx + 0xa0]
142136513  mov      dword ptr [rdx - 0x34], eax
142136516  mov      eax, dword ptr [rcx + 0xa0]
14213651c  mov      dword ptr [rdx - 0x34], eax
14213651f  movzx    eax, byte ptr [rcx + 0xa4]
142136526  mov      byte ptr [rdx - 0x30], al
142136529  mov      eax, dword ptr [rcx + 0xa8]
14213652f  mov      dword ptr [rdx - 0x2c], eax
142136532  mov      eax, dword ptr [rcx + 0xa8]
142136538  mov      dword ptr [rdx - 0x2c], eax
14213653b  lea      rax, [rdx - 0x24]
14213653f  cmp      rax, r9
142136542  jne      0x142136440
142136548  lea      r14, [rbx + 0x14]
14213654c  movsxd   rcx, dword ptr [rbx + 0xc]
142136550  lea      r9, [r15 - 1]
142136554  mov      r15, qword ptr [rsp + 0x60]
142136559  mov      r8, rcx
14213655c  mov      dword ptr [rbx + 0x14], ecx
14213655f  cmp      rcx, r9
142136562  jge      0x142136595
### FUNC 0x142136564 0x1421365c1 len=93
142136564  imul     rdx, r8, 0xb0
14213656b  inc      ecx
14213656d  mov      rax, r9
142136570  add      rdx, 0xa8
142136577  add      rdx, rsi
14213657a  sub      rax, r8
14213657d  nop      dword ptr [rax]
142136580  mov      dword ptr [rdx], ecx
142136582  lea      rdx, [rdx + 0xb0]
142136589  inc      ecx
14213658b  sub      rax, 1
14213658f  jne      0x142136580
142136591  lea      r14, [rbx + 0x14]
142136595  imul     rax, r9, 0xb0
14213659c  mov      dword ptr [rax + rsi + 0xa8], 0xffffffff
1421365a7  mov      rcx, qword ptr [rbx]
1421365aa  call     0x142cadf00
1421365af  mov      qword ptr [rbx], rsi
1421365b2  mov      rsi, qword ptr [rsp + 0x58]
1421365b7  mov      dword ptr [rbx + 0xc], ebp
1421365ba  mov      rbp, qword ptr [rsp + 0x50]
1421365bf  jmp      0x1421365c5
### FUNC 0x1421365c1 0x142136603 len=66
1421365c1  lea      r14, [rcx + 0x14]
1421365c5  movsxd   r9, dword ptr [rbx + 0x14]
1421365c9  mov      rdx, qword ptr [rbx]
1421365cc  mov      eax, r9d
1421365cf  imul     r8, r9, 0xb0
1421365d6  mov      ecx, dword ptr [r8 + rdx + 0xa8]
1421365de  mov      dword ptr [r14], ecx
1421365e1  mov      dword ptr [r8 + rdx + 0xa8], r9d
1421365e9  lea      edx, [r9 + 1]
1421365ed  inc      dword ptr [rbx + 8]
1421365f0  cmp      dword ptr [rbx + 0x10], edx
1421365f3  cmovg    edx, dword ptr [rbx + 0x10]
1421365f7  mov      dword ptr [rbx + 0x10], edx
1421365fa  add      rsp, 0x30
1421365fe  pop      r14
142136600  pop      rdi
142136601  pop      rbx
142136602  ret      
### FUNC 0x142136610 0x142136667 len=87
142136610  mov      qword ptr [rsp + 0x10], rbx
142136615  mov      qword ptr [rsp + 0x18], rbp
14213661a  mov      qword ptr [rsp + 0x20], rsi
14213661f  push     r14
142136621  sub      rsp, 0x40
142136625  mov      rbx, rcx
142136628  movzx    esi, r9b
14213662c  mov      rcx, qword ptr [rcx + 0xa0]
142136633  mov      rbp, r8
142136636  mov      rax, rcx
142136639  mov      r14, rdx
14213663c  shr      rax, 0x30
142136640  cmp      eax, 0xffff
142136645  jne      0x142136659
142136647  cmp      ecx, -1
14213664a  jne      0x142136659
14213664c  shr      rcx, 0x20
142136650  test     cx, cx
142136653  je       0x1421367df
142136659  cmp      dword ptr [rip + 0x2017dfc], 2
142136660  mov      rcx, qword ptr [rbx + 0xa0]
### FUNC 0x142136667 0x1421366e2 len=123
142136667  mov      qword ptr [rsp + 0x50], rdi
14213666c  mov      rdi, qword ptr [rbx + 0xb0]
142136673  jne      0x1421366e2
142136675  mov      rdx, qword ptr [rdi + 0x50]
142136679  call     0x142cb3a40
14213667e  mov      rcx, rdi
142136681  call     0x142ced8f0
142136686  lea      rcx, [rdi + 0x20]
14213668a  call     0x142ccc1a0
14213668f  mov      eax, dword ptr [rbx + 0xc4]
142136695  mov      rcx, qword ptr [rbx + 0xb0]
14213669c  mov      dword ptr [rcx + 0xa0], eax
1421366a2  xor      eax, eax
1421366a4  dec      dword ptr [rbx + 0xb8]
1421366aa  mov      dword ptr [rbx + 0xc4], eax
1421366b0  mov      rcx, qword ptr [rbx + 0xa0]
1421366b7  call     0x142cc4150
1421366bc  mov      rax, qword ptr [rip + 0x125e9ed]
1421366c3  mov      rcx, qword ptr [rbx + 0x80]
1421366ca  mov      qword ptr [rbx + 0xa0], rax
1421366d1  call     0x142046e50
1421366d6  mov      byte ptr [rbx + 0x228], 1
1421366dd  jmp      0x1421367da
### FUNC 0x1421366e2 0x1421367da len=248
1421366e2  movaps   xmmword ptr [rsp + 0x30], xmm6
1421366e7  call     0x142cb4770
1421366ec  mov      rcx, qword ptr [rbx + 0xa0]
1421366f3  movaps   xmm6, xmm0
1421366f6  call     0x142cb48a0
1421366fb  movups   xmm4, xmmword ptr [r14]
1421366ff  movaps   xmm2, xmm0
142136702  movaps   xmm3, xmm0
142136705  shufps   xmm2, xmm0, 0xc9
142136709  movaps   xmmword ptr [rsp + 0x20], xmm0
14213670e  subps    xmm4, xmm6
142136711  shufps   xmm3, xmm3, 0xd2
142136715  movzx    eax, sil
142136719  xor      al, 1
14213671b  mov      edx, 4
142136720  movaps   xmm1, xmm4
142136723  movaps   xmm0, xmm4
142136726  shufps   xmm0, xmm4, 0xd2
14213672a  mulps    xmm0, xmm2
14213672d  shufps   xmm1, xmm4, 0xc9
142136731  mulps    xmm1, xmm3
142136734  subps    xmm1, xmm0
142136737  movss    xmm0, dword ptr [rsp + 0x2c]
14213673d  shufps   xmm0, xmm0, 0
142136741  mulps    xmm0, xmm4
142136744  addps    xmm1, xmm0
142136747  movaps   xmm0, xmm1
14213674a  shufps   xmm0, xmm1, 0xc9
14213674e  mulps    xmm0, xmm3
142136751  shufps   xmm1, xmm1, 0xd2
142136755  mulps    xmm1, xmm2
142136758  subps    xmm0, xmm1
14213675b  mulps    xmm0, xmmword ptr [rip + 0x115661e]
142136762  mov      byte ptr [rbx + 0x22b], al
142136768  mov      byte ptr [rbx + 0x22a], 1
14213676f  mov      byte ptr [rbx + 0x229], sil
142136776  mov      byte ptr [rdi + 0x59], 1
14213677a  mov      rax, qword ptr [rbx + 0x10]
14213677e  addps    xmm0, xmm4
142136781  mov      qword ptr [rdi + 0x70], rax
142136785  xor      eax, eax
142136787  mov      dword ptr [rdi + 0x80], eax
14213678d  movss    dword ptr [rdi + 0x78], xmm0
142136792  shufps   xmm0, xmm0, 0x55
142136796  movss    dword ptr [rdi + 0x7c], xmm0
14213679b  movss    xmm0, dword ptr [rip + 0x18e42d5]
1421367a3  movss    dword ptr [rdi + 0x84], xmm0
1421367ab  movss    xmm1, dword ptr [rip + 0x18e42c9]
1421367b3  movss    dword ptr [rdi + 0x88], xmm1
1421367bb  mov      dword ptr [rdi + 0x8c], eax
1421367c1  movups   xmm0, xmmword ptr [rbp]
1421367c5  movups   xmmword ptr [rdi + 0x60], xmm0
1421367c9  mov      rcx, qword ptr [rbx + 0x88]
1421367d0  call     0x141fffdb0
1421367d5  movaps   xmm6, xmmword ptr [rsp + 0x30]
### FUNC 0x1421367da 0x1421367df len=5
1421367da  mov      rdi, qword ptr [rsp + 0x50]
### FUNC 0x1421367df 0x1421367f5 len=22
1421367df  mov      rbx, qword ptr [rsp + 0x58]
1421367e4  mov      rbp, qword ptr [rsp + 0x60]
1421367e9  mov      rsi, qword ptr [rsp + 0x68]
1421367ee  add      rsp, 0x40
1421367f2  pop      r14
1421367f4  ret      
### FUNC 0x142136800 0x1421370b5 len=2229
142136800  mov      rax, rsp
142136803  push     rbp
142136804  push     rbx
142136805  push     rsi
142136806  push     r12
142136808  push     r14
14213680a  push     r15
14213680c  lea      rbp, [rax - 0x5f]
142136810  sub      rsp, 0xc8
142136817  cmp      dword ptr [rdx + 0x54], 1
14213681b  mov      rsi, rdx
14213681e  movaps   xmmword ptr [rax - 0x48], xmm6
142136822  mov      r14, rcx
142136825  movaps   xmmword ptr [rax - 0x58], xmm7
142136829  movaps   xmm7, xmmword ptr [rip + 0x1156510]
142136830  movaps   xmmword ptr [rax - 0x68], xmm8
142136835  movaps   xmm8, xmm7
142136839  movaps   xmmword ptr [rax - 0x78], xmm9
14213683e  movss    xmm9, dword ptr [rdx + 0x30]
142136844  movaps   xmmword ptr [rsp + 0x70], xmm10
14213684a  movss    xmm10, dword ptr [rdx + 0x44]
142136850  movaps   xmmword ptr [rbp - 0x69], xmm7
142136854  jne      0x14213685b
142136856  movups   xmm8, xmmword ptr [rdx + 0x10]
14213685b  movss    xmm6, dword ptr [rdx + 0x38]
142136860  xor      ebx, ebx
142136862  mov      r12d, 0xffffffff
142136868  mov      qword ptr [rsp + 0xc0], rdi
142136870  mov      r15d, r12d
142136873  cmp      dword ptr [rcx + 0xc0], ebx
142136879  jle      0x142136c4b
14213687f  xor      edi, edi
142136881  nop      dword ptr [rax]
142136885  nop      word ptr [rax + rax]
142136890  mov      rcx, qword ptr [r14 + 0xb0]
142136897  cmp      dword ptr [rdi + rcx + 0xa0], ebx
14213689e  jne      0x14213690d
1421368a0  movups   xmm0, xmmword ptr [rsi]
1421368a3  lea      rdx, [rbp - 0x79]
1421368a7  mov      rcx, qword ptr [rdi + rcx + 0x50]
1421368ac  movaps   xmmword ptr [rbp - 0x79], xmm0
1421368b0  call     0x142cb9a50
1421368b5  movaps   xmm5, xmm0
1421368b8  movaps   xmm3, xmm0
1421368bb  subps    xmm5, xmmword ptr [rsi]
1421368be  movaps   xmm2, xmm5
1421368c1  mulps    xmm2, xmm5
1421368c4  movaps   xmm4, xmm2
1421368c7  movaps   xmm1, xmm2
1421368ca  shufps   xmm4, xmm2, 0x55
1421368ce  shufps   xmm1, xmm2, 0
1421368d2  addps    xmm4, xmm1
1421368d5  shufps   xmm2, xmm2, 0xaa
1421368d9  addps    xmm4, xmm2
1421368dc  comiss   xmm4, xmm6
1421368df  jae      0x14213690d
1421368e1  movaps   xmm1, xmm3
1421368e4  movss    dword ptr [rbp - 0x69], xmm3
1421368e9  shufps   xmm1, xmm3, 0xaa
1421368ed  movaps   xmm7, xmm5
1421368f0  shufps   xmm3, xmm3, 0xff
1421368f4  movaps   xmm6, xmm4
1421368f7  shufps   xmm0, xmm0, 0x55
1421368fb  mov      r15d, ebx
1421368fe  movss    dword ptr [rbp - 0x5d], xmm3
142136903  movss    dword ptr [rbp - 0x65], xmm0
142136908  movss    dword ptr [rbp - 0x61], xmm1
14213690d  inc      ebx
14213690f  add      rdi, 0xb0
142136916  cmp      ebx, dword ptr [r14 + 0xc0]
14213691d  jl       0x142136890
142136923  cmp      r15d, r12d
142136926  je       0x142136c44
14213692c  movsxd   rax, r15d
14213692f  imul     rbx, rax, 0xb0
142136936  mov      rax, qword ptr [r14 + 0xb0]
14213693d  cmp      dword ptr [rbx + rax + 0xa0], r15d
142136945  jne      0x142136952
142136947  cmp      byte ptr [rbx + rax + 0x59], 0
14213694c  jne      0x14213707f
142136952  mov      rcx, qword ptr [r14 + 0xa0]
142136959  call     0x142cb4770
14213695e  mov      rcx, qword ptr [r14 + 0xa0]
142136965  movaps   xmm6, xmm0
142136968  call     0x142cb48a0
14213696d  cmp      dword ptr [rsi + 0x54], 1
142136971  movaps   xmm2, xmm0
142136974  movaps   xmm4, xmmword ptr [rbp - 0x69]
142136978  movaps   xmm3, xmm0
14213697b  subps    xmm4, xmm6
14213697e  shufps   xmm2, xmm0, 0xc9
142136982  movaps   xmmword ptr [rbp - 0x79], xmm0
142136986  shufps   xmm3, xmm3, 0xd2
14213698a  movaps   xmm1, xmm4
14213698d  movaps   xmm0, xmm4
142136990  shufps   xmm1, xmm4, 0xc9
142136994  shufps   xmm0, xmm4, 0xd2
142136998  mulps    xmm1, xmm3
14213699b  mulps    xmm0, xmm2
14213699e  subps    xmm1, xmm0
1421369a1  movss    xmm0, dword ptr [rbp - 0x6d]
1421369a6  shufps   xmm0, xmm0, 0
1421369aa  mulps    xmm0, xmm4
1421369ad  addps    xmm1, xmm0
1421369b0  movaps   xmm6, xmm1
1421369b3  shufps   xmm6, xmm1, 0xc9
1421369b7  mulps    xmm6, xmm3
1421369ba  shufps   xmm1, xmm1, 0xd2
1421369be  mulps    xmm1, xmm2
1421369c1  subps    xmm6, xmm1
1421369c4  mulps    xmm6, xmmword ptr [rip + 0x11563b5]
1421369cb  addps    xmm6, xmm4
1421369ce  je       0x142136a40
1421369d0  movaps   xmm2, xmm7
1421369d3  movaps   xmm0, xmm7
1421369d6  shufps   xmm2, xmm7, 0x55
1421369da  movaps   xmm1, xmm7
1421369dd  mulss    xmm2, xmm2
1421369e1  mulss    xmm0, xmm7
1421369e5  shufps   xmm1, xmm7, 0xaa
1421369e9  mulss    xmm1, xmm1
1421369ed  addss    xmm2, xmm0
1421369f1  addss    xmm2, xmm1
1421369f5  comiss   xmm2, dword ptr [rip + 0xe440d4]
1421369fc  jb       0x142136a38
1421369fe  movaps   xmm3, xmm2
142136a01  movaps   xmm8, xmm7
142136a05  movaps   xmm2, xmmword ptr [rip + 0x125e684]
142136a0c  shufps   xmm3, xmm3, 0
142136a10  rsqrtps  xmm1, xmm3
142136a13  movaps   xmm0, xmm1
142136a16  mulps    xmm0, xmm1
142136a19  mulps    xmm1, xmmword ptr [rip + 0x125e680]
142136a20  mulps    xmm0, xmm3
142136a23  subps    xmm2, xmm0
142136a26  xorps    xmm0, xmm0
142136a29  mulps    xmm2, xmm1
142136a2c  mulps    xmm8, xmm2
142136a30  mulps    xmm2, xmm3
142136a33  comiss   xmm2, xmm0
142136a36  jae      0x142136a40
142136a38  movaps   xmm8, xmmword ptr [rip + 0x1156390]
142136a40  movss    xmm1, dword ptr [rip + 0xe4e0ec]
142136a48  movss    xmm0, dword ptr [rip + 0xf4e5e8]
142136a50  mov      rdi, qword ptr [r14 + 0x10]
142136a54  call     0x14099ea20
142136a59  cmp      byte ptr [r14 + 0x78], 0
142136a5e  movss    xmm1, dword ptr [rip + 0x18e4012]
142136a66  movss    xmm2, dword ptr [rip + 0x18e400e]
142136a6e  je       0x142136ae4
142136a70  mov      rax, qword ptr [r14 + 0xb0]
142136a77  cmp      dword ptr [rbx + rax + 0xa0], r15d
142136a7f  jne      0x142136ae4
142136a81  movss    dword ptr [rbx + rax + 0x84], xmm1
142136a8a  movaps   xmm1, xmm10
142136a8e  movss    dword ptr [rbx + rax + 0x80], xmm0
142136a97  movaps   xmm0, xmm9
142136a9b  movss    dword ptr [rbx + rax + 0x78], xmm6
142136aa1  shufps   xmm1, xmm1, 0
142136aa5  movss    dword ptr [rbx + rax + 0x88], xmm2
142136aae  mov      byte ptr [rbx + rax + 0x59], 1
142136ab3  mov      qword ptr [rbx + rax + 0x70], rdi
142136ab8  mov      dword ptr [rbx + rax + 0x8c], 0
142136ac3  shufps   xmm6, xmm6, 0x55
142136ac7  movss    dword ptr [rbx + rax + 0x7c], xmm6
142136acd  mulps    xmm1, xmmword ptr [rip + 0x11562fc]
142136ad4  shufps   xmm0, xmm0, 0
142136ad8  addps    xmm1, xmm8
142136adc  mulps    xmm1, xmm0
142136adf  movups   xmmword ptr [rbx + rax + 0x60], xmm1
142136ae4  mov      rax, qword ptr [r14 + 0x80]
142136aeb  lea      r9, [rbp + 0x67]
142136aef  lea      r8, [rbp + 0x6f]
142136af3  lea      rdx, [rbp - 0x79]
142136af7  lea      rcx, [rbp + 0x7f]
142136afb  mov      rbx, qword ptr [rax + 8]
142136aff  movabs   rax, 0x1e2421a4798a328
142136b09  add      rbx, rax
142136b0c  movabs   rax, 0xe1379e3cb308170d
142136b16  ror      rbx, 0x22
142136b1a  xor      rbx, rax
142136b1d  ror      rbx, 0x2b
142136b21  call     0x142001f80
142136b26  mov      edx, dword ptr [rbp + 0x67]
142136b29  movabs   r9, 0x5555555555555555
142136b33  mov      ecx, dword ptr [rbp + 0x6f]
142136b36  mov      rdi, qword ptr [rbp + 0x7f]
142136b3a  mov      rax, qword ptr [rbx + rdx*8 + 0x110]
142136b42  and      rdi, rax
142136b45  shr      rdi, cl
142136b48  mov      rcx, qword ptr [rbp - 0x79]
142136b4c  and      rcx, rax
142136b4f  mov      rax, rcx
142136b52  shr      rax, 1
142136b55  and      rax, r9
142136b58  movabs   r9, 0x3333333333333333
142136b62  sub      rcx, rax
142136b65  mov      rax, rcx
142136b68  and      rcx, r9
142136b6b  shr      rax, 2
142136b6f  and      rax, r9
142136b72  add      rax, rcx
142136b75  mov      rcx, rax
142136b78  shr      rcx, 4
142136b7c  add      rcx, rax
142136b7f  movabs   rax, 0xf0f0f0f0f0f0f0f
142136b89  and      rcx, rax
142136b8c  movabs   rax, 0x101010101010101
142136b96  imul     rcx, rax
142136b9a  movzx    eax, byte ptr [rdx + rbx + 0x130]
142136ba2  shr      rcx, 0x38
142136ba6  add      rcx, rax
142136ba9  mov      rax, qword ptr [rbx + 0x80]
142136bb0  mov      rdx, qword ptr [rax + rcx*8]
142136bb4  movabs   rax, 0x4d79452d486f9431
142136bbe  ror      rdx, 0x38
142136bc2  lea      rcx, [rbp + 0x77]
142136bc6  add      rdx, rax
142136bc9  mov      rax, qword ptr [rip + 0x1a429c8]
142136bd0  xor      rdx, qword ptr [rax + 0x198]
142136bd7  movabs   rax, 0xec99e783d64e4c83
142136be1  xor      rdx, rax
142136be4  movabs   rax, 0x327aecc3f519246f
142136bee  sub      rdx, rax
142136bf1  movzx    eax, byte ptr [rip + 0x17114fb]
142136bf8  xor      rdx, rax
142136bfb  mov      qword ptr [rbp + 0x77], rdx
142136bff  call     0x140543440
142136c04  je       0x142136c20
142136c06  mov      ch, ch
142136c08  jne      0x142136c39
142136c0a  nop      
142136c0b  nop      
142136c0c  neg      bl
142136c0e  pop      rdi
142136c0f  add      ebp, 0xcd65a8d1
142136c15  push     rbp
142136c16  push     -0x45
142136c18  add      esi, -0x48
142136c1b  push     rcx
142136c1c  sub      ebx, 0x1d740144
142136c22  neg      ch
142136c24  add      edi, 0xfae8ea4e
142136c2a  je       0x142136c3d
142136c2c  jo       0x142136c06
142136c2e  sub      ch, 0x71
142136c31  sub      esi, 0xdb3885a3
142136c37  mov      eax, 0x4390475
142136c3d  and      bh, byte ptr [rbp + 0x417e9]
142136c43  add      byte ptr [rdi], cl
142136c45  sub      byte ptr [rip + 0x11560f5], bh
142136c4b  movss    xmm6, dword ptr [rsi + 0x38]
142136c50  xor      edi, edi
142136c52  cmp      dword ptr [r14 + 0xd8], edi
142136c59  jle      0x14213707f
142136c5f  xor      r15d, r15d
142136c62  nop      dword ptr [rax]
142136c66  nop      word ptr [rax + rax]
142136c70  mov      rcx, qword ptr [r14 + 0xc8]
142136c77  cmp      dword ptr [rcx + r15 + 0xa8], edi
142136c7f  jne      0x142136d32
142136c85  cmp      byte ptr [rcx + r15 + 0x24], 0
142136c8b  jne      0x142136d32
142136c91  mov      rcx, qword ptr [rcx + r15 + 0x2c]
142136c96  call     0x142cb3e80
142136c9b  mov      rbx, rax
142136c9e  shr      rax, 0x30
142136ca2  cmp      eax, 0xffff
142136ca7  jne      0x142136cba
142136ca9  cmp      ebx, -1
142136cac  jne      0x142136cba
142136cae  mov      rax, rbx
142136cb1  shr      rax, 0x20
142136cb5  test     ax, ax
142136cb8  je       0x142136d32
142136cba  movups   xmm0, xmmword ptr [rsi]
142136cbd  lea      rdx, [rbp - 0x79]
142136cc1  mov      rcx, rbx
142136cc4  movaps   xmmword ptr [rbp - 0x79], xmm0
142136cc8  call     0x142cb9a50
142136ccd  movaps   xmm5, xmm0
142136cd0  movaps   xmm3, xmm0
142136cd3  subps    xmm5, xmmword ptr [rsi]
142136cd6  movaps   xmm2, xmm5
142136cd9  mulps    xmm2, xmm5
142136cdc  movaps   xmm4, xmm2
142136cdf  movaps   xmm1, xmm2
142136ce2  shufps   xmm4, xmm2, 0x55
142136ce6  shufps   xmm1, xmm2, 0
142136cea  addps    xmm4, xmm1
142136ced  shufps   xmm2, xmm2, 0xaa
142136cf1  addps    xmm4, xmm2
142136cf4  comiss   xmm4, xmm6
142136cf7  jae      0x142136d25
142136cf9  movaps   xmm1, xmm3
142136cfc  movss    dword ptr [rbp - 0x69], xmm3
142136d01  shufps   xmm1, xmm3, 0xaa
142136d05  movaps   xmm7, xmm5
142136d08  shufps   xmm3, xmm3, 0xff
142136d0c  movaps   xmm6, xmm4
142136d0f  shufps   xmm0, xmm0, 0x55
142136d13  mov      r12d, edi
142136d16  movss    dword ptr [rbp - 0x5d], xmm3
142136d1b  movss    dword ptr [rbp - 0x65], xmm0
142136d20  movss    dword ptr [rbp - 0x61], xmm1
142136d25  mov      rcx, rbx
142136d28  call     0x142cb46b0
142136d2d  jmp      0x142136c9b
142136d32  inc      edi
142136d34  add      r15, 0xb0
142136d3b  cmp      edi, dword ptr [r14 + 0xd8]
142136d42  jl       0x142136c70
142136d48  cmp      r12d, -1
142136d4c  je       0x14213707f
142136d52  mov      rcx, qword ptr [r14 + 0xc8]
142136d59  movsxd   rax, r12d
142136d5c  imul     rbx, rax, 0xb0
142136d63  cmp      dword ptr [rcx + rbx + 0xa8], r12d
142136d6b  jne      0x142136d78
142136d6d  cmp      byte ptr [rcx + rbx + 0x35], 0
142136d72  jne      0x14213707f
142136d78  mov      rcx, qword ptr [rcx + rbx + 0x2c]
142136d7d  call     0x142cb4770
142136d82  mov      rcx, qword ptr [r14 + 0xc8]
142136d89  movaps   xmm6, xmm0
142136d8c  mov      rcx, qword ptr [rcx + rbx + 0x2c]
142136d91  call     0x142cb48a0
142136d96  cmp      dword ptr [rsi + 0x54], 1
142136d9a  movaps   xmm2, xmm0
142136d9d  movaps   xmm4, xmmword ptr [rbp - 0x69]
142136da1  movaps   xmm3, xmm0
142136da4  subps    xmm4, xmm6
142136da7  shufps   xmm2, xmm0, 0xc9
142136dab  movaps   xmmword ptr [rbp - 0x79], xmm0
142136daf  shufps   xmm3, xmm3, 0xd2
142136db3  movaps   xmm1, xmm4
142136db6  movaps   xmm0, xmm4
142136db9  shufps   xmm1, xmm4, 0xc9
142136dbd  shufps   xmm0, xmm4, 0xd2
142136dc1  mulps    xmm1, xmm3
142136dc4  mulps    xmm0, xmm2
142136dc7  subps    xmm1, xmm0
142136dca  movss    xmm0, dword ptr [rbp - 0x6d]
142136dcf  shufps   xmm0, xmm0, 0
142136dd3  mulps    xmm0, xmm4
142136dd6  addps    xmm1, xmm0
142136dd9  movaps   xmm6, xmm1
142136ddc  shufps   xmm6, xmm1, 0xc9
142136de0  mulps    xmm6, xmm3
142136de3  shufps   xmm1, xmm1, 0xd2
142136de7  mulps    xmm1, xmm2
142136dea  subps    xmm6, xmm1
142136ded  mulps    xmm6, xmmword ptr [rip + 0x1155f8c]
142136df4  addps    xmm6, xmm4
142136df7  je       0x142136e69
142136df9  movaps   xmm2, xmm7
142136dfc  movaps   xmm0, xmm7
142136dff  shufps   xmm2, xmm7, 0x55
142136e03  movaps   xmm1, xmm7
142136e06  mulss    xmm2, xmm2
142136e0a  mulss    xmm0, xmm7
142136e0e  shufps   xmm1, xmm7, 0xaa
142136e12  mulss    xmm1, xmm1
142136e16  addss    xmm2, xmm0
142136e1a  addss    xmm2, xmm1
142136e1e  comiss   xmm2, dword ptr [rip + 0xe43cab]
142136e25  jb       0x142136e61
142136e27  movaps   xmm3, xmm2
142136e2a  movaps   xmm8, xmm7
142136e2e  movaps   xmm2, xmmword ptr [rip + 0x125e25b]
142136e35  shufps   xmm3, xmm3, 0
142136e39  rsqrtps  xmm1, xmm3
142136e3c  movaps   xmm0, xmm1
142136e3f  mulps    xmm0, xmm1
142136e42  mulps    xmm1, xmmword ptr [rip + 0x125e257]
142136e49  mulps    xmm0, xmm3
142136e4c  subps    xmm2, xmm0
142136e4f  xorps    xmm0, xmm0
142136e52  mulps    xmm2, xmm1
142136e55  mulps    xmm8, xmm2
142136e59  mulps    xmm2, xmm3
142136e5c  comiss   xmm2, xmm0
142136e5f  jae      0x142136e69
142136e61  movaps   xmm8, xmmword ptr [rip + 0x1155f67]
142136e69  movss    xmm1, dword ptr [rip + 0xe4dcc3]
142136e71  movss    xmm0, dword ptr [rip + 0xf4e1bf]
142136e79  mov      rdi, qword ptr [r14 + 0x10]
142136e7d  call     0x14099ea20
142136e82  mov      rax, qword ptr [r14 + 0xc8]
142136e89  movss    xmm1, dword ptr [rip + 0x18e3be7]
142136e91  movss    xmm2, dword ptr [rip + 0x18e3be3]
142136e99  cmp      dword ptr [rax + rbx + 0xa8], r12d
142136ea1  jne      0x142136f01
142136ea3  cmp      byte ptr [rax + rbx + 0x24], 0
142136ea8  jne      0x142136f01
142136eaa  movss    dword ptr [rax + rbx + 0x64], xmm1
142136eb0  movaps   xmm1, xmm10
142136eb4  movss    dword ptr [rax + rbx + 0x60], xmm0
142136eba  movaps   xmm0, xmm9
142136ebe  movss    dword ptr [rax + rbx + 0x58], xmm6
142136ec4  shufps   xmm1, xmm1, 0
142136ec8  movss    dword ptr [rax + rbx + 0x68], xmm2
142136ece  mov      byte ptr [rax + rbx + 0x35], 1
142136ed3  mov      qword ptr [rax + rbx + 0x50], rdi
142136ed8  mov      dword ptr [rax + rbx + 0x6c], 0
142136ee0  shufps   xmm6, xmm6, 0x55
142136ee4  movss    dword ptr [rax + rbx + 0x5c], xmm6
142136eea  mulps    xmm1, xmmword ptr [rip + 0x1155edf]
142136ef1  shufps   xmm0, xmm0, 0
142136ef5  addps    xmm1, xmm8
142136ef9  mulps    xmm1, xmm0
142136efc  movups   xmmword ptr [rax + rbx + 0x40], xmm1
142136f01  mov      rax, qword ptr [r14 + 0x80]
142136f08  lea      r9, [rbp + 0x67]
142136f0c  lea      r8, [rbp + 0x6f]
142136f10  lea      rdx, [rbp - 0x79]
142136f14  lea      rcx, [rbp + 0x7f]
142136f18  mov      rbx, qword ptr [rax + 8]
142136f1c  movabs   rax, 0x1e2421a4798a328
142136f26  add      rbx, rax
142136f29  movabs   rax, 0xe1379e3cb308170d
142136f33  ror      rbx, 0x22
142136f37  xor      rbx, rax
142136f3a  ror      rbx, 0x2b
142136f3e  call     0x142001f80
142136f43  mov      r8d, dword ptr [rbp + 0x67]
142136f47  movabs   r9, 0x5555555555555555
142136f51  mov      ecx, dword ptr [rbp + 0x6f]
142136f54  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
142136f5c  mov      rdi, rdx
142136f5f  and      rdx, qword ptr [rbp - 0x79]
142136f63  and      rdi, qword ptr [rbp + 0x7f]
142136f67  mov      rax, rdx
142136f6a  shr      rax, 1
142136f6d  and      rax, r9
142136f70  shr      rdi, cl
142136f73  sub      rdx, rax
142136f76  movabs   r9, 0x3333333333333333
142136f80  mov      rax, rdx
142136f83  and      rdx, r9
142136f86  shr      rax, 2
142136f8a  and      rax, r9
142136f8d  add      rax, rdx
142136f90  mov      rcx, rax
142136f93  shr      rcx, 4
142136f97  add      rcx, rax
142136f9a  movabs   rax, 0xf0f0f0f0f0f0f0f
142136fa4  and      rcx, rax
142136fa7  movabs   rax, 0x101010101010101
142136fb1  imul     rcx, rax
142136fb5  movzx    eax, byte ptr [r8 + rbx + 0x130]
142136fbe  shr      rcx, 0x38
142136fc2  add      rcx, rax
142136fc5  mov      rax, qword ptr [rbx + 0x80]
142136fcc  mov      rdx, qword ptr [rax + rcx*8]
142136fd0  movabs   rax, 0x4d79452d486f9431
142136fda  ror      rdx, 0x38
142136fde  lea      rcx, [rbp + 0x77]
142136fe2  add      rdx, rax
142136fe5  mov      rax, qword ptr [rip + 0x1a425ac]
142136fec  xor      rdx, qword ptr [rax + 0x198]
142136ff3  movabs   rax, 0xec99e783d64e4c83
142136ffd  xor      rdx, rax
142137000  movabs   rax, 0x327aecc3f519246f
14213700a  sub      rdx, rax
14213700d  movzx    eax, byte ptr [rip + 0x17110df]
142137014  xor      rdx, rax
142137017  mov      qword ptr [rbp + 0x77], rdx
14213701b  call     0x140543440
142137020  jne      0x142137041
142137022  mov      ah, ah
142137024  je       0x142137027
142137026  call     0x14214a29f
14213702b  push     0x7890170f
142137030  jnp      0x142141839
142137036  call     0x142140faa
14213703b  push     rbx
14213703c  neg      dl
14213703e  pop      rdi
14213703f  jb       0x1421488ba
142137045  sub      bl, 0x15
142137048  call     0x1421423dd
14213704d  pop      rdx
14213704e  sub      ecx, 0xbdc6e1ec
142137054  sub      dl, 0x78
142137057  adc      sil, byte ptr [r8 + 0x458b489d]
14213705e  ja       0x142137057
142137060  fisttp   word ptr [rax - 0x75]
142137063  enter    0x4ba, 0
142137067  add      byte ptr [rax], al
142137069  shl      rcx, 0x2b
14213706d  shr      rax, 0x15
142137071  or       rcx, rax
142137074  movsxd   rax, edi
142137077  and      rcx, rax
14213707a  call     0x141fffdb0
14213707f  mov      rdi, qword ptr [rsp + 0xc0]
142137087  lea      r11, [rsp + 0xc8]
14213708f  movaps   xmm6, xmmword ptr [r11 - 0x18]
142137094  movaps   xmm7, xmmword ptr [r11 - 0x28]
142137099  movaps   xmm8, xmmword ptr [r11 - 0x38]
14213709e  movaps   xmm9, xmmword ptr [r11 - 0x48]
1421370a3  movaps   xmm10, xmmword ptr [r11 - 0x58]
1421370a8  mov      rsp, r11
1421370ab  pop      r15
1421370ad  pop      r14
1421370af  pop      r12
1421370b1  pop      rsi
1421370b2  pop      rbx
1421370b3  pop      rbp
1421370b4  ret      
