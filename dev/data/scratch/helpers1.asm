000142528250  mov      r8d, r8d
000142528253  jmp      0x142528260
000142528258  int3     
000142528259  int3     
00014252825a  int3     
00014252825b  int3     
00014252825c  int3     
00014252825d  int3     
00014252825e  int3     
00014252825f  int3     
000142528260  push     rbp
000142528262  push     rsi
000142528263  sub      rsp, 0x18
000142528267  mov      rbp, r8
00014252826a  mov      rsi, rdx
00014252826d  test     rdx, rdx
000142528270  jne      0x14252827b
000142528272  xor      eax, eax
000142528274  add      rsp, 0x18
000142528278  pop      rsi
000142528279  pop      rbp
00014252827a  ret      
00014252827b  lea      r9, [rip - 0x2528282]
000142528282  not      ecx
000142528284  cmp      r8, 0x17
000142528288  jb       0x1425285df
00014252828e  mov      qword ptr [rsp + 0x40], r12
000142528293  mov      qword ptr [rsp + 0x10], r13
000142528298  mov      qword ptr [rsp + 8], r14
00014252829d  mov      qword ptr [rsp], r15
0001425282a1  test     sil, 3
0001425282a5  je       0x1425282c6
0001425282a7  movzx    edx, byte ptr [rsi]
0001425282aa  mov      eax, ecx
0001425282ac  xor      rdx, rax
0001425282af  shr      ecx, 8
0001425282b2  movzx    eax, dl
0001425282b5  inc      rsi
0001425282b8  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425282c0  sub      rbp, 1
0001425282c4  jne      0x1425282a1
0001425282c6  xor      r14d, r14d
0001425282c9  movabs   rax, 0xcccccccccccccccd
0001425282d3  mul      rbp
0001425282d6  mov      r15d, r14d
0001425282d9  mov      r12d, r14d
0001425282dc  shr      rdx, 4
0001425282e0  mov      r8d, r14d
0001425282e3  lea      rax, [rdx + rdx*4]
0001425282e7  shl      rax, 2
0001425282eb  lea      r13, [rdx - 1]
0001425282ef  sub      rbp, rax
0001425282f2  test     r13, r13
0001425282f5  je       0x142528492
0001425282fb  mov      qword ptr [rsp + 0x30], rbx
000142528300  mov      qword ptr [rsp + 0x38], rdi
000142528305  nop      word ptr [rax + rax]
000142528310  xor      r8d, dword ptr [rsi + 0x10]
000142528314  xor      r14d, dword ptr [rsi + 4]
000142528318  xor      r15d, dword ptr [rsi + 8]
00014252831c  xor      ecx, dword ptr [rsi]
00014252831e  xor      r12d, dword ptr [rsi + 0xc]
000142528322  add      rsi, 0x14
000142528326  mov      edi, r8d
000142528329  mov      r10d, r14d
00014252832c  lea      r14, [rip - 0x2528333]
000142528333  mov      r9d, ecx
000142528336  mov      r11d, r15d
000142528339  mov      ebx, r12d
00014252833c  mov      eax, ecx
00014252833e  shr      rax, 0x10
000142528342  movzx    edx, al
000142528345  mov      eax, ecx
000142528347  shr      rax, 8
00014252834b  movzx    ecx, al
00014252834e  mov      eax, r9d
000142528351  mov      r8d, dword ptr [r14 + rdx*4 + 0x3476e00]
000142528359  shr      rax, 0x18
00014252835d  xor      r8d, dword ptr [r14 + rcx*4 + 0x3476a00]
000142528365  xor      r8d, dword ptr [r14 + rax*4 + 0x3477200]
00014252836d  movzx    eax, r9b
000142528371  lea      r9, [rip - 0x2528378]
000142528378  xor      r8d, dword ptr [r9 + rax*4 + 0x3476600]
000142528380  mov      eax, r10d
000142528383  shr      rax, 0x10
000142528387  mov      ecx, r8d
00014252838a  movzx    r8d, al
00014252838e  mov      eax, r10d
000142528391  shr      rax, 8
000142528395  movzx    edx, al
000142528398  mov      eax, r10d
00014252839b  shr      rax, 0x18
00014252839f  mov      r14d, dword ptr [r9 + r8*4 + 0x3476e00]
0001425283a7  xor      r14d, dword ptr [r9 + rdx*4 + 0x3476a00]
0001425283af  xor      r14d, dword ptr [r9 + rax*4 + 0x3477200]
0001425283b7  movzx    eax, r10b
0001425283bb  xor      r14d, dword ptr [r9 + rax*4 + 0x3476600]
0001425283c3  mov      eax, r15d
0001425283c6  shr      rax, 0x10
0001425283ca  movzx    r8d, al
0001425283ce  mov      eax, r15d
0001425283d1  shr      rax, 8
0001425283d5  movzx    edx, al
0001425283d8  mov      eax, r11d
0001425283db  mov      r15d, dword ptr [r9 + r8*4 + 0x3476e00]
0001425283e3  shr      rax, 0x18
0001425283e7  xor      r15d, dword ptr [r9 + rdx*4 + 0x3476a00]
0001425283ef  xor      r15d, dword ptr [r9 + rax*4 + 0x3477200]
0001425283f7  movzx    eax, r11b
0001425283fb  xor      r15d, dword ptr [r9 + rax*4 + 0x3476600]
000142528403  mov      eax, r12d
000142528406  shr      rax, 0x10
00014252840a  movzx    r8d, al
00014252840e  mov      eax, r12d
000142528411  shr      rax, 8
000142528415  movzx    edx, al
000142528418  mov      eax, ebx
00014252841a  mov      r12d, dword ptr [r9 + r8*4 + 0x3476e00]
000142528422  shr      rax, 0x18
000142528426  xor      r12d, dword ptr [r9 + rdx*4 + 0x3476a00]
00014252842e  xor      r12d, dword ptr [r9 + rax*4 + 0x3477200]
000142528436  movzx    eax, bl
000142528439  xor      r12d, dword ptr [r9 + rax*4 + 0x3476600]
000142528441  mov      eax, edi
000142528443  shr      rax, 0x10
000142528447  movzx    r8d, al
00014252844b  mov      eax, edi
00014252844d  shr      rax, 8
000142528451  movzx    edx, al
000142528454  mov      eax, edi
000142528456  shr      rax, 0x18
00014252845a  mov      r8d, dword ptr [r9 + r8*4 + 0x3476e00]
000142528462  xor      r8d, dword ptr [r9 + rdx*4 + 0x3476a00]
00014252846a  xor      r8d, dword ptr [r9 + rax*4 + 0x3477200]
000142528472  movzx    eax, dil
000142528476  xor      r8d, dword ptr [r9 + rax*4 + 0x3476600]
00014252847e  sub      r13, 1
000142528482  jne      0x142528310
000142528488  mov      rdi, qword ptr [rsp + 0x38]
00014252848d  mov      rbx, qword ptr [rsp + 0x30]
000142528492  xor      ecx, dword ptr [rsi]
000142528494  movzx    eax, cl
000142528497  shr      ecx, 8
00014252849a  mov      r13, qword ptr [rsp + 0x10]
00014252849f  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284a7  movzx    eax, cl
0001425284aa  shr      ecx, 8
0001425284ad  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284b5  movzx    eax, cl
0001425284b8  shr      ecx, 8
0001425284bb  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284c3  movzx    eax, cl
0001425284c6  shr      ecx, 8
0001425284c9  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284d1  xor      ecx, dword ptr [rsi + 4]
0001425284d4  xor      ecx, r14d
0001425284d7  mov      r14, qword ptr [rsp + 8]
0001425284dc  movzx    eax, cl
0001425284df  shr      ecx, 8
0001425284e2  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284ea  movzx    eax, cl
0001425284ed  shr      ecx, 8
0001425284f0  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425284f8  movzx    eax, cl
0001425284fb  shr      ecx, 8
0001425284fe  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528506  movzx    eax, cl
000142528509  shr      ecx, 8
00014252850c  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528514  xor      ecx, dword ptr [rsi + 8]
000142528517  xor      ecx, r15d
00014252851a  mov      r15, qword ptr [rsp]
00014252851e  movzx    eax, cl
000142528521  shr      ecx, 8
000142528524  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
00014252852c  movzx    eax, cl
00014252852f  shr      ecx, 8
000142528532  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
00014252853a  movzx    eax, cl
00014252853d  shr      ecx, 8
000142528540  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528548  movzx    eax, cl
00014252854b  shr      ecx, 8
00014252854e  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528556  xor      ecx, dword ptr [rsi + 0xc]
000142528559  xor      ecx, r12d
00014252855c  mov      r12, qword ptr [rsp + 0x40]
000142528561  movzx    eax, cl
000142528564  shr      ecx, 8
000142528567  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
00014252856f  movzx    eax, cl
000142528572  shr      ecx, 8
000142528575  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
00014252857d  movzx    eax, cl
000142528580  shr      ecx, 8
000142528583  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
00014252858b  movzx    eax, cl
00014252858e  shr      ecx, 8
000142528591  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528599  xor      ecx, dword ptr [rsi + 0x10]
00014252859c  xor      ecx, r8d
00014252859f  movzx    eax, cl
0001425285a2  shr      ecx, 8
0001425285a5  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425285ad  movzx    eax, cl
0001425285b0  shr      ecx, 8
0001425285b3  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425285bb  movzx    eax, cl
0001425285be  mov      edx, ecx
0001425285c0  shr      edx, 8
0001425285c3  xor      edx, dword ptr [r9 + rax*4 + 0x3476200]
0001425285cb  movzx    eax, dl
0001425285ce  mov      ecx, edx
0001425285d0  shr      ecx, 8
0001425285d3  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425285db  add      rsi, 0x14
0001425285df  cmp      rbp, 8
0001425285e3  jb       0x1425286bb
0001425285e9  mov      r8, rbp
0001425285ec  shr      r8, 3
0001425285f0  imul     rax, r8, -8
0001425285f4  add      rbp, rax
0001425285f7  nop      word ptr [rax + rax]
000142528600  movzx    edx, byte ptr [rsi]
000142528603  mov      eax, ecx
000142528605  xor      rdx, rax
000142528608  shr      ecx, 8
00014252860b  movzx    eax, dl
00014252860e  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
000142528616  movzx    eax, byte ptr [rsi + 1]
00014252861a  mov      edx, ecx
00014252861c  xor      rax, rdx
00014252861f  shr      edx, 8
000142528622  movzx    ecx, al
000142528625  movzx    eax, byte ptr [rsi + 2]
000142528629  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
000142528631  xor      rax, rdx
000142528634  shr      edx, 8
000142528637  movzx    ecx, al
00014252863a  movzx    eax, byte ptr [rsi + 3]
00014252863e  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
000142528646  xor      rax, rdx
000142528649  shr      edx, 8
00014252864c  movzx    ecx, al
00014252864f  movzx    eax, byte ptr [rsi + 4]
000142528653  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
00014252865b  xor      rax, rdx
00014252865e  shr      edx, 8
000142528661  movzx    ecx, al
000142528664  movzx    eax, byte ptr [rsi + 5]
000142528668  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
000142528670  xor      rax, rdx
000142528673  shr      edx, 8
000142528676  movzx    ecx, al
000142528679  movzx    eax, byte ptr [rsi + 6]
00014252867d  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
000142528685  xor      rax, rdx
000142528688  shr      edx, 8
00014252868b  movzx    ecx, al
00014252868e  movzx    eax, byte ptr [rsi + 7]
000142528692  add      rsi, 8
000142528696  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
00014252869e  xor      rax, rdx
0001425286a1  shr      edx, 8
0001425286a4  movzx    ecx, al
0001425286a7  xor      edx, dword ptr [r9 + rcx*4 + 0x3476200]
0001425286af  mov      ecx, edx
0001425286b1  sub      r8, 1
0001425286b5  jne      0x142528600
0001425286bb  test     rbp, rbp
0001425286be  je       0x1425286e0
0001425286c0  movzx    edx, byte ptr [rsi]
0001425286c3  lea      rsi, [rsi + 1]
0001425286c7  mov      eax, ecx
0001425286c9  shr      ecx, 8
0001425286cc  xor      rdx, rax
0001425286cf  movzx    eax, dl
0001425286d2  xor      ecx, dword ptr [r9 + rax*4 + 0x3476200]
0001425286da  sub      rbp, 1
0001425286de  jne      0x1425286c0
0001425286e0  not      ecx
0001425286e2  mov      eax, ecx
0001425286e4  add      rsp, 0x18
0001425286e8  pop      rsi
0001425286e9  pop      rbp
0001425286ea  ret      
0001425286eb  int3     
0001425286ec  int3     
0001425286ed  int3     
0001425286ee  int3     
0001425286ef  int3     
0001425286f0  imul     edx, r8d
0001425286f4  mov      ecx, edx
0001425286f6  jmp      0x1426cd3c8
0001425286fb  int3     
0001425286fc  int3     
0001425286fd  int3     
0001425286fe  int3     
0001425286ff  int3     
000142528700  push     rbp
000142528702  push     rbx
000142528703  push     rdi
000142528704  push     r12
000142528706  push     r14
000142528708  push     r15
00014252870a  lea      rbp, [rsp - 0x1f]
00014252870f  sub      rsp, 0xc8
000142528716  mov      rax, qword ptr [rip + 0x159d823]
00014252871d  xor      rax, rsp
000142528720  mov      qword ptr [rbp + 7], rax
000142528724  mov      r10, qword ptr [rbp + 0x77]
000142528728  mov      rbx, r9
00014252872b  mov      r14, qword ptr [rbp + 0x7f]
00014252872f  xor      r12d, r12d
000142528732  mov      qword ptr [rbp - 0x51], rbx
000142528736  mov      r9d, r12d
000142528739  mov      qword ptr [rbp - 0x41], r10
00014252873d  mov      r15, rdx
000142528740  mov      qword ptr [rbp - 0x59], r14
000142528744  mov      edi, ecx
000142528746  mov      r11d, r8d
000142528749  mov      qword ptr [rbp - 0x49], rdx
00014252874d  mov      dword ptr [rbp - 0x75], ecx
000142528750  mov      eax, r9d
000142528753  add      rax, rax
000142528756  cmp      rax, 0x20
00014252875a  jae      0x142528cb6
000142528760  inc      r9d
000142528763  mov      word ptr [rbp + rax - 0x39], r12w
000142528769  cmp      r9d, 0xf
00014252876d  jbe      0x142528750
00014252876f  test     r8d, r8d
000142528772  je       0x142528792
000142528774  mov      rcx, r15
000142528777  mov      rdx, r11
00014252877a  nop      word ptr [rax + rax]
000142528780  movzx    eax, word ptr [rcx]
000142528783  lea      rcx, [rcx + 2]
000142528787  inc      word ptr [rbp + rax*2 - 0x39]
00014252878c  sub      rdx, 1
000142528790  jne      0x142528780
000142528792  mov      r8d, dword ptr [r10]
000142528795  mov      edx, 0xd
00014252879a  mov      r9d, 0xf
0001425287a0  mov      eax, r9d
0001425287a3  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287a9  jne      0x1425287fa
0001425287ab  lea      eax, [rdx + 1]
0001425287ae  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287b4  jne      0x1425287f7
0001425287b6  mov      eax, edx
0001425287b8  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287be  jne      0x1425287f1
0001425287c0  lea      eax, [rdx - 1]
0001425287c3  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287c9  jne      0x1425287eb
0001425287cb  lea      eax, [rdx - 2]
0001425287ce  cmp      word ptr [rbp + rax*2 - 0x39], r12w
0001425287d4  jne      0x1425287e5
0001425287d6  add      r9d, -5
0001425287da  add      edx, -5
0001425287dd  cmp      r9d, 1
0001425287e1  jae      0x1425287a0
0001425287e3  jmp      0x1425287fa
0001425287e5  add      r9d, -4
0001425287e9  jmp      0x1425287fa
0001425287eb  add      r9d, -3
0001425287ef  jmp      0x1425287fa
0001425287f1  add      r9d, -2
0001425287f5  jmp      0x1425287fa
0001425287f7  dec      r9d
0001425287fa  cmp      r8d, r9d
0001425287fd  mov      ecx, r9d
000142528800  cmovbe   ecx, r8d
000142528804  test     r9d, r9d
000142528807  jne      0x142528835
000142528809  mov      rcx, qword ptr [rbx]
00014252880c  mov      dword ptr [rsp + 0x20], 0x140
000142528814  mov      eax, dword ptr [rsp + 0x20]
000142528818  mov      dword ptr [rcx], eax
00014252881a  add      qword ptr [rbx], 4
00014252881e  mov      rcx, qword ptr [rbx]
000142528821  mov      dword ptr [rcx], eax
000142528823  add      qword ptr [rbx], 4
000142528827  xor      eax, eax
000142528829  mov      dword ptr [r10], 1
000142528830  jmp      0x142528c8b
000142528835  mov      r10d, 1
00014252883b  mov      qword ptr [rsp + 0x100], rsi
000142528843  cmp      r9d, r10d
000142528846  jbe      0x142528862
000142528848  lea      rax, [rbp - 0x37]
00014252884c  nop      dword ptr [rax]
000142528850  cmp      word ptr [rax], r12w
000142528854  jne      0x142528862
000142528856  inc      r10d
000142528859  add      rax, 2
00014252885d  cmp      r10d, r9d
000142528860  jb       0x142528850
000142528862  cmp      ecx, r10d
000142528865  mov      esi, r10d
000142528868  mov      edx, 1
00014252886d  cmovae   esi, ecx
000142528870  mov      r8d, edx
000142528873  mov      dword ptr [rsp + 0x28], esi
000142528877  nop      word ptr [rax + rax]
000142528880  mov      eax, edx
000142528882  add      r8d, r8d
000142528885  movzx    ecx, word ptr [rbp + rax*2 - 0x39]
00014252888a  sub      r8d, ecx
00014252888d  js       0x142528caf
000142528893  inc      edx
000142528895  cmp      edx, 0xf
000142528898  jbe      0x142528880
00014252889a  test     r8d, r8d
00014252889d  jle      0x1425288b1
00014252889f  test     edi, edi
0001425288a1  je       0x142528caf
0001425288a7  cmp      r9d, 1
0001425288ab  jne      0x142528caf
0001425288b1  mov      rax, qword ptr [rbp - 0x37]
0001425288b5  mov      r8d, r12d
0001425288b8  movzx    ecx, word ptr [rbp - 0x35]
0001425288bc  add      cx, ax
0001425288bf  mov      word ptr [rbp - 0x17], r12w
0001425288c4  mov      word ptr [rbp - 0x13], cx
0001425288c8  add      cx, word ptr [rbp - 0x33]
0001425288cc  mov      word ptr [rbp - 0x11], cx
0001425288d0  add      cx, word ptr [rbp - 0x31]
0001425288d4  mov      word ptr [rbp - 0xf], cx
0001425288d8  add      cx, word ptr [rbp - 0x2f]
0001425288dc  mov      word ptr [rbp - 0xd], cx
0001425288e0  add      cx, word ptr [rbp - 0x2d]
0001425288e4  mov      word ptr [rbp - 0xb], cx
0001425288e8  add      cx, word ptr [rbp - 0x2b]
0001425288ec  mov      word ptr [rbp - 9], cx
0001425288f0  add      cx, word ptr [rbp - 0x29]
0001425288f4  mov      word ptr [rbp - 7], cx
0001425288f8  add      cx, word ptr [rbp - 0x27]
0001425288fc  mov      word ptr [rbp - 5], cx
000142528900  add      cx, word ptr [rbp - 0x25]
000142528904  mov      word ptr [rbp - 3], cx
000142528908  add      cx, word ptr [rbp - 0x23]
00014252890c  mov      word ptr [rbp - 1], cx
000142528910  add      cx, word ptr [rbp - 0x21]
000142528914  mov      word ptr [rbp + 1], cx
000142528918  add      cx, word ptr [rbp - 0x1f]
00014252891c  mov      word ptr [rbp + 3], cx
000142528920  add      cx, word ptr [rbp - 0x1d]
000142528924  mov      word ptr [rbp - 0x15], ax
000142528928  mov      word ptr [rbp + 5], cx
00014252892c  test     r11d, r11d
00014252892f  je       0x14252895a
000142528931  mov      rdx, r15
000142528934  movzx    eax, word ptr [rdx]
000142528937  test     ax, ax
00014252893a  je       0x14252894e
00014252893c  movzx    ecx, word ptr [rbp + rax*2 - 0x19]
000142528941  mov      word ptr [r14 + rcx*2], r8w
000142528946  movzx    eax, word ptr [rdx]
000142528949  inc      word ptr [rbp + rax*2 - 0x19]
00014252894e  inc      r8d
000142528951  add      rdx, 2
000142528955  cmp      r8d, r11d
000142528958  jb       0x142528934
00014252895a  mov      r15, qword ptr [rbx]
00014252895d  mov      qword ptr [rsp + 0xc0], r13
000142528965  mov      r13d, 0xffffffff
00014252896b  test     edi, edi
00014252896d  je       0x142528a57
000142528973  mov      r14d, 1
000142528979  mov      dword ptr [rsp + 0x24], r12d
00014252897e  cmp      edi, r14d
000142528981  mov      edi, r12d
000142528984  je       0x142528a16
00014252898a  mov      ecx, esi
00014252898c  mov      dword ptr [rbp - 0x7d], r12d
000142528990  shl      r14d, cl
000142528993  lea      rax, [rip + 0xf4ee66]
00014252899a  cmp      dword ptr [rbp - 0x75], 1
00014252899e  lea      rbx, [rip + 0xf4ee5b]
0001425289a5  mov      qword ptr [rbp - 0x69], rax
0001425289a9  mov      r11d, esi
0001425289ac  lea      rax, [rip + 0xf4ee8d]
0001425289b3  lea      ecx, [r14 - 1]
0001425289b7  mov      qword ptr [rbp - 0x71], rax
0001425289bb  mov      dword ptr [rbp - 0x79], ecx
0001425289be  lea      rsi, [rip + 0xf4ee7b]
0001425289c5  mov      eax, r14d
0001425289c8  je       0x142528a44
0001425289ca  mov      r11d, dword ptr [rsp + 0x28]
0001425289cf  xor      r14d, r14d
0001425289d2  cmp      dword ptr [rbp - 0x75], 2
0001425289d6  mov      dword ptr [rbp - 0x7d], r14d
0001425289da  mov      dword ptr [rsp + 0x24], r14d
0001425289df  mov      r14d, eax
0001425289e2  mov      qword ptr [rbp - 0x69], rbx
0001425289e6  mov      qword ptr [rbp - 0x71], rsi
0001425289ea  mov      dword ptr [rbp - 0x79], ecx
0001425289ed  jne      0x142528a87
0001425289f3  mov      qword ptr [rbp - 0x69], rbx
0001425289f7  xor      ebx, ebx
0001425289f9  mov      qword ptr [rbp - 0x71], rsi
0001425289fd  mov      dword ptr [rbp - 0x7d], ebx
000142528a00  mov      dword ptr [rsp + 0x24], ebx
000142528a04  mov      dword ptr [rbp - 0x79], ecx
000142528a07  cmp      eax, 0x250
000142528a0c  ja       0x142528ca8
000142528a12  mov      edx, ebx
000142528a14  jmp      0x142528a90
000142528a16  mov      ecx, dword ptr [rsp + 0x28]
000142528a1a  lea      rax, [rip + 0xf4ed5f]
000142528a21  mov      qword ptr [rbp - 0x69], rax
000142528a25  mov      r11d, ecx
000142528a28  lea      rax, [rip + 0xf4ed91]
000142528a2f  shl      r14d, cl
000142528a32  mov      qword ptr [rbp - 0x71], rax
000142528a36  mov      dword ptr [rbp - 0x7d], 0x101
000142528a3d  lea      eax, [r14 - 1]
000142528a41  mov      dword ptr [rbp - 0x79], eax
000142528a44  cmp      r14d, 0x354
000142528a4b  ja       0x142528ca8
000142528a51  mov      edx, dword ptr [rsp + 0x24]
000142528a55  jmp      0x142528a90
000142528a57  mov      qword ptr [rbp - 0x71], r14
000142528a5b  mov      ecx, esi
000142528a5d  mov      qword ptr [rbp - 0x69], r14
000142528a61  mov      edx, r12d
000142528a64  mov      r14d, 1
000142528a6a  mov      dword ptr [rbp - 0x7d], 0x14
000142528a71  shl      r14d, cl
000142528a74  mov      edi, r12d
000142528a77  mov      dword ptr [rsp + 0x24], edx
000142528a7b  mov      r11d, esi
000142528a7e  lea      eax, [r14 - 1]
000142528a82  mov      dword ptr [rbp - 0x79], eax
000142528a85  jmp      0x142528a90
000142528a87  mov      edx, edi
000142528a89  nop      dword ptr [rax]
000142528a90  mov      rcx, qword ptr [rbp - 0x59]
000142528a94  movzx    eax, r10b
000142528a98  sub      al, r12b
000142528a9b  mov      byte ptr [rsp + 0x21], al
000142528a9f  mov      eax, edx
000142528aa1  mov      edx, dword ptr [rbp - 0x7d]
000142528aa4  movzx    ecx, word ptr [rcx + rax*2]
000142528aa8  lea      eax, [rcx + 1]
000142528aab  cmp      eax, edx
000142528aad  jae      0x142528abb
000142528aaf  mov      byte ptr [rsp + 0x20], 0
000142528ab4  mov      word ptr [rsp + 0x22], cx
000142528ab9  jmp      0x142528ae6
000142528abb  cmp      ecx, edx
000142528abd  jb       0x142528ada
000142528abf  mov      rax, qword ptr [rbp - 0x71]
000142528ac3  sub      ecx, edx
000142528ac5  add      rcx, rcx
000142528ac8  movzx    eax, byte ptr [rcx + rax]
000142528acc  mov      byte ptr [rsp + 0x20], al
000142528ad0  mov      rax, qword ptr [rbp - 0x69]
000142528ad4  movzx    eax, word ptr [rcx + rax]
000142528ad8  jmp      0x142528ae1
000142528ada  mov      byte ptr [rsp + 0x20], 0x60
000142528adf  xor      eax, eax
000142528ae1  mov      word ptr [rsp + 0x22], ax
000142528ae6  mov      eax, dword ptr [rsp + 0x20]
000142528aea  mov      ecx, r10d
000142528aed  sub      ecx, r12d
000142528af0  mov      ebx, 1
000142528af5  shl      ebx, cl
000142528af7  mov      edx, 1
000142528afc  mov      ecx, r11d
000142528aff  mov      r8d, edi
000142528b02  shl      edx, cl
000142528b04  mov      ecx, r12d
000142528b07  shr      r8d, cl
000142528b0a  add      r8d, edx
000142528b0d  mov      esi, edx
000142528b0f  nop      
000142528b10  sub      r8d, ebx
000142528b13  mov      dword ptr [r15 + r8*4], eax
000142528b17  sub      edx, ebx
000142528b19  jne      0x142528b10
000142528b1b  lea      ecx, [r10 - 1]
000142528b1f  mov      edx, 1
000142528b24  shl      edx, cl
000142528b26  test     edi, edx
000142528b28  je       0x142528b36
000142528b2a  nop      word ptr [rax + rax]
000142528b30  shr      edx, 1
000142528b32  test     edi, edx
000142528b34  jne      0x142528b30
000142528b36  test     edx, edx
000142528b38  je       0x142528b45
000142528b3a  lea      eax, [rdx - 1]
000142528b3d  and      edi, eax
000142528b3f  add      edi, edx
000142528b41  xor      ecx, ecx
000142528b43  jmp      0x142528b49
000142528b45  xor      ecx, ecx
000142528b47  mov      edi, ecx
000142528b49  mov      edx, dword ptr [rsp + 0x24]
000142528b4d  mov      r8d, 0xffff
000142528b53  inc      edx
000142528b55  mov      eax, r10d
000142528b58  mov      dword ptr [rsp + 0x24], edx
000142528b5c  add      word ptr [rbp + rax*2 - 0x39], r8w
000142528b62  jne      0x142528b7e
000142528b64  cmp      r10d, r9d
000142528b67  je       0x142528c49
000142528b6d  mov      rcx, qword ptr [rbp - 0x59]
000142528b71  mov      rax, qword ptr [rbp - 0x49]
000142528b75  movzx    ecx, word ptr [rcx + rdx*2]
000142528b79  movzx    r10d, word ptr [rax + rcx*2]
000142528b7e  mov      r8d, dword ptr [rsp + 0x28]
000142528b83  cmp      r10d, r8d
000142528b86  jbe      0x142528a90
000142528b8c  mov      ebx, dword ptr [rbp - 0x79]
000142528b8f  and      ebx, edi
000142528b91  cmp      ebx, r13d
000142528b94  je       0x142528a90
000142528b9a  test     r12d, r12d
000142528b9d  lea      r15, [r15 + rsi*4]
000142528ba1  mov      r11d, r10d
000142528ba4  mov      eax, 1
000142528ba9  cmove    r12d, r8d
000142528bad  sub      r11d, r12d
000142528bb0  mov      ecx, r11d
000142528bb3  shl      eax, cl
000142528bb5  cmp      r10d, r9d
000142528bb8  jae      0x142528be0
000142528bba  mov      r8d, r10d
000142528bbd  nop      dword ptr [rax]
000142528bc0  mov      ecx, r8d
000142528bc3  movzx    edx, word ptr [rbp + rcx*2 - 0x39]
000142528bc8  sub      eax, edx
000142528bca  test     eax, eax
000142528bcc  jle      0x142528bdb
000142528bce  inc      r11d
000142528bd1  inc      r8d
000142528bd4  add      eax, eax
000142528bd6  cmp      r8d, r9d
000142528bd9  jb       0x142528bc0
000142528bdb  mov      r8d, dword ptr [rsp + 0x28]
000142528be0  mov      ecx, r11d
000142528be3  mov      eax, 1
000142528be8  shl      eax, cl
000142528bea  add      r14d, eax
000142528bed  mov      eax, dword ptr [rbp - 0x75]
000142528bf0  cmp      eax, 1
000142528bf3  jne      0x142528bfe
000142528bf5  cmp      r14d, 0x354
000142528bfc  jmp      0x142528c0a
000142528bfe  cmp      eax, 2
000142528c01  jne      0x142528c10
000142528c03  cmp      r14d, 0x250
000142528c0a  ja       0x142528ca8
000142528c10  mov      rcx, qword ptr [rbp - 0x51]
000142528c14  lea      rdx, [rbx*4]
000142528c1c  mov      r13d, ebx
000142528c1f  mov      rax, qword ptr [rcx]
000142528c22  mov      byte ptr [rdx + rax], r11b
000142528c26  mov      rax, qword ptr [rcx]
000142528c29  mov      byte ptr [rdx + rax + 1], r8b
000142528c2e  mov      rax, r15
000142528c31  mov      rcx, qword ptr [rcx]
000142528c34  sub      rax, rcx
000142528c37  sar      rax, 2
000142528c3b  mov      word ptr [rdx + rcx + 2], ax
000142528c40  mov      edx, dword ptr [rsp + 0x24]
000142528c44  jmp      0x142528a90
000142528c49  test     edi, edi
000142528c4b  je       0x142528c61
000142528c4d  mov      word ptr [rsp + 0x22], cx
000142528c52  mov      ecx, edi
000142528c54  mov      byte ptr [rsp + 0x20], 0x40
000142528c59  mov      eax, dword ptr [rsp + 0x20]
000142528c5d  mov      dword ptr [r15 + rcx*4], eax
000142528c61  mov      rcx, qword ptr [rbp - 0x51]
000142528c65  mov      eax, r14d
000142528c68  shl      rax, 2
000142528c6c  add      qword ptr [rcx], rax
000142528c6f  mov      eax, dword ptr [rsp + 0x28]
000142528c73  mov      rcx, qword ptr [rbp - 0x41]
000142528c77  mov      dword ptr [rcx], eax
000142528c79  xor      eax, eax
000142528c7b  mov      r13, qword ptr [rsp + 0xc0]
000142528c83  mov      rsi, qword ptr [rsp + 0x100]
000142528c8b  mov      rcx, qword ptr [rbp + 7]
000142528c8f  xor      rcx, rsp
000142528c92  call     0x1426c3d40
000142528c97  add      rsp, 0xc8
000142528c9e  pop      r15
000142528ca0  pop      r14
000142528ca2  pop      r12
000142528ca4  pop      rdi
000142528ca5  pop      rbx
000142528ca6  pop      rbp
000142528ca7  ret      
000142528ca8  mov      eax, 1
000142528cad  jmp      0x142528c7b
000142528caf  mov      eax, 0xffffffff
000142528cb4  jmp      0x142528c83
000142528cb6  call     0x1426c4248
000142528cbb  int3     
000142528cbc  int3     
000142528cbd  int3     
000142528cbe  int3     
000142528cbf  int3     
