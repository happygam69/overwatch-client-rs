000142528cc0  mov      qword ptr [rsp + 8], rcx
000142528cc5  push     rbx
000142528cc6  push     rbp
000142528cc7  push     rsi
000142528cc8  push     rdi
000142528cc9  push     r12
000142528ccb  push     r13
000142528ccd  push     r14
000142528ccf  push     r15
000142528cd1  sub      rsp, 0x38
000142528cd5  mov      r13, qword ptr [rcx + 0x28]
000142528cd9  mov      ebp, 1
000142528cde  mov      eax, dword ptr [rcx + 8]
000142528ce1  mov      r8, qword ptr [rcx + 0x10]
000142528ce5  sub      eax, 5
000142528ce8  mov      rdi, qword ptr [rcx]
000142528ceb  mov      ecx, dword ptr [rcx + 0x18]
000142528cee  add      rax, rdi
000142528cf1  mov      rsi, qword ptr [r13 + 0x68]
000142528cf5  sub      edx, ecx
000142528cf7  mov      r14d, dword ptr [r13 + 0x3c]
000142528cfb  mov      r15, qword ptr [r13 + 0x40]
000142528cff  mov      ebx, dword ptr [r13 + 0x48]
000142528d03  lea      r11d, [rcx - 0x101]
000142528d0a  mov      ecx, dword ptr [r13 + 0x70]
000142528d0e  add      r11, r8
000142528d11  mov      r10d, dword ptr [r13 + 0x4c]
000142528d15  mov      r12, qword ptr [r13 + 0x60]
000142528d19  mov      qword ptr [rsp + 0x18], rax
000142528d1e  mov      eax, edx
000142528d20  mov      rdx, r8
000142528d23  sub      rdx, rax
000142528d26  mov      qword ptr [rsp + 8], r11
000142528d2b  mov      eax, dword ptr [r13 + 0x34]
000142528d2f  mov      dword ptr [rsp + 0x88], eax
000142528d36  mov      eax, dword ptr [r13 + 0x38]
000142528d3a  mov      qword ptr [rsp + 0x20], rdx
000142528d3f  mov      edx, ebp
000142528d41  mov      dword ptr [rsp + 0x98], eax
000142528d48  mov      eax, ebp
000142528d4a  shl      edx, cl
000142528d4c  mov      ecx, dword ptr [r13 + 0x74]
000142528d50  dec      edx
000142528d52  shl      eax, cl
000142528d54  dec      eax
000142528d56  mov      qword ptr [rsp + 0x10], rsi
000142528d5b  mov      dword ptr [rsp + 0x90], eax
000142528d62  mov      dword ptr [rsp], edx
000142528d65  cmp      r10d, 0xf
000142528d69  jae      0x142528d89
000142528d6b  movzx    eax, byte ptr [rdi]
000142528d6e  mov      ecx, r10d
000142528d71  shl      eax, cl
000142528d73  lea      ecx, [r10 + 8]
000142528d77  add      ebx, eax
000142528d79  movzx    eax, byte ptr [rdi + 1]
000142528d7d  shl      eax, cl
000142528d7f  add      rdi, 2
000142528d83  add      ebx, eax
000142528d85  add      r10d, 0x10
000142528d89  mov      ecx, edx
000142528d8b  mov      eax, ebx
000142528d8d  and      rcx, rax
000142528d90  movzx    edx, byte ptr [r12 + rcx*4]
000142528d95  lea      r9, [r12 + rcx*4]
000142528d99  movzx    ecx, byte ptr [r12 + rcx*4 + 1]
000142528d9f  shr      ebx, cl
000142528da1  sub      r10d, ecx
000142528da4  test     edx, edx
000142528da6  je       0x142528de4
000142528da8  test     dl, 0x10
000142528dab  jne      0x142528df4
000142528dad  test     dl, 0x40
000142528db0  jne      0x1425290e0
000142528db6  mov      ecx, edx
000142528db8  mov      eax, ebp
000142528dba  shl      eax, cl
000142528dbc  lea      ecx, [rax - 1]
000142528dbf  mov      eax, ebx
000142528dc1  and      rcx, rax
000142528dc4  movzx    eax, word ptr [r9 + 2]
000142528dc9  add      rcx, rax
000142528dcc  movzx    edx, byte ptr [r12 + rcx*4]
000142528dd1  lea      r9, [r12 + rcx*4]
000142528dd5  movzx    ecx, byte ptr [r12 + rcx*4 + 1]
000142528ddb  shr      ebx, cl
000142528ddd  sub      r10d, ecx
000142528de0  test     edx, edx
000142528de2  jne      0x142528da8
000142528de4  movzx    eax, byte ptr [r9 + 2]
000142528de9  mov      byte ptr [r8], al
000142528dec  inc      r8
000142528def  jmp      0x1425290cc
000142528df4  movzx    r11d, word ptr [r9 + 2]
000142528df9  and      edx, 0xf
000142528dfc  je       0x142528e26
000142528dfe  cmp      r10d, edx
000142528e01  jae      0x142528e14
000142528e03  movzx    eax, byte ptr [rdi]
000142528e06  mov      ecx, r10d
000142528e09  shl      eax, cl
000142528e0b  inc      rdi
000142528e0e  add      ebx, eax
000142528e10  add      r10d, 8
000142528e14  mov      ecx, edx
000142528e16  mov      eax, ebp
000142528e18  shl      eax, cl
000142528e1a  dec      eax
000142528e1c  and      eax, ebx
000142528e1e  shr      ebx, cl
000142528e20  add      r11d, eax
000142528e23  sub      r10d, edx
000142528e26  cmp      r10d, 0xf
000142528e2a  jae      0x142528e4a
000142528e2c  movzx    eax, byte ptr [rdi]
000142528e2f  mov      ecx, r10d
000142528e32  shl      eax, cl
000142528e34  lea      ecx, [r10 + 8]
000142528e38  add      ebx, eax
000142528e3a  movzx    eax, byte ptr [rdi + 1]
000142528e3e  shl      eax, cl
000142528e40  add      rdi, 2
000142528e44  add      ebx, eax
000142528e46  add      r10d, 0x10
000142528e4a  mov      ecx, dword ptr [rsp + 0x90]
000142528e51  mov      eax, ebx
000142528e53  and      rcx, rax
000142528e56  movzx    edx, byte ptr [rsi + rcx*4]
000142528e5a  lea      r9, [rsi + rcx*4]
000142528e5e  movzx    ecx, byte ptr [rsi + rcx*4 + 1]
000142528e63  shr      ebx, cl
000142528e65  sub      r10d, ecx
000142528e68  test     dl, 0x10
000142528e6b  jne      0x142528ea6
000142528e6d  nop      dword ptr [rax]
000142528e70  test     dl, 0x40
000142528e73  jne      0x14252910c
000142528e79  mov      ecx, edx
000142528e7b  mov      eax, ebp
000142528e7d  shl      eax, cl
000142528e7f  lea      ecx, [rax - 1]
000142528e82  mov      eax, ebx
000142528e84  and      rcx, rax
000142528e87  movzx    eax, word ptr [r9 + 2]
000142528e8c  add      rcx, rax
000142528e8f  movzx    edx, byte ptr [rsi + rcx*4]
000142528e93  lea      r9, [rsi + rcx*4]
000142528e97  movzx    ecx, byte ptr [rsi + rcx*4 + 1]
000142528e9c  shr      ebx, cl
000142528e9e  sub      r10d, ecx
000142528ea1  test     dl, 0x10
000142528ea4  je       0x142528e70
000142528ea6  movzx    esi, word ptr [r9 + 2]
000142528eab  and      edx, 0xf
000142528eae  cmp      r10d, edx
000142528eb1  jae      0x142528eda
000142528eb3  movzx    eax, byte ptr [rdi]
000142528eb6  mov      ecx, r10d
000142528eb9  shl      eax, cl
000142528ebb  inc      rdi
000142528ebe  add      ebx, eax
000142528ec0  add      r10d, 8
000142528ec4  cmp      r10d, edx
000142528ec7  jae      0x142528eda
000142528ec9  movzx    eax, byte ptr [rdi]
000142528ecc  mov      ecx, r10d
000142528ecf  shl      eax, cl
000142528ed1  inc      rdi
000142528ed4  add      ebx, eax
000142528ed6  add      r10d, 8
000142528eda  mov      ecx, edx
000142528edc  mov      eax, ebp
000142528ede  shl      eax, cl
000142528ee0  sub      r10d, edx
000142528ee3  dec      eax
000142528ee5  and      eax, ebx
000142528ee7  shr      ebx, cl
000142528ee9  add      esi, eax
000142528eeb  mov      eax, r8d
000142528eee  sub      eax, dword ptr [rsp + 0x20]
000142528ef2  cmp      esi, eax
000142528ef4  jbe      0x142529069
000142528efa  mov      edx, esi
000142528efc  sub      edx, eax
000142528efe  cmp      edx, dword ptr [rsp + 0x98]
000142528f05  jbe      0x142528f15
000142528f07  cmp      dword ptr [r13 + 0x1be0], 0
000142528f0f  jne      0x142529115
000142528f15  test     r14d, r14d
000142528f18  jne      0x142528f58
000142528f1a  mov      r9d, dword ptr [rsp + 0x88]
000142528f22  sub      r9d, edx
000142528f25  add      r9, r15
000142528f28  cmp      edx, r11d
000142528f2b  jae      0x142528feb
000142528f31  sub      r11d, edx
000142528f34  nop      dword ptr [rax]
000142528f38  nop      dword ptr [rax + rax]
000142528f40  movzx    eax, byte ptr [r9]
000142528f44  lea      r9, [r9 + 1]
000142528f48  mov      byte ptr [r8], al
000142528f4b  inc      r8
000142528f4e  add      edx, -1
000142528f51  jne      0x142528f40
000142528f53  jmp      0x142528fe3
000142528f58  mov      eax, r14d
000142528f5b  sub      eax, edx
000142528f5d  cmp      r14d, edx
000142528f60  jae      0x142528fb5
000142528f62  mov      r9d, dword ptr [rsp + 0x88]
000142528f6a  sub      edx, r14d
000142528f6d  add      r9d, eax
000142528f70  add      r9, r15
000142528f73  cmp      edx, r11d
000142528f76  jae      0x142528feb
000142528f78  sub      r11d, edx
000142528f7b  sub      r9, r8
000142528f7e  nop      
000142528f80  movzx    eax, byte ptr [r9 + r8]
000142528f85  mov      byte ptr [r8], al
000142528f88  inc      r8
000142528f8b  add      edx, -1
000142528f8e  jne      0x142528f80
000142528f90  mov      r9, r15
000142528f93  cmp      r14d, r11d
000142528f96  jae      0x142528feb
000142528f98  mov      ecx, r14d
000142528f9b  sub      r11d, r14d
000142528f9e  nop      
000142528fa0  movzx    eax, byte ptr [r9]
000142528fa4  lea      r9, [r9 + 1]
000142528fa8  mov      byte ptr [r8], al
000142528fab  inc      r8
000142528fae  add      ecx, -1
000142528fb1  jne      0x142528fa0
000142528fb3  jmp      0x142528fe3
000142528fb5  mov      r9d, eax
000142528fb8  add      r9, r15
000142528fbb  cmp      edx, r11d
000142528fbe  jae      0x142528feb
000142528fc0  sub      r11d, edx
000142528fc3  nop      dword ptr [rax]
000142528fc7  nop      word ptr [rax + rax]
000142528fd0  movzx    eax, byte ptr [r9]
000142528fd4  lea      r9, [r9 + 1]
000142528fd8  mov      byte ptr [r8], al
000142528fdb  inc      r8
000142528fde  add      edx, -1
000142528fe1  jne      0x142528fd0
000142528fe3  mov      eax, esi
000142528fe5  mov      r9, r8
000142528fe8  sub      r9, rax
000142528feb  cmp      r11d, 2
000142528fef  jbe      0x14252903a
000142528ff1  lea      ecx, [r11 - 3]
000142528ff5  mov      eax, 0xaaaaaaab
000142528ffa  mul      ecx
000142528ffc  shr      edx, 1
000142528ffe  lea      ecx, [rdx + 1]
000142529001  nop      dword ptr [rax]
000142529005  nop      word ptr [rax + rax]
000142529010  movzx    eax, byte ptr [r9]
000142529014  add      r11d, -3
000142529018  mov      byte ptr [r8], al
00014252901b  movzx    eax, byte ptr [r9 + 1]
000142529020  mov      byte ptr [r8 + 1], al
000142529024  movzx    eax, byte ptr [r9 + 2]
000142529029  add      r9, 3
00014252902d  mov      byte ptr [r8 + 2], al
000142529031  add      r8, 3
000142529035  sub      rcx, rbp
000142529038  jne      0x142529010
00014252903a  test     r11d, r11d
00014252903d  je       0x1425290c2
000142529043  movzx    eax, byte ptr [r9]
000142529047  mov      rsi, qword ptr [rsp + 0x10]
00014252904c  mov      byte ptr [r8], al
00014252904f  inc      r8
000142529052  cmp      r11d, ebp
000142529055  mov      r11, qword ptr [rsp + 8]
00014252905a  jbe      0x1425290cc
00014252905c  movzx    eax, byte ptr [r9 + 1]
000142529061  mov      byte ptr [r8], al
000142529064  inc      r8
000142529067  jmp      0x1425290cc
000142529069  mov      eax, esi
00014252906b  mov      rcx, r8
00014252906e  sub      rcx, rax
000142529071  movzx    eax, byte ptr [rcx]
000142529074  lea      rcx, [rcx + 3]
000142529078  mov      byte ptr [r8], al
00014252907b  add      r11d, -3
00014252907f  movzx    eax, byte ptr [rcx - 2]
000142529083  mov      byte ptr [r8 + 1], al
000142529087  movzx    eax, byte ptr [rcx - 1]
00014252908b  mov      byte ptr [r8 + 2], al
00014252908f  add      r8, 3
000142529093  cmp      r11d, 2
000142529097  ja       0x142529071
000142529099  test     r11d, r11d
00014252909c  je       0x1425290c2
00014252909e  movzx    eax, byte ptr [rcx]
0001425290a1  mov      rsi, qword ptr [rsp + 0x10]
0001425290a6  mov      byte ptr [r8], al
0001425290a9  inc      r8
0001425290ac  cmp      r11d, ebp
0001425290af  mov      r11, qword ptr [rsp + 8]
0001425290b4  jbe      0x1425290cc
0001425290b6  movzx    eax, byte ptr [rcx + 1]
0001425290ba  mov      byte ptr [r8], al
0001425290bd  inc      r8
0001425290c0  jmp      0x1425290cc
0001425290c2  mov      r11, qword ptr [rsp + 8]
0001425290c7  mov      rsi, qword ptr [rsp + 0x10]
0001425290cc  cmp      rdi, qword ptr [rsp + 0x18]
0001425290d1  jae      0x142529132
0001425290d3  cmp      r8, r11
0001425290d6  jae      0x142529132
0001425290d8  mov      edx, dword ptr [rsp]
0001425290db  jmp      0x142528d65
0001425290e0  test     dl, 0x20
0001425290e3  mov      rdx, qword ptr [rsp + 0x80]
0001425290eb  je       0x1425290f7
0001425290ed  mov      dword ptr [r13 + 8], 0x3f3f
0001425290f5  jmp      0x14252913f
0001425290f7  lea      rax, [rip + 0xf4cf82]
0001425290fe  mov      qword ptr [rdx + 0x20], rax
000142529102  mov      dword ptr [r13 + 8], 0x3f51
00014252910a  jmp      0x14252913f
00014252910c  lea      rax, [rip + 0xf4cf8d]
000142529113  jmp      0x14252911c
000142529115  lea      rax, [rip + 0xf4cf9c]
00014252911c  mov      rdx, qword ptr [rsp + 0x80]
000142529124  mov      qword ptr [rdx + 0x20], rax
000142529128  mov      dword ptr [r13 + 8], 0x3f51
000142529130  jmp      0x14252913a
000142529132  mov      rdx, qword ptr [rsp + 0x80]
00014252913a  mov      r11, qword ptr [rsp + 8]
00014252913f  mov      eax, r10d
000142529142  mov      qword ptr [rdx + 0x10], r8
000142529146  shr      eax, 3
000142529149  sub      r11d, r8d
00014252914c  sub      rdi, rax
00014252914f  mov      qword ptr [rdx], rdi
000142529152  lea      eax, [rax*8]
000142529159  sub      r10d, eax
00014252915c  mov      rax, qword ptr [rsp + 0x18]
000142529161  sub      eax, edi
000142529163  mov      ecx, r10d
000142529166  shl      ebp, cl
000142529168  add      eax, 5
00014252916b  dec      ebp
00014252916d  mov      dword ptr [rdx + 8], eax
000142529170  and      ebx, ebp
000142529172  add      r11d, 0x101
000142529179  mov      dword ptr [rdx + 0x18], r11d
00014252917d  mov      dword ptr [r13 + 0x48], ebx
000142529181  mov      dword ptr [r13 + 0x4c], r10d
000142529185  add      rsp, 0x38
000142529189  pop      r15
00014252918b  pop      r14
00014252918d  pop      r13
00014252918f  pop      r12
000142529191  pop      rdi
000142529192  pop      rsi
000142529193  pop      rbp
000142529194  pop      rbx
000142529195  ret      
