### FUNC 0x142130166 0x14213022b len=197
142130166  mov      r8, qword ptr [r15]
142130169  mov      edx, dword ptr [r15 + 8]
14213016d  call     0x1421303e0
142130172  mov      rdx, r15
142130175  lea      rcx, [rsp + 0x38]
14213017a  call     0x14213e190
14213017f  lea      rdx, [rsp + 0x38]
142130184  lea      rcx, [rdi + 0x140]
14213018b  call     0x14212fb90
142130190  lea      rdx, [rsp + 0x58]
142130195  lea      rcx, [rdi + 0x160]
14213019c  call     0x14212fb90
1421301a1  movss    xmm0, dword ptr [rsp + 0x78]
1421301a7  lea      rdx, [rsp + 0x80]
1421301af  lea      rcx, [rdi + 0x188]
1421301b6  movss    dword ptr [rdi + 0x180], xmm0
1421301be  call     0x14212fb90
1421301c3  lea      rdx, [rsp + 0xa0]
1421301cb  lea      rcx, [rdi + 0x1a8]
1421301d2  call     0x14212fb90
1421301d7  mov      rcx, rdi
1421301da  call     0x1420fd010
1421301df  lea      rcx, [rsp + 0xa0]
1421301e7  mov      dil, 1
1421301ea  call     0x14212fae0
1421301ef  lea      rcx, [rsp + 0x80]
1421301f7  call     0x14212fae0
1421301fc  lea      rcx, [rsp + 0x58]
142130201  call     0x14212fae0
142130206  lea      rcx, [rsp + 0x38]
14213020b  call     0x14212fae0
142130210  jmp      0x142130215
142130212  xor      dil, dil
142130215  xchg     dword ptr [rbx], r14d
142130218  movzx    eax, dil
14213021c  add      rsp, 0xf0
142130223  pop      r15
142130225  pop      r14
142130227  pop      rdi
142130228  pop      rsi
142130229  pop      rbx
14213022a  ret      
### FUNC 0x142130240 0x14213029d len=93
142130240  mov      qword ptr [rsp + 0x10], rbx
142130245  mov      qword ptr [rsp + 0x18], rbp
14213024a  mov      qword ptr [rsp + 0x20], rsi
14213024f  push     rdi
142130250  sub      rsp, 0x20
142130254  mov      rbp, rdx
142130257  mov      esi, r8d
14213025a  mov      edx, 0x400
14213025f  mov      rdi, rcx
142130262  xor      eax, eax
142130264  lock cmpxchg dword ptr [rcx + 0x20], edx
142130269  je       0x142130274
14213026b  add      rcx, 0x20
14213026f  call     0x141c5c3d0
142130274  lea      rcx, [rdi + 0x28]
142130278  mov      r8d, esi
14213027b  mov      rdx, rbp
14213027e  call     0x14210e4d0
142130283  mov      rbx, qword ptr [rsp + 0x38]
142130288  xor      ecx, ecx
14213028a  xchg     dword ptr [rdi + 0x20], ecx
14213028d  mov      rbp, qword ptr [rsp + 0x40]
142130292  mov      rsi, qword ptr [rsp + 0x48]
142130297  add      rsp, 0x20
14213029b  pop      rdi
14213029c  ret      
### FUNC 0x1421302a0 0x142130300 len=96
1421302a0  mov      qword ptr [rsp + 0x10], rbx
1421302a5  mov      qword ptr [rsp + 0x18], rbp
1421302aa  mov      qword ptr [rsp + 0x20], rsi
1421302af  push     rdi
1421302b0  sub      rsp, 0x20
1421302b4  mov      rbp, rdx
1421302b7  mov      esi, r8d
1421302ba  mov      edx, 0x400
1421302bf  mov      rdi, rcx
1421302c2  xor      eax, eax
1421302c4  lock cmpxchg dword ptr [rcx + 0x20], edx
1421302c9  je       0x1421302d4
1421302cb  add      rcx, 0x20
1421302cf  call     0x141c5c3d0
1421302d4  lea      rcx, [rdi + 0x28]
1421302d8  xorps    xmm3, xmm3
1421302db  mov      r8d, esi
1421302de  mov      rdx, rbp
1421302e1  call     0x14210e8b0
1421302e6  mov      rbx, qword ptr [rsp + 0x38]
1421302eb  xor      ecx, ecx
1421302ed  xchg     dword ptr [rdi + 0x20], ecx
1421302f0  mov      rbp, qword ptr [rsp + 0x40]
1421302f5  mov      rsi, qword ptr [rsp + 0x48]
1421302fa  add      rsp, 0x20
1421302fe  pop      rdi
1421302ff  ret      
### FUNC 0x142130300 0x14213036d len=109
142130300  mov      qword ptr [rsp + 0x10], rbx
142130305  mov      qword ptr [rsp + 0x18], rbp
14213030a  mov      qword ptr [rsp + 0x20], rsi
14213030f  push     rdi
142130310  sub      rsp, 0x30
142130314  movaps   xmmword ptr [rsp + 0x20], xmm6
142130319  mov      rbp, rdx
14213031c  movaps   xmm6, xmm3
14213031f  mov      edx, 0x400
142130324  mov      esi, r8d
142130327  mov      rdi, rcx
14213032a  xor      eax, eax
14213032c  lock cmpxchg dword ptr [rcx + 0x20], edx
142130331  je       0x14213033c
142130333  add      rcx, 0x20
142130337  call     0x141c5c3d0
14213033c  lea      rcx, [rdi + 0x28]
142130340  movaps   xmm3, xmm6
142130343  mov      r8d, esi
142130346  mov      rdx, rbp
142130349  call     0x14210e6e0
14213034e  mov      rbx, qword ptr [rsp + 0x48]
142130353  xor      ecx, ecx
142130355  xchg     dword ptr [rdi + 0x20], ecx
142130358  mov      rbp, qword ptr [rsp + 0x50]
14213035d  mov      rsi, qword ptr [rsp + 0x58]
142130362  movaps   xmm6, xmmword ptr [rsp + 0x20]
142130367  add      rsp, 0x30
14213036b  pop      rdi
14213036c  ret      
### FUNC 0x142130370 0x1421303dd len=109
142130370  mov      qword ptr [rsp + 0x10], rbx
142130375  mov      qword ptr [rsp + 0x18], rbp
14213037a  mov      qword ptr [rsp + 0x20], rsi
14213037f  push     rdi
142130380  sub      rsp, 0x30
142130384  movaps   xmmword ptr [rsp + 0x20], xmm6
142130389  mov      rbp, rdx
14213038c  movaps   xmm6, xmm3
14213038f  mov      edx, 0x400
142130394  mov      esi, r8d
142130397  mov      rdi, rcx
14213039a  xor      eax, eax
14213039c  lock cmpxchg dword ptr [rcx + 0x20], edx
1421303a1  je       0x1421303ac
1421303a3  add      rcx, 0x20
1421303a7  call     0x141c5c3d0
1421303ac  lea      rcx, [rdi + 0x28]
1421303b0  movaps   xmm3, xmm6
1421303b3  mov      r8d, esi
1421303b6  mov      rdx, rbp
1421303b9  call     0x14210e8b0
1421303be  mov      rbx, qword ptr [rsp + 0x48]
1421303c3  xor      ecx, ecx
1421303c5  xchg     dword ptr [rdi + 0x20], ecx
1421303c8  mov      rbp, qword ptr [rsp + 0x50]
1421303cd  mov      rsi, qword ptr [rsp + 0x58]
1421303d2  movaps   xmm6, xmmword ptr [rsp + 0x20]
1421303d7  add      rsp, 0x30
1421303db  pop      rdi
1421303dc  ret      
### FUNC 0x1421303e0 0x14213043b len=91
1421303e0  mov      qword ptr [rsp + 0x10], rbx
1421303e5  mov      qword ptr [rsp + 0x18], rbp
1421303ea  mov      qword ptr [rsp + 0x20], rdi
1421303ef  push     r14
1421303f1  sub      rsp, 0x20
1421303f5  mov      rax, qword ptr [rcx]
1421303f8  mov      r14, r8
1421303fb  movsxd   rbp, edx
1421303fe  mov      rdi, rcx
142130401  cmp      ebp, dword ptr [rcx + 8]
142130404  jg       0x142130438
142130406  mov      r8, rbp
142130409  mov      rdx, r14
14213040c  mov      rcx, rax
14213040f  mov      rbx, rbp
142130412  call     0x14212f9e0
142130417  mov      eax, dword ptr [rdi + 8]
14213041a  shl      rbx, 5
14213041e  sub      eax, ebp
142130420  add      rbx, qword ptr [rdi]
142130423  movsxd   rdx, eax
142130426  mov      rcx, rbx
142130429  call     0x1420f96e0
14213042e  mov      al, 1
142130430  mov      dword ptr [rdi + 8], ebp
142130433  jmp      0x142130501
142130438  mov      ebx, dword ptr [rcx + 0xc]
### FUNC 0x14213043b 0x142130501 len=198
14213043b  mov      qword ptr [rsp + 0x30], rsi
142130440  lea      esi, [rbx + rbx]
142130443  shr      ebx, 0x1f
142130446  sar      esi, 1
142130448  cmp      ebp, esi
14213044a  jle      0x142130482
14213044c  mov      edx, ebp
14213044e  lea      rcx, [rip + 0x18d18c3]
142130455  shl      edx, 5
142130458  mov      r8d, 1
14213045e  call     0x141c23490
142130463  xor      ebx, ebx
142130465  test     rax, rax
142130468  mov      esi, ebx
14213046a  cmovne   esi, ebp
14213046d  jne      0x142130482
14213046f  mov      ebx, dword ptr [rdi + 0xc]
142130472  mov      rax, qword ptr [rdi]
142130475  lea      esi, [rbx + rbx]
142130478  shr      ebx, 0x1f
14213047b  sar      esi, 1
14213047d  test     rax, rax
142130480  je       0x1421304fc
142130482  mov      rcx, qword ptr [rdi]
142130485  mov      rdx, r14
142130488  cmp      rax, rcx
14213048b  jne      0x1421304b9
14213048d  movsxd   r8, dword ptr [rdi + 8]
142130491  call     0x14212f9e0
142130496  movsxd   rcx, dword ptr [rdi + 8]
14213049a  mov      eax, ebp
14213049c  mov      r9, rcx
14213049f  sub      eax, ecx
1421304a1  mov      rcx, qword ptr [rdi]
1421304a4  shl      r9, 5
1421304a8  movsxd   r8, eax
1421304ab  add      rcx, r9
1421304ae  lea      rdx, [r9 + r14]
1421304b2  call     0x14212f950
1421304b7  jmp      0x1421304eb
1421304b9  mov      r8, rbp
1421304bc  mov      rcx, rax
1421304bf  call     0x14212f950
1421304c4  movsxd   rdx, dword ptr [rdi + 8]
1421304c8  mov      r14, rax
1421304cb  mov      rcx, qword ptr [rdi]
1421304ce  call     0x1420f96e0
1421304d3  cmp      dword ptr [rdi + 0xc], 0
1421304d7  jl       0x1421304e8
1421304d9  mov      rdx, qword ptr [rdi]
1421304dc  lea      rcx, [rip + 0x18d1835]
1421304e3  call     0x140578190
1421304e8  mov      qword ptr [rdi], r14
1421304eb  shl      ebx, 0x1f
1421304ee  btr      esi, 0x1f
1421304f2  or       ebx, esi
1421304f4  mov      dword ptr [rdi + 8], ebp
1421304f7  mov      dword ptr [rdi + 0xc], ebx
1421304fa  mov      al, 1
1421304fc  mov      rsi, qword ptr [rsp + 0x30]
### FUNC 0x142130501 0x142130517 len=22
142130501  mov      rbx, qword ptr [rsp + 0x38]
142130506  mov      rbp, qword ptr [rsp + 0x40]
14213050b  mov      rdi, qword ptr [rsp + 0x48]
142130510  add      rsp, 0x20
142130514  pop      r14
142130516  ret      
### FUNC 0x142130520 0x142130584 len=100
142130520  push     rbx
142130522  sub      rsp, 0x20
142130526  movzx    ebx, cl
142130529  xor      edx, edx
14213052b  mov      ecx, 0x38
142130530  call     0x141baff30
142130535  xor      edx, edx
142130537  test     rax, rax
14213053a  je       0x14213057b
14213053c  mov      qword ptr [rax + 8], rdx
142130540  lea      rcx, [rip + 0x1150ba1]
142130547  mov      qword ptr [rax + 0x10], rdx
14213054b  mov      qword ptr [rax], rcx
14213054e  mov      ecx, edx
142130550  mov      dword ptr [rax + 0x18], edx
142130553  xchg     dword ptr [rax + 0x18], ecx
142130556  lea      rcx, [rip + 0x1264553]
14213055d  mov      word ptr [rax + 0x1c], dx
142130561  mov      qword ptr [rax], rcx
142130564  mov      byte ptr [rax + 0x1e], dl
142130567  mov      byte ptr [rax + 0x1f], bl
14213056a  mov      dword ptr [rax + 0x20], edx
14213056d  mov      qword ptr [rax + 0x28], rdx
142130571  mov      qword ptr [rax + 0x30], rdx
142130575  add      rsp, 0x20
142130579  pop      rbx
14213057a  ret      
14213057b  mov      rax, rdx
14213057e  add      rsp, 0x20
142130582  pop      rbx
142130583  ret      
### FUNC 0x1421305b0 0x1421305be len=14
1421305b0  mov      qword ptr [rsp + 0x20], rbx
1421305b5  push     r14
1421305b7  sub      rsp, 0x20
1421305bb  xor      r14d, r14d
### FUNC 0x1421305be 0x1421305d8 len=26
1421305be  mov      qword ptr [rsp + 0x38], rsi
1421305c3  lea      rbx, [rcx + 8]
1421305c7  mov      qword ptr [rsp + 0x40], rdi
1421305cc  mov      rsi, rcx
1421305cf  mov      edi, r14d
1421305d2  cmp      dword ptr [rcx + 0x10], r14d
1421305d6  jle      0x14213060a
### FUNC 0x1421305d8 0x14213060a len=50
1421305d8  mov      qword ptr [rsp + 0x30], rbp
1421305dd  mov      ebp, r14d
1421305e0  mov      r8, qword ptr [rbx]
1421305e3  mov      rcx, qword ptr [rsi]
1421305e6  movsxd   rdx, edi
1421305e9  shl      rdx, 4
1421305ed  add      rdx, r8
1421305f0  mov      r8d, dword ptr [r8 + rbp + 8]
1421305f5  call     0x142033850
1421305fa  inc      edi
1421305fc  lea      rbp, [rbp + 0x10]
142130600  cmp      edi, dword ptr [rsi + 0x10]
142130603  jl       0x1421305e0
142130605  mov      rbp, qword ptr [rsp + 0x30]
### FUNC 0x14213060a 0x142130620 len=22
14213060a  mov      rdi, qword ptr [rsp + 0x40]
14213060f  mov      dword ptr [rsi + 0x10], r14d
142130613  mov      rdx, qword ptr [rbx]
142130616  mov      rsi, qword ptr [rsp + 0x38]
14213061b  test     rdx, rdx
14213061e  je       0x14213063c
### FUNC 0x142130620 0x14213064c len=44
142130620  cmp      dword ptr [rbx + 0xc], r14d
142130624  jl       0x14213063c
142130626  lea      rcx, [rip + 0x18d16eb]
14213062d  call     0x140578190
142130632  and      dword ptr [rbx + 0xc], 0x80000000
142130639  mov      qword ptr [rbx], r14
14213063c  mov      dword ptr [rbx + 8], r14d
142130640  mov      rbx, qword ptr [rsp + 0x48]
142130645  add      rsp, 0x20
142130649  pop      r14
14213064b  ret      
### FUNC 0x142130650 0x142130670 len=32
142130650  push     rdi
142130652  sub      rsp, 0x90
142130659  mov      rdi, rcx
14213065c  mov      rcx, qword ptr [rcx]
14213065f  call     0x1405c2dd0
142130664  test     rax, rax
142130667  je       0x1421307e4
14213066d  mov      rcx, qword ptr [rdi]
### FUNC 0x142130670 0x142130678 len=8
142130670  mov      qword ptr [rsp + 0xa8], rbx
### FUNC 0x142130678 0x142130775 len=253
142130678  mov      qword ptr [rsp + 0xb0], rbp
142130680  mov      qword ptr [rsp + 0x88], rsi
142130688  mov      qword ptr [rsp + 0x80], r14
142130690  call     0x1405c2dd0
142130695  movsxd   rsi, dword ptr [rdi + 0x10]
142130699  lea      r14, [rdi + 8]
14213069d  mov      rbp, qword ptr [r14]
1421306a0  lea      rcx, [rsp + 0x30]
1421306a5  xor      ebx, ebx
1421306a7  mov      edx, esi
1421306a9  movups   xmm0, xmmword ptr [rax + 0x40]
1421306ad  movaps   xmmword ptr [rsp + 0x40], xmm0
1421306b2  mov      qword ptr [rsp + 0x30], rbx
1421306b7  mov      qword ptr [rsp + 0x38], rbx
1421306bc  call     0x1405616d0
1421306c1  test     al, al
1421306c3  je       0x1421306e6
1421306c5  movsxd   rcx, dword ptr [rsp + 0x38]
1421306ca  mov      r8, rsi
1421306cd  shl      rcx, 4
1421306d1  mov      rdx, rbp
1421306d4  add      rcx, qword ptr [rsp + 0x30]
1421306d9  shl      r8, 4
1421306dd  call     0x142efe2b0
1421306e2  add      dword ptr [rsp + 0x38], esi
1421306e6  movaps   xmm0, xmmword ptr [rsp + 0x40]
1421306eb  lea      rax, [rsp + 0x30]
1421306f0  mov      rcx, qword ptr [rdi]
1421306f3  lea      r9, [rip + 0xf6]
1421306fa  mov      qword ptr [rsp + 0x70], rax
1421306ff  lea      r8, [rsp + 0x40]
142130704  lea      rax, [rsp + 0x50]
142130709  mov      dword ptr [rdi + 0x10], ebx
14213070c  mov      rdx, 0xffffffffffffffff
142130713  mov      qword ptr [rsp + 0x20], rax
142130718  movaps   xmmword ptr [rsp + 0x50], xmm0
14213071d  mov      qword ptr [rsp + 0x60], rcx
142130722  mov      qword ptr [rsp + 0x68], r14
142130727  call     0x14202f300
14213072c  mov      esi, ebx
14213072e  cmp      dword ptr [rsp + 0x38], ebx
142130732  jle      0x142130768
142130734  mov      rbp, rbx
142130737  nop      word ptr [rax + rax]
142130740  mov      r8, qword ptr [rsp + 0x30]
142130745  mov      rcx, qword ptr [rdi]
142130748  movsxd   rdx, esi
14213074b  shl      rdx, 4
14213074f  add      rdx, r8
142130752  mov      r8d, dword ptr [r8 + rbp + 8]
142130757  call     0x142033850
14213075c  inc      esi
14213075e  lea      rbp, [rbp + 0x10]
142130762  cmp      esi, dword ptr [rsp + 0x38]
142130766  jl       0x142130740
142130768  mov      rbp, qword ptr [rsp + 0xb0]
142130770  cmp      dword ptr [rdi + 0x10], ebx
142130773  jle      0x1421307ac
### FUNC 0x142130775 0x1421307ce len=89
142130775  mov      rsi, rbx
142130778  nop      dword ptr [rax + rax]
142130780  mov      r8, qword ptr [r14]
142130783  mov      rcx, qword ptr [rdi]
142130786  movsxd   rdx, ebx
142130789  shl      rdx, 4
14213078d  movss    xmm3, dword ptr [rsi + r8 + 0xc]
142130794  add      rdx, r8
142130797  mov      r8d, dword ptr [rsi + r8 + 8]
14213079c  call     0x142034400
1421307a1  inc      ebx
1421307a3  lea      rsi, [rsi + 0x10]
1421307a7  cmp      ebx, dword ptr [rdi + 0x10]
1421307aa  jl       0x142130780
1421307ac  mov      rdx, qword ptr [rsp + 0x30]
1421307b1  mov      r14, qword ptr [rsp + 0x80]
1421307b9  mov      rsi, qword ptr [rsp + 0x88]
1421307c1  mov      rbx, qword ptr [rsp + 0xa8]
1421307c9  test     rdx, rdx
1421307cc  je       0x1421307e4
### FUNC 0x1421307ce 0x1421307ed len=31
1421307ce  test     dword ptr [rsp + 0x3c], 0x80000000
1421307d6  jne      0x1421307e4
1421307d8  lea      rcx, [rip + 0x18d1539]
1421307df  call     0x140578190
1421307e4  add      rsp, 0x90
1421307eb  pop      rdi
1421307ec  ret      
### FUNC 0x1421307f0 0x14213096a len=378
1421307f0  mov      rax, rsp
1421307f3  push     rbx
1421307f4  push     rbp
1421307f5  push     rdi
1421307f6  sub      rsp, 0x50
1421307fa  mov      rbp, r8
1421307fd  lea      r9, [rax + 8]
142130801  mov      rbx, rcx
142130804  lea      r8, [rax + 0x20]
142130808  lea      rcx, [rax - 0x40]
14213080c  lea      rdx, [rax - 0x38]
142130810  call     0x1420553d0
142130815  mov      r9d, dword ptr [rsp + 0x70]
14213081a  mov      ecx, dword ptr [rsp + 0x88]
142130821  mov      rdx, qword ptr [rbx + r9*8 + 0x110]
142130829  mov      rdi, rdx
14213082c  and      rdx, qword ptr [rsp + 0x30]
142130831  and      rdi, qword ptr [rsp + 0x28]
142130836  mov      rax, rdx
142130839  shr      rax, 1
14213083c  shr      rdi, cl
14213083f  movabs   rcx, 0x5555555555555555
142130849  and      rax, rcx
14213084c  movabs   rcx, 0x3333333333333333
142130856  sub      rdx, rax
142130859  mov      rax, rdx
14213085c  and      rdx, rcx
14213085f  shr      rax, 2
142130863  and      rax, rcx
142130866  add      rax, rdx
142130869  mov      rcx, rax
14213086c  shr      rcx, 4
142130870  add      rcx, rax
142130873  movabs   rax, 0xf0f0f0f0f0f0f0f
14213087d  and      rcx, rax
142130880  movabs   rax, 0x101010101010101
14213088a  imul     rcx, rax
14213088e  movzx    eax, byte ptr [r9 + rbx + 0x130]
142130897  shr      rcx, 0x38
14213089b  add      rcx, rax
14213089e  mov      rax, qword ptr [rbx + 0x80]
1421308a5  mov      rdx, qword ptr [rax + rcx*8]
1421308a9  movabs   rax, 0x4d79452d486f9431
1421308b3  ror      rdx, 0x38
1421308b7  lea      rcx, [rsp + 0x20]
1421308bc  add      rdx, rax
1421308bf  mov      rax, qword ptr [rip + 0x1a48cd2]
1421308c6  xor      rdx, qword ptr [rax + 0x198]
1421308cd  movabs   rax, 0xec99e783d64e4c83
1421308d7  xor      rdx, rax
1421308da  movabs   rax, 0x327aecc3f519246f
1421308e4  sub      rdx, rax
1421308e7  movzx    eax, byte ptr [rip + 0x1717805]
1421308ee  xor      rdx, rax
1421308f1  mov      qword ptr [rsp + 0x20], rdx
1421308f6  call     0x140543440
1421308fb  nop      dword ptr [rax + rax]
142130900  clc      
142130901  shl      ch, 0
142130904  jae      0x142130927
142130906  neg      dh
142130908  call     0x1421483e2
14213090d  mov      edx, 0x53b2ca1d
142130913  push     rsp
142130914  add      ebx, 7
142130917  neg      bh
142130919  jae      0x142141199
14213091f  add      ch, 0x84
142130922  sub      bh, 0xd8
142130925  ja       0x14213159e
14213092b  add      edi, 0x72d760f3
142130931  sub      ecx, 0x47330a9
142130937  imul     byte ptr [rbx - 0x74b744af]
14213093d  and      al, 0x20
142130940  neg      edi
142130942  mov      rbx, rax
142130945  shr      rax, 0x15
142130949  shl      rbx, 0x2b
14213094d  or       rbx, rax
142130950  movsxd   rax, edi
142130953  and      rbx, rax
142130956  je       0x142130a56
14213095c  cmp      qword ptr [rbx + 0x88], 0
142130964  je       0x142130a56
### FUNC 0x14213096a 0x142130998 len=46
14213096a  mov      qword ptr [rsp + 0x78], rsi
14213096f  mov      rdx, rbp
142130972  mov      esi, dword ptr [rbx + 0x90]
142130978  mov      rcx, rbx
14213097b  movaps   xmmword ptr [rsp + 0x40], xmm6
142130980  call     0x142054d70
142130985  movaps   xmm6, xmm0
142130988  xorps    xmm1, xmm1
14213098b  comiss   xmm6, xmm1
14213098e  jbe      0x142130a42
142130994  mov      rdi, qword ptr [rbp + 0x18]
### FUNC 0x142130998 0x1421309f1 len=89
142130998  mov      qword ptr [rsp + 0x80], r14
1421309a0  mov      rcx, rdi
1421309a3  mov      r14, qword ptr [rbx + 0x88]
1421309aa  mov      edx, dword ptr [rdi + 8]
1421309ad  inc      edx
1421309af  call     0x1405616d0
1421309b4  test     al, al
1421309b6  je       0x1421309d3
1421309b8  movsxd   rcx, dword ptr [rdi + 8]
1421309bc  mov      rax, qword ptr [rdi]
1421309bf  add      rcx, rcx
1421309c2  mov      qword ptr [rax + rcx*8], r14
1421309c6  mov      dword ptr [rax + rcx*8 + 8], esi
1421309ca  movss    dword ptr [rax + rcx*8 + 0xc], xmm6
1421309d0  inc      dword ptr [rdi + 8]
1421309d3  mov      rdi, qword ptr [rbp + 0x20]
1421309d7  xor      edx, edx
1421309d9  mov      r10, qword ptr [rbx + 0x88]
1421309e0  mov      r14, qword ptr [rsp + 0x80]
1421309e8  movsxd   r8, dword ptr [rdi + 8]
1421309ec  test     r8d, r8d
1421309ef  jle      0x142130a42
### FUNC 0x1421309f1 0x142130a56 len=101
1421309f1  mov      r11, qword ptr [rdi]
1421309f4  mov      ecx, edx
1421309f6  mov      rax, r11
1421309f9  nop      dword ptr [rax]
142130a00  cmp      qword ptr [rax], r10
142130a03  jne      0x142130a0a
142130a05  cmp      dword ptr [rax + 8], esi
142130a08  je       0x142130a1a
142130a0a  inc      edx
142130a0c  inc      rcx
142130a0f  add      rax, 0x10
142130a13  cmp      rcx, r8
142130a16  jl       0x142130a00
142130a18  jmp      0x142130a42
142130a1a  cmp      edx, -1
142130a1d  je       0x142130a42
142130a1f  sub      r8d, edx
142130a22  movsxd   rcx, edx
142130a25  dec      r8d
142130a28  shl      rcx, 4
142130a2c  add      rcx, r11
142130a2f  movsxd   r8, r8d
142130a32  shl      r8, 4
142130a36  lea      rdx, [rcx + 0x10]
142130a3a  call     0x142efe2b0
142130a3f  dec      dword ptr [rdi + 8]
142130a42  mov      rsi, qword ptr [rsp + 0x78]
142130a47  mov      al, 1
142130a49  movaps   xmm6, xmmword ptr [rsp + 0x40]
142130a4e  add      rsp, 0x50
142130a52  pop      rdi
142130a53  pop      rbp
142130a54  pop      rbx
142130a55  ret      
### FUNC 0x142130a56 0x142130a60 len=10
142130a56  mov      al, 1
142130a58  add      rsp, 0x50
142130a5c  pop      rdi
142130a5d  pop      rbp
142130a5e  pop      rbx
142130a5f  ret      
### FUNC 0x142130a60 0x142130b59 len=249
142130a60  push     rbx
142130a62  sub      rsp, 0x20
142130a66  mov      rbx, rcx
142130a69  call     0x1420a3340
142130a6e  movss    xmm1, dword ptr [rip + 0x19710de]
142130a76  lea      rax, [rip + 0x12640c3]
142130a7d  mov      qword ptr [rbx], rax
142130a80  xor      ecx, ecx
142130a82  movaps   xmm0, xmmword ptr [rip + 0x115c2b7]
142130a89  lea      rax, [rip + 0x1165200]
142130a90  movups   xmmword ptr [rbx + 0x260], xmm0
142130a97  movss    xmm0, dword ptr [rip + 0x19710b1]
142130a9f  movss    dword ptr [rbx + 0x274], xmm1
142130aa7  movss    xmm1, dword ptr [rip + 0x197109d]
142130aaf  mov      qword ptr [rbx + 0x298], rax
142130ab6  mov      qword ptr [rbx + 0x2c8], rax
142130abd  mov      rax, rbx
142130ac0  movss    dword ptr [rbx + 0x278], xmm0
142130ac8  movss    dword ptr [rbx + 0x27c], xmm1
142130ad0  mov      dword ptr [rbx + 0x270], 0x3e800000
142130ada  mov      qword ptr [rbx + 0x280], 0x43fa0000
142130ae5  mov      qword ptr [rbx + 0x288], rcx
142130aec  mov      qword ptr [rbx + 0x290], rcx
142130af3  mov      byte ptr [rbx + 0x2a0], cl
142130af9  mov      qword ptr [rbx + 0x2a4], rcx
142130b00  mov      qword ptr [rbx + 0x2ac], rcx
142130b07  mov      qword ptr [rbx + 0x2b4], rcx
142130b0e  mov      qword ptr [rbx + 0x2bc], rcx
142130b15  mov      dword ptr [rbx + 0x2c4], ecx
142130b1b  mov      byte ptr [rbx + 0x2d0], cl
142130b21  mov      qword ptr [rbx + 0x2d4], rcx
142130b28  mov      qword ptr [rbx + 0x2dc], rcx
142130b2f  mov      qword ptr [rbx + 0x2e4], rcx
142130b36  mov      qword ptr [rbx + 0x2ec], rcx
142130b3d  mov      dword ptr [rbx + 0x2f4], ecx
142130b43  mov      dword ptr [rbx + 0x44], ecx
142130b46  mov      dword ptr [rbx + 0x48], 0x3f9c61aa
142130b4d  mov      dword ptr [rbx + 0x9c], ecx
142130b53  add      rsp, 0x20
142130b57  pop      rbx
142130b58  ret      
### FUNC 0x142130b60 0x142130ba9 len=73
142130b60  mov      qword ptr [rsp + 8], rbx
142130b65  push     rdi
142130b66  sub      rsp, 0x20
142130b6a  lea      rax, [rip + 0x116511f]
142130b71  mov      ebx, edx
142130b73  mov      qword ptr [rcx + 0x2c8], rax
142130b7a  mov      rdi, rcx
142130b7d  mov      qword ptr [rcx + 0x298], rax
142130b84  call     0x1420a3580
142130b89  test     bl, 1
142130b8c  je       0x142130b9b
142130b8e  mov      edx, 0x300
142130b93  mov      rcx, rdi
142130b96  call     0x141baff90
142130b9b  mov      rbx, qword ptr [rsp + 0x30]
142130ba0  mov      rax, rdi
142130ba3  add      rsp, 0x20
142130ba7  pop      rdi
142130ba8  ret      
### FUNC 0x142130c10 0x142130c52 len=66
142130c10  mov      qword ptr [rsp + 0x18], rbx
142130c15  mov      qword ptr [rsp + 0x20], rsi
142130c1a  push     rdi
142130c1b  sub      rsp, 0x20
142130c1f  mov      rdi, rcx
142130c22  xor      ebx, ebx
142130c24  mov      ecx, dword ptr [rdx]
142130c26  mov      rsi, rdx
142130c29  test     ecx, ecx
142130c2b  je       0x142130dc8
142130c31  sub      ecx, 1
142130c34  je       0x142130d37
142130c3a  sub      ecx, 1
142130c3d  je       0x142130d20
142130c43  cmp      ecx, 1
142130c46  jne      0x142130db6
142130c4c  mov      rax, qword ptr [rdi]
142130c4f  mov      rcx, rdi
### FUNC 0x142130c52 0x142130d20 len=206
142130c52  mov      qword ptr [rsp + 0x30], rbp
142130c57  mov      rbp, qword ptr [rdx + 0x40]
142130c5b  mov      qword ptr [rsp + 0x38], r14
142130c60  mov      r14, qword ptr [rdx + 0x48]
142130c64  call     qword ptr [rax + 0x88]
142130c6a  test     eax, eax
142130c6c  je       0x142130c78
142130c6e  movss    xmm0, dword ptr [rip + 0xe544c2]
142130c76  jmp      0x142130c80
142130c78  movss    xmm0, dword ptr [rip + 0xe49e64]
142130c80  mov      ecx, dword ptr [rsi + 0x28]
142130c83  sub      ecx, 0x120
142130c89  je       0x142130ceb
142130c8b  sub      ecx, 1
142130c8e  je       0x142130ce0
142130c90  sub      ecx, 0x1a
142130c93  je       0x142130cb3
142130c95  cmp      ecx, 1
142130c98  jne      0x142130d04
142130c9a  mov      eax, dword ptr [rbp + 0x10]
142130c9d  mov      dword ptr [rdi + 0x28c], eax
142130ca3  mulss    xmm0, dword ptr [r14 + 0x10]
142130ca9  movss    dword ptr [rdi + 0x290], xmm0
142130cb1  jmp      0x142130cff
142130cb3  movss    xmm0, dword ptr [rdi + 0x27c]
142130cbb  mulss    xmm0, dword ptr [rip + 0xe50349]
142130cc3  movss    dword ptr [rdi + 0x270], xmm0
142130ccb  mov      eax, dword ptr [rbp + 0x10]
142130cce  mov      dword ptr [rdi + 0x260], eax
142130cd4  mov      eax, dword ptr [r14 + 0x10]
142130cd8  mov      dword ptr [rdi + 0x268], eax
142130cde  jmp      0x142130cff
142130ce0  mov      eax, dword ptr [rbp + 0x10]
142130ce3  mov      dword ptr [rdi + 0x264], eax
142130ce9  jmp      0x142130cff
142130ceb  movss    xmm0, dword ptr [rbp + 0x10]
142130cf0  xorps    xmm0, xmmword ptr [rip + 0xe50aa9]
142130cf7  movss    dword ptr [rdi + 0x264], xmm0
142130cff  mov      ebx, 1
142130d04  mov      r14, qword ptr [rsp + 0x38]
142130d09  mov      eax, ebx
142130d0b  mov      rbp, qword ptr [rsp + 0x30]
142130d10  mov      rbx, qword ptr [rsp + 0x40]
142130d15  mov      rsi, qword ptr [rsp + 0x48]
142130d1a  add      rsp, 0x20
142130d1e  pop      rdi
142130d1f  ret      
### FUNC 0x142130d20 0x142130de3 len=195
142130d20  mov      rcx, rdi
142130d23  mov      rbx, qword ptr [rsp + 0x40]
142130d28  mov      rsi, qword ptr [rsp + 0x48]
142130d2d  add      rsp, 0x20
142130d31  pop      rdi
142130d32  jmp      0x142131100
142130d37  test     byte ptr [rdx + 0x3e], 8
142130d3b  je       0x142130db6
142130d3d  mov      rax, qword ptr [rdi]
142130d40  mov      rcx, rdi
142130d43  call     qword ptr [rax + 0x88]
142130d49  test     eax, eax
142130d4b  je       0x142130d57
142130d4d  movss    xmm1, dword ptr [rip + 0xe49d8f]
142130d55  jmp      0x142130d5f
142130d57  movss    xmm1, dword ptr [rip + 0xe543d9]
142130d5f  cmp      dword ptr [rsi + 0x44], 3
142130d63  jne      0x142130db6
142130d65  mov      edx, dword ptr [rsi + 0x28]
142130d68  test     edx, edx
142130d6a  jne      0x142130d71
142130d6c  cmp      dword ptr [rsi + 0x2c], ebx
142130d6f  je       0x142130db6
142130d71  movd     xmm0, edx
142130d75  mov      eax, 0x2c
142130d7a  cvtdq2ps xmm0, xmm0
142130d7d  addss    xmm0, dword ptr [rdi + 0x284]
142130d85  movss    dword ptr [rdi + 0x284], xmm0
142130d8d  cmp      dword ptr [rsi + 0x44], 3
142130d91  jne      0x142130d96
142130d93  mov      ebx, dword ptr [rsi + rax]
142130d96  movd     xmm0, ebx
142130d9a  mov      ebx, 1
142130d9f  cvtdq2ps xmm0, xmm0
142130da2  mulss    xmm0, xmm1
142130da6  addss    xmm0, dword ptr [rdi + 0x288]
142130dae  movss    dword ptr [rdi + 0x288], xmm0
142130db6  mov      eax, ebx
142130db8  mov      rbx, qword ptr [rsp + 0x40]
142130dbd  mov      rsi, qword ptr [rsp + 0x48]
142130dc2  add      rsp, 0x20
142130dc6  pop      rdi
142130dc7  ret      
142130dc8  add      rdx, -8
142130dcc  mov      rcx, rdi
142130dcf  mov      rbx, qword ptr [rsp + 0x40]
142130dd4  mov      rsi, qword ptr [rsp + 0x48]
142130dd9  add      rsp, 0x20
142130ddd  pop      rdi
142130dde  jmp      0x142130e80
### FUNC 0x142131100 0x1421311e3 len=227
142131100  mov      qword ptr [rsp + 8], rbx
142131105  mov      qword ptr [rsp + 0x10], rsi
14213110a  mov      qword ptr [rsp + 0x18], rdi
14213110f  push     r14
142131111  sub      rsp, 0x30
142131115  mov      rbx, rcx
142131118  lea      r9, [rdx + 0x24]
14213111c  mov      ecx, dword ptr [rdx + 0x20]
14213111f  xor      r8d, r8d
142131122  mov      rdi, rdx
142131125  test     ecx, ecx
142131127  jne      0x14213114a
142131129  cmp      dword ptr [rdx + 0x28], 0x190
142131130  mov      r10d, 0x28
142131136  jl       0x142131141
142131138  lea      r11, [rbx + 0x2f4]
14213113f  jmp      0x14213118b
142131141  lea      r11, [rbx + 0x2c4]
142131148  jmp      0x142131163
14213114a  mov      eax, dword ptr [r9]
14213114d  lea      r11, [rbx + 0x2c4]
142131154  cmp      eax, dword ptr [r11]
142131157  jne      0x1421312f2
14213115d  mov      r10d, 0x28
142131163  movzx    eax, byte ptr [rip + 0x19709ee]
14213116a  mov      r14, r10
14213116d  cmp      byte ptr [rip + 0x208ed51], al
142131173  mov      rsi, rdi
142131176  jne      0x142131203
14213117c  lea      r11, [rbx + 0x2f4]
142131183  test     ecx, ecx
142131185  jne      0x142131302
14213118b  mov      rax, rdi
14213118e  cmp      byte ptr [rbx + 0x2d0], r8b
142131195  jne      0x14213139f
14213119b  mov      edx, dword ptr [r9]
14213119e  mov      ecx, dword ptr [rdi + 0x2c]
1421311a1  mov      eax, dword ptr [r10 + rax]
1421311a5  mov      byte ptr [rbx + 0x2d0], 1
1421311ac  mov      dword ptr [rbx + 0x2d4], eax
1421311b2  mov      dword ptr [rbx + 0x2d8], ecx
1421311b8  mov      dword ptr [rbx + 0x2dc], eax
1421311be  mov      dword ptr [rbx + 0x2e0], ecx
1421311c4  mov      qword ptr [rbx + 0x2e4], r8
1421311cb  mov      dword ptr [r11], edx
1421311ce  mov      eax, dword ptr [r9]
1421311d1  cmp      dword ptr [rbx + 0x2f4], eax
1421311d7  jne      0x14213139f
1421311dd  mov      rax, qword ptr [rbx]
1421311e0  mov      rcx, rbx
### FUNC 0x1421311e3 0x142131203 len=32
1421311e3  movaps   xmmword ptr [rsp + 0x20], xmm6
1421311e8  call     qword ptr [rax + 0x88]
1421311ee  test     eax, eax
1421311f0  je       0x14213133b
1421311f6  movss    xmm6, dword ptr [rip + 0x1263a72]
1421311fe  jmp      0x142131343
### FUNC 0x142131203 0x14213133b len=312
142131203  test     ecx, ecx
142131205  je       0x142131251
142131207  cmp      ecx, 2
14213120a  jne      0x142131291
142131210  cmp      byte ptr [rbx + 0x2a0], r8b
142131217  je       0x1421312ea
14213121d  mov      byte ptr [rbx + 0x2a0], r8b
142131224  mov      qword ptr [rbx + 0x2a4], r8
14213122b  mov      qword ptr [rbx + 0x2ac], r8
142131232  mov      dword ptr [r11], r8d
142131235  mov      dword ptr [rbx + 0x268], r8d
14213123c  mov      dword ptr [rbx + 0x260], r8d
142131243  mov      r8d, 1
142131249  mov      eax, r8d
14213124c  jmp      0x1421313a6
142131251  cmp      byte ptr [rbx + 0x2a0], r8b
142131258  jne      0x1421312ea
14213125e  mov      edx, dword ptr [r9]
142131261  mov      ecx, dword ptr [rdi + 0x2c]
142131264  mov      eax, dword ptr [r14 + rsi]
142131268  mov      byte ptr [rbx + 0x2a0], 1
14213126f  mov      dword ptr [rbx + 0x2a4], eax
142131275  mov      dword ptr [rbx + 0x2a8], ecx
14213127b  mov      dword ptr [rbx + 0x2ac], eax
142131281  mov      dword ptr [rbx + 0x2b0], ecx
142131287  mov      qword ptr [rbx + 0x2b4], r8
14213128e  mov      dword ptr [r11], edx
142131291  lea      rcx, [rbx + 0x298]
142131298  cmp      byte ptr [rcx + 8], r8b
14213129c  je       0x1421312ea
14213129e  mov      eax, dword ptr [r9]
1421312a1  cmp      dword ptr [r11], eax
1421312a4  jne      0x1421312ea
1421312a6  mov      rdx, rdi
1421312a9  call     0x142130df0
1421312ae  movd     xmm0, dword ptr [rbx + 0x2c0]
1421312b6  mov      r8d, 1
1421312bc  movd     xmm1, dword ptr [rbx + 0x2bc]
1421312c4  cvtdq2ps xmm0, xmm0
1421312c7  cvtdq2ps xmm1, xmm1
1421312ca  mulss    xmm0, dword ptr [rip + 0x12639aa]
1421312d2  mulss    xmm1, dword ptr [rip + 0x126399a]
1421312da  movss    dword ptr [rbx + 0x268], xmm0
1421312e2  movss    dword ptr [rbx + 0x260], xmm1
1421312ea  mov      eax, r8d
1421312ed  jmp      0x1421313a6
1421312f2  lea      r11, [rbx + 0x2f4]
1421312f9  cmp      eax, dword ptr [r11]
1421312fc  jne      0x1421313a4
142131302  cmp      ecx, 2
142131305  jne      0x1421311ce
14213130b  cmp      byte ptr [rbx + 0x2d0], r8b
142131312  je       0x14213139f
142131318  mov      byte ptr [rbx + 0x2d0], r8b
14213131f  mov      qword ptr [rbx + 0x2d4], r8
142131326  mov      qword ptr [rbx + 0x2dc], r8
14213132d  mov      dword ptr [r11], r8d
142131330  mov      r8d, 1
142131336  mov      eax, r8d
142131339  jmp      0x1421313a6
### FUNC 0x14213133b 0x14213139f len=100
14213133b  movss    xmm6, dword ptr [rip + 0x1263935]
142131343  mov      rdx, rdi
142131346  lea      rcx, [rbx + 0x2c8]
14213134d  call     0x142130df0
142131352  movd     xmm0, dword ptr [rbx + 0x2ec]
14213135a  mov      r8d, 1
142131360  movd     xmm1, dword ptr [rbx + 0x2f0]
142131368  cvtdq2ps xmm0, xmm0
14213136b  cvtdq2ps xmm1, xmm1
14213136e  mulss    xmm0, dword ptr [rip + 0x12638fa]
142131376  mulss    xmm1, xmm6
14213137a  addss    xmm0, dword ptr [rbx + 0x284]
142131382  movaps   xmm6, xmmword ptr [rsp + 0x20]
142131387  addss    xmm1, dword ptr [rbx + 0x288]
14213138f  movss    dword ptr [rbx + 0x284], xmm0
142131397  movss    dword ptr [rbx + 0x288], xmm1
### FUNC 0x14213139f 0x1421313bc len=29
14213139f  mov      eax, r8d
1421313a2  jmp      0x1421313a6
1421313a4  xor      eax, eax
1421313a6  mov      rbx, qword ptr [rsp + 0x40]
1421313ab  mov      rsi, qword ptr [rsp + 0x48]
1421313b0  mov      rdi, qword ptr [rsp + 0x50]
1421313b5  add      rsp, 0x30
1421313b9  pop      r14
1421313bb  ret      
### FUNC 0x1421313f0 0x142131572 len=386
1421313f0  mov      rax, rsp
1421313f3  mov      qword ptr [rax + 8], rbx
1421313f7  push     rdi
1421313f8  sub      rsp, 0x90
1421313ff  movaps   xmmword ptr [rax - 0x18], xmm6
142131403  xor      edi, edi
142131405  cmp      byte ptr [rip + 0x201b7cd], dil
14213140c  mov      rbx, rcx
14213140f  movaps   xmmword ptr [rax - 0x28], xmm7
142131413  movaps   xmmword ptr [rax - 0x38], xmm8
142131418  movaps   xmmword ptr [rax - 0x48], xmm9
14213141d  movaps   xmmword ptr [rax - 0x58], xmm10
142131422  movaps   xmmword ptr [rax - 0x68], xmm11
142131427  movaps   xmmword ptr [rax - 0x78], xmm12
14213142c  movaps   xmm12, xmm1
142131430  jne      0x14213143c
142131432  mov      dword ptr [rcx + 0x44], edi
142131435  mov      dword ptr [rcx + 0x48], 0x3f9c61aa
14213143c  movss    xmm10, dword ptr [rcx + 0x280]
142131445  mov      rax, qword ptr [rcx]
142131448  movaps   xmm9, xmm10
14213144c  mulss    xmm9, dword ptr [rcx + 0x28c]
142131455  mulss    xmm10, dword ptr [rcx + 0x290]
14213145e  mulss    xmm9, xmm12
142131463  mulss    xmm10, xmm12
142131468  addss    xmm9, dword ptr [rcx + 0x284]
142131471  addss    xmm10, dword ptr [rcx + 0x288]
14213147a  call     qword ptr [rax + 0x128]
142131480  movups   xmm3, xmmword ptr [rbx + 0x30]
142131484  mov      rcx, rbx
142131487  movups   xmm2, xmmword ptr [rbx + 0x20]
14213148b  movaps   xmm4, xmm0
14213148e  movss    xmm11, dword ptr [rbx + 0x268]
142131497  movaps   xmm0, xmm2
14213149a  movss    xmm6, dword ptr [rbx + 0x264]
1421314a2  movaps   xmm1, xmm3
1421314a5  mov      rax, qword ptr [rbx]
1421314a8  movaps   xmm7, xmm3
1421314ab  movss    xmm8, dword ptr [rbx + 0x270]
1421314b4  shufps   xmm0, xmm2, 0xd2
1421314b8  shufps   xmm7, xmm3, 0xd2
1421314bc  shufps   xmm1, xmm3, 0xc9
1421314c0  mulps    xmm1, xmm0
1421314c3  movss    xmm0, dword ptr [rbx + 0x260]
1421314cb  mulss    xmm10, xmm4
1421314d0  mulss    xmm9, xmm4
1421314d5  xorps    xmm10, xmmword ptr [rip + 0xe502c3]
1421314dd  shufps   xmm11, xmm11, 0
1421314e2  xorps    xmm9, xmmword ptr [rip + 0xe502b6]
1421314ea  mulps    xmm11, xmm2
1421314ee  shufps   xmm2, xmm2, 0xc9
1421314f2  mulps    xmm7, xmm2
1421314f5  movaps   xmm2, xmm10
1421314f9  shufps   xmm0, xmm0, 0
1421314fd  shufps   xmm6, xmm6, 0
142131501  mulps    xmm6, xmm3
142131504  subps    xmm7, xmm1
142131507  movaps   xmm1, xmm9
14213150b  mulps    xmm7, xmm0
14213150e  call     qword ptr [rax + 0x30]
142131511  lea      r11, [rsp + 0x90]
142131519  mulss    xmm8, xmm12
14213151e  mov      qword ptr [rbx + 0x284], rdi
142131525  movaps   xmm9, xmmword ptr [r11 - 0x40]
14213152a  addps    xmm11, xmm7
14213152e  movaps   xmm7, xmmword ptr [rsp + 0x70]
142131533  movaps   xmm10, xmmword ptr [r11 - 0x50]
142131538  movaps   xmm0, xmm8
14213153c  movaps   xmm8, xmmword ptr [r11 - 0x30]
142131541  movaps   xmm12, xmmword ptr [r11 - 0x70]
142131546  addps    xmm11, xmm6
14213154a  shufps   xmm0, xmm0, 0
14213154e  movaps   xmm6, xmmword ptr [r11 - 0x10]
142131553  mov      dword ptr [rbx + 0x40], edi
142131556  mulps    xmm11, xmm0
14213155a  addps    xmm11, xmmword ptr [rbx + 0x10]
14213155f  movups   xmmword ptr [rbx + 0x10], xmm11
142131564  mov      rbx, qword ptr [r11 + 0x10]
142131568  movaps   xmm11, xmmword ptr [r11 - 0x60]
14213156d  mov      rsp, r11
142131570  pop      rdi
142131571  ret      
### FUNC 0x142131580 0x142131679 len=249
142131580  mov      qword ptr [rsp + 8], rbx
142131585  mov      qword ptr [rsp + 0x10], rsi
14213158a  push     rdi
14213158b  sub      rsp, 0x20
14213158f  mov      rbx, rdx
142131592  call     0x141fd3a90
142131597  test     rax, rax
14213159a  je       0x142131667
1421315a0  mov      rax, qword ptr [rax + 0x28]
1421315a4  cmp      dword ptr [rax + 0xc8], 0
1421315ab  jne      0x142131655
1421315b1  mov      rcx, rbx
1421315b4  call     0x141fd3a90
1421315b9  mov      rdi, rax
1421315bc  test     rax, rax
1421315bf  je       0x142131667
1421315c5  mov      rcx, qword ptr [rax]
1421315c8  lea      rdx, [rip + 0x1e08e21]
1421315cf  mov      r8, qword ptr [rcx + 0x10]
1421315d3  mov      rcx, rax
1421315d6  call     r8
1421315d9  test     al, al
1421315db  je       0x142131667
1421315e1  mov      rcx, qword ptr [rdi + 0x38]
1421315e5  cmp      qword ptr [rdi + 0x40], 1
1421315ea  lea      rax, [rcx + 8]
1421315ee  cmovne   rax, rcx
1421315f2  cmp      dword ptr [rax], 0
1421315f5  jg       0x142131655
1421315f7  mov      rcx, qword ptr [rdi + 8]
1421315fb  cmp      qword ptr [rdi + 0x10], 1
142131600  lea      rax, [rcx + 8]
142131604  cmovne   rax, rcx
142131608  xor      ebx, ebx
14213160a  mov      esi, dword ptr [rax]
14213160c  test     esi, esi
14213160e  jle      0x142131655
142131610  cmp      qword ptr [rdi + 0x10], 1
142131615  movsxd   rax, ebx
142131618  lea      rcx, [rax + rax*2]
14213161c  mov      rax, qword ptr [rdi + 8]
142131620  lea      rcx, [rcx*8]
142131628  jne      0x14213162f
14213162a  add      rcx, qword ptr [rax]
14213162d  jmp      0x142131633
14213162f  add      rcx, qword ptr [rax + 8]
142131633  mov      rcx, qword ptr [rcx + 8]
142131637  test     rcx, rcx
14213163a  je       0x14213164f
14213163c  call     0x141fd3a90
142131641  test     rax, rax
142131644  je       0x142131667
142131646  test     dword ptr [rax + 0x68], 0x1000000
14213164d  jne      0x142131655
14213164f  inc      ebx
142131651  cmp      ebx, esi
142131653  jl       0x142131610
142131655  mov      al, 1
142131657  mov      rbx, qword ptr [rsp + 0x30]
14213165c  mov      rsi, qword ptr [rsp + 0x38]
142131661  add      rsp, 0x20
142131665  pop      rdi
142131666  ret      
142131667  mov      rbx, qword ptr [rsp + 0x30]
14213166c  xor      al, al
14213166e  mov      rsi, qword ptr [rsp + 0x38]
142131673  add      rsp, 0x20
142131677  pop      rdi
142131678  ret      
### FUNC 0x142131680 0x1421317a6 len=294
142131680  mov      qword ptr [rsp + 8], rbx
142131685  mov      qword ptr [rsp + 0x10], rbp
14213168a  mov      qword ptr [rsp + 0x18], rsi
14213168f  mov      qword ptr [rsp + 0x20], rdi
142131694  push     r14
142131696  sub      rsp, 0x20
14213169a  mov      r14, r8
14213169d  mov      rbx, rdx
1421316a0  call     0x141fd3a90
1421316a5  test     rax, rax
1421316a8  je       0x142131789
1421316ae  mov      rax, qword ptr [rax + 0x28]
1421316b2  cmp      dword ptr [rax + 0xc8], 0
1421316b9  jne      0x14213177e
1421316bf  mov      rcx, rbx
1421316c2  call     0x141fd3a90
1421316c7  mov      rdi, rax
1421316ca  test     rax, rax
1421316cd  je       0x142131789
1421316d3  mov      rcx, qword ptr [rax]
1421316d6  lea      rdx, [rip + 0x1e08d13]
1421316dd  mov      r8, qword ptr [rcx + 0x10]
1421316e1  mov      rcx, rax
1421316e4  call     r8
1421316e7  test     al, al
1421316e9  je       0x142131789
1421316ef  mov      rcx, qword ptr [rdi + 0x38]
1421316f3  cmp      qword ptr [rdi + 0x40], 1
1421316f8  lea      rax, [rcx + 8]
1421316fc  cmovne   rax, rcx
142131700  cmp      dword ptr [rax], 0
142131703  jg       0x14213177e
142131705  mov      dword ptr [r14], 2
14213170c  mov      rcx, qword ptr [rdi + 8]
142131710  cmp      qword ptr [rdi + 0x10], 1
142131715  lea      rax, [rcx + 8]
142131719  cmovne   rax, rcx
14213171d  movsxd   rcx, dword ptr [rax]
142131720  test     ecx, ecx
142131722  jle      0x14213177a
142131724  xor      ebx, ebx
142131726  mov      rbp, rcx
142131729  xor      esi, esi
14213172b  nop      dword ptr [rax + rax]
142131730  mov      rcx, qword ptr [rdi + 8]
142131734  cmp      qword ptr [rdi + 0x10], 1
142131739  lea      rax, [rcx + 8]
14213173d  cmovne   rcx, rax
142131741  mov      rax, qword ptr [rcx]
142131744  mov      rcx, qword ptr [rax + rsi + 8]
142131749  test     rcx, rcx
14213174c  je       0x14213176e
14213174e  call     0x141fd3a90
142131753  test     rax, rax
142131756  je       0x142131789
142131758  mov      eax, dword ptr [rax + 0x68]
14213175b  bt       eax, 0x18
14213175f  jb       0x14213177e
142131761  bt       eax, 0xf
142131765  jae      0x14213176e
142131767  mov      dword ptr [r14], 1
14213176e  inc      rbx
142131771  add      rsi, 0x18
142131775  cmp      rbx, rbp
142131778  jl       0x142131730
14213177a  mov      al, 1
14213177c  jmp      0x14213178b
14213177e  mov      dword ptr [r14], 0
142131785  mov      al, 1
142131787  jmp      0x14213178b
142131789  xor      al, al
14213178b  mov      rbx, qword ptr [rsp + 0x30]
142131790  mov      rbp, qword ptr [rsp + 0x38]
142131795  mov      rsi, qword ptr [rsp + 0x40]
14213179a  mov      rdi, qword ptr [rsp + 0x48]
14213179f  add      rsp, 0x20
1421317a3  pop      r14
1421317a5  ret      
### FUNC 0x1421317b0 0x1421318a4 len=244
1421317b0  mov      qword ptr [rsp + 8], rbx
1421317b5  mov      qword ptr [rsp + 0x10], rsi
1421317ba  push     rdi
1421317bb  sub      rsp, 0x20
1421317bf  mov      rbx, rdx
1421317c2  call     0x141fd3a90
1421317c7  mov      rcx, qword ptr [rax + 0x28]
1421317cb  cmp      dword ptr [rcx + 0xc8], 0
1421317d2  jne      0x142131892
1421317d8  mov      rcx, rbx
1421317db  call     0x141fd3a90
1421317e0  xor      ebx, ebx
1421317e2  mov      rdi, rax
1421317e5  test     rax, rax
1421317e8  je       0x142131802
1421317ea  mov      rcx, qword ptr [rax]
1421317ed  lea      rdx, [rip + 0x1e08bfc]
1421317f4  mov      r8, qword ptr [rcx + 0x10]
1421317f8  mov      rcx, rax
1421317fb  call     r8
1421317fe  test     al, al
142131800  jne      0x142131805
142131802  mov      rdi, rbx
142131805  mov      rcx, qword ptr [rdi + 0x38]
142131809  cmp      qword ptr [rdi + 0x40], 1
14213180e  lea      rax, [rcx + 8]
142131812  cmovne   rax, rcx
142131816  cmp      dword ptr [rax], ebx
142131818  jg       0x142131892
14213181a  mov      rcx, qword ptr [rdi + 8]
14213181e  cmp      qword ptr [rdi + 0x10], 1
142131823  lea      rax, [rcx + 8]
142131827  cmovne   rax, rcx
14213182b  mov      esi, dword ptr [rax]
14213182d  test     esi, esi
14213182f  jle      0x142131880
142131831  nop      dword ptr [rax]
142131835  nop      word ptr [rax + rax]
142131840  cmp      qword ptr [rdi + 0x10], 1
142131845  movsxd   rax, ebx
142131848  lea      rcx, [rax + rax*2]
14213184c  mov      rax, qword ptr [rdi + 8]
142131850  lea      rcx, [rcx*8]
142131858  jne      0x14213185f
14213185a  add      rcx, qword ptr [rax]
14213185d  jmp      0x142131863
14213185f  add      rcx, qword ptr [rax + 8]
142131863  mov      rcx, qword ptr [rcx + 8]
142131867  test     rcx, rcx
14213186a  je       0x14213187a
14213186c  call     0x141fd3a90
142131871  test     dword ptr [rax + 0x68], 0x1000000
142131878  jne      0x142131892
14213187a  inc      ebx
14213187c  cmp      ebx, esi
14213187e  jl       0x142131840
142131880  xor      al, al
142131882  mov      rbx, qword ptr [rsp + 0x30]
142131887  mov      rsi, qword ptr [rsp + 0x38]
14213188c  add      rsp, 0x20
142131890  pop      rdi
142131891  ret      
142131892  mov      rbx, qword ptr [rsp + 0x30]
142131897  mov      al, 1
142131899  mov      rsi, qword ptr [rsp + 0x38]
14213189e  add      rsp, 0x20
1421318a2  pop      rdi
1421318a3  ret      
### FUNC 0x1421318c0 0x14213192c len=108
1421318c0  push     rbx
1421318c2  sub      rsp, 0x50
1421318c6  movaps   xmmword ptr [rsp + 0x40], xmm6
1421318cb  mov      rbx, rcx
1421318ce  movaps   xmmword ptr [rsp + 0x30], xmm7
1421318d3  movaps   xmm6, xmm1
1421318d6  movaps   xmmword ptr [rsp + 0x20], xmm8
1421318dc  movaps   xmm7, xmm2
1421318df  movaps   xmm8, xmm3
1421318e3  call     0x14213e380
1421318e8  lea      rax, [rip + 0x1263479]
1421318ef  mov      qword ptr [rbx], rax
1421318f2  mov      eax, dword ptr [rsp + 0x80]
1421318f9  mov      dword ptr [rbx + 0x20], eax
1421318fc  mov      rax, rbx
1421318ff  movss    dword ptr [rbx + 0x10], xmm6
142131904  movaps   xmm6, xmmword ptr [rsp + 0x40]
142131909  movss    dword ptr [rbx + 0x14], xmm7
14213190e  movaps   xmm7, xmmword ptr [rsp + 0x30]
142131913  movss    dword ptr [rbx + 0x18], xmm8
142131919  movaps   xmm8, xmmword ptr [rsp + 0x20]
14213191f  mov      dword ptr [rbx + 0x1c], 0
142131926  add      rsp, 0x50
14213192a  pop      rbx
14213192b  ret      
### FUNC 0x142131930 0x142131964 len=52
142131930  mov      qword ptr [rsp + 8], rbx
142131935  push     rdi
142131936  sub      rsp, 0x20
14213193a  mov      ebx, edx
14213193c  mov      rdi, rcx
14213193f  call     0x14213e390
142131944  test     bl, 1
142131947  je       0x142131956
142131949  mov      edx, 0x30
14213194e  mov      rcx, rdi
142131951  call     0x141baff90
142131956  mov      rbx, qword ptr [rsp + 0x30]
14213195b  mov      rax, rdi
14213195e  add      rsp, 0x20
142131962  pop      rdi
142131963  ret      
### FUNC 0x142131970 0x142132754 len=3556
142131970  mov      qword ptr [rsp + 0x10], rbx
142131975  mov      qword ptr [rsp + 8], rcx
14213197a  push     rbp
14213197b  push     rsi
14213197c  push     rdi
14213197d  push     r12
14213197f  push     r13
142131981  push     r14
142131983  push     r15
142131985  lea      rbp, [rsp - 0x110]
14213198d  sub      rsp, 0x210
142131994  mov      rbx, qword ptr [r9 + 0x30]
142131998  mov      rdi, r9
14213199b  mov      r14, r8
14213199e  mov      r15, rdx
1421319a1  mov      r12, rcx
1421319a4  test     rbx, rbx
1421319a7  jne      0x1421319c4
1421319a9  mov      cl, 1
1421319ab  call     0x14054ce70
1421319b0  mov      rbx, rax
1421319b3  cmp      qword ptr [rax], 0
1421319b7  jne      0x1421319c1
1421319b9  mov      rcx, rax
1421319bc  call     0x141c48830
1421319c1  mov      rbx, qword ptr [rbx]
1421319c4  mov      r13, qword ptr [rdi + 0x18]
1421319c8  mov      eax, 0xffff
1421319cd  mov      rsi, qword ptr [rbp + 0x170]
1421319d4  movaps   xmmword ptr [rsp + 0x200], xmm6
1421319dc  movaps   xmmword ptr [rsp + 0x1f0], xmm7
1421319e4  test     dword ptr [r13 + 0x138], 0x4000
1421319ef  movaps   xmmword ptr [rsp + 0x1e0], xmm8
1421319f8  movaps   xmmword ptr [rsp + 0x1d0], xmm9
142131a01  movaps   xmmword ptr [rsp + 0x1c0], xmm10
142131a0a  movaps   xmmword ptr [rsp + 0x1b0], xmm11
142131a13  movaps   xmmword ptr [rsp + 0x1a0], xmm12
142131a1c  movaps   xmmword ptr [rsp + 0x190], xmm13
142131a25  movaps   xmmword ptr [rsp + 0x180], xmm14
142131a2e  movaps   xmmword ptr [rsp + 0x170], xmm15
142131a37  je       0x142131e38
142131a3d  cmp      word ptr [r13 + 0x146], ax
142131a45  je       0x142131e38
142131a4b  mov      rcx, rdi
142131a4e  call     0x1420b3430
142131a53  test     rax, rax
142131a56  jne      0x142131e27
142131a5c  movzx    edx, word ptr [r13 + 0x146]
142131a64  lea      r8, [rbp - 0x80]
142131a68  mov      r9, rsi
142131a6b  mov      qword ptr [rsp + 0x20], r14
142131a70  mov      rcx, rdi
142131a73  call     0x141ce8a70
142131a78  test     al, al
142131a7a  je       0x1421326df
142131a80  mov      r12, qword ptr [rdi + 0xe0]
142131a87  cmp      qword ptr [r12 + 0x298], 0
142131a90  movups   xmm12, xmmword ptr [r12 + 0xd0]
142131a99  movups   xmm15, xmmword ptr [r12 + 0xe0]
142131aa2  movups   xmm14, xmmword ptr [r12 + 0xf0]
142131aab  je       0x142131d2a
142131ab1  lea      rdx, [rsp + 0x40]
142131ab6  mov      rcx, r12
142131ab9  call     0x141ffab90
142131abe  movss    xmm10, dword ptr [rsp + 0x4c]
142131ac5  movaps   xmm1, xmm12
142131ac9  movss    xmm11, dword ptr [rsp + 0x40]
142131ad0  movaps   xmm2, xmm12
142131ad4  movss    xmm8, dword ptr [rsp + 0x44]
142131adb  movaps   xmm3, xmm11
142131adf  movss    xmm9, dword ptr [rsp + 0x48]
142131ae6  movaps   xmm7, xmm11
142131aea  movaps   xmm13, xmmword ptr [rip + 0x18e8efe]
142131af2  movaps   xmm6, xmm12
142131af6  shufps   xmm1, xmm12, 0xc9
142131afb  movaps   xmm5, xmm12
142131aff  shufps   xmm7, xmm7, 0xe1
142131b03  movaps   xmm4, xmm15
142131b07  mulps    xmm4, xmmword ptr [rsp + 0x50]
142131b0c  movss    xmm7, xmm8
142131b11  shufps   xmm7, xmm7, 0xc6
142131b15  movss    xmm7, xmm9
142131b1a  shufps   xmm3, xmm3, 0xe1
142131b1e  shufps   xmm11, xmm11, 0xe1
142131b23  movss    xmm3, xmm8
142131b28  shufps   xmm7, xmm7, 0x27
142131b2c  movss    xmm11, xmm8
142131b31  shufps   xmm2, xmm12, 0xd2
142131b36  movss    xmm7, xmm10
142131b3b  shufps   xmm7, xmm7, 0x39
142131b3f  movaps   xmmword ptr [rsp + 0x30], xmm7
142131b44  shufps   xmm3, xmm3, 0xc6
142131b48  shufps   xmm11, xmm11, 0xc6
142131b4d  movss    xmm3, xmm9
142131b52  shufps   xmm7, xmm7, 0xff
142131b56  movss    xmm11, xmm9
142131b5b  shufps   xmm3, xmm3, 0x27
142131b5f  shufps   xmm11, xmm11, 0x27
142131b64  movss    xmm3, xmm10
142131b69  shufps   xmm3, xmm3, 0x39
142131b6d  movss    xmm11, xmm10
142131b72  mulps    xmm5, xmm3
142131b75  movaps   xmm0, xmm3
142131b78  shufps   xmm0, xmm3, 0xd2
142131b7c  mulps    xmm1, xmm0
142131b7f  movaps   xmm0, xmm3
142131b82  shufps   xmm0, xmm3, 0xc9
142131b86  mulps    xmm2, xmm0
142131b89  shufps   xmm11, xmm11, 0x39
142131b8e  shufps   xmm6, xmm12, 0xff
142131b93  movaps   xmm0, xmm6
142131b96  movaps   xmmword ptr [rsp + 0x30], xmm3
142131b9b  subps    xmm2, xmm1
142131b9e  mulps    xmm0, xmm3
142131ba1  movaps   xmm1, xmm7
142131ba4  movaps   xmmword ptr [rsp + 0x30], xmm11
142131baa  mulps    xmm1, xmm12
142131bae  mulps    xmm7, xmm6
142131bb1  addps    xmm1, xmm0
142131bb4  movaps   xmm0, xmm5
142131bb7  shufps   xmm0, xmm5, 0
142131bbb  addps    xmm2, xmm1
142131bbe  movaps   xmm1, xmm5
142131bc1  shufps   xmm1, xmm5, 0x55
142131bc5  addps    xmm1, xmm0
142131bc8  shufps   xmm5, xmm5, 0xaa
142131bcc  movaps   xmm0, xmm14
142131bd0  shufps   xmm0, xmm14, 0xc9
142131bd5  andnps   xmm13, xmm2
142131bd9  movaps   xmm2, xmm11
142131bdd  shufps   xmm2, xmm11, 0xd2
142131be2  addps    xmm1, xmm5
142131be5  mulps    xmm0, xmm2
142131be8  shufps   xmm11, xmm11, 0xc9
142131bed  subps    xmm7, xmm1
142131bf0  movaps   xmm1, xmm14
142131bf4  shufps   xmm1, xmm14, 0xd2
142131bf9  mulps    xmm1, xmm11
142131bfd  andps    xmm7, xmmword ptr [rip + 0x18e8dec]
142131c04  orps     xmm13, xmm7
142131c08  subps    xmm1, xmm0
142131c0b  movaps   xmm0, xmm10
142131c0f  shufps   xmm0, xmm0, 0
142131c13  mulps    xmm0, xmm14
142131c17  addps    xmm1, xmm0
142131c1a  movaps   xmm0, xmm13
142131c1e  shufps   xmm0, xmm13, 0xaa
142131c23  mulss    xmm0, xmm0
142131c27  movaps   xmm8, xmm1
142131c2b  shufps   xmm8, xmm1, 0xd2
142131c30  shufps   xmm1, xmm1, 0xc9
142131c34  mulps    xmm1, xmm2
142131c37  movaps   xmm2, xmm13
142131c3b  mulps    xmm8, xmm11
142131c3f  shufps   xmm2, xmm13, 0xff
142131c44  mulss    xmm2, xmm2
142131c48  subps    xmm8, xmm1
142131c4c  movaps   xmm1, xmm13
142131c50  shufps   xmm1, xmm13, 0x55
142131c55  addss    xmm2, xmm0
142131c59  mulss    xmm1, xmm1
142131c5d  movaps   xmm0, xmm13
142131c61  mulps    xmm8, xmmword ptr [rip + 0x115b117]
142131c69  mulss    xmm0, xmm13
142131c6e  addps    xmm8, xmm14
142131c72  addss    xmm1, xmm0
142131c76  mulps    xmm8, xmmword ptr [rsp + 0x50]
142131c7c  addss    xmm2, xmm1
142131c80  addps    xmm8, xmmword ptr [rsp + 0x60]
142131c86  comiss   xmm2, dword ptr [rip + 0xe48e43]
142131c8d  jb       0x142131cc8
142131c8f  movaps   xmm12, xmmword ptr [rip + 0x1262fe9]
142131c97  movaps   xmm2, xmm13
142131c9b  mulps    xmm2, xmm13
142131c9f  haddps   xmm2, xmm2
142131ca3  haddps   xmm2, xmm2
142131ca7  rsqrtps  xmm1, xmm2
142131caa  movaps   xmm0, xmm1
142131cad  mulps    xmm0, xmm1
142131cb0  mulps    xmm1, xmmword ptr [rip + 0x1262fe9]
142131cb7  mulps    xmm0, xmm2
142131cba  subps    xmm12, xmm0
142131cbe  mulps    xmm12, xmm1
142131cc2  mulps    xmm12, xmm13
142131cc6  jmp      0x142131d0c
142131cc8  movss    xmm12, dword ptr [rip + 0x115b08f]
142131cd1  movss    xmm0, dword ptr [rip + 0x115b08b]
142131cd9  movss    xmm1, dword ptr [rip + 0x115b087]
142131ce1  movss    xmm2, dword ptr [rip + 0x115b083]
142131ce9  shufps   xmm12, xmm12, 0xe1
142131cee  movss    xmm12, xmm0
142131cf3  shufps   xmm12, xmm12, 0xc6
142131cf8  movss    xmm12, xmm1
142131cfd  shufps   xmm12, xmm12, 0x27
142131d02  movss    xmm12, xmm2
142131d07  shufps   xmm12, xmm12, 0x39
142131d0c  movabs   rax, 0x180000000
142131d16  test     qword ptr [r12 + 0x230], rax
142131d1e  je       0x142131d24
142131d20  movaps   xmm4, xmm15
142131d24  movaps   xmmword ptr [rbp - 0x50], xmm4
142131d28  jmp      0x142131d33
142131d2a  movaps   xmmword ptr [rbp - 0x50], xmm15
142131d2f  movaps   xmm8, xmm14
142131d33  mov      r12, qword ptr [rbp + 0x150]
142131d3a  lea      r8, [rbp - 0x80]
142131d3e  movaps   xmm6, xmm12
142131d42  movaps   xmmword ptr [rbp + 0x60], xmm8
142131d47  addps    xmm6, xmm12
142131d4b  movaps   xmm0, xmm12
142131d4f  shufps   xmm0, xmm12, 0x41
142131d54  lea      rdx, [rbp + 0x30]
142131d58  mov      r9d, dword ptr [r12 + 0x20]
142131d5d  mov      rcx, rdi
142131d60  movaps   xmm7, xmm6
142131d63  movaps   xmm5, xmm6
142131d66  shufps   xmm7, xmm6, 0xa5
142131d6a  mulps    xmm7, xmm0
142131d6d  movaps   xmm0, xmm12
142131d71  shufps   xmm0, xmm12, 0xfe
142131d76  shufps   xmm5, xmm6, 0x1a
142131d7a  mulps    xmm5, xmm0
142131d7d  movaps   xmm1, xmm7
142131d80  shufps   xmm6, xmm6, 0
142131d84  xorps    xmm1, xmmword ptr [rip + 0x18e8c85]
142131d8b  movaps   xmm4, xmm7
142131d8e  shufps   xmm12, xmm12, 0
142131d93  movaps   xmm0, xmm5
142131d96  mulps    xmm6, xmm12
142131d9a  xorps    xmm0, xmmword ptr [rip + 0x18e8c7f]
142131da1  subps    xmm1, xmm0
142131da4  movss    xmm0, dword ptr [rbp - 0x50]
142131da9  shufps   xmm0, xmm0, 0
142131dad  shufps   xmm4, xmm6, 0xd
142131db1  shufps   xmm4, xmm4, 0x18
142131db5  xorps    xmm4, xmmword ptr [rip + 0x18e8c64]
142131dbc  addps    xmm1, xmmword ptr [rip + 0x115affd]
142131dc3  mulps    xmm1, xmm0
142131dc6  movaps   xmm0, xmm5
142131dc9  shufps   xmm0, xmm5, 0x31
142131dcd  xorps    xmm0, xmmword ptr [rip + 0x18e8c5c]
142131dd4  subps    xmm4, xmm0
142131dd7  shufps   xmm5, xmm7, 0xe
142131ddb  xorps    xmm5, xmmword ptr [rip + 0x18e8c2e]
142131de2  movss    xmm0, dword ptr [rbp - 0x4c]
142131de7  shufps   xmm7, xmm6, 0xe
142131deb  xorps    xmm7, xmmword ptr [rip + 0x18e8c3e]
142131df2  addps    xmm4, xmmword ptr [rip + 0x115afd7]
142131df9  shufps   xmm0, xmm0, 0
142131dfd  subps    xmm7, xmm5
142131e00  movaps   xmmword ptr [rbp + 0x30], xmm1
142131e04  mulps    xmm4, xmm0
142131e07  addps    xmm7, xmmword ptr [rip + 0x115afd2]
142131e0e  movss    xmm0, dword ptr [rbp - 0x48]
142131e13  shufps   xmm0, xmm0, 0
142131e17  movaps   xmmword ptr [rbp + 0x40], xmm4
142131e1b  mulps    xmm7, xmm0
142131e1e  movaps   xmmword ptr [rbp + 0x50], xmm7
142131e22  call     0x1420b4e80
142131e27  mov      rcx, rdi
142131e2a  call     0x1420b3430
142131e2f  test     rax, rax
142131e32  je       0x1421326df
142131e38  movzx    edx, word ptr [r15]
142131e3c  lea      r8, [rbp - 0x70]
142131e40  mov      r9, rsi
142131e43  mov      qword ptr [rsp + 0x20], r14
142131e48  mov      rcx, rdi
142131e4b  call     0x141ce8a70
142131e50  test     al, al
142131e52  je       0x1421326df
142131e58  movzx    edx, word ptr [r15 + 2]
142131e5d  lea      r8, [rbp - 0x10]
142131e61  mov      r9, rsi
142131e64  mov      qword ptr [rsp + 0x20], r14
142131e69  mov      rcx, rdi
142131e6c  call     0x141ce8a70
142131e71  test     al, al
142131e73  je       0x1421326df
142131e79  movzx    edx, word ptr [r15 + 4]
142131e7e  lea      r8, [rbp - 0x20]
142131e82  mov      r9, rsi
142131e85  mov      qword ptr [rsp + 0x20], r14
142131e8a  mov      rcx, rdi
142131e8d  call     0x141ce8a70
142131e92  test     al, al
142131e94  je       0x1421326df
142131e9a  movzx    edx, word ptr [r15 + 6]
142131e9f  lea      r8, [rsp + 0x70]
142131ea4  mov      r9, rsi
142131ea7  mov      qword ptr [rsp + 0x20], r14
142131eac  mov      rcx, rdi
142131eaf  call     0x141ce8350
142131eb4  test     al, al
142131eb6  je       0x1421326df
142131ebc  movzx    edx, word ptr [r15 + 8]
142131ec1  lea      r8, [rbp + 0x168]
142131ec8  mov      r9, rsi
142131ecb  mov      qword ptr [rsp + 0x20], r14
142131ed0  mov      rcx, rdi
142131ed3  call     0x141ce8350
142131ed8  test     al, al
142131eda  je       0x1421326df
142131ee0  movss    xmm0, dword ptr [rbp + 0x168]
142131ee8  xorps    xmm4, xmm4
142131eeb  movaps   xmm5, xmmword ptr [rbp - 0x20]
142131eef  xorps    xmm11, xmm11
142131ef3  movups   xmm12, xmmword ptr [r12 + 0x10]
142131ef9  movaps   xmm6, xmmword ptr [rbp - 0x10]
142131efd  subps    xmm4, xmmword ptr [r12 + 0x10]
142131f03  mov      dword ptr [rsp + 0x3c], 0
142131f0b  movaps   xmm2, xmmword ptr [rsp + 0x30]
142131f10  movss    xmm2, xmm0
142131f14  shufps   xmm2, xmm2, 0xe1
142131f18  movss    xmm2, xmm0
142131f1c  shufps   xmm2, xmm2, 0xc6
142131f20  movss    xmm2, xmm0
142131f24  movss    xmm0, dword ptr [rsp + 0x70]
142131f2a  shufps   xmm2, xmm2, 0xc9
142131f2e  movaps   xmmword ptr [rsp + 0x30], xmm2
142131f33  subps    xmm5, xmm2
142131f36  addps    xmm2, xmmword ptr [rbp - 0x20]
142131f3a  mov      dword ptr [rsp + 0x3c], 0
142131f42  movaps   xmm3, xmmword ptr [rsp + 0x30]
142131f47  movss    xmm3, xmm0
142131f4b  comiss   xmm12, xmm5
142131f4f  shufps   xmm3, xmm3, 0xe1
142131f53  movss    xmm3, xmm0
142131f57  shufps   xmm3, xmm3, 0xc6
142131f5b  movss    xmm3, xmm0
142131f5f  shufps   xmm3, xmm3, 0xc9
142131f63  movaps   xmmword ptr [rsp + 0x30], xmm3
142131f68  subps    xmm6, xmm3
142131f6b  addps    xmm3, xmmword ptr [rbp - 0x10]
142131f6f  jb       0x1421326df
142131f75  comiss   xmm4, xmm2
142131f78  ja       0x1421326df
142131f7e  movaps   xmm8, xmm12
142131f82  movaps   xmm0, xmm5
142131f85  shufps   xmm8, xmm12, 0x55
142131f8a  shufps   xmm0, xmm5, 0x55
142131f8e  comiss   xmm8, xmm0
142131f92  jb       0x1421326df
142131f98  movaps   xmm1, xmm4
142131f9b  movaps   xmm0, xmm2
142131f9e  shufps   xmm1, xmm4, 0x55
142131fa2  shufps   xmm0, xmm2, 0x55
142131fa6  comiss   xmm1, xmm0
142131fa9  movaps   xmmword ptr [rbp], xmm1
142131fad  ja       0x1421326df
142131fb3  movaps   xmm1, xmm12
142131fb7  movaps   xmm0, xmm5
142131fba  shufps   xmm1, xmm12, 0xaa
142131fbf  shufps   xmm0, xmm5, 0xaa
142131fc3  comiss   xmm1, xmm0
142131fc6  movaps   xmmword ptr [rbp + 0x10], xmm1
142131fca  jb       0x1421326df
142131fd0  movaps   xmm1, xmm4
142131fd3  movaps   xmm0, xmm2
142131fd6  shufps   xmm1, xmm4, 0xaa
142131fda  shufps   xmm0, xmm2, 0xaa
142131fde  comiss   xmm1, xmm0
142131fe1  movaps   xmmword ptr [rbp + 0x20], xmm1
142131fe5  ja       0x1421326df
142131feb  movaps   xmm9, xmm12
142131fef  movaps   xmm10, xmm4
142131ff3  minps    xmm9, xmm2
142131ff7  movss    xmm2, dword ptr [rbp - 0x70]
142131ffc  comiss   xmm2, xmm11
142132000  maxps    xmm10, xmm5
142132004  movaps   xmm1, xmm9
142132008  movaps   xmmword ptr [rsp + 0x50], xmm9
14213200e  subps    xmm1, xmm10
142132012  movaps   xmmword ptr [rsp + 0x40], xmm10
142132018  movaps   xmmword ptr [rsp + 0x30], xmm1
14213201d  jbe      0x142132041
14213201f  movss    xmm5, dword ptr [rsp + 0x40]
142132025  movaps   xmm0, xmm1
142132028  mulss    xmm0, xmm2
14213202c  addss    xmm5, xmm0
142132030  movss    xmm10, xmm5
142132035  movaps   xmmword ptr [rbp - 0x30], xmm5
142132039  movaps   xmmword ptr [rsp + 0x40], xmm10
14213203f  jmp      0x142132046
142132041  movaps   xmmword ptr [rbp - 0x30], xmm10
142132046  jae      0x14213206d
142132048  movss    xmm7, dword ptr [rsp + 0x50]
14213204e  movaps   xmm9, xmmword ptr [rsp + 0x50]
142132054  mulss    xmm1, xmm2
142132058  addss    xmm7, xmm1
14213205c  movss    xmm9, xmm7
142132061  movaps   xmmword ptr [rbp - 0x80], xmm7
142132065  movaps   xmmword ptr [rsp + 0x50], xmm9
14213206b  jmp      0x142132072
14213206d  movaps   xmmword ptr [rbp - 0x80], xmm9
142132072  movss    xmm2, dword ptr [rbp - 0x6c]
142132077  comiss   xmm2, xmm11
14213207b  movss    xmm5, dword ptr [rsp + 0x34]
142132081  jbe      0x1421320b3
142132083  movss    xmm15, dword ptr [rsp + 0x44]
14213208a  movaps   xmm0, xmm5
14213208d  movaps   xmm10, xmmword ptr [rsp + 0x40]
142132093  shufps   xmm10, xmm10, 0xe1
142132098  mulss    xmm0, xmm2
14213209c  addss    xmm15, xmm0
1421320a1  movss    xmm10, xmm15
1421320a6  shufps   xmm10, xmm10, 0xe1
1421320ab  movaps   xmmword ptr [rsp + 0x40], xmm10
1421320b1  jmp      0x1421320bc
1421320b3  movaps   xmm15, xmm10
1421320b7  shufps   xmm15, xmm10, 0x55
1421320bc  jae      0x1421320eb
1421320be  movss    xmm13, dword ptr [rsp + 0x54]
1421320c5  movaps   xmm9, xmmword ptr [rsp + 0x50]
1421320cb  shufps   xmm9, xmm9, 0xe1
1421320d0  mulss    xmm5, xmm2
1421320d4  addss    xmm13, xmm5
1421320d9  movss    xmm9, xmm13
1421320de  shufps   xmm9, xmm9, 0xe1
1421320e3  movaps   xmmword ptr [rsp + 0x50], xmm9
1421320e9  jmp      0x1421320f4
1421320eb  movaps   xmm13, xmm9
1421320ef  shufps   xmm13, xmm9, 0x55
1421320f4  movss    xmm2, dword ptr [rbp - 0x68]
1421320f9  comiss   xmm2, xmm11
1421320fd  movss    xmm7, dword ptr [rsp + 0x38]
142132103  jbe      0x142132135
142132105  movss    xmm14, dword ptr [rsp + 0x48]
14213210c  movaps   xmm0, xmm7
14213210f  movaps   xmm10, xmmword ptr [rsp + 0x40]
142132115  shufps   xmm10, xmm10, 0xd2
14213211a  mulss    xmm0, xmm2
14213211e  addss    xmm14, xmm0
142132123  movss    xmm10, xmm14
142132128  shufps   xmm10, xmm10, 0xc9
14213212d  movaps   xmmword ptr [rsp + 0x40], xmm10
142132133  jmp      0x14213213e
142132135  movaps   xmm14, xmm10
142132139  shufps   xmm14, xmm10, 0xaa
14213213e  jae      0x14213216b
142132140  movss    xmm5, dword ptr [rsp + 0x58]
142132146  movaps   xmm9, xmmword ptr [rsp + 0x50]
14213214c  shufps   xmm9, xmm9, 0xd2
142132151  mulss    xmm7, xmm2
142132155  addss    xmm5, xmm7
142132159  movss    xmm9, xmm5
14213215e  shufps   xmm9, xmm9, 0xc9
142132163  movaps   xmmword ptr [rsp + 0x50], xmm9
142132169  jmp      0x142132174
14213216b  movaps   xmm5, xmm9
14213216f  shufps   xmm5, xmm9, 0xaa
142132174  movzx    eax, word ptr [rdi + 0x200]
14213217b  mov      ecx, 0xffff
142132180  cmp      ax, cx
142132183  je       0x1421325d6
142132189  mov      ecx, eax
14213218b  add      rcx, rdi
14213218e  je       0x1421325d6
142132194  movzx    eax, byte ptr [r15 + 0x22]
142132199  imul     rdi, rax, 0xd0
1421321a0  add      rdi, rcx
1421321a3  je       0x1421325d6
1421321a9  comiss   xmm12, xmm6
1421321ad  jb       0x1421325d6
1421321b3  comiss   xmm4, xmm3
1421321b6  ja       0x1421325d6
1421321bc  movaps   xmm0, xmm6
1421321bf  shufps   xmm0, xmm6, 0x55
1421321c3  comiss   xmm8, xmm0
1421321c7  jb       0x1421325d6
1421321cd  movaps   xmm1, xmmword ptr [rbp]
1421321d1  movaps   xmm0, xmm3
1421321d4  shufps   xmm0, xmm3, 0x55
1421321d8  comiss   xmm1, xmm0
1421321db  ja       0x1421325d6
1421321e1  movaps   xmm1, xmmword ptr [rbp + 0x10]
1421321e5  movaps   xmm0, xmm6
1421321e8  shufps   xmm0, xmm6, 0xaa
1421321ec  comiss   xmm1, xmm0
1421321ef  jb       0x1421325d6
1421321f5  movaps   xmm1, xmmword ptr [rbp + 0x20]
1421321f9  movaps   xmm0, xmm3
1421321fc  shufps   xmm0, xmm3, 0xaa
142132200  comiss   xmm1, xmm0
142132203  ja       0x1421325d6
142132209  minps    xmm12, xmm3
14213220d  maxps    xmm4, xmm6
142132210  movaps   xmm2, xmm12
142132214  subps    xmm2, xmm4
142132217  movaps   xmm0, xmm2
14213221a  movaps   xmm1, xmm2
14213221d  shufps   xmm0, xmm2, 0x55
142132221  mulss    xmm1, xmm0
142132225  shufps   xmm2, xmm2, 0xaa
142132229  mulss    xmm1, xmm2
14213222d  comiss   xmm1, dword ptr [rip + 0xe58320]
142132234  jbe      0x1421325d6
14213223a  mov      eax, dword ptr [rip + 0x200e598]
142132240  mov      rcx, qword ptr [rbp + 0x188]
142132247  cmp      qword ptr [rdi], rax
14213224a  je       0x1421324da
142132250  movss    xmm0, dword ptr [rbp - 0x30]
142132255  xorps    xmm2, xmm2
142132258  movss    xmm3, dword ptr [rbp - 0x80]
14213225d  movss    xmm2, xmm4
142132261  movups   xmmword ptr [rdi + 0x10], xmm10
142132266  movaps   xmm8, xmm0
14213226a  movups   xmmword ptr [rdi + 0x20], xmm9
14213226f  minss    xmm0, xmm2
142132273  movups   xmmword ptr [rdi + 0x30], xmm10
142132278  movaps   xmm7, xmm3
14213227b  movups   xmmword ptr [rdi + 0x40], xmm9
142132280  minss    xmm7, xmm2
142132284  movups   xmmword ptr [rdi + 0x50], xmm10
142132289  xorps    xmm2, xmm2
14213228c  movups   xmmword ptr [rdi + 0x60], xmm9
142132291  xorps    xmm1, xmm1
142132294  movups   xmmword ptr [rdi + 0x70], xmm10
142132299  movss    xmm1, xmm12
14213229e  movups   xmmword ptr [rdi + 0x80], xmm9
1421322a6  maxss    xmm3, xmm1
1421322aa  movups   xmmword ptr [rdi + 0x90], xmm10
1421322b2  maxss    xmm8, xmm1
1421322b7  movups   xmmword ptr [rdi + 0xa0], xmm9
1421322bf  xorps    xmm6, xmm6
1421322c2  movups   xmmword ptr [rdi + 0xb0], xmm10
1421322ca  movss    xmm6, xmm14
1421322cf  movups   xmmword ptr [rdi + 0xc0], xmm9
1421322d7  xorps    xmm1, xmm1
1421322da  movss    dword ptr [rdi + 0x10], xmm0
1421322df  movaps   xmm0, xmm4
1421322e2  shufps   xmm0, xmm4, 0xaa
1421322e6  movss    xmm2, xmm0
1421322ea  movss    dword ptr [rdi + 0x40], xmm3
1421322ef  xorps    xmm3, xmm3
1421322f2  shufps   xmm4, xmm4, 0x55
1421322f6  movss    xmm3, xmm5
1421322fa  movss    dword ptr [rdi + 0x20], xmm7
1421322ff  movaps   xmm5, xmm3
142132302  movss    dword ptr [rdi + 0x30], xmm8
142132308  minss    xmm5, xmm2
14213230c  movss    dword ptr [rdi + 0x50], xmm7
142132311  movaps   xmm0, xmm6
142132314  movss    dword ptr [rdi + 0x60], xmm8
14213231a  minss    xmm0, xmm2
14213231e  movss    dword ptr [rdi + 0x70], xmm7
142132323  xorps    xmm2, xmm2
142132326  movss    dword ptr [rdi + 0x80], xmm8
14213232f  movss    dword ptr [rdi + 0x90], xmm7
142132337  movss    dword ptr [rdi + 0x68], xmm5
14213233c  movss    dword ptr [rdi + 0xa0], xmm8
142132345  movss    dword ptr [rdi + 0x58], xmm0
14213234a  movaps   xmm0, xmm12
14213234e  shufps   xmm0, xmm12, 0xaa
142132353  movss    xmm2, xmm0
142132357  shufps   xmm12, xmm12, 0x55
14213235c  maxss    xmm3, xmm2
142132360  movss    dword ptr [rdi + 0x98], xmm5
142132368  maxss    xmm6, xmm2
14213236c  movss    dword ptr [rdi + 0xb0], xmm7
142132374  movss    xmm1, xmm12
142132379  movss    dword ptr [rdi + 0xc0], xmm8
142132382  xorps    xmm2, xmm2
142132385  movss    dword ptr [rdi + 0xb8], xmm5
14213238d  movss    xmm2, xmm4
142132391  xorps    xmm4, xmm4
142132394  movss    dword ptr [rdi + 0x88], xmm3
14213239c  movss    xmm4, xmm15
1421323a1  movaps   xmm0, xmm4
1421323a4  movss    dword ptr [rdi + 0x78], xmm6
1421323a9  minss    xmm0, xmm2
1421323ad  movss    dword ptr [rdi + 0xa8], xmm6
1421323b5  xorps    xmm3, xmm3
1421323b8  movss    dword ptr [rdi + 0xc8], xmm6
1421323c0  movss    xmm3, xmm13
1421323c5  maxss    xmm4, xmm1
1421323c9  movss    dword ptr [rdi + 0x94], xmm0
1421323d1  movaps   xmm0, xmm3
1421323d4  minss    xmm0, xmm2
1421323d8  movss    dword ptr [rdi + 0xb4], xmm4
1421323e0  maxss    xmm3, xmm1
1421323e4  movss    dword ptr [rdi + 0xa4], xmm0
1421323ec  movss    dword ptr [rdi + 0xc4], xmm3
1421323f4  mov      eax, dword ptr [rip + 0x200e3de]
1421323fa  mov      qword ptr [rdi], rax
1421323fd  movups   xmm0, xmmword ptr [rdi + 0x20]
142132401  subps    xmm0, xmmword ptr [rdi + 0x10]
142132405  movaps   xmm1, xmm0
142132408  shufps   xmm1, xmm0, 0x55
14213240c  mulss    xmm1, xmm0
142132410  shufps   xmm0, xmm0, 0xaa
142132414  mulss    xmm1, xmm0
142132418  movss    dword ptr [rcx], xmm1
14213241c  movups   xmm0, xmmword ptr [rdi + 0x40]
142132420  subps    xmm0, xmmword ptr [rdi + 0x30]
142132424  movaps   xmm2, xmm0
142132427  shufps   xmm2, xmm0, 0x55
14213242b  mulss    xmm2, xmm0
14213242f  shufps   xmm0, xmm0, 0xaa
142132433  mulss    xmm2, xmm0
142132437  addss    xmm2, xmm1
14213243b  movss    dword ptr [rcx], xmm2
14213243f  movups   xmm0, xmmword ptr [rdi + 0x60]
142132443  subps    xmm0, xmmword ptr [rdi + 0x50]
142132447  movaps   xmm1, xmm0
14213244a  shufps   xmm1, xmm0, 0x55
14213244e  mulss    xmm1, xmm0
142132452  shufps   xmm0, xmm0, 0xaa
142132456  mulss    xmm1, xmm0
14213245a  addss    xmm1, xmm2
14213245e  movss    dword ptr [rcx], xmm1
142132462  movups   xmm0, xmmword ptr [rdi + 0x80]
142132469  subps    xmm0, xmmword ptr [rdi + 0x70]
14213246d  movaps   xmm2, xmm0
142132470  shufps   xmm2, xmm0, 0x55
142132474  mulss    xmm2, xmm0
142132478  shufps   xmm0, xmm0, 0xaa
14213247c  mulss    xmm2, xmm0
142132480  addss    xmm2, xmm1
142132484  movss    dword ptr [rcx], xmm2
142132488  movups   xmm0, xmmword ptr [rdi + 0xa0]
14213248f  subps    xmm0, xmmword ptr [rdi + 0x90]
142132496  movaps   xmm3, xmm0
142132499  shufps   xmm3, xmm0, 0x55
14213249d  mulss    xmm3, xmm0
1421324a1  shufps   xmm0, xmm0, 0xaa
1421324a5  mulss    xmm3, xmm0
1421324a9  addss    xmm3, xmm2
1421324ad  movss    dword ptr [rcx], xmm3
1421324b1  movups   xmm1, xmmword ptr [rdi + 0xc0]
1421324b8  subps    xmm1, xmmword ptr [rdi + 0xb0]
1421324bf  movaps   xmm0, xmm1
1421324c2  shufps   xmm0, xmm1, 0x55
1421324c6  mulss    xmm0, xmm1
1421324ca  shufps   xmm1, xmm1, 0xaa
1421324ce  mulss    xmm0, xmm1
1421324d2  addss    xmm0, xmm3
1421324d6  movss    dword ptr [rcx], xmm0
1421324da  movss    xmm2, dword ptr [rcx]
1421324de  xorps    xmm1, xmm1
1421324e1  mov      rcx, rbx
1421324e4  call     0x142132760
1421324e9  xor      edx, edx
1421324eb  lea      rsi, [rdi + 0x10]
1421324ef  mov      ecx, edx
1421324f1  movaps   xmm3, xmm0
1421324f4  mov      rax, rsi
1421324f7  nop      word ptr [rax + rax]
142132500  movups   xmm2, xmmword ptr [rax + 0x10]
142132504  subps    xmm2, xmmword ptr [rax]
142132507  movaps   xmm0, xmm2
14213250a  movaps   xmm1, xmm2
14213250d  shufps   xmm0, xmm2, 0x55
142132511  mulss    xmm1, xmm0
142132515  shufps   xmm2, xmm2, 0xaa
142132519  mulss    xmm1, xmm2
14213251d  addss    xmm11, xmm1
142132522  comiss   xmm3, xmm11
142132526  jb       0x142132539
142132528  inc      edx
14213252a  inc      rcx
14213252d  add      rax, 0x20
142132531  cmp      rcx, 6
142132535  jl       0x142132500
142132537  jmp      0x142132547
142132539  movsxd   rsi, edx
14213253c  shl      rsi, 5
142132540  add      rsi, 0x10
142132544  add      rsi, rdi
142132547  movups   xmm8, xmmword ptr [rsi + 0x10]
14213254c  mov      rcx, rbx
14213254f  subps    xmm8, xmmword ptr [rsi]
142132553  movss    xmm7, dword ptr [rip + 0xe48589]
14213255b  movss    xmm6, dword ptr [rip + 0xe52bd5]
142132563  movaps   xmm2, xmm7
142132566  movdqa   xmm11, xmmword ptr [rip + 0xe51f71]
14213256f  movaps   xmm1, xmm6
142132572  mulps    xmm8, xmm11
142132576  call     0x142132760
14213257b  mov      rdi, qword ptr [rbp + 0x178]
142132582  movaps   xmm2, xmm7
142132585  mulss    xmm0, xmm8
14213258a  movaps   xmm1, xmm6
14213258d  mov      rcx, rbx
142132590  movss    dword ptr [rdi], xmm0
142132594  call     0x142132760
142132599  movaps   xmm3, xmm8
14213259d  movaps   xmm2, xmm7
1421325a0  shufps   xmm3, xmm8, 0x55
1421325a5  movaps   xmm1, xmm6
1421325a8  mulss    xmm0, xmm3
1421325ac  mov      rcx, rbx
1421325af  movss    dword ptr [rdi + 4], xmm0
1421325b4  call     0x142132760
1421325b9  shufps   xmm8, xmm8, 0xaa
1421325be  mulss    xmm0, xmm8
1421325c3  movss    dword ptr [rdi + 8], xmm0
1421325c8  movups   xmm9, xmmword ptr [rsi]
1421325cc  addps    xmm9, xmmword ptr [rsi + 0x10]
1421325d1  jmp      0x14213267f
1421325d6  mov      rax, qword ptr [rbp + 0x188]
1421325dd  movaps   xmm2, xmm9
1421325e1  movdqa   xmm11, xmmword ptr [rip + 0xe51ef6]
1421325ea  subps    xmm2, xmm10
1421325ee  movss    xmm7, dword ptr [rip + 0xe484ee]
1421325f6  movaps   xmm8, xmm11
1421325fa  movss    xmm6, dword ptr [rip + 0xe52b36]
142132602  mov      rcx, rbx
142132605  movaps   xmm1, xmm2
142132608  mulps    xmm8, xmm2
14213260c  shufps   xmm1, xmm2, 0x55
142132610  movaps   xmm0, xmm2
142132613  mulss    xmm1, xmm2
142132617  shufps   xmm0, xmm2, 0xaa
14213261b  movaps   xmm2, xmm7
14213261e  mulss    xmm1, xmm0
142132622  movss    dword ptr [rax], xmm1
142132626  movaps   xmm1, xmm6
142132629  call     0x142132760
14213262e  mov      rdi, qword ptr [rbp + 0x178]
142132635  movaps   xmm2, xmm7
142132638  mulss    xmm0, xmm8
14213263d  movaps   xmm1, xmm6
142132640  mov      rcx, rbx
142132643  movss    dword ptr [rdi], xmm0
142132647  call     0x142132760
14213264c  movaps   xmm3, xmm8
142132650  movaps   xmm2, xmm7
142132653  shufps   xmm3, xmm8, 0x55
142132658  movaps   xmm1, xmm6
14213265b  mulss    xmm0, xmm3
14213265f  mov      rcx, rbx
142132662  movss    dword ptr [rdi + 4], xmm0
142132667  call     0x142132760
14213266c  shufps   xmm8, xmm8, 0xaa
142132671  addps    xmm9, xmm10
142132675  mulss    xmm0, xmm8
14213267a  movss    dword ptr [rdi + 8], xmm0
14213267f  mulps    xmm11, xmm9
142132683  addps    xmm11, xmmword ptr [rdi]
142132687  movups   xmmword ptr [rdi], xmm11
14213268b  cmp      dword ptr [rbx + 0x18], 0
14213268f  jne      0x14213269a
142132691  mov      rax, qword ptr [rbx]
142132694  mov      rcx, rbx
142132697  call     qword ptr [rax + 0x20]
14213269a  movsxd   rcx, dword ptr [rbx + 0x18]
14213269e  lea      eax, [rcx - 1]
1421326a1  mov      dword ptr [rbx + 0x18], eax
1421326a4  mov      rax, qword ptr [rbx + 0x10]
1421326a8  mov      r8d, dword ptr [rax + rcx*4 - 4]
1421326ad  mov      eax, 0xaaaaaaab
1421326b2  mul      r8d
1421326b5  lea      rcx, [rip + 0x12626d4]
1421326bc  shr      edx, 2
1421326bf  lea      eax, [rdx + rdx*2]
1421326c2  add      eax, eax
1421326c4  sub      r8d, eax
1421326c7  mov      eax, r8d
1421326ca  add      rax, rax
1421326cd  movups   xmm0, xmmword ptr [rcx + rax*8]
1421326d1  mov      rax, qword ptr [rbp + 0x180]
1421326d8  movups   xmmword ptr [rax], xmm0
1421326db  mov      al, 1
1421326dd  jmp      0x1421326e1
1421326df  xor      al, al
1421326e1  movaps   xmm15, xmmword ptr [rsp + 0x170]
1421326ea  movaps   xmm14, xmmword ptr [rsp + 0x180]
1421326f3  movaps   xmm13, xmmword ptr [rsp + 0x190]
1421326fc  movaps   xmm12, xmmword ptr [rsp + 0x1a0]
142132705  movaps   xmm11, xmmword ptr [rsp + 0x1b0]
14213270e  movaps   xmm10, xmmword ptr [rsp + 0x1c0]
142132717  movaps   xmm9, xmmword ptr [rsp + 0x1d0]
142132720  movaps   xmm8, xmmword ptr [rsp + 0x1e0]
142132729  movaps   xmm7, xmmword ptr [rsp + 0x1f0]
142132731  movaps   xmm6, xmmword ptr [rsp + 0x200]
142132739  mov      rbx, qword ptr [rsp + 0x258]
142132741  add      rsp, 0x210
142132748  pop      r15
14213274a  pop      r14
14213274c  pop      r13
14213274e  pop      r12
142132750  pop      rdi
142132751  pop      rsi
142132752  pop      rbp
142132753  ret      
### FUNC 0x142132760 0x1421327c3 len=99
142132760  push     rbx
142132762  sub      rsp, 0x40
142132766  cmp      dword ptr [rcx + 0x18], 0
14213276a  mov      rbx, rcx
14213276d  movaps   xmmword ptr [rsp + 0x30], xmm6
142132772  movaps   xmm6, xmm2
142132775  movaps   xmmword ptr [rsp + 0x20], xmm7
14213277a  movaps   xmm7, xmm1
14213277d  jne      0x142132785
14213277f  mov      rax, qword ptr [rcx]
142132782  call     qword ptr [rax + 0x20]
142132785  movsxd   rdx, dword ptr [rbx + 0x18]
142132789  subss    xmm6, xmm7
14213278d  xorps    xmm0, xmm0
142132790  lea      eax, [rdx - 1]
142132793  mov      dword ptr [rbx + 0x18], eax
142132796  mov      rax, qword ptr [rbx + 0x10]
14213279a  mov      ecx, dword ptr [rax + rdx*4 - 4]
14213279e  cvtsi2ss xmm0, rcx
1421327a3  mulss    xmm0, xmm6
1421327a7  movaps   xmm6, xmmword ptr [rsp + 0x30]
1421327ac  mulss    xmm0, dword ptr [rip + 0xe519b4]
1421327b4  addss    xmm0, xmm7
1421327b8  movaps   xmm7, xmmword ptr [rsp + 0x20]
1421327bd  add      rsp, 0x40
1421327c1  pop      rbx
1421327c2  ret      
### FUNC 0x142132810 0x142132818 len=8
142132810  push     rdi
142132812  push     r14
142132814  sub      rsp, 0x28
### FUNC 0x142132818 0x142132837 len=31
142132818  mov      qword ptr [rsp + 0x48], rsi
14213281d  lea      rax, [rip + 0x125f934]
142132824  movsxd   rsi, dword ptr [rcx + 0x20]
142132828  mov      r14, rcx
14213282b  mov      qword ptr [rcx], rax
14213282e  test     rsi, rsi
142132831  jle      0x1421328b5
### FUNC 0x142132837 0x1421328b5 len=126
142132837  mov      qword ptr [rsp + 0x40], rbx
14213283c  xor      ebx, ebx
14213283e  mov      qword ptr [rsp + 0x50], r12
142132843  movabs   r12, 0x8ef3269b22f53799
14213284d  mov      qword ptr [rsp + 0x58], r13
142132852  movabs   r13, 0x46171403da6ebcf7
14213285c  mov      qword ptr [rsp + 0x20], r15
142132861  movabs   r15, 0x72184667dd2c7821
14213286b  nop      dword ptr [rax + rax]
142132870  mov      rcx, qword ptr [r14 + 0x18]
142132874  mov      ecx, dword ptr [rcx + rbx*8]
142132877  call     0x141c524c0
14213287c  test     rax, rax
14213287f  je       0x142132899
142132881  mov      rcx, qword ptr [rax + 0x28]
142132885  xor      r8d, r8d
142132888  sub      rcx, r15
14213288b  mov      rdx, rax
14213288e  xor      rcx, r12
142132891  sub      rcx, r13
142132894  call     0x141c533a0
142132899  inc      rbx
14213289c  cmp      rbx, rsi
14213289f  jl       0x142132870
1421328a1  mov      r15, qword ptr [rsp + 0x20]
1421328a6  mov      r13, qword ptr [rsp + 0x58]
1421328ab  mov      r12, qword ptr [rsp + 0x50]
1421328b0  mov      rbx, qword ptr [rsp + 0x40]
### FUNC 0x1421328b5 0x1421328c3 len=14
1421328b5  mov      rdx, qword ptr [r14 + 0x18]
1421328b9  mov      rsi, qword ptr [rsp + 0x48]
1421328be  test     rdx, rdx
1421328c1  je       0x1421328e6
### FUNC 0x1421328c3 0x142132900 len=61
1421328c3  cmp      dword ptr [r14 + 0x24], 0
1421328c8  jl       0x1421328e6
1421328ca  lea      rcx, [rip + 0x18cf447]
1421328d1  call     0x140578190
1421328d6  and      dword ptr [r14 + 0x24], 0x80000000
1421328de  mov      qword ptr [r14 + 0x18], 0
1421328e6  lea      rax, [rip + 0xe510eb]
1421328ed  mov      dword ptr [r14 + 0x20], 0
1421328f5  mov      qword ptr [r14], rax
1421328f8  add      rsp, 0x28
1421328fc  pop      r14
1421328fe  pop      rdi
1421328ff  ret      
### FUNC 0x142132900 0x14213292b len=43
142132900  push     rbx
142132902  sub      rsp, 0x30
142132906  movaps   xmmword ptr [rsp + 0x20], xmm6
14213290b  add      rcx, 0x18
14213290f  movaps   xmm6, xmm2
142132912  mov      ebx, edx
142132914  call     0x1405e1870
142132919  movss    dword ptr [rax + 4], xmm6
14213291e  movaps   xmm6, xmmword ptr [rsp + 0x20]
142132923  mov      dword ptr [rax], ebx
142132925  add      rsp, 0x30
142132929  pop      rbx
14213292a  ret      
### FUNC 0x142132930 0x142132952 len=34
142132930  push     rbx
142132932  push     rsi
142132933  push     rdi
142132934  sub      rsp, 0x30
142132938  mov      esi, dword ptr [rcx + 0x20]
14213293b  mov      rbx, rcx
14213293e  sub      esi, 1
142132941  movaps   xmmword ptr [rsp + 0x20], xmm6
142132946  movsxd   rdi, esi
142132949  movaps   xmm6, xmm1
14213294c  js       0x1421329fb
### FUNC 0x142132952 0x1421329fb len=169
142132952  mov      qword ptr [rsp + 0x50], rbp
142132957  lea      rbp, [rdi*8]
14213295f  mov      qword ptr [rsp + 0x58], r12
142132964  movabs   r12, 0x46171403da6ebcf7
14213296e  mov      qword ptr [rsp + 0x60], r14
142132973  movabs   r14, 0x72184667dd2c7821
14213297d  mov      qword ptr [rsp + 0x68], r15
142132982  movabs   r15, 0x8ef3269b22f53799
14213298c  nop      dword ptr [rax]
142132990  mov      rcx, qword ptr [rbx + 0x18]
142132994  comiss   xmm6, dword ptr [rcx + rbp + 4]
142132999  jb       0x1421329db
14213299b  mov      ecx, dword ptr [rcx + rdi*8]
14213299e  call     0x141c524c0
1421329a3  test     rax, rax
1421329a6  je       0x1421329c0
1421329a8  mov      rcx, qword ptr [rax + 0x28]
1421329ac  xor      r8d, r8d
1421329af  sub      rcx, r14
1421329b2  mov      rdx, rax
1421329b5  xor      rcx, r15
1421329b8  sub      rcx, r12
1421329bb  call     0x141c533a0
1421329c0  movsxd   rcx, dword ptr [rbx + 0x20]
1421329c4  lea      eax, [rcx - 1]
1421329c7  cmp      esi, eax
1421329c9  je       0x1421329d8
1421329cb  mov      rdx, qword ptr [rbx + 0x18]
1421329cf  mov      rcx, qword ptr [rdx + rcx*8 - 8]
1421329d4  mov      qword ptr [rdx + rdi*8], rcx
1421329d8  dec      dword ptr [rbx + 0x20]
1421329db  dec      esi
1421329dd  lea      rbp, [rbp - 8]
1421329e1  sub      rdi, 1
1421329e5  jns      0x142132990
1421329e7  mov      r15, qword ptr [rsp + 0x68]
1421329ec  mov      r14, qword ptr [rsp + 0x60]
1421329f1  mov      r12, qword ptr [rsp + 0x58]
1421329f6  mov      rbp, qword ptr [rsp + 0x50]
### FUNC 0x1421329fb 0x142132a08 len=13
1421329fb  movaps   xmm6, xmmword ptr [rsp + 0x20]
142132a00  add      rsp, 0x30
142132a04  pop      rdi
142132a05  pop      rsi
142132a06  pop      rbx
142132a07  ret      
### FUNC 0x142132a10 0x142132a2f len=31
142132a10  push     rsi
142132a12  push     rdi
142132a13  sub      rsp, 0x38
142132a17  movsxd   rsi, dword ptr [rcx + 0x20]
142132a1b  mov      rdi, rcx
142132a1e  movaps   xmmword ptr [rsp + 0x20], xmm6
142132a23  movaps   xmm6, xmm1
142132a26  test     rsi, rsi
142132a29  jle      0x142132ad5
### FUNC 0x142132a2f 0x142132ad5 len=166
142132a2f  mov      qword ptr [rsp + 0x50], rbx
142132a34  xor      ebx, ebx
142132a36  mov      qword ptr [rsp + 0x58], rbp
142132a3b  movabs   rbp, 0x72184667dd2c7821
142132a45  mov      qword ptr [rsp + 0x60], r14
142132a4a  movabs   r14, 0x8ef3269b22f53799
142132a54  mov      qword ptr [rsp + 0x30], r15
142132a59  movabs   r15, 0x46171403da6ebcf7
142132a63  mov      rcx, qword ptr [rdi + 0x18]
142132a67  mov      ecx, dword ptr [rcx + rbx*8]
142132a6a  call     0x141c524c0
142132a6f  test     rax, rax
142132a72  je       0x142132aa6
142132a74  mov      rcx, qword ptr [rdi + 0x18]
142132a78  mov      rdx, rax
142132a7b  movss    xmm2, dword ptr [rcx + rbx*8 + 4]
142132a81  mov      rcx, qword ptr [rax + 0x28]
142132a85  sub      rcx, rbp
142132a88  xor      rcx, r14
142132a8b  sub      rcx, r15
142132a8e  comiss   xmm2, xmm6
142132a91  ja       0x142132a9d
142132a93  xor      r8d, r8d
142132a96  call     0x141c533a0
142132a9b  jmp      0x142132aa6
142132a9d  subss    xmm2, xmm6
142132aa1  call     0x141c532d0
142132aa6  inc      rbx
142132aa9  cmp      rbx, rsi
142132aac  jl       0x142132a63
142132aae  mov      r15, qword ptr [rsp + 0x30]
142132ab3  mov      r14, qword ptr [rsp + 0x60]
142132ab8  mov      rbp, qword ptr [rsp + 0x58]
142132abd  mov      rbx, qword ptr [rsp + 0x50]
142132ac2  mov      dword ptr [rdi + 0x20], 0
142132ac9  movaps   xmm6, xmmword ptr [rsp + 0x20]
142132ace  add      rsp, 0x38
142132ad2  pop      rdi
142132ad3  pop      rsi
142132ad4  ret      
### FUNC 0x142132ad5 0x142132ae8 len=19
142132ad5  movaps   xmm6, xmmword ptr [rsp + 0x20]
142132ada  mov      dword ptr [rcx + 0x20], 0
142132ae1  add      rsp, 0x38
142132ae5  pop      rdi
142132ae6  pop      rsi
142132ae7  ret      
### FUNC 0x142132b00 0x142132bca len=202
142132b00  mov      qword ptr [rsp + 8], rbx
142132b05  mov      qword ptr [rsp + 0x10], rsi
142132b0a  push     rdi
142132b0b  sub      rsp, 0x50
142132b0f  mov      eax, 0xf7ff
142132b14  mov      rdi, r8
142132b17  and      word ptr [rdx + 0x28], ax
142132b1b  mov      rbx, rcx
142132b1e  dec      byte ptr [rcx]
142132b20  cmp      byte ptr [rip + 0x196f044], 0
142132b27  movzx    esi, byte ptr [rcx]
142132b2a  je       0x142132b79
142132b2c  xor      edx, edx
142132b2e  test     dword ptr [rip + 0x196f030], 0xffffff
142132b38  jbe      0x142132b72
142132b3a  lea      r8, [rip + 0x196f01f]
142132b41  nop      dword ptr [rax]
142132b45  nop      word ptr [rax + rax]
142132b50  mov      eax, edx
142132b52  lea      rcx, [rdx + r8]
142132b56  and      eax, 7
142132b59  inc      edx
142132b5b  movzx    eax, byte ptr [rax + r8]
142132b60  xor      byte ptr [rcx + 0xc], al
142132b63  mov      eax, dword ptr [rip + 0x196efff]
142132b69  and      eax, 0xffffff
142132b6e  cmp      edx, eax
142132b70  jb       0x142132b50
142132b72  mov      byte ptr [rip + 0x196eff2], 0
142132b79  lea      rdx, [rip + 0x196efec]
142132b80  lea      rcx, [rsp + 0x30]
142132b85  call     0x141bb8d40
142132b8a  cmp      dword ptr [rsp + 0x44], 0x10
142132b8f  lea      r9, [rsp + 0x30]
142132b94  mov      r8, rdi
142132b97  mov      dword ptr [rsp + 0x20], esi
142132b9b  cmova    r9, qword ptr [rsp + 0x30]
142132ba1  lea      rdx, [rip + 0x12622b0]
142132ba8  mov      rcx, rbx
142132bab  call     0x140c60560
142132bb0  lea      rcx, [rsp + 0x30]
142132bb5  call     0x141bb8ea0
142132bba  mov      rbx, qword ptr [rsp + 0x60]
142132bbf  mov      rsi, qword ptr [rsp + 0x68]
142132bc4  add      rsp, 0x50
142132bc8  pop      rdi
142132bc9  ret      
### FUNC 0x142132bf0 0x142132c0f len=31
142132bf0  mov      qword ptr [rsp + 0x10], rbx
142132bf5  push     rdi
142132bf6  sub      rsp, 0x50
142132bfa  cmp      byte ptr [rdx + 0x2f], 1
142132bfe  mov      rdi, r8
142132c01  mov      rbx, rcx
142132c04  je       0x142132caf
142132c0a  mov      eax, 0x800
### FUNC 0x142132c0f 0x142132caf len=160
142132c0f  mov      qword ptr [rsp + 0x60], rsi
142132c14  or       word ptr [rdx + 0x28], ax
142132c18  inc      byte ptr [rcx]
142132c1a  cmp      byte ptr [rip + 0x196ef4a], 0
142132c21  movzx    esi, byte ptr [rcx]
142132c24  je       0x142132c69
142132c26  xor      edx, edx
142132c28  test     dword ptr [rip + 0x196ef36], 0xffffff
142132c32  jbe      0x142132c62
142132c34  lea      r8, [rip + 0x196ef25]
142132c3b  nop      dword ptr [rax + rax]
142132c40  mov      eax, edx
142132c42  lea      rcx, [rdx + r8]
142132c46  and      eax, 7
142132c49  inc      edx
142132c4b  movzx    eax, byte ptr [rax + r8]
142132c50  xor      byte ptr [rcx + 0xc], al
142132c53  mov      eax, dword ptr [rip + 0x196ef0f]
142132c59  and      eax, 0xffffff
142132c5e  cmp      edx, eax
142132c60  jb       0x142132c40
142132c62  mov      byte ptr [rip + 0x196ef02], 0
142132c69  lea      rdx, [rip + 0x196eefc]
142132c70  lea      rcx, [rsp + 0x30]
142132c75  call     0x141bb8d40
142132c7a  cmp      dword ptr [rsp + 0x44], 0x10
142132c7f  lea      r9, [rsp + 0x30]
142132c84  mov      r8, rdi
142132c87  mov      dword ptr [rsp + 0x20], esi
142132c8b  cmova    r9, qword ptr [rsp + 0x30]
142132c91  lea      rdx, [rip + 0x1262178]
142132c98  mov      rcx, rbx
142132c9b  call     0x140c60560
142132ca0  lea      rcx, [rsp + 0x30]
142132ca5  call     0x141bb8ea0
142132caa  mov      rsi, qword ptr [rsp + 0x60]
### FUNC 0x142132caf 0x142132cba len=11
142132caf  mov      rbx, qword ptr [rsp + 0x68]
142132cb4  add      rsp, 0x50
142132cb8  pop      rdi
142132cb9  ret      
### FUNC 0x142132cf0 0x142132f1a len=554
142132cf0  mov      qword ptr [rsp + 8], rbx
142132cf5  push     rdi
142132cf6  sub      rsp, 0x50
142132cfa  movaps   xmmword ptr [rsp + 0x40], xmm6
142132cff  mov      rdi, rcx
142132d02  movaps   xmmword ptr [rsp + 0x30], xmm7
142132d07  lea      rcx, [rdx + 0x178]
142132d0e  movaps   xmmword ptr [rsp + 0x20], xmm8
142132d14  movaps   xmm7, xmm2
142132d17  mov      rbx, rdx
142132d1a  call     0x141b53c40
142132d1f  lea      rcx, [rbx + 0x186]
142132d26  mov      word ptr [rdi + 2], ax
142132d2a  call     0x141b53c40
142132d2f  mov      word ptr [rdi], ax
142132d32  xorps    xmm3, xmm3
142132d35  mov      eax, dword ptr [rbx + 0x130]
142132d3b  mov      dword ptr [rdi + 0x44], eax
142132d3e  mov      eax, dword ptr [rbx + 0x134]
142132d44  mov      dword ptr [rdi + 0x34], eax
142132d47  mov      eax, dword ptr [rbx + 0x138]
142132d4d  mov      dword ptr [rdi + 0x3c], eax
142132d50  mov      eax, dword ptr [rbx + 0x148]
142132d56  mov      dword ptr [rdi + 0x38], eax
142132d59  cmp      byte ptr [rbx + 0x194], 0
142132d60  je       0x142132d6c
142132d62  movss    xmm0, dword ptr [rip + 0xe523ce]
142132d6a  jmp      0x142132d78
142132d6c  movss    xmm0, dword ptr [rbx + 0x160]
142132d74  maxss    xmm0, xmm3
142132d78  movdqa   xmm2, xmmword ptr [rip + 0xe47d70]
142132d80  movss    xmm6, dword ptr [rip + 0xe47d5c]
142132d88  movss    xmm4, dword ptr [rip + 0xe47d40]
142132d90  movaps   xmm8, xmm6
142132d94  movss    dword ptr [rdi + 0x24], xmm0
142132d99  movss    xmm0, dword ptr [rbx + 0x164]
142132da1  maxss    xmm0, xmm3
142132da5  divss    xmm8, xmm7
142132daa  movss    dword ptr [rdi + 0x28], xmm0
142132daf  movss    xmm1, dword ptr [rbx + 0x13c]
142132db7  maxss    xmm1, dword ptr [rip + 0xe56a05]
142132dbf  movss    dword ptr [rdi + 0x1c], xmm1
142132dc4  movaps   xmm1, xmm7
142132dc7  mov      eax, dword ptr [rbx + 0x140]
142132dcd  mov      dword ptr [rdi + 0x40], eax
142132dd0  mov      eax, dword ptr [rbx + 0x144]
142132dd6  mov      dword ptr [rdi + 0x4c], eax
142132dd9  movzx    eax, byte ptr [rbx + 0x195]
142132de0  mov      byte ptr [rdi + 0x2c], al
142132de3  movss    xmm0, dword ptr [rbx + 0x14c]
142132deb  maxss    xmm0, dword ptr [rip + 0xe56629]
142132df3  movss    dword ptr [rdi + 0x20], xmm0
142132df8  mov      eax, dword ptr [rbx + 0x150]
142132dfe  mov      dword ptr [rdi + 0x48], eax
142132e01  mov      eax, dword ptr [rbx + 0x15c]
142132e07  mov      dword ptr [rdi + 0x54], eax
142132e0a  mov      eax, dword ptr [rbx + 0x158]
142132e10  mov      dword ptr [rdi + 0x50], eax
142132e13  movss    xmm0, dword ptr [rbx + 0x168]
142132e1b  maxss    xmm0, xmm3
142132e1f  movss    dword ptr [rdi + 0x30], xmm0
142132e24  movaps   xmm0, xmm7
142132e27  mulss    xmm1, dword ptr [rbx + 0x154]
142132e2f  maxss    xmm1, dword ptr [rip + 0xe5698d]
142132e37  movss    dword ptr [rdi + 0x18], xmm1
142132e3c  movaps   xmm1, xmm7
142132e3f  mov      rax, qword ptr [rbx + 0xc0]
142132e46  mov      qword ptr [rdi + 8], rax
142132e4a  mov      rax, qword ptr [rbx + 0xd0]
142132e51  mov      qword ptr [rdi + 0x10], rax
142132e55  mulss    xmm0, dword ptr [rbx + 0x110]
142132e5d  mulss    xmm1, dword ptr [rbx + 0x114]
142132e65  movss    xmm5, dword ptr [rbx + 0x16c]
142132e6d  movss    dword ptr [rdi + 0x58], xmm0
142132e72  movss    dword ptr [rdi + 0x5c], xmm1
142132e77  movss    xmm1, dword ptr [rbx + 0x118]
142132e7f  movaps   xmm0, xmm1
142132e82  andps    xmm0, xmm2
142132e85  comiss   xmm0, xmm4
142132e88  jb       0x142132e93
142132e8a  movaps   xmm7, xmm6
142132e8d  divss    xmm7, xmm1
142132e91  jmp      0x142132e96
142132e93  xorps    xmm7, xmm7
142132e96  movss    xmm1, dword ptr [rbx + 0x11c]
142132e9e  movaps   xmm0, xmm1
142132ea1  andps    xmm0, xmm2
142132ea4  comiss   xmm0, xmm4
142132ea7  jb       0x142132eaf
142132ea9  divss    xmm6, xmm1
142132ead  jmp      0x142132eb2
142132eaf  xorps    xmm6, xmm6
142132eb2  movaps   xmm1, xmm5
142132eb5  movaps   xmm0, xmm1
142132eb8  call     0x1426c40f0
142132ebd  mov      rbx, qword ptr [rsp + 0x60]
142132ec2  movaps   xmm2, xmm0
142132ec5  shufps   xmm2, xmm0, 1
142132ec9  mulss    xmm0, xmm8
142132ece  mulss    xmm2, xmm8
142132ed3  movaps   xmm8, xmmword ptr [rsp + 0x20]
142132ed9  movaps   xmm1, xmm2
142132edc  mulss    xmm2, xmm6
142132ee0  mulss    xmm1, xmm7
142132ee4  movss    dword ptr [rdi + 0x6c], xmm2
142132ee9  movss    dword ptr [rdi + 0x60], xmm1
142132eee  movaps   xmm1, xmm0
142132ef1  mulss    xmm0, xmm6
142132ef5  movaps   xmm6, xmmword ptr [rsp + 0x40]
142132efa  mulss    xmm1, xmm7
142132efe  xorps    xmm0, xmmword ptr [rip + 0xe4e89b]
142132f05  movaps   xmm7, xmmword ptr [rsp + 0x30]
142132f0a  movss    dword ptr [rdi + 0x68], xmm0
142132f0f  movss    dword ptr [rdi + 0x64], xmm1
142132f14  add      rsp, 0x50
142132f18  pop      rdi
142132f19  ret      
### FUNC 0x142132f20 0x142132fd8 len=184
142132f20  push     rbx
142132f22  sub      rsp, 0x20
142132f26  lea      rax, [rip + 0x1261fa3]
142132f2d  mov      rbx, rcx
142132f30  mov      qword ptr [rcx], rax
142132f33  add      rcx, 0x78
142132f37  call     0x14155c230
142132f3c  mov      rax, qword ptr [rip + 0x1261f7d]
142132f43  xor      ecx, ecx
142132f45  and      byte ptr [rbx + 0xac], 0xfc
142132f4c  mov      qword ptr [rbx + 0xa0], rax
142132f53  lea      rax, [rip + 0x1262056]
142132f5a  mov      qword ptr [rbx], rax
142132f5d  mov      rax, qword ptr [rip + 0x1261f64]
142132f64  mov      qword ptr [rbx + 0x80], rcx
142132f6b  mov      qword ptr [rbx + 0x88], rcx
142132f72  mov      qword ptr [rbx + 0x90], rcx
142132f79  mov      dword ptr [rbx + 0x98], 0xffffffff
142132f83  mov      word ptr [rbx + 0x9c], 0xffff
142132f8c  mov      dword ptr [rbx + 0xa8], ecx
142132f92  movaps   xmm0, xmmword ptr [rip + 0x1159da7]
142132f99  movups   xmmword ptr [rbx + 0xb0], xmm0
142132fa0  movaps   xmm1, xmmword ptr [rip + 0x1159d99]
142132fa7  movups   xmmword ptr [rbx + 0xc0], xmm1
142132fae  mov      qword ptr [rbx + 0xdc], rax
142132fb5  mov      rax, rbx
142132fb8  mov      word ptr [rbx + 0xe4], cx
142132fbf  mov      qword ptr [rbx + 0xd0], rcx
142132fc6  mov      dword ptr [rbx + 0xd8], ecx
142132fcc  mov      byte ptr [rbx + 0xe6], cl
142132fd2  add      rsp, 0x20
142132fd6  pop      rbx
142132fd7  ret      
### FUNC 0x142132fe0 0x14213300b len=43
142132fe0  push     rbx
142132fe2  sub      rsp, 0x20
142132fe6  lea      rax, [rip + 0x1261ee3]
142132fed  mov      rbx, rcx
142132ff0  mov      qword ptr [rcx], rax
142132ff3  test     dl, 1
142132ff6  je       0x142133002
142132ff8  mov      edx, 0xb0
142132ffd  call     0x141baff90
142133002  mov      rax, rbx
142133005  add      rsp, 0x20
142133009  pop      rbx
14213300a  ret      
### FUNC 0x142133010 0x14213307f len=111
142133010  mov      qword ptr [rsp + 8], rbx
142133015  push     rdi
142133016  sub      rsp, 0x20
14213301a  lea      rax, [rip + 0x1261f8f]
142133021  mov      edi, edx
142133023  mov      qword ptr [rcx], rax
142133026  mov      rbx, rcx
142133029  call     0x142133350
14213302e  mov      rcx, qword ptr [rbx + 0xd0]
142133035  test     rcx, rcx
142133038  je       0x14213304a
14213303a  call     0x141baff90
14213303f  mov      qword ptr [rbx + 0xd0], 0
14213304a  mov      dword ptr [rbx + 0xd8], 0
142133054  lea      rax, [rip + 0x1261e75]
14213305b  mov      qword ptr [rbx], rax
14213305e  test     dil, 1
142133062  je       0x142133071
142133064  mov      edx, 0xf0
142133069  mov      rcx, rbx
14213306c  call     0x141baff90
142133071  mov      rax, rbx
142133074  mov      rbx, qword ptr [rsp + 0x30]
142133079  add      rsp, 0x20
14213307d  pop      rdi
14213307e  ret      
### FUNC 0x142133080 0x14213310c len=140
142133080  mov      qword ptr [rsp + 8], rbx
142133085  push     rdi
142133086  sub      rsp, 0x20
14213308a  mov      r10, qword ptr [rcx + 0xa0]
142133091  movzx    edi, r9b
142133095  mov      rax, r10
142133098  mov      rbx, rcx
14213309b  shr      rax, 0x30
14213309f  cmp      eax, 0xffff
1421330a4  jne      0x1421330b6
1421330a6  cmp      r10d, -1
1421330aa  jne      0x1421330b6
1421330ac  shr      r10, 0x20
1421330b0  test     r10w, r10w
1421330b4  je       0x142133101
1421330b6  movups   xmm0, xmmword ptr [rdx]
1421330b9  movzx    eax, dil
1421330bd  movups   xmmword ptr [rcx + 0xb0], xmm0
1421330c4  xor      al, 1
1421330c6  movups   xmm1, xmmword ptr [r8]
1421330ca  movups   xmmword ptr [rcx + 0xc0], xmm1
1421330d1  mov      byte ptr [rcx + 0xe4], al
1421330d7  mov      byte ptr [rcx + 0xe5], al
1421330dd  mov      byte ptr [rcx + 0xe6], 1
1421330e4  mov      rcx, qword ptr [rcx + 0x80]
1421330eb  call     0x142047dd0
1421330f0  test     dil, dil
1421330f3  je       0x142133101
1421330f5  mov      rcx, qword ptr [rbx + 0x80]
1421330fc  call     0x142047c30
142133101  mov      rbx, qword ptr [rsp + 0x30]
142133106  add      rsp, 0x20
14213310a  pop      rdi
14213310b  ret      
### FUNC 0x142133110 0x142133172 len=98
142133110  mov      qword ptr [rsp + 8], rbx
142133115  push     rdi
142133116  sub      rsp, 0x40
14213311a  cmp      byte ptr [rcx + 0x78], 0
14213311e  mov      rdi, rdx
142133121  mov      rbx, rcx
142133124  je       0x142133274
14213312a  mov      rcx, qword ptr [rcx + 0xa0]
142133131  mov      rax, rcx
142133134  shr      rax, 0x30
142133138  cmp      eax, 0xffff
14213313d  jne      0x142133151
14213313f  cmp      ecx, -1
142133142  jne      0x142133151
142133144  shr      rcx, 0x20
142133148  test     cx, cx
14213314b  je       0x142133274
142133151  cmp      byte ptr [rbx + 0xe6], 0
142133158  jne      0x142133274
14213315e  movups   xmm0, xmmword ptr [rdx]
142133161  lea      rdx, [rsp + 0x20]
142133166  mov      rcx, qword ptr [rbx + 0xdc]
14213316d  movaps   xmmword ptr [rsp + 0x20], xmm0
### FUNC 0x142133172 0x142133274 len=258
142133172  movaps   xmmword ptr [rsp + 0x30], xmm6
142133177  call     0x142cb9a50
14213317c  movaps   xmm4, xmm0
14213317f  movaps   xmm6, xmm0
142133182  subps    xmm4, xmmword ptr [rdi]
142133185  movaps   xmm3, xmm4
142133188  mulps    xmm3, xmm4
14213318b  movaps   xmm2, xmm3
14213318e  movaps   xmm1, xmm3
142133191  shufps   xmm2, xmm3, 0x55
142133195  shufps   xmm1, xmm3, 0
142133199  addps    xmm2, xmm1
14213319c  shufps   xmm3, xmm3, 0xaa
1421331a0  addps    xmm2, xmm3
1421331a3  comiss   xmm2, dword ptr [rdi + 0x38]
1421331a7  jae      0x14213326f
1421331ad  cmp      dword ptr [rdi + 0x54], 1
1421331b1  jne      0x1421331b9
1421331b3  movups   xmm5, xmmword ptr [rdi + 0x10]
1421331b7  jmp      0x142133226
1421331b9  movaps   xmm2, xmm4
1421331bc  movaps   xmm0, xmm4
1421331bf  shufps   xmm2, xmm4, 0x55
1421331c3  movaps   xmm1, xmm4
1421331c6  mulss    xmm2, xmm2
1421331ca  mulss    xmm0, xmm4
1421331ce  shufps   xmm1, xmm4, 0xaa
1421331d2  mulss    xmm1, xmm1
1421331d6  addss    xmm2, xmm0
1421331da  addss    xmm2, xmm1
1421331de  comiss   xmm2, dword ptr [rip + 0xe478eb]
1421331e5  jb       0x14213321f
1421331e7  movaps   xmm3, xmm2
1421331ea  movaps   xmm2, xmmword ptr [rip + 0x1261caf]
1421331f1  shufps   xmm3, xmm3, 0
1421331f5  rsqrtps  xmm1, xmm3
1421331f8  movaps   xmm0, xmm1
1421331fb  mulps    xmm0, xmm1
1421331fe  mulps    xmm1, xmmword ptr [rip + 0x1261cab]
142133205  mulps    xmm0, xmm3
142133208  subps    xmm2, xmm0
14213320b  xorps    xmm0, xmm0
14213320e  mulps    xmm2, xmm1
142133211  movaps   xmm5, xmm2
142133214  mulps    xmm2, xmm3
142133217  mulps    xmm5, xmm4
14213321a  comiss   xmm2, xmm0
14213321d  jae      0x142133226
14213321f  movaps   xmm5, xmmword ptr [rip + 0x1159baa]
142133226  movups   xmmword ptr [rbx + 0xb0], xmm6
14213322d  movss    xmm1, dword ptr [rdi + 0x44]
142133232  movss    xmm0, dword ptr [rdi + 0x30]
142133237  mov      rcx, qword ptr [rbx + 0x80]
14213323e  shufps   xmm1, xmm1, 0
142133242  mulps    xmm1, xmmword ptr [rip + 0x1159b87]
142133249  mov      word ptr [rbx + 0xe4], 0x101
142133252  shufps   xmm0, xmm0, 0
142133256  mov      byte ptr [rbx + 0xe6], 1
14213325d  addps    xmm1, xmm5
142133260  mulps    xmm1, xmm0
142133263  movups   xmmword ptr [rbx + 0xc0], xmm1
14213326a  call     0x142047dd0
14213326f  movaps   xmm6, xmmword ptr [rsp + 0x30]
### FUNC 0x142133274 0x14213327f len=11
142133274  mov      rbx, qword ptr [rsp + 0x50]
142133279  add      rsp, 0x40
14213327d  pop      rdi
14213327e  ret      
### FUNC 0x142133280 0x14213329c len=28
142133280  sub      rsp, 0x58
142133284  mov      rax, qword ptr [rcx]
142133287  lea      r9, [rsp + 0x30]
14213328c  mov      qword ptr [rsp + 0x20], r8
142133291  xor      r8d, r8d
142133294  call     qword ptr [rax + 0x60]
142133297  add      rsp, 0x58
14213329b  ret      
### FUNC 0x1421332a0 0x14213334c len=172
1421332a0  push     rbx
1421332a2  sub      rsp, 0x20
1421332a6  cmp      byte ptr [rcx + 0x78], 0
1421332aa  mov      rbx, rcx
1421332ad  je       0x142133346
1421332b3  mov      r8, qword ptr [rcx + 0xa0]
1421332ba  mov      rax, r8
1421332bd  shr      rax, 0x30
1421332c1  cmp      eax, 0xffff
1421332c6  jne      0x1421332d8
1421332c8  cmp      r8d, -1
1421332cc  jne      0x1421332d8
1421332ce  shr      r8, 0x20
1421332d2  test     r8w, r8w
1421332d6  je       0x142133346
1421332d8  cmp      byte ptr [rcx + 0xe6], 0
1421332df  jne      0x142133346
1421332e1  mov      rcx, rdx
1421332e4  call     0x142cba7a0
1421332e9  cmp      dword ptr [rax + 0x1c], -1
1421332ed  je       0x142133346
1421332ef  mov      rax, qword ptr [rsp + 0x50]
1421332f4  movups   xmm0, xmmword ptr [rax]
1421332f7  movups   xmmword ptr [rbx + 0xb0], xmm0
1421332fe  movss    xmm1, dword ptr [rax + 0x2c]
142133303  movss    xmm0, dword ptr [rax + 0x28]
142133308  mov      rcx, qword ptr [rbx + 0x80]
14213330f  shufps   xmm1, xmm1, 0
142133313  mulps    xmm1, xmmword ptr [rip + 0x1159ab6]
14213331a  shufps   xmm0, xmm0, 0
14213331e  addps    xmm1, xmmword ptr [rax + 0x10]
142133322  mov      word ptr [rbx + 0xe4], 0x101
14213332b  mov      byte ptr [rbx + 0xe6], 1
142133332  mulps    xmm1, xmm0
142133335  movups   xmmword ptr [rbx + 0xc0], xmm1
14213333c  add      rsp, 0x20
142133340  pop      rbx
142133341  jmp      0x142047dd0
142133346  add      rsp, 0x20
14213334a  pop      rbx
14213334b  ret      
### FUNC 0x142133350 0x14213335b len=11
142133350  push     rsi
142133352  push     r15
142133354  sub      rsp, 0x28
142133358  mov      rsi, rcx
### FUNC 0x14213335b 0x1421333d6 len=123
14213335b  mov      qword ptr [rsp + 0x48], rbp
142133360  mov      rcx, qword ptr [rcx + 0xa0]
142133367  mov      r15d, 0xffff
14213336d  mov      rax, rcx
142133370  mov      qword ptr [rsp + 0x20], r14
142133375  shr      rax, 0x30
142133379  cmp      eax, r15d
14213337c  jne      0x14213338c
14213337e  cmp      ecx, -1
142133381  jne      0x14213338c
142133383  shr      rcx, 0x20
142133387  test     cx, cx
14213338a  je       0x1421333c7
14213338c  mov      rdx, qword ptr [rsi + 0xdc]
142133393  mov      rcx, qword ptr [rsi + 0xa0]
14213339a  call     0x142cb3a40
14213339f  mov      rcx, qword ptr [rsi + 0xa0]
1421333a6  call     0x142cc4150
1421333ab  mov      rax, qword ptr [rip + 0x1261b16]
1421333b2  mov      qword ptr [rsi + 0xdc], rax
1421333b9  mov      rax, qword ptr [rip + 0x1261b00]
1421333c0  mov      qword ptr [rsi + 0xa0], rax
1421333c7  xor      r14d, r14d
1421333ca  mov      ebp, r14d
1421333cd  cmp      dword ptr [rsi + 0xd8], r14d
1421333d4  jle      0x142133452
### FUNC 0x1421333d6 0x142133452 len=124
1421333d6  mov      qword ptr [rsp + 0x40], rbx
1421333db  mov      ebx, r14d
1421333de  mov      qword ptr [rsp + 0x50], rdi
1421333e3  nop      dword ptr [rax]
1421333e7  nop      word ptr [rax + rax]
1421333f0  mov      rdi, qword ptr [rsi + 0xd0]
1421333f7  mov      rcx, qword ptr [rdi + rbx + 8]
1421333fc  mov      rax, rcx
1421333ff  shr      rax, 0x30
142133403  cmp      eax, r15d
142133406  jne      0x142133416
142133408  cmp      ecx, -1
14213340b  jne      0x142133416
14213340d  shr      rcx, 0x20
142133411  test     cx, cx
142133414  je       0x14213342c
142133416  mov      rcx, qword ptr [rdi + rbx + 8]
14213341b  call     0x142cc4150
142133420  mov      rax, qword ptr [rip + 0x1261a99]
142133427  mov      qword ptr [rdi + rbx + 8], rax
14213342c  mov      byte ptr [rdi + rbx + 4], r14b
142133431  inc      ebp
142133433  mov      dword ptr [rdi + rbx], r14d
142133437  mov      byte ptr [rdi + rbx + 0x10], r14b
14213343c  add      rbx, 0x14
142133440  cmp      ebp, dword ptr [rsi + 0xd8]
142133446  jl       0x1421333f0
142133448  mov      rdi, qword ptr [rsp + 0x50]
14213344d  mov      rbx, qword ptr [rsp + 0x40]
### FUNC 0x142133452 0x142133467 len=21
142133452  mov      ecx, dword ptr [rsi + 0x98]
142133458  mov      r14, qword ptr [rsp + 0x20]
14213345d  mov      rbp, qword ptr [rsp + 0x48]
142133462  cmp      ecx, -1
142133465  je       0x142133485
### FUNC 0x142133467 0x1421334a3 len=60
142133467  call     0x141c524c0
14213346c  test     rax, rax
14213346f  je       0x14213347b
142133471  mov      dl, 1
142133473  mov      rcx, rax
142133476  call     0x141c5d9b0
14213347b  mov      dword ptr [rsi + 0x98], 0xffffffff
142133485  and      byte ptr [rsi + 0xac], 0xfe
14213348c  mov      word ptr [rsi + 0x9c], r15w
142133494  mov      byte ptr [rsi + 0xe6], 0
14213349b  add      rsp, 0x28
14213349f  pop      r15
1421334a1  pop      rsi
1421334a2  ret      
### FUNC 0x1421334b0 0x1421336e3 len=563
1421334b0  push     rbx
1421334b2  push     rsi
1421334b3  push     rdi
1421334b4  sub      rsp, 0x30
1421334b8  movzx    eax, byte ptr [r8]
1421334bc  lea      r9, [rsp + 0x50]
1421334c1  mov      byte ptr [rcx + 0x78], al
1421334c4  lea      r8, [rsp + 0x58]
1421334c9  mov      qword ptr [rcx + 0x80], rdx
1421334d0  movabs   rax, 0x1e2421a4798a328
1421334da  mov      rbx, qword ptr [rdx + 8]
1421334de  mov      rdi, rcx
1421334e1  add      rbx, rax
1421334e4  lea      rdx, [rsp + 0x20]
1421334e9  ror      rbx, 0x22
1421334ed  lea      rcx, [rsp + 0x68]
1421334f2  movabs   rax, 0xe1379e3cb308170d
1421334fc  xor      rbx, rax
1421334ff  ror      rbx, 0x2b
142133503  call     0x142001f80
142133508  mov      r8d, dword ptr [rsp + 0x50]
14213350d  mov      ecx, dword ptr [rsp + 0x58]
142133511  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
142133519  mov      rsi, rdx
14213351c  and      rdx, qword ptr [rsp + 0x20]
142133521  and      rsi, qword ptr [rsp + 0x68]
142133526  mov      rax, rdx
142133529  shr      rax, 1
14213352c  shr      rsi, cl
14213352f  movabs   rcx, 0x5555555555555555
142133539  and      rax, rcx
14213353c  movabs   rcx, 0x3333333333333333
142133546  sub      rdx, rax
142133549  mov      rax, rdx
14213354c  and      rdx, rcx
14213354f  shr      rax, 2
142133553  and      rax, rcx
142133556  add      rax, rdx
142133559  mov      rcx, rax
14213355c  shr      rcx, 4
142133560  add      rcx, rax
142133563  movabs   rax, 0xf0f0f0f0f0f0f0f
14213356d  and      rcx, rax
142133570  movabs   rax, 0x101010101010101
14213357a  imul     rcx, rax
14213357e  movzx    eax, byte ptr [r8 + rbx + 0x130]
142133587  shr      rcx, 0x38
14213358b  add      rcx, rax
14213358e  mov      rax, qword ptr [rbx + 0x80]
142133595  mov      rdx, qword ptr [rax + rcx*8]
142133599  movabs   rax, 0x4d79452d486f9431
1421335a3  ror      rdx, 0x38
1421335a7  lea      rcx, [rsp + 0x60]
1421335ac  add      rdx, rax
1421335af  mov      rax, qword ptr [rip + 0x1a45fe2]
1421335b6  xor      rdx, qword ptr [rax + 0x198]
1421335bd  movabs   rax, 0xec99e783d64e4c83
1421335c7  xor      rdx, rax
1421335ca  movabs   rax, 0x327aecc3f519246f
1421335d4  sub      rdx, rax
1421335d7  movzx    eax, byte ptr [rip + 0x1714b15]
1421335de  xor      rdx, rax
1421335e1  mov      qword ptr [rsp + 0x60], rdx
1421335e6  call     0x140543440
1421335eb  nop      dword ptr [rax + rax]
1421335f0  jb       0x14213360d
1421335f2  sal      ch, 0
1421335f5  jae      0x14213361e
1421335f7  nop      
1421335f8  nop      
1421335f9  sub      edx, 0x92081e08
1421335ff  call     0x142151b6a
142133604  jle      0x14213b069
14213360a  pop      rdi
14213360b  sub      esi, 0xa01b7290
142133611  add      esi, -0x50
142133614  add      esi, 0x47
142133617  mov      bl, 0xca
14213361a  pop      rcx
14213361b  pop      rcx
14213361c  push     0x13027326
142133621  call     0x142133d99
142133626  imul     rbx, qword ptr [rcx - 0x74b73d8c], -0x89fdbbc
142133631  fimul    word ptr [rax - 0x75]
142133634  enter    -0x3eb8, -0x18
142133638  adc      eax, 0x2be1c148
14213363d  or       rcx, rax
142133640  movsxd   rax, esi
142133643  and      rcx, rax
142133646  mov      rax, qword ptr [rdi + 0x80]
14213364d  mov      qword ptr [rdi + 0x88], rcx
142133654  mov      rcx, qword ptr [rax + 0x38]
142133658  mov      rax, qword ptr [rcx + 0x40]
14213365c  mov      rcx, qword ptr [rax + 0x48]
142133660  mov      rdx, qword ptr [rcx + 0xf8]
142133667  cmp      qword ptr [rcx + 0x100], 1
14213366f  lea      rax, [rdx + 8]
142133673  cmovne   rax, rdx
142133677  mov      edx, 0x10
14213367c  mov      ecx, dword ptr [rax]
14213367e  mov      dword ptr [rdi + 0xd8], ecx
142133684  lea      ecx, [rcx + rcx*4]
142133687  shl      ecx, 2
14213368a  call     0x141bb00e0
14213368f  xor      r9d, r9d
142133692  mov      qword ptr [rdi + 0xd0], rax
142133699  mov      r8d, r9d
14213369c  cmp      dword ptr [rdi + 0xd8], r9d
1421336a3  jle      0x1421336db
1421336a5  mov      rax, qword ptr [rip + 0x1261814]
1421336ac  mov      edx, r9d
1421336af  nop      
1421336b0  mov      rcx, qword ptr [rdi + 0xd0]
1421336b7  lea      rdx, [rdx + 0x14]
1421336bb  inc      r8d
1421336be  mov      dword ptr [rdx + rcx - 0x14], r9d
1421336c3  mov      byte ptr [rdx + rcx - 0x10], r9b
1421336c8  mov      qword ptr [rdx + rcx - 0xc], rax
1421336cd  mov      byte ptr [rdx + rcx - 4], r9b
1421336d2  cmp      r8d, dword ptr [rdi + 0xd8]
1421336d9  jl       0x1421336b0
1421336db  add      rsp, 0x30
1421336df  pop      rdi
1421336e0  pop      rsi
1421336e1  pop      rbx
1421336e2  ret      
### FUNC 0x1421336f0 0x142133722 len=50
1421336f0  mov      qword ptr [rsp + 0x18], rsi
1421336f5  push     rdi
1421336f6  sub      rsp, 0x50
1421336fa  mov      rsi, rcx
1421336fd  mov      rcx, qword ptr [rcx + 0x88]
142133704  cmp      qword ptr [rcx + 0x298], 0
14213370c  je       0x142133718
14213370e  lea      rdx, [rsp + 0x20]
142133713  call     0x141ffab90
142133718  xor      edi, edi
14213371a  cmp      dword ptr [rsi + 0xd8], edi
142133720  jle      0x142133784
### FUNC 0x142133722 0x142133784 len=98
142133722  mov      qword ptr [rsp + 0x60], rbx
142133727  mov      ebx, edi
142133729  mov      qword ptr [rsp + 0x68], rbp
14213372e  nop      
142133730  mov      rbp, qword ptr [rsi + 0xd0]
142133737  mov      rcx, qword ptr [rbx + rbp + 8]
14213373c  mov      rax, rcx
14213373f  shr      rax, 0x30
142133743  cmp      eax, 0xffff
142133748  jne      0x142133758
14213374a  cmp      ecx, -1
14213374d  jne      0x142133758
14213374f  shr      rcx, 0x20
142133753  test     cx, cx
142133756  je       0x14213376c
142133758  mov      rcx, qword ptr [rbx + rbp + 8]
14213375d  call     0x142cb4770
142133762  mov      rcx, qword ptr [rbx + rbp + 8]
142133767  call     0x142cb48a0
14213376c  inc      edi
14213376e  add      rbx, 0x14
142133772  cmp      edi, dword ptr [rsi + 0xd8]
142133778  jl       0x142133730
14213377a  mov      rbp, qword ptr [rsp + 0x68]
14213377f  mov      rbx, qword ptr [rsp + 0x60]
### FUNC 0x142133784 0x14213378f len=11
142133784  mov      rsi, qword ptr [rsp + 0x70]
142133789  add      rsp, 0x50
14213378d  pop      rdi
14213378e  ret      
### FUNC 0x142133790 0x1421337d3 len=67
142133790  push     rbx
142133792  sub      rsp, 0x20
142133796  mov      rax, qword ptr [rcx]
142133799  mov      rbx, rcx
14213379c  call     qword ptr [rax + 0x28]
14213379f  mov      rcx, qword ptr [rbx + 0xd0]
1421337a6  test     rcx, rcx
1421337a9  je       0x1421337c5
1421337ab  call     0x141baff90
1421337b0  xor      eax, eax
1421337b2  mov      qword ptr [rbx + 0xd0], rax
1421337b9  mov      dword ptr [rbx + 0xd8], eax
1421337bf  add      rsp, 0x20
1421337c3  pop      rbx
1421337c4  ret      
1421337c5  xor      eax, eax
1421337c7  mov      dword ptr [rbx + 0xd8], eax
1421337cd  add      rsp, 0x20
1421337d1  pop      rbx
1421337d2  ret      
### FUNC 0x1421337e0 0x14213386b len=139
1421337e0  push     rbx
1421337e2  push     rbp
1421337e3  sub      rsp, 0xe8
1421337ea  mov      rax, qword ptr [rip + 0x199274f]
1421337f1  xor      rax, rsp
1421337f4  mov      qword ptr [rsp + 0xa0], rax
1421337fc  mov      rbp, rcx
1421337ff  mov      rbx, rdx
142133802  mov      rcx, qword ptr [rcx + 0xdc]
142133809  mov      rax, rcx
14213380c  shr      rax, 0x30
142133810  cmp      eax, 0xffff
142133815  jne      0x142133848
142133817  cmp      ecx, -1
14213381a  jne      0x142133848
14213381c  shr      rcx, 0x20
142133820  test     cx, cx
142133823  jne      0x142133848
142133825  cmp      dword ptr [rbp + 0xd8], 0
14213382c  jne      0x142133848
14213382e  movaps   xmm0, xmmword ptr [rip + 0x115950b]
142133835  movups   xmmword ptr [rdx], xmm0
142133838  movaps   xmm1, xmmword ptr [rip + 0x1159501]
14213383f  movups   xmmword ptr [rdx + 0x10], xmm1
142133843  jmp      0x142133b07
142133848  movdqa   xmm0, xmmword ptr [rip + 0xf71290]
142133850  movdqa   xmm1, xmmword ptr [rip + 0xf71298]
142133858  movdqa   xmm5, xmmword ptr [rip + 0xfdd4f0]
142133860  movups   xmmword ptr [rdx], xmm0
142133863  movups   xmmword ptr [rdx + 0x10], xmm1
142133867  xorps    xmm5, xmmword ptr [r8]
### FUNC 0x14213386b 0x14213389a len=47
14213386b  mov      qword ptr [rsp + 0x110], rsi
142133873  movaps   xmm2, xmm5
142133876  shufps   xmm2, xmm5, 0xc9
14213387a  movaps   xmm4, xmm5
14213387d  movaps   xmm0, xmm2
142133880  shufps   xmm4, xmm5, 0xff
142133884  movaps   xmmword ptr [rsp + 0xd0], xmm6
14213388c  movaps   xmm3, xmm5
14213388f  movdqa   xmm6, xmmword ptr [rip + 0xf71359]
142133897  addps    xmm3, xmm5
### FUNC 0x14213389a 0x1421339d6 len=316
14213389a  movaps   xmmword ptr [rsp + 0xc0], xmm7
1421338a2  movups   xmm7, xmmword ptr [r8 + 0x20]
1421338a7  mulps    xmm0, xmm7
1421338aa  movaps   xmm1, xmm7
1421338ad  shufps   xmm1, xmm7, 0xc9
1421338b1  mulps    xmm1, xmm5
1421338b4  movaps   xmmword ptr [rsp + 0xb0], xmm8
1421338bd  subps    xmm1, xmm0
1421338c0  movaps   xmm0, xmm4
1421338c3  mulps    xmm0, xmm7
1421338c6  shufps   xmm1, xmm1, 0xc9
1421338ca  addps    xmm1, xmm0
1421338cd  mulps    xmm2, xmm1
1421338d0  movaps   xmm8, xmm1
1421338d4  shufps   xmm8, xmm1, 0xc9
1421338d9  movaps   xmm1, xmm3
1421338dc  shufps   xmm1, xmm3, 0xe6
1421338e0  mulps    xmm8, xmm5
1421338e4  subps    xmm8, xmm2
1421338e8  movaps   xmm2, xmm3
1421338eb  mulps    xmm2, xmm5
1421338ee  shufps   xmm3, xmm3, 0xc9
1421338f2  mulps    xmm3, xmm4
1421338f5  movaps   xmm0, xmm2
1421338f8  shufps   xmm8, xmm8, 0xc9
1421338fd  shufps   xmm0, xmm2, 0xc1
142133901  addps    xmm8, xmm8
142133905  andps    xmm0, xmmword ptr [rip + 0xf71234]
14213390c  subps    xmm6, xmm0
14213390f  shufps   xmm2, xmm2, 0xda
142133913  andps    xmm2, xmmword ptr [rip + 0xf71226]
14213391a  shufps   xmm5, xmm5, 0xd0
14213391e  mulps    xmm1, xmm5
142133921  addps    xmm8, xmm7
142133925  subps    xmm6, xmm2
142133928  xorps    xmm8, xmmword ptr [rip + 0xe4de70]
142133930  movaps   xmm4, xmm1
142133933  addps    xmm4, xmm3
142133936  movaps   xmmword ptr [rsp + 0x90], xmm8
14213393f  subps    xmm1, xmm3
142133942  movaps   xmm2, xmm6
142133945  movaps   xmm3, xmm6
142133948  movaps   xmm0, xmm4
14213394b  shufps   xmm0, xmm1, 0x49
14213394f  shufps   xmm0, xmm0, 0x78
142133953  shufps   xmm3, xmm0, 0x4c
142133957  shufps   xmm2, xmm0, 0xed
14213395b  shufps   xmm4, xmm1, 0xa0
14213395f  movaps   xmm1, xmmword ptr [rip + 0xf373ba]
142133966  movaps   xmm0, xmm1
142133969  shufps   xmm4, xmm4, 0x88
14213396d  shufps   xmm0, xmm1, 0
142133971  shufps   xmm4, xmm6, 0xe4
142133975  movdqa   xmm6, xmmword ptr [rip + 0xe72973]
14213397d  shufps   xmm3, xmm3, 0x78
142133981  mulps    xmm3, xmm0
142133984  movaps   xmm0, xmm1
142133987  shufps   xmm0, xmm1, 0x55
14213398b  shufps   xmm1, xmm1, 0xaa
14213398f  shufps   xmm2, xmm2, 0x72
142133993  mulps    xmm4, xmm1
142133996  mulps    xmm2, xmm0
142133999  movaps   xmmword ptr [rsp + 0x60], xmm3
14213399e  movaps   xmmword ptr [rsp + 0x80], xmm4
1421339a6  movaps   xmmword ptr [rsp + 0x70], xmm2
1421339ab  mov      rcx, qword ptr [rbp + 0xdc]
1421339b2  divps    xmm6, xmmword ptr [r8 + 0x10]
1421339b7  mov      rax, rcx
1421339ba  shr      rax, 0x30
1421339be  movaps   xmm8, xmmword ptr [rsp + 0xb0]
1421339c7  movaps   xmm7, xmmword ptr [rsp + 0xc0]
1421339cf  cmp      eax, 0xffff
1421339d4  jne      0x1421339e4
### FUNC 0x1421339d6 0x142133a49 len=115
1421339d6  cmp      ecx, -1
1421339d9  jne      0x1421339e4
1421339db  shr      rcx, 0x20
1421339df  test     cx, cx
1421339e2  je       0x142133a3b
1421339e4  mov      rdx, qword ptr [rbp + 0xdc]
1421339eb  lea      rcx, [rsp + 0x20]
1421339f0  call     0x142cb96d0
1421339f5  lea      r8, [rsp + 0x40]
1421339fa  lea      rdx, [rsp + 0x60]
1421339ff  lea      rcx, [rsp + 0x20]
142133a04  movups   xmm0, xmmword ptr [rax]
142133a07  movaps   xmmword ptr [rsp + 0x40], xmm0
142133a0c  movups   xmm1, xmmword ptr [rax + 0x10]
142133a10  movaps   xmmword ptr [rsp + 0x50], xmm1
142133a15  call     0x142697ac0
142133a1a  movups   xmm0, xmmword ptr [rbx]
142133a1d  movups   xmm1, xmmword ptr [rax]
142133a20  movups   xmm2, xmmword ptr [rax + 0x10]
142133a24  mulps    xmm1, xmm6
142133a27  mulps    xmm2, xmm6
142133a2a  minps    xmm0, xmm1
142133a2d  movups   xmmword ptr [rbx], xmm0
142133a30  movups   xmm0, xmmword ptr [rbx + 0x10]
142133a34  maxps    xmm0, xmm2
142133a37  movups   xmmword ptr [rbx + 0x10], xmm0
142133a3b  xor      esi, esi
142133a3d  cmp      dword ptr [rbp + 0xd8], esi
142133a43  jle      0x142133af7
### FUNC 0x142133a49 0x142133af7 len=174
142133a49  mov      qword ptr [rsp + 0xe0], rdi
142133a51  mov      edi, esi
142133a53  nop      dword ptr [rax]
142133a57  nop      word ptr [rax + rax]
142133a60  mov      rdx, qword ptr [rbp + 0xd0]
142133a67  mov      rcx, qword ptr [rdx + rdi + 8]
142133a6c  mov      rax, rcx
142133a6f  shr      rax, 0x30
142133a73  cmp      eax, 0xffff
142133a78  jne      0x142133a88
142133a7a  cmp      ecx, -1
142133a7d  jne      0x142133a88
142133a7f  shr      rcx, 0x20
142133a83  test     cx, cx
142133a86  je       0x142133add
142133a88  mov      rdx, qword ptr [rdx + rdi + 8]
142133a8d  lea      rcx, [rsp + 0x20]
142133a92  call     0x142cb3b70
142133a97  lea      r8, [rsp + 0x40]
142133a9c  lea      rdx, [rsp + 0x60]
142133aa1  lea      rcx, [rsp + 0x20]
142133aa6  movups   xmm0, xmmword ptr [rax]
142133aa9  movaps   xmmword ptr [rsp + 0x40], xmm0
142133aae  movups   xmm1, xmmword ptr [rax + 0x10]
142133ab2  movaps   xmmword ptr [rsp + 0x50], xmm1
142133ab7  call     0x142697ac0
142133abc  movups   xmm0, xmmword ptr [rbx]
142133abf  movups   xmm1, xmmword ptr [rax]
142133ac2  movups   xmm2, xmmword ptr [rax + 0x10]
142133ac6  mulps    xmm1, xmm6
142133ac9  mulps    xmm2, xmm6
142133acc  minps    xmm0, xmm1
142133acf  movups   xmmword ptr [rbx], xmm0
142133ad2  movups   xmm0, xmmword ptr [rbx + 0x10]
142133ad6  maxps    xmm0, xmm2
142133ad9  movups   xmmword ptr [rbx + 0x10], xmm0
142133add  inc      esi
142133adf  add      rdi, 0x14
142133ae3  cmp      esi, dword ptr [rbp + 0xd8]
142133ae9  jl       0x142133a60
142133aef  mov      rdi, qword ptr [rsp + 0xe0]
### FUNC 0x142133af7 0x142133b07 len=16
142133af7  movaps   xmm6, xmmword ptr [rsp + 0xd0]
142133aff  mov      rsi, qword ptr [rsp + 0x110]
### FUNC 0x142133b07 0x142133b24 len=29
142133b07  mov      rax, rbx
142133b0a  mov      rcx, qword ptr [rsp + 0xa0]
142133b12  xor      rcx, rsp
142133b15  call     0x1426c3d40
142133b1a  add      rsp, 0xe8
142133b21  pop      rbp
142133b22  pop      rbx
142133b23  ret      
### FUNC 0x142133b40 0x142133bc0 len=128
142133b40  mov      qword ptr [rsp + 8], rbx
142133b45  mov      qword ptr [rsp + 0x10], rsi
142133b4a  push     rdi
142133b4b  sub      rsp, 0x30
142133b4f  mov      rbx, rcx
142133b52  mov      rdi, r8
142133b55  mov      rcx, qword ptr [rcx + 0xdc]
142133b5c  mov      rsi, rdx
142133b5f  mov      rax, rcx
142133b62  shr      rax, 0x30
142133b66  cmp      eax, 0xffff
142133b6b  jne      0x142133b8e
142133b6d  cmp      ecx, -1
142133b70  jne      0x142133b8e
142133b72  mov      rax, rcx
142133b75  shr      rax, 0x20
142133b79  test     ax, ax
142133b7c  jne      0x142133b8e
142133b7e  mov      rbx, qword ptr [rsp + 0x40]
142133b83  mov      rsi, qword ptr [rsp + 0x48]
142133b88  add      rsp, 0x30
142133b8c  pop      rdi
142133b8d  ret      
142133b8e  movups   xmm0, xmmword ptr [r9]
142133b92  lea      rdx, [rsp + 0x20]
142133b97  movaps   xmmword ptr [rsp + 0x20], xmm0
142133b9c  call     0x142cb9a50
142133ba1  movups   xmmword ptr [rsi], xmm0
142133ba4  mov      rax, qword ptr [rbx + 0xdc]
142133bab  mov      rbx, qword ptr [rsp + 0x40]
142133bb0  mov      rsi, qword ptr [rsp + 0x48]
142133bb5  mov      qword ptr [rdi], rax
142133bb8  mov      al, 1
142133bba  add      rsp, 0x30
142133bbe  pop      rdi
142133bbf  ret      
### FUNC 0x142133bc0 0x142133bfd len=61
142133bc0  mov      qword ptr [rsp + 0x18], rbp
142133bc5  mov      qword ptr [rsp + 0x20], rsi
142133bca  push     r12
142133bcc  push     r14
142133bce  push     r15
142133bd0  sub      rsp, 0x40
142133bd4  xor      r14d, r14d
142133bd7  movaps   xmmword ptr [rsp + 0x30], xmm6
142133bdc  mov      r12, r9
142133bdf  movss    xmm6, dword ptr [rip + 0xe508f1]
142133be7  mov      rsi, r8
142133bea  mov      rbp, rdx
142133bed  mov      r15, rcx
142133bf0  cmp      dword ptr [rcx + 0xd8], r14d
142133bf7  jle      0x142133cd2
### FUNC 0x142133bfd 0x142133cd2 len=213
142133bfd  mov      qword ptr [rsp + 0x60], rbx
142133c02  mov      qword ptr [rsp + 0x68], rdi
142133c07  mov      edi, r14d
142133c0a  nop      word ptr [rax + rax]
142133c10  mov      rdx, qword ptr [r15 + 0xd0]
142133c17  mov      rcx, qword ptr [rdi + rdx + 8]
142133c1c  mov      rax, rcx
142133c1f  shr      rax, 0x30
142133c23  cmp      eax, 0xffff
142133c28  jne      0x142133c38
142133c2a  cmp      ecx, -1
142133c2d  jne      0x142133c38
142133c2f  shr      rcx, 0x20
142133c33  test     cx, cx
142133c36  je       0x142133cb4
142133c38  mov      rcx, qword ptr [rdi + rdx + 8]
142133c3d  call     0x142cb3e80
142133c42  mov      rbx, rax
142133c45  shr      rax, 0x30
142133c49  cmp      eax, 0xffff
142133c4e  jne      0x142133c61
142133c50  cmp      ebx, -1
142133c53  jne      0x142133c61
142133c55  mov      rax, rbx
142133c58  shr      rax, 0x20
142133c5c  test     ax, ax
142133c5f  je       0x142133cb4
142133c61  movups   xmm0, xmmword ptr [r12]
142133c66  lea      rdx, [rsp + 0x20]
142133c6b  mov      rcx, rbx
142133c6e  movaps   xmmword ptr [rsp + 0x20], xmm0
142133c73  call     0x142cb9a50
142133c78  movaps   xmm2, xmm0
142133c7b  subps    xmm2, xmmword ptr [r12]
142133c80  mulps    xmm2, xmm2
142133c83  movaps   xmm3, xmm2
142133c86  movaps   xmm1, xmm2
142133c89  shufps   xmm3, xmm2, 0x55
142133c8d  shufps   xmm1, xmm2, 0
142133c91  addps    xmm3, xmm1
142133c94  shufps   xmm2, xmm2, 0xaa
142133c98  addps    xmm3, xmm2
142133c9b  comiss   xmm3, xmm6
142133c9e  jae      0x142133caa
142133ca0  movups   xmmword ptr [rbp], xmm0
142133ca4  movaps   xmm6, xmm3
142133ca7  mov      qword ptr [rsi], rbx
142133caa  mov      rcx, rbx
142133cad  call     0x142cb46b0
142133cb2  jmp      0x142133c42
142133cb4  inc      r14d
142133cb7  add      rdi, 0x14
142133cbb  cmp      r14d, dword ptr [r15 + 0xd8]
142133cc2  jl       0x142133c10
142133cc8  mov      rdi, qword ptr [rsp + 0x68]
142133ccd  mov      rbx, qword ptr [rsp + 0x60]
### FUNC 0x142133cd2 0x142133cee len=28
142133cd2  mov      rbp, qword ptr [rsp + 0x70]
142133cd7  xor      al, al
142133cd9  mov      rsi, qword ptr [rsp + 0x78]
142133cde  movaps   xmm6, xmmword ptr [rsp + 0x30]
142133ce3  add      rsp, 0x40
142133ce7  pop      r15
142133ce9  pop      r14
142133ceb  pop      r12
142133ced  ret      
### FUNC 0x142133cf0 0x142133d9d len=173
142133cf0  mov      qword ptr [rsp + 8], rbx
142133cf5  mov      qword ptr [rsp + 0x10], rsi
142133cfa  push     rdi
142133cfb  sub      rsp, 0x20
142133cff  movaps   xmm0, xmmword ptr [rip + 0x115905a]
142133d06  mov      rsi, rcx
142133d09  movups   xmmword ptr [rdx], xmm0
142133d0c  mov      rcx, r8
142133d0f  xorps    xmm0, xmm0
142133d12  mov      rbx, r8
142133d15  movups   xmmword ptr [rdx + 0x10], xmm0
142133d19  mov      rdi, rdx
142133d1c  call     0x142cba920
142133d21  test     al, al
142133d23  je       0x142133d8a
142133d25  mov      rcx, rbx
142133d28  call     0x142cba7a0
142133d2d  cmp      dword ptr [rax + 0x1c], -1
142133d31  movsxd   rcx, dword ptr [rax + 0x18]
142133d35  je       0x142133d50
142133d37  mov      rcx, qword ptr [rsi + 0xa0]
142133d3e  call     0x142cb4770
142133d43  movups   xmmword ptr [rdi + 0x10], xmm0
142133d47  mov      rcx, qword ptr [rsi + 0xa0]
142133d4e  jmp      0x142133d82
142133d50  cmp      ecx, -1
142133d53  je       0x142133d8a
142133d55  lea      rcx, [rcx + rcx*4]
142133d59  lea      rbx, [rcx*4]
142133d61  mov      rcx, qword ptr [rsi + 0xd0]
142133d68  mov      rcx, qword ptr [rcx + rbx + 8]
142133d6d  call     0x142cb4770
142133d72  movups   xmmword ptr [rdi + 0x10], xmm0
142133d76  mov      rcx, qword ptr [rsi + 0xd0]
142133d7d  mov      rcx, qword ptr [rcx + rbx + 8]
142133d82  call     0x142cb48a0
142133d87  movups   xmmword ptr [rdi], xmm0
142133d8a  mov      rbx, qword ptr [rsp + 0x30]
142133d8f  mov      rax, rdi
142133d92  mov      rsi, qword ptr [rsp + 0x38]
142133d97  add      rsp, 0x20
142133d9b  pop      rdi
142133d9c  ret      
### FUNC 0x142133da0 0x142133dfd len=93
142133da0  mov      rax, rsp
142133da3  mov      qword ptr [rax + 0x20], rbx
142133da7  push     rbp
142133da8  push     rsi
142133da9  push     r12
142133dab  push     r14
142133dad  push     r15
142133daf  sub      rsp, 0x160
142133db6  mov      rbx, qword ptr [rcx + 0x88]
142133dbd  mov      r14, r8
142133dc0  movaps   xmmword ptr [rax - 0x38], xmm6
142133dc4  mov      rsi, rdx
142133dc7  movaps   xmmword ptr [rax - 0x48], xmm7
142133dcb  mov      rbp, rcx
142133dce  movaps   xmmword ptr [rax - 0x58], xmm8
142133dd3  cmp      qword ptr [rbx + 0x298], 0
142133ddb  movaps   xmmword ptr [rax - 0x68], xmm9
142133de0  movaps   xmmword ptr [rax - 0x78], xmm10
142133de5  movaps   xmmword ptr [rax - 0x88], xmm11
142133ded  movaps   xmmword ptr [rax - 0x98], xmm12
142133df5  movups   xmm12, xmmword ptr [rbx + 0xd0]
### FUNC 0x142133dfd 0x142133e3e len=65
142133dfd  movaps   xmmword ptr [rax - 0xa8], xmm13
142133e05  movups   xmm13, xmmword ptr [rbx + 0xe0]
142133e0d  movaps   xmmword ptr [rax - 0xc8], xmm15
142133e15  mov      rax, qword ptr [rcx + 0x80]
142133e1c  movups   xmm15, xmmword ptr [rbx + 0xf0]
142133e24  mov      r9, qword ptr [rax + 0x38]
142133e28  mov      rax, qword ptr [r9 + 0x40]
142133e2c  mov      r15, qword ptr [rax + 0x48]
142133e30  je       0x1421340c9
142133e36  lea      rdx, [rsp + 0x80]
### FUNC 0x142133e3e 0x1421340c7 len=649
142133e3e  movaps   xmmword ptr [rsp + 0xd0], xmm14
142133e47  mov      rcx, rbx
142133e4a  call     0x141ffab90
142133e4f  movss    xmm10, dword ptr [rsp + 0x8c]
142133e59  movaps   xmm1, xmm12
142133e5d  movss    xmm11, dword ptr [rsp + 0x80]
142133e67  movaps   xmm2, xmm12
142133e6b  movss    xmm8, dword ptr [rsp + 0x84]
142133e75  movaps   xmm3, xmm11
142133e79  movss    xmm9, dword ptr [rsp + 0x88]
142133e83  movaps   xmm6, xmm11
142133e87  movaps   xmm14, xmmword ptr [rip + 0x18e6b61]
142133e8f  movaps   xmm7, xmm12
142133e93  shufps   xmm1, xmm12, 0xc9
142133e98  movaps   xmm5, xmm13
142133e9c  mulps    xmm5, xmmword ptr [rsp + 0x90]
142133ea4  shufps   xmm6, xmm6, 0xe1
142133ea8  shufps   xmm2, xmm12, 0xd2
142133ead  movss    xmm6, xmm8
142133eb2  shufps   xmm3, xmm3, 0xe1
142133eb6  shufps   xmm11, xmm11, 0xe1
142133ebb  movss    xmm3, xmm8
142133ec0  shufps   xmm7, xmm12, 0xff
142133ec5  movss    xmm11, xmm8
142133eca  shufps   xmm6, xmm6, 0xc6
142133ece  shufps   xmm3, xmm3, 0xc6
142133ed2  movss    xmm6, xmm9
142133ed7  shufps   xmm11, xmm11, 0xc6
142133edc  movss    xmm3, xmm9
142133ee1  movss    xmm11, xmm9
142133ee6  shufps   xmm6, xmm6, 0x27
142133eea  shufps   xmm3, xmm3, 0x27
142133eee  movss    xmm6, xmm10
142133ef3  shufps   xmm11, xmm11, 0x27
142133ef8  movss    xmm3, xmm10
142133efd  shufps   xmm3, xmm3, 0x39
142133f01  movss    xmm11, xmm10
142133f06  shufps   xmm11, xmm11, 0x39
142133f0b  movaps   xmm0, xmm3
142133f0e  shufps   xmm0, xmm3, 0xd2
142133f12  movaps   xmm4, xmm3
142133f15  mulps    xmm1, xmm0
142133f18  movaps   xmm0, xmm3
142133f1b  shufps   xmm0, xmm3, 0xc9
142133f1f  mulps    xmm2, xmm0
142133f22  movaps   xmm0, xmm7
142133f25  mulps    xmm4, xmm12
142133f29  mulps    xmm0, xmm3
142133f2c  subps    xmm2, xmm1
142133f2f  shufps   xmm6, xmm6, 0x39
142133f33  movaps   xmmword ptr [rsp + 0x20], xmm6
142133f38  movaps   xmm1, xmm4
142133f3b  shufps   xmm1, xmm4, 0x55
142133f3f  shufps   xmm6, xmm6, 0xff
142133f43  mulps    xmm7, xmm6
142133f46  mulps    xmm12, xmm6
142133f4a  movaps   xmmword ptr [rsp + 0x20], xmm3
142133f4f  movaps   xmmword ptr [rsp + 0x20], xmm11
142133f55  addps    xmm12, xmm0
142133f59  movaps   xmm0, xmm4
142133f5c  shufps   xmm0, xmm4, 0
142133f60  addps    xmm1, xmm0
142133f63  shufps   xmm4, xmm4, 0xaa
142133f67  movaps   xmm0, xmm15
142133f6b  shufps   xmm0, xmm15, 0xc9
142133f70  addps    xmm2, xmm12
142133f74  addps    xmm1, xmm4
142133f77  andnps   xmm14, xmm2
142133f7b  movaps   xmm2, xmm11
142133f7f  shufps   xmm2, xmm11, 0xd2
142133f84  subps    xmm7, xmm1
142133f87  mulps    xmm0, xmm2
142133f8a  movaps   xmm1, xmm15
142133f8e  shufps   xmm11, xmm11, 0xc9
142133f93  shufps   xmm1, xmm15, 0xd2
142133f98  mulps    xmm1, xmm11
142133f9c  andps    xmm7, xmmword ptr [rip + 0x18e6a4d]
142133fa3  orps     xmm14, xmm7
142133fa7  subps    xmm1, xmm0
142133faa  movaps   xmm0, xmm10
142133fae  shufps   xmm0, xmm0, 0
142133fb2  mulps    xmm0, xmm15
142133fb6  addps    xmm1, xmm0
142133fb9  movaps   xmm0, xmm14
142133fbd  shufps   xmm0, xmm14, 0xaa
142133fc2  mulss    xmm0, xmm0
142133fc6  movaps   xmm6, xmm1
142133fc9  shufps   xmm6, xmm1, 0xd2
142133fcd  shufps   xmm1, xmm1, 0xc9
142133fd1  mulps    xmm1, xmm2
142133fd4  movaps   xmm2, xmm14
142133fd8  mulps    xmm6, xmm11
142133fdc  shufps   xmm2, xmm14, 0xff
142133fe1  mulss    xmm2, xmm2
142133fe5  subps    xmm6, xmm1
142133fe8  movaps   xmm1, xmm14
142133fec  shufps   xmm1, xmm14, 0x55
142133ff1  addss    xmm2, xmm0
142133ff5  mulss    xmm1, xmm1
142133ff9  movaps   xmm0, xmm14
142133ffd  mulps    xmm6, xmmword ptr [rip + 0x1158d7c]
142134004  mulss    xmm0, xmm14
142134009  addps    xmm6, xmm15
14213400d  addss    xmm1, xmm0
142134011  mulps    xmm6, xmmword ptr [rsp + 0x90]
142134019  addss    xmm2, xmm1
14213401d  addps    xmm6, xmmword ptr [rsp + 0xa0]
142134025  comiss   xmm2, dword ptr [rip + 0xe46aa4]
14213402c  jb       0x142134067
14213402e  movaps   xmm12, xmmword ptr [rip + 0x1260e6a]
142134036  movaps   xmm2, xmm14
14213403a  mulps    xmm2, xmm14
14213403e  haddps   xmm2, xmm2
142134042  haddps   xmm2, xmm2
142134046  rsqrtps  xmm1, xmm2
142134049  movaps   xmm0, xmm1
14213404c  mulps    xmm0, xmm1
14213404f  mulps    xmm1, xmmword ptr [rip + 0x1260e5a]
142134056  mulps    xmm0, xmm2
142134059  subps    xmm12, xmm0
14213405d  mulps    xmm12, xmm1
142134061  mulps    xmm12, xmm14
142134065  jmp      0x1421340ab
142134067  movss    xmm12, dword ptr [rip + 0x1158cf0]
142134070  movss    xmm0, dword ptr [rip + 0x1158cec]
142134078  movss    xmm1, dword ptr [rip + 0x1158ce8]
142134080  movss    xmm2, dword ptr [rip + 0x1158ce4]
142134088  shufps   xmm12, xmm12, 0xe1
14213408d  movss    xmm12, xmm0
142134092  shufps   xmm12, xmm12, 0xc6
142134097  movss    xmm12, xmm1
14213409c  shufps   xmm12, xmm12, 0x27
1421340a1  movss    xmm12, xmm2
1421340a6  shufps   xmm12, xmm12, 0x39
1421340ab  movaps   xmm14, xmmword ptr [rsp + 0xd0]
1421340b4  movabs   rax, 0x180000000
1421340be  test     qword ptr [rbx + 0x230], rax
1421340c5  je       0x1421340d1
### FUNC 0x1421340c7 0x142134152 len=139
1421340c7  jmp      0x1421340cd
1421340c9  movaps   xmm6, xmm15
1421340cd  movaps   xmm5, xmm13
1421340d1  movss    xmm1, dword ptr [r15 + 0x120]
1421340da  movss    xmm2, dword ptr [r15 + 0x124]
1421340e3  movaps   xmm15, xmmword ptr [rsp + 0xc0]
1421340ec  movaps   xmm13, xmmword ptr [rsp + 0xe0]
1421340f5  mov      qword ptr [rsp + 0x38], 0
1421340fe  movaps   xmm4, xmmword ptr [rsp + 0x30]
142134103  movss    xmm4, xmm1
142134107  movaps   xmmword ptr [rsp + 0x60], xmm5
14213410c  movss    xmm8, dword ptr [rsp + 0x60]
142134113  shufps   xmm4, xmm4, 0xe1
142134117  movaps   xmm10, xmm8
14213411b  movss    xmm4, xmm2
14213411f  movups   xmmword ptr [rsi], xmm12
142134123  shufps   xmm4, xmm4, 0xe1
142134127  movups   xmmword ptr [rsi + 0x10], xmm5
14213412b  movups   xmmword ptr [rsi + 0x20], xmm6
14213412f  mov      rcx, qword ptr [rbp + 0xa0]
142134136  mov      rax, rcx
142134139  shufps   xmm10, xmm10, 0
14213413e  shr      rax, 0x30
142134142  movaps   xmmword ptr [rsp + 0x30], xmm4
142134147  mulps    xmm4, xmm10
14213414b  cmp      eax, 0xffff
142134150  jne      0x142134169
### FUNC 0x142134152 0x142134268 len=278
142134152  cmp      ecx, -1
142134155  jne      0x142134169
142134157  shr      rcx, 0x20
14213415b  test     cx, cx
14213415e  jne      0x142134169
142134160  movaps   xmm0, xmmword ptr [rip + 0x1158bd9]
142134167  jmp      0x14213418a
142134169  movss    dword ptr [rsp + 0x30], xmm8
142134170  movss    dword ptr [rsp + 0x34], xmm8
142134177  movss    dword ptr [rsp + 0x38], xmm8
14213417e  movss    dword ptr [rsp + 0x3c], xmm8
142134185  movaps   xmm0, xmmword ptr [rsp + 0x30]
14213418a  movups   xmmword ptr [rsi + 0x10], xmm0
14213418e  movaps   xmm1, xmm12
142134192  shufps   xmm1, xmm12, 0xaa
142134197  movaps   xmm0, xmm12
14213419b  shufps   xmm0, xmm12, 0x55
1421341a0  movaps   xmm3, xmm12
1421341a4  shufps   xmm3, xmm12, 0xff
1421341a9  xor      r12d, r12d
1421341ac  shufps   xmm12, xmm12, 0xe1
1421341b1  movss    xmm12, xmm0
1421341b6  movaps   xmm0, xmm4
1421341b9  shufps   xmm0, xmm4, 0xc9
1421341bd  shufps   xmm12, xmm12, 0xc6
1421341c2  movss    xmm12, xmm1
1421341c7  movaps   xmm1, xmm4
1421341ca  shufps   xmm1, xmm4, 0xd2
1421341ce  shufps   xmm12, xmm12, 0x27
1421341d3  movss    xmm12, xmm3
1421341d8  shufps   xmm12, xmm12, 0x39
1421341dd  movaps   xmm2, xmm12
1421341e1  movaps   xmmword ptr [rsp + 0x20], xmm12
1421341e7  shufps   xmm2, xmm12, 0xd2
1421341ec  mulps    xmm0, xmm2
1421341ef  shufps   xmm12, xmm12, 0xc9
1421341f4  mulps    xmm1, xmm12
1421341f8  subps    xmm1, xmm0
1421341fb  movaps   xmm0, xmm3
1421341fe  shufps   xmm0, xmm0, 0
142134202  mulps    xmm0, xmm4
142134205  addps    xmm1, xmm0
142134208  movaps   xmm0, xmm1
14213420b  shufps   xmm0, xmm1, 0xd2
14213420f  mulps    xmm0, xmm12
142134213  shufps   xmm1, xmm1, 0xc9
142134217  mulps    xmm1, xmm2
14213421a  subps    xmm0, xmm1
14213421d  mulps    xmm0, xmmword ptr [rip + 0x1158b5c]
142134224  addps    xmm0, xmm4
142134227  addps    xmm0, xmm6
14213422a  movups   xmmword ptr [r14], xmm0
14213422e  movaps   xmm0, xmm8
142134232  mulss    xmm0, dword ptr [r15 + 0x170]
14213423b  movss    dword ptr [r14 + 0x10], xmm0
142134241  cmp      dword ptr [rbp + 0xd8], r12d
142134248  jle      0x1421344b7
14213424e  movss    xmm11, dword ptr [rip + 0xe4688d]
142134257  lea      rbx, [rsi + 0x50]
14213425b  movss    xmm12, dword ptr [rip + 0xe50eb0]
142134264  add      r14, 0x30
### FUNC 0x142134268 0x1421344b7 len=591
142134268  mov      qword ptr [rsp + 0x198], rdi
142134270  mov      rdx, 0xffffffffffffffb0
142134277  xor      edi, edi
142134279  mov      qword ptr [rsp + 0x1a0], r13
142134281  sub      rdx, rsi
142134284  mov      qword ptr [rsp + 0x190], rdx
14213428c  nop      dword ptr [rax]
142134290  mov      rsi, qword ptr [rbp + 0xd0]
142134297  mov      rcx, qword ptr [rdi + rsi + 8]
14213429c  mov      rax, rcx
14213429f  shr      rax, 0x30
1421342a3  cmp      eax, 0xffff
1421342a8  jne      0x1421342ec
1421342aa  cmp      ecx, -1
1421342ad  jne      0x1421342ec
1421342af  shr      rcx, 0x20
1421342b3  test     cx, cx
1421342b6  jne      0x1421342ec
1421342b8  movaps   xmm0, xmmword ptr [rip + 0x1158a81]
1421342bf  movups   xmmword ptr [rbx], xmm0
1421342c2  movaps   xmm1, xmmword ptr [rip + 0x18e6777]
1421342c9  movups   xmmword ptr [rbx - 0x20], xmm1
1421342cd  xorps    xmm1, xmm1
1421342d0  movaps   xmm0, xmmword ptr [rip + 0x1158a69]
1421342d7  movups   xmmword ptr [rbx - 0x10], xmm0
1421342db  mov      dword ptr [r14], 0
1421342e2  movups   xmmword ptr [r14 - 0x10], xmm1
1421342e7  jmp      0x14213448b
1421342ec  mov      rcx, qword ptr [r15 + 0xf8]
1421342f3  lea      r13, [rbx + rdx]
1421342f7  cmp      qword ptr [r15 + 0x100], 1
1421342ff  mov      qword ptr [rsp + 0x38], 0
142134308  movaps   xmm6, xmmword ptr [rsp + 0x30]
14213430d  lea      rax, [rcx + 8]
142134311  cmovne   rcx, rax
142134315  mov      rax, qword ptr [rcx]
142134318  mov      rcx, qword ptr [rdi + rsi + 8]
14213431d  movss    xmm0, dword ptr [rax + r13 + 0x18]
142134324  movss    xmm1, dword ptr [rax + r13 + 0x1c]
14213432b  movss    xmm6, xmm0
14213432f  shufps   xmm6, xmm6, 0xe1
142134333  movss    xmm6, xmm1
142134337  shufps   xmm6, xmm6, 0xe1
14213433b  movaps   xmmword ptr [rsp + 0x30], xmm6
142134340  mulps    xmm6, xmm10
142134344  call     0x142cb4770
142134349  mov      rcx, qword ptr [rdi + rsi + 8]
14213434e  movaps   xmm9, xmm0
142134352  call     0x142cb48a0
142134357  cmp      byte ptr [rdi + rsi + 4], 0
14213435c  movaps   xmm7, xmm0
14213435f  movaps   xmmword ptr [rsp + 0xb0], xmm0
142134367  je       0x1421343d0
142134369  mov      rcx, qword ptr [rdi + rsi + 8]
14213436e  call     0x142cb3e00
142134373  movss    xmm1, dword ptr [rdi + rsi]
142134378  movaps   xmm3, xmm0
14213437b  divss    xmm1, dword ptr [rbp + 0x30]
142134380  movaps   xmm2, xmm11
142134384  subss    xmm2, xmm1
142134388  mulss    xmm2, xmm12
14213438d  addss    xmm2, xmm1
142134391  movaps   xmm1, xmm9
142134395  subps    xmm1, xmm3
142134398  mulss    xmm2, xmm8
14213439d  movss    dword ptr [rsp + 0x40], xmm2
1421343a3  movss    dword ptr [rsp + 0x44], xmm2
1421343a9  movss    dword ptr [rsp + 0x48], xmm2
1421343af  movss    dword ptr [rsp + 0x4c], xmm2
1421343b5  movaps   xmm0, xmmword ptr [rsp + 0x40]
1421343ba  movups   xmmword ptr [rbx - 0x10], xmm0
1421343be  movaps   xmm0, xmm2
1421343c1  shufps   xmm0, xmm0, 0
1421343c5  mulps    xmm1, xmm0
1421343c8  addps    xmm1, xmm3
1421343cb  movups   xmmword ptr [rbx], xmm1
1421343ce  jmp      0x1421343f9
1421343d0  movss    dword ptr [rsp + 0x20], xmm8
1421343d7  movss    dword ptr [rsp + 0x24], xmm8
1421343de  movss    dword ptr [rsp + 0x28], xmm8
1421343e5  movss    dword ptr [rsp + 0x2c], xmm8
1421343ec  movaps   xmm0, xmmword ptr [rsp + 0x20]
1421343f1  movups   xmmword ptr [rbx - 0x10], xmm0
1421343f5  movups   xmmword ptr [rbx], xmm9
1421343f9  mov      rdx, qword ptr [rsp + 0x190]
142134401  movaps   xmm2, xmm7
142134404  movups   xmmword ptr [rbx - 0x20], xmm7
142134408  movaps   xmm1, xmm6
14213440b  shufps   xmm1, xmm6, 0xd2
14213440f  movaps   xmm0, xmm6
142134412  shufps   xmm0, xmm6, 0xc9
142134416  shufps   xmm2, xmm7, 0xd2
14213441a  mulps    xmm0, xmm2
14213441d  shufps   xmm7, xmm7, 0xc9
142134421  mulps    xmm1, xmm7
142134424  subps    xmm1, xmm0
142134427  movss    xmm0, dword ptr [rsp + 0xbc]
142134430  shufps   xmm0, xmm0, 0
142134434  mulps    xmm0, xmm6
142134437  addps    xmm1, xmm0
14213443a  movaps   xmm0, xmm1
14213443d  shufps   xmm0, xmm1, 0xd2
142134441  mulps    xmm0, xmm7
142134444  shufps   xmm1, xmm1, 0xc9
142134448  mulps    xmm1, xmm2
14213444b  subps    xmm0, xmm1
14213444e  mulps    xmm0, xmmword ptr [rip + 0x115892b]
142134455  addps    xmm0, xmm6
142134458  addps    xmm0, xmm9
14213445c  movups   xmmword ptr [r14 - 0x10], xmm0
142134461  movaps   xmm0, xmm8
142134465  mov      rcx, qword ptr [r15 + 0xf8]
14213446c  cmp      qword ptr [r15 + 0x100], 1
142134474  lea      rax, [rcx + 8]
142134478  cmovne   rcx, rax
14213447c  mov      rax, qword ptr [rcx]
14213447f  mulss    xmm0, dword ptr [rax + r13 + 0x20]
142134486  movss    dword ptr [r14], xmm0
14213448b  inc      r12d
14213448e  add      rdi, 0x14
142134492  add      rbx, 0x30
142134496  add      r14, 0x20
14213449a  cmp      r12d, dword ptr [rbp + 0xd8]
1421344a1  jl       0x142134290
1421344a7  mov      r13, qword ptr [rsp + 0x1a0]
1421344af  mov      rdi, qword ptr [rsp + 0x198]
### FUNC 0x1421344b7 0x1421344f2 len=59
1421344b7  lea      r11, [rsp + 0x160]
1421344bf  mov      rbx, qword ptr [r11 + 0x48]
1421344c3  movaps   xmm6, xmmword ptr [r11 - 0x10]
1421344c8  movaps   xmm7, xmmword ptr [r11 - 0x20]
1421344cd  movaps   xmm8, xmmword ptr [r11 - 0x30]
1421344d2  movaps   xmm9, xmmword ptr [r11 - 0x40]
1421344d7  movaps   xmm10, xmmword ptr [r11 - 0x50]
1421344dc  movaps   xmm11, xmmword ptr [r11 - 0x60]
1421344e1  movaps   xmm12, xmmword ptr [r11 - 0x70]
1421344e6  mov      rsp, r11
1421344e9  pop      r15
1421344eb  pop      r14
1421344ed  pop      r12
1421344ef  pop      rsi
1421344f0  pop      rbp
1421344f1  ret      
### FUNC 0x142134530 0x14213469b len=363
142134530  push     rbp
142134532  push     rbx
142134533  push     rsi
142134534  push     r12
142134536  push     r13
142134538  push     r15
14213453a  lea      rbp, [rsp - 8]
14213453f  sub      rsp, 0x108
142134546  mov      rax, qword ptr [rip + 0x19919f3]
14213454d  xor      rax, rsp
142134550  mov      qword ptr [rbp - 0x20], rax
142134554  mov      rax, qword ptr [r8]
142134557  xor      esi, esi
142134559  movaps   xmm0, xmmword ptr [rip + 0xe587f0]
142134560  mov      r15, rcx
142134563  movups   xmm1, xmmword ptr [r8 + 0x460]
14213456b  xor      r12b, r12b
14213456e  mov      qword ptr [rsp + 0x78], rax
142134573  mov      rbx, rdx
142134576  mov      rax, qword ptr [r8 + 0x490]
14213457d  mov      qword ptr [rsp + 0x48], rax
142134582  mov      eax, dword ptr [r8 + 0x498]
142134589  mov      dword ptr [rsp + 0x50], eax
14213458d  mov      rax, qword ptr [rcx + 0x80]
142134594  mov      rcx, qword ptr [rcx + 0xa0]
14213459b  movaps   xmmword ptr [rsp + 0x60], xmm0
1421345a0  movups   xmm0, xmmword ptr [r8 + 0x450]
1421345a8  movaps   xmmword ptr [rsp + 0x20], xmm0
1421345ad  movss    xmm0, dword ptr [r8 + 0x480]
1421345b6  movss    dword ptr [rsp + 0x70], xmm0
1421345bc  movss    dword ptr [rsp + 0x40], xmm3
1421345c2  mov      dword ptr [rsp + 0x74], 0x3ba3d70a
1421345ca  mov      qword ptr [rbp - 0x80], rsi
1421345ce  mov      word ptr [rbp - 0x70], si
1421345d2  movaps   xmmword ptr [rsp + 0x30], xmm1
1421345d7  mov      r13, qword ptr [rax + 8]
1421345db  movabs   rax, 0x1e2421a4798a328
1421345e5  add      r13, rax
1421345e8  movabs   rax, 0xe1379e3cb308170d
1421345f2  ror      r13, 0x22
1421345f6  xor      r13, rax
1421345f9  mov      rax, rcx
1421345fc  shr      rax, 0x30
142134600  ror      r13, 0x2b
142134604  cmp      eax, 0xffff
142134609  jne      0x142134619
14213460b  cmp      ecx, -1
14213460e  jne      0x142134619
142134610  shr      rcx, 0x20
142134614  test     cx, cx
142134617  je       0x14213468e
142134619  mov      rcx, qword ptr [r15 + 0xa0]
142134620  call     0x142cb4ba0
142134625  test     al, al
142134627  je       0x14213468e
142134629  mov      rcx, qword ptr [r15 + 0xa0]
142134630  lea      r8, [rsp + 0x20]
142134635  lea      rdx, [rbp - 0x60]
142134639  call     0x142cb4d40
14213463e  test     al, al
142134640  je       0x14213468e
142134642  mov      rax, qword ptr [rbp - 0x30]
142134646  mov      r12b, 1
142134649  movss    xmm2, dword ptr [rbp - 0x40]
14213464e  movaps   xmm0, xmmword ptr [rbp - 0x50]
142134652  movaps   xmm1, xmmword ptr [rbp - 0x60]
142134656  movss    dword ptr [rbx + 0x30], xmm2
14213465b  mov      qword ptr [rbx + 0x20], r13
14213465f  movups   xmmword ptr [rbx + 0x10], xmm0
142134663  movups   xmmword ptr [rbx], xmm1
142134666  mov      qword ptr [rbx + 0x28], rax
14213466a  movzx    eax, word ptr [rbp - 0x38]
14213466e  mov      word ptr [rbx + 0x3c], ax
142134672  movzx    eax, word ptr [rbp - 0x36]
142134676  mov      word ptr [rbx + 0x3e], ax
14213467a  movzx    eax, word ptr [rbp - 0x34]
14213467e  mov      word ptr [rbx + 0x38], ax
142134682  mov      eax, dword ptr [rbp - 0x3c]
142134685  mov      dword ptr [rbx + 0x34], eax
142134688  movss    dword ptr [rsp + 0x40], xmm2
14213468e  cmp      dword ptr [r15 + 0xd8], esi
142134695  jle      0x14213476b
### FUNC 0x14213469b 0x14213476b len=208
14213469b  mov      qword ptr [rsp + 0x100], rdi
1421346a3  mov      qword ptr [rsp + 0xf8], r14
1421346ab  mov      r14, rsi
1421346ae  nop      
1421346b0  mov      rax, qword ptr [r15 + 0xd0]
1421346b7  mov      rdi, qword ptr [r14 + rax + 8]
1421346bc  mov      rax, rdi
1421346bf  shr      rax, 0x30
1421346c3  cmp      eax, 0xffff
1421346c8  jne      0x1421346db
1421346ca  cmp      edi, -1
1421346cd  jne      0x1421346db
1421346cf  mov      rax, rdi
1421346d2  shr      rax, 0x20
1421346d6  test     ax, ax
1421346d9  je       0x142134748
1421346db  mov      rcx, rdi
1421346de  call     0x142cb4ba0
1421346e3  test     al, al
1421346e5  je       0x142134748
1421346e7  lea      r8, [rsp + 0x20]
1421346ec  mov      rcx, rdi
1421346ef  lea      rdx, [rbp - 0x60]
1421346f3  call     0x142cb4d40
1421346f8  test     al, al
1421346fa  je       0x142134748
1421346fc  mov      rax, qword ptr [rbp - 0x30]
142134700  mov      r12b, 1
142134703  movss    xmm2, dword ptr [rbp - 0x40]
142134708  movaps   xmm0, xmmword ptr [rbp - 0x50]
14213470c  movaps   xmm1, xmmword ptr [rbp - 0x60]
142134710  movups   xmmword ptr [rbx + 0x10], xmm0
142134714  movups   xmmword ptr [rbx], xmm1
142134717  mov      qword ptr [rbx + 0x28], rax
14213471b  movzx    eax, word ptr [rbp - 0x38]
14213471f  mov      word ptr [rbx + 0x3c], ax
142134723  movzx    eax, word ptr [rbp - 0x36]
142134727  mov      word ptr [rbx + 0x3e], ax
14213472b  movzx    eax, word ptr [rbp - 0x34]
14213472f  mov      word ptr [rbx + 0x38], ax
142134733  mov      eax, dword ptr [rbp - 0x3c]
142134736  mov      dword ptr [rbx + 0x34], eax
142134739  movss    dword ptr [rbx + 0x30], xmm2
14213473e  movss    dword ptr [rsp + 0x40], xmm2
142134744  mov      qword ptr [rbx + 0x20], r13
142134748  inc      esi
14213474a  add      r14, 0x14
14213474e  cmp      esi, dword ptr [r15 + 0xd8]
142134755  jl       0x1421346b0
14213475b  mov      r14, qword ptr [rsp + 0xf8]
142134763  mov      rdi, qword ptr [rsp + 0x100]
### FUNC 0x14213476b 0x14213478c len=33
14213476b  movzx    eax, r12b
14213476f  mov      rcx, qword ptr [rbp - 0x20]
142134773  xor      rcx, rsp
142134776  call     0x1426c3d40
14213477b  add      rsp, 0x108
142134782  pop      r15
142134784  pop      r13
142134786  pop      r12
142134788  pop      rsi
142134789  pop      rbx
14213478a  pop      rbp
14213478b  ret      
### FUNC 0x142134790 0x1421347ac len=28
142134790  push     rbx
142134792  sub      rsp, 0x20
142134796  mov      rax, qword ptr [rcx]
142134799  mov      rbx, rcx
14213479c  call     qword ptr [rax + 0x28]
14213479f  and      byte ptr [rbx + 0xac], 0xfd
1421347a6  add      rsp, 0x20
1421347aa  pop      rbx
1421347ab  ret      
### FUNC 0x1421347b0 0x14213486e len=190
1421347b0  mov      qword ptr [rsp + 0x10], rbx
1421347b5  mov      qword ptr [rsp + 0x18], rsi
1421347ba  mov      qword ptr [rsp + 0x20], rdi
1421347bf  push     rbp
1421347c0  lea      rbp, [rsp - 0x160]
1421347c8  sub      rsp, 0x260
1421347cf  mov      rax, qword ptr [rip + 0x199176a]
1421347d6  xor      rax, rsp
1421347d9  mov      qword ptr [rbp + 0xb0], rax
1421347e0  mov      rax, qword ptr [rcx]
1421347e3  mov      rdi, rcx
1421347e6  call     qword ptr [rax + 0x28]
1421347e9  or       byte ptr [rdi + 0xac], 2
1421347f0  lea      r8, [rdi + 0xaa]
1421347f7  mov      rax, qword ptr [rdi + 0x80]
1421347fe  lea      rdx, [rbp - 0x50]
142134802  mov      rcx, qword ptr [rax + 0x38]
142134806  mov      rax, qword ptr [rcx + 0x40]
14213480a  mov      rsi, qword ptr [rax + 0x48]
14213480e  mov      rax, qword ptr [rsi + 0xf0]
142134815  mov      qword ptr [rdi + 0x90], rax
14213481c  mov      rax, qword ptr [rdi + 0x88]
142134823  mov      rbx, qword ptr [rax + 0x250]
14213482a  call     0x141b5cfb0
14213482f  movzx    eax, word ptr [rbp - 0x50]
142134833  lea      rdx, [rsp + 0x20]
142134838  mov      ecx, 0x7fff
14213483d  and      ax, cx
142134840  mov      rcx, rbx
142134843  mov      word ptr [rdi + 0xa8], ax
14213484a  call     0x14202f800
14213484f  movzx    ecx, word ptr [rax]
142134852  mov      eax, 0xffff
142134857  mov      word ptr [rdi + 0x9c], cx
14213485e  cmp      cx, ax
142134861  je       0x142134ece
142134867  mov      rbx, qword ptr [rdi + 0x88]
### FUNC 0x14213486e 0x1421348a0 len=50
14213486e  movaps   xmmword ptr [rsp + 0x250], xmm6
142134876  movaps   xmmword ptr [rsp + 0x240], xmm7
14213487e  movaps   xmmword ptr [rsp + 0x230], xmm8
142134887  cmp      qword ptr [rbx + 0x298], 0
14213488f  movaps   xmmword ptr [rsp + 0x1f0], xmm12
142134898  movups   xmm12, xmmword ptr [rbx + 0xd0]
### FUNC 0x1421348a0 0x1421348c8 len=40
1421348a0  movaps   xmmword ptr [rsp + 0x1e0], xmm13
1421348a9  movups   xmm13, xmmword ptr [rbx + 0xe0]
1421348b1  movaps   xmmword ptr [rsp + 0x1c0], xmm15
1421348ba  movups   xmm15, xmmword ptr [rbx + 0xf0]
1421348c2  je       0x142134b7b
### FUNC 0x1421348c8 0x142134ae0 len=536
1421348c8  movaps   xmmword ptr [rsp + 0x220], xmm9
1421348d1  lea      rdx, [rbp - 0x40]
1421348d5  movaps   xmmword ptr [rsp + 0x210], xmm10
1421348de  mov      rcx, rbx
1421348e1  movaps   xmmword ptr [rsp + 0x200], xmm11
1421348ea  movaps   xmmword ptr [rsp + 0x1d0], xmm14
1421348f3  call     0x141ffab90
1421348f8  movss    xmm11, dword ptr [rbp - 0x40]
1421348fe  movaps   xmm0, xmm12
142134902  movss    xmm8, dword ptr [rbp - 0x3c]
142134908  movaps   xmm3, xmm11
14213490c  movss    xmm9, dword ptr [rbp - 0x38]
142134912  movaps   xmm7, xmm11
142134916  movss    xmm10, dword ptr [rbp - 0x34]
14213491c  movaps   xmm6, xmm12
142134920  movaps   xmm14, xmmword ptr [rip + 0x18e60c8]
142134928  movaps   xmm5, xmm12
14213492c  shufps   xmm7, xmm7, 0xe1
142134930  shufps   xmm0, xmm12, 0xd2
142134935  movss    xmm7, xmm8
14213493a  shufps   xmm7, xmm7, 0xc6
14213493e  shufps   xmm3, xmm3, 0xe1
142134942  movss    xmm7, xmm9
142134947  movss    xmm3, xmm8
14213494c  shufps   xmm11, xmm11, 0xe1
142134951  shufps   xmm7, xmm7, 0x27
142134955  movss    xmm11, xmm8
14213495a  shufps   xmm3, xmm3, 0xc6
14213495e  movss    xmm7, xmm10
142134963  shufps   xmm7, xmm7, 0x39
142134967  movss    xmm3, xmm9
14213496c  movaps   xmmword ptr [rbp + 0xa0], xmm7
142134973  shufps   xmm11, xmm11, 0xc6
142134978  shufps   xmm7, xmm7, 0xff
14213497c  movss    xmm11, xmm9
142134981  shufps   xmm6, xmm12, 0xff
142134986  shufps   xmm3, xmm3, 0x27
14213498a  movss    xmm3, xmm10
14213498f  shufps   xmm11, xmm11, 0x27
142134994  shufps   xmm3, xmm3, 0x39
142134998  movss    xmm11, xmm10
14213499d  mulps    xmm5, xmm3
1421349a0  movaps   xmm2, xmm3
1421349a3  shufps   xmm2, xmm3, 0xc9
1421349a7  movaps   xmm1, xmm3
1421349aa  mulps    xmm2, xmm0
1421349ad  movaps   xmm0, xmm12
1421349b1  shufps   xmm1, xmm3, 0xd2
1421349b5  shufps   xmm0, xmm12, 0xc9
1421349ba  mulps    xmm1, xmm0
1421349bd  movaps   xmm0, xmm7
1421349c0  mulps    xmm0, xmm12
1421349c4  mulps    xmm7, xmm6
1421349c7  subps    xmm2, xmm1
1421349ca  shufps   xmm11, xmm11, 0x39
1421349cf  movaps   xmmword ptr [rbp + 0xa0], xmm3
1421349d6  movaps   xmm1, xmm5
1421349d9  shufps   xmm1, xmm5, 0x55
1421349dd  mulps    xmm3, xmm6
1421349e0  movaps   xmm6, xmmword ptr [rbp - 0x30]
1421349e4  movaps   xmmword ptr [rbp + 0xa0], xmm11
1421349ec  mulps    xmm6, xmm13
1421349f0  addps    xmm0, xmm3
1421349f3  addps    xmm2, xmm0
1421349f6  movaps   xmm0, xmm5
1421349f9  shufps   xmm0, xmm5, 0
1421349fd  addps    xmm1, xmm0
142134a00  shufps   xmm5, xmm5, 0xaa
142134a04  movaps   xmm0, xmm15
142134a08  shufps   xmm0, xmm15, 0xc9
142134a0d  andnps   xmm14, xmm2
142134a11  movaps   xmm2, xmm11
142134a15  shufps   xmm2, xmm11, 0xd2
142134a1a  addps    xmm1, xmm5
142134a1d  shufps   xmm11, xmm11, 0xc9
142134a22  subps    xmm7, xmm1
142134a25  movaps   xmm1, xmm15
142134a29  shufps   xmm1, xmm15, 0xd2
142134a2e  mulps    xmm1, xmm11
142134a32  andps    xmm7, xmmword ptr [rip + 0x18e5fb7]
142134a39  orps     xmm14, xmm7
142134a3d  movaps   xmm9, xmmword ptr [rsp + 0x220]
142134a46  mulps    xmm0, xmm2
142134a49  subps    xmm1, xmm0
142134a4c  movaps   xmm0, xmm10
142134a50  movaps   xmm10, xmmword ptr [rsp + 0x210]
142134a59  shufps   xmm0, xmm0, 0
142134a5d  mulps    xmm0, xmm15
142134a61  addps    xmm1, xmm0
142134a64  movaps   xmm0, xmm14
142134a68  shufps   xmm0, xmm14, 0xaa
142134a6d  mulss    xmm0, xmm0
142134a71  movaps   xmm8, xmm1
142134a75  shufps   xmm8, xmm1, 0xd2
142134a7a  mulps    xmm8, xmm11
142134a7e  movaps   xmm11, xmmword ptr [rsp + 0x200]
142134a87  shufps   xmm1, xmm1, 0xc9
142134a8b  mulps    xmm1, xmm2
142134a8e  movaps   xmm2, xmm14
142134a92  shufps   xmm2, xmm14, 0xff
142134a97  mulss    xmm2, xmm2
142134a9b  subps    xmm8, xmm1
142134a9f  movaps   xmm1, xmm14
142134aa3  shufps   xmm1, xmm14, 0x55
142134aa8  addss    xmm2, xmm0
142134aac  mulss    xmm1, xmm1
142134ab0  movaps   xmm0, xmm14
142134ab4  mulps    xmm8, xmmword ptr [rip + 0x11582c4]
142134abc  mulss    xmm0, xmm14
142134ac1  addps    xmm8, xmm15
142134ac5  addss    xmm1, xmm0
142134ac9  mulps    xmm8, xmmword ptr [rbp - 0x30]
142134ace  addss    xmm2, xmm1
142134ad2  addps    xmm8, xmmword ptr [rbp - 0x20]
142134ad7  comiss   xmm2, dword ptr [rip + 0xe45ff2]
142134ade  jb       0x142134b19
### FUNC 0x142134ae0 0x142134b79 len=153
142134ae0  movaps   xmm12, xmmword ptr [rip + 0x12603b8]
142134ae8  movaps   xmm2, xmm14
142134aec  mulps    xmm2, xmm14
142134af0  haddps   xmm2, xmm2
142134af4  haddps   xmm2, xmm2
142134af8  rsqrtps  xmm1, xmm2
142134afb  movaps   xmm0, xmm1
142134afe  mulps    xmm0, xmm1
142134b01  mulps    xmm1, xmmword ptr [rip + 0x12603a8]
142134b08  mulps    xmm0, xmm2
142134b0b  subps    xmm12, xmm0
142134b0f  mulps    xmm12, xmm1
142134b13  mulps    xmm12, xmm14
142134b17  jmp      0x142134b5d
142134b19  movss    xmm12, dword ptr [rip + 0x115823e]
142134b22  movss    xmm0, dword ptr [rip + 0x115823a]
142134b2a  movss    xmm1, dword ptr [rip + 0x1158236]
142134b32  movss    xmm2, dword ptr [rip + 0x1158232]
142134b3a  shufps   xmm12, xmm12, 0xe1
142134b3f  movss    xmm12, xmm0
142134b44  shufps   xmm12, xmm12, 0xc6
142134b49  movss    xmm12, xmm1
142134b4e  shufps   xmm12, xmm12, 0x27
142134b53  movss    xmm12, xmm2
142134b58  shufps   xmm12, xmm12, 0x39
142134b5d  movaps   xmm14, xmmword ptr [rsp + 0x1d0]
142134b66  movabs   rax, 0x180000000
142134b70  test     qword ptr [rbx + 0x230], rax
142134b77  je       0x142134b83
### FUNC 0x142134b79 0x142134ba2 len=41
142134b79  jmp      0x142134b7f
142134b7b  movaps   xmm8, xmm15
142134b7f  movaps   xmm6, xmm13
142134b83  movss    xmm7, dword ptr [rip + 0xe45f59]
142134b8b  comiss   xmm6, xmm7
142134b8e  movaps   xmm15, xmmword ptr [rsp + 0x1c0]
142134b97  movaps   xmm13, xmmword ptr [rsp + 0x1e0]
142134ba0  jae      0x142134c16
### FUNC 0x142134ba2 0x142134e17 len=629
142134ba2  mov      rax, qword ptr [rdi + 0x80]
142134ba9  lea      rdx, [rip + 0x2053578]
142134bb0  mov      rcx, qword ptr [rax + 8]
142134bb4  movabs   rax, 0x1e2421a4798a328
142134bbe  add      rcx, rax
142134bc1  movabs   rax, 0xe1379e3cb308170d
142134bcb  ror      rcx, 0x22
142134bcf  xor      rcx, rax
142134bd2  ror      rcx, 0x2b
142134bd6  movups   xmm0, xmmword ptr [rcx + 0x18]
142134bda  lea      rcx, [rbp + 0xa0]
142134be1  movups   xmmword ptr [rbp + 0xa0], xmm0
142134be8  call     0x1407ba840
142134bed  test     al, al
142134bef  jne      0x142134c13
142134bf1  lea      rcx, [rbp - 0x40]
142134bf5  call     0x141bb8e80
142134bfa  lea      rdx, [rbp - 0x40]
142134bfe  lea      rcx, [rbp + 0xa0]
142134c05  call     0x141c5bc40
142134c0a  lea      rcx, [rbp - 0x40]
142134c0e  call     0x141bb8ea0
142134c13  movaps   xmm6, xmm7
142134c16  lea      rcx, [rdi + 8]
142134c1a  movaps   xmm2, xmm6
142134c1d  mov      rdx, rsi
142134c20  call     0x142132cf0
142134c25  xorps    xmm0, xmm0
142134c28  lea      rdx, [rsi + 8]
142134c2c  xor      ebx, ebx
142134c2e  lea      rcx, [rbp - 0x10]
142134c32  movdqu   xmmword ptr [rbp - 0x10], xmm0
142134c37  mov      qword ptr [rbp], rbx
142134c3b  movdqu   xmmword ptr [rbp + 8], xmm0
142134c40  mov      dword ptr [rbp + 0x18], ebx
142134c43  call     0x141b53af0
142134c48  movss    xmm0, dword ptr [rdi + 0x3c]
142134c4d  lea      rax, [rbp - 0x10]
142134c51  mulss    xmm0, dword ptr [rip + 0xe4c207]
142134c59  xorps    xmm2, xmm2
142134c5c  mov      ecx, 0x100
142134c61  cmp      byte ptr [rdi + 0x78], bl
142134c64  movss    xmm1, dword ptr [rdi + 0x40]
142134c69  movss    xmm2, xmm6
142134c6d  maxss    xmm2, dword ptr [rip + 0xe5049f]
142134c75  movss    dword ptr [rsp + 0x74], xmm0
142134c7b  mov      edx, 0xffffffff
142134c80  movss    xmm0, dword ptr [rdi + 0x44]
142134c85  mov      qword ptr [rbp - 0x60], rax
142134c89  mov      eax, 0x20
142134c8e  cmovne   ax, cx
142134c92  movss    dword ptr [rsp + 0x60], xmm0
142134c98  movss    xmm0, dword ptr [rdi + 0x48]
142134c9d  movzx    ecx, word ptr [rdi + 0x9c]
142134ca4  movss    dword ptr [rsp + 0x50], xmm0
142134caa  movss    xmm0, dword ptr [rdi + 0x4c]
142134caf  movss    dword ptr [rsp + 0x5c], xmm1
142134cb5  movss    xmm1, dword ptr [rdi + 0x50]
142134cba  mov      word ptr [rbp - 0x78], ax
142134cbe  movzx    eax, word ptr [rdi + 0xa]
142134cc2  movss    dword ptr [rsp + 0x54], xmm0
142134cc8  movss    xmm0, dword ptr [rdi + 0x5c]
142134ccd  movss    dword ptr [rsp + 0x58], xmm1
142134cd3  movss    xmm1, dword ptr [rdi + 0x58]
142134cd8  mov      word ptr [rbp - 0x76], ax
142134cdc  mov      rax, qword ptr [rdi + 0x88]
142134ce3  mov      dword ptr [rbp + 0x84], edx
142134ce9  lea      rdx, [rbp + 0x50]
142134ced  movss    dword ptr [rbp - 0x7c], xmm0
142134cf2  movss    dword ptr [rbp - 0x68], xmm2
142134cf7  movss    dword ptr [rbp - 0x80], xmm1
142134cfc  mov      qword ptr [rsp + 0x30], rbx
142134d01  mov      qword ptr [rsp + 0x38], 0x42c80000
142134d0a  mov      word ptr [rsp + 0x40], 1
142134d11  mov      qword ptr [rsp + 0x44], 0xffffffffffffffff
142134d1a  mov      dword ptr [rbp - 0x74], ebx
142134d1d  mov      qword ptr [rsp + 0x64], 0x3f800000
142134d26  mov      dword ptr [rsp + 0x6c], ebx
142134d2a  mov      dword ptr [rsp + 0x70], 0x3f800000
142134d32  mov      dword ptr [rsp + 0x78], 0x3dcccccd
142134d3a  mov      dword ptr [rsp + 0x7c], 0x7f7fffff
142134d42  mov      dword ptr [rbp - 0x70], 0xffff0000
142134d49  mov      dword ptr [rbp - 0x6c], 0x3000100
142134d50  mov      dword ptr [rsp + 0x4c], ebx
142134d54  mov      byte ptr [rbp + 0x70], 2
142134d58  mov      qword ptr [rbp + 0x74], rbx
142134d5c  mov      dword ptr [rbp + 0x7c], 0x3f800000
142134d63  mov      dword ptr [rbp + 0x80], 0x3f800000
142134d6d  mov      dword ptr [rbp + 0x88], 0x10101
142134d77  mov      word ptr [rbp + 0x8c], bx
142134d7e  mov      qword ptr [rbp + 0x90], rbx
142134d85  mov      byte ptr [rbp + 0x8e], 1
142134d8c  movaps   xmmword ptr [rbp + 0x50], xmm8
142134d91  movaps   xmmword ptr [rbp + 0x60], xmm12
142134d96  mov      qword ptr [rbp + 0x98], rax
142134d9d  call     0x142cc3d90
142134da2  lea      rdx, [rsp + 0x30]
142134da7  mov      qword ptr [rdi + 0xa0], rax
142134dae  mov      rcx, rax
142134db1  call     0x142cb3940
142134db6  mov      rcx, qword ptr [rdi + 0x88]
142134dbd  mov      dl, 1
142134dbf  mov      qword ptr [rdi + 0xdc], rax
142134dc6  call     0x142000120
142134dcb  mov      rcx, qword ptr [rdi + 0x88]
142134dd2  call     0x141fffe20
142134dd7  mov      rdx, qword ptr [rdi + 0x88]
142134dde  movaps   xmm12, xmmword ptr [rsp + 0x1f0]
142134de7  movaps   xmm8, xmmword ptr [rsp + 0x230]
142134df0  movaps   xmm7, xmmword ptr [rsp + 0x240]
142134df8  mov      r8, qword ptr [rdx + 0x258]
142134dff  inc      dword ptr [rdx + 0x1e4]
142134e05  movaps   xmm6, xmmword ptr [rsp + 0x250]
142134e0d  cmp      byte ptr [r8 + 0x30], bl
142134e11  je       0x142134ece
### FUNC 0x142134e17 0x142134ef6 len=223
142134e17  test     byte ptr [rdx + 0x248], 1
142134e1e  jne      0x142134ece
142134e24  movabs   rax, 0x800000000000000
142134e2e  test     qword ptr [rdx + 0x230], rax
142134e35  je       0x142134ece
142134e3b  mov      eax, dword ptr [r8 + 0x24]
142134e3f  mov      r9d, 1
142134e45  cmp      dword ptr [rdx + 0x214], eax
142134e4b  je       0x142134e70
142134e4d  mov      ecx, r9d
142134e50  lock xadd dword ptr [r8 + 0x18], ecx
142134e56  mov      eax, dword ptr [r8 + 0x24]
142134e5a  movsxd   rcx, ecx
142134e5d  mov      dword ptr [rdx + 0x210], ecx
142134e63  mov      dword ptr [rdx + 0x214], eax
142134e69  mov      rax, qword ptr [r8]
142134e6c  mov      qword ptr [rax + rcx*8], rdx
142134e70  mov      eax, dword ptr [r8 + 0x28]
142134e74  cmp      dword ptr [rdx + 0x21c], eax
142134e7a  je       0x142134ea0
142134e7c  mov      ecx, r9d
142134e7f  lock xadd dword ptr [r8 + 0x1c], ecx
142134e85  mov      eax, dword ptr [r8 + 0x28]
142134e89  movsxd   rcx, ecx
142134e8c  mov      dword ptr [rdx + 0x218], ecx
142134e92  mov      dword ptr [rdx + 0x21c], eax
142134e98  mov      rax, qword ptr [r8 + 8]
142134e9c  mov      qword ptr [rax + rcx*8], rdx
142134ea0  mov      eax, dword ptr [r8 + 0x2c]
142134ea4  cmp      dword ptr [rdx + 0x224], eax
142134eaa  je       0x142134ece
142134eac  lock xadd dword ptr [r8 + 0x20], r9d
142134eb2  mov      eax, dword ptr [r8 + 0x2c]
142134eb6  mov      dword ptr [rdx + 0x224], eax
142134ebc  mov      dword ptr [rdx + 0x220], r9d
142134ec3  mov      rax, qword ptr [r8 + 0x10]
142134ec7  movsxd   rcx, r9d
142134eca  mov      qword ptr [rax + rcx*8], rdx
142134ece  mov      rcx, qword ptr [rbp + 0xb0]
142134ed5  xor      rcx, rsp
142134ed8  call     0x1426c3d40
142134edd  lea      r11, [rsp + 0x260]
142134ee5  mov      rbx, qword ptr [r11 + 0x18]
142134ee9  mov      rsi, qword ptr [r11 + 0x20]
142134eed  mov      rdi, qword ptr [r11 + 0x28]
142134ef1  mov      rsp, r11
142134ef4  pop      rbp
142134ef5  ret      
### FUNC 0x142134f00 0x142134f6c len=108
142134f00  sub      rsp, 0x58
142134f04  mov      rax, qword ptr [rip + 0x1991035]
142134f0b  xor      rax, rsp
142134f0e  mov      qword ptr [rsp + 0x40], rax
142134f13  mov      r8, qword ptr [rcx + 0xa0]
142134f1a  mov      rax, r8
142134f1d  shr      rax, 0x30
142134f21  cmp      eax, 0xffff
142134f26  jne      0x142134f38
142134f28  cmp      r8d, -1
142134f2c  jne      0x142134f38
142134f2e  shr      r8, 0x20
142134f32  test     r8w, r8w
142134f36  je       0x142134f5a
142134f38  movups   xmm0, xmmword ptr [rdx + 0x10]
142134f3c  movups   xmm1, xmmword ptr [rdx]
142134f3f  lea      rdx, [rsp + 0x20]
142134f44  mov      rcx, qword ptr [rcx + 0xa0]
142134f4b  movaps   xmmword ptr [rsp + 0x20], xmm0
142134f50  movaps   xmmword ptr [rsp + 0x30], xmm1
142134f55  call     0x142cb53e0
142134f5a  mov      rcx, qword ptr [rsp + 0x40]
142134f5f  xor      rcx, rsp
142134f62  call     0x1426c3d40
142134f67  add      rsp, 0x58
142134f6b  ret      
### FUNC 0x142135030 0x1421350fb len=203
142135030  mov      qword ptr [rsp + 0x20], rbx
142135035  push     rbp
142135036  push     rsi
142135037  push     rdi
142135038  push     r14
14213503a  push     r15
14213503c  lea      rbp, [rsp - 0x1b0]
142135044  sub      rsp, 0x2b0
14213504b  mov      rax, qword ptr [rip + 0x1990eee]
142135052  xor      rax, rsp
142135055  mov      qword ptr [rbp + 0x100], rax
14213505c  mov      rbx, rcx
14213505f  mov      rcx, qword ptr [rcx + 0xa0]
142135066  mov      rax, rcx
142135069  shr      rax, 0x30
14213506d  cmp      eax, 0xffff
142135072  jne      0x1421350e7
142135074  cmp      ecx, -1
142135077  jne      0x1421350e7
142135079  shr      rcx, 0x20
14213507d  test     cx, cx
142135080  jne      0x1421350e7
142135082  xor      r15d, r15d
142135085  mov      r14d, r15d
142135088  cmp      dword ptr [rbx + 0xd8], r15d
14213508f  jle      0x142135b4a
142135095  mov      edi, r15d
142135098  nop      dword ptr [rax + rax]
1421350a0  mov      rsi, qword ptr [rbx + 0xd0]
1421350a7  cmp      byte ptr [rdi + rsi + 0x10], r15b
1421350ac  je       0x1421350d2
1421350ae  mov      rcx, qword ptr [rdi + rsi + 8]
1421350b3  call     0x142cc4150
1421350b8  mov      rax, qword ptr [rip + 0x125fe01]
1421350bf  mov      qword ptr [rdi + rsi + 8], rax
1421350c4  mov      byte ptr [rdi + rsi + 4], r15b
1421350c9  mov      byte ptr [rdi + rsi + 0x10], r15b
1421350ce  mov      dword ptr [rdi + rsi], r15d
1421350d2  inc      r14d
1421350d5  add      rdi, 0x14
1421350d9  cmp      r14d, dword ptr [rbx + 0xd8]
1421350e0  jl       0x1421350a0
1421350e2  jmp      0x142135b4a
1421350e7  cmp      byte ptr [rbx + 0xe6], 0
1421350ee  je       0x142135b4a
1421350f4  mov      rcx, qword ptr [rbx + 0xa0]
### FUNC 0x1421350fb 0x14213528a len=399
1421350fb  mov      qword ptr [rsp + 0x2e8], r12
142135103  movaps   xmmword ptr [rsp + 0x2a0], xmm6
14213510b  movaps   xmmword ptr [rsp + 0x290], xmm7
142135113  movaps   xmmword ptr [rsp + 0x280], xmm8
14213511c  movaps   xmmword ptr [rsp + 0x270], xmm9
142135125  movaps   xmmword ptr [rsp + 0x260], xmm10
14213512e  movaps   xmmword ptr [rsp + 0x250], xmm11
142135137  movaps   xmmword ptr [rsp + 0x240], xmm12
142135140  movaps   xmmword ptr [rsp + 0x230], xmm13
142135149  movaps   xmmword ptr [rsp + 0x220], xmm14
142135152  movaps   xmmword ptr [rsp + 0x210], xmm15
14213515b  call     0x142cb4770
142135160  mov      rcx, qword ptr [rbx + 0xa0]
142135167  movaps   xmmword ptr [rsp + 0x60], xmm0
14213516c  call     0x142cb48a0
142135171  mov      rdx, qword ptr [rbx + 0xdc]
142135178  mov      rcx, qword ptr [rbx + 0xa0]
14213517f  movaps   xmmword ptr [rbp - 0x80], xmm0
142135183  call     0x142cb3a40
142135188  mov      rcx, qword ptr [rbx + 0xa0]
14213518f  call     0x142cc4150
142135194  mov      rax, qword ptr [rip + 0x125fd2d]
14213519b  xor      r15d, r15d
14213519e  movabs   r12, 0x180000000
1421351a8  mov      qword ptr [rbx + 0xdc], rax
1421351af  mov      rax, qword ptr [rip + 0x125fd0a]
1421351b6  mov      qword ptr [rbx + 0xa0], rax
1421351bd  mov      rax, qword ptr [rbx + 0x80]
1421351c4  mov      rcx, qword ptr [rax + 0x38]
1421351c8  mov      rax, qword ptr [rcx + 0x40]
1421351cc  mov      r14, qword ptr [rax + 0x48]
1421351d0  mov      qword ptr [rsp + 0x70], r14
1421351d5  cmp      byte ptr [rbx + 0xe4], r15b
1421351dc  je       0x142135590
1421351e2  mov      rdi, qword ptr [rbx + 0x88]
1421351e9  movups   xmm6, xmmword ptr [rdi + 0xe0]
1421351f0  cmp      qword ptr [rdi + 0x298], r15
1421351f7  je       0x142135227
1421351f9  lea      rdx, [rbp + 0xc0]
142135200  mov      rcx, rdi
142135203  call     0x141ffab90
142135208  movaps   xmm0, xmm6
14213520b  mulps    xmm0, xmmword ptr [rbp + 0xd0]
142135212  test     qword ptr [rdi + 0x230], r12
142135219  je       0x14213521e
14213521b  movaps   xmm0, xmm6
14213521e  movaps   xmmword ptr [rbp + 0xd0], xmm0
142135225  jmp      0x14213522e
142135227  movaps   xmmword ptr [rbp + 0xd0], xmm6
14213522e  mov      dword ptr [rsp + 0x40], r15d
142135233  cmp      dword ptr [rbx + 0xd8], r15d
14213523a  jle      0x142135590
142135240  movss    xmm11, dword ptr [rsp + 0x6c]
142135247  mov      r12, r15
14213524a  movss    xmm12, dword ptr [rsp + 0x68]
142135251  mov      rsi, r15
142135254  movss    xmm13, dword ptr [rsp + 0x64]
14213525b  movss    xmm14, dword ptr [rsp + 0x60]
142135262  movss    xmm8, dword ptr [rbp + 0xd0]
14213526b  movss    xmm15, dword ptr [rip + 0xe4f264]
142135274  movss    xmm9, dword ptr [rip + 0xe4fe97]
14213527d  movss    xmm10, dword ptr [rip + 0xe4bbda]
142135286  movaps   xmm7, xmmword ptr [rbp - 0x70]
### FUNC 0x14213528a 0x142135590 len=774
14213528a  mov      qword ptr [rsp + 0x2f0], r13
142135292  mov      rcx, qword ptr [r14 + 0xf8]
142135299  lea      rdx, [rbp - 0x30]
14213529d  cmp      qword ptr [r14 + 0x100], 1
1421352a5  mov      r13, qword ptr [rbx + 0xd0]
1421352ac  movaps   xmm0, xmmword ptr [rbp - 0x80]
1421352b0  lea      rax, [rcx + 8]
1421352b4  cmovne   rcx, rax
1421352b8  mov      r14, qword ptr [rcx]
1421352bb  mov      eax, dword ptr [r14 + rsi + 0x24]
1421352c0  mov      dword ptr [r12 + r13], eax
1421352c4  mov      byte ptr [r12 + r13 + 4], r15b
1421352c9  mov      byte ptr [r12 + r13 + 0x10], r15b
1421352ce  mov      rax, qword ptr [rbx + 0x88]
1421352d5  movzx    ecx, word ptr [rbx + 0x9c]
1421352dc  movaps   xmmword ptr [rbp - 0x20], xmm0
1421352e0  movss    xmm0, dword ptr [rbx + 0x54]
1421352e5  movss    dword ptr [rbp], xmm0
1421352ea  movss    dword ptr [rbp - 0x30], xmm14
1421352f0  movss    dword ptr [rbp - 0x2c], xmm13
1421352f6  movss    dword ptr [rbp - 0x28], xmm12
1421352fc  movss    dword ptr [rbp - 0x24], xmm11
142135302  mov      qword ptr [rbp - 0xc], r15
142135306  mov      dword ptr [rbp - 4], 0x3f800000
14213530d  mov      dword ptr [rbp + 4], 0xffffffff
142135314  mov      dword ptr [rbp + 8], 0x10101
14213531b  mov      word ptr [rbp + 0xc], r15w
142135320  mov      qword ptr [rbp + 0x10], r15
142135324  mov      byte ptr [rbp + 0xe], 1
142135328  mov      byte ptr [rbp - 0x10], r15b
14213532c  mov      qword ptr [rbp + 0x18], rax
142135330  call     0x142cc3d90
142135335  mov      qword ptr [r12 + r13 + 8], rax
14213533a  movaps   xmm6, xmm15
14213533e  mov      edi, r15d
142135341  mov      rcx, qword ptr [r14 + rsi + 8]
142135346  mov      rdx, qword ptr [r14 + rsi + 0x10]
14213534b  cmp      rdx, 1
14213534f  lea      r8, [rcx + 8]
142135353  mov      rax, r8
142135356  cmovne   rax, rcx
14213535a  mov      eax, dword ptr [rax]
14213535c  cmp      edi, eax
14213535e  jge      0x142135506
142135364  cmp      rdx, 1
142135368  movsxd   rax, edi
14213536b  cmovne   rcx, r8
14213536f  lea      rdx, [rax + rax*2]
142135373  shl      rdx, 5
142135377  add      rdx, qword ptr [rcx]
14213537a  lea      rcx, [rbp + 0xc0]
142135381  call     0x141b53b70
142135386  movaps   xmm0, xmmword ptr [rip + 0xe4f673]
14213538d  lea      rax, [rbp + 0xc0]
142135394  movaps   xmm1, xmmword ptr [rip + 0xe579b5]
14213539b  lea      rdx, [rbp + 0x20]
14213539f  movaps   xmmword ptr [rbp + 0x90], xmm0
1421353a6  xorps    xmm2, xmm2
1421353a9  xorps    xmm0, xmm0
1421353ac  mov      qword ptr [rbp + 0x88], rax
1421353b3  movss    xmm0, xmm9
1421353b8  movaps   xmmword ptr [rbp + 0xa0], xmm1
1421353bf  movss    xmm1, dword ptr [rbx + 0x40]
1421353c4  mov      eax, 0x100
1421353c9  mov      word ptr [rbp + 0x78], ax
1421353cd  movss    xmm2, xmm8
1421353d2  movzx    eax, word ptr [rbx + 8]
1421353d6  maxss    xmm2, xmm0
1421353da  movss    xmm0, dword ptr [rbx + 0x3c]
1421353df  mov      ecx, 0xffffffff
1421353e4  mulss    xmm0, xmm10
1421353e9  mov      word ptr [rbp + 0x7a], ax
1421353ed  movzx    eax, word ptr [rbx + 0xa8]
1421353f4  movss    dword ptr [rbp + 0x4c], xmm1
1421353f9  movss    xmm1, dword ptr [rbx + 0x50]
1421353fe  movss    dword ptr [rbp + 0x64], xmm0
142135403  movss    xmm0, dword ptr [rbx + 0x44]
142135408  movss    dword ptr [rbp + 0x50], xmm0
14213540d  movss    xmm0, dword ptr [rbx + 0x48]
142135412  movss    dword ptr [rbp + 0x40], xmm0
142135417  movss    xmm0, dword ptr [rbx + 0x4c]
14213541c  mov      word ptr [rbp + 0x7e], ax
142135420  movzx    eax, word ptr [rbx + 0xaa]
142135427  movss    dword ptr [rbp + 0x44], xmm0
14213542c  movss    xmm0, dword ptr [rbx + 0x5c]
142135431  movss    dword ptr [rbp + 0x48], xmm1
142135436  movss    xmm1, dword ptr [rbx + 0x58]
14213543b  mov      dword ptr [rbp + 0x34], ecx
14213543e  mov      word ptr [rbp + 0x80], ax
142135445  mov      eax, dword ptr [rsp + 0x40]
142135449  mov      dword ptr [rbp + 0x3c], ecx
14213544c  mov      rcx, qword ptr [r12 + r13 + 8]
142135451  movss    dword ptr [rbp + 0x74], xmm0
142135456  movss    dword ptr [rbp + 0xb0], xmm2
14213545e  movss    dword ptr [rbp + 0x70], xmm1
142135463  mov      qword ptr [rbp + 0x20], r15
142135467  mov      qword ptr [rbp + 0x28], 0x42c80000
14213546f  mov      word ptr [rbp + 0x30], 1
142135475  mov      word ptr [rbp + 0x7c], r15w
14213547a  mov      qword ptr [rbp + 0x54], 0x3f800000
142135482  mov      dword ptr [rbp + 0x5c], r15d
142135486  mov      dword ptr [rbp + 0x60], 0x3f800000
14213548d  mov      dword ptr [rbp + 0x68], 0x3dcccccd
142135494  mov      dword ptr [rbp + 0x6c], 0x7f7fffff
14213549b  mov      dword ptr [rbp + 0x82], 0x100ffff
1421354a5  mov      word ptr [rbp + 0x86], 0x200
1421354ae  mov      dword ptr [rbp + 0x38], eax
1421354b1  call     0x142cb3940
1421354b6  movups   xmm0, xmmword ptr [rbx + 0xb0]
1421354bd  lea      rdx, [rsp + 0x50]
1421354c2  mov      rcx, rax
1421354c5  movaps   xmmword ptr [rsp + 0x50], xmm0
1421354ca  call     0x142cb9a50
1421354cf  movups   xmm2, xmmword ptr [rbx + 0xb0]
1421354d6  subps    xmm2, xmm0
1421354d9  mulps    xmm2, xmm2
1421354dc  movaps   xmm3, xmm2
1421354df  movaps   xmm1, xmm2
1421354e2  shufps   xmm3, xmm2, 0x55
1421354e6  shufps   xmm1, xmm2, 0
1421354ea  addps    xmm3, xmm1
1421354ed  shufps   xmm2, xmm2, 0xaa
1421354f1  addps    xmm3, xmm2
1421354f4  comiss   xmm3, xmm6
1421354f7  jae      0x1421354ff
1421354f9  movaps   xmm7, xmm0
1421354fc  movaps   xmm6, xmm3
1421354ff  inc      edi
142135501  jmp      0x142135341
142135506  movss    xmm1, dword ptr [r14 + rsi + 0x28]
14213550d  lea      r8, [rsp + 0x50]
142135512  mulss    xmm1, dword ptr [rbx + 0x40]
142135517  lea      rdx, [rsp + 0x60]
14213551c  mov      rcx, qword ptr [r12 + r13 + 8]
142135521  mov      r9b, 1
142135524  movaps   xmmword ptr [rsp + 0x50], xmm7
142135529  mov      dword ptr [rsp + 0x6c], r15d
14213552e  shufps   xmm1, xmm1, 0
142135532  mulps    xmm1, xmmword ptr [rbx + 0xc0]
142135539  movaps   xmm0, xmm1
14213553c  movss    dword ptr [rsp + 0x60], xmm1
142135542  shufps   xmm0, xmm1, 0x55
142135546  shufps   xmm1, xmm1, 0xaa
14213554a  movss    dword ptr [rsp + 0x68], xmm1
142135550  movss    dword ptr [rsp + 0x64], xmm0
142135556  call     0x142cb34f0
14213555b  mov      eax, dword ptr [rsp + 0x40]
14213555f  add      rsi, 0x30
142135563  mov      r14, qword ptr [rsp + 0x70]
142135568  inc      eax
14213556a  add      r12, 0x14
14213556e  mov      dword ptr [rsp + 0x40], eax
142135572  cmp      eax, dword ptr [rbx + 0xd8]
142135578  jl       0x142135292
14213557e  mov      r13, qword ptr [rsp + 0x2f0]
142135586  movabs   r12, 0x180000000
### FUNC 0x142135590 0x142135b4a len=1466
142135590  cmp      byte ptr [rbx + 0xe5], r15b
142135597  je       0x142135abf
14213559d  cmp      dword ptr [rip + 0x2018eb8], 2
1421355a4  je       0x142135abf
1421355aa  mov      rdx, qword ptr [rbx + 0x90]
1421355b1  test     rdx, rdx
1421355b4  je       0x142135abf
1421355ba  mov      rcx, qword ptr [rbx + 0x88]
1421355c1  xor      r9d, r9d
1421355c4  mov      byte ptr [rsp + 0x38], r15b
1421355c9  xor      r8d, r8d
1421355cc  mov      qword ptr [rsp + 0x30], r15
1421355d1  mov      byte ptr [rsp + 0x28], r15b
1421355d6  mov      rcx, qword ptr [rcx + 0x250]
1421355dd  mov      byte ptr [rsp + 0x20], r15b
1421355e2  call     0x142028610
1421355e7  mov      ecx, eax
1421355e9  mov      dword ptr [rbx + 0x98], eax
1421355ef  call     0x141c524c0
1421355f4  mov      rdi, rax
1421355f7  test     rax, rax
1421355fa  je       0x142135abf
142135600  lea      r9, [rsp + 0x40]
142135605  lea      r8, [rsp + 0x70]
14213560a  lea      rdx, [rsp + 0x60]
14213560f  lea      rcx, [rbp - 0x80]
142135613  call     0x142001f80
142135618  mov      r8d, dword ptr [rsp + 0x40]
14213561d  mov      ecx, dword ptr [rsp + 0x70]
142135621  mov      rdx, qword ptr [rdi + r8*8 + 0x110]
142135629  mov      rsi, rdx
14213562c  and      rdx, qword ptr [rsp + 0x60]
142135631  and      rsi, qword ptr [rbp - 0x80]
142135635  mov      rax, rdx
142135638  shr      rax, 1
14213563b  shr      rsi, cl
14213563e  movabs   rcx, 0x5555555555555555
142135648  and      rax, rcx
14213564b  movabs   rcx, 0x3333333333333333
142135655  sub      rdx, rax
142135658  mov      rax, rdx
14213565b  and      rdx, rcx
14213565e  shr      rax, 2
142135662  and      rax, rcx
142135665  add      rax, rdx
142135668  mov      rcx, rax
14213566b  shr      rcx, 4
14213566f  add      rcx, rax
142135672  movabs   rax, 0xf0f0f0f0f0f0f0f
14213567c  and      rcx, rax
14213567f  movabs   rax, 0x101010101010101
142135689  imul     rcx, rax
14213568d  movzx    eax, byte ptr [r8 + rdi + 0x130]
142135696  shr      rcx, 0x38
14213569a  add      rcx, rax
14213569d  mov      rax, qword ptr [rdi + 0x80]
1421356a4  mov      rdx, qword ptr [rax + rcx*8]
1421356a8  movabs   rax, 0x4d79452d486f9431
1421356b2  ror      rdx, 0x38
1421356b6  lea      rcx, [rsp + 0x50]
1421356bb  add      rdx, rax
1421356be  mov      rax, qword ptr [rip + 0x1a43ed3]
1421356c5  xor      rdx, qword ptr [rax + 0x198]
1421356cc  movabs   rax, 0xec99e783d64e4c83
1421356d6  xor      rdx, rax
1421356d9  movabs   rax, 0x327aecc3f519246f
1421356e3  sub      rdx, rax
1421356e6  movzx    eax, byte ptr [rip + 0x1712a06]
1421356ed  xor      rdx, rax
1421356f0  mov      qword ptr [rsp + 0x50], rdx
1421356f5  call     0x140543440
1421356fa  nop      word ptr [rax + rax]
142135700  test     dl, 0x28
142135703  jae      0x142135709
142135705  add      ebp, 0x3073170c
14213570b  call     0x14214d78b
142135710  call     0x14213b309
142135715  jle      0x142146551
14213571b  add      bl, 0xc5
14213571e  sub      ebx, 0x8ecbce19
142135724  call     0x1421552c1
142135729  add      eax, 0x43393ebc
14213572f  push     -0x3d
142135731  jae      0x1421359a3
142135737  xchg     qword ptr [r11 + 0x448b48b2], r10
14213573e  and      al, 0x50
142135740  neg      esi
142135742  mov      rdx, qword ptr [rbx + 0x88]
142135749  mov      rdi, rax
14213574c  shr      rax, 0x15
142135750  shl      rdi, 0x2b
142135754  or       rdi, rax
142135757  movsxd   rax, esi
14213575a  and      rdi, rax
14213575d  mov      rcx, rdi
142135760  call     0x142001d40
142135765  mov      rsi, qword ptr [rbx + 0x88]
14213576c  movups   xmm5, xmmword ptr [rsi + 0xf0]
142135773  movups   xmm13, xmmword ptr [rsi + 0xd0]
14213577b  movups   xmm15, xmmword ptr [rsi + 0xe0]
142135783  movaps   xmmword ptr [rbp - 0x70], xmm5
142135787  cmp      qword ptr [rsi + 0x298], r15
14213578e  je       0x142135a01
142135794  lea      rdx, [rbp - 0x30]
142135798  mov      rcx, rsi
14213579b  call     0x141ffab90
1421357a0  movss    xmm12, dword ptr [rbp - 0x30]
1421357a6  movaps   xmm0, xmm13
1421357aa  movss    xmm9, dword ptr [rbp - 0x2c]
1421357b0  movaps   xmm4, xmm12
1421357b4  movss    xmm10, dword ptr [rbp - 0x28]
1421357ba  movaps   xmm7, xmm12
1421357be  movss    xmm11, dword ptr [rbp - 0x24]
1421357c4  movaps   xmm8, xmm13
1421357c8  movaps   xmm6, xmmword ptr [rbp - 0x70]
1421357cc  movaps   xmm14, xmmword ptr [rip + 0x18e521c]
1421357d4  shufps   xmm0, xmm13, 0xd2
1421357d9  shufps   xmm4, xmm4, 0xe1
1421357dd  movss    xmm4, xmm9
1421357e2  shufps   xmm7, xmm7, 0xe1
1421357e6  shufps   xmm4, xmm4, 0xc6
1421357ea  movss    xmm7, xmm9
1421357ef  shufps   xmm12, xmm12, 0xe1
1421357f4  movss    xmm4, xmm10
1421357f9  movss    xmm12, xmm9
1421357fe  shufps   xmm7, xmm7, 0xc6
142135802  shufps   xmm4, xmm4, 0x27
142135806  movss    xmm7, xmm10
14213580b  shufps   xmm12, xmm12, 0xc6
142135810  movss    xmm4, xmm11
142135815  shufps   xmm4, xmm4, 0x39
142135819  movss    xmm12, xmm10
14213581e  shufps   xmm8, xmm13, 0xff
142135823  movaps   xmm3, xmm4
142135826  shufps   xmm3, xmm4, 0xc9
14213582a  movaps   xmm1, xmm4
14213582d  mulps    xmm3, xmm0
142135830  movaps   xmm5, xmm4
142135833  shufps   xmm1, xmm4, 0xd2
142135837  movaps   xmm0, xmm13
14213583b  shufps   xmm0, xmm13, 0xc9
142135840  mulps    xmm1, xmm0
142135843  movaps   xmm0, xmm8
142135847  mulps    xmm0, xmm4
14213584a  mulps    xmm5, xmm13
14213584e  subps    xmm3, xmm1
142135851  shufps   xmm7, xmm7, 0x27
142135855  shufps   xmm12, xmm12, 0x27
14213585a  movss    xmm7, xmm11
14213585f  shufps   xmm7, xmm7, 0x39
142135863  movss    xmm12, xmm11
142135868  shufps   xmm12, xmm12, 0x39
14213586d  movaps   xmm1, xmm5
142135870  shufps   xmm1, xmm5, 0x55
142135874  movaps   xmmword ptr [rsp + 0x50], xmm7
142135879  shufps   xmm7, xmm7, 0xff
14213587d  movaps   xmmword ptr [rsp + 0x50], xmm4
142135882  movaps   xmm2, xmm7
142135885  mulps    xmm2, xmm13
142135889  movaps   xmm4, xmm15
14213588d  mulps    xmm4, xmmword ptr [rbp - 0x20]
142135891  mulps    xmm8, xmm7
142135895  addps    xmm2, xmm0
142135898  movaps   xmmword ptr [rsp + 0x50], xmm12
14213589e  movaps   xmm0, xmm5
1421358a1  shufps   xmm0, xmm5, 0
1421358a5  addps    xmm1, xmm0
1421358a8  shufps   xmm5, xmm5, 0xaa
1421358ac  movaps   xmm0, xmm6
1421358af  addps    xmm3, xmm2
1421358b2  shufps   xmm0, xmm6, 0xc9
1421358b6  movaps   xmm2, xmm12
1421358ba  shufps   xmm2, xmm12, 0xd2
1421358bf  addps    xmm1, xmm5
1421358c2  shufps   xmm12, xmm12, 0xc9
1421358c7  mulps    xmm0, xmm2
1421358ca  andnps   xmm14, xmm3
1421358ce  subps    xmm8, xmm1
1421358d2  movaps   xmm1, xmm6
1421358d5  shufps   xmm1, xmm6, 0xd2
1421358d9  mulps    xmm1, xmm12
1421358dd  andps    xmm8, xmmword ptr [rip + 0x18e510b]
1421358e5  orps     xmm14, xmm8
1421358e9  movaps   xmmword ptr [rbp + 0xc0], xmm14
1421358f1  movaps   xmm7, xmmword ptr [rip + 0x1157488]
1421358f8  subps    xmm1, xmm0
1421358fb  movaps   xmm0, xmm11
1421358ff  shufps   xmm0, xmm0, 0
142135903  mulps    xmm0, xmm6
142135906  addps    xmm1, xmm0
142135909  movaps   xmm0, xmm14
14213590d  shufps   xmm0, xmm14, 0xaa
142135912  mulss    xmm0, xmm0
142135916  movaps   xmm5, xmm1
142135919  shufps   xmm5, xmm1, 0xd2
14213591d  shufps   xmm1, xmm1, 0xc9
142135921  mulps    xmm1, xmm2
142135924  movaps   xmm2, xmm14
142135928  mulps    xmm5, xmm12
14213592c  shufps   xmm2, xmm14, 0xff
142135931  mulss    xmm2, xmm2
142135935  subps    xmm5, xmm1
142135938  movaps   xmm1, xmm14
14213593c  shufps   xmm1, xmm14, 0x55
142135941  addss    xmm2, xmm0
142135945  mulss    xmm1, xmm1
142135949  movaps   xmm0, xmm14
14213594d  mulps    xmm5, xmm7
142135950  mulss    xmm0, xmm14
142135955  addps    xmm5, xmm6
142135958  addss    xmm1, xmm0
14213595c  mulps    xmm5, xmmword ptr [rbp - 0x20]
142135960  addss    xmm2, xmm1
142135964  addps    xmm5, xmmword ptr [rbp - 0x10]
142135968  comiss   xmm2, dword ptr [rip + 0xe45161]
14213596f  jb       0x1421359aa
142135971  movaps   xmm13, xmmword ptr [rip + 0x125f527]
142135979  movaps   xmm2, xmm14
14213597d  mulps    xmm2, xmm14
142135981  haddps   xmm2, xmm2
142135985  haddps   xmm2, xmm2
142135989  rsqrtps  xmm1, xmm2
14213598c  movaps   xmm0, xmm1
14213598f  mulps    xmm0, xmm1
142135992  mulps    xmm1, xmmword ptr [rip + 0x125f517]
142135999  mulps    xmm0, xmm2
14213599c  subps    xmm13, xmm0
1421359a0  mulps    xmm13, xmm1
1421359a4  mulps    xmm13, xmm14
1421359a8  jmp      0x1421359f6
1421359aa  movss    xmm13, dword ptr [rip + 0x11573ad]
1421359b3  movss    xmm0, dword ptr [rip + 0x11573a9]
1421359bb  movss    xmm1, dword ptr [rip + 0x11573a5]
1421359c3  movss    xmm2, dword ptr [rip + 0x11573a1]
1421359cb  shufps   xmm13, xmm13, 0xe1
1421359d0  movss    xmm13, xmm0
1421359d5  shufps   xmm13, xmm13, 0xc6
1421359da  movss    xmm13, xmm1
1421359df  shufps   xmm13, xmm13, 0x27
1421359e4  movss    xmm13, xmm2
1421359e9  shufps   xmm13, xmm13, 0x39
1421359ee  movaps   xmmword ptr [rbp + 0xc0], xmm13
1421359f6  test     qword ptr [rsi + 0x230], r12
1421359fd  je       0x142135a0c
1421359ff  jmp      0x142135a08
142135a01  movaps   xmm7, xmmword ptr [rip + 0x1157378]
142135a08  movaps   xmm4, xmm15
142135a0c  movss    xmm0, dword ptr [r14 + 0x128]
142135a15  lea      r9, [rbp - 0x50]
142135a19  movss    xmm1, dword ptr [r14 + 0x12c]
142135a22  lea      r8, [rbp - 0x40]
142135a26  movaps   xmm2, xmm13
142135a2a  movaps   xmmword ptr [rbp + 0xc0], xmm13
142135a32  shufps   xmm2, xmm13, 0xd2
142135a37  lea      rdx, [rbp - 0x60]
142135a3b  movaps   xmmword ptr [rbp - 0x60], xmm13
142135a40  mov      rcx, rdi
142135a43  shufps   xmm13, xmm13, 0xc9
142135a48  mov      qword ptr [rsp + 0x58], r15
142135a4d  movaps   xmm3, xmmword ptr [rsp + 0x50]
142135a52  movss    xmm3, xmm0
142135a56  movaps   xmmword ptr [rbp - 0x50], xmm4
142135a5a  shufps   xmm3, xmm3, 0xe1
142135a5e  movss    xmm3, xmm1
142135a62  mov      byte ptr [rsp + 0x20], r15b
142135a67  shufps   xmm3, xmm3, 0xe1
142135a6b  mulps    xmm3, xmm4
142135a6e  movaps   xmm1, xmm3
142135a71  movaps   xmm0, xmm3
142135a74  shufps   xmm0, xmm3, 0xc9
142135a78  mulps    xmm0, xmm2
142135a7b  shufps   xmm1, xmm3, 0xd2
142135a7f  mulps    xmm1, xmm13
142135a83  subps    xmm1, xmm0
142135a86  movss    xmm0, dword ptr [rbp + 0xcc]
142135a8e  shufps   xmm0, xmm0, 0
142135a92  mulps    xmm0, xmm3
142135a95  addps    xmm1, xmm0
142135a98  movaps   xmm0, xmm1
142135a9b  shufps   xmm0, xmm1, 0xd2
142135a9f  mulps    xmm0, xmm13
142135aa3  shufps   xmm1, xmm1, 0xc9
142135aa7  mulps    xmm1, xmm2
142135aaa  subps    xmm0, xmm1
142135aad  mulps    xmm0, xmm7
142135ab0  addps    xmm0, xmm3
142135ab3  addps    xmm0, xmm5
142135ab6  movaps   xmmword ptr [rbp - 0x40], xmm0
142135aba  call     0x142000620
142135abf  movaps   xmm0, xmmword ptr [rip + 0x115727a]
142135ac6  movaps   xmm15, xmmword ptr [rsp + 0x210]
142135acf  movaps   xmm14, xmmword ptr [rsp + 0x220]
142135ad8  movaps   xmm13, xmmword ptr [rsp + 0x230]
142135ae1  movaps   xmm12, xmmword ptr [rsp + 0x240]
142135aea  movaps   xmm11, xmmword ptr [rsp + 0x250]
142135af3  movaps   xmm10, xmmword ptr [rsp + 0x260]
142135afc  movaps   xmm9, xmmword ptr [rsp + 0x270]
142135b05  movaps   xmm8, xmmword ptr [rsp + 0x280]
142135b0e  movaps   xmm7, xmmword ptr [rsp + 0x290]
142135b16  movaps   xmm6, xmmword ptr [rsp + 0x2a0]
142135b1e  mov      r12, qword ptr [rsp + 0x2e8]
142135b26  movups   xmmword ptr [rbx + 0xb0], xmm0
142135b2d  movaps   xmm1, xmmword ptr [rip + 0x115720c]
142135b34  movups   xmmword ptr [rbx + 0xc0], xmm1
142135b3b  mov      word ptr [rbx + 0xe4], r15w
142135b43  mov      byte ptr [rbx + 0xe6], r15b
### FUNC 0x142135b4a 0x142135b70 len=38
142135b4a  mov      rcx, qword ptr [rbp + 0x100]
142135b51  xor      rcx, rsp
142135b54  call     0x1426c3d40
142135b59  mov      rbx, qword ptr [rsp + 0x2f8]
142135b61  add      rsp, 0x2b0
142135b68  pop      r15
142135b6a  pop      r14
142135b6c  pop      rdi
142135b6d  pop      rsi
142135b6e  pop      rbp
142135b6f  ret      
### FUNC 0x142135b70 0x142135c0f len=159
142135b70  mov      qword ptr [rsp + 8], rbx
142135b75  mov      qword ptr [rsp + 0x10], rsi
142135b7a  push     rdi
142135b7b  sub      rsp, 0x30
142135b7f  xor      edi, edi
142135b81  movaps   xmmword ptr [rsp + 0x20], xmm6
142135b86  mov      rsi, rcx
142135b89  cmp      dword ptr [rcx + 0xd8], edi
142135b8f  jle      0x142135bea
142135b91  mov      ebx, edi
142135b93  xorps    xmm6, xmm6
142135b96  nop      word ptr [rax + rax]
142135ba0  mov      rdx, qword ptr [rsi + 0xd0]
142135ba7  mov      rcx, qword ptr [rdx + rbx + 8]
142135bac  mov      rax, rcx
142135baf  shr      rax, 0x30
142135bb3  cmp      eax, 0xffff
142135bb8  jne      0x142135bc8
142135bba  cmp      ecx, -1
142135bbd  jne      0x142135bc8
142135bbf  shr      rcx, 0x20
142135bc3  test     cx, cx
142135bc6  je       0x142135bdc
142135bc8  comiss   xmm6, dword ptr [rdx + rbx]
142135bcc  jb       0x142135c06
142135bce  mov      rcx, qword ptr [rdx + rbx + 8]
142135bd3  call     0x142cb4b20
142135bd8  test     al, al
142135bda  jne      0x142135c06
142135bdc  inc      edi
142135bde  add      rbx, 0x14
142135be2  cmp      edi, dword ptr [rsi + 0xd8]
142135be8  jl       0x142135ba0
142135bea  and      byte ptr [rsi + 0xac], 0xfe
142135bf1  mov      rbx, qword ptr [rsp + 0x40]
142135bf6  mov      rsi, qword ptr [rsp + 0x48]
142135bfb  movaps   xmm6, xmmword ptr [rsp + 0x20]
142135c00  add      rsp, 0x30
142135c04  pop      rdi
142135c05  ret      
142135c06  or       byte ptr [rsi + 0xac], 1
142135c0d  jmp      0x142135bf1
### FUNC 0x142135c10 0x142135e30 len=544
142135c10  mov      qword ptr [rsp + 8], rbx
142135c15  push     rdi
142135c16  sub      rsp, 0x20
142135c1a  lea      rax, [rip + 0x125f2af]
142135c21  mov      rbx, rcx
142135c24  mov      qword ptr [rcx], rax
142135c27  add      rcx, 0x78
142135c2b  call     0x14155c230
142135c30  mov      rax, qword ptr [rip + 0x125f479]
142135c37  lea      rcx, [rbx + 0x148]
142135c3e  and      byte ptr [rbx + 0xac], 0xfc
142135c45  xor      edi, edi
142135c47  mov      qword ptr [rbx + 0xa0], rax
142135c4e  lea      rax, [rip + 0x125f463]
142135c55  mov      qword ptr [rbx + 0x80], rdi
142135c5c  mov      qword ptr [rbx + 0x88], rdi
142135c63  mov      qword ptr [rbx + 0x90], rdi
142135c6a  mov      dword ptr [rbx + 0x98], 0xffffffff
142135c74  mov      word ptr [rbx + 0x9c], 0xffff
142135c7d  mov      qword ptr [rbx], rax
142135c80  mov      dword ptr [rbx + 0xa8], edi
142135c86  mov      qword ptr [rbx + 0xb0], rdi
142135c8d  mov      qword ptr [rbx + 0xb8], rdi
142135c94  mov      dword ptr [rbx + 0xc0], edi
142135c9a  mov      dword ptr [rbx + 0xc4], 0xffffffff
142135ca4  mov      qword ptr [rbx + 0xc8], rdi
142135cab  mov      qword ptr [rbx + 0xd0], rdi
142135cb2  mov      dword ptr [rbx + 0xd8], edi
142135cb8  mov      dword ptr [rbx + 0xdc], 0xffffffff
142135cc2  mov      qword ptr [rbx + 0xe0], rdi
142135cc9  mov      qword ptr [rbx + 0xe8], rdi
142135cd0  mov      dword ptr [rbx + 0xf0], edi
142135cd6  mov      dword ptr [rbx + 0xf4], 0xffffffff
142135ce0  mov      qword ptr [rbx + 0xf8], rdi
142135ce7  mov      qword ptr [rbx + 0x100], rdi
142135cee  mov      qword ptr [rbx + 0x108], rdi
142135cf5  mov      qword ptr [rbx + 0x110], rdi
142135cfc  mov      qword ptr [rbx + 0x118], rdi
142135d03  mov      qword ptr [rbx + 0x120], rdi
142135d0a  mov      qword ptr [rbx + 0x128], rdi
142135d11  mov      qword ptr [rbx + 0x130], rdi
142135d18  mov      qword ptr [rbx + 0x138], rdi
142135d1f  mov      qword ptr [rbx + 0x140], rdi
142135d26  call     0x142cedd60
142135d2b  lea      rcx, [rbx + 0x1d0]
142135d32  call     0x142cee0a0
142135d37  movaps   xmm0, xmmword ptr [rip + 0x1157002]
142135d3e  mov      rax, rbx
142135d41  movups   xmmword ptr [rbx + 0x200], xmm0
142135d48  mov      dword ptr [rbx + 0x210], edi
142135d4e  mov      qword ptr [rbx + 0x220], rdi
142135d55  mov      dword ptr [rbx + 0x1f8], 0xffffffff
142135d5f  mov      dword ptr [rbx + 0x228], edi
142135d65  movss    xmm0, dword ptr [rip + 0x205450b]
142135d6d  movss    dword ptr [rbx + 0x22c], xmm0
142135d75  movss    xmm1, dword ptr [rip + 0x20544ff]
142135d7d  movss    dword ptr [rbx + 0x230], xmm1
142135d85  mov      qword ptr [rbx + 0xf8], rdi
142135d8c  mov      qword ptr [rbx + 0x100], rdi
142135d93  mov      qword ptr [rbx + 0x108], rdi
142135d9a  mov      qword ptr [rbx + 0x110], rdi
142135da1  mov      qword ptr [rbx + 0x118], rdi
142135da8  mov      qword ptr [rbx + 0x120], rdi
142135daf  mov      qword ptr [rbx + 0x128], rdi
142135db6  mov      qword ptr [rbx + 0x130], rdi
142135dbd  mov      qword ptr [rbx + 0x138], rdi
142135dc4  mov      qword ptr [rbx + 0x140], rdi
142135dcb  mov      qword ptr [rbx + 0xb0], rdi
142135dd2  mov      qword ptr [rbx + 0xb8], rdi
142135dd9  mov      dword ptr [rbx + 0xc0], edi
142135ddf  mov      dword ptr [rbx + 0xc4], 0xffffffff
142135de9  mov      qword ptr [rbx + 0xc8], rdi
142135df0  mov      qword ptr [rbx + 0xd0], rdi
142135df7  mov      dword ptr [rbx + 0xd8], edi
142135dfd  mov      dword ptr [rbx + 0xdc], 0xffffffff
142135e07  mov      qword ptr [rbx + 0xe0], rdi
142135e0e  mov      qword ptr [rbx + 0xe8], rdi
142135e15  mov      dword ptr [rbx + 0xf0], edi
142135e1b  mov      dword ptr [rbx + 0xf4], 0xffffffff
142135e25  mov      rbx, qword ptr [rsp + 0x30]
142135e2a  add      rsp, 0x20
142135e2e  pop      rdi
142135e2f  ret      
### FUNC 0x142135e30 0x142136009 len=473
142135e30  mov      qword ptr [rsp + 8], rbx
142135e35  mov      qword ptr [rsp + 0x10], rsi
142135e3a  push     rdi
142135e3b  sub      rsp, 0x20
142135e3f  lea      rax, [rip + 0x125f272]
142135e46  mov      edi, edx
142135e48  mov      qword ptr [rcx], rax
142135e4b  mov      rsi, rcx
142135e4e  call     0x1421384e0
142135e53  mov      rcx, qword ptr [rsi + 0x108]
142135e5a  call     0x142cadf00
142135e5f  xor      ebx, ebx
142135e61  mov      qword ptr [rsi + 0x108], rbx
142135e68  mov      qword ptr [rsi + 0x110], rbx
142135e6f  mov      rcx, qword ptr [rsi + 0x118]
142135e76  call     0x142cadf00
142135e7b  mov      qword ptr [rsi + 0x118], rbx
142135e82  mov      qword ptr [rsi + 0x120], rbx
142135e89  mov      rcx, qword ptr [rsi + 0x128]
142135e90  call     0x142cadf00
142135e95  mov      qword ptr [rsi + 0x128], rbx
142135e9c  mov      qword ptr [rsi + 0x130], rbx
142135ea3  mov      rcx, qword ptr [rsi + 0x138]
142135eaa  call     0x142cadf00
142135eaf  mov      qword ptr [rsi + 0x138], rbx
142135eb6  mov      qword ptr [rsi + 0x140], rbx
142135ebd  mov      rcx, qword ptr [rsi + 0xb0]
142135ec4  call     0x142cadf00
142135ec9  mov      qword ptr [rsi + 0xb0], rbx
142135ed0  mov      qword ptr [rsi + 0xb8], rbx
142135ed7  mov      dword ptr [rsi + 0xc0], ebx
142135edd  mov      dword ptr [rsi + 0xc4], 0xffffffff
142135ee7  mov      rcx, qword ptr [rsi + 0xc8]
142135eee  call     0x142cadf00
142135ef3  mov      qword ptr [rsi + 0xc8], rbx
142135efa  mov      qword ptr [rsi + 0xd0], rbx
142135f01  mov      dword ptr [rsi + 0xd8], ebx
142135f07  mov      dword ptr [rsi + 0xdc], 0xffffffff
142135f11  mov      rcx, qword ptr [rsi + 0xe0]
142135f18  call     0x142cadf00
142135f1d  mov      qword ptr [rsi + 0xe0], rbx
142135f24  mov      qword ptr [rsi + 0xe8], rbx
142135f2b  mov      dword ptr [rsi + 0xf0], ebx
142135f31  mov      dword ptr [rsi + 0xf4], 0xffffffff
142135f3b  mov      rcx, qword ptr [rsi + 0xf8]
142135f42  call     0x142cadf00
142135f47  lea      rcx, [rsi + 0x1d0]
142135f4e  mov      qword ptr [rsi + 0xf8], rbx
142135f55  mov      qword ptr [rsi + 0x100], rbx
142135f5c  call     0x142cee280
142135f61  lea      rcx, [rsi + 0x1d0]
142135f68  call     0x142cee0c0
142135f6d  lea      rcx, [rsi + 0x148]
142135f74  call     0x142cedde0
142135f79  mov      rcx, qword ptr [rsi + 0x138]
142135f80  call     0x142cadf00
142135f85  mov      rcx, qword ptr [rsi + 0x128]
142135f8c  call     0x142cadf00
142135f91  mov      rcx, qword ptr [rsi + 0x118]
142135f98  call     0x142cadf00
142135f9d  mov      rcx, qword ptr [rsi + 0x108]
142135fa4  call     0x142cadf00
142135fa9  mov      rcx, qword ptr [rsi + 0xf8]
142135fb0  call     0x142cadf00
142135fb5  mov      rcx, qword ptr [rsi + 0xe0]
142135fbc  call     0x142cadf00
142135fc1  mov      rcx, qword ptr [rsi + 0xc8]
142135fc8  call     0x142cadf00
142135fcd  mov      rcx, qword ptr [rsi + 0xb0]
142135fd4  call     0x142cadf00
142135fd9  lea      rax, [rip + 0x125eef0]
142135fe0  mov      qword ptr [rsi], rax
142135fe3  test     dil, 1
142135fe7  je       0x142135ff6
142135fe9  mov      edx, 0x240
142135fee  mov      rcx, rsi
142135ff1  call     0x141baff90
142135ff6  mov      rbx, qword ptr [rsp + 0x30]
142135ffb  mov      rax, rsi
142135ffe  mov      rsi, qword ptr [rsp + 0x38]
142136003  add      rsp, 0x20
142136007  pop      rdi
142136008  ret      
### FUNC 0x142136010 0x142136023 len=19
142136010  push     rdi
142136012  sub      rsp, 0x30
142136016  mov      rdi, rcx
142136019  mov      ecx, dword ptr [rcx + 8]
14213601c  cmp      dword ptr [rdi + 0xc], ecx
14213601f  jne      0x142136082
142136021  mov      edx, ecx
### FUNC 0x142136023 0x142136082 len=95
142136023  mov      qword ptr [rsp + 0x40], rbx
142136028  sar      edx, 1
14213602a  lea      r8, [rip + 0xe449cf]
142136031  add      edx, ecx
142136033  mov      qword ptr [rsp + 0x20], r8
142136038  mov      eax, 2
14213603d  cmp      edx, eax
14213603f  cmovl    edx, eax
142136042  xor      r9d, r9d
142136045  mov      dword ptr [rdi + 8], edx
142136048  lea      ecx, [rdx + rdx*2]
14213604b  mov      edx, 0x10
142136050  shl      ecx, 5
142136053  call     0x142cadee0
142136058  movsxd   rcx, dword ptr [rdi + 0xc]
14213605c  mov      rbx, rax
14213605f  mov      rdx, qword ptr [rdi]
142136062  lea      r8, [rcx + rcx*2]
142136066  mov      rcx, rax
142136069  shl      r8, 5
14213606d  call     0x142efe2b0
142136072  mov      rcx, qword ptr [rdi]
142136075  call     0x142cadf00
14213607a  mov      qword ptr [rdi], rbx
14213607d  mov      rbx, qword ptr [rsp + 0x40]
### FUNC 0x142136082 0x14213609d len=27
142136082  movsxd   rcx, dword ptr [rdi + 0xc]
142136086  lea      eax, [rcx + 1]
142136089  mov      dword ptr [rdi + 0xc], eax
14213608c  lea      rax, [rcx + rcx*2]
142136090  shl      rax, 5
142136094  add      rax, qword ptr [rdi]
142136097  add      rsp, 0x30
14213609b  pop      rdi
14213609c  ret      
### FUNC 0x1421360a0 0x1421360b3 len=19
1421360a0  push     rdi
1421360a2  sub      rsp, 0x30
1421360a6  mov      rdi, rcx
1421360a9  mov      ecx, dword ptr [rcx + 8]
1421360ac  cmp      dword ptr [rdi + 0xc], ecx
1421360af  jne      0x14213610b
1421360b1  mov      eax, ecx
### FUNC 0x1421360b3 0x14213610b len=88
1421360b3  mov      qword ptr [rsp + 0x40], rbx
1421360b8  sar      eax, 1
1421360ba  lea      r8, [rip + 0xe4493f]
1421360c1  add      ecx, eax
1421360c3  mov      qword ptr [rsp + 0x20], r8
1421360c8  mov      eax, 2
1421360cd  mov      edx, 0x10
1421360d2  cmp      ecx, eax
1421360d4  cmovl    ecx, eax
1421360d7  xor      r9d, r9d
1421360da  mov      dword ptr [rdi + 8], ecx
1421360dd  shl      ecx, 8
1421360e0  call     0x142cadee0
1421360e5  movsxd   r8, dword ptr [rdi + 0xc]
1421360e9  mov      rcx, rax
1421360ec  mov      rdx, qword ptr [rdi]
1421360ef  mov      rbx, rax
1421360f2  shl      r8, 8
1421360f6  call     0x142efe2b0
1421360fb  mov      rcx, qword ptr [rdi]
1421360fe  call     0x142cadf00
142136103  mov      qword ptr [rdi], rbx
142136106  mov      rbx, qword ptr [rsp + 0x40]
### FUNC 0x14213610b 0x142136125 len=26
14213610b  movsxd   rcx, dword ptr [rdi + 0xc]
14213610f  lea      eax, [rcx + 1]
142136112  mov      dword ptr [rdi + 0xc], eax
142136115  mov      rax, rcx
142136118  shl      rax, 8
14213611c  add      rax, qword ptr [rdi]
14213611f  add      rsp, 0x30
142136123  pop      rdi
142136124  ret      
### FUNC 0x142136130 0x14213614d len=29
142136130  push     rbx
142136132  push     rsi
142136133  push     rdi
142136134  sub      rsp, 0x30
142136138  cmp      dword ptr [rcx + 0x14], -1
14213613c  mov      rbx, rcx
14213613f  jne      0x142136352
142136145  mov      r8d, dword ptr [rcx + 0xc]
142136149  mov      eax, r8d
14213614c  cdq      
### FUNC 0x14213614d 0x142136160 len=19
14213614d  mov      qword ptr [rsp + 0x50], rbp
142136152  sub      eax, edx
142136154  mov      qword ptr [rsp + 0x58], r14
142136159  sar      eax, 1
14213615b  mov      edx, 0x10
### FUNC 0x142136160 0x1421362f3 len=403
142136160  mov      qword ptr [rsp + 0x60], r15
142136165  lea      r14d, [rax + r8]
142136169  mov      eax, 2
14213616e  cmp      r14d, eax
142136171  lea      r8, [rip + 0xe44888]
142136178  mov      qword ptr [rsp + 0x20], r8
14213617d  cmovl    r14d, eax
142136181  xor      r9d, r9d
142136184  imul     ecx, r14d, 0xb0
14213618b  call     0x142cadee0
142136190  movsxd   r15, r14d
142136193  xor      edx, edx
142136195  imul     r8, r15, 0xb0
14213619c  mov      rcx, rax
14213619f  mov      rbp, rax
1421361a2  call     0x142efe950
1421361a7  movsxd   rcx, dword ptr [rbx + 0xc]
1421361ab  lea      rsi, [rbx + 0x14]
1421361af  mov      r9, qword ptr [rbx]
1421361b2  imul     r10, rcx, 0xb0
1421361b9  add      r10, rbp
1421361bc  cmp      rbp, r10
1421361bf  je       0x1421362db
1421361c5  lea      r8, [rbp + 0x50]
1421361c9  nop      dword ptr [rax]
1421361d0  mov      rdx, r9
1421361d3  lea      r8, [r8 + 0xb0]
1421361da  mov      rax, r9
1421361dd  mov      rcx, r9
1421361e0  add      r9, 0xb0
1421361e7  movups   xmm0, xmmword ptr [rdx]
1421361ea  movups   xmmword ptr [r8 - 0x100], xmm0
1421361f2  movups   xmm1, xmmword ptr [rdx + 0x10]
1421361f6  movups   xmmword ptr [r8 - 0xf0], xmm1
1421361fe  movups   xmm0, xmmword ptr [rdx + 0x20]
142136202  movups   xmmword ptr [r8 - 0xe0], xmm0
14213620a  movups   xmm1, xmmword ptr [rdx + 0x30]
14213620e  movups   xmmword ptr [r8 - 0xd0], xmm1
142136216  movups   xmm0, xmmword ptr [rdx + 0x40]
14213621a  movups   xmmword ptr [r8 - 0xc0], xmm0
142136222  mov      rax, qword ptr [rdx + 0x50]
142136226  mov      qword ptr [r8 - 0xb0], rax
14213622d  movzx    eax, byte ptr [rdx + 0x58]
142136231  mov      byte ptr [r8 - 0xa8], al
142136238  movzx    eax, byte ptr [rdx + 0x59]
14213623c  mov      byte ptr [r8 - 0xa7], al
142136243  movups   xmm0, xmmword ptr [rdx + 0x60]
142136247  movups   xmmword ptr [r8 - 0xa0], xmm0
14213624f  mov      rax, qword ptr [rdx + 0x70]
142136253  mov      qword ptr [r8 - 0x90], rax
14213625a  mov      eax, dword ptr [rdx + 0x78]
14213625d  mov      dword ptr [r8 - 0x88], eax
142136264  mov      eax, dword ptr [rdx + 0x7c]
142136267  mov      dword ptr [r8 - 0x84], eax
14213626e  mov      eax, dword ptr [rdx + 0x80]
142136274  mov      dword ptr [r8 - 0x80], eax
142136278  mov      eax, dword ptr [rdx + 0x84]
14213627e  mov      dword ptr [r8 - 0x7c], eax
142136282  mov      eax, dword ptr [rdx + 0x88]
142136288  mov      dword ptr [r8 - 0x78], eax
14213628c  mov      eax, dword ptr [rdx + 0x8c]
142136292  mov      dword ptr [r8 - 0x74], eax
142136296  mov      rax, qword ptr [rdx + 0x90]
14213629d  mov      qword ptr [r8 - 0x70], rax
1421362a1  mov      eax, dword ptr [rdx + 0x98]
1421362a7  mov      dword ptr [r8 - 0x68], eax
1421362ab  movzx    eax, byte ptr [rdx + 0x9c]
1421362b2  mov      byte ptr [r8 - 0x64], al
1421362b6  mov      eax, dword ptr [rdx + 0xa0]
1421362bc  mov      dword ptr [r8 - 0x60], eax
1421362c0  mov      eax, dword ptr [rdx + 0xa0]
1421362c6  mov      dword ptr [r8 - 0x60], eax
1421362ca  lea      rax, [r8 - 0x50]
1421362ce  cmp      rax, r10
1421362d1  jne      0x1421361d0
1421362d7  lea      rsi, [rbx + 0x14]
1421362db  movsxd   rcx, dword ptr [rbx + 0xc]
1421362df  lea      r9, [r15 - 1]
1421362e3  mov      r15, qword ptr [rsp + 0x60]
1421362e8  mov      r8, rcx
1421362eb  mov      dword ptr [rbx + 0x14], ecx
1421362ee  cmp      rcx, r9
1421362f1  jge      0x142136325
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
### FUNC 0x1421370c0 0x142137480 len=960
1421370c0  mov      qword ptr [rsp + 8], rbx
1421370c5  mov      qword ptr [rsp + 0x10], rsi
1421370ca  push     rdi
1421370cb  sub      rsp, 0x40
1421370cf  cmp      qword ptr [r8 + 0x40], 0
1421370d4  mov      rsi, r8
1421370d7  mov      rbx, rdx
1421370da  mov      rdi, rcx
1421370dd  je       0x142137470
1421370e3  mov      rcx, rdx
1421370e6  call     0x142cba920
1421370eb  test     al, al
1421370ed  je       0x142137470
1421370f3  mov      rcx, rbx
1421370f6  call     0x142cba7a0
1421370fb  movsxd   r9, dword ptr [rax + 0x1c]
1421370ff  movsxd   rdx, dword ptr [rax + 0x18]
142137103  cmp      r9d, -1
142137107  je       0x1421372b0
14213710d  mov      rax, qword ptr [rdi + 0xb0]
142137114  imul     rcx, r9, 0xb0
14213711b  cmp      dword ptr [rcx + rax + 0xa0], r9d
142137123  jne      0x142137130
142137125  cmp      byte ptr [rcx + rax + 0x59], 0
14213712a  jne      0x142137470
142137130  mov      r8, rsi
142137133  mov      edx, r9d
142137136  mov      rcx, rdi
142137139  call     0x142137e80
14213713e  mov      rax, qword ptr [rdi + 0x80]
142137145  lea      r9, [rsp + 0x60]
14213714a  lea      r8, [rsp + 0x68]
14213714f  lea      rdx, [rsp + 0x30]
142137154  lea      rcx, [rsp + 0x28]
142137159  mov      rbx, qword ptr [rax + 8]
14213715d  movabs   rax, 0x1e2421a4798a328
142137167  add      rbx, rax
14213716a  movabs   rax, 0xe1379e3cb308170d
142137174  ror      rbx, 0x22
142137178  xor      rbx, rax
14213717b  ror      rbx, 0x2b
14213717f  call     0x142001f80
142137184  mov      r8d, dword ptr [rsp + 0x60]
142137189  mov      ecx, dword ptr [rsp + 0x68]
14213718d  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
142137195  mov      rdi, rdx
142137198  and      rdx, qword ptr [rsp + 0x30]
14213719d  and      rdi, qword ptr [rsp + 0x28]
1421371a2  mov      rax, rdx
1421371a5  shr      rax, 1
1421371a8  shr      rdi, cl
1421371ab  movabs   rcx, 0x5555555555555555
1421371b5  and      rax, rcx
1421371b8  movabs   rcx, 0x3333333333333333
1421371c2  sub      rdx, rax
1421371c5  mov      rax, rdx
1421371c8  and      rdx, rcx
1421371cb  shr      rax, 2
1421371cf  and      rax, rcx
1421371d2  add      rax, rdx
1421371d5  mov      rcx, rax
1421371d8  shr      rcx, 4
1421371dc  add      rcx, rax
1421371df  movabs   rax, 0xf0f0f0f0f0f0f0f
1421371e9  and      rcx, rax
1421371ec  movabs   rax, 0x101010101010101
1421371f6  imul     rcx, rax
1421371fa  movzx    eax, byte ptr [r8 + rbx + 0x130]
142137203  shr      rcx, 0x38
142137207  add      rcx, rax
14213720a  mov      rax, qword ptr [rbx + 0x80]
142137211  mov      rdx, qword ptr [rax + rcx*8]
142137215  movabs   rax, 0x4d79452d486f9431
14213721f  ror      rdx, 0x38
142137223  lea      rcx, [rsp + 0x20]
142137228  add      rdx, rax
14213722b  mov      rax, qword ptr [rip + 0x1a42366]
142137232  xor      rdx, qword ptr [rax + 0x198]
142137239  movabs   rax, 0xec99e783d64e4c83
142137243  xor      rdx, rax
142137246  movabs   rax, 0x327aecc3f519246f
142137250  sub      rdx, rax
142137253  movzx    eax, byte ptr [rip + 0x1710e99]
14213725a  xor      rdx, rax
14213725d  mov      qword ptr [rsp + 0x20], rdx
142137262  call     0x140543440
142137267  nop      word ptr [rax + rax]
142137270  jae      0x1421372a3
142137272  shr      bl, 0
142137275  jb       0x1421372a9
142137277  call     0x14213a3ef
14213727c  sub      ebx, 0x4496134b
142137282  push     rax
142137283  mov      ebx, 0xac114a72
142137289  mov      edx, 0xff6f3e8b
14213728f  call     0x142145907
142137294  push     rsp
142137295  neg      bl
142137297  jae      0x142137289
142137299  mov      eax, 0x4d1aa96f
14213729f  mov      bl, 0xa3
1421372a2  call     0x142155e1a
1421372a7  rol      dword ptr [rcx - 0x6416ff8e], 1
1421372ae  add      byte ptr [rax], al
1421372b0  cmp      edx, -1
1421372b3  je       0x142137470
1421372b9  mov      rax, qword ptr [rdi + 0xc8]
1421372c0  imul     rcx, rdx, 0xb0
1421372c7  cmp      dword ptr [rcx + rax + 0xa8], edx
1421372ce  jne      0x1421372db
1421372d0  cmp      byte ptr [rcx + rax + 0x35], 0
1421372d5  jne      0x142137470
1421372db  mov      r8, rsi
1421372de  mov      rcx, rdi
1421372e1  call     0x142137de0
1421372e6  mov      rax, qword ptr [rdi + 0x80]
1421372ed  lea      r9, [rsp + 0x60]
1421372f2  lea      r8, [rsp + 0x68]
1421372f7  lea      rdx, [rsp + 0x28]
1421372fc  lea      rcx, [rsp + 0x30]
142137301  mov      rbx, qword ptr [rax + 8]
142137305  movabs   rax, 0x1e2421a4798a328
14213730f  add      rbx, rax
142137312  movabs   rax, 0xe1379e3cb308170d
14213731c  ror      rbx, 0x22
142137320  xor      rbx, rax
142137323  ror      rbx, 0x2b
142137327  call     0x142001f80
14213732c  mov      r8d, dword ptr [rsp + 0x60]
142137331  mov      ecx, dword ptr [rsp + 0x68]
142137335  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
14213733d  mov      rdi, rdx
142137340  and      rdx, qword ptr [rsp + 0x28]
142137345  and      rdi, qword ptr [rsp + 0x30]
14213734a  mov      rax, rdx
14213734d  shr      rax, 1
142137350  shr      rdi, cl
142137353  movabs   rcx, 0x5555555555555555
14213735d  and      rax, rcx
142137360  movabs   rcx, 0x3333333333333333
14213736a  sub      rdx, rax
14213736d  mov      rax, rdx
142137370  and      rdx, rcx
142137373  shr      rax, 2
142137377  and      rax, rcx
14213737a  add      rax, rdx
14213737d  mov      rcx, rax
142137380  shr      rcx, 4
142137384  add      rcx, rax
142137387  movabs   rax, 0xf0f0f0f0f0f0f0f
142137391  and      rcx, rax
142137394  movabs   rax, 0x101010101010101
14213739e  imul     rcx, rax
1421373a2  movzx    eax, byte ptr [r8 + rbx + 0x130]
1421373ab  shr      rcx, 0x38
1421373af  add      rcx, rax
1421373b2  mov      rax, qword ptr [rbx + 0x80]
1421373b9  mov      rdx, qword ptr [rax + rcx*8]
1421373bd  movabs   rax, 0x4d79452d486f9431
1421373c7  ror      rdx, 0x38
1421373cb  lea      rcx, [rsp + 0x20]
1421373d0  add      rdx, rax
1421373d3  mov      rax, qword ptr [rip + 0x1a421be]
1421373da  xor      rdx, qword ptr [rax + 0x198]
1421373e1  movabs   rax, 0xec99e783d64e4c83
1421373eb  xor      rdx, rax
1421373ee  movabs   rax, 0x327aecc3f519246f
1421373f8  sub      rdx, rax
1421373fb  movzx    eax, byte ptr [rip + 0x1710cf1]
142137402  xor      rdx, rax
142137405  mov      qword ptr [rsp + 0x20], rdx
14213740a  call     0x140543440
14213740f  nop      
142137410  and      dl, 0xff
142137413  mov      ch, ch
142137415  jae      0x142137429
142137417  nop      
142137418  nop      
142137419  mov      edi, 0x4ebcbcdb
14213741f  jae      0x1421545ba
142137425  sub      dh, 0x27
142137428  call     0x1421491a0
14213742d  sub      ch, 0x5f
142137430  mov      edx, 0x904ffc00
142137436  push     0x71
142137438  call     0x14214170c
14213743d  neg      al
14213743f  add      eax, 0x4c
142137442  mov      al, 0x38
142137445  imul     ebp, dword ptr [rbx - 0x57fe8cac], 0x48
14213744c  mov      eax, dword ptr [rsp + 0x20]
142137450  neg      edi
142137452  mov      rcx, rax
142137455  mov      edx, 4
14213745a  shl      rcx, 0x2b
14213745e  shr      rax, 0x15
142137462  or       rcx, rax
142137465  movsxd   rax, edi
142137468  and      rcx, rax
14213746b  call     0x141fffdb0
142137470  mov      rbx, qword ptr [rsp + 0x50]
142137475  mov      rsi, qword ptr [rsp + 0x58]
14213747a  add      rsp, 0x40
14213747e  pop      rdi
14213747f  ret      
### FUNC 0x142137480 0x1421374c0 len=64
142137480  test     r8, r8
142137483  je       0x142137dd6
142137489  mov      qword ptr [rsp + 0x10], rbx
14213748e  mov      qword ptr [rsp + 0x20], rsi
142137493  push     rbp
142137494  push     r14
142137496  push     r15
142137498  lea      rbp, [rsp - 0x30]
14213749d  sub      rsp, 0x130
1421374a4  mov      rsi, rcx
1421374a7  mov      r15, r9
1421374aa  mov      rcx, rdx
1421374ad  mov      r14, r8
1421374b0  mov      rbx, rdx
1421374b3  call     0x142cba920
1421374b8  test     al, al
1421374ba  je       0x142137dbe
### FUNC 0x1421374c0 0x142137dbe len=2302
1421374c0  mov      qword ptr [rsp + 0x150], rdi
1421374c8  mov      rcx, rbx
1421374cb  movaps   xmmword ptr [rsp + 0x120], xmm6
1421374d3  movaps   xmmword ptr [rsp + 0x110], xmm7
1421374db  movaps   xmmword ptr [rsp + 0x100], xmm8
1421374e4  movaps   xmmword ptr [rsp + 0xf0], xmm9
1421374ed  movaps   xmmword ptr [rsp + 0xe0], xmm10
1421374f6  movaps   xmmword ptr [rsp + 0xd0], xmm11
1421374ff  movaps   xmmword ptr [rsp + 0xc0], xmm12
142137508  movaps   xmmword ptr [rsp + 0xb0], xmm13
142137511  call     0x142cba7a0
142137516  movsxd   rbx, dword ptr [rax + 0x1c]
14213751a  movsxd   rdi, dword ptr [rax + 0x18]
14213751e  cmp      ebx, -1
142137521  je       0x142137930
142137527  mov      rax, qword ptr [rsi + 0xb0]
14213752e  imul     rcx, rbx, 0xb0
142137535  cmp      dword ptr [rcx + rax + 0xa0], ebx
14213753c  jne      0x142137549
14213753e  cmp      byte ptr [rcx + rax + 0x59], 0
142137543  jne      0x142137d70
142137549  mov      rcx, qword ptr [rsi + 0xa0]
142137550  call     0x142cb4770
142137555  mov      rcx, qword ptr [rsi + 0xa0]
14213755c  movaps   xmm6, xmm0
14213755f  call     0x142cb48a0
142137564  movups   xmm4, xmmword ptr [r15 + 0x10]
142137569  movaps   xmm3, xmm0
14213756c  movaps   xmm12, xmmword ptr [rip + 0x18e347c]
142137574  subps    xmm4, xmm6
142137577  shufps   xmm3, xmm0, 0xc9
14213757b  movaps   xmm1, xmm0
14213757e  shufps   xmm1, xmm0, 0xd2
142137582  movaps   xmm8, xmm0
142137586  xorps    xmm8, xmmword ptr [rip + 0x18e3472]
14213758e  movaps   xmmword ptr [rsp + 0x40], xmm0
142137593  movaps   xmm7, xmm8
142137597  shufps   xmm7, xmm8, 0xff
14213759c  movaps   xmm2, xmm4
14213759f  shufps   xmm2, xmm4, 0xc9
1421375a3  movaps   xmm0, xmm4
1421375a6  mulps    xmm2, xmm1
1421375a9  shufps   xmm0, xmm4, 0xd2
1421375ad  mulps    xmm0, xmm3
1421375b0  subps    xmm2, xmm0
1421375b3  movss    xmm0, dword ptr [rsp + 0x4c]
1421375b9  shufps   xmm0, xmm0, 0
1421375bd  mulps    xmm0, xmm4
1421375c0  addps    xmm2, xmm0
1421375c3  movaps   xmm13, xmm2
1421375c7  shufps   xmm13, xmm2, 0xc9
1421375cc  mulps    xmm13, xmm1
1421375d0  movaps   xmm1, xmm8
1421375d4  shufps   xmm1, xmm8, 0xd2
1421375d9  shufps   xmm2, xmm2, 0xd2
1421375dd  mulps    xmm2, xmm3
1421375e0  movups   xmm3, xmmword ptr [r15]
1421375e4  movaps   xmm0, xmm3
1421375e7  movaps   xmm6, xmm3
1421375ea  shufps   xmm0, xmm3, 0xd2
1421375ee  subps    xmm13, xmm2
1421375f2  shufps   xmm6, xmm3, 0xff
1421375f6  movaps   xmm2, xmm8
1421375fa  shufps   xmm2, xmm8, 0xc9
1421375ff  mulps    xmm2, xmm0
142137602  movaps   xmm0, xmm3
142137605  mulps    xmm13, xmmword ptr [rip + 0x1155773]
14213760d  shufps   xmm0, xmm3, 0xc9
142137611  mulps    xmm1, xmm0
142137614  movaps   xmm0, xmm7
142137617  addps    xmm13, xmm4
14213761b  mulps    xmm0, xmm3
14213761e  movaps   xmm4, xmm8
142137622  mulps    xmm7, xmm6
142137625  subps    xmm2, xmm1
142137628  mulps    xmm4, xmm3
14213762b  mulps    xmm8, xmm6
14213762f  movaps   xmm1, xmm4
142137632  shufps   xmm1, xmm4, 0x55
142137636  addps    xmm8, xmm0
14213763a  movaps   xmm0, xmm4
14213763d  shufps   xmm0, xmm4, 0
142137641  addps    xmm1, xmm0
142137644  shufps   xmm4, xmm4, 0xaa
142137648  addps    xmm2, xmm8
14213764c  addps    xmm1, xmm4
14213764f  andnps   xmm12, xmm2
142137653  subps    xmm7, xmm1
142137656  andps    xmm7, xmmword ptr [rip + 0x18e3393]
14213765d  orps     xmm12, xmm7
142137661  movaps   xmm2, xmm12
142137665  movaps   xmm11, xmm12
142137669  shufps   xmm2, xmm12, 0x55
14213766e  movaps   xmm1, xmm12
142137672  shufps   xmm11, xmm12, 0xaa
142137677  movaps   xmm8, xmm2
14213767b  mulss    xmm8, xmm2
142137680  movaps   xmm4, xmm11
142137684  mulss    xmm4, xmm11
142137689  movaps   xmm0, xmm12
14213768d  addss    xmm8, xmm8
142137692  mulss    xmm1, xmm2
142137696  movss    xmm6, dword ptr [rip + 0xe43446]
14213769e  addss    xmm1, xmm1
1421376a2  shufps   xmm0, xmm12, 0xff
1421376a7  addss    xmm4, xmm4
1421376ab  movaps   xmm3, xmm0
1421376ae  movaps   xmm10, xmm0
1421376b2  mulss    xmm3, xmm11
1421376b7  movaps   xmm9, xmm12
1421376bb  mulss    xmm0, xmm12
1421376c0  mulss    xmm9, xmm11
1421376c5  addss    xmm4, xmm8
1421376ca  addss    xmm3, xmm3
1421376ce  mulss    xmm11, xmm2
1421376d3  mulss    xmm10, xmm2
1421376d8  subss    xmm11, xmm0
1421376dd  mulss    xmm12, xmm12
1421376e2  addss    xmm3, xmm1
1421376e6  movaps   xmm1, xmm6
1421376e9  subss    xmm1, xmm4
1421376ed  movaps   xmm0, xmm3
1421376f0  call     0x1426ce1e4
1421376f5  movaps   xmm1, xmm6
1421376f8  movss    dword ptr [rbp - 0x68], xmm13
1421376fe  addss    xmm12, xmm12
142137703  shufps   xmm13, xmm13, 0x55
142137708  addss    xmm9, xmm9
14213770d  movss    dword ptr [rbp - 0x64], xmm13
142137713  movaps   xmm7, xmm0
142137716  mov      qword ptr [rbp - 0x70], r14
14213771a  addss    xmm10, xmm10
14213771f  movss    dword ptr [rbp - 0x60], xmm7
142137724  addss    xmm11, xmm11
142137729  mov      dword ptr [rbp - 0x58], 0x3f800000
142137730  addss    xmm12, xmm8
142137735  addss    xmm9, xmm10
14213773a  movaps   xmm0, xmm11
14213773e  subss    xmm1, xmm12
142137743  andps    xmm1, xmmword ptr [rip + 0xe433a6]
14213774a  maxss    xmm1, dword ptr [rip + 0xffd7da]
142137752  divss    xmm6, xmm1
142137756  movaps   xmm1, xmm9
14213775a  movss    dword ptr [rbp - 0x5c], xmm6
14213775f  call     0x1426ce1e4
142137764  mov      rcx, qword ptr [rbp + 0x70]
142137768  subss    xmm0, xmm7
14213776c  lea      r8, [rsp + 0x50]
142137771  mov      edx, ebx
142137773  mov      eax, dword ptr [rcx + 0x30]
142137776  movups   xmm1, xmmword ptr [rcx + 0x10]
14213777a  movss    dword ptr [rbp - 0x54], xmm0
14213777f  movups   xmm0, xmmword ptr [rcx]
142137782  movaps   xmmword ptr [rsp + 0x50], xmm0
142137787  movsd    xmm0, qword ptr [rcx + 0x20]
14213778c  mov      dword ptr [rbp - 0x80], eax
14213778f  mov      eax, dword ptr [rcx + 0x34]
142137792  movsd    qword ptr [rsp + 0x70], xmm0
142137798  movss    xmm0, dword ptr [rcx + 0x2c]
14213779d  movaps   xmmword ptr [rsp + 0x60], xmm1
1421377a2  movss    xmm1, dword ptr [rcx + 0x28]
1421377a7  mov      dword ptr [rbp - 0x7c], eax
1421377aa  mov      rax, qword ptr [rcx + 0x38]
1421377ae  mov      rcx, rsi
1421377b1  movss    dword ptr [rsp + 0x7c], xmm0
1421377b7  movss    dword ptr [rsp + 0x78], xmm1
1421377bd  mov      qword ptr [rbp - 0x78], rax
1421377c1  call     0x142137e80
1421377c6  mov      rax, qword ptr [rsi + 0x80]
1421377cd  lea      r9, [rbp + 0x60]
1421377d1  lea      r8, [rsp + 0x20]
1421377d6  lea      rdx, [rsp + 0x40]
1421377db  lea      rcx, [rsp + 0x30]
1421377e0  mov      rbx, qword ptr [rax + 8]
1421377e4  movabs   rax, 0x1e2421a4798a328
1421377ee  add      rbx, rax
1421377f1  movabs   rax, 0xe1379e3cb308170d
1421377fb  ror      rbx, 0x22
1421377ff  xor      rbx, rax
142137802  ror      rbx, 0x2b
142137806  call     0x142001f80
14213780b  mov      r8d, dword ptr [rbp + 0x60]
14213780f  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
142137817  mov      ecx, dword ptr [rsp + 0x20]
14213781b  mov      rdi, rdx
14213781e  and      rdx, qword ptr [rsp + 0x40]
142137823  and      rdi, qword ptr [rsp + 0x30]
142137828  mov      rax, rdx
14213782b  shr      rax, 1
14213782e  shr      rdi, cl
142137831  movabs   rcx, 0x5555555555555555
14213783b  and      rax, rcx
14213783e  movabs   rcx, 0x3333333333333333
142137848  sub      rdx, rax
14213784b  mov      rax, rdx
14213784e  and      rdx, rcx
142137851  shr      rax, 2
142137855  and      rax, rcx
142137858  add      rax, rdx
14213785b  mov      rcx, rax
14213785e  shr      rcx, 4
142137862  add      rcx, rax
142137865  movabs   rax, 0xf0f0f0f0f0f0f0f
14213786f  and      rcx, rax
142137872  movabs   rax, 0x101010101010101
14213787c  imul     rcx, rax
142137880  movzx    eax, byte ptr [r8 + rbx + 0x130]
142137889  shr      rcx, 0x38
14213788d  add      rcx, rax
142137890  mov      rax, qword ptr [rbx + 0x80]
142137897  mov      rdx, qword ptr [rax + rcx*8]
14213789b  movabs   rax, 0x4d79452d486f9431
1421378a5  ror      rdx, 0x38
1421378a9  lea      rcx, [rsp + 0x28]
1421378ae  add      rdx, rax
1421378b1  mov      rax, qword ptr [rip + 0x1a41ce0]
1421378b8  xor      rdx, qword ptr [rax + 0x198]
1421378bf  movabs   rax, 0xec99e783d64e4c83
1421378c9  xor      rdx, rax
1421378cc  movabs   rax, 0x327aecc3f519246f
1421378d6  sub      rdx, rax
1421378d9  movzx    eax, byte ptr [rip + 0x1710813]
1421378e0  xor      rdx, rax
1421378e3  mov      qword ptr [rsp + 0x28], rdx
1421378e8  call     0x140543440
1421378ed  nop      dword ptr [rax]
1421378f0  jle      0x142137929
1421378f2  xchg     dh, dh
1421378f4  jg       0x142137905
1421378f6  nop      
1421378f7  nop      
1421378f8  rdtsc    
1421378fa  push     rcx
1421378fb  push     rdx
1421378fc  call     0x14213a57f
142137901  mov      esi, 0xc7fbb29
142137907  mov      dl, 0x34
14213790a  push     -0x635be181
14213790f  add      ch, 0x13
142137912  call     0x142156f96
142137917  add      dl, 0x7c
14213791a  sub      cl, 0x5d
14213791d  add      ebp, -0x2a
142137920  add      bh, 0xa6
142137923  add      bl, 0xc8
142137926  rcr      dword ptr [rax - 0x162d813f], 0x1b
14213792d  add      al, 0
14213792f  add      byte ptr [rbx - 0x7bf00001], al
### FUNC 0x142137dbe 0x142137dd7 len=25
142137dbe  lea      r11, [rsp + 0x130]
142137dc6  mov      rbx, qword ptr [r11 + 0x28]
142137dca  mov      rsi, qword ptr [r11 + 0x38]
142137dce  mov      rsp, r11
142137dd1  pop      r15
142137dd3  pop      r14
142137dd5  pop      rbp
142137dd6  ret      
### FUNC 0x142137f20 0x1421384d4 len=1460
142137f20  mov      qword ptr [rsp + 0x10], rbx
142137f25  mov      qword ptr [rsp + 0x18], rbp
142137f2a  mov      qword ptr [rsp + 0x20], rsi
142137f2f  push     rdi
142137f30  push     r12
142137f32  push     r13
142137f34  push     r14
142137f36  push     r15
142137f38  sub      rsp, 0x50
142137f3c  mov      rbp, rcx
142137f3f  mov      rdi, rdx
142137f42  mov      rcx, rdx
142137f45  call     0x141b88910
142137f4a  movsxd   r8, dword ptr [rbp + 0xc0]
142137f51  xor      r9d, r9d
142137f54  movsxd   rbx, dword ptr [rbp + 0xf0]
142137f5b  xor      ecx, ecx
142137f5d  test     r8, r8
142137f60  jle      0x142137f86
142137f62  mov      rax, qword ptr [rbp + 0xb0]
142137f69  add      rax, 0x98
142137f6f  nop      
142137f70  cmp      dword ptr [rax + 8], ecx
142137f73  jne      0x142137f78
142137f75  add      r9d, dword ptr [rax]
142137f78  inc      ecx
142137f7a  add      rax, 0xb0
142137f80  sub      r8, 1
142137f84  jne      0x142137f70
142137f86  movsxd   rdx, dword ptr [rbp + 0xd8]
142137f8d  xor      ecx, ecx
142137f8f  test     rdx, rdx
142137f92  jle      0x142137fb7
142137f94  mov      rax, qword ptr [rbp + 0xc8]
142137f9b  add      rax, 0x98
142137fa1  cmp      dword ptr [rax + 0x10], ecx
142137fa4  jne      0x142137fa9
142137fa6  add      r9d, dword ptr [rax]
142137fa9  inc      ecx
142137fab  add      rax, 0xb0
142137fb1  sub      rdx, 1
142137fb5  jne      0x142137fa1
142137fb7  mov      edx, dword ptr [rbp + 0x224]
142137fbd  mov      r8d, ebx
142137fc0  mov      rcx, rdi
142137fc3  call     0x141b88940
142137fc8  mov      rsi, qword ptr [rdi]
142137fcb  lea      edx, [rbx + rbx*2]
142137fce  mov      r13, qword ptr [rdi + 8]
142137fd2  mov      rcx, rsi
142137fd5  mov      rdi, qword ptr [rdi + 0x10]
142137fd9  shl      edx, 3
142137fdc  call     0x141c23430
142137fe1  mov      edx, ebx
142137fe3  mov      rcx, r13
142137fe6  shl      edx, 5
142137fe9  call     0x141c23430
142137fee  xor      r10d, r10d
142137ff1  xor      r15d, r15d
142137ff4  cmp      rbx, 4
142137ff8  jl       0x142138235
142137ffe  lea      r14, [rbx - 4]
142138002  mov      ecx, 0xa0
142138007  shr      r14, 2
14213800b  lea      rdx, [r13 + 8]
14213800f  inc      r14
142138012  lea      r8, [rsi + 0x20]
142138016  mov      r11d, 2
14213801c  lea      r15, [r14*4]
142138024  nop      dword ptr [rax]
142138028  nop      dword ptr [rax + rax]
142138030  mov      r9, qword ptr [rbp + 0xe0]
142138037  cmp      dword ptr [rcx + r9 - 0x58], r10d
14213803c  jne      0x1421380b2
14213803e  mov      eax, dword ptr [rcx + r9 - 0xa0]
142138046  mov      dword ptr [r8 - 0x20], eax
14213804a  mov      eax, dword ptr [rcx + r9 - 0x9c]
142138052  mov      dword ptr [r8 - 0x1c], eax
142138056  mov      eax, dword ptr [rcx + r9 - 0x98]
14213805e  mov      dword ptr [r8 - 0x18], eax
142138062  mov      dword ptr [r8 - 0xc], 0xff
14213806a  mov      eax, dword ptr [rcx + r9 - 0x90]
142138072  mov      dword ptr [rdx - 8], eax
142138075  mov      eax, dword ptr [rcx + r9 - 0x8c]
14213807d  mov      dword ptr [rdx - 4], eax
142138080  mov      eax, dword ptr [rcx + r9 - 0x88]
142138088  mov      dword ptr [rdx], eax
14213808a  mov      eax, dword ptr [rcx + r9 - 0x80]
14213808f  mov      dword ptr [rdx + 4], eax
142138092  mov      eax, dword ptr [rcx + r9 - 0x7c]
142138097  mov      dword ptr [rdx + 8], eax
14213809a  mov      eax, dword ptr [rcx + r9 - 0x78]
14213809f  mov      dword ptr [rdx + 0xc], eax
1421380a2  mov      eax, dword ptr [rcx + r9 - 0x60]
1421380a7  mov      dword ptr [rdx + 0x10], eax
1421380aa  mov      eax, dword ptr [rcx + r9 - 0x5c]
1421380af  mov      dword ptr [rdx + 0x14], eax
1421380b2  mov      r9, qword ptr [rbp + 0xe0]
1421380b9  lea      eax, [r11 - 1]
1421380bd  cmp      dword ptr [r9 + rcx - 8], eax
1421380c2  jne      0x142138126
1421380c4  mov      eax, dword ptr [r9 + rcx - 0x50]
1421380c9  mov      dword ptr [r8 - 8], eax
1421380cd  mov      eax, dword ptr [r9 + rcx - 0x4c]
1421380d2  mov      dword ptr [r8 - 4], eax
1421380d6  mov      eax, dword ptr [r9 + rcx - 0x48]
1421380db  mov      dword ptr [r8], eax
1421380de  mov      dword ptr [r8 + 0xc], 0xff
1421380e6  mov      eax, dword ptr [r9 + rcx - 0x40]
1421380eb  mov      dword ptr [rdx + 0x18], eax
1421380ee  mov      eax, dword ptr [r9 + rcx - 0x3c]
1421380f3  mov      dword ptr [rdx + 0x1c], eax
1421380f6  mov      eax, dword ptr [r9 + rcx - 0x38]
1421380fb  mov      dword ptr [rdx + 0x20], eax
1421380fe  mov      eax, dword ptr [r9 + rcx - 0x30]
142138103  mov      dword ptr [rdx + 0x24], eax
142138106  mov      eax, dword ptr [r9 + rcx - 0x2c]
14213810b  mov      dword ptr [rdx + 0x28], eax
14213810e  mov      eax, dword ptr [r9 + rcx - 0x28]
142138113  mov      dword ptr [rdx + 0x2c], eax
142138116  mov      eax, dword ptr [r9 + rcx - 0x10]
14213811b  mov      dword ptr [rdx + 0x30], eax
14213811e  mov      eax, dword ptr [r9 + rcx - 0xc]
142138123  mov      dword ptr [rdx + 0x34], eax
142138126  mov      r9, qword ptr [rbp + 0xe0]
14213812d  cmp      dword ptr [rcx + r9 + 0x48], r11d
142138132  jne      0x142138196
142138134  mov      eax, dword ptr [rcx + r9]
142138138  mov      dword ptr [r8 + 0x10], eax
14213813c  mov      eax, dword ptr [rcx + r9 + 4]
142138141  mov      dword ptr [r8 + 0x14], eax
142138145  mov      eax, dword ptr [rcx + r9 + 8]
14213814a  mov      dword ptr [r8 + 0x18], eax
14213814e  mov      dword ptr [r8 + 0x24], 0xff
142138156  mov      eax, dword ptr [rcx + r9 + 0x10]
14213815b  mov      dword ptr [rdx + 0x38], eax
14213815e  mov      eax, dword ptr [rcx + r9 + 0x14]
142138163  mov      dword ptr [rdx + 0x3c], eax
142138166  mov      eax, dword ptr [rcx + r9 + 0x18]
14213816b  mov      dword ptr [rdx + 0x40], eax
14213816e  mov      eax, dword ptr [rcx + r9 + 0x20]
142138173  mov      dword ptr [rdx + 0x44], eax
142138176  mov      eax, dword ptr [rcx + r9 + 0x24]
14213817b  mov      dword ptr [rdx + 0x48], eax
14213817e  mov      eax, dword ptr [rcx + r9 + 0x28]
142138183  mov      dword ptr [rdx + 0x4c], eax
142138186  mov      eax, dword ptr [rcx + r9 + 0x40]
14213818b  mov      dword ptr [rdx + 0x50], eax
14213818e  mov      eax, dword ptr [rcx + r9 + 0x44]
142138193  mov      dword ptr [rdx + 0x54], eax
142138196  mov      r9, qword ptr [rbp + 0xe0]
14213819d  lea      eax, [r11 + 1]
1421381a1  cmp      dword ptr [r9 + rcx + 0x98], eax
1421381a9  jne      0x142138214
1421381ab  mov      eax, dword ptr [r9 + rcx + 0x50]
1421381b0  mov      dword ptr [r8 + 0x28], eax
1421381b4  mov      eax, dword ptr [r9 + rcx + 0x54]
1421381b9  mov      dword ptr [r8 + 0x2c], eax
1421381bd  mov      eax, dword ptr [r9 + rcx + 0x58]
1421381c2  mov      dword ptr [r8 + 0x30], eax
1421381c6  mov      dword ptr [r8 + 0x3c], 0xff
1421381ce  mov      eax, dword ptr [r9 + rcx + 0x60]
1421381d3  mov      dword ptr [rdx + 0x58], eax
1421381d6  mov      eax, dword ptr [r9 + rcx + 0x64]
1421381db  mov      dword ptr [rdx + 0x5c], eax
1421381de  mov      eax, dword ptr [r9 + rcx + 0x68]
1421381e3  mov      dword ptr [rdx + 0x60], eax
1421381e6  mov      eax, dword ptr [r9 + rcx + 0x70]
1421381eb  mov      dword ptr [rdx + 0x64], eax
1421381ee  mov      eax, dword ptr [r9 + rcx + 0x74]
1421381f3  mov      dword ptr [rdx + 0x68], eax
1421381f6  mov      eax, dword ptr [r9 + rcx + 0x78]
1421381fb  mov      dword ptr [rdx + 0x6c], eax
1421381fe  mov      eax, dword ptr [r9 + rcx + 0x90]
142138206  mov      dword ptr [rdx + 0x70], eax
142138209  mov      eax, dword ptr [r9 + rcx + 0x94]
142138211  mov      dword ptr [rdx + 0x74], eax
142138214  add      r10d, 4
142138218  add      r11d, 4
14213821c  add      r8, 0x60
142138220  add      rcx, 0x140
142138227  sub      rdx, -0x80
14213822b  sub      r14, 1
14213822f  jne      0x142138030
142138235  cmp      r15, rbx
142138238  jge      0x1421382e6
14213823e  mov      r8, r15
142138241  lea      r9, [r15*2 + 1]
142138249  shl      r8, 5
14213824d  lea      rcx, [r15 + r15*4]
142138251  add      r9, r15
142138254  shl      rcx, 4
142138258  add      r8, 8
14213825c  add      r8, r13
14213825f  sub      rbx, r15
142138262  lea      r9, [rsi + r9*8]
142138266  mov      rdx, qword ptr [rbp + 0xe0]
14213826d  cmp      dword ptr [rdx + rcx + 0x48], r10d
142138272  jne      0x1421382d1
142138274  mov      eax, dword ptr [rdx + rcx]
142138277  mov      dword ptr [r9 - 8], eax
14213827b  mov      eax, dword ptr [rdx + rcx + 4]
14213827f  mov      dword ptr [r9 - 4], eax
142138283  mov      eax, dword ptr [rdx + rcx + 8]
142138287  mov      dword ptr [r9], eax
14213828a  mov      dword ptr [r9 + 0xc], 0xff
142138292  mov      eax, dword ptr [rdx + rcx + 0x10]
142138296  mov      dword ptr [r8 - 8], eax
14213829a  mov      eax, dword ptr [rdx + rcx + 0x14]
14213829e  mov      dword ptr [r8 - 4], eax
1421382a2  mov      eax, dword ptr [rdx + rcx + 0x18]
1421382a6  mov      dword ptr [r8], eax
1421382a9  mov      eax, dword ptr [rdx + rcx + 0x20]
1421382ad  mov      dword ptr [r8 + 4], eax
1421382b1  mov      eax, dword ptr [rdx + rcx + 0x24]
1421382b5  mov      dword ptr [r8 + 8], eax
1421382b9  mov      eax, dword ptr [rdx + rcx + 0x28]
1421382bd  mov      dword ptr [r8 + 0xc], eax
1421382c1  mov      eax, dword ptr [rdx + rcx + 0x40]
1421382c5  mov      dword ptr [r8 + 0x10], eax
1421382c9  mov      eax, dword ptr [rdx + rcx + 0x44]
1421382cd  mov      dword ptr [r8 + 0x14], eax
1421382d1  inc      r10d
1421382d4  add      rcx, 0x50
1421382d8  add      r9, 0x18
1421382dc  add      r8, 0x20
1421382e0  sub      rbx, 1
1421382e4  jne      0x142138266
1421382e6  mov      rcx, qword ptr [rbp + 0x88]
1421382ed  cmp      qword ptr [rcx + 0x298], 0
1421382f5  je       0x142138301
1421382f7  lea      rdx, [rsp + 0x20]
1421382fc  call     0x141ffab90
142138301  mov      rcx, qword ptr [rbp + 0xa0]
142138308  xor      r9d, r9d
14213830b  mov      rax, rcx
14213830e  mov      r14d, r9d
142138311  shr      rax, 0x30
142138315  mov      r12d, r9d
142138318  cmp      eax, 0xffff
14213831d  jne      0x142138331
14213831f  cmp      ecx, -1
142138322  jne      0x142138331
142138324  shr      rcx, 0x20
142138328  test     cx, cx
14213832b  je       0x1421383e6
142138331  cmp      dword ptr [rbp + 0xc0], r9d
142138338  jle      0x14213838e
14213833a  mov      rbx, r9
14213833d  nop      dword ptr [rax]
142138340  mov      r15, qword ptr [rbp + 0xb0]
142138347  cmp      dword ptr [rbx + r15 + 0xa0], r12d
14213834f  jne      0x142138378
142138351  mov      r8d, dword ptr [rbx + r15 + 0x98]
142138359  mov      rdx, qword ptr [rbx + r15 + 0x90]
142138361  add      r8d, r8d
142138364  movsxd   rax, r14d
142138367  lea      rcx, [rdi + rax*2]
14213836b  call     0x141c232f0
142138370  add      r14d, dword ptr [rbx + r15 + 0x98]
142138378  inc      r12d
14213837b  add      rbx, 0xb0
142138382  cmp      r12d, dword ptr [rbp + 0xc0]
142138389  jl       0x142138340
14213838b  xor      r9d, r9d
14213838e  movsxd   r8, r14d
142138391  test     r14d, r14d
142138394  jle      0x1421383e0
142138396  mov      rdx, r9
142138399  nop      dword ptr [rax]
1421383a0  movzx    eax, word ptr [rdi + rdx*2]
1421383a4  lea      rcx, [rax + rax*2]
1421383a8  mov      word ptr [rsi + rcx*8 + 0xc], r9w
1421383ae  movzx    eax, word ptr [rdi + rdx*2]
1421383b2  lea      rcx, [rax + rax*2]
1421383b6  mov      word ptr [rsi + rcx*8 + 0xe], r9w
1421383bc  movzx    eax, word ptr [rdi + rdx*2]
1421383c0  lea      rcx, [rax + rax*2]
1421383c4  mov      word ptr [rsi + rcx*8 + 0x10], r9w
1421383ca  movzx    eax, word ptr [rdi + rdx*2]
1421383ce  inc      rdx
1421383d1  lea      rcx, [rax + rax*2]
1421383d5  mov      word ptr [rsi + rcx*8 + 0x12], r9w
1421383db  cmp      rdx, r8
1421383de  jl       0x1421383a0
1421383e0  mov      r12d, 1
1421383e6  cmp      dword ptr [rbp + 0xd8], 0
1421383ed  mov      eax, r9d
1421383f0  mov      dword ptr [rsp + 0x80], eax
1421383f7  jle      0x1421384b6
1421383fd  mov      r15, r9
142138400  mov      r13, qword ptr [rbp + 0xc8]
142138407  cmp      dword ptr [r15 + r13 + 0xa8], eax
14213840f  jne      0x14213849a
142138415  mov      r8d, dword ptr [r15 + r13 + 0x98]
14213841d  mov      rdx, qword ptr [r15 + r13 + 0x90]
142138425  add      r8d, r8d
142138428  movsxd   rbx, r14d
14213842b  lea      rcx, [rdi + rbx*2]
14213842f  call     0x141c232f0
142138434  add      r14d, dword ptr [r15 + r13 + 0x98]
14213843c  movsxd   rdx, r14d
14213843f  cmp      rbx, rdx
142138442  jge      0x142138490
142138444  xor      r9d, r9d
142138447  nop      word ptr [rax + rax]
142138450  movzx    eax, word ptr [rdi + rbx*2]
142138454  lea      rcx, [rax + rax*2]
142138458  mov      word ptr [rsi + rcx*8 + 0xc], r12w
14213845e  movzx    eax, word ptr [rdi + rbx*2]
142138462  lea      rcx, [rax + rax*2]
142138466  mov      word ptr [rsi + rcx*8 + 0xe], r9w
14213846c  movzx    eax, word ptr [rdi + rbx*2]
142138470  lea      rcx, [rax + rax*2]
142138474  mov      word ptr [rsi + rcx*8 + 0x10], r9w
14213847a  movzx    eax, word ptr [rdi + rbx*2]
14213847e  inc      rbx
142138481  lea      rcx, [rax + rax*2]
142138485  mov      word ptr [rsi + rcx*8 + 0x12], r9w
14213848b  cmp      rbx, rdx
14213848e  jl       0x142138450
142138490  mov      eax, dword ptr [rsp + 0x80]
142138497  inc      r12d
14213849a  inc      eax
14213849c  add      r15, 0xb0
1421384a3  mov      dword ptr [rsp + 0x80], eax
1421384aa  cmp      eax, dword ptr [rbp + 0xd8]
1421384b0  jl       0x142138400
1421384b6  lea      r11, [rsp + 0x50]
1421384bb  mov      rbx, qword ptr [r11 + 0x38]
1421384bf  mov      rbp, qword ptr [r11 + 0x40]
1421384c3  mov      rsi, qword ptr [r11 + 0x48]
1421384c7  mov      rsp, r11
1421384ca  pop      r15
1421384cc  pop      r14
1421384ce  pop      r13
1421384d0  pop      r12
1421384d2  pop      rdi
1421384d3  ret      
### FUNC 0x1421384e0 0x1421384e9 len=9
1421384e0  push     rbx
1421384e2  push     rsi
1421384e3  push     r12
1421384e5  sub      rsp, 0x40
### FUNC 0x1421384e9 0x1421387f4 len=779
1421384e9  mov      qword ptr [rsp + 0x60], rbp
1421384ee  xor      r12d, r12d
1421384f1  mov      rsi, rcx
1421384f4  mov      qword ptr [rsp + 0x68], rdi
1421384f9  mov      edi, r12d
1421384fc  mov      qword ptr [rsp + 0x70], r13
142138501  mov      qword ptr [rsp + 0x38], r14
142138506  cmp      dword ptr [rcx + 0xc0], r12d
14213850d  jle      0x1421385c0
142138513  mov      r14d, r12d
142138516  nop      word ptr [rax + rax]
142138520  mov      rbx, qword ptr [rsi + 0xb0]
142138527  add      rbx, r14
14213852a  cmp      dword ptr [rbx + 0xa0], edi
142138530  jne      0x1421385ab
142138532  mov      rcx, rbx
142138535  call     0x142ced8f0
14213853a  mov      rdx, qword ptr [rbx + 0x50]
14213853e  mov      rcx, qword ptr [rsi + 0xa0]
142138545  call     0x142cb3a40
14213854a  lea      rcx, [rbx + 0x20]
14213854e  call     0x142ccc1a0
142138553  cmp      byte ptr [rbx + 0x9c], r12b
14213855a  je       0x14213857e
14213855c  mov      r8d, dword ptr [rbx + 0x98]
142138563  lea      rcx, [rsi + 0x148]
14213856a  mov      rdx, qword ptr [rbx + 0x90]
142138571  add      r8d, r8d
142138574  xor      r9d, r9d
142138577  call     0x142cee060
14213857c  jmp      0x14213858a
14213857e  mov      rcx, qword ptr [rbx + 0x90]
142138585  call     0x141baff90
14213858a  mov      eax, dword ptr [rsi + 0xc4]
142138590  mov      rcx, qword ptr [rsi + 0xb0]
142138597  mov      dword ptr [r14 + rcx + 0xa0], eax
14213859f  dec      dword ptr [rsi + 0xb8]
1421385a5  mov      dword ptr [rsi + 0xc4], edi
1421385ab  inc      edi
1421385ad  add      r14, 0xb0
1421385b4  cmp      edi, dword ptr [rsi + 0xc0]
1421385ba  jl       0x142138520
1421385c0  mov      r14d, r12d
1421385c3  mov      qword ptr [rsp + 0x30], r15
1421385c8  mov      r13d, 0xffff
1421385ce  cmp      dword ptr [rsi + 0xd8], r12d
1421385d5  jle      0x1421386c2
1421385db  mov      r15, r12
1421385de  nop      
1421385e0  mov      rbp, qword ptr [rsi + 0xc8]
1421385e7  add      rbp, r15
1421385ea  cmp      dword ptr [rbp + 0xa8], r14d
1421385f1  jne      0x1421386ab
1421385f7  mov      rcx, rbp
1421385fa  call     0x142ced8f0
1421385ff  mov      rcx, qword ptr [rbp + 0x2c]
142138603  call     0x142cb3e80
142138608  mov      rdi, rax
14213860b  nop      dword ptr [rax + rax]
142138610  mov      rax, rdi
142138613  shr      rax, 0x30
142138617  cmp      eax, r13d
14213861a  jne      0x14213862d
14213861c  cmp      edi, -1
14213861f  jne      0x14213862d
142138621  mov      rax, rdi
142138624  shr      rax, 0x20
142138628  test     ax, ax
14213862b  je       0x142138649
14213862d  mov      rcx, rdi
142138630  call     0x142cb46b0
142138635  mov      rcx, qword ptr [rbp + 0x2c]
142138639  mov      rdx, rdi
14213863c  mov      rbx, rax
14213863f  call     0x142cb3a40
142138644  mov      rdi, rbx
142138647  jmp      0x142138610
142138649  mov      rcx, qword ptr [rbp + 0x2c]
14213864d  call     0x142cc4150
142138652  cmp      byte ptr [rbp + 0x9c], r12b
142138659  je       0x14213867d
14213865b  mov      r8d, dword ptr [rbp + 0x98]
142138662  lea      rcx, [rsi + 0x148]
142138669  mov      rdx, qword ptr [rbp + 0x90]
142138670  add      r8d, r8d
142138673  xor      r9d, r9d
142138676  call     0x142cee060
14213867b  jmp      0x142138689
14213867d  mov      rcx, qword ptr [rbp + 0x90]
142138684  call     0x141baff90
142138689  mov      eax, dword ptr [rsi + 0xdc]
14213868f  mov      rcx, qword ptr [rsi + 0xc8]
142138696  mov      dword ptr [rcx + r15 + 0xa8], eax
14213869e  dec      dword ptr [rsi + 0xd0]
1421386a4  mov      dword ptr [rsi + 0xdc], r14d
1421386ab  inc      r14d
1421386ae  add      r15, 0xb0
1421386b5  cmp      r14d, dword ptr [rsi + 0xd8]
1421386bc  jl       0x1421385e0
1421386c2  mov      edi, r12d
1421386c5  cmp      dword ptr [rsi + 0x114], r12d
1421386cc  jle      0x142138725
1421386ce  mov      r14, r12
1421386d1  mov      rbx, qword ptr [rsi + 0x108]
1421386d8  add      rbx, r14
1421386db  lea      rcx, [rbx + 0x20]
1421386df  call     0x142ccc1a0
1421386e4  mov      rcx, rbx
1421386e7  call     0x142ced8f0
1421386ec  cmp      byte ptr [rbx + 0x5c], r12b
1421386f0  je       0x14213870e
1421386f2  mov      r8d, dword ptr [rbx + 0x58]
1421386f6  lea      rcx, [rsi + 0x148]
1421386fd  mov      rdx, qword ptr [rbx + 0x50]
142138701  add      r8d, r8d
142138704  xor      r9d, r9d
142138707  call     0x142cee060
14213870c  jmp      0x142138717
14213870e  mov      rcx, qword ptr [rbx + 0x50]
142138712  call     0x141baff90
142138717  inc      edi
142138719  add      r14, 0x60
14213871d  cmp      edi, dword ptr [rsi + 0x114]
142138723  jl       0x1421386d1
142138725  mov      ebp, r12d
142138728  cmp      dword ptr [rsi + 0x124], r12d
14213872f  jle      0x1421387d4
142138735  mov      r15, r12
142138738  nop      dword ptr [rax + rax]
142138740  mov      rdi, qword ptr [rsi + 0x118]
142138747  mov      ebx, r12d
14213874a  add      rdi, r15
14213874d  cmp      dword ptr [rdi + 0x38], r12d
142138751  jle      0x142138777
142138753  nop      dword ptr [rax]
142138757  nop      word ptr [rax + rax]
142138760  movsxd   rcx, ebx
142138763  shl      rcx, 6
142138767  add      rcx, qword ptr [rdi + 0x30]
14213876b  call     0x142cd7b20
142138770  inc      ebx
142138772  cmp      ebx, dword ptr [rdi + 0x38]
142138775  jl       0x142138760
142138777  mov      rcx, qword ptr [rdi + 0x30]
14213877b  call     0x142cadf00
142138780  mov      rcx, rdi
142138783  call     0x142ced8f0
142138788  cmp      byte ptr [rdi + 0xec], r12b
14213878f  je       0x1421387b3
142138791  mov      r8d, dword ptr [rdi + 0xe8]
142138798  lea      rcx, [rsi + 0x148]
14213879f  mov      rdx, qword ptr [rdi + 0xe0]
1421387a6  add      r8d, r8d
1421387a9  xor      r9d, r9d
1421387ac  call     0x142cee060
1421387b1  jmp      0x1421387bf
1421387b3  mov      rcx, qword ptr [rdi + 0xe0]
1421387ba  call     0x141baff90
1421387bf  inc      ebp
1421387c1  add      r15, 0x100
1421387c8  cmp      ebp, dword ptr [rsi + 0x124]
1421387ce  jl       0x142138740
1421387d4  mov      ecx, r12d
1421387d7  mov      r15, qword ptr [rsp + 0x30]
1421387dc  mov      r14, qword ptr [rsp + 0x38]
1421387e1  mov      rdi, qword ptr [rsp + 0x68]
1421387e6  mov      rbp, qword ptr [rsp + 0x60]
1421387eb  cmp      dword ptr [rsi + 0xf0], r12d
1421387f2  jle      0x142138833
### FUNC 0x1421387f4 0x1421388ec len=248
1421387f4  mov      rdx, r12
1421387f7  nop      word ptr [rax + rax]
142138800  mov      r8, qword ptr [rsi + 0xe0]
142138807  cmp      dword ptr [rdx + r8 + 0x48], ecx
14213880c  jne      0x142138825
14213880e  mov      eax, dword ptr [rsi + 0xf4]
142138814  mov      dword ptr [rdx + r8 + 0x48], eax
142138819  dec      dword ptr [rsi + 0xe8]
14213881f  mov      dword ptr [rsi + 0xf4], ecx
142138825  inc      ecx
142138827  add      rdx, 0x50
14213882b  cmp      ecx, dword ptr [rsi + 0xf0]
142138831  jl       0x142138800
142138833  mov      rcx, qword ptr [rsi + 0xa0]
14213883a  mov      rax, rcx
14213883d  shr      rax, 0x30
142138841  cmp      eax, r13d
142138844  jne      0x142138854
142138846  cmp      ecx, -1
142138849  jne      0x142138854
14213884b  shr      rcx, 0x20
14213884f  test     cx, cx
142138852  je       0x14213886e
142138854  mov      rcx, qword ptr [rsi + 0xa0]
14213885b  call     0x142cc4150
142138860  mov      rax, qword ptr [rip + 0x125c849]
142138867  mov      qword ptr [rsi + 0xa0], rax
14213886e  mov      dword ptr [rsi + 0x210], r12d
142138875  xorps    xmm0, xmm0
142138878  movups   xmmword ptr [rsi + 0x200], xmm0
14213887f  mov      ecx, dword ptr [rsi + 0x98]
142138885  cmp      ecx, -1
142138888  je       0x1421388a8
14213888a  call     0x141c524c0
14213888f  test     rax, rax
142138892  je       0x14213889e
142138894  mov      dl, 1
142138896  mov      rcx, rax
142138899  call     0x141c5d9b0
14213889e  mov      dword ptr [rsi + 0x98], 0xffffffff
1421388a8  movss    xmm0, dword ptr [rip + 0x20519c8]
1421388b0  lea      rbx, [rip + 0xe42149]
1421388b7  movss    dword ptr [rsi + 0x22c], xmm0
1421388bf  movss    xmm1, dword ptr [rip + 0x20519b5]
1421388c7  movss    dword ptr [rsi + 0x230], xmm1
1421388cf  mov      word ptr [rsi + 0x9c], r13w
1421388d7  mov      r13, qword ptr [rsp + 0x70]
1421388dc  mov      dword ptr [rsi + 0x114], r12d
1421388e3  cmp      dword ptr [rsi + 0x110], r12d
1421388ea  jge      0x142138927
### FUNC 0x1421388ec 0x142138a70 len=388
1421388ec  mov      rcx, qword ptr [rsi + 0x108]
1421388f3  mov      dword ptr [rsi + 0x110], r12d
1421388fa  call     0x142cadf00
1421388ff  mov      eax, dword ptr [rsi + 0x110]
142138905  xor      r9d, r9d
142138908  mov      r8, rbx
14213890b  mov      qword ptr [rsp + 0x20], rbx
142138910  mov      edx, 0x10
142138915  lea      ecx, [rax + rax*2]
142138918  shl      ecx, 5
14213891b  call     0x142cadee0
142138920  mov      qword ptr [rsi + 0x108], rax
142138927  mov      dword ptr [rsi + 0x124], r12d
14213892e  cmp      dword ptr [rsi + 0x120], r12d
142138935  jge      0x14213896f
142138937  mov      rcx, qword ptr [rsi + 0x118]
14213893e  mov      dword ptr [rsi + 0x120], r12d
142138945  call     0x142cadf00
14213894a  mov      ecx, dword ptr [rsi + 0x120]
142138950  xor      r9d, r9d
142138953  shl      ecx, 8
142138956  mov      r8, rbx
142138959  mov      edx, 0x10
14213895e  mov      qword ptr [rsp + 0x20], rbx
142138963  call     0x142cadee0
142138968  mov      qword ptr [rsi + 0x118], rax
14213896f  mov      dword ptr [rsi + 0x134], r12d
142138976  cmp      dword ptr [rsi + 0x130], r12d
14213897d  jge      0x1421389b7
14213897f  mov      rcx, qword ptr [rsi + 0x128]
142138986  mov      dword ptr [rsi + 0x130], r12d
14213898d  call     0x142cadf00
142138992  mov      ecx, dword ptr [rsi + 0x130]
142138998  xor      r9d, r9d
14213899b  shl      ecx, 2
14213899e  mov      r8, rbx
1421389a1  mov      edx, 0x10
1421389a6  mov      qword ptr [rsp + 0x20], rbx
1421389ab  call     0x142cadee0
1421389b0  mov      qword ptr [rsi + 0x128], rax
1421389b7  mov      dword ptr [rsi + 0x144], r12d
1421389be  cmp      dword ptr [rsi + 0x140], r12d
1421389c5  jge      0x1421389ff
1421389c7  mov      rcx, qword ptr [rsi + 0x138]
1421389ce  mov      dword ptr [rsi + 0x140], r12d
1421389d5  call     0x142cadf00
1421389da  mov      ecx, dword ptr [rsi + 0x140]
1421389e0  xor      r9d, r9d
1421389e3  shl      ecx, 2
1421389e6  mov      r8, rbx
1421389e9  mov      edx, 0x10
1421389ee  mov      qword ptr [rsp + 0x20], rbx
1421389f3  call     0x142cadee0
1421389f8  mov      qword ptr [rsi + 0x138], rax
1421389ff  mov      dword ptr [rsi + 0x104], r12d
142138a06  cmp      dword ptr [rsi + 0x100], r12d
142138a0d  jge      0x142138a4a
142138a0f  mov      rcx, qword ptr [rsi + 0xf8]
142138a16  mov      dword ptr [rsi + 0x100], r12d
142138a1d  call     0x142cadf00
142138a22  mov      eax, dword ptr [rsi + 0x100]
142138a28  xor      r9d, r9d
142138a2b  mov      r8, rbx
142138a2e  mov      qword ptr [rsp + 0x20], rbx
142138a33  mov      edx, 0x10
142138a38  lea      ecx, [rax + rax*4]
142138a3b  shl      ecx, 4
142138a3e  call     0x142cadee0
142138a43  mov      qword ptr [rsi + 0xf8], rax
142138a4a  and      byte ptr [rsi + 0xac], 0xfe
142138a51  mov      qword ptr [rsi + 0x220], r12
142138a58  mov      word ptr [rsi + 0x228], r12w
142138a60  mov      byte ptr [rsi + 0x22a], r12b
142138a67  add      rsp, 0x40
142138a6b  pop      r12
142138a6d  pop      rsi
142138a6e  pop      rbx
142138a6f  ret      
### FUNC 0x142138a70 0x142138ab2 len=66
142138a70  mov      qword ptr [rsp + 0x10], rsi
142138a75  push     rdi
142138a76  sub      rsp, 0x30
142138a7a  movsxd   rsi, edx
142138a7d  mov      rdi, rcx
142138a80  test     edx, edx
142138a82  jne      0x142138aa2
142138a84  xor      eax, eax
142138a86  mov      dword ptr [rcx + 0x14], 0xffffffff
142138a8d  mov      qword ptr [rcx], rax
142138a90  mov      qword ptr [rcx + 8], rax
142138a94  mov      dword ptr [rcx + 0x10], eax
142138a97  mov      rsi, qword ptr [rsp + 0x48]
142138a9c  add      rsp, 0x30
142138aa0  pop      rdi
142138aa1  ret      
142138aa2  lea      r8, [rip + 0xe41f57]
142138aa9  imul     ecx, esi, 0xb0
142138aaf  xor      r9d, r9d
### FUNC 0x142138ab2 0x142138af5 len=67
142138ab2  mov      qword ptr [rsp + 0x40], rbx
142138ab7  mov      edx, 0x10
142138abc  mov      qword ptr [rsp + 0x20], r8
142138ac1  call     0x142cadee0
142138ac6  imul     r8, rsi, 0xb0
142138acd  xor      edx, edx
142138acf  mov      rcx, rax
142138ad2  mov      rbx, rax
142138ad5  call     0x142efe950
142138ada  xor      eax, eax
142138adc  mov      qword ptr [rdi], rbx
142138adf  mov      rbx, qword ptr [rsp + 0x40]
142138ae4  lea      ecx, [rsi - 1]
142138ae7  mov      dword ptr [rdi + 0xc], esi
142138aea  mov      dword ptr [rdi + 8], eax
142138aed  mov      qword ptr [rdi + 0x10], rax
142138af1  test     ecx, ecx
142138af3  jle      0x142138b1d
### FUNC 0x142138af5 0x142138b3d len=72
142138af5  mov      edx, eax
142138af7  nop      word ptr [rax + rax]
142138b00  lea      ecx, [rax + 1]
142138b03  mov      rax, qword ptr [rdi]
142138b06  lea      rdx, [rdx + 0xb0]
142138b0d  mov      dword ptr [rdx + rax - 0x10], ecx
142138b11  mov      eax, ecx
142138b13  mov      esi, dword ptr [rdi + 0xc]
142138b16  lea      ecx, [rsi - 1]
142138b19  cmp      eax, ecx
142138b1b  jl       0x142138b00
142138b1d  movsxd   rax, esi
142138b20  mov      rsi, qword ptr [rsp + 0x48]
142138b25  imul     rcx, rax, 0xb0
142138b2c  mov      rax, qword ptr [rdi]
142138b2f  mov      dword ptr [rcx + rax - 0x10], 0xffffffff
142138b37  add      rsp, 0x30
142138b3b  pop      rdi
142138b3c  ret      
### FUNC 0x142138b40 0x142138b75 len=53
142138b40  mov      qword ptr [rsp + 0x10], rsi
142138b45  push     rdi
142138b46  sub      rsp, 0x30
142138b4a  movsxd   rsi, edx
142138b4d  mov      rdi, rcx
142138b50  test     edx, edx
142138b52  jne      0x142138b72
142138b54  xor      eax, eax
142138b56  mov      dword ptr [rcx + 0x14], 0xffffffff
142138b5d  mov      qword ptr [rcx], rax
142138b60  mov      qword ptr [rcx + 8], rax
142138b64  mov      dword ptr [rcx + 0x10], eax
142138b67  mov      rsi, qword ptr [rsp + 0x48]
142138b6c  add      rsp, 0x30
142138b70  pop      rdi
142138b71  ret      
142138b72  lea      ecx, [rsi + rsi*4]
### FUNC 0x142138b75 0x142138bc6 len=81
142138b75  mov      qword ptr [rsp + 0x40], rbx
142138b7a  lea      r8, [rip + 0xe41e7f]
142138b81  shl      ecx, 4
142138b84  xor      r9d, r9d
142138b87  mov      qword ptr [rsp + 0x20], r8
142138b8c  mov      edx, 0x10
142138b91  call     0x142cadee0
142138b96  lea      r8, [rsi + rsi*4]
142138b9a  xor      edx, edx
142138b9c  shl      r8, 4
142138ba0  mov      rcx, rax
142138ba3  mov      rbx, rax
142138ba6  call     0x142efe950
142138bab  xor      eax, eax
142138bad  mov      qword ptr [rdi], rbx
142138bb0  mov      rbx, qword ptr [rsp + 0x40]
142138bb5  lea      ecx, [rsi - 1]
142138bb8  mov      dword ptr [rdi + 0xc], esi
142138bbb  mov      dword ptr [rdi + 8], eax
142138bbe  mov      qword ptr [rdi + 0x10], rax
142138bc2  test     ecx, ecx
142138bc4  jle      0x142138bea
### FUNC 0x142138bc6 0x142138c0a len=68
142138bc6  mov      edx, eax
142138bc8  nop      dword ptr [rax + rax]
142138bd0  lea      ecx, [rax + 1]
142138bd3  mov      rax, qword ptr [rdi]
142138bd6  lea      rdx, [rdx + 0x50]
142138bda  mov      dword ptr [rdx + rax - 8], ecx
142138bde  mov      eax, ecx
142138be0  mov      esi, dword ptr [rdi + 0xc]
142138be3  lea      ecx, [rsi - 1]
142138be6  cmp      eax, ecx
142138be8  jl       0x142138bd0
142138bea  movsxd   rax, esi
142138bed  mov      rsi, qword ptr [rsp + 0x48]
142138bf2  lea      rcx, [rax + rax*4]
142138bf6  mov      rax, qword ptr [rdi]
142138bf9  add      rcx, rcx
142138bfc  mov      dword ptr [rax + rcx*8 - 8], 0xffffffff
142138c04  add      rsp, 0x30
142138c08  pop      rdi
142138c09  ret      
### FUNC 0x142138c10 0x142138c52 len=66
142138c10  mov      qword ptr [rsp + 0x10], rsi
142138c15  push     rdi
142138c16  sub      rsp, 0x30
142138c1a  movsxd   rsi, edx
142138c1d  mov      rdi, rcx
142138c20  test     edx, edx
142138c22  jne      0x142138c42
142138c24  xor      eax, eax
142138c26  mov      dword ptr [rcx + 0x14], 0xffffffff
142138c2d  mov      qword ptr [rcx], rax
142138c30  mov      qword ptr [rcx + 8], rax
142138c34  mov      dword ptr [rcx + 0x10], eax
142138c37  mov      rsi, qword ptr [rsp + 0x48]
142138c3c  add      rsp, 0x30
142138c40  pop      rdi
142138c41  ret      
142138c42  lea      r8, [rip + 0xe41db7]
142138c49  imul     ecx, esi, 0xb0
142138c4f  xor      r9d, r9d
### FUNC 0x142138c52 0x142138c95 len=67
142138c52  mov      qword ptr [rsp + 0x40], rbx
142138c57  mov      edx, 0x10
142138c5c  mov      qword ptr [rsp + 0x20], r8
142138c61  call     0x142cadee0
142138c66  imul     r8, rsi, 0xb0
142138c6d  xor      edx, edx
142138c6f  mov      rcx, rax
142138c72  mov      rbx, rax
142138c75  call     0x142efe950
142138c7a  xor      eax, eax
142138c7c  mov      qword ptr [rdi], rbx
142138c7f  mov      rbx, qword ptr [rsp + 0x40]
142138c84  lea      ecx, [rsi - 1]
142138c87  mov      dword ptr [rdi + 0xc], esi
142138c8a  mov      dword ptr [rdi + 8], eax
142138c8d  mov      qword ptr [rdi + 0x10], rax
142138c91  test     ecx, ecx
142138c93  jle      0x142138cbd
### FUNC 0x142138c95 0x142138cdd len=72
142138c95  mov      edx, eax
142138c97  nop      word ptr [rax + rax]
142138ca0  lea      ecx, [rax + 1]
142138ca3  mov      rax, qword ptr [rdi]
142138ca6  lea      rdx, [rdx + 0xb0]
142138cad  mov      dword ptr [rdx + rax - 8], ecx
142138cb1  mov      eax, ecx
142138cb3  mov      esi, dword ptr [rdi + 0xc]
142138cb6  lea      ecx, [rsi - 1]
142138cb9  cmp      eax, ecx
142138cbb  jl       0x142138ca0
142138cbd  movsxd   rax, esi
142138cc0  mov      rsi, qword ptr [rsp + 0x48]
142138cc5  imul     rcx, rax, 0xb0
142138ccc  mov      rax, qword ptr [rdi]
142138ccf  mov      dword ptr [rcx + rax - 8], 0xffffffff
142138cd7  add      rsp, 0x30
142138cdb  pop      rdi
142138cdc  ret      
### FUNC 0x142138ce0 0x14213907d len=925
142138ce0  mov      r11, rsp
142138ce3  push     rbx
142138ce4  push     rsi
142138ce5  push     rdi
142138ce6  push     r14
142138ce8  sub      rsp, 0x48
142138cec  movzx    eax, byte ptr [r8]
142138cf0  lea      r9, [r11 + 8]
142138cf4  mov      byte ptr [rcx + 0x78], al
142138cf7  mov      r14, r8
142138cfa  mov      qword ptr [rcx + 0x80], rdx
142138d01  lea      r8, [r11 + 0x10]
142138d05  mov      rdi, qword ptr [rdx + 8]
142138d09  movabs   rax, 0x1e2421a4798a328
142138d13  add      rdi, rax
142138d16  lea      rdx, [r11 - 0x38]
142138d1a  ror      rdi, 0x22
142138d1e  movabs   rax, 0xe1379e3cb308170d
142138d28  xor      rdi, rax
142138d2b  mov      rbx, rcx
142138d2e  lea      rcx, [r11 + 0x20]
142138d32  ror      rdi, 0x2b
142138d36  call     0x142001f80
142138d3b  mov      r8d, dword ptr [rsp + 0x70]
142138d40  mov      ecx, dword ptr [rsp + 0x78]
142138d44  mov      rdx, qword ptr [rdi + r8*8 + 0x110]
142138d4c  mov      rsi, rdx
142138d4f  and      rdx, qword ptr [rsp + 0x30]
142138d54  and      rsi, qword ptr [rsp + 0x88]
142138d5c  mov      rax, rdx
142138d5f  shr      rax, 1
142138d62  shr      rsi, cl
142138d65  movabs   rcx, 0x5555555555555555
142138d6f  and      rax, rcx
142138d72  movabs   rcx, 0x3333333333333333
142138d7c  sub      rdx, rax
142138d7f  mov      rax, rdx
142138d82  and      rdx, rcx
142138d85  shr      rax, 2
142138d89  and      rax, rcx
142138d8c  add      rax, rdx
142138d8f  mov      rcx, rax
142138d92  shr      rcx, 4
142138d96  add      rcx, rax
142138d99  movabs   rax, 0xf0f0f0f0f0f0f0f
142138da3  and      rcx, rax
142138da6  movabs   rax, 0x101010101010101
142138db0  imul     rcx, rax
142138db4  movzx    eax, byte ptr [r8 + rdi + 0x130]
142138dbd  shr      rcx, 0x38
142138dc1  add      rcx, rax
142138dc4  mov      rax, qword ptr [rdi + 0x80]
142138dcb  mov      rdx, qword ptr [rax + rcx*8]
142138dcf  movabs   rax, 0x4d79452d486f9431
142138dd9  ror      rdx, 0x38
142138ddd  lea      rcx, [rsp + 0x80]
142138de5  add      rdx, rax
142138de8  mov      rax, qword ptr [rip + 0x1a407a9]
142138def  xor      rdx, qword ptr [rax + 0x198]
142138df6  movabs   rax, 0xec99e783d64e4c83
142138e00  xor      rdx, rax
142138e03  movabs   rax, 0x327aecc3f519246f
142138e0d  sub      rdx, rax
142138e10  movzx    eax, byte ptr [rip + 0x170f2dc]
142138e17  xor      rdx, rax
142138e1a  mov      qword ptr [rsp + 0x80], rdx
142138e22  call     0x140543440
142138e27  nop      word ptr [rax + rax]
142138e30  jl       0x142138e45
142138e32  mov      al, al
142138e34  jge      0x142138e62
142138e36  nop      
142138e38  nop      
142138e3a  mov      dh, 0xf
142138e3d  mov      cl, 0xca
142138e40  sub      bl, 0xb2
142138e43  sub      ebx, 0xb6097c90
142138e49  add      ebx, 0x1bbf0a22
142138e4f  jns      0x14213a6d1
142138e55  call     0x142147730
142138e5a  sub      bl, 0x41
142138e5d  sub      dl, 0xdf
142138e60  ja       0x1421495e3
142138e66  and      byte ptr [rbp + r9*8 - 0x7b74b79b], 0x24
142138e6f  add      byte ptr [rax], 0
142138e72  add      bh, dh
142138e74  fimul    word ptr [rax - 0x75]
142138e77  enter    -0x3eb8, -0x18
142138e7b  adc      eax, 0x2be1c148
142138e80  or       rcx, rax
142138e83  movsxd   rax, esi
142138e86  and      rcx, rax
142138e89  mov      qword ptr [rbx + 0x88], rcx
142138e90  cmp      dword ptr [rip + 0x20155c5], 2
142138e97  sete     dil
142138e9b  jne      0x142138ea7
142138e9d  cmp      byte ptr [r14], 0
142138ea1  jne      0x142139073
142138ea7  mov      edx, 0x10
142138eac  mov      ecx, 0x100
142138eb1  call     0x142cf23a0
142138eb6  lea      rcx, [rbx + 0x1d0]
142138ebd  mov      edx, eax
142138ebf  call     0x142cee200
142138ec4  lea      rcx, [rbx + 0xb0]
142138ecb  test     dil, dil
142138ece  je       0x142138ee3
142138ed0  mov      edx, 1
142138ed5  add      rsp, 0x48
142138ed9  pop      r14
142138edb  pop      rdi
142138edc  pop      rsi
142138edd  pop      rbx
142138ede  jmp      0x142138a70
142138ee3  mov      edx, 0x40
142138ee8  call     0x142138a70
142138eed  lea      rcx, [rbx + 0xc8]
142138ef4  mov      edx, 0x40
142138ef9  call     0x142138c10
142138efe  lea      rcx, [rbx + 0xe0]
142138f05  mov      edx, 0x400
142138f0a  call     0x142138b40
142138f0f  cmp      dword ptr [rbx + 0x110], 0x10
142138f16  lea      rdi, [rip + 0xe41ae3]
142138f1d  jge      0x142138f5d
142138f1f  mov      rcx, qword ptr [rbx + 0x108]
142138f26  mov      dword ptr [rbx + 0x110], 0x10
142138f30  call     0x142cadf00
142138f35  mov      eax, dword ptr [rbx + 0x110]
142138f3b  xor      r9d, r9d
142138f3e  mov      r8, rdi
142138f41  mov      qword ptr [rsp + 0x20], rdi
142138f46  mov      edx, 0x10
142138f4b  lea      ecx, [rax + rax*2]
142138f4e  shl      ecx, 5
142138f51  call     0x142cadee0
142138f56  mov      qword ptr [rbx + 0x108], rax
142138f5d  cmp      dword ptr [rbx + 0x120], 0x40
142138f64  jge      0x142138fa1
142138f66  mov      rcx, qword ptr [rbx + 0x118]
142138f6d  mov      dword ptr [rbx + 0x120], 0x40
142138f77  call     0x142cadf00
142138f7c  mov      ecx, dword ptr [rbx + 0x120]
142138f82  xor      r9d, r9d
142138f85  shl      ecx, 8
142138f88  mov      r8, rdi
142138f8b  mov      edx, 0x10
142138f90  mov      qword ptr [rsp + 0x20], rdi
142138f95  call     0x142cadee0
142138f9a  mov      qword ptr [rbx + 0x118], rax
142138fa1  cmp      dword ptr [rbx + 0x130], 0x10
142138fa8  jge      0x142138fe5
142138faa  mov      rcx, qword ptr [rbx + 0x128]
142138fb1  mov      dword ptr [rbx + 0x130], 0x10
142138fbb  call     0x142cadf00
142138fc0  mov      ecx, dword ptr [rbx + 0x130]
142138fc6  xor      r9d, r9d
142138fc9  shl      ecx, 2
142138fcc  mov      r8, rdi
142138fcf  mov      edx, 0x10
142138fd4  mov      qword ptr [rsp + 0x20], rdi
142138fd9  call     0x142cadee0
142138fde  mov      qword ptr [rbx + 0x128], rax
142138fe5  cmp      dword ptr [rbx + 0x140], 0x40
142138fec  jge      0x142139029
142138fee  mov      rcx, qword ptr [rbx + 0x138]
142138ff5  mov      dword ptr [rbx + 0x140], 0x40
142138fff  call     0x142cadf00
142139004  mov      ecx, dword ptr [rbx + 0x140]
14213900a  xor      r9d, r9d
14213900d  shl      ecx, 2
142139010  mov      r8, rdi
142139013  mov      edx, 0x10
142139018  mov      qword ptr [rsp + 0x20], rdi
14213901d  call     0x142cadee0
142139022  mov      qword ptr [rbx + 0x138], rax
142139029  cmp      dword ptr [rbx + 0x100], 0x400
142139033  jge      0x142139073
142139035  mov      rcx, qword ptr [rbx + 0xf8]
14213903c  mov      dword ptr [rbx + 0x100], 0x400
142139046  call     0x142cadf00
14213904b  mov      eax, dword ptr [rbx + 0x100]
142139051  xor      r9d, r9d
142139054  mov      r8, rdi
142139057  mov      qword ptr [rsp + 0x20], rdi
14213905c  mov      edx, 0x10
142139061  lea      ecx, [rax + rax*4]
142139064  shl      ecx, 4
142139067  call     0x142cadee0
14213906c  mov      qword ptr [rbx + 0xf8], rax
142139073  add      rsp, 0x48
142139077  pop      r14
142139079  pop      rdi
14213907a  pop      rsi
14213907b  pop      rbx
14213907c  ret      
### FUNC 0x142139080 0x142139562 len=1250
142139080  mov      qword ptr [rsp + 0x10], rbx
142139085  push     rbp
142139086  push     rsi
142139087  push     rdi
142139088  push     r12
14213908a  push     r13
14213908c  push     r14
14213908e  push     r15
142139090  sub      rsp, 0xf0
142139097  mov      rsi, qword ptr [rsp + 0x150]
14213909f  mov      r14, rdx
1421390a2  xor      edi, edi
1421390a4  movaps   xmmword ptr [rsp + 0x90], xmm11
1421390ad  mov      r10, r9
1421390b0  movaps   xmmword ptr [rsp + 0x80], xmm12
1421390b9  mov      r9, r8
1421390bc  mov      rbx, rcx
1421390bf  movsxd   rdx, dword ptr [rsi + 0x18]
1421390c3  test     rdx, rdx
1421390c6  jle      0x1421390fb
1421390c8  mov      r8, qword ptr [rsi + 0x10]
1421390cc  add      r8, 0xc
1421390d0  cmp      dword ptr [r8 - 8], -1
1421390d5  lea      eax, [rdi + 1]
1421390d8  lea      r8, [r8 + 0x18]
1421390dc  cmovne   eax, edi
1421390df  cmp      dword ptr [r8 - 0x18], -1
1421390e4  lea      ecx, [rax + 1]
1421390e7  cmovne   ecx, eax
1421390ea  cmp      dword ptr [r8 - 0x10], -1
1421390ef  lea      edi, [rcx + 1]
1421390f2  cmovne   edi, ecx
1421390f5  sub      rdx, 1
1421390f9  jne      0x1421390d0
1421390fb  mov      byte ptr [r10], 0
1421390ff  mov      ecx, dword ptr [rsi + 0x18]
142139102  add      ecx, edi
142139104  lea      eax, [rcx + rcx*2]
142139107  add      eax, eax
142139109  mov      dword ptr [r9], eax
14213910c  mov      r9, qword ptr [rsp + 0x168]
142139114  lea      ecx, [rax + rax]
142139117  test     r9, r9
14213911a  je       0x142139139
14213911c  cmp      ecx, 0x500
142139122  setle    al
142139125  mov      byte ptr [r10], al
142139128  jg       0x142139139
14213912a  mov      edx, ecx
14213912c  xor      r8d, r8d
14213912f  mov      rcx, r9
142139132  call     0x142cede40
142139137  jmp      0x142139143
142139139  mov      edx, 0x10
14213913e  call     0x141bb00e0
142139143  mov      qword ptr [r14], rax
142139146  lea      rbp, [rbx + 0xc]
14213914a  movsxd   r15, dword ptr [rbx + 0xc]
14213914e  mov      eax, dword ptr [rsi + 8]
142139151  lea      ecx, [rax + rdi*2]
142139154  lea      r12d, [r15 + rcx*2]
142139158  lea      rdi, [rip + 0xe418a1]
14213915f  test     r15d, r15d
142139162  jle      0x14213929e
142139168  lea      rbp, [rbx + 0xc]
14213916c  cmp      dword ptr [rbx + 8], r12d
142139170  jge      0x14213929e
142139176  mov      rax, qword ptr [rsp + 0x170]
14213917e  lea      edi, [r15 + r15*4]
142139182  mov      ebp, r12d
142139185  shl      edi, 4
142139188  sar      ebp, 1
14213918a  add      ebp, r12d
14213918d  test     rax, rax
142139190  jne      0x142139216
142139196  mov      edx, 0x10
14213919b  mov      ecx, edi
14213919d  call     0x141bb00e0
1421391a2  mov      rdx, qword ptr [rbx]
1421391a5  mov      r8d, edi
1421391a8  mov      rcx, rax
1421391ab  mov      qword ptr [rsp + 0x150], rax
1421391b3  call     0x141c232f0
1421391b8  cmp      dword ptr [rbx + 8], ebp
1421391bb  jge      0x1421391ed
1421391bd  mov      rcx, qword ptr [rbx]
1421391c0  mov      dword ptr [rbx + 8], ebp
1421391c3  call     0x142cadf00
1421391c8  mov      ecx, dword ptr [rbx + 8]
1421391cb  lea      r8, [rip + 0xe4182e]
1421391d2  xor      r9d, r9d
1421391d5  mov      qword ptr [rsp + 0x20], r8
1421391da  mov      edx, 0x10
1421391df  lea      ecx, [rcx + rcx*4]
1421391e2  shl      ecx, 4
1421391e5  call     0x142cadee0
1421391ea  mov      qword ptr [rbx], rax
1421391ed  mov      rdx, qword ptr [rsp + 0x150]
1421391f5  lea      rbp, [rbx + 0xc]
1421391f9  mov      rcx, qword ptr [rbx]
1421391fc  mov      r8d, edi
1421391ff  call     0x141c232f0
142139204  mov      rcx, qword ptr [rsp + 0x150]
14213920c  call     0x141baff90
142139211  jmp      0x142139297
142139216  mov      edx, edi
142139218  mov      rcx, rax
14213921b  call     0x142cee0e0
142139220  mov      rdx, qword ptr [rbx]
142139223  mov      r8d, edi
142139226  mov      rcx, rax
142139229  mov      qword ptr [rsp + 0x150], rax
142139231  call     0x141c232f0
142139236  cmp      dword ptr [rbx + 8], ebp
142139239  jge      0x14213926b
14213923b  mov      rcx, qword ptr [rbx]
14213923e  mov      dword ptr [rbx + 8], ebp
142139241  call     0x142cadf00
142139246  mov      ecx, dword ptr [rbx + 8]
142139249  lea      r8, [rip + 0xe417b0]
142139250  xor      r9d, r9d
142139253  mov      qword ptr [rsp + 0x20], r8
142139258  mov      edx, 0x10
14213925d  lea      ecx, [rcx + rcx*4]
142139260  shl      ecx, 4
142139263  call     0x142cadee0
142139268  mov      qword ptr [rbx], rax
14213926b  mov      rdx, qword ptr [rsp + 0x150]
142139273  lea      rbp, [rbx + 0xc]
142139277  mov      rcx, qword ptr [rbx]
14213927a  mov      r8d, edi
14213927d  call     0x141c232f0
142139282  mov      rdx, qword ptr [rsp + 0x150]
14213928a  mov      rcx, qword ptr [rsp + 0x170]
142139292  call     0x142cee300
142139297  lea      rdi, [rip + 0xe41762]
14213929e  mov      dword ptr [rbp], r12d
1421392a2  cmp      dword ptr [rbx + 8], r12d
1421392a6  jge      0x1421392d5
1421392a8  mov      rcx, qword ptr [rbx]
1421392ab  mov      dword ptr [rbx + 8], r12d
1421392af  call     0x142cadf00
1421392b4  mov      eax, dword ptr [rbx + 8]
1421392b7  xor      r9d, r9d
1421392ba  mov      r8, rdi
1421392bd  mov      qword ptr [rsp + 0x20], rdi
1421392c2  mov      edx, 0x10
1421392c7  lea      ecx, [rax + rax*4]
1421392ca  shl      ecx, 4
1421392cd  call     0x142cadee0
1421392d2  mov      qword ptr [rbx], rax
1421392d5  mov      r12, qword ptr [rbx]
1421392d8  xor      r11d, r11d
1421392db  mov      rbx, qword ptr [rsp + 0x160]
1421392e3  xor      r8d, r8d
1421392e6  mov      r10d, r15d
1421392e9  movss    xmm11, dword ptr [rsp + 0x158]
1421392f3  movss    xmm12, dword ptr [rip + 0xe484a4]
1421392fc  cmp      dword ptr [rsi + 8], r8d
142139300  jle      0x1421393bb
142139306  lea      rdx, [r15 + r15*4]
14213930a  xor      r9d, r9d
14213930d  shl      rdx, 4
142139311  add      rdx, 8
142139315  add      rdx, r12
142139318  nop      dword ptr [rax + rax]
142139320  mov      rax, qword ptr [rsi]
142139323  movaps   xmm2, xmm11
142139327  inc      r10d
14213932a  inc      r8d
14213932d  movups   xmm1, xmmword ptr [r9 + rax]
142139332  add      r9, 0x10
142139336  movups   xmmword ptr [rdx - 8], xmm1
14213933a  movaps   xmm0, xmm1
14213933d  shufps   xmm0, xmm0, 0xaa
142139341  addss    xmm2, xmm0
142139345  movss    dword ptr [rdx], xmm2
142139349  movaps   xmm0, xmmword ptr [rip + 0x1153a90]
142139350  movups   xmmword ptr [rdx + 8], xmm0
142139354  movaps   xmm1, xmmword ptr [rip + 0x1153a65]
14213935b  movups   xmmword ptr [rdx + 0x18], xmm1
14213935f  movaps   xmm0, xmmword ptr [rip + 0x1153a6a]
142139366  movups   xmmword ptr [rdx + 0x28], xmm0
14213936a  movss    xmm3, dword ptr [rdx - 8]
14213936f  movss    xmm2, dword ptr [rdx - 4]
142139374  subss    xmm2, dword ptr [rbx + 4]
142139379  subss    xmm3, dword ptr [rbx]
14213937d  movaps   xmm1, xmm2
142139380  mulss    xmm2, dword ptr [rbx + 0xc]
142139385  mulss    xmm1, dword ptr [rbx + 0x14]
14213938a  movaps   xmm0, xmm3
14213938d  mulss    xmm0, dword ptr [rbx + 0x10]
142139392  mulss    xmm3, dword ptr [rbx + 8]
142139397  addss    xmm1, xmm0
14213939b  addss    xmm2, xmm3
14213939f  xorps    xmm1, xmm12
1421393a3  movss    dword ptr [rdx + 0x3c], xmm1
1421393a8  movss    dword ptr [rdx + 0x38], xmm2
1421393ad  add      rdx, 0x50
1421393b1  cmp      r8d, dword ptr [rsi + 8]
1421393b5  jl       0x142139320
1421393bb  xor      edi, edi
1421393bd  cmp      dword ptr [rsi + 0x18], edi
1421393c0  jle      0x142139420
1421393c2  xor      r8d, r8d
1421393c5  xor      r9d, r9d
1421393c8  nop      dword ptr [rax + rax]
1421393d0  mov      rdx, qword ptr [rsi + 0x10]
1421393d4  lea      r8, [r8 + 3]
1421393d8  mov      rax, qword ptr [r14]
1421393db  lea      r9, [r9 + 0x18]
1421393df  movzx    ecx, r15w
1421393e3  add      r11d, 3
1421393e7  inc      edi
1421393e9  add      cx, word ptr [rdx + r9 - 0x18]
1421393ef  mov      word ptr [rax + r8*2 - 6], cx
1421393f5  movzx    ecx, r15w
1421393f9  add      cx, word ptr [rdx + r9 - 0x10]
1421393ff  mov      rax, qword ptr [r14]
142139402  mov      word ptr [rax + r8*2 - 4], cx
142139408  movzx    ecx, r15w
14213940c  add      cx, word ptr [rdx + r9 - 8]
142139412  mov      rax, qword ptr [r14]
142139415  mov      word ptr [rax + r8*2 - 2], cx
14213941b  cmp      edi, dword ptr [rsi + 0x18]
14213941e  jl       0x1421393d0
142139420  xor      r9d, r9d
142139423  mov      ebp, r10d
142139426  cmp      dword ptr [rsi + 8], r9d
14213942a  jle      0x1421394e8
142139430  movsxd   rax, r10d
142139433  xor      edi, edi
142139435  lea      r8, [rax + rax*4]
142139439  shl      r8, 4
14213943d  add      r8, r12
142139440  mov      rax, qword ptr [rsi]
142139443  mov      rdx, r8
142139446  mov      rcx, r8
142139449  inc      r10d
14213944c  add      r8, 0x50
142139450  inc      r9d
142139453  movups   xmm0, xmmword ptr [rdi + rax]
142139457  add      rdi, 0x10
14213945b  movups   xmmword ptr [rdx], xmm0
14213945e  movss    xmm1, dword ptr [rdx + 8]
142139463  subss    xmm1, xmm11
142139468  movss    dword ptr [rdx + 8], xmm1
14213946d  movaps   xmm0, xmmword ptr [rip + 0x115396c]
142139474  xorps    xmm0, xmmword ptr [rip + 0x11538d5]
14213947b  movups   xmmword ptr [rdx + 0x10], xmm0
14213947f  movaps   xmm0, xmmword ptr [rip + 0x115393a]
142139486  xorps    xmm0, xmmword ptr [rip + 0x11538c3]
14213948d  movss    xmm3, dword ptr [rdx]
142139491  movss    xmm2, dword ptr [rdx + 4]
142139496  movups   xmmword ptr [rdx + 0x20], xmm0
14213949a  movaps   xmm0, xmmword ptr [rip + 0x115392f]
1421394a1  movups   xmmword ptr [rdx + 0x30], xmm0
1421394a5  subss    xmm2, dword ptr [rbx + 4]
1421394aa  subss    xmm3, dword ptr [rbx]
1421394ae  movaps   xmm1, xmm2
1421394b1  mulss    xmm2, dword ptr [rbx + 0xc]
1421394b6  mulss    xmm1, dword ptr [rbx + 0x14]
1421394bb  movaps   xmm0, xmm3
1421394be  mulss    xmm0, dword ptr [rbx + 0x10]
1421394c3  mulss    xmm3, dword ptr [rbx + 8]
1421394c8  addss    xmm1, xmm0
1421394cc  addss    xmm2, xmm3
1421394d0  xorps    xmm1, xmm12
1421394d4  movss    dword ptr [rdx + 0x44], xmm1
1421394d9  movss    dword ptr [rdx + 0x40], xmm2
1421394de  cmp      r9d, dword ptr [rsi + 8]
1421394e2  jl       0x142139440
1421394e8  mov      eax, dword ptr [rsi + 0x18]
1421394eb  xor      edi, edi
1421394ed  test     eax, eax
1421394ef  jle      0x14213954f
1421394f1  movsxd   r8, r11d
1421394f4  xor      r9d, r9d
1421394f7  nop      word ptr [rax + rax]
142139500  mov      rdx, qword ptr [rsi + 0x10]
142139504  lea      r8, [r8 + 3]
142139508  mov      rax, qword ptr [r14]
14213950b  lea      r9, [r9 + 0x18]
14213950f  movzx    ecx, bp
142139512  add      r11d, 3
142139516  inc      edi
142139518  add      cx, word ptr [rdx + r9 - 8]
14213951e  mov      word ptr [rax + r8*2 - 6], cx
142139524  movzx    ecx, bp
142139527  add      cx, word ptr [rdx + r9 - 0x10]
14213952d  mov      rax, qword ptr [r14]
142139530  mov      word ptr [rax + r8*2 - 4], cx
142139536  movzx    ecx, bp
142139539  add      cx, word ptr [rdx + r9 - 0x18]
14213953f  mov      rax, qword ptr [r14]
142139542  mov      word ptr [rax + r8*2 - 2], cx
142139548  mov      eax, dword ptr [rsi + 0x18]
14213954b  cmp      edi, eax
14213954d  jl       0x142139500
14213954f  xor      r15d, r15d
142139552  mov      dword ptr [rsp + 0x150], r15d
14213955a  test     eax, eax
14213955c  jle      0x1421399c8
### FUNC 0x142139562 0x1421399c8 len=1126
142139562  movaps   xmmword ptr [rsp + 0xe0], xmm6
14213956a  xor      r13d, r13d
14213956d  movaps   xmmword ptr [rsp + 0xd0], xmm7
142139575  movaps   xmmword ptr [rsp + 0xc0], xmm8
14213957e  movaps   xmmword ptr [rsp + 0xb0], xmm9
142139587  movaps   xmmword ptr [rsp + 0xa0], xmm10
142139590  movaps   xmmword ptr [rsp + 0x70], xmm13
142139596  movaps   xmm13, xmmword ptr [rip + 0x125baf2]
14213959e  movaps   xmmword ptr [rsp + 0x60], xmm14
1421395a4  movaps   xmm14, xmmword ptr [rip + 0x125baf4]
1421395ac  movsxd   rdx, r11d
1421395af  movaps   xmmword ptr [rsp + 0x50], xmm15
1421395b5  xorps    xmm15, xmm15
1421395b9  mov      qword ptr [rsp + 0x30], rdx
1421395be  nop      
1421395c0  mov      rbp, qword ptr [rsi + 0x10]
1421395c4  lea      r15, [rdx + rdx]
1421395c8  add      rbp, r13
1421395cb  xor      r9d, r9d
1421395ce  lea      rdi, [rbp + 4]
1421395d2  cmp      dword ptr [rdi], -1
1421395d5  lea      r11d, [r9 + 1]
1421395d9  jne      0x142139959
1421395df  mov      r8, qword ptr [rsi]
1421395e2  mov      eax, 0xaaaaaaab
1421395e7  movaps   xmm5, xmmword ptr [rip + 0x11537f2]
1421395ee  movaps   xmm6, xmm13
1421395f2  mul      r9d
1421395f5  mov      qword ptr [rsp + 0x48], 0
1421395fe  movaps   xmm3, xmmword ptr [rsp + 0x40]
142139603  shr      edx, 1
142139605  lea      eax, [rdx + rdx*2]
142139608  sub      r9d, eax
14213960b  movsxd   rax, r9d
14213960e  mov      r9d, r11d
142139611  movsxd   rcx, dword ptr [rbp + rax*8]
142139616  mov      eax, 0x55555556
14213961b  imul     r11d
14213961e  add      rcx, rcx
142139621  mov      eax, edx
142139623  shr      eax, 0x1f
142139626  add      edx, eax
142139628  movups   xmm7, xmmword ptr [r8 + rcx*8]
14213962d  movaps   xmm0, xmm7
142139630  movaps   xmm10, xmm7
142139634  shufps   xmm10, xmm7, 0x55
142139639  lea      eax, [rdx + rdx*2]
14213963c  sub      r11d, eax
14213963f  movsxd   rax, r11d
142139642  movsxd   rcx, dword ptr [rbp + rax*8]
142139647  add      rcx, rcx
14213964a  mov      eax, r10d
14213964d  inc      r10d
142139650  mov      dword ptr [rsp + 0x168], eax
142139657  mov      edx, r10d
14213965a  inc      r10d
14213965d  mov      dword ptr [rsp + 0x130], edx
142139664  movups   xmm8, xmmword ptr [r8 + rcx*8]
142139669  lea      rcx, [rax + rax*4]
14213966d  subss    xmm0, xmm8
142139672  mov      r8d, r10d
142139675  movaps   xmm9, xmm8
142139679  mov      dword ptr [rsp + 0x140], r8d
142139681  shufps   xmm9, xmm8, 0x55
142139686  lea      rdx, [rdx + rdx*4]
14213968a  movaps   xmm1, xmm9
14213968e  inc      r10d
142139691  subss    xmm1, xmm10
142139696  mov      r11d, r10d
142139699  mov      dword ptr [rsp + 0x148], r11d
1421396a1  lea      r8, [r8 + r8*4]
1421396a5  inc      r10d
1421396a8  add      rcx, rcx
1421396ab  add      rdx, rdx
1421396ae  add      r8, r8
1421396b1  lea      r11, [r11 + r11*4]
1421396b5  movss    xmm3, xmm1
1421396b9  add      r11, r11
1421396bc  shufps   xmm3, xmm3, 0xe1
1421396c0  movss    xmm3, xmm0
1421396c4  shufps   xmm3, xmm3, 0xe1
1421396c8  movaps   xmm1, xmm3
1421396cb  mulps    xmm1, xmm3
1421396ce  movaps   xmm2, xmm1
1421396d1  movaps   xmm0, xmm1
1421396d4  shufps   xmm0, xmm1, 0
1421396d8  shufps   xmm2, xmm1, 0x55
1421396dc  addps    xmm2, xmm0
1421396df  shufps   xmm1, xmm1, 0xaa
1421396e3  addps    xmm2, xmm1
1421396e6  rsqrtps  xmm1, xmm2
1421396e9  movaps   xmm0, xmm1
1421396ec  mulps    xmm0, xmm1
1421396ef  mulps    xmm1, xmm14
1421396f3  mulps    xmm0, xmm2
1421396f6  subps    xmm6, xmm0
1421396f9  mulps    xmm6, xmm1
1421396fc  mulps    xmm6, xmm3
1421396ff  comiss   xmm6, xmm15
142139703  movaps   xmmword ptr [rsp + 0x40], xmm6
142139708  jb       0x142139711
14213970a  xorps    xmm5, xmmword ptr [rip + 0x115363f]
142139711  movups   xmmword ptr [r12 + rcx*8], xmm7
142139716  movaps   xmm3, xmm7
142139719  movaps   xmm4, xmm6
14213971c  movaps   xmm0, xmm5
14213971f  shufps   xmm0, xmm5, 0xd2
142139723  movaps   xmm2, xmm11
142139727  shufps   xmm4, xmm6, 0xc9
14213972b  movaps   xmm1, xmm6
14213972e  shufps   xmm1, xmm6, 0xd2
142139732  mulps    xmm4, xmm0
142139735  movaps   xmm0, xmm5
142139738  shufps   xmm0, xmm5, 0xc9
14213973c  mulps    xmm1, xmm0
14213973f  movaps   xmm0, xmm7
142139742  shufps   xmm0, xmm0, 0xaa
142139746  subps    xmm4, xmm1
142139749  movaps   xmm1, xmm11
14213974d  addss    xmm1, xmm0
142139751  movaps   xmm0, xmm7
142139754  shufps   xmm0, xmm0, 0xaa
142139758  subss    xmm0, xmm11
14213975d  movss    dword ptr [r12 + rcx*8 + 8], xmm1
142139764  movaps   xmm1, xmm8
142139768  movups   xmmword ptr [r12 + rdx*8], xmm7
14213976d  movss    dword ptr [r12 + rdx*8 + 8], xmm0
142139774  movaps   xmm0, xmm8
142139778  movups   xmmword ptr [r12 + r8*8], xmm8
14213977d  shufps   xmm1, xmm1, 0xaa
142139781  subss    xmm1, xmm11
142139786  shufps   xmm0, xmm0, 0xaa
14213978a  addss    xmm2, xmm0
14213978e  movss    dword ptr [r12 + r8*8 + 8], xmm1
142139795  movups   xmmword ptr [r12 + r11*8], xmm8
14213979a  movss    dword ptr [r12 + r11*8 + 8], xmm2
1421397a1  movaps   xmm2, xmm10
1421397a5  subss    xmm2, dword ptr [rbx + 4]
1421397aa  subss    xmm3, dword ptr [rbx]
1421397ae  movaps   xmm1, xmm2
1421397b1  mulss    xmm2, dword ptr [rbx + 0xc]
1421397b6  mulss    xmm1, dword ptr [rbx + 0x14]
1421397bb  movaps   xmm0, xmm3
1421397be  mulss    xmm0, dword ptr [rbx + 0x10]
1421397c3  mulss    xmm3, dword ptr [rbx + 8]
1421397c8  addss    xmm1, xmm0
1421397cc  addss    xmm2, xmm3
1421397d0  movaps   xmm3, xmm8
1421397d4  xorps    xmm1, xmm12
1421397d8  movss    dword ptr [r12 + rcx*8 + 0x44], xmm1
1421397df  movss    dword ptr [r12 + rcx*8 + 0x40], xmm2
1421397e6  movaps   xmm2, xmm9
1421397ea  subss    xmm10, dword ptr [rbx + 4]
1421397f0  subss    xmm7, dword ptr [rbx]
1421397f4  movaps   xmm1, xmm10
1421397f8  mulss    xmm10, dword ptr [rbx + 0xc]
1421397fe  mulss    xmm1, dword ptr [rbx + 0x14]
142139803  movaps   xmm0, xmm7
142139806  mulss    xmm0, dword ptr [rbx + 0x10]
14213980b  mulss    xmm7, dword ptr [rbx + 8]
142139810  addss    xmm1, xmm0
142139814  addss    xmm10, xmm7
142139819  xorps    xmm1, xmm12
14213981d  movss    dword ptr [r12 + rdx*8 + 0x44], xmm1
142139824  movss    dword ptr [r12 + rdx*8 + 0x40], xmm10
14213982b  subss    xmm2, dword ptr [rbx + 4]
142139830  subss    xmm3, dword ptr [rbx]
142139834  movaps   xmm1, xmm2
142139837  mulss    xmm2, dword ptr [rbx + 0xc]
14213983c  mulss    xmm1, dword ptr [rbx + 0x14]
142139841  movaps   xmm0, xmm3
142139844  mulss    xmm0, dword ptr [rbx + 0x10]
142139849  mulss    xmm3, dword ptr [rbx + 8]
14213984e  addss    xmm1, xmm0
142139852  addss    xmm2, xmm3
142139856  xorps    xmm1, xmm12
14213985a  movss    dword ptr [r12 + r8*8 + 0x44], xmm1
142139861  movss    dword ptr [r12 + r8*8 + 0x40], xmm2
142139868  subss    xmm9, dword ptr [rbx + 4]
14213986e  subss    xmm8, dword ptr [rbx]
142139873  movaps   xmm1, xmm9
142139877  mulss    xmm1, dword ptr [rbx + 0x14]
14213987c  movaps   xmm0, xmm8
142139880  mulss    xmm0, dword ptr [rbx + 0x10]
142139885  mulss    xmm9, dword ptr [rbx + 0xc]
14213988b  mulss    xmm8, dword ptr [rbx + 8]
142139891  addss    xmm1, xmm0
142139895  addss    xmm9, xmm8
14213989a  xorps    xmm1, xmm12
14213989e  movss    dword ptr [r12 + r11*8 + 0x44], xmm1
1421398a5  movss    dword ptr [r12 + r11*8 + 0x40], xmm9
1421398ac  movups   xmmword ptr [r12 + rcx*8 + 0x10], xmm6
1421398b2  movups   xmmword ptr [r12 + rdx*8 + 0x10], xmm6
1421398b8  movups   xmmword ptr [r12 + r8*8 + 0x10], xmm6
1421398be  movups   xmmword ptr [r12 + r11*8 + 0x10], xmm6
1421398c4  movups   xmmword ptr [r12 + rcx*8 + 0x20], xmm5
1421398ca  movups   xmmword ptr [r12 + rdx*8 + 0x20], xmm5
1421398d0  movups   xmmword ptr [r12 + r8*8 + 0x20], xmm5
1421398d6  movups   xmmword ptr [r12 + r11*8 + 0x20], xmm5
1421398dc  movups   xmmword ptr [r12 + rcx*8 + 0x30], xmm4
1421398e2  mov      ecx, dword ptr [rsp + 0x130]
1421398e9  movups   xmmword ptr [r12 + rdx*8 + 0x30], xmm4
1421398ef  mov      edx, dword ptr [rsp + 0x168]
1421398f6  movups   xmmword ptr [r12 + r8*8 + 0x30], xmm4
1421398fc  movups   xmmword ptr [r12 + r11*8 + 0x30], xmm4
142139902  mov      rax, qword ptr [r14]
142139905  mov      word ptr [r15 + rax], dx
14213990a  mov      rax, qword ptr [r14]
14213990d  mov      word ptr [r15 + rax + 2], cx
142139913  mov      rax, qword ptr [r14]
142139916  mov      ecx, dword ptr [rsp + 0x140]
14213991d  mov      word ptr [r15 + rax + 4], cx
142139923  mov      rax, qword ptr [r14]
142139926  mov      word ptr [r15 + rax + 6], cx
14213992c  mov      rax, qword ptr [r14]
14213992f  mov      ecx, dword ptr [rsp + 0x148]
142139936  mov      word ptr [r15 + rax + 8], cx
14213993c  mov      rax, qword ptr [r14]
14213993f  mov      word ptr [r15 + rax + 0xa], dx
142139945  mov      rdx, qword ptr [rsp + 0x30]
14213994a  add      rdx, 6
14213994e  mov      qword ptr [rsp + 0x30], rdx
142139953  add      r15, 0xc
142139957  jmp      0x14213995c
142139959  mov      r9d, r11d
14213995c  add      rdi, 8
142139960  cmp      r9d, 3
142139964  jl       0x1421395d2
14213996a  mov      r15d, dword ptr [rsp + 0x150]
142139972  add      r13, 0x18
142139976  inc      r15d
142139979  mov      dword ptr [rsp + 0x150], r15d
142139981  cmp      r15d, dword ptr [rsi + 0x18]
142139985  jl       0x1421395c0
14213998b  movaps   xmm15, xmmword ptr [rsp + 0x50]
142139991  movaps   xmm14, xmmword ptr [rsp + 0x60]
142139997  movaps   xmm13, xmmword ptr [rsp + 0x70]
14213999d  movaps   xmm10, xmmword ptr [rsp + 0xa0]
1421399a6  movaps   xmm9, xmmword ptr [rsp + 0xb0]
1421399af  movaps   xmm8, xmmword ptr [rsp + 0xc0]
1421399b8  movaps   xmm7, xmmword ptr [rsp + 0xd0]
1421399c0  movaps   xmm6, xmmword ptr [rsp + 0xe0]
### FUNC 0x1421399c8 0x1421399ed len=37
1421399c8  lea      r11, [rsp + 0xf0]
1421399d0  mov      rbx, qword ptr [r11 + 0x48]
1421399d4  movaps   xmm11, xmmword ptr [r11 - 0x60]
1421399d9  movaps   xmm12, xmmword ptr [r11 - 0x70]
1421399de  mov      rsp, r11
1421399e1  pop      r15
1421399e3  pop      r14
1421399e5  pop      r13
1421399e7  pop      r12
1421399e9  pop      rdi
1421399ea  pop      rsi
1421399eb  pop      rbp
1421399ec  ret      
### FUNC 0x1421399f0 0x142139a07 len=23
1421399f0  mov      qword ptr [rsp + 0x18], rbx
1421399f5  push     rbp
1421399f6  sub      rsp, 0x20
1421399fa  xor      ebx, ebx
1421399fc  mov      rbp, rcx
1421399ff  cmp      dword ptr [rcx + 0xd8], ebx
142139a05  jle      0x142139a5f
### FUNC 0x142139a07 0x142139a5f len=88
142139a07  mov      qword ptr [rsp + 0x30], rsi
142139a0c  mov      qword ptr [rsp + 0x38], rdi
142139a11  mov      edi, ebx
142139a13  nop      dword ptr [rax]
142139a17  nop      word ptr [rax + rax]
142139a20  mov      rsi, qword ptr [rbp + 0xc8]
142139a27  cmp      dword ptr [rdi + rsi + 0xa8], ebx
142139a2e  jne      0x142139a44
142139a30  mov      rcx, qword ptr [rdi + rsi + 0x2c]
142139a35  call     0x142cb4770
142139a3a  mov      rcx, qword ptr [rdi + rsi + 0x2c]
142139a3f  call     0x142cb48a0
142139a44  inc      ebx
142139a46  add      rdi, 0xb0
142139a4d  cmp      ebx, dword ptr [rbp + 0xd8]
142139a53  jl       0x142139a20
142139a55  mov      rdi, qword ptr [rsp + 0x38]
142139a5a  mov      rsi, qword ptr [rsp + 0x30]
### FUNC 0x142139a5f 0x142139a6a len=11
142139a5f  mov      rbx, qword ptr [rsp + 0x40]
142139a64  add      rsp, 0x20
142139a68  pop      rbp
142139a69  ret      
### FUNC 0x142139a70 0x142139a86 len=22
142139a70  mov      rax, rsp
142139a73  push     rbp
142139a74  push     rbx
142139a75  push     rdi
142139a76  push     r14
142139a78  lea      rbp, [rax - 0x118]
142139a7f  sub      rsp, 0x1f8
### FUNC 0x142139a86 0x142139ab1 len=43
142139a86  mov      qword ptr [rax - 0x28], rsi
142139a8a  xor      ebx, ebx
142139a8c  mov      r14, rcx
142139a8f  mov      qword ptr [rax - 0x30], r12
142139a93  mov      r12d, ebx
142139a96  mov      qword ptr [rax - 0x38], r13
142139a9a  mov      qword ptr [rax - 0x40], r15
142139a9e  lea      r15, [rcx + 0x128]
142139aa5  cmp      dword ptr [rcx + 0x134], ebx
142139aab  jle      0x14213a132
### FUNC 0x142139ab1 0x14213a132 len=1665
142139ab1  movaps   xmmword ptr [rax - 0x58], xmm6
142139ab5  mov      r13d, ebx
142139ab8  movaps   xmmword ptr [rax - 0x68], xmm7
142139abc  movaps   xmmword ptr [rax - 0x78], xmm8
142139ac1  movaps   xmmword ptr [rax - 0x88], xmm9
142139ac9  movaps   xmmword ptr [rax - 0x98], xmm10
142139ad1  movaps   xmmword ptr [rax - 0xa8], xmm11
142139ad9  movaps   xmmword ptr [rax - 0xb8], xmm12
142139ae1  movaps   xmmword ptr [rax - 0xc8], xmm13
142139ae9  movaps   xmmword ptr [rax - 0xd8], xmm14
142139af1  movaps   xmmword ptr [rax - 0xe8], xmm15
142139af9  nop      dword ptr [rax]
142139b00  mov      rax, qword ptr [r15]
142139b03  mov      rbx, qword ptr [r14 + 0xb0]
142139b0a  movsxd   rsi, dword ptr [rax + r13]
142139b0e  imul     rdi, rsi, 0xb0
142139b15  lea      rcx, [rbx + 0x20]
142139b19  add      rcx, rdi
142139b1c  call     0x142ccc1a0
142139b21  mov      rdx, qword ptr [rbx + rdi + 0x50]
142139b26  mov      rcx, qword ptr [r14 + 0xa0]
142139b2d  call     0x142cb3a40
142139b32  lea      r9, [rbx + 0x9c]
142139b39  mov      rcx, r14
142139b3c  lea      r8, [rbx + 0x98]
142139b43  add      r9, rdi
142139b46  lea      rdx, [rbx + 0x90]
142139b4d  add      r8, rdi
142139b50  add      rdx, rdi
142139b53  call     0x14213a440
142139b58  mov      eax, dword ptr [r14 + 0xc4]
142139b5f  mov      rcx, qword ptr [r14 + 0xb0]
142139b66  mov      dword ptr [rcx + rdi + 0xa0], eax
142139b6d  dec      dword ptr [r14 + 0xb8]
142139b74  mov      dword ptr [r14 + 0xc4], esi
142139b7b  cmp      byte ptr [r14 + 0x228], 0
142139b83  jne      0x14213a0c4
142139b89  cmp      dword ptr [rip + 0x20148cc], 2
142139b90  je       0x14213a0bc
142139b96  mov      rdx, qword ptr [r14 + 0x90]
142139b9d  test     rdx, rdx
142139ba0  je       0x14213a0bc
142139ba6  cmp      byte ptr [r14 + 0x229], 0
142139bae  jne      0x14213a0bc
142139bb4  mov      rcx, qword ptr [r14 + 0x88]
142139bbb  xor      r9d, r9d
142139bbe  mov      byte ptr [rsp + 0x38], 0
142139bc3  xor      r8d, r8d
142139bc6  mov      qword ptr [rsp + 0x30], 0
142139bcf  mov      byte ptr [rsp + 0x28], 0
142139bd4  mov      rcx, qword ptr [rcx + 0x250]
142139bdb  mov      byte ptr [rsp + 0x20], 0
142139be0  call     0x142028610
142139be5  mov      ecx, eax
142139be7  mov      dword ptr [r14 + 0x98], eax
142139bee  call     0x141c524c0
142139bf3  mov      rbx, rax
142139bf6  test     rax, rax
142139bf9  je       0x14213a0bc
142139bff  lea      r9, [rbp + 0x120]
142139c06  lea      r8, [rbp + 0x128]
142139c0d  lea      rdx, [rsp + 0x60]
142139c12  lea      rcx, [rbp + 0x138]
142139c19  call     0x142001f80
142139c1e  mov      r8d, dword ptr [rbp + 0x120]
142139c25  mov      ecx, dword ptr [rbp + 0x128]
142139c2b  mov      rdx, qword ptr [rbx + r8*8 + 0x110]
142139c33  mov      rdi, rdx
142139c36  and      rdx, qword ptr [rsp + 0x60]
142139c3b  and      rdi, qword ptr [rbp + 0x138]
142139c42  mov      rax, rdx
142139c45  shr      rax, 1
142139c48  shr      rdi, cl
142139c4b  movabs   rcx, 0x5555555555555555
142139c55  and      rax, rcx
142139c58  movabs   rcx, 0x3333333333333333
142139c62  sub      rdx, rax
142139c65  mov      rax, rdx
142139c68  and      rdx, rcx
142139c6b  shr      rax, 2
142139c6f  and      rax, rcx
142139c72  add      rax, rdx
142139c75  mov      rcx, rax
142139c78  shr      rcx, 4
142139c7c  add      rcx, rax
142139c7f  movabs   rax, 0xf0f0f0f0f0f0f0f
142139c89  and      rcx, rax
142139c8c  movabs   rax, 0x101010101010101
142139c96  imul     rcx, rax
142139c9a  movzx    eax, byte ptr [r8 + rbx + 0x130]
142139ca3  shr      rcx, 0x38
142139ca7  add      rcx, rax
142139caa  mov      rax, qword ptr [rbx + 0x80]
142139cb1  mov      rdx, qword ptr [rax + rcx*8]
142139cb5  movabs   rax, 0x4d79452d486f9431
142139cbf  ror      rdx, 0x38
142139cc3  lea      rcx, [rbp + 0x130]
142139cca  add      rdx, rax
142139ccd  mov      rax, qword ptr [rip + 0x1a3f8c4]
142139cd4  xor      rdx, qword ptr [rax + 0x198]
142139cdb  movabs   rax, 0xec99e783d64e4c83
142139ce5  xor      rdx, rax
142139ce8  movabs   rax, 0x327aecc3f519246f
142139cf2  sub      rdx, rax
142139cf5  movzx    eax, byte ptr [rip + 0x170e3f7]
142139cfc  xor      rdx, rax
142139cff  mov      qword ptr [rbp + 0x130], rdx
142139d06  call     0x140543440
142139d0b  nop      dword ptr [rax + rax]
142139d10  jae      0x142139d46
142139d12  shl      ah, 0
142139d15  jb       0x142139d1e
142139d17  nop      
142139d19  nop      
142139d1b  pop      rbx
142139d1c  jle      0x14214c894
142139d22  add      ecx, 0xb0fb3871
142139d28  rdtsc    
142139d2a  add      ebp, 0x48
142139d2d  add      ebp, 0x36510b6e
142139d33  call     0x14213a6ab
142139d38  mov      dh, 0x1c
142139d3b  mov      dl, 0xb9
142139d3e  call     0x14213a7b6
142139d43  rcr      dword ptr [rsi - 0x8138cf6], 0xde
142139d4a  test     byte ptr [rax - 0x75], -0x7b
142139d4e  xor      byte ptr [rcx], al
142139d50  add      byte ptr [rax], al
142139d52  neg      edi
142139d54  mov      rdx, qword ptr [r14 + 0x88]
142139d5b  mov      rbx, rax
142139d5e  shr      rax, 0x15
142139d62  shl      rbx, 0x2b
142139d66  or       rbx, rax
142139d69  movsxd   rax, edi
142139d6c  and      rbx, rax
142139d6f  mov      rcx, rbx
142139d72  call     0x142001d40
142139d77  mov      rdi, qword ptr [r14 + 0x88]
142139d7e  cmp      qword ptr [rdi + 0x298], 0
142139d86  movups   xmm12, xmmword ptr [rdi + 0xd0]
142139d8e  movups   xmm14, xmmword ptr [rdi + 0xe0]
142139d96  movups   xmm15, xmmword ptr [rdi + 0xf0]
142139d9e  je       0x142139ff7
142139da4  lea      rdx, [rsp + 0x70]
142139da9  mov      rcx, rdi
142139dac  call     0x141ffab90
142139db1  movss    xmm10, dword ptr [rsp + 0x7c]
142139db8  movaps   xmm0, xmm12
142139dbc  movss    xmm11, dword ptr [rsp + 0x70]
142139dc3  movaps   xmm6, xmm12
142139dc7  movss    xmm8, dword ptr [rsp + 0x74]
142139dce  movaps   xmm3, xmm11
142139dd2  movss    xmm9, dword ptr [rsp + 0x78]
142139dd9  movaps   xmm7, xmm11
142139ddd  movaps   xmm13, xmmword ptr [rip + 0x18e0c0b]
142139de5  shufps   xmm0, xmm12, 0xd2
142139dea  shufps   xmm7, xmm7, 0xe1
142139dee  shufps   xmm3, xmm3, 0xe1
142139df2  movss    xmm7, xmm8
142139df7  movss    xmm3, xmm8
142139dfc  shufps   xmm7, xmm7, 0xc6
142139e00  shufps   xmm11, xmm11, 0xe1
142139e05  movss    xmm7, xmm9
142139e0a  shufps   xmm3, xmm3, 0xc6
142139e0e  movss    xmm11, xmm8
142139e13  movss    xmm3, xmm9
142139e18  shufps   xmm7, xmm7, 0x27
142139e1c  shufps   xmm11, xmm11, 0xc6
142139e21  movss    xmm7, xmm10
142139e26  shufps   xmm3, xmm3, 0x27
142139e2a  movss    xmm11, xmm9
142139e2f  shufps   xmm7, xmm7, 0
142139e33  movss    xmm3, xmm10
142139e38  shufps   xmm3, xmm3, 0x39
142139e3c  movaps   xmm2, xmm3
142139e3f  shufps   xmm11, xmm11, 0x27
142139e44  shufps   xmm2, xmm3, 0xc9
142139e48  movaps   xmm1, xmm3
142139e4b  mulps    xmm2, xmm0
142139e4e  movaps   xmm4, xmm3
142139e51  shufps   xmm1, xmm3, 0xd2
142139e55  movss    xmm11, xmm10
142139e5a  mulps    xmm4, xmm12
142139e5e  movaps   xmm0, xmm12
142139e62  shufps   xmm0, xmm12, 0xc9
142139e67  mulps    xmm1, xmm0
142139e6a  movaps   xmm0, xmm7
142139e6d  mulps    xmm0, xmm12
142139e71  shufps   xmm11, xmm11, 0x39
142139e76  subps    xmm2, xmm1
142139e79  shufps   xmm6, xmm12, 0xff
142139e7e  movaps   xmm1, xmm4
142139e81  mulps    xmm7, xmm6
142139e84  shufps   xmm1, xmm4, 0x55
142139e88  mulps    xmm3, xmm6
142139e8b  addps    xmm3, xmm0
142139e8e  movaps   xmm0, xmm4
142139e91  shufps   xmm0, xmm4, 0
142139e95  addps    xmm1, xmm0
142139e98  shufps   xmm4, xmm4, 0xaa
142139e9c  movaps   xmm0, xmm15
142139ea0  shufps   xmm0, xmm15, 0xc9
142139ea5  addps    xmm2, xmm3
142139ea8  addps    xmm1, xmm4
142139eab  movaps   xmm4, xmmword ptr [rbp - 0x80]
142139eaf  mulps    xmm4, xmm14
142139eb3  andnps   xmm13, xmm2
142139eb7  movaps   xmm2, xmm11
142139ebb  shufps   xmm2, xmm11, 0xd2
142139ec0  subps    xmm7, xmm1
142139ec3  mulps    xmm0, xmm2
142139ec6  movaps   xmm1, xmm15
142139eca  shufps   xmm11, xmm11, 0xc9
142139ecf  shufps   xmm1, xmm15, 0xd2
142139ed4  mulps    xmm1, xmm11
142139ed8  andps    xmm7, xmmword ptr [rip + 0x18e0b11]
142139edf  orps     xmm13, xmm7
142139ee3  subps    xmm1, xmm0
142139ee6  movaps   xmm0, xmm10
142139eea  shufps   xmm0, xmm0, 0
142139eee  mulps    xmm0, xmm15
142139ef2  addps    xmm1, xmm0
142139ef5  movaps   xmm5, xmm1
142139ef8  shufps   xmm5, xmm1, 0xd2
142139efc  movaps   xmm6, xmmword ptr [rip + 0x1152e7d]
142139f03  movaps   xmm0, xmm13
142139f07  shufps   xmm1, xmm1, 0xc9
142139f0b  mulps    xmm1, xmm2
142139f0e  movaps   xmm2, xmm13
142139f12  mulps    xmm5, xmm11
142139f16  shufps   xmm2, xmm13, 0xff
142139f1b  shufps   xmm0, xmm13, 0xaa
142139f20  mulss    xmm0, xmm0
142139f24  subps    xmm5, xmm1
142139f27  mulss    xmm2, xmm2
142139f2b  movaps   xmm1, xmm13
142139f2f  shufps   xmm1, xmm13, 0x55
142139f34  addss    xmm2, xmm0
142139f38  mulss    xmm1, xmm1
142139f3c  mulps    xmm5, xmm6
142139f3f  movaps   xmm0, xmm13
142139f43  mulss    xmm0, xmm13
142139f48  addps    xmm5, xmm15
142139f4c  addss    xmm1, xmm0
142139f50  mulps    xmm5, xmmword ptr [rbp - 0x80]
142139f54  addss    xmm2, xmm1
142139f58  addps    xmm5, xmmword ptr [rbp - 0x70]
142139f5c  comiss   xmm2, dword ptr [rip + 0xe40b6d]
142139f63  jb       0x142139f9e
142139f65  movaps   xmm12, xmmword ptr [rip + 0x125b123]
142139f6d  movaps   xmm2, xmm13
142139f71  mulps    xmm2, xmm13
142139f75  haddps   xmm2, xmm2
142139f79  haddps   xmm2, xmm2
142139f7d  rsqrtps  xmm1, xmm2
142139f80  movaps   xmm0, xmm1
142139f83  mulps    xmm0, xmm1
142139f86  mulps    xmm1, xmmword ptr [rip + 0x125b113]
142139f8d  mulps    xmm0, xmm2
142139f90  subps    xmm12, xmm0
142139f94  mulps    xmm12, xmm1
142139f98  mulps    xmm12, xmm13
142139f9c  jmp      0x142139fe2
142139f9e  movss    xmm12, dword ptr [rip + 0x1152db9]
142139fa7  movss    xmm0, dword ptr [rip + 0x1152db5]
142139faf  movss    xmm1, dword ptr [rip + 0x1152db1]
142139fb7  movss    xmm2, dword ptr [rip + 0x1152dad]
142139fbf  shufps   xmm12, xmm12, 0xe1
142139fc4  movss    xmm12, xmm0
142139fc9  shufps   xmm12, xmm12, 0xc6
142139fce  movss    xmm12, xmm1
142139fd3  shufps   xmm12, xmm12, 0x27
142139fd8  movss    xmm12, xmm2
142139fdd  shufps   xmm12, xmm12, 0x39
142139fe2  movabs   rax, 0x180000000
142139fec  test     qword ptr [rdi + 0x230], rax
142139ff3  je       0x14213a006
142139ff5  jmp      0x14213a002
142139ff7  movaps   xmm6, xmmword ptr [rip + 0x1152d82]
142139ffe  movaps   xmm5, xmm15
14213a002  movaps   xmm4, xmm14
14213a006  movss    xmm0, dword ptr [r14 + 0x22c]
14213a00f  lea      r9, [rbp - 0x50]
14213a013  movss    xmm1, dword ptr [r14 + 0x230]
14213a01c  lea      r8, [rbp - 0x40]
14213a020  movaps   xmm2, xmm12
14213a024  movaps   xmmword ptr [rbp], xmm12
14213a029  shufps   xmm2, xmm12, 0xd2
14213a02e  lea      rdx, [rbp - 0x60]
14213a032  mov      qword ptr [rsp + 0x58], 0
14213a03b  mov      rcx, rbx
14213a03e  movaps   xmm3, xmmword ptr [rsp + 0x50]
14213a043  movss    xmm3, xmm0
14213a047  movaps   xmmword ptr [rbp - 0x60], xmm12
14213a04c  shufps   xmm3, xmm3, 0xe1
14213a050  movss    xmm3, xmm1
14213a054  shufps   xmm12, xmm12, 0xc9
14213a059  shufps   xmm3, xmm3, 0xe1
14213a05d  movaps   xmmword ptr [rsp + 0x50], xmm3
14213a062  mulps    xmm3, xmm4
14213a065  mov      byte ptr [rsp + 0x20], 0
14213a06a  movaps   xmmword ptr [rbp - 0x50], xmm4
14213a06e  movaps   xmm1, xmm3
14213a071  movaps   xmm0, xmm3
14213a074  shufps   xmm0, xmm3, 0xc9
14213a078  mulps    xmm0, xmm2
14213a07b  shufps   xmm1, xmm3, 0xd2
14213a07f  mulps    xmm1, xmm12
14213a083  subps    xmm1, xmm0
14213a086  movss    xmm0, dword ptr [rbp + 0xc]
14213a08b  shufps   xmm0, xmm0, 0
14213a08f  mulps    xmm0, xmm3
14213a092  addps    xmm1, xmm0
14213a095  movaps   xmm0, xmm1
14213a098  shufps   xmm0, xmm1, 0xd2
14213a09c  mulps    xmm0, xmm12
14213a0a0  shufps   xmm1, xmm1, 0xc9
14213a0a4  mulps    xmm1, xmm2
14213a0a7  subps    xmm0, xmm1
14213a0aa  mulps    xmm0, xmm6
14213a0ad  addps    xmm0, xmm3
14213a0b0  addps    xmm0, xmm5
14213a0b3  movaps   xmmword ptr [rbp - 0x40], xmm0
14213a0b7  call     0x142000620
14213a0bc  mov      byte ptr [r14 + 0x228], 1
14213a0c4  inc      r12d
14213a0c7  add      r13, 4
14213a0cb  cmp      r12d, dword ptr [r14 + 0x134]
14213a0d2  jl       0x142139b00
14213a0d8  movaps   xmm15, xmmword ptr [rsp + 0x130]
14213a0e1  xor      ebx, ebx
14213a0e3  movaps   xmm14, xmmword ptr [rsp + 0x140]
14213a0ec  movaps   xmm13, xmmword ptr [rsp + 0x150]
14213a0f5  movaps   xmm12, xmmword ptr [rsp + 0x160]
14213a0fe  movaps   xmm11, xmmword ptr [rsp + 0x170]
14213a107  movaps   xmm10, xmmword ptr [rsp + 0x180]
14213a110  movaps   xmm9, xmmword ptr [rsp + 0x190]
14213a119  movaps   xmm8, xmmword ptr [rsp + 0x1a0]
14213a122  movaps   xmm7, xmmword ptr [rsp + 0x1b0]
14213a12a  movaps   xmm6, xmmword ptr [rsp + 0x1c0]
### FUNC 0x14213a132 0x14213a2c5 len=403
14213a132  cmp      dword ptr [r15 + 8], 0
14213a137  lea      rdi, [rip + 0xe408c2]
14213a13e  mov      dword ptr [r15 + 0xc], ebx
14213a142  jge      0x14213a16f
14213a144  mov      rcx, qword ptr [r15]
14213a147  mov      dword ptr [r15 + 8], ebx
14213a14b  call     0x142cadf00
14213a150  mov      ecx, dword ptr [r15 + 8]
14213a154  xor      r9d, r9d
14213a157  shl      ecx, 2
14213a15a  mov      r8, rdi
14213a15d  mov      edx, 0x10
14213a162  mov      qword ptr [rsp + 0x20], rdi
14213a167  call     0x142cadee0
14213a16c  mov      qword ptr [r15], rax
14213a16f  cmp      dword ptr [r14 + 0x144], 0
14213a177  mov      r13d, ebx
14213a17a  jle      0x14213a294
14213a180  mov      r12, rbx
14213a183  nop      dword ptr [rax]
14213a187  nop      word ptr [rax + rax]
14213a190  mov      rax, qword ptr [r14 + 0x138]
14213a197  mov      r15, qword ptr [r14 + 0xc8]
14213a19e  movsxd   rbx, dword ptr [r12 + rax]
14213a1a2  imul     rsi, rbx, 0xb0
14213a1a9  mov      dword ptr [rbp + 0x120], ebx
14213a1af  mov      qword ptr [rbp + 0x128], rbx
14213a1b6  mov      rcx, qword ptr [rsi + r15 + 0x2c]
14213a1bb  call     0x142cb3e80
14213a1c0  mov      rdi, rax
14213a1c3  nop      dword ptr [rax]
14213a1c7  nop      word ptr [rax + rax]
14213a1d0  mov      rax, rdi
14213a1d3  shr      rax, 0x30
14213a1d7  cmp      eax, 0xffff
14213a1dc  jne      0x14213a1ef
14213a1de  cmp      edi, -1
14213a1e1  jne      0x14213a1ef
14213a1e3  mov      rax, rdi
14213a1e6  shr      rax, 0x20
14213a1ea  test     ax, ax
14213a1ed  je       0x14213a20c
14213a1ef  mov      rcx, rdi
14213a1f2  call     0x142cb46b0
14213a1f7  mov      rcx, qword ptr [rsi + r15 + 0x2c]
14213a1fc  mov      rdx, rdi
14213a1ff  mov      rbx, rax
14213a202  call     0x142cb3a40
14213a207  mov      rdi, rbx
14213a20a  jmp      0x14213a1d0
14213a20c  mov      rcx, qword ptr [rsi + r15 + 0x2c]
14213a211  call     0x142cc4150
14213a216  lea      r9, [r15 + 0x9c]
14213a21d  mov      rcx, r14
14213a220  lea      r8, [r15 + 0x98]
14213a227  add      r9, rsi
14213a22a  lea      rdx, [r15 + 0x90]
14213a231  add      r8, rsi
14213a234  add      rdx, rsi
14213a237  call     0x14213a440
14213a23c  mov      eax, dword ptr [r14 + 0xdc]
14213a243  inc      r13d
14213a246  imul     rdx, qword ptr [rbp + 0x128], 0xb0
14213a251  mov      rcx, qword ptr [r14 + 0xc8]
14213a258  add      r12, 4
14213a25c  mov      dword ptr [rdx + rcx + 0xa8], eax
14213a263  mov      eax, dword ptr [rbp + 0x120]
14213a269  dec      dword ptr [r14 + 0xd0]
14213a270  dec      dword ptr [r14 + 0x224]
14213a277  mov      dword ptr [r14 + 0xdc], eax
14213a27e  cmp      r13d, dword ptr [r14 + 0x144]
14213a285  jl       0x14213a190
14213a28b  xor      ebx, ebx
14213a28d  lea      rdi, [rip + 0xe4076c]
14213a294  cmp      dword ptr [r14 + 0x140], 0
14213a29c  mov      r15, qword ptr [rsp + 0x1d8]
14213a2a4  mov      r13, qword ptr [rsp + 0x1e0]
14213a2ac  mov      r12, qword ptr [rsp + 0x1e8]
14213a2b4  mov      rsi, qword ptr [rsp + 0x1f0]
14213a2bc  mov      dword ptr [r14 + 0x144], ebx
14213a2c3  jge      0x14213a2fe
### FUNC 0x14213a2c5 0x14213a30b len=70
14213a2c5  mov      rcx, qword ptr [r14 + 0x138]
14213a2cc  mov      dword ptr [r14 + 0x140], ebx
14213a2d3  call     0x142cadf00
14213a2d8  mov      ecx, dword ptr [r14 + 0x140]
14213a2df  xor      r9d, r9d
14213a2e2  shl      ecx, 2
14213a2e5  mov      r8, rdi
14213a2e8  mov      edx, 0x10
14213a2ed  mov      qword ptr [rsp + 0x20], rdi
14213a2f2  call     0x142cadee0
14213a2f7  mov      qword ptr [r14 + 0x138], rax
14213a2fe  add      rsp, 0x1f8
14213a305  pop      r14
14213a307  pop      rdi
14213a308  pop      rbx
14213a309  pop      rbp
14213a30a  ret      
### FUNC 0x14213a310 0x14213a43b len=299
14213a310  mov      qword ptr [rsp + 8], rbx
14213a315  push     rdi
14213a316  sub      rsp, 0x20
14213a31a  mov      rax, qword ptr [rcx]
14213a31d  mov      rbx, rcx
14213a320  call     qword ptr [rax + 0x28]
14213a323  mov      rcx, qword ptr [rbx + 0x108]
14213a32a  call     0x142cadf00
14213a32f  xor      edi, edi
14213a331  mov      qword ptr [rbx + 0x108], rdi
14213a338  mov      qword ptr [rbx + 0x110], rdi
14213a33f  mov      rcx, qword ptr [rbx + 0x118]
14213a346  call     0x142cadf00
14213a34b  mov      qword ptr [rbx + 0x118], rdi
14213a352  mov      qword ptr [rbx + 0x120], rdi
14213a359  mov      rcx, qword ptr [rbx + 0x128]
14213a360  call     0x142cadf00
14213a365  mov      qword ptr [rbx + 0x128], rdi
14213a36c  mov      qword ptr [rbx + 0x130], rdi
14213a373  mov      rcx, qword ptr [rbx + 0x138]
14213a37a  call     0x142cadf00
14213a37f  mov      qword ptr [rbx + 0x138], rdi
14213a386  mov      qword ptr [rbx + 0x140], rdi
14213a38d  mov      rcx, qword ptr [rbx + 0xb0]
14213a394  call     0x142cadf00
14213a399  mov      qword ptr [rbx + 0xb0], rdi
14213a3a0  mov      qword ptr [rbx + 0xb8], rdi
14213a3a7  mov      dword ptr [rbx + 0xc0], edi
14213a3ad  mov      dword ptr [rbx + 0xc4], 0xffffffff
14213a3b7  mov      rcx, qword ptr [rbx + 0xc8]
14213a3be  call     0x142cadf00
14213a3c3  mov      qword ptr [rbx + 0xc8], rdi
14213a3ca  mov      qword ptr [rbx + 0xd0], rdi
14213a3d1  mov      dword ptr [rbx + 0xd8], edi
14213a3d7  mov      dword ptr [rbx + 0xdc], 0xffffffff
14213a3e1  mov      rcx, qword ptr [rbx + 0xe0]
14213a3e8  call     0x142cadf00
14213a3ed  mov      qword ptr [rbx + 0xe0], rdi
14213a3f4  mov      qword ptr [rbx + 0xe8], rdi
14213a3fb  mov      dword ptr [rbx + 0xf0], edi
14213a401  mov      dword ptr [rbx + 0xf4], 0xffffffff
14213a40b  mov      rcx, qword ptr [rbx + 0xf8]
14213a412  call     0x142cadf00
14213a417  lea      rcx, [rbx + 0x1d0]
14213a41e  mov      qword ptr [rbx + 0xf8], rdi
14213a425  mov      qword ptr [rbx + 0x100], rdi
14213a42c  mov      rbx, qword ptr [rsp + 0x30]
14213a431  add      rsp, 0x20
14213a435  pop      rdi
14213a436  jmp      0x142cee280
### FUNC 0x14213a440 0x14213a50c len=204
14213a440  mov      qword ptr [rsp + 8], rbx
14213a445  mov      qword ptr [rsp + 0x10], rsi
14213a44a  mov      qword ptr [rsp + 0x18], rdi
14213a44f  push     r14
14213a451  sub      rsp, 0x20
14213a455  mov      rdi, r8
14213a458  xor      r10d, r10d
14213a45b  mov      r8d, dword ptr [r8]
14213a45e  mov      r14, r9
14213a461  mov      rsi, rdx
14213a464  mov      rbx, rcx
14213a467  test     r8d, r8d
14213a46a  jle      0x14213a4bd
14213a46c  xor      r11d, r11d
14213a46f  nop      
14213a470  mov      rax, qword ptr [rsi]
14213a473  mov      r8, qword ptr [rbx + 0xe0]
14213a47a  movzx    edx, word ptr [r11 + rax]
14213a47f  lea      rax, [rdx + rdx*4]
14213a483  add      rax, rax
14213a486  cmp      dword ptr [r8 + rax*8 + 0x48], edx
14213a48b  jne      0x14213a4ae
14213a48d  movsxd   rax, edx
14213a490  lea      rcx, [rax + rax*4]
14213a494  mov      eax, dword ptr [rbx + 0xf4]
14213a49a  add      rcx, rcx
14213a49d  mov      dword ptr [r8 + rcx*8 + 0x48], eax
14213a4a2  dec      dword ptr [rbx + 0xe8]
14213a4a8  mov      dword ptr [rbx + 0xf4], edx
14213a4ae  mov      r8d, dword ptr [rdi]
14213a4b1  inc      r10d
14213a4b4  add      r11, 2
14213a4b8  cmp      r10d, r8d
14213a4bb  jl       0x14213a470
14213a4bd  cmp      byte ptr [r9], 0
14213a4c1  mov      rax, qword ptr [rsi]
14213a4c4  je       0x14213a4dd
14213a4c6  add      r8d, r8d
14213a4c9  lea      rcx, [rbx + 0x148]
14213a4d0  xor      r9d, r9d
14213a4d3  mov      rdx, rax
14213a4d6  call     0x142cee060
14213a4db  jmp      0x14213a4e5
14213a4dd  mov      rcx, rax
14213a4e0  call     0x141baff90
14213a4e5  mov      rbx, qword ptr [rsp + 0x30]
14213a4ea  mov      qword ptr [rsi], 0
14213a4f1  mov      rsi, qword ptr [rsp + 0x38]
14213a4f6  mov      dword ptr [rdi], 0
14213a4fc  mov      rdi, qword ptr [rsp + 0x40]
14213a501  mov      byte ptr [r14], 0
14213a505  add      rsp, 0x20
14213a509  pop      r14
14213a50b  ret      
### FUNC 0x14213a510 0x14213a5b7 len=167
14213a510  push     rbp
14213a512  push     r12
14213a514  push     r14
14213a516  push     r15
14213a518  lea      rbp, [rsp - 0xe8]
14213a520  sub      rsp, 0x1e8
14213a527  mov      rax, qword ptr [rip + 0x198ba12]
14213a52e  xor      rax, rsp
14213a531  mov      qword ptr [rbp + 0x40], rax
14213a535  mov      r14, rcx
14213a538  movsxd   rax, edx
14213a53b  mov      rcx, qword ptr [rcx + 0xb0]
14213a542  imul     r15, rax, 0xb0
14213a549  mov      qword ptr [rbp - 0x58], r9
14213a54d  add      rcx, r15
14213a550  mov      qword ptr [rbp - 0x68], r8
14213a554  mov      dword ptr [rsp + 0x50], edx
14213a558  movsxd   r12, edx
14213a55b  cmp      byte ptr [rcx + 0x58], 0
14213a55f  jne      0x14213acd0
14213a565  cmp      byte ptr [r14 + 0x228], 0
14213a56d  lea      rdx, [r8 + 0x10]
14213a571  mov      qword ptr [rsp + 0x70], rdx
14213a576  jne      0x14213a58e
14213a578  mov      eax, dword ptr [rdx]
14213a57a  mov      dword ptr [r14 + 0x22c], eax
14213a581  mov      eax, dword ptr [r8 + 0x14]
14213a585  mov      dword ptr [r14 + 0x230], eax
14213a58c  jmp      0x14213a593
14213a58e  mov      qword ptr [rsp + 0x70], rdx
14213a593  movups   xmm0, xmmword ptr [rdx]
14213a596  lea      rdx, [rbp - 0x10]
14213a59a  movss    xmm1, dword ptr [r8 + 0x30]
14213a5a0  mov      rax, qword ptr [r8]
14213a5a3  movss    dword ptr [rbp + 0x10], xmm1
14213a5a8  movss    xmm1, dword ptr [r8 + 0x34]
14213a5ae  movaps   xmmword ptr [rbp], xmm0
14213a5b2  movups   xmm0, xmmword ptr [r8 + 0x20]
### FUNC 0x14213a5b7 0x14213a6a9 len=242
14213a5b7  mov      qword ptr [rsp + 0x228], rbx
14213a5bf  mov      qword ptr [rbp - 0x10], rcx
14213a5c3  lea      rcx, [rsp + 0x58]
14213a5c8  mov      qword ptr [rsp + 0x1e0], rsi
14213a5d0  movss    dword ptr [rbp + 0x30], xmm1
14213a5d5  movaps   xmmword ptr [rbp + 0x20], xmm0
14213a5d9  mov      qword ptr [rsp + 0x1d8], rdi
14213a5e1  mov      qword ptr [rbp - 8], rax
14213a5e5  call     0x142cee720
14213a5ea  test     al, al
14213a5ec  jne      0x14213a6a2
14213a5f2  cmp      byte ptr [r14 + 0x78], al
14213a5f6  jne      0x14213acb8
14213a5fc  mov      edx, 0x10
14213a601  mov      ecx, 0x28
14213a606  call     0x141bb00e0
14213a60b  mov      qword ptr [rsp + 0x58], rax
14213a610  mov      edx, 0x10
14213a615  mov      dword ptr [rsp + 0x64], 1
14213a61d  imul     rsi, r12, 0xb0
14213a624  mov      dword ptr [rax + 0x20], 0xffffffff
14213a62b  mov      rdi, qword ptr [r14 + 0xb0]
14213a632  mov      rbx, qword ptr [rsp + 0x58]
14213a637  mov      eax, dword ptr [rsi + rdi + 0x18]
14213a63b  mov      dword ptr [rbx + 0x18], eax
14213a63e  mov      eax, dword ptr [rsi + rdi + 0x10]
14213a642  mov      dword ptr [rbx + 0x10], eax
14213a645  mov      eax, dword ptr [rsi + rdi + 0x14]
14213a649  mov      dword ptr [rbx + 0x14], eax
14213a64c  mov      ecx, dword ptr [rsi + rdi + 0x10]
14213a650  shl      ecx, 5
14213a653  call     0x141bb00e0
14213a658  mov      qword ptr [rbx], rax
14213a65b  mov      edx, 0x10
14213a660  mov      eax, dword ptr [rsi + rdi + 0x14]
14213a664  lea      ecx, [rax + rax*4]
14213a667  shl      ecx, 3
14213a66a  call     0x141bb00e0
14213a66f  mov      rcx, qword ptr [rbx]
14213a672  mov      qword ptr [rbx + 8], rax
14213a676  mov      r8d, dword ptr [rsi + rdi + 0x10]
14213a67b  mov      rdx, qword ptr [rsi + rdi]
14213a67f  shl      r8d, 5
14213a683  call     0x141c232f0
14213a688  mov      eax, dword ptr [rsi + rdi + 0x14]
14213a68c  mov      rdx, qword ptr [rsi + rdi + 8]
14213a691  mov      rcx, qword ptr [rbx + 8]
14213a695  lea      r8d, [rax + rax*4]
14213a699  shl      r8d, 3
14213a69d  call     0x141c232f0
14213a6a2  mov      rcx, qword ptr [r14 + 0xb0]
### FUNC 0x14213a6a9 0x14213a71a len=113
14213a6a9  movaps   xmmword ptr [rsp + 0x160], xmm12
14213a6b2  add      rcx, r15
14213a6b5  movaps   xmmword ptr [rsp + 0x150], xmm13
14213a6be  call     0x142ced8f0
14213a6c3  mov      rax, qword ptr [r14 + 0xb0]
14213a6ca  lea      rdx, [rsp + 0x50]
14213a6cf  imul     rcx, r12, 0xb0
14213a6d6  mov      byte ptr [rcx + rax + 0x58], 1
14213a6db  lea      rcx, [r14 + 0x128]
14213a6e2  call     0x14213bf40
14213a6e7  mov      rcx, qword ptr [r14 + 0xa0]
14213a6ee  call     0x142cb4770
14213a6f3  mov      rcx, qword ptr [r14 + 0xa0]
14213a6fa  movaps   xmm12, xmm0
14213a6fe  call     0x142cb48a0
14213a703  xor      r15d, r15d
14213a706  movaps   xmm13, xmm0
14213a70a  mov      dword ptr [rsp + 0x50], r15d
14213a70f  cmp      dword ptr [rsp + 0x64], r15d
14213a714  jle      0x14213ac9c
### FUNC 0x14213a71a 0x14213ac9c len=1410
14213a71a  mov      qword ptr [rsp + 0x1d0], r13
14213a722  lea      r12, [r14 + 0x1d0]
14213a729  movaps   xmmword ptr [rsp + 0x1c0], xmm6
14213a731  lea      rbx, [rip + 0xe402c8]
14213a738  movaps   xmmword ptr [rsp + 0x1b0], xmm7
14213a740  xor      r13d, r13d
14213a743  movaps   xmmword ptr [rsp + 0x190], xmm9
14213a74c  mov      edi, 2
14213a751  movaps   xmmword ptr [rsp + 0x180], xmm10
14213a75a  xorps    xmm7, xmm7
14213a75d  movss    xmm10, dword ptr [rip + 0xe4a9d2]
14213a766  movaps   xmmword ptr [rsp + 0x170], xmm11
14213a76f  movss    xmm11, dword ptr [rip + 0xe40358]
14213a778  movaps   xmmword ptr [rsp + 0x1a0], xmm8
14213a781  mov      rsi, qword ptr [rsp + 0x58]
14213a786  lea      rcx, [rsp + 0x78]
14213a78b  add      rsi, r13
14213a78e  call     0x142ceca00
14213a793  lea      rdx, [rbp - 0x50]
14213a797  mov      qword ptr [rbp - 0x50], rsi
14213a79b  lea      rcx, [rsp + 0x78]
14213a7a0  mov      qword ptr [rbp - 0x48], r12
14213a7a4  mov      dword ptr [rbp - 0x40], 1
14213a7ab  call     0x142cf23c0
14213a7b0  lea      rcx, [rsp + 0x78]
14213a7b5  call     0x142cf10e0
14213a7ba  cmp      byte ptr [r14 + 0x34], 0
14213a7bf  movaps   xmm9, xmm0
14213a7c3  je       0x14213a822
14213a7c5  movsxd   rax, dword ptr [rsi + 0x14]
14213a7c9  xor      ecx, ecx
14213a7cb  test     eax, eax
14213a7cd  jle      0x14213a7f5
14213a7cf  mov      rdx, rax
14213a7d2  mov      rax, qword ptr [rsi + 8]
14213a7d6  add      rax, 0x24
14213a7da  nop      word ptr [rax + rax]
14213a7e0  cmp      byte ptr [rax], 0
14213a7e3  jne      0x14213a8dc
14213a7e9  inc      rcx
14213a7ec  add      rax, 0x28
14213a7f0  cmp      rcx, rdx
14213a7f3  jl       0x14213a7e0
14213a7f5  cmp      byte ptr [rbp + 0x130], 0
14213a7fc  je       0x14213ac28
14213a802  mov      rax, qword ptr [rsp + 0x58]
14213a807  movsxd   rcx, dword ptr [rax + r13 + 0x20]
14213a80c  cmp      ecx, -1
14213a80f  jne      0x14213aa3b
14213a815  movss    xmm6, dword ptr [r14 + 0x2c]
14213a81b  xor      ebx, ebx
14213a81d  jmp      0x14213aa81
14213a822  comiss   xmm7, dword ptr [r14 + 0x38]
14213a827  jae      0x14213a7f5
14213a829  xor      r15d, r15d
14213a82c  movaps   xmm6, xmm7
14213a82f  cmp      dword ptr [rsi + 0x14], r15d
14213a833  jle      0x14213a8c3
14213a839  xor      edi, edi
14213a83b  nop      dword ptr [rax + rax]
14213a840  mov      rdx, qword ptr [rsi + 8]
14213a844  cmp      byte ptr [rdi + rdx + 0x24], 0
14213a849  je       0x14213a8aa
14213a84b  movsxd   rax, dword ptr [rdi + rdx + 4]
14213a850  lea      rcx, [rax + rax*4]
14213a854  movsxd   rbx, dword ptr [rdx + rcx*8 + 8]
14213a859  lea      rcx, [rbp - 0x20]
14213a85d  movsxd   rdx, dword ptr [rdi + rdx + 8]
14213a862  shl      rdx, 5
14213a866  add      rdx, qword ptr [rsi]
14213a869  shl      rbx, 5
14213a86d  add      rbx, qword ptr [rsi]
14213a870  call     0x142ced510
14213a875  mov      rdx, rbx
14213a878  lea      rcx, [rbp - 0x30]
14213a87c  call     0x142ced510
14213a881  movaps   xmm2, xmmword ptr [rbp - 0x30]
14213a885  subps    xmm2, xmmword ptr [rbp - 0x20]
14213a889  mulps    xmm2, xmm2
14213a88c  movaps   xmm1, xmm2
14213a88f  shufps   xmm1, xmm2, 0x99
14213a893  addss    xmm2, xmm1
14213a897  movaps   xmm0, xmm1
14213a89a  shufps   xmm0, xmm1, 0x55
14213a89e  addss    xmm2, xmm0
14213a8a2  sqrtss   xmm2, xmm2
14213a8a6  addss    xmm6, xmm2
14213a8aa  inc      r15d
14213a8ad  add      rdi, 0x28
14213a8b1  cmp      r15d, dword ptr [rsi + 0x14]
14213a8b5  jl       0x14213a840
14213a8b7  lea      rbx, [rip + 0xe40142]
14213a8be  mov      edi, 2
14213a8c3  mulss    xmm6, dword ptr [r14 + 0x38]
14213a8c9  mov      r15d, dword ptr [rsp + 0x50]
14213a8ce  mulss    xmm6, xmm6
14213a8d2  comiss   xmm9, xmm6
14213a8d6  jae      0x14213a7f5
14213a8dc  mov      ecx, dword ptr [r14 + 0x110]
14213a8e3  cmp      dword ptr [r14 + 0x114], ecx
14213a8ea  jne      0x14213a94e
14213a8ec  mov      eax, ecx
14213a8ee  mov      qword ptr [rsp + 0x20], rbx
14213a8f3  sar      eax, 1
14213a8f5  mov      r8, rbx
14213a8f8  add      ecx, eax
14213a8fa  mov      edx, 0x10
14213a8ff  cmp      ecx, 2
14213a902  cmovl    ecx, edi
14213a905  xor      r9d, r9d
14213a908  mov      dword ptr [r14 + 0x110], ecx
14213a90f  lea      ecx, [rcx + rcx*2]
14213a912  shl      ecx, 5
14213a915  call     0x142cadee0
14213a91a  movsxd   rcx, dword ptr [r14 + 0x114]
14213a921  mov      rbx, rax
14213a924  mov      rdx, qword ptr [r14 + 0x108]
14213a92b  lea      r8, [rcx + rcx*2]
14213a92f  mov      rcx, rax
14213a932  shl      r8, 5
14213a936  call     0x142efe2b0
14213a93b  mov      rcx, qword ptr [r14 + 0x108]
14213a942  call     0x142cadf00
14213a947  mov      qword ptr [r14 + 0x108], rbx
14213a94e  movsxd   rcx, dword ptr [r14 + 0x114]
14213a955  lea      rdx, [rsp + 0x78]
14213a95a  mov      rdi, qword ptr [r14 + 0x108]
14213a961  lea      eax, [rcx + 1]
14213a964  mov      dword ptr [r14 + 0x114], eax
14213a96b  lea      rbx, [rcx + rcx*2]
14213a96f  movups   xmm0, xmmword ptr [rsi]
14213a972  shl      rbx, 5
14213a976  lea      rcx, [rdi + 0x20]
14213a97a  add      rcx, rbx
14213a97d  movups   xmmword ptr [rbx + rdi], xmm0
14213a981  movups   xmm1, xmmword ptr [rsi + 0x10]
14213a985  movups   xmmword ptr [rbx + rdi + 0x10], xmm1
14213a98a  movzx    r9d, word ptr [r14 + 0xa]
14213a98f  movss    xmm2, dword ptr [r14 + 0x20]
14213a995  call     0x142cf2010
14213a99a  xor      r8d, r8d
14213a99d  cmp      dword ptr [rbx + rdi + 0x40], r8d
14213a9a2  jle      0x14213a9d8
14213a9a4  xor      edx, edx
14213a9a6  mov      rcx, qword ptr [rbx + rdi + 0x30]
14213a9ab  lea      rdx, [rdx + 0x20]
14213a9af  movzx    eax, word ptr [r14 + 0xa8]
14213a9b7  inc      r8d
14213a9ba  mov      word ptr [rdx + rcx - 8], ax
14213a9bf  mov      rcx, qword ptr [rbx + rdi + 0x30]
14213a9c4  movzx    eax, word ptr [r14 + 0xaa]
14213a9cc  mov      word ptr [rdx + rcx - 6], ax
14213a9d1  cmp      r8d, dword ptr [rbx + rdi + 0x40]
14213a9d6  jl       0x14213a9a6
14213a9d8  movss    xmm0, dword ptr [r14 + 0x20]
14213a9de  lea      rax, [r14 + 0x148]
14213a9e5  mov      qword ptr [rsp + 0x40], r12
14213a9ea  lea      r10, [r14 + 0x60]
14213a9ee  mov      qword ptr [rsp + 0x38], rax
14213a9f3  lea      r9, [rdi + 0x5c]
14213a9f7  mov      qword ptr [rsp + 0x30], r10
14213a9fc  lea      rax, [rsp + 0x78]
14213aa01  movss    dword ptr [rsp + 0x28], xmm0
14213aa07  lea      r8, [rdi + 0x58]
14213aa0b  lea      rdx, [rdi + 0x50]
14213aa0f  mov      qword ptr [rsp + 0x20], rax
14213aa14  add      r9, rbx
14213aa17  lea      rcx, [r14 + 0xf8]
14213aa1e  add      r8, rbx
14213aa21  add      rdx, rbx
14213aa24  call     0x142139080
14213aa29  mov      rdx, r12
14213aa2c  lea      rcx, [rsp + 0x78]
14213aa31  call     0x142ced930
14213aa36  jmp      0x14213ac3d
14213aa3b  mov      rax, qword ptr [rbp - 0x68]
14213aa3f  lea      rdx, [rcx + rcx*2]
14213aa43  mov      rax, qword ptr [rax]
14213aa46  mov      rcx, qword ptr [rax + 0x10]
14213aa4a  lea      rbx, [rcx + rdx*4]
14213aa4e  test     rbx, rbx
14213aa51  jne      0x14213aa5b
14213aa53  movss    xmm6, dword ptr [r14 + 0x2c]
14213aa59  jmp      0x14213aa81
14213aa5b  movss    xmm0, dword ptr [r14 + 0x2c]
14213aa61  movaps   xmm6, xmm0
14213aa64  maxss    xmm6, dword ptr [rbx + 4]
14213aa69  minss    xmm0, dword ptr [rbx + 4]
14213aa6e  comiss   xmm6, xmm7
14213aa71  jae      0x14213aa79
14213aa73  movaps   xmm6, xmm10
14213aa77  jmp      0x14213aa81
14213aa79  comiss   xmm0, xmm7
14213aa7c  jb       0x14213aa81
14213aa7e  movaps   xmm6, xmm0
14213aa81  xor      dil, dil
14213aa84  ucomiss  xmm6, xmm7
14213aa87  jne      0x14213aa9e
14213aa89  movss    xmm0, dword ptr [r14 + 0x30]
14213aa8f  mov      dil, 1
14213aa92  ucomiss  xmm0, xmm7
14213aa95  movaps   xmm6, xmm0
14213aa98  je       0x14213ac28
14213aa9e  lea      rax, [rsp + 0x78]
14213aaa3  mov      r9, rsi
14213aaa6  lea      r8, [rsp + 0x68]
14213aaab  mov      qword ptr [rsp + 0x20], rax
14213aab0  lea      rdx, [rbp - 0x60]
14213aab4  mov      rcx, r14
14213aab7  call     0x14213c240
14213aabc  test     al, al
14213aabe  je       0x14213ac28
14213aac4  test     rbx, rbx
14213aac7  jne      0x14213aacf
14213aac9  movaps   xmm8, xmm7
14213aacd  jmp      0x14213aad5
14213aacf  movss    xmm8, dword ptr [rbx + 8]
14213aad5  lea      rcx, [r14 + 0x118]
14213aadc  call     0x1421360a0
14213aae1  movups   xmm0, xmmword ptr [rsi]
14213aae4  mov      rcx, qword ptr [rbp - 0x60]
14213aae8  lea      r10, [r14 + 0x60]
14213aaec  mov      rbx, rax
14213aaef  mov      qword ptr [rsp + 0x40], r12
14213aaf4  movups   xmmword ptr [rax], xmm0
14213aaf7  movups   xmm1, xmmword ptr [rsi + 0x10]
14213aafb  mov      qword ptr [rax + 0x30], rcx
14213aaff  lea      r9, [rbx + 0xec]
14213ab06  mov      ecx, dword ptr [rsp + 0x68]
14213ab0a  lea      r8, [rbx + 0xe8]
14213ab11  movups   xmmword ptr [rax + 0x10], xmm1
14213ab15  lea      rdx, [rbx + 0xe0]
14213ab1c  mov      dword ptr [rax + 0x38], ecx
14213ab1f  movups   xmmword ptr [rax + 0x40], xmm13
14213ab24  lea      rcx, [r14 + 0xf8]
14213ab2b  movups   xmmword ptr [rax + 0x50], xmm12
14213ab30  movaps   xmm1, xmm8
14213ab34  movss    dword ptr [rax + 0x20], xmm6
14213ab39  movss    dword ptr [rax + 0x28], xmm9
14213ab3f  mov      byte ptr [rax + 0x24], dil
14213ab43  mov      byte ptr [rax + 0x60], 0
14213ab47  mov      rax, qword ptr [rsp + 0x70]
14213ab4c  shufps   xmm1, xmm1, 0
14213ab50  movups   xmm0, xmmword ptr [rax]
14213ab53  mov      rax, qword ptr [rbp - 0x58]
14213ab57  movups   xmmword ptr [rbx + 0xa0], xmm0
14213ab5e  mulps    xmm1, xmmword ptr [rax]
14213ab61  movups   xmmword ptr [rbx + 0xb0], xmm1
14213ab68  mov      eax, dword ptr [r14 + 0x1f8]
14213ab6f  mov      dword ptr [rbx + 0xf0], eax
14213ab75  lea      rax, [r14 + 0x148]
14213ab7c  movss    xmm0, dword ptr [r14 + 0x20]
14213ab82  mov      qword ptr [rsp + 0x38], rax
14213ab87  lea      rax, [rsp + 0x78]
14213ab8c  mov      qword ptr [rsp + 0x30], r10
14213ab91  movss    dword ptr [rsp + 0x28], xmm0
14213ab97  mov      qword ptr [rsp + 0x20], rax
14213ab9c  call     0x142139080
14213aba1  mov      r8d, dword ptr [rbp - 0x80]
14213aba5  lea      rcx, [rbx + 0xc0]
14213abac  mov      rdx, qword ptr [rsp + 0x78]
14213abb1  call     0x141c66b30
14213abb6  movss    xmm1, dword ptr [rbx + 0xd0]
14213abbe  movss    xmm0, dword ptr [r14 + 0x20]
14213abc4  mulss    xmm1, xmm1
14213abc8  mulss    xmm0, xmm0
14213abcc  addss    xmm1, xmm0
14213abd0  comiss   xmm1, xmm11
14213abd4  ja       0x14213abdb
14213abd6  movaps   xmm4, xmm7
14213abd9  jmp      0x14213ac11
14213abdb  movaps   xmm2, xmmword ptr [rip + 0x125a4ae]
14213abe2  movaps   xmm0, xmm1
14213abe5  movaps   xmm4, xmm0
14213abe8  movaps   xmm3, xmm0
14213abeb  rsqrtss  xmm3, xmm4
14213abef  movaps   xmm1, xmm4
14213abf2  movaps   xmm0, xmm3
14213abf5  mulss    xmm0, xmm3
14213abf9  mulss    xmm3, dword ptr [rip + 0x125a49f]
14213ac01  mulss    xmm1, xmm0
14213ac05  subss    xmm2, xmm1
14213ac09  mulss    xmm2, xmm3
14213ac0d  mulss    xmm4, xmm2
14213ac11  mov      rdx, r12
14213ac14  movss    dword ptr [rbx + 0xd0], xmm4
14213ac1c  lea      rcx, [rsp + 0x78]
14213ac21  call     0x142ced930
14213ac26  jmp      0x14213ac3d
14213ac28  mov      rdx, r12
14213ac2b  lea      rcx, [rsp + 0x78]
14213ac30  call     0x142ced930
14213ac35  mov      rcx, rsi
14213ac38  call     0x142ced8f0
14213ac3d  inc      r15d
14213ac40  lea      rbx, [rip + 0xe3fdb9]
14213ac47  add      r13, 0x28
14213ac4b  mov      dword ptr [rsp + 0x50], r15d
14213ac50  mov      edi, 2
14213ac55  cmp      r15d, dword ptr [rsp + 0x64]
14213ac5a  jl       0x14213a781
14213ac60  movaps   xmm11, xmmword ptr [rsp + 0x170]
14213ac69  movaps   xmm10, xmmword ptr [rsp + 0x180]
14213ac72  movaps   xmm9, xmmword ptr [rsp + 0x190]
14213ac7b  movaps   xmm8, xmmword ptr [rsp + 0x1a0]
14213ac84  movaps   xmm7, xmmword ptr [rsp + 0x1b0]
14213ac8c  movaps   xmm6, xmmword ptr [rsp + 0x1c0]
14213ac94  mov      r13, qword ptr [rsp + 0x1d0]
### FUNC 0x14213ac9c 0x14213acb8 len=28
14213ac9c  mov      rcx, qword ptr [rsp + 0x58]
14213aca1  call     0x142cadf00
14213aca6  movaps   xmm13, xmmword ptr [rsp + 0x150]
14213acaf  movaps   xmm12, xmmword ptr [rsp + 0x160]
### FUNC 0x14213acb8 0x14213acd0 len=24
14213acb8  mov      rsi, qword ptr [rsp + 0x1e0]
14213acc0  mov      rbx, qword ptr [rsp + 0x228]
14213acc8  mov      rdi, qword ptr [rsp + 0x1d8]
### FUNC 0x14213acd0 0x14213aceb len=27
14213acd0  mov      rcx, qword ptr [rbp + 0x40]
14213acd4  xor      rcx, rsp
14213acd7  call     0x1426c3d40
14213acdc  add      rsp, 0x1e8
14213ace3  pop      r15
14213ace5  pop      r14
14213ace7  pop      r12
14213ace9  pop      rbp
14213acea  ret      
### FUNC 0x14213acf0 0x14213ad4e len=94
14213acf0  push     rbp
14213acf2  push     rbx
14213acf3  push     rdi
14213acf4  push     r14
14213acf6  lea      rbp, [rsp - 0xe8]
14213acfe  sub      rsp, 0x1e8
14213ad05  mov      rax, qword ptr [rip + 0x198b234]
14213ad0c  xor      rax, rsp
14213ad0f  mov      qword ptr [rbp + 0x20], rax
14213ad13  movsxd   rax, edx
14213ad16  mov      rdi, rcx
14213ad19  imul     rbx, rax, 0xb0
14213ad20  movss    xmm0, dword ptr [rdi + 0x28]
14213ad25  mov      rax, qword ptr [rcx + 0xc8]
14213ad2c  mov      r14, r8
14213ad2f  comiss   xmm0, dword ptr [rax + rbx + 0x28]
14213ad34  mov      qword ptr [rsp + 0x58], r8
14213ad39  mov      qword ptr [rbp - 0x68], r9
14213ad3d  lea      rcx, [rax + rbx]
14213ad41  mov      dword ptr [rsp + 0x50], edx
14213ad45  movsxd   r8, edx
14213ad48  ja       0x14213b21b
### FUNC 0x14213ad4e 0x14213adc7 len=121
14213ad4e  mov      qword ptr [rsp + 0x228], rsi
14213ad56  imul     rsi, r8, 0xb0
14213ad5d  mov      qword ptr [rbp - 0x60], rsi
14213ad61  cmp      byte ptr [rsi + rax + 0x34], 0
14213ad66  jne      0x14213b213
14213ad6c  cmp      byte ptr [rsi + rax + 0x24], 0
14213ad71  jne      0x14213b213
14213ad77  movups   xmm0, xmmword ptr [r14 + 0x10]
14213ad7c  lea      rdx, [rbp - 0x30]
14213ad80  movss    xmm1, dword ptr [r14 + 0x30]
14213ad86  mov      rax, qword ptr [r14]
14213ad89  movss    dword ptr [rbp - 0x10], xmm1
14213ad8e  movss    xmm1, dword ptr [r14 + 0x34]
14213ad94  movaps   xmmword ptr [rbp - 0x20], xmm0
14213ad98  movups   xmm0, xmmword ptr [r14 + 0x20]
14213ad9d  mov      qword ptr [rbp - 0x30], rcx
14213ada1  lea      rcx, [rsp + 0x60]
14213ada6  movss    dword ptr [rbp + 0x10], xmm1
14213adab  movaps   xmmword ptr [rbp], xmm0
14213adaf  mov      qword ptr [rbp - 0x28], rax
14213adb3  call     0x142cee720
14213adb8  test     al, al
14213adba  je       0x14213b213
14213adc0  mov      rcx, qword ptr [rdi + 0xc8]
### FUNC 0x14213adc7 0x14213ae9d len=214
14213adc7  mov      qword ptr [rsp + 0x1d8], r13
14213adcf  movaps   xmmword ptr [rsp + 0x1c0], xmm6
14213add7  movaps   xmmword ptr [rsp + 0x160], xmm12
14213ade0  movss    xmm6, dword ptr [rcx + rsi + 0x20]
14213ade6  mov      rcx, qword ptr [rcx + rbx + 0x2c]
14213adeb  movaps   xmmword ptr [rsp + 0x150], xmm13
14213adf4  movaps   xmmword ptr [rsp + 0x140], xmm14
14213adfd  movaps   xmmword ptr [rsp + 0x130], xmm15
14213ae06  call     0x142cb3e00
14213ae0b  mov      rcx, qword ptr [rdi + 0xc8]
14213ae12  movaps   xmm12, xmm0
14213ae16  mov      rcx, qword ptr [rbx + rcx + 0x2c]
14213ae1b  call     0x142cb4140
14213ae20  mov      rcx, qword ptr [rdi + 0xc8]
14213ae27  movaps   xmm13, xmm0
14213ae2b  mov      rcx, qword ptr [rbx + rcx + 0x2c]
14213ae30  call     0x142cb3d00
14213ae35  mov      rcx, qword ptr [rdi + 0xc8]
14213ae3c  movaps   xmm14, xmm0
14213ae40  add      rcx, rbx
14213ae43  call     0x142ced8f0
14213ae48  mov      rcx, qword ptr [rdi + 0xc8]
14213ae4f  mov      rcx, qword ptr [rbx + rcx + 0x2c]
14213ae54  call     0x142cb4770
14213ae59  mov      rcx, qword ptr [rdi + 0xc8]
14213ae60  movaps   xmm15, xmm0
14213ae64  mov      rcx, qword ptr [rbx + rcx + 0x2c]
14213ae69  call     0x142cb48a0
14213ae6e  mov      rax, qword ptr [rdi + 0xc8]
14213ae75  lea      rcx, [rdi + 0x138]
14213ae7c  lea      rdx, [rsp + 0x50]
14213ae81  movaps   xmmword ptr [rbp - 0x40], xmm0
14213ae85  mov      byte ptr [rsi + rax + 0x34], 1
14213ae8a  call     0x14213bf40
14213ae8f  xor      r13d, r13d
14213ae92  cmp      dword ptr [rsp + 0x6c], r13d
14213ae97  jle      0x14213b1d5
### FUNC 0x14213ae9d 0x14213b1d5 len=824
14213ae9d  mov      qword ptr [rsp + 0x1e0], r12
14213aea5  movaps   xmm1, xmm6
14213aea8  movaps   xmmword ptr [rsp + 0x1b0], xmm7
14213aeb0  xor      r12d, r12d
14213aeb3  movaps   xmmword ptr [rsp + 0x190], xmm9
14213aebc  xorps    xmm7, xmm7
14213aebf  movaps   xmmword ptr [rsp + 0x180], xmm10
14213aec8  movaps   xmm9, xmm1
14213aecc  movss    xmm10, dword ptr [rip + 0xe4a263]
14213aed5  movaps   xmmword ptr [rsp + 0x170], xmm11
14213aede  movss    xmm11, dword ptr [rip + 0xe3fbe9]
14213aee7  mov      qword ptr [rsp + 0x1d0], r15
14213aeef  movaps   xmmword ptr [rsp + 0x1a0], xmm8
14213aef8  nop      dword ptr [rax + rax]
14213af00  mov      rsi, qword ptr [rsp + 0x60]
14213af05  add      rsi, r12
14213af08  movsxd   rax, dword ptr [rsi + 0x20]
14213af0c  cmp      eax, -1
14213af0f  jne      0x14213af1a
14213af11  movss    xmm0, dword ptr [rdi + 0x2c]
14213af16  xor      ebx, ebx
14213af18  jmp      0x14213af3a
14213af1a  lea      rdx, [rax + rax*2]
14213af1e  mov      rax, qword ptr [r14]
14213af21  mov      rcx, qword ptr [rax + 0x10]
14213af25  lea      rbx, [rcx + rdx*4]
14213af29  test     rbx, rbx
14213af2c  jne      0x14213af35
14213af2e  movss    xmm0, dword ptr [rdi + 0x2c]
14213af33  jmp      0x14213af3a
14213af35  movss    xmm0, dword ptr [rbx + 4]
14213af3a  movaps   xmm1, xmm0
14213af3d  movaps   xmm6, xmm9
14213af41  maxss    xmm6, xmm1
14213af45  movaps   xmm0, xmm9
14213af49  minss    xmm0, xmm1
14213af4d  comiss   xmm6, xmm7
14213af50  jae      0x14213afc3
14213af52  movaps   xmm6, xmm10
14213af56  xor      r15b, r15b
14213af59  lea      rcx, [rsp + 0x70]
14213af5e  call     0x142ceca00
14213af63  lea      r14, [rdi + 0x1d0]
14213af6a  mov      qword ptr [rbp - 0x58], rsi
14213af6e  lea      rdx, [rbp - 0x58]
14213af72  mov      qword ptr [rbp - 0x50], r14
14213af76  lea      rcx, [rsp + 0x70]
14213af7b  mov      dword ptr [rbp - 0x48], 1
14213af82  call     0x142cf23c0
14213af87  lea      rax, [rsp + 0x70]
14213af8c  mov      r9, rsi
14213af8f  lea      r8, [rsp + 0x50]
14213af94  mov      qword ptr [rsp + 0x20], rax
14213af99  lea      rdx, [rbp - 0x70]
14213af9d  mov      rcx, rdi
14213afa0  call     0x14213c240
14213afa5  test     al, al
14213afa7  jne      0x14213aff4
14213afa9  mov      rdx, r14
14213afac  lea      rcx, [rsp + 0x70]
14213afb1  call     0x142ced930
14213afb6  mov      rcx, rsi
14213afb9  call     0x142ced8f0
14213afbe  jmp      0x14213b182
14213afc3  comiss   xmm0, xmm7
14213afc6  jb       0x14213afcb
14213afc8  movaps   xmm6, xmm0
14213afcb  xor      r15b, r15b
14213afce  ucomiss  xmm6, xmm7
14213afd1  jne      0x14213af59
14213afd3  movss    xmm0, dword ptr [rdi + 0x30]
14213afd8  mov      r15b, 1
14213afdb  ucomiss  xmm0, xmm7
14213afde  movaps   xmm6, xmm0
14213afe1  jne      0x14213af59
14213afe7  mov      rcx, rsi
14213afea  call     0x142ced8f0
14213afef  jmp      0x14213b187
14213aff4  test     rbx, rbx
14213aff7  jne      0x14213afff
14213aff9  movaps   xmm8, xmm7
14213affd  jmp      0x14213b005
14213afff  movss    xmm8, dword ptr [rbx + 8]
14213b005  lea      rcx, [rdi + 0x118]
14213b00c  call     0x1421360a0
14213b011  movups   xmm0, xmmword ptr [rsi]
14213b014  lea      rcx, [rsp + 0x70]
14213b019  mov      rbx, rax
14213b01c  movups   xmmword ptr [rax], xmm0
14213b01f  movups   xmm1, xmmword ptr [rsi + 0x10]
14213b023  mov      byte ptr [rax + 0x24], r15b
14213b027  movss    dword ptr [rax + 0x20], xmm6
14213b02c  movups   xmmword ptr [rax + 0x10], xmm1
14213b030  call     0x142cf10e0
14213b035  mov      eax, dword ptr [rsp + 0x50]
14213b039  lea      r10, [rdi + 0x60]
14213b03d  mov      rcx, qword ptr [rbp - 0x70]
14213b041  lea      r9, [rbx + 0xec]
14213b048  mov      dword ptr [rbx + 0x38], eax
14213b04b  lea      r8, [rbx + 0xe8]
14213b052  mov      rax, qword ptr [rsp + 0x58]
14213b057  lea      rdx, [rbx + 0xe0]
14213b05e  mov      qword ptr [rbx + 0x30], rcx
14213b062  movaps   xmm1, xmm8
14213b066  mov      rcx, qword ptr [rbp - 0x60]
14213b06a  movss    dword ptr [rbx + 0x28], xmm0
14213b06f  movaps   xmm0, xmmword ptr [rbp - 0x40]
14213b073  movups   xmmword ptr [rbx + 0x40], xmm0
14213b077  movups   xmmword ptr [rbx + 0x50], xmm15
14213b07c  movups   xmmword ptr [rbx + 0x90], xmm14
14213b084  movups   xmmword ptr [rbx + 0x80], xmm13
14213b08c  movups   xmmword ptr [rbx + 0x70], xmm12
14213b091  mov      byte ptr [rbx + 0x60], 1
14213b095  movups   xmm0, xmmword ptr [rax + 0x10]
14213b099  mov      rax, qword ptr [rbp - 0x68]
14213b09d  movups   xmmword ptr [rbx + 0xa0], xmm0
14213b0a4  mov      qword ptr [rsp + 0x40], r14
14213b0a9  shufps   xmm1, xmm1, 0
14213b0ad  mulps    xmm1, xmmword ptr [rax]
14213b0b0  movups   xmmword ptr [rbx + 0xb0], xmm1
14213b0b7  mov      rax, qword ptr [rdi + 0xc8]
14213b0be  mov      ecx, dword ptr [rcx + rax + 0xa0]
14213b0c5  lea      rax, [rdi + 0x148]
14213b0cc  mov      qword ptr [rsp + 0x38], rax
14213b0d1  lea      rax, [rsp + 0x70]
14213b0d6  mov      dword ptr [rbx + 0xf0], ecx
14213b0dc  lea      rcx, [rdi + 0xf8]
14213b0e3  movss    xmm0, dword ptr [rdi + 0x20]
14213b0e8  mov      qword ptr [rsp + 0x30], r10
14213b0ed  movss    dword ptr [rsp + 0x28], xmm0
14213b0f3  mov      qword ptr [rsp + 0x20], rax
14213b0f8  call     0x142139080
14213b0fd  mov      r8d, dword ptr [rsp + 0x78]
14213b102  lea      rcx, [rbx + 0xc0]
14213b109  mov      rdx, qword ptr [rsp + 0x70]
14213b10e  call     0x141c66b30
14213b113  movss    xmm0, dword ptr [rbx + 0xd0]
14213b11b  movss    xmm1, dword ptr [rdi + 0x20]
14213b120  mulss    xmm1, xmm1
14213b124  mulss    xmm0, xmm0
14213b128  addss    xmm1, xmm0
14213b12c  comiss   xmm1, xmm11
14213b130  ja       0x14213b137
14213b132  movaps   xmm4, xmm7
14213b135  jmp      0x14213b16d
14213b137  movaps   xmm2, xmmword ptr [rip + 0x1259f52]
14213b13e  movaps   xmm0, xmm1
14213b141  movaps   xmm4, xmm0
14213b144  movaps   xmm3, xmm0
14213b147  rsqrtss  xmm3, xmm4
14213b14b  movaps   xmm1, xmm4
14213b14e  movaps   xmm0, xmm3
14213b151  mulss    xmm0, xmm3
14213b155  mulss    xmm3, dword ptr [rip + 0x1259f43]
14213b15d  mulss    xmm1, xmm0
14213b161  subss    xmm2, xmm1
14213b165  mulss    xmm2, xmm3
14213b169  mulss    xmm4, xmm2
14213b16d  mov      rdx, r14
14213b170  movss    dword ptr [rbx + 0xd0], xmm4
14213b178  lea      rcx, [rsp + 0x70]
14213b17d  call     0x142ced930
14213b182  mov      r14, qword ptr [rsp + 0x58]
14213b187  inc      r13d
14213b18a  add      r12, 0x28
14213b18e  cmp      r13d, dword ptr [rsp + 0x6c]
14213b193  jl       0x14213af00
14213b199  movaps   xmm11, xmmword ptr [rsp + 0x170]
14213b1a2  movaps   xmm10, xmmword ptr [rsp + 0x180]
14213b1ab  movaps   xmm9, xmmword ptr [rsp + 0x190]
14213b1b4  movaps   xmm8, xmmword ptr [rsp + 0x1a0]
14213b1bd  movaps   xmm7, xmmword ptr [rsp + 0x1b0]
14213b1c5  mov      r15, qword ptr [rsp + 0x1d0]
14213b1cd  mov      r12, qword ptr [rsp + 0x1e0]
### FUNC 0x14213b1d5 0x14213b213 len=62
14213b1d5  mov      rcx, qword ptr [rsp + 0x60]
14213b1da  call     0x142cadf00
14213b1df  movaps   xmm15, xmmword ptr [rsp + 0x130]
14213b1e8  movaps   xmm14, xmmword ptr [rsp + 0x140]
14213b1f1  movaps   xmm13, xmmword ptr [rsp + 0x150]
14213b1fa  movaps   xmm12, xmmword ptr [rsp + 0x160]
14213b203  movaps   xmm6, xmmword ptr [rsp + 0x1c0]
14213b20b  mov      r13, qword ptr [rsp + 0x1d8]
### FUNC 0x14213b213 0x14213b21b len=8
14213b213  mov      rsi, qword ptr [rsp + 0x228]
### FUNC 0x14213b21b 0x14213b234 len=25
14213b21b  mov      rcx, qword ptr [rbp + 0x20]
14213b21f  xor      rcx, rsp
14213b222  call     0x1426c3d40
14213b227  add      rsp, 0x1e8
14213b22e  pop      r14
14213b230  pop      rdi
14213b231  pop      rbx
14213b232  pop      rbp
14213b233  ret      
### FUNC 0x14213b240 0x14213b2ad len=109
14213b240  push     rbx
14213b242  push     rdi
14213b243  sub      rsp, 0xe8
14213b24a  mov      rax, qword ptr [rip + 0x198acef]
14213b251  xor      rax, rsp
14213b254  mov      qword ptr [rsp + 0xa0], rax
14213b25c  cmp      dword ptr [rcx + 0xb8], 0
14213b263  mov      rbx, rdx
14213b266  mov      rdi, rcx
14213b269  jne      0x14213b28e
14213b26b  cmp      dword ptr [rcx + 0xd0], 0
14213b272  jne      0x14213b28e
14213b274  movaps   xmm0, xmmword ptr [rip + 0x1151ac5]
14213b27b  movups   xmmword ptr [rdx], xmm0
14213b27e  movaps   xmm1, xmmword ptr [rip + 0x1151abb]
14213b285  movups   xmmword ptr [rdx + 0x10], xmm1
14213b289  jmp      0x14213b54e
14213b28e  movdqa   xmm0, xmmword ptr [rip + 0xf6984a]
14213b296  movdqa   xmm1, xmmword ptr [rip + 0xf69852]
14213b29e  movdqa   xmm5, xmmword ptr [rip + 0xf6994a]
14213b2a6  movups   xmmword ptr [rdx], xmm0
14213b2a9  movups   xmmword ptr [rdx + 0x10], xmm1
### FUNC 0x14213b2ad 0x14213b2bd len=16
14213b2ad  mov      qword ptr [rsp + 0x110], rbp
14213b2b5  mov      qword ptr [rsp + 0x118], rsi
### FUNC 0x14213b2bd 0x14213b2dc len=31
14213b2bd  mov      qword ptr [rsp + 0xe0], r14
14213b2c5  movaps   xmmword ptr [rsp + 0xd0], xmm6
14213b2cd  movdqa   xmm6, xmmword ptr [rip + 0xfd5a7b]
14213b2d5  xorps    xmm6, xmmword ptr [r8]
14213b2d9  movaps   xmm2, xmm6
### FUNC 0x14213b2dc 0x14213b428 len=332
14213b2dc  movaps   xmmword ptr [rsp + 0xc0], xmm7
14213b2e4  movups   xmm7, xmmword ptr [r8 + 0x20]
14213b2e9  movaps   xmm4, xmm6
14213b2ec  shufps   xmm2, xmm6, 0xc9
14213b2f0  movaps   xmm3, xmm6
14213b2f3  addps    xmm3, xmm6
14213b2f6  shufps   xmm4, xmm6, 0xff
14213b2fa  movaps   xmm0, xmm2
14213b2fd  movaps   xmmword ptr [rsp + 0xb0], xmm8
14213b306  mulps    xmm0, xmm7
14213b309  movaps   xmm1, xmm7
14213b30c  shufps   xmm1, xmm7, 0xc9
14213b310  mulps    xmm1, xmm6
14213b313  subps    xmm1, xmm0
14213b316  movaps   xmm0, xmm4
14213b319  mulps    xmm0, xmm7
14213b31c  shufps   xmm1, xmm1, 0xc9
14213b320  addps    xmm1, xmm0
14213b323  movaps   xmm8, xmm1
14213b327  shufps   xmm8, xmm1, 0xc9
14213b32c  mulps    xmm1, xmm2
14213b32f  movaps   xmm2, xmm6
14213b332  mulps    xmm2, xmm3
14213b335  mulps    xmm8, xmm6
14213b339  shufps   xmm6, xmm6, 0xd0
14213b33d  movaps   xmm0, xmm2
14213b340  shufps   xmm0, xmm2, 0xc1
14213b344  andps    xmm0, xmmword ptr [rip + 0xf697f5]
14213b34b  subps    xmm8, xmm1
14213b34f  movaps   xmm1, xmmword ptr [rip + 0xf2f9ca]
14213b356  subps    xmm5, xmm0
14213b359  movaps   xmm0, xmm3
14213b35c  shufps   xmm2, xmm2, 0xda
14213b360  andps    xmm2, xmmword ptr [rip + 0xf697d9]
14213b367  shufps   xmm0, xmm3, 0xe6
14213b36b  mulps    xmm6, xmm0
14213b36e  subps    xmm5, xmm2
14213b371  shufps   xmm3, xmm3, 0xc9
14213b375  mulps    xmm3, xmm4
14213b378  shufps   xmm8, xmm8, 0xc9
14213b37d  addps    xmm8, xmm8
14213b381  movaps   xmm2, xmm5
14213b384  movaps   xmm4, xmm3
14213b387  addps    xmm4, xmm6
14213b38a  subps    xmm6, xmm3
14213b38d  movaps   xmm3, xmm5
14213b390  addps    xmm8, xmm7
14213b394  movaps   xmm0, xmm4
14213b397  shufps   xmm0, xmm6, 0x49
14213b39b  xorps    xmm8, xmmword ptr [rip + 0xe463fd]
14213b3a3  shufps   xmm0, xmm0, 0x78
14213b3a7  shufps   xmm3, xmm0, 0x4c
14213b3ab  shufps   xmm2, xmm0, 0xed
14213b3af  movaps   xmm0, xmm1
14213b3b2  shufps   xmm0, xmm1, 0
14213b3b6  shufps   xmm4, xmm6, 0xa0
14213b3ba  shufps   xmm4, xmm4, 0x88
14213b3be  shufps   xmm3, xmm3, 0x78
14213b3c2  mulps    xmm3, xmm0
14213b3c5  movaps   xmm0, xmm1
14213b3c8  shufps   xmm0, xmm1, 0x55
14213b3cc  shufps   xmm1, xmm1, 0xaa
14213b3d0  shufps   xmm2, xmm2, 0x72
14213b3d4  shufps   xmm4, xmm5, 0xe4
14213b3d8  mulps    xmm4, xmm1
14213b3db  mulps    xmm2, xmm0
14213b3de  movaps   xmmword ptr [rsp + 0x60], xmm3
14213b3e3  movaps   xmmword ptr [rsp + 0x80], xmm4
14213b3eb  movaps   xmmword ptr [rsp + 0x70], xmm2
14213b3f0  movdqa   xmm6, xmmword ptr [rip + 0xe6aef8]
14213b3f8  xor      esi, esi
14213b3fa  mov      r14d, esi
14213b3fd  movaps   xmm7, xmmword ptr [rsp + 0xc0]
14213b405  divps    xmm6, xmmword ptr [r8 + 0x10]
14213b40a  movaps   xmmword ptr [rsp + 0x90], xmm8
14213b413  movaps   xmm8, xmmword ptr [rsp + 0xb0]
14213b41c  cmp      dword ptr [rcx + 0xc0], esi
14213b422  jle      0x14213b4a9
### FUNC 0x14213b428 0x14213b4b9 len=145
14213b428  mov      ebp, esi
14213b42a  nop      word ptr [rax + rax]
14213b430  mov      rdx, qword ptr [rdi + 0xb0]
14213b437  cmp      dword ptr [rdx + rbp + 0xa0], r14d
14213b43f  jne      0x14213b496
14213b441  mov      rdx, qword ptr [rdx + rbp + 0x50]
14213b446  lea      rcx, [rsp + 0x20]
14213b44b  call     0x142cb96d0
14213b450  lea      r8, [rsp + 0x40]
14213b455  lea      rdx, [rsp + 0x60]
14213b45a  lea      rcx, [rsp + 0x20]
14213b45f  movups   xmm0, xmmword ptr [rax]
14213b462  movaps   xmmword ptr [rsp + 0x40], xmm0
14213b467  movups   xmm1, xmmword ptr [rax + 0x10]
14213b46b  movaps   xmmword ptr [rsp + 0x50], xmm1
14213b470  call     0x142697ac0
14213b475  movups   xmm0, xmmword ptr [rbx]
14213b478  movups   xmm1, xmmword ptr [rax]
14213b47b  movups   xmm2, xmmword ptr [rax + 0x10]
14213b47f  mulps    xmm1, xmm6
14213b482  mulps    xmm2, xmm6
14213b485  minps    xmm0, xmm1
14213b488  movups   xmmword ptr [rbx], xmm0
14213b48b  movups   xmm0, xmmword ptr [rbx + 0x10]
14213b48f  maxps    xmm0, xmm2
14213b492  movups   xmmword ptr [rbx + 0x10], xmm0
14213b496  inc      r14d
14213b499  add      rbp, 0xb0
14213b4a0  cmp      r14d, dword ptr [rdi + 0xc0]
14213b4a7  jl       0x14213b430
14213b4a9  mov      r14, qword ptr [rsp + 0xe0]
14213b4b1  cmp      dword ptr [rdi + 0xd8], esi
14213b4b7  jle      0x14213b536
### FUNC 0x14213b4b9 0x14213b54e len=149
14213b4b9  mov      rbp, rsi
14213b4bc  nop      dword ptr [rax]
14213b4c0  mov      rdx, qword ptr [rdi + 0xc8]
14213b4c7  cmp      dword ptr [rdx + rbp + 0xa8], esi
14213b4ce  jne      0x14213b525
14213b4d0  mov      rdx, qword ptr [rdx + rbp + 0x2c]
14213b4d5  lea      rcx, [rsp + 0x20]
14213b4da  call     0x142cb3b70
14213b4df  lea      r8, [rsp + 0x40]
14213b4e4  lea      rdx, [rsp + 0x60]
14213b4e9  lea      rcx, [rsp + 0x20]
14213b4ee  movups   xmm0, xmmword ptr [rax]
14213b4f1  movaps   xmmword ptr [rsp + 0x40], xmm0
14213b4f6  movups   xmm1, xmmword ptr [rax + 0x10]
14213b4fa  movaps   xmmword ptr [rsp + 0x50], xmm1
14213b4ff  call     0x142697ac0
14213b504  movups   xmm0, xmmword ptr [rbx]
14213b507  movups   xmm1, xmmword ptr [rax]
14213b50a  movups   xmm2, xmmword ptr [rax + 0x10]
14213b50e  mulps    xmm1, xmm6
14213b511  mulps    xmm2, xmm6
14213b514  minps    xmm0, xmm1
14213b517  movups   xmmword ptr [rbx], xmm0
14213b51a  movups   xmm0, xmmword ptr [rbx + 0x10]
14213b51e  maxps    xmm0, xmm2
14213b521  movups   xmmword ptr [rbx + 0x10], xmm0
14213b525  inc      esi
14213b527  add      rbp, 0xb0
14213b52e  cmp      esi, dword ptr [rdi + 0xd8]
14213b534  jl       0x14213b4c0
14213b536  movaps   xmm6, xmmword ptr [rsp + 0xd0]
14213b53e  mov      rsi, qword ptr [rsp + 0x118]
14213b546  mov      rbp, qword ptr [rsp + 0x110]
### FUNC 0x14213b54e 0x14213b56b len=29
14213b54e  mov      rax, rbx
14213b551  mov      rcx, qword ptr [rsp + 0xa0]
14213b559  xor      rcx, rsp
14213b55c  call     0x1426c3d40
14213b561  add      rsp, 0xe8
14213b568  pop      rdi
14213b569  pop      rbx
14213b56a  ret      
### FUNC 0x14213b590 0x14213b5e6 len=86
14213b590  mov      qword ptr [rsp + 0x20], rbp
14213b595  push     r12
14213b597  push     r14
14213b599  push     r15
14213b59b  sub      rsp, 0x40
14213b59f  cmp      dword ptr [rcx + 0xb8], 0
14213b5a6  mov      r12, r9
14213b5a9  mov      r14, r8
14213b5ac  mov      r15, rdx
14213b5af  mov      rbp, rcx
14213b5b2  jne      0x14213b5c6
14213b5b4  xor      al, al
14213b5b6  mov      rbp, qword ptr [rsp + 0x78]
14213b5bb  add      rsp, 0x40
14213b5bf  pop      r15
14213b5c1  pop      r14
14213b5c3  pop      r12
14213b5c5  ret      
14213b5c6  mov      qword ptr [rsp + 0x60], rbx
14213b5cb  xor      ebx, ebx
14213b5cd  movaps   xmmword ptr [rsp + 0x30], xmm6
14213b5d2  movss    xmm6, dword ptr [rip + 0xe48efe]
14213b5da  cmp      dword ptr [rcx + 0xc0], ebx
14213b5e0  jle      0x14213b67b
### FUNC 0x14213b5e6 0x14213b67b len=149
14213b5e6  mov      qword ptr [rsp + 0x68], rsi
14213b5eb  mov      qword ptr [rsp + 0x70], rdi
14213b5f0  mov      edi, ebx
14213b5f2  nop      dword ptr [rax]
14213b5f6  nop      word ptr [rax + rax]
14213b600  mov      rsi, qword ptr [rbp + 0xb0]
14213b607  cmp      dword ptr [rdi + rsi + 0xa0], ebx
14213b60e  jne      0x14213b660
14213b610  movups   xmm0, xmmword ptr [r12]
14213b615  lea      rdx, [rsp + 0x20]
14213b61a  mov      rcx, qword ptr [rdi + rsi + 0x50]
14213b61f  movaps   xmmword ptr [rsp + 0x20], xmm0
14213b624  call     0x142cb9a50
14213b629  movaps   xmm2, xmm0
14213b62c  subps    xmm2, xmmword ptr [r12]
14213b631  mulps    xmm2, xmm2
14213b634  movaps   xmm3, xmm2
14213b637  movaps   xmm1, xmm2
14213b63a  shufps   xmm3, xmm2, 0x55
14213b63e  shufps   xmm1, xmm2, 0
14213b642  addps    xmm3, xmm1
14213b645  shufps   xmm2, xmm2, 0xaa
14213b649  addps    xmm3, xmm2
14213b64c  comiss   xmm3, xmm6
14213b64f  jae      0x14213b660
14213b651  movups   xmmword ptr [r15], xmm0
14213b655  movaps   xmm6, xmm3
14213b658  mov      rax, qword ptr [rdi + rsi + 0x50]
14213b65d  mov      qword ptr [r14], rax
14213b660  inc      ebx
14213b662  add      rdi, 0xb0
14213b669  cmp      ebx, dword ptr [rbp + 0xc0]
14213b66f  jl       0x14213b600
14213b671  mov      rdi, qword ptr [rsp + 0x70]
14213b676  mov      rsi, qword ptr [rsp + 0x68]
### FUNC 0x14213b67b 0x14213b697 len=28
14213b67b  movaps   xmm6, xmmword ptr [rsp + 0x30]
14213b680  mov      al, 1
14213b682  mov      rbx, qword ptr [rsp + 0x60]
14213b687  mov      rbp, qword ptr [rsp + 0x78]
14213b68c  add      rsp, 0x40
14213b690  pop      r15
14213b692  pop      r14
14213b694  pop      r12
14213b696  ret      
### FUNC 0x14213b6a0 0x14213b6f6 len=86
14213b6a0  mov      qword ptr [rsp + 0x20], rbp
14213b6a5  push     r12
14213b6a7  push     r14
14213b6a9  push     r15
14213b6ab  sub      rsp, 0x40
14213b6af  cmp      dword ptr [rcx + 0xd0], 0
14213b6b6  mov      r12, r9
14213b6b9  mov      r14, r8
14213b6bc  mov      rbp, rdx
14213b6bf  mov      r15, rcx
14213b6c2  jne      0x14213b6d6
14213b6c4  xor      al, al
14213b6c6  mov      rbp, qword ptr [rsp + 0x78]
14213b6cb  add      rsp, 0x40
14213b6cf  pop      r15
14213b6d1  pop      r14
14213b6d3  pop      r12
14213b6d5  ret      
14213b6d6  mov      qword ptr [rsp + 0x70], rdi
14213b6db  xor      edi, edi
14213b6dd  movaps   xmmword ptr [rsp + 0x30], xmm6
14213b6e2  movss    xmm6, dword ptr [rip + 0xe48dee]
14213b6ea  cmp      dword ptr [rcx + 0xd8], edi
14213b6f0  jle      0x14213b7bc
### FUNC 0x14213b6f6 0x14213b7bc len=198
14213b6f6  mov      qword ptr [rsp + 0x60], rbx
14213b6fb  mov      qword ptr [rsp + 0x68], rsi
14213b700  mov      esi, edi
14213b702  nop      dword ptr [rax]
14213b706  nop      word ptr [rax + rax]
14213b710  mov      rcx, qword ptr [r15 + 0xc8]
14213b717  cmp      dword ptr [rsi + rcx + 0xa8], edi
14213b71e  jne      0x14213b79c
14213b720  mov      rcx, qword ptr [rsi + rcx + 0x2c]
14213b725  call     0x142cb3e80
14213b72a  mov      rbx, rax
14213b72d  shr      rax, 0x30
14213b731  cmp      eax, 0xffff
14213b736  jne      0x14213b749
14213b738  cmp      ebx, -1
14213b73b  jne      0x14213b749
14213b73d  mov      rax, rbx
14213b740  shr      rax, 0x20
14213b744  test     ax, ax
14213b747  je       0x14213b79c
14213b749  movups   xmm0, xmmword ptr [r12]
14213b74e  lea      rdx, [rsp + 0x20]
14213b753  mov      rcx, rbx
14213b756  movaps   xmmword ptr [rsp + 0x20], xmm0
14213b75b  call     0x142cb9a50
14213b760  movaps   xmm2, xmm0
14213b763  subps    xmm2, xmmword ptr [r12]
14213b768  mulps    xmm2, xmm2
14213b76b  movaps   xmm3, xmm2
14213b76e  movaps   xmm1, xmm2
14213b771  shufps   xmm3, xmm2, 0x55
14213b775  shufps   xmm1, xmm2, 0
14213b779  addps    xmm3, xmm1
14213b77c  shufps   xmm2, xmm2, 0xaa
14213b780  addps    xmm3, xmm2
14213b783  comiss   xmm3, xmm6
14213b786  jae      0x14213b792
14213b788  movups   xmmword ptr [rbp], xmm0
14213b78c  movaps   xmm6, xmm3
14213b78f  mov      qword ptr [r14], rbx
14213b792  mov      rcx, rbx
14213b795  call     0x142cb46b0
14213b79a  jmp      0x14213b72a
14213b79c  inc      edi
14213b79e  add      rsi, 0xb0
14213b7a5  cmp      edi, dword ptr [r15 + 0xd8]
14213b7ac  jl       0x14213b710
14213b7b2  mov      rsi, qword ptr [rsp + 0x68]
14213b7b7  mov      rbx, qword ptr [rsp + 0x60]
### FUNC 0x14213b7bc 0x14213b7d8 len=28
14213b7bc  movaps   xmm6, xmmword ptr [rsp + 0x30]
14213b7c1  mov      al, 1
14213b7c3  mov      rdi, qword ptr [rsp + 0x70]
14213b7c8  mov      rbp, qword ptr [rsp + 0x78]
14213b7cd  add      rsp, 0x40
14213b7d1  pop      r15
14213b7d3  pop      r14
14213b7d5  pop      r12
14213b7d7  ret      
### FUNC 0x14213b7e0 0x14213b888 len=168
14213b7e0  mov      qword ptr [rsp + 8], rbx
14213b7e5  mov      qword ptr [rsp + 0x10], rsi
14213b7ea  push     rdi
14213b7eb  sub      rsp, 0x20
14213b7ef  movaps   xmm0, xmmword ptr [rip + 0x115156a]
14213b7f6  mov      rsi, rcx
14213b7f9  movups   xmmword ptr [rdx], xmm0
14213b7fc  mov      rcx, r8
14213b7ff  xorps    xmm0, xmm0
14213b802  mov      rbx, r8
14213b805  movups   xmmword ptr [rdx + 0x10], xmm0
14213b809  mov      rdi, rdx
14213b80c  call     0x142cba920
14213b811  test     al, al
14213b813  je       0x14213b875
14213b815  mov      rcx, rbx
14213b818  call     0x142cba7a0
14213b81d  cmp      dword ptr [rax + 0x1c], -1
14213b821  movsxd   rcx, dword ptr [rax + 0x18]
14213b825  je       0x14213b840
14213b827  mov      rcx, qword ptr [rsi + 0xa0]
14213b82e  call     0x142cb4770
14213b833  movups   xmmword ptr [rdi + 0x10], xmm0
14213b837  mov      rcx, qword ptr [rsi + 0xa0]
14213b83e  jmp      0x14213b86d
14213b840  cmp      ecx, -1
14213b843  je       0x14213b875
14213b845  imul     rbx, rcx, 0xb0
14213b84c  mov      rcx, qword ptr [rsi + 0xc8]
14213b853  mov      rcx, qword ptr [rcx + rbx + 0x2c]
14213b858  call     0x142cb4770
14213b85d  movups   xmmword ptr [rdi + 0x10], xmm0
14213b861  mov      rcx, qword ptr [rsi + 0xc8]
14213b868  mov      rcx, qword ptr [rcx + rbx + 0x2c]
14213b86d  call     0x142cb48a0
14213b872  movups   xmmword ptr [rdi], xmm0
14213b875  mov      rbx, qword ptr [rsp + 0x30]
14213b87a  mov      rax, rdi
14213b87d  mov      rsi, qword ptr [rsp + 0x38]
14213b882  add      rsp, 0x20
14213b886  pop      rdi
14213b887  ret      
### FUNC 0x14213b890 0x14213b8bd len=45
14213b890  push     r13
14213b892  push     r14
14213b894  push     r15
14213b896  sub      rsp, 0x80
14213b89d  cmp      dword ptr [rcx + 0x220], 0
14213b8a4  mov      r13, r8
14213b8a7  mov      r14, rdx
14213b8aa  mov      r15, rcx
14213b8ad  je       0x14213bb91
14213b8b3  mov      rcx, qword ptr [rcx + 0xa0]
14213b8ba  mov      rax, rcx
### FUNC 0x14213b8bd 0x14213b995 len=216
14213b8bd  mov      qword ptr [rsp + 0xa8], rbp
14213b8c5  shr      rax, 0x30
14213b8c9  cmp      eax, 0xffff
14213b8ce  jne      0x14213b8e2
14213b8d0  cmp      ecx, -1
14213b8d3  jne      0x14213b8e2
14213b8d5  shr      rcx, 0x20
14213b8d9  test     cx, cx
14213b8dc  je       0x14213b986
14213b8e2  mov      rcx, qword ptr [r15 + 0xa0]
14213b8e9  call     0x142cb4770
14213b8ee  movups   xmmword ptr [r14 + 0x20], xmm0
14213b8f3  mov      rcx, qword ptr [r15 + 0xa0]
14213b8fa  call     0x142cb48a0
14213b8ff  movups   xmmword ptr [r14], xmm0
14213b903  movaps   xmm2, xmm0
14213b906  movaps   xmm1, xmmword ptr [rip + 0x1151463]
14213b90d  movaps   xmm3, xmm0
14213b910  movups   xmmword ptr [r14 + 0x10], xmm1
14213b915  movups   xmm4, xmmword ptr [r15 + 0x200]
14213b91d  mulps    xmm4, xmmword ptr [rip + 0x115144c]
14213b924  shufps   xmm2, xmm0, 0xd2
14213b928  shufps   xmm3, xmm3, 0xc9
14213b92c  movaps   xmm1, xmm4
14213b92f  movaps   xmm0, xmm4
14213b932  shufps   xmm0, xmm4, 0xc9
14213b936  mulps    xmm0, xmm2
14213b939  shufps   xmm1, xmm4, 0xd2
14213b93d  mulps    xmm1, xmm3
14213b940  subps    xmm1, xmm0
14213b943  movss    xmm0, dword ptr [r14 + 0xc]
14213b949  shufps   xmm0, xmm0, 0
14213b94d  mulps    xmm0, xmm4
14213b950  addps    xmm1, xmm0
14213b953  movaps   xmm0, xmm1
14213b956  shufps   xmm0, xmm1, 0xd2
14213b95a  mulps    xmm0, xmm3
14213b95d  shufps   xmm1, xmm1, 0xc9
14213b961  mulps    xmm1, xmm2
14213b964  subps    xmm0, xmm1
14213b967  mulps    xmm0, xmmword ptr [rip + 0x1151412]
14213b96e  addps    xmm0, xmm4
14213b971  addps    xmm0, xmmword ptr [r14 + 0x20]
14213b976  movups   xmmword ptr [r13], xmm0
14213b97b  mov      eax, dword ptr [r15 + 0x210]
14213b982  mov      dword ptr [r13 + 0x10], eax
14213b986  xor      ebp, ebp
14213b988  cmp      dword ptr [r15 + 0xd8], ebp
14213b98f  jle      0x14213bb89
### FUNC 0x14213b995 0x14213bb89 len=500
14213b995  mov      qword ptr [rsp + 0xa0], rbx
14213b99d  mov      ebx, ebp
14213b99f  mov      qword ptr [rsp + 0x78], rdi
14213b9a4  movaps   xmmword ptr [rsp + 0x40], xmm8
14213b9aa  movss    xmm8, dword ptr [rip + 0xe3f131]
14213b9b3  movaps   xmmword ptr [rsp + 0x30], xmm9
14213b9b9  movss    xmm9, dword ptr [rip + 0xe49752]
14213b9c2  mov      qword ptr [rsp + 0xb0], rsi
14213b9ca  mov      qword ptr [rsp + 0x70], r12
14213b9cf  movaps   xmmword ptr [rsp + 0x60], xmm6
14213b9d4  movaps   xmmword ptr [rsp + 0x50], xmm7
14213b9d9  nop      dword ptr [rax]
14213b9e0  mov      rdi, qword ptr [r15 + 0xc8]
14213b9e7  cmp      dword ptr [rbx + rdi + 0xa8], ebp
14213b9ee  jne      0x14213bb43
14213b9f4  cmp      byte ptr [rbx + rdi + 0xa4], 0
14213b9fc  je       0x14213bb43
14213ba02  movsxd   r12, dword ptr [rbx + rdi + 0xa0]
14213ba0a  lea      rsi, [r12 + r12*2]
14213ba0e  add      rsi, rsi
14213ba11  cmp      byte ptr [rbx + rdi + 0x24], 0
14213ba16  je       0x14213ba9d
14213ba1c  movss    xmm0, dword ptr [rbx + rdi + 0x20]
14213ba22  movaps   xmm7, xmm8
14213ba26  divss    xmm0, dword ptr [r15 + 0x30]
14213ba2c  subss    xmm7, xmm0
14213ba30  mulss    xmm7, xmm9
14213ba35  addss    xmm7, xmm0
14213ba39  movss    dword ptr [rsp + 0x20], xmm7
14213ba3f  movss    dword ptr [rsp + 0x24], xmm7
14213ba45  movss    dword ptr [rsp + 0x28], xmm7
14213ba4b  movss    dword ptr [rsp + 0x2c], xmm7
14213ba51  movaps   xmm0, xmmword ptr [rsp + 0x20]
14213ba56  movups   xmmword ptr [r14 + rsi*8 + 0x10], xmm0
14213ba5c  mov      rcx, qword ptr [rbx + rdi + 0x2c]
14213ba61  call     0x142cb4770
14213ba66  mov      rcx, qword ptr [rbx + rdi + 0x2c]
14213ba6b  movaps   xmm6, xmm0
14213ba6e  call     0x142cb3e00
14213ba73  subps    xmm6, xmm0
14213ba76  movaps   xmm1, xmm7
14213ba79  shufps   xmm1, xmm1, 0
14213ba7d  mulps    xmm6, xmm1
14213ba80  addps    xmm6, xmm0
14213ba83  movups   xmmword ptr [r14 + rsi*8 + 0x20], xmm6
14213ba89  mov      rcx, qword ptr [rbx + rdi + 0x2c]
14213ba8e  call     0x142cb48a0
14213ba93  movaps   xmm4, xmm0
14213ba96  movups   xmmword ptr [r14 + rsi*8], xmm0
14213ba9b  jmp      0x14213bacc
14213ba9d  mov      rcx, qword ptr [rbx + rdi + 0x2c]
14213baa2  call     0x142cb4770
14213baa7  movups   xmmword ptr [r14 + rsi*8 + 0x20], xmm0
14213baad  mov      rcx, qword ptr [rbx + rdi + 0x2c]
14213bab2  call     0x142cb48a0
14213bab7  movups   xmmword ptr [r14 + rsi*8], xmm0
14213babc  movaps   xmm4, xmm0
14213babf  movaps   xmm0, xmmword ptr [rip + 0x11512aa]
14213bac6  movups   xmmword ptr [r14 + rsi*8 + 0x10], xmm0
14213bacc  movups   xmm3, xmmword ptr [rbx + rdi + 0x70]
14213bad1  movaps   xmm2, xmm4
14213bad4  mulps    xmm3, xmmword ptr [r14 + rsi*8 + 0x10]
14213bada  shl      r12, 5
14213bade  shufps   xmm2, xmm4, 0xd2
14213bae2  shufps   xmm4, xmm4, 0xc9
14213bae6  movaps   xmm1, xmm3
14213bae9  movaps   xmm0, xmm3
14213baec  shufps   xmm0, xmm3, 0xc9
14213baf0  mulps    xmm0, xmm2
14213baf3  shufps   xmm1, xmm3, 0xd2
14213baf7  mulps    xmm1, xmm4
14213bafa  subps    xmm1, xmm0
14213bafd  movss    xmm0, dword ptr [r14 + rsi*8 + 0xc]
14213bb04  shufps   xmm0, xmm0, 0
14213bb08  mulps    xmm0, xmm3
14213bb0b  addps    xmm1, xmm0
14213bb0e  movaps   xmm0, xmm1
14213bb11  shufps   xmm0, xmm1, 0xd2
14213bb15  mulps    xmm0, xmm4
14213bb18  shufps   xmm1, xmm1, 0xc9
14213bb1c  mulps    xmm1, xmm2
14213bb1f  subps    xmm0, xmm1
14213bb22  mulps    xmm0, xmmword ptr [rip + 0x1151257]
14213bb29  addps    xmm0, xmm3
14213bb2c  addps    xmm0, xmmword ptr [r14 + rsi*8 + 0x20]
14213bb32  movups   xmmword ptr [r12 + r13], xmm0
14213bb37  mov      eax, dword ptr [rbx + rdi + 0x80]
14213bb3e  mov      dword ptr [r12 + r13 + 0x10], eax
14213bb43  inc      ebp
14213bb45  add      rbx, 0xb0
14213bb4c  cmp      ebp, dword ptr [r15 + 0xd8]
14213bb53  jl       0x14213b9e0
14213bb59  movaps   xmm9, xmmword ptr [rsp + 0x30]
14213bb5f  movaps   xmm8, xmmword ptr [rsp + 0x40]
14213bb65  movaps   xmm7, xmmword ptr [rsp + 0x50]
14213bb6a  movaps   xmm6, xmmword ptr [rsp + 0x60]
14213bb6f  mov      r12, qword ptr [rsp + 0x70]
14213bb74  mov      rdi, qword ptr [rsp + 0x78]
14213bb79  mov      rsi, qword ptr [rsp + 0xb0]
14213bb81  mov      rbx, qword ptr [rsp + 0xa0]
### FUNC 0x14213bb89 0x14213bb91 len=8
14213bb89  mov      rbp, qword ptr [rsp + 0xa8]
### FUNC 0x14213bb91 0x14213bb9f len=14
14213bb91  add      rsp, 0x80
14213bb98  pop      r15
14213bb9a  pop      r14
14213bb9c  pop      r13
14213bb9e  ret      
### FUNC 0x14213bbc0 0x14213bbe0 len=32
14213bbc0  mov      rax, rsp
14213bbc3  push     rbp
14213bbc4  push     rsi
14213bbc5  lea      rbp, [rax - 0x5f]
14213bbc9  sub      rsp, 0xc8
14213bbd0  cmp      dword ptr [rip + 0x2012885], 2
14213bbd7  mov      rsi, rcx
14213bbda  je       0x14213bf2e
### FUNC 0x14213bbe0 0x14213bbe6 len=6
14213bbe0  mov      qword ptr [rax - 0x20], r12
14213bbe4  xor      dl, dl
### FUNC 0x14213bbe6 0x14213bf09 len=803
14213bbe6  mov      qword ptr [rax - 0x30], r14
14213bbea  xor      r12b, r12b
14213bbed  mov      qword ptr [rax + 8], rbx
14213bbf1  xor      r14d, r14d
14213bbf4  mov      qword ptr [rax - 0x18], rdi
14213bbf8  add      rcx, 0x22a
14213bbff  mov      qword ptr [rax - 0x28], r13
14213bc03  mov      qword ptr [rax - 0x38], r15
14213bc07  mov      byte ptr [rbp + 0x6f], dl
14213bc0a  cmp      byte ptr [rsi + 0x78], dl
14213bc0d  jne      0x14213bc19
14213bc0f  cmp      byte ptr [rcx], dl
14213bc11  je       0x14213bda1
14213bc17  jmp      0x14213bc1d
14213bc19  cmp      byte ptr [rcx], dl
14213bc1b  je       0x14213bc29
14213bc1d  cmp      byte ptr [rsi + 0x22b], dl
14213bc23  jne      0x14213bc29
14213bc25  xor      al, al
14213bc27  jmp      0x14213bc2b
14213bc29  mov      al, 1
14213bc2b  movzx    r12d, al
14213bc2f  mov      byte ptr [rbp + 0x77], al
14213bc32  xor      r12b, 1
14213bc36  mov      r15d, r14d
14213bc39  mov      byte ptr [rbp + 0x7f], r12b
14213bc3d  cmp      dword ptr [rsi + 0xc0], r14d
14213bc44  jle      0x14213bd9e
14213bc4a  mov      rbx, r14
14213bc4d  movzx    r14d, al
14213bc51  mov      rdi, qword ptr [rsi + 0xb0]
14213bc58  cmp      dword ptr [rdi + rbx + 0xa0], r15d
14213bc60  jne      0x14213bd6d
14213bc66  cmp      byte ptr [rdi + rbx + 0x58], 1
14213bc6b  je       0x14213bd6d
14213bc71  cmp      byte ptr [rdi + rbx + 0x59], 0
14213bc76  je       0x14213bd6d
14213bc7c  mov      rcx, qword ptr [rdi + rbx + 0x70]
14213bc81  lea      r13, [rdi + rbx]
14213bc85  mov      byte ptr [rdi + rbx + 0x59], 0
14213bc8a  call     0x141fd3b20
14213bc8f  cmp      eax, 0xa
14213bc92  jne      0x14213bd74
14213bc98  mov      rcx, qword ptr [rdi + rbx + 0x70]
14213bc9d  call     0x141fd3a90
14213bca2  mov      r12, rax
14213bca5  test     rax, rax
14213bca8  je       0x14213bd74
14213bcae  mov      rcx, qword ptr [rax]
14213bcb1  mov      rdx, qword ptr [rcx + 0x28]
14213bcb5  mov      rcx, rax
14213bcb8  call     rdx
14213bcba  lea      rdx, [rip + 0x1e148ff]
14213bcc1  mov      rcx, rax
14213bcc4  call     0x1421ce150
14213bcc9  test     al, al
14213bccb  je       0x14213bd74
14213bcd1  lea      rcx, [rbp - 0x49]
14213bcd5  call     0x142970770
14213bcda  mov      rdx, qword ptr [r12 + 8]
14213bcdf  lea      rcx, [rbp - 0x49]
14213bce3  call     0x141b53a90
14213bce8  movss    xmm0, dword ptr [rdi + rbx + 0x78]
14213bcee  lea      rax, [rbp - 0x49]
14213bcf2  movss    xmm1, dword ptr [rdi + rbx + 0x7c]
14213bcf8  lea      r9, [r13 + 0x60]
14213bcfc  movss    dword ptr [rbp - 9], xmm0
14213bd01  lea      r8, [rbp - 0x19]
14213bd05  movss    xmm0, dword ptr [rdi + rbx + 0x80]
14213bd0e  mov      edx, r15d
14213bd11  movss    dword ptr [rbp + 0x17], xmm0
14213bd16  mov      rcx, rsi
14213bd19  movss    xmm0, dword ptr [rdi + rbx + 0x88]
14213bd22  movss    dword ptr [rbp + 0xb], xmm0
14213bd27  movss    xmm0, dword ptr [rdi + rbx + 0x8c]
14213bd30  movss    dword ptr [rbp - 5], xmm1
14213bd35  movss    xmm1, dword ptr [rdi + rbx + 0x84]
14213bd3e  movss    dword ptr [rbp + 0x1b], xmm0
14213bd43  movss    dword ptr [rbp + 7], xmm1
14213bd48  mov      qword ptr [rbp - 0x19], rax
14213bd4c  mov      qword ptr [rbp - 1], 0
14213bd54  mov      qword ptr [rbp + 0xf], 0
14213bd5c  mov      byte ptr [rsp + 0x20], r14b
14213bd61  call     0x14213a510
14213bd66  mov      dl, 1
14213bd68  mov      byte ptr [rbp + 0x6f], dl
14213bd6b  jmp      0x14213bd78
14213bd6d  mov      byte ptr [rdi + rbx + 0x59], 0
14213bd72  jmp      0x14213bd78
14213bd74  movzx    edx, byte ptr [rbp + 0x6f]
14213bd78  inc      r15d
14213bd7b  add      rbx, 0xb0
14213bd82  cmp      r15d, dword ptr [rsi + 0xc0]
14213bd89  jl       0x14213bc51
14213bd8f  movzx    r12d, byte ptr [rbp + 0x7f]
14213bd94  lea      rcx, [rsi + 0x22a]
14213bd9b  xor      r14d, r14d
14213bd9e  mov      byte ptr [rcx], 0
14213bda1  cmp      dword ptr [rsi + 0xd8], 0
14213bda8  jle      0x14213bedd
14213bdae  mov      rbx, r14
14213bdb1  mov      rdi, qword ptr [rsi + 0xc8]
14213bdb8  cmp      dword ptr [rbx + rdi + 0xa8], r14d
14213bdc0  jne      0x14213bebb
14213bdc6  cmp      byte ptr [rbx + rdi + 0x34], 1
14213bdcb  je       0x14213bebb
14213bdd1  cmp      byte ptr [rbx + rdi + 0x35], 0
14213bdd6  je       0x14213bebb
14213bddc  mov      rcx, qword ptr [rbx + rdi + 0x50]
14213bde1  lea      r13, [rbx + rdi]
14213bde5  mov      byte ptr [rbx + rdi + 0x35], 0
14213bdea  call     0x141fd3b20
14213bdef  cmp      eax, 0xa
14213bdf2  jne      0x14213bec2
14213bdf8  mov      rcx, qword ptr [rbx + rdi + 0x50]
14213bdfd  call     0x141fd3a90
14213be02  mov      r15, rax
14213be05  test     rax, rax
14213be08  je       0x14213bec2
14213be0e  mov      rcx, qword ptr [rax]
14213be11  mov      rdx, qword ptr [rcx + 0x28]
14213be15  mov      rcx, rax
14213be18  call     rdx
14213be1a  lea      rdx, [rip + 0x1e1479f]
14213be21  mov      rcx, rax
14213be24  call     0x1421ce150
14213be29  test     al, al
14213be2b  je       0x14213bec2
14213be31  lea      rcx, [rbp - 0x49]
14213be35  call     0x142970770
14213be3a  mov      rdx, qword ptr [r15 + 8]
14213be3e  lea      rcx, [rbp - 0x49]
14213be42  call     0x141b53a90
14213be47  movss    xmm0, dword ptr [rbx + rdi + 0x58]
14213be4d  lea      rax, [rbp - 0x49]
14213be51  movss    xmm1, dword ptr [rbx + rdi + 0x5c]
14213be57  lea      r9, [r13 + 0x40]
14213be5b  movss    dword ptr [rbp - 9], xmm0
14213be60  lea      r8, [rbp - 0x19]
14213be64  movss    xmm0, dword ptr [rbx + rdi + 0x60]
14213be6a  mov      edx, r14d
14213be6d  movss    dword ptr [rbp + 0x17], xmm0
14213be72  mov      rcx, rsi
14213be75  movss    xmm0, dword ptr [rbx + rdi + 0x68]
14213be7b  movss    dword ptr [rbp + 0xb], xmm0
14213be80  movss    xmm0, dword ptr [rbx + rdi + 0x6c]
14213be86  movss    dword ptr [rbp - 5], xmm1
14213be8b  movss    xmm1, dword ptr [rbx + rdi + 0x64]
14213be91  movss    dword ptr [rbp + 0x1b], xmm0
14213be96  movss    dword ptr [rbp + 7], xmm1
14213be9b  mov      qword ptr [rbp - 0x19], rax
14213be9f  mov      qword ptr [rbp - 1], 0
14213bea7  mov      qword ptr [rbp + 0xf], 0
14213beaf  call     0x14213acf0
14213beb4  mov      dl, 1
14213beb6  mov      byte ptr [rbp + 0x6f], dl
14213beb9  jmp      0x14213bec6
14213bebb  mov      byte ptr [rbx + rdi + 0x35], 0
14213bec0  jmp      0x14213bec6
14213bec2  movzx    edx, byte ptr [rbp + 0x6f]
14213bec6  inc      r14d
14213bec9  add      rbx, 0xb0
14213bed0  cmp      r14d, dword ptr [rsi + 0xd8]
14213bed7  jl       0x14213bdb1
14213bedd  mov      r15, qword ptr [rsp + 0xa0]
14213bee5  mov      r14, qword ptr [rsp + 0xa8]
14213beed  mov      r13, qword ptr [rsp + 0xb0]
14213bef5  mov      rdi, qword ptr [rsp + 0xc0]
14213befd  mov      rbx, qword ptr [rsp + 0xe0]
14213bf05  test     dl, dl
14213bf07  je       0x14213bf26
### FUNC 0x14213bf09 0x14213bf2e len=37
14213bf09  mov      rcx, qword ptr [rsi + 0x80]
14213bf10  call     0x142047dd0
14213bf15  test     r12b, r12b
14213bf18  je       0x14213bf26
14213bf1a  mov      rcx, qword ptr [rsi + 0x80]
14213bf21  call     0x142047c30
14213bf26  mov      r12, qword ptr [rsp + 0xb8]
### FUNC 0x14213bf2e 0x14213bf38 len=10
14213bf2e  add      rsp, 0xc8
14213bf35  pop      rsi
14213bf36  pop      rbp
14213bf37  ret      
### FUNC 0x14213bf40 0x14213bf5a len=26
14213bf40  mov      qword ptr [rsp + 0x10], rsi
14213bf45  push     rdi
14213bf46  sub      rsp, 0x30
14213bf4a  mov      rdi, rcx
14213bf4d  mov      rsi, rdx
14213bf50  mov      ecx, dword ptr [rcx + 8]
14213bf53  cmp      dword ptr [rdi + 0xc], ecx
14213bf56  jne      0x14213bfb6
14213bf58  mov      eax, ecx
### FUNC 0x14213bf5a 0x14213bfb6 len=92
14213bf5a  mov      qword ptr [rsp + 0x40], rbx
14213bf5f  sar      eax, 1
14213bf61  lea      r8, [rip + 0xe3ea98]
14213bf68  add      ecx, eax
14213bf6a  mov      qword ptr [rsp + 0x20], r8
14213bf6f  mov      eax, 2
14213bf74  mov      edx, 0x10
14213bf79  cmp      ecx, eax
14213bf7b  cmovl    ecx, eax
14213bf7e  xor      r9d, r9d
14213bf81  mov      dword ptr [rdi + 8], ecx
14213bf84  lea      ecx, [rcx*4]
14213bf8b  call     0x142cadee0
14213bf90  movsxd   r8, dword ptr [rdi + 0xc]
14213bf94  mov      rcx, rax
14213bf97  mov      rdx, qword ptr [rdi]
14213bf9a  mov      rbx, rax
14213bf9d  shl      r8, 2
14213bfa1  call     0x142efe2b0
14213bfa6  mov      rcx, qword ptr [rdi]
14213bfa9  call     0x142cadf00
14213bfae  mov      qword ptr [rdi], rbx
14213bfb1  mov      rbx, qword ptr [rsp + 0x40]
### FUNC 0x14213bfb6 0x14213bfd0 len=26
14213bfb6  mov      ecx, dword ptr [rsi]
14213bfb8  movsxd   rax, dword ptr [rdi + 0xc]
14213bfbc  mov      rdx, qword ptr [rdi]
14213bfbf  mov      rsi, qword ptr [rsp + 0x48]
14213bfc4  mov      dword ptr [rdx + rax*4], ecx
14213bfc7  inc      dword ptr [rdi + 0xc]
14213bfca  add      rsp, 0x30
14213bfce  pop      rdi
14213bfcf  ret      
### FUNC 0x14213bfd0 0x14213c13b len=363
14213bfd0  push     rbp
14213bfd2  push     rbx
14213bfd3  push     rsi
14213bfd4  push     r12
14213bfd6  push     r13
14213bfd8  push     r15
14213bfda  lea      rbp, [rsp - 8]
14213bfdf  sub      rsp, 0x108
14213bfe6  mov      rax, qword ptr [rip + 0x1989f53]
14213bfed  xor      rax, rsp
14213bff0  mov      qword ptr [rbp - 0x20], rax
14213bff4  mov      rax, qword ptr [r8]
14213bff7  xor      esi, esi
14213bff9  movaps   xmm0, xmmword ptr [rip + 0xe50d50]
14213c000  mov      r15, rcx
14213c003  movups   xmm1, xmmword ptr [r8 + 0x460]
14213c00b  xor      r12b, r12b
14213c00e  mov      qword ptr [rsp + 0x78], rax
14213c013  mov      rbx, rdx
14213c016  mov      rax, qword ptr [r8 + 0x490]
14213c01d  mov      qword ptr [rsp + 0x48], rax
14213c022  mov      eax, dword ptr [r8 + 0x498]
14213c029  mov      dword ptr [rsp + 0x50], eax
14213c02d  mov      rax, qword ptr [rcx + 0x80]
14213c034  mov      rcx, qword ptr [rcx + 0xa0]
14213c03b  movaps   xmmword ptr [rsp + 0x60], xmm0
14213c040  movups   xmm0, xmmword ptr [r8 + 0x450]
14213c048  movaps   xmmword ptr [rsp + 0x20], xmm0
14213c04d  movss    xmm0, dword ptr [r8 + 0x480]
14213c056  movss    dword ptr [rsp + 0x70], xmm0
14213c05c  movss    dword ptr [rsp + 0x40], xmm3
14213c062  mov      dword ptr [rsp + 0x74], 0x3ba3d70a
14213c06a  mov      qword ptr [rbp - 0x80], rsi
14213c06e  mov      word ptr [rbp - 0x70], si
14213c072  movaps   xmmword ptr [rsp + 0x30], xmm1
14213c077  mov      r13, qword ptr [rax + 8]
14213c07b  movabs   rax, 0x1e2421a4798a328
14213c085  add      r13, rax
14213c088  movabs   rax, 0xe1379e3cb308170d
14213c092  ror      r13, 0x22
14213c096  xor      r13, rax
14213c099  mov      rax, rcx
14213c09c  shr      rax, 0x30
14213c0a0  ror      r13, 0x2b
14213c0a4  cmp      eax, 0xffff
14213c0a9  jne      0x14213c0b9
14213c0ab  cmp      ecx, -1
14213c0ae  jne      0x14213c0b9
14213c0b0  shr      rcx, 0x20
14213c0b4  test     cx, cx
14213c0b7  je       0x14213c12e
14213c0b9  mov      rcx, qword ptr [r15 + 0xa0]
14213c0c0  call     0x142cb4ba0
14213c0c5  test     al, al
14213c0c7  je       0x14213c12e
14213c0c9  mov      rcx, qword ptr [r15 + 0xa0]
14213c0d0  lea      r8, [rsp + 0x20]
14213c0d5  lea      rdx, [rbp - 0x60]
14213c0d9  call     0x142cb4d40
14213c0de  test     al, al
14213c0e0  je       0x14213c12e
14213c0e2  mov      rax, qword ptr [rbp - 0x30]
14213c0e6  mov      r12b, 1
14213c0e9  movss    xmm2, dword ptr [rbp - 0x40]
14213c0ee  movaps   xmm0, xmmword ptr [rbp - 0x50]
14213c0f2  movaps   xmm1, xmmword ptr [rbp - 0x60]
14213c0f6  movss    dword ptr [rbx + 0x30], xmm2
14213c0fb  mov      qword ptr [rbx + 0x20], r13
14213c0ff  movups   xmmword ptr [rbx + 0x10], xmm0
14213c103  movups   xmmword ptr [rbx], xmm1
14213c106  mov      qword ptr [rbx + 0x28], rax
14213c10a  movzx    eax, word ptr [rbp - 0x38]
14213c10e  mov      word ptr [rbx + 0x3c], ax
14213c112  movzx    eax, word ptr [rbp - 0x36]
14213c116  mov      word ptr [rbx + 0x3e], ax
14213c11a  movzx    eax, word ptr [rbp - 0x34]
14213c11e  mov      word ptr [rbx + 0x38], ax
14213c122  mov      eax, dword ptr [rbp - 0x3c]
14213c125  mov      dword ptr [rbx + 0x34], eax
14213c128  movss    dword ptr [rsp + 0x40], xmm2
14213c12e  cmp      dword ptr [r15 + 0xd8], esi
14213c135  jle      0x14213c21c
### FUNC 0x14213c13b 0x14213c21c len=225
14213c13b  mov      qword ptr [rsp + 0x100], rdi
14213c143  mov      qword ptr [rsp + 0xf8], r14
14213c14b  mov      r14, rsi
14213c14e  nop      
14213c150  mov      rdi, qword ptr [r15 + 0xc8]
14213c157  cmp      dword ptr [r14 + rdi + 0xa8], esi
14213c15f  jne      0x14213c1f6
14213c165  mov      rdi, qword ptr [r14 + rdi + 0x2c]
14213c16a  mov      rax, rdi
14213c16d  shr      rax, 0x30
14213c171  cmp      eax, 0xffff
14213c176  jne      0x14213c189
14213c178  cmp      edi, -1
14213c17b  jne      0x14213c189
14213c17d  mov      rax, rdi
14213c180  shr      rax, 0x20
14213c184  test     ax, ax
14213c187  je       0x14213c1f6
14213c189  mov      rcx, rdi
14213c18c  call     0x142cb4ba0
14213c191  test     al, al
14213c193  je       0x14213c1f6
14213c195  lea      r8, [rsp + 0x20]
14213c19a  mov      rcx, rdi
14213c19d  lea      rdx, [rbp - 0x60]
14213c1a1  call     0x142cb4d40
14213c1a6  test     al, al
14213c1a8  je       0x14213c1f6
14213c1aa  mov      rax, qword ptr [rbp - 0x30]
14213c1ae  mov      r12b, 1
14213c1b1  movss    xmm2, dword ptr [rbp - 0x40]
14213c1b6  movaps   xmm0, xmmword ptr [rbp - 0x50]
14213c1ba  movaps   xmm1, xmmword ptr [rbp - 0x60]
14213c1be  movups   xmmword ptr [rbx + 0x10], xmm0
14213c1c2  movups   xmmword ptr [rbx], xmm1
14213c1c5  mov      qword ptr [rbx + 0x28], rax
14213c1c9  movzx    eax, word ptr [rbp - 0x38]
14213c1cd  mov      word ptr [rbx + 0x3c], ax
14213c1d1  movzx    eax, word ptr [rbp - 0x36]
14213c1d5  mov      word ptr [rbx + 0x3e], ax
14213c1d9  movzx    eax, word ptr [rbp - 0x34]
14213c1dd  mov      word ptr [rbx + 0x38], ax
14213c1e1  mov      eax, dword ptr [rbp - 0x3c]
14213c1e4  mov      dword ptr [rbx + 0x34], eax
14213c1e7  movss    dword ptr [rbx + 0x30], xmm2
14213c1ec  movss    dword ptr [rsp + 0x40], xmm2
14213c1f2  mov      qword ptr [rbx + 0x20], r13
14213c1f6  inc      esi
14213c1f8  add      r14, 0xb0
14213c1ff  cmp      esi, dword ptr [r15 + 0xd8]
14213c206  jl       0x14213c150
14213c20c  mov      r14, qword ptr [rsp + 0xf8]
14213c214  mov      rdi, qword ptr [rsp + 0x100]
### FUNC 0x14213c21c 0x14213c23d len=33
14213c21c  movzx    eax, r12b
14213c220  mov      rcx, qword ptr [rbp - 0x20]
14213c224  xor      rcx, rsp
14213c227  call     0x1426c3d40
14213c22c  add      rsp, 0x108
14213c233  pop      r15
14213c235  pop      r13
14213c237  pop      r12
14213c239  pop      rsi
14213c23a  pop      rbx
14213c23b  pop      rbp
14213c23c  ret      
### FUNC 0x14213c240 0x14213c25f len=31
14213c240  mov      r11, rsp
14213c243  push     rsi
14213c244  push     r15
14213c246  sub      rsp, 0xe8
14213c24d  mov      rax, qword ptr [rip + 0x1989cec]
14213c254  xor      rax, rsp
14213c257  mov      qword ptr [rsp + 0xa0], rax
### FUNC 0x14213c25f 0x14213c34f len=240
14213c25f  mov      qword ptr [r11 - 0x18], rbx
14213c263  xor      r15d, r15d
14213c266  mov      rbx, qword ptr [rsp + 0x120]
14213c26e  mov      rsi, rdx
14213c271  mov      qword ptr [r11 - 0x20], rbp
14213c275  mov      rbp, rcx
14213c278  mov      qword ptr [r11 - 0x28], rdi
14213c27c  lea      rcx, [rsp + 0x30]
14213c281  mov      qword ptr [r11 - 0x30], r14
14213c285  mov      rdi, r8
14213c288  mov      qword ptr [rdx], r15
14213c28b  mov      r14, r9
14213c28e  mov      dword ptr [r8], r15d
14213c291  call     0x140c595e0
14213c296  test     rbx, rbx
14213c299  jne      0x14213c2fd
14213c29b  lea      rcx, [rsp + 0x60]
14213c2a0  call     0x142ceca00
14213c2a5  lea      rbx, [rbp + 0x1d0]
14213c2ac  mov      qword ptr [rsp + 0x48], r14
14213c2b1  lea      rdx, [rsp + 0x48]
14213c2b6  mov      qword ptr [rsp + 0x50], rbx
14213c2bb  lea      rcx, [rsp + 0x60]
14213c2c0  mov      dword ptr [rsp + 0x58], 1
14213c2c8  call     0x142cf23c0
14213c2cd  movss    xmm3, dword ptr [rbp + 0x24]
14213c2d2  lea      rdx, [rsp + 0x60]
14213c2d7  xorps    xmm3, xmmword ptr [rip + 0xe454c2]
14213c2de  lea      rcx, [rsp + 0x30]
14213c2e3  mov      r8d, 0x10
14213c2e9  call     0x142cf1160
14213c2ee  mov      rdx, rbx
14213c2f1  lea      rcx, [rsp + 0x60]
14213c2f6  call     0x142ced930
14213c2fb  jmp      0x14213c31c
14213c2fd  movss    xmm3, dword ptr [rbp + 0x24]
14213c302  lea      rcx, [rsp + 0x30]
14213c307  xorps    xmm3, xmmword ptr [rip + 0xe45492]
14213c30e  mov      r8d, 0x10
14213c314  mov      rdx, rbx
14213c317  call     0x142cf1160
14213c31c  mov      ecx, dword ptr [rsp + 0x40]
14213c320  lea      r8, [rip + 0xe3e6d9]
14213c327  shl      ecx, 6
14213c32a  xor      r9d, r9d
14213c32d  mov      edx, 0x10
14213c332  mov      qword ptr [rsp + 0x20], r8
14213c337  call     0x142cadee0
14213c33c  mov      ebx, r15d
14213c33f  mov      qword ptr [rsi], rax
14213c342  mov      dword ptr [rdi], r15d
14213c345  cmp      dword ptr [rsp + 0x40], ebx
14213c349  jle      0x14213c3e2
### FUNC 0x14213c34f 0x14213c3e2 len=147
14213c34f  movaps   xmmword ptr [rsp + 0xb0], xmm6
14213c357  mov      r14, r15
14213c35a  xorps    xmm6, xmm6
14213c35d  nop      dword ptr [rax]
14213c360  mov      rcx, qword ptr [rsp + 0x38]
14213c365  lea      rax, [r14 + 4]
14213c369  movss    xmm3, dword ptr [rbp + 0x20]
14213c36e  movss    dword ptr [rsp + 0x20], xmm6
14213c374  movsxd   rdx, dword ptr [r14 + rcx]
14213c378  lea      r14, [rax]
14213c37b  mov      r8d, dword ptr [rax + rcx]
14213c37f  lea      rcx, [rsp + 0x60]
14213c384  sub      r8d, edx
14213c387  shl      rdx, 4
14213c38b  add      rdx, qword ptr [rsp + 0x30]
14213c390  call     0x142cd75d0
14213c395  test     al, al
14213c397  je       0x14213c3d2
14213c399  movsxd   rcx, dword ptr [rdi]
14213c39c  mov      rax, qword ptr [rsi]
14213c39f  movaps   xmm0, xmmword ptr [rsp + 0x60]
14213c3a4  shl      rcx, 6
14213c3a8  movups   xmmword ptr [rcx + rax], xmm0
14213c3ac  movaps   xmm1, xmmword ptr [rsp + 0x70]
14213c3b1  movups   xmmword ptr [rcx + rax + 0x10], xmm1
14213c3b6  movaps   xmm0, xmmword ptr [rsp + 0x80]
14213c3be  movups   xmmword ptr [rcx + rax + 0x20], xmm0
14213c3c3  movaps   xmm1, xmmword ptr [rsp + 0x90]
14213c3cb  movups   xmmword ptr [rcx + rax + 0x30], xmm1
14213c3d0  inc      dword ptr [rdi]
14213c3d2  inc      ebx
14213c3d4  cmp      ebx, dword ptr [rsp + 0x40]
14213c3d8  jl       0x14213c360
14213c3da  movaps   xmm6, xmmword ptr [rsp + 0xb0]
### FUNC 0x14213c3e2 0x14213c411 len=47
14213c3e2  lea      rcx, [rsp + 0x30]
14213c3e7  call     0x142ced870
14213c3ec  cmp      dword ptr [rdi], r15d
14213c3ef  mov      rdi, qword ptr [rsp + 0xd0]
14213c3f7  mov      r14, qword ptr [rsp + 0xc8]
14213c3ff  mov      rbp, qword ptr [rsp + 0xd8]
14213c407  mov      rbx, qword ptr [rsp + 0xe0]
14213c40f  jne      0x14213c420
### FUNC 0x14213c411 0x14213c43d len=44
14213c411  mov      rcx, qword ptr [rsi]
14213c414  call     0x142cadf00
14213c419  xor      al, al
14213c41b  mov      qword ptr [rsi], r15
14213c41e  jmp      0x14213c422
14213c420  mov      al, 1
14213c422  mov      rcx, qword ptr [rsp + 0xa0]
14213c42a  xor      rcx, rsp
14213c42d  call     0x1426c3d40
14213c432  add      rsp, 0xe8
14213c439  pop      r15
14213c43b  pop      rsi
14213c43c  ret      
### FUNC 0x14213c440 0x14213c494 len=84
14213c440  push     rbp
14213c442  push     rbx
14213c443  lea      rbp, [rsp - 0x118]
14213c44b  sub      rsp, 0x218
14213c452  mov      rax, qword ptr [rip + 0x1989ae7]
14213c459  xor      rax, rsp
14213c45c  mov      qword ptr [rbp + 0x60], rax
14213c460  mov      rax, qword ptr [rcx]
14213c463  mov      rbx, rcx
14213c466  call     qword ptr [rax + 0x28]
14213c469  or       byte ptr [rbx + 0xac], 2
14213c470  cmp      dword ptr [rip + 0x2011fe5], 2
14213c477  jne      0x14213c483
14213c479  cmp      byte ptr [rbx + 0x78], 0
14213c47d  jne      0x14213cc7e
14213c483  mov      rax, qword ptr [rbx + 0x80]
14213c48a  movabs   rcx, 0x1e2421a4798a328
### FUNC 0x14213c494 0x14213c56b len=215
14213c494  mov      qword ptr [rsp + 0x238], rsi
14213c49c  mov      qword ptr [rsp + 0x240], rdi
14213c4a4  mov      rdi, qword ptr [rax + 8]
14213c4a8  mov      rsi, qword ptr [rax + 0x38]
14213c4ac  add      rdi, rcx
14213c4af  ror      rdi, 0x22
14213c4b3  movabs   rcx, 0xe1379e3cb308170d
14213c4bd  xor      rdi, rcx
14213c4c0  ror      rdi, 0x2b
14213c4c4  test     rsi, rsi
14213c4c7  je       0x14213cc6e
14213c4cd  lea      r8, [rbx + 0xaa]
14213c4d4  mov      rcx, rsi
14213c4d7  lea      rdx, [rbp - 0x70]
14213c4db  call     0x141b5cfb0
14213c4e0  movzx    eax, word ptr [rbp - 0x70]
14213c4e4  mov      ecx, 0x7fff
14213c4e9  and      ax, cx
14213c4ec  mov      word ptr [rbx + 0xa8], ax
14213c4f3  mov      rsi, qword ptr [rsi + 0x40]
14213c4f7  test     rsi, rsi
14213c4fa  je       0x14213cc6e
14213c500  mov      rsi, qword ptr [rsi + 0x48]
14213c504  test     rsi, rsi
14213c507  je       0x14213cc6e
14213c50d  mov      rcx, qword ptr [rbx + 0x88]
14213c514  lea      rdx, [rsp + 0x50]
14213c519  mov      rax, qword ptr [rsi + 0xf0]
14213c520  mov      qword ptr [rbx + 0x90], rax
14213c527  mov      rcx, qword ptr [rcx + 0x250]
14213c52e  call     0x14202f800
14213c533  movzx    ecx, word ptr [rax]
14213c536  mov      eax, 0xffff
14213c53b  mov      word ptr [rbx + 0x9c], cx
14213c542  cmp      cx, ax
14213c545  je       0x14213cc6e
14213c54b  mov      rcx, qword ptr [rsi + 0x98]
14213c552  cmp      qword ptr [rsi + 0xa0], 1
14213c55a  lea      rax, [rcx + 8]
14213c55e  cmovne   rax, rcx
14213c562  cmp      dword ptr [rax], 0
14213c565  je       0x14213cc6e
### FUNC 0x14213c56b 0x14213c582 len=23
14213c56b  mov      qword ptr [rsp + 0x210], r14
14213c573  mov      r14, qword ptr [rbx + 0x88]
14213c57a  movaps   xmmword ptr [rsp + 0x200], xmm6
### FUNC 0x14213c582 0x14213c5be len=60
14213c582  movaps   xmmword ptr [rsp + 0x1f0], xmm7
14213c58a  movaps   xmmword ptr [rsp + 0x1e0], xmm8
14213c593  cmp      qword ptr [r14 + 0x298], 0
14213c59b  movaps   xmmword ptr [rsp + 0x1d0], xmm9
14213c5a4  movss    xmm9, dword ptr [rip + 0xe3e523]
14213c5ad  movaps   xmmword ptr [rsp + 0x1a0], xmm12
14213c5b6  movups   xmm12, xmmword ptr [r14 + 0xd0]
### FUNC 0x14213c5be 0x14213c5e6 len=40
14213c5be  movaps   xmmword ptr [rsp + 0x190], xmm13
14213c5c7  movups   xmm13, xmmword ptr [r14 + 0xe0]
14213c5cf  movaps   xmmword ptr [rsp + 0x170], xmm15
14213c5d8  movups   xmm15, xmmword ptr [r14 + 0xf0]
14213c5e0  je       0x14213c88d
### FUNC 0x14213c5e6 0x14213c7f2 len=524
14213c5e6  movaps   xmmword ptr [rsp + 0x1c0], xmm10
14213c5ef  lea      rdx, [rsp + 0x60]
14213c5f4  movaps   xmmword ptr [rsp + 0x1b0], xmm11
14213c5fd  mov      rcx, r14
14213c600  movaps   xmmword ptr [rsp + 0x180], xmm14
14213c609  call     0x141ffab90
14213c60e  movss    xmm11, dword ptr [rsp + 0x60]
14213c615  movaps   xmm1, xmm12
14213c619  movss    xmm8, dword ptr [rsp + 0x64]
14213c620  movaps   xmm3, xmm11
14213c624  movss    xmm9, dword ptr [rsp + 0x68]
14213c62b  movaps   xmm6, xmm11
14213c62f  movss    xmm10, dword ptr [rsp + 0x6c]
14213c636  movaps   xmm2, xmm12
14213c63a  movaps   xmm14, xmmword ptr [rip + 0x18de3ae]
14213c642  movaps   xmm7, xmm12
14213c646  shufps   xmm1, xmm12, 0xc9
14213c64b  shufps   xmm6, xmm6, 0xe1
14213c64f  movss    xmm6, xmm8
14213c654  shufps   xmm2, xmm12, 0xd2
14213c659  shufps   xmm6, xmm6, 0xc6
14213c65d  shufps   xmm3, xmm3, 0xe1
14213c661  movss    xmm6, xmm9
14213c666  shufps   xmm11, xmm11, 0xe1
14213c66b  movss    xmm3, xmm8
14213c670  shufps   xmm7, xmm12, 0xff
14213c675  movss    xmm11, xmm8
14213c67a  shufps   xmm6, xmm6, 0x27
14213c67e  shufps   xmm3, xmm3, 0xc6
14213c682  movss    xmm6, xmm10
14213c687  shufps   xmm11, xmm11, 0xc6
14213c68c  movss    xmm3, xmm9
14213c691  shufps   xmm6, xmm6, 0x39
14213c695  movss    xmm11, xmm9
14213c69a  movaps   xmmword ptr [rbp + 0x50], xmm6
14213c69e  shufps   xmm6, xmm6, 0xff
14213c6a2  shufps   xmm3, xmm3, 0x27
14213c6a6  shufps   xmm11, xmm11, 0x27
14213c6ab  movss    xmm3, xmm10
14213c6b0  shufps   xmm3, xmm3, 0x39
14213c6b4  movss    xmm11, xmm10
14213c6b9  shufps   xmm11, xmm11, 0x39
14213c6be  movaps   xmm0, xmm3
14213c6c1  shufps   xmm0, xmm3, 0xd2
14213c6c5  movaps   xmm4, xmm3
14213c6c8  mulps    xmm1, xmm0
14213c6cb  movaps   xmm0, xmm3
14213c6ce  shufps   xmm0, xmm3, 0xc9
14213c6d2  mulps    xmm2, xmm0
14213c6d5  movaps   xmm0, xmm7
14213c6d8  mulps    xmm4, xmm12
14213c6dc  mulps    xmm0, xmm3
14213c6df  subps    xmm2, xmm1
14213c6e2  mulps    xmm7, xmm6
14213c6e5  mulps    xmm12, xmm6
14213c6e9  movaps   xmm1, xmm4
14213c6ec  movaps   xmm6, xmmword ptr [rsp + 0x70]
14213c6f1  shufps   xmm1, xmm4, 0x55
14213c6f5  movaps   xmmword ptr [rbp + 0x50], xmm3
14213c6f9  addps    xmm12, xmm0
14213c6fd  movaps   xmmword ptr [rbp + 0x50], xmm11
14213c702  movaps   xmm0, xmm4
14213c705  mulps    xmm6, xmm13
14213c709  shufps   xmm0, xmm4, 0
14213c70d  addps    xmm1, xmm0
14213c710  shufps   xmm4, xmm4, 0xaa
14213c714  addps    xmm2, xmm12
14213c718  movaps   xmm0, xmm15
14213c71c  shufps   xmm0, xmm15, 0xc9
14213c721  addps    xmm1, xmm4
14213c724  andnps   xmm14, xmm2
14213c728  movaps   xmm2, xmm11
14213c72c  shufps   xmm2, xmm11, 0xd2
14213c731  shufps   xmm11, xmm11, 0xc9
14213c736  mulps    xmm0, xmm2
14213c739  subps    xmm7, xmm1
14213c73c  movaps   xmm1, xmm15
14213c740  shufps   xmm1, xmm15, 0xd2
14213c745  mulps    xmm1, xmm11
14213c749  andps    xmm7, xmmword ptr [rip + 0x18de2a0]
14213c750  orps     xmm14, xmm7
14213c754  movss    xmm9, dword ptr [rip + 0xe3e373]
14213c75d  subps    xmm1, xmm0
14213c760  movaps   xmm0, xmm10
14213c764  movaps   xmm10, xmmword ptr [rsp + 0x1c0]
14213c76d  shufps   xmm0, xmm0, 0
14213c771  mulps    xmm0, xmm15
14213c775  addps    xmm1, xmm0
14213c778  movaps   xmm0, xmm14
14213c77c  shufps   xmm0, xmm14, 0xaa
14213c781  mulss    xmm0, xmm0
14213c785  movaps   xmm8, xmm1
14213c789  shufps   xmm8, xmm1, 0xd2
14213c78e  mulps    xmm8, xmm11
14213c792  movaps   xmm11, xmmword ptr [rsp + 0x1b0]
14213c79b  shufps   xmm1, xmm1, 0xc9
14213c79f  mulps    xmm1, xmm2
14213c7a2  movaps   xmm2, xmm14
14213c7a6  shufps   xmm2, xmm14, 0xff
14213c7ab  mulss    xmm2, xmm2
14213c7af  subps    xmm8, xmm1
14213c7b3  movaps   xmm1, xmm14
14213c7b7  shufps   xmm1, xmm14, 0x55
14213c7bc  addss    xmm2, xmm0
14213c7c0  mulss    xmm1, xmm1
14213c7c4  movaps   xmm0, xmm14
14213c7c8  mulps    xmm8, xmmword ptr [rip + 0x11505b0]
14213c7d0  mulss    xmm0, xmm14
14213c7d5  addps    xmm8, xmm15
14213c7d9  addss    xmm1, xmm0
14213c7dd  mulps    xmm8, xmmword ptr [rsp + 0x70]
14213c7e3  addss    xmm2, xmm1
14213c7e7  addps    xmm8, xmmword ptr [rbp - 0x80]
14213c7ec  comiss   xmm2, xmm9
14213c7f0  jb       0x14213c82b
### FUNC 0x14213c7f2 0x14213c88b len=153
14213c7f2  movaps   xmm12, xmmword ptr [rip + 0x1258896]
14213c7fa  movaps   xmm2, xmm14
14213c7fe  mulps    xmm2, xmm14
14213c802  haddps   xmm2, xmm2
14213c806  haddps   xmm2, xmm2
14213c80a  rsqrtps  xmm1, xmm2
14213c80d  movaps   xmm0, xmm1
14213c810  mulps    xmm0, xmm1
14213c813  mulps    xmm1, xmmword ptr [rip + 0x1258886]
14213c81a  mulps    xmm0, xmm2
14213c81d  subps    xmm12, xmm0
14213c821  mulps    xmm12, xmm1
14213c825  mulps    xmm12, xmm14
14213c829  jmp      0x14213c86f
14213c82b  movss    xmm12, dword ptr [rip + 0x115052c]
14213c834  movss    xmm0, dword ptr [rip + 0x1150528]
14213c83c  movss    xmm1, dword ptr [rip + 0x1150524]
14213c844  movss    xmm2, dword ptr [rip + 0x1150520]
14213c84c  shufps   xmm12, xmm12, 0xe1
14213c851  movss    xmm12, xmm0
14213c856  shufps   xmm12, xmm12, 0xc6
14213c85b  movss    xmm12, xmm1
14213c860  shufps   xmm12, xmm12, 0x27
14213c865  movss    xmm12, xmm2
14213c86a  shufps   xmm12, xmm12, 0x39
14213c86f  movaps   xmm14, xmmword ptr [rsp + 0x180]
14213c878  movabs   rax, 0x180000000
14213c882  test     qword ptr [r14 + 0x230], rax
14213c889  je       0x14213c895
### FUNC 0x14213c88b 0x14213c8b4 len=41
14213c88b  jmp      0x14213c891
14213c88d  movaps   xmm8, xmm15
14213c891  movaps   xmm6, xmm13
14213c895  movss    xmm7, dword ptr [rip + 0xe3e247]
14213c89d  comiss   xmm6, xmm7
14213c8a0  movaps   xmm15, xmmword ptr [rsp + 0x170]
14213c8a9  movaps   xmm13, xmmword ptr [rsp + 0x190]
14213c8b2  jae      0x14213c8f5
### FUNC 0x14213c8b4 0x14213c912 len=94
14213c8b4  movups   xmm0, xmmword ptr [rdi + 0x18]
14213c8b8  lea      rdx, [rip + 0x204b869]
14213c8bf  lea      rcx, [rbp + 0x50]
14213c8c3  movups   xmmword ptr [rbp + 0x50], xmm0
14213c8c7  call     0x1407ba840
14213c8cc  test     al, al
14213c8ce  jne      0x14213c8f2
14213c8d0  lea      rcx, [rsp + 0x60]
14213c8d5  call     0x141bb8e80
14213c8da  lea      rdx, [rsp + 0x60]
14213c8df  lea      rcx, [rbp + 0x50]
14213c8e3  call     0x141c5bc40
14213c8e8  lea      rcx, [rsp + 0x60]
14213c8ed  call     0x141bb8ea0
14213c8f2  movaps   xmm6, xmm7
14213c8f5  lea      rcx, [rbx + 8]
14213c8f9  movaps   xmm2, xmm6
14213c8fc  mov      rdx, rsi
14213c8ff  call     0x142132cf0
14213c904  cmp      byte ptr [rbx + 0x78], 0
14213c908  movaps   xmm7, xmmword ptr [rsp + 0x1f0]
14213c910  jne      0x14213c91d
### FUNC 0x14213c912 0x14213ca9f len=397
14213c912  mov      byte ptr [rbx + 0x34], 0
14213c916  mov      dword ptr [rbx + 0x38], 0
14213c91d  lea      rcx, [rbx + 0x108]
14213c924  call     0x142136010
14213c929  lea      rcx, [rsp + 0x60]
14213c92e  mov      rdi, rax
14213c931  call     0x142cec9e0
14213c936  mov      r10, qword ptr [rsi + 0x98]
14213c93d  cmp      qword ptr [rsi + 0xa0], 1
14213c945  mov      rcx, r10
14213c948  lea      r9, [r10 + 8]
14213c94c  cmovne   rcx, r9
14213c950  cmovne   r9, r10
14213c954  mov      r8d, dword ptr [r9]
14213c957  lea      r9, [rbp + 0x50]
14213c95b  mov      rdx, qword ptr [rcx]
14213c95e  lea      rcx, [rsp + 0x60]
14213c963  movss    dword ptr [rbp + 0x50], xmm6
14213c968  movss    dword ptr [rbp + 0x54], xmm6
14213c96d  xorps    xmm6, xmm6
14213c970  mov      qword ptr [rbp + 0x58], 0
14213c978  call     0x142ced620
14213c97d  lea      rcx, [rsp + 0x60]
14213c982  call     0x142ced990
14213c987  movups   xmm0, xmmword ptr [rsp + 0x60]
14213c98c  lea      rcx, [rbp - 0x68]
14213c990  movups   xmm1, xmmword ptr [rsp + 0x70]
14213c995  movups   xmmword ptr [rdi], xmm0
14213c998  movups   xmmword ptr [rdi + 0x10], xmm1
14213c99c  call     0x142ceca00
14213c9a1  lea      r14, [rbx + 0x1d0]
14213c9a8  mov      qword ptr [rbp - 0x48], rdi
14213c9ac  mov      esi, 1
14213c9b1  mov      qword ptr [rbp - 0x40], r14
14213c9b5  lea      rdx, [rbp - 0x48]
14213c9b9  mov      dword ptr [rbp - 0x38], esi
14213c9bc  lea      rcx, [rbp - 0x68]
14213c9c0  call     0x142cf23c0
14213c9c5  movzx    r9d, word ptr [rbx + 0xa]
14213c9ca  lea      rcx, [rdi + 0x20]
14213c9ce  movss    xmm2, dword ptr [rbx + 0x20]
14213c9d3  lea      rdx, [rbp - 0x68]
14213c9d7  call     0x142cf2010
14213c9dc  xor      r8d, r8d
14213c9df  cmp      dword ptr [rdi + 0x40], r8d
14213c9e3  jle      0x14213ca1d
14213c9e5  xor      edx, edx
14213c9e7  nop      word ptr [rax + rax]
14213c9f0  mov      rcx, qword ptr [rdi + 0x30]
14213c9f4  lea      rdx, [rdx + 0x20]
14213c9f8  movzx    eax, word ptr [rbx + 0xa8]
14213c9ff  inc      r8d
14213ca02  mov      word ptr [rdx + rcx - 8], ax
14213ca07  mov      rcx, qword ptr [rdi + 0x30]
14213ca0b  movzx    eax, word ptr [rbx + 0xaa]
14213ca12  mov      word ptr [rdx + rcx - 6], ax
14213ca17  cmp      r8d, dword ptr [rdi + 0x40]
14213ca1b  jl       0x14213c9f0
14213ca1d  movss    xmm0, dword ptr [rbx + 0x20]
14213ca22  lea      rax, [rbx + 0x148]
14213ca29  mov      qword ptr [rsp + 0x40], r14
14213ca2e  lea      r10, [rbx + 0x60]
14213ca32  mov      qword ptr [rsp + 0x38], rax
14213ca37  lea      r9, [rdi + 0x5c]
14213ca3b  mov      qword ptr [rsp + 0x30], r10
14213ca40  lea      rax, [rbp - 0x68]
14213ca44  movss    dword ptr [rsp + 0x28], xmm0
14213ca4a  lea      r8, [rdi + 0x58]
14213ca4e  lea      rdx, [rdi + 0x50]
14213ca52  mov      qword ptr [rsp + 0x20], rax
14213ca57  lea      rcx, [rbx + 0xf8]
14213ca5e  call     0x142139080
14213ca63  mov      r8d, dword ptr [rbp - 0x60]
14213ca67  lea      rcx, [rbx + 0x200]
14213ca6e  mov      rdx, qword ptr [rbp - 0x68]
14213ca72  call     0x141c66b30
14213ca77  movss    xmm1, dword ptr [rbx + 0x210]
14213ca7f  movss    xmm0, dword ptr [rbx + 0x20]
14213ca84  mulss    xmm1, xmm1
14213ca88  mulss    xmm0, xmm0
14213ca8c  addss    xmm1, xmm0
14213ca90  comiss   xmm1, xmm9
14213ca94  movaps   xmm9, xmmword ptr [rsp + 0x1d0]
14213ca9d  jbe      0x14213cad5
### FUNC 0x14213ca9f 0x14213cbc0 len=289
14213ca9f  movaps   xmm2, xmmword ptr [rip + 0x12585ea]
14213caa6  movaps   xmm0, xmm1
14213caa9  movaps   xmm6, xmm0
14213caac  movaps   xmm3, xmm0
14213caaf  rsqrtss  xmm3, xmm6
14213cab3  movaps   xmm1, xmm6
14213cab6  movaps   xmm0, xmm3
14213cab9  mulss    xmm0, xmm3
14213cabd  mulss    xmm3, dword ptr [rip + 0x12585db]
14213cac5  mulss    xmm1, xmm0
14213cac9  subss    xmm2, xmm1
14213cacd  mulss    xmm2, xmm3
14213cad1  mulss    xmm6, xmm2
14213cad5  mov      rdx, r14
14213cad8  movss    dword ptr [rbx + 0x210], xmm6
14213cae0  lea      rcx, [rbp - 0x68]
14213cae4  call     0x142ced930
14213cae9  mov      rax, qword ptr [rbx + 0x88]
14213caf0  lea      rdx, [rbp]
14213caf4  movzx    ecx, word ptr [rbx + 0x9c]
14213cafb  mov      qword ptr [rbp + 0x48], rax
14213caff  mov      byte ptr [rbp + 0x20], 2
14213cb03  mov      qword ptr [rbp + 0x24], 0
14213cb0b  mov      dword ptr [rbp + 0x2c], 0x3f800000
14213cb12  mov      dword ptr [rbp + 0x30], 0x3f800000
14213cb19  mov      dword ptr [rbp + 0x34], 0xffffffff
14213cb20  mov      dword ptr [rbp + 0x38], 0x10101
14213cb27  mov      word ptr [rbp + 0x3c], 0
14213cb2d  mov      qword ptr [rbp + 0x40], 0
14213cb35  mov      byte ptr [rbp + 0x3e], sil
14213cb39  movaps   xmmword ptr [rbp], xmm8
14213cb3e  movaps   xmmword ptr [rbp + 0x10], xmm12
14213cb43  call     0x142cc3d90
14213cb48  mov      rcx, rbx
14213cb4b  mov      qword ptr [rbx + 0xa0], rax
14213cb52  call     0x14213d0b0
14213cb57  mov      rcx, qword ptr [rbx + 0x88]
14213cb5e  movzx    edx, sil
14213cb62  mov      dword ptr [rbx + 0x220], esi
14213cb68  mov      dword ptr [rbx + 0x224], esi
14213cb6e  call     0x142000120
14213cb73  mov      rcx, qword ptr [rbx + 0x88]
14213cb7a  call     0x141fffe20
14213cb7f  mov      rdx, qword ptr [rbx + 0x88]
14213cb86  movaps   xmm12, xmmword ptr [rsp + 0x1a0]
14213cb8f  movaps   xmm8, xmmword ptr [rsp + 0x1e0]
14213cb98  movaps   xmm6, xmmword ptr [rsp + 0x200]
14213cba0  mov      r8, qword ptr [rdx + 0x258]
14213cba7  inc      dword ptr [rdx + 0x1e4]
14213cbad  mov      r14, qword ptr [rsp + 0x210]
14213cbb5  cmp      byte ptr [r8 + 0x30], 0
14213cbba  je       0x14213cc6e
### FUNC 0x14213cbc0 0x14213cc7e len=190
14213cbc0  test     byte ptr [rdx + 0x248], sil
14213cbc7  jne      0x14213cc6e
14213cbcd  movabs   rax, 0x800000000000000
14213cbd7  test     qword ptr [rdx + 0x230], rax
14213cbde  je       0x14213cc6e
14213cbe4  mov      eax, dword ptr [r8 + 0x24]
14213cbe8  cmp      dword ptr [rdx + 0x214], eax
14213cbee  je       0x14213cc12
14213cbf0  mov      ecx, esi
14213cbf2  lock xadd dword ptr [r8 + 0x18], ecx
14213cbf8  mov      eax, dword ptr [r8 + 0x24]
14213cbfc  movsxd   rcx, ecx
14213cbff  mov      dword ptr [rdx + 0x210], ecx
14213cc05  mov      dword ptr [rdx + 0x214], eax
14213cc0b  mov      rax, qword ptr [r8]
14213cc0e  mov      qword ptr [rax + rcx*8], rdx
14213cc12  mov      eax, dword ptr [r8 + 0x28]
14213cc16  cmp      dword ptr [rdx + 0x21c], eax
14213cc1c  je       0x14213cc41
14213cc1e  mov      ecx, esi
14213cc20  lock xadd dword ptr [r8 + 0x1c], ecx
14213cc26  mov      eax, dword ptr [r8 + 0x28]
14213cc2a  movsxd   rcx, ecx
14213cc2d  mov      dword ptr [rdx + 0x218], ecx
14213cc33  mov      dword ptr [rdx + 0x21c], eax
14213cc39  mov      rax, qword ptr [r8 + 8]
14213cc3d  mov      qword ptr [rax + rcx*8], rdx
14213cc41  mov      eax, dword ptr [r8 + 0x2c]
14213cc45  cmp      dword ptr [rdx + 0x224], eax
14213cc4b  je       0x14213cc6e
14213cc4d  lock xadd dword ptr [r8 + 0x20], esi
14213cc53  mov      eax, dword ptr [r8 + 0x2c]
14213cc57  mov      dword ptr [rdx + 0x224], eax
14213cc5d  mov      dword ptr [rdx + 0x220], esi
14213cc63  mov      rax, qword ptr [r8 + 0x10]
14213cc67  movsxd   rcx, esi
14213cc6a  mov      qword ptr [rax + rcx*8], rdx
14213cc6e  mov      rsi, qword ptr [rsp + 0x238]
14213cc76  mov      rdi, qword ptr [rsp + 0x240]
### FUNC 0x14213cc7e 0x14213cc94 len=22
14213cc7e  mov      rcx, qword ptr [rbp + 0x60]
14213cc82  xor      rcx, rsp
14213cc85  call     0x1426c3d40
14213cc8a  add      rsp, 0x218
14213cc91  pop      rbx
14213cc92  pop      rbp
14213cc93  ret      
### FUNC 0x14213cca0 0x14213ccbf len=31
14213cca0  mov      rax, rsp
14213cca3  push     rdi
14213cca4  sub      rsp, 0x60
14213cca8  cmp      dword ptr [rip + 0x20117ad], 2
14213ccaf  mov      rdi, rcx
14213ccb2  movaps   xmmword ptr [rax - 0x38], xmm7
14213ccb6  movaps   xmm7, xmm1
14213ccb9  je       0x14213ce41
### FUNC 0x14213ccbf 0x14213ccd1 len=18
14213ccbf  movaps   xmmword ptr [rax - 0x28], xmm6
14213ccc3  xor      cl, cl
14213ccc5  xorps    xmm6, xmm6
14213ccc8  comiss   xmm7, xmm6
14213cccb  jbe      0x14213ce3c
### FUNC 0x14213ccd1 0x14213cce3 len=18
14213ccd1  mov      qword ptr [rax + 0x18], rsi
14213ccd5  xor      esi, esi
14213ccd7  cmp      dword ptr [rdi + 0xd8], esi
14213ccdd  jle      0x14213ce34
### FUNC 0x14213cce3 0x14213ce28 len=325
14213cce3  mov      qword ptr [rax + 8], rbx
14213cce7  mov      qword ptr [rax + 0x10], rbp
14213cceb  mov      ebp, esi
14213cced  mov      qword ptr [rax - 0x10], r14
14213ccf1  lea      r14, [rip + 0xe3dd08]
14213ccf8  mov      qword ptr [rax - 0x18], r15
14213ccfc  mov      r15d, 2
14213cd02  nop      dword ptr [rax]
14213cd06  nop      word ptr [rax + rax]
14213cd10  mov      rbx, qword ptr [rdi + 0xc8]
14213cd17  add      rbx, rbp
14213cd1a  cmp      dword ptr [rbx + 0xa8], esi
14213cd20  jne      0x14213cdfb
14213cd26  movss    xmm0, dword ptr [rbx + 0x20]
14213cd2b  comiss   xmm0, xmm6
14213cd2e  jb       0x14213cdfb
14213cd34  subss    xmm0, xmm7
14213cd38  maxss    xmm0, xmm6
14213cd3c  ucomiss  xmm0, xmm6
14213cd3f  movss    dword ptr [rbx + 0x20], xmm0
14213cd44  jne      0x14213cdfb
14213cd4a  cmp      byte ptr [rbx + 0x24], 0
14213cd4e  jne      0x14213cd69
14213cd50  ucomiss  xmm6, dword ptr [rdi + 0x30]
14213cd54  je       0x14213cd69
14213cd56  mov      byte ptr [rbx + 0x24], 1
14213cd5a  mov      byte ptr [rbx + 0x35], 0
14213cd5e  mov      eax, dword ptr [rdi + 0x30]
14213cd61  mov      dword ptr [rbx + 0x20], eax
14213cd64  jmp      0x14213cdfb
14213cd69  mov      rcx, rbx
14213cd6c  call     0x142ced8f0
14213cd71  mov      byte ptr [rbx + 0x34], 1
14213cd75  mov      ecx, dword ptr [rdi + 0x140]
14213cd7b  cmp      dword ptr [rdi + 0x144], ecx
14213cd81  jne      0x14213cde2
14213cd83  mov      eax, ecx
14213cd85  mov      qword ptr [rsp + 0x20], r14
14213cd8a  sar      eax, 1
14213cd8c  mov      r8, r14
14213cd8f  add      ecx, eax
14213cd91  mov      edx, 0x10
14213cd96  cmp      ecx, r15d
14213cd99  cmovl    ecx, r15d
14213cd9d  xor      r9d, r9d
14213cda0  mov      dword ptr [rdi + 0x140], ecx
14213cda6  lea      ecx, [rcx*4]
14213cdad  call     0x142cadee0
14213cdb2  movsxd   r8, dword ptr [rdi + 0x144]
14213cdb9  mov      rcx, rax
14213cdbc  mov      rdx, qword ptr [rdi + 0x138]
14213cdc3  mov      rbx, rax
14213cdc6  shl      r8, 2
14213cdca  call     0x142efe2b0
14213cdcf  mov      rcx, qword ptr [rdi + 0x138]
14213cdd6  call     0x142cadf00
14213cddb  mov      qword ptr [rdi + 0x138], rbx
14213cde2  movsxd   rcx, dword ptr [rdi + 0x144]
14213cde9  mov      rax, qword ptr [rdi + 0x138]
14213cdf0  mov      dword ptr [rax + rcx*4], esi
14213cdf3  mov      cl, 1
14213cdf5  inc      dword ptr [rdi + 0x144]
14213cdfb  inc      esi
14213cdfd  add      rbp, 0xb0
14213ce04  cmp      esi, dword ptr [rdi + 0xd8]
14213ce0a  jl       0x14213cd10
14213ce10  mov      r15, qword ptr [rsp + 0x50]
14213ce15  mov      r14, qword ptr [rsp + 0x58]
14213ce1a  mov      rbp, qword ptr [rsp + 0x78]
14213ce1f  mov      rbx, qword ptr [rsp + 0x70]
14213ce24  test     cl, cl
14213ce26  je       0x14213ce34
### FUNC 0x14213ce28 0x14213ce3c len=20
14213ce28  mov      rcx, qword ptr [rdi + 0x80]
14213ce2f  call     0x142047dd0
14213ce34  mov      rsi, qword ptr [rsp + 0x80]
### FUNC 0x14213ce3c 0x14213ce41 len=5
14213ce3c  movaps   xmm6, xmmword ptr [rsp + 0x40]
### FUNC 0x14213ce41 0x14213ce4c len=11
14213ce41  movaps   xmm7, xmmword ptr [rsp + 0x30]
14213ce46  add      rsp, 0x60
14213ce4a  pop      rdi
14213ce4b  ret      
### FUNC 0x14213ce50 0x14213ce7a len=42
14213ce50  push     rbx
14213ce52  sub      rsp, 0x20
14213ce56  cmp      dword ptr [rip + 0x20115ff], 2
14213ce5d  mov      rbx, rcx
14213ce60  je       0x14213ce74
14213ce62  call     0x142139a70
14213ce67  mov      rcx, rbx
14213ce6a  add      rsp, 0x20
14213ce6e  pop      rbx
14213ce6f  jmp      0x14213d0b0
14213ce74  add      rsp, 0x20
14213ce78  pop      rbx
14213ce79  ret      
### FUNC 0x14213ce80 0x14213cf0b len=139
14213ce80  mov      qword ptr [rsp + 8], rbx
14213ce85  mov      qword ptr [rsp + 0x10], rsi
14213ce8a  push     rdi
14213ce8b  sub      rsp, 0x30
14213ce8f  xor      edi, edi
14213ce91  movaps   xmmword ptr [rsp + 0x20], xmm6
14213ce96  mov      rsi, rcx
14213ce99  cmp      dword ptr [rcx + 0xd8], edi
14213ce9f  jle      0x14213cee6
14213cea1  mov      ebx, edi
14213cea3  xorps    xmm6, xmm6
14213cea6  nop      word ptr [rax + rax]
14213ceb0  mov      rcx, qword ptr [rsi + 0xc8]
14213ceb7  cmp      dword ptr [rcx + rbx + 0xa8], edi
14213cebe  jne      0x14213ced5
14213cec0  comiss   xmm6, dword ptr [rcx + rbx + 0x20]
14213cec5  jb       0x14213cf02
14213cec7  mov      rcx, qword ptr [rcx + rbx + 0x2c]
14213cecc  call     0x142cb4b20
14213ced1  test     al, al
14213ced3  jne      0x14213cf02
14213ced5  inc      edi
14213ced7  add      rbx, 0xb0
14213cede  cmp      edi, dword ptr [rsi + 0xd8]
14213cee4  jl       0x14213ceb0
14213cee6  and      byte ptr [rsi + 0xac], 0xfe
14213ceed  mov      rbx, qword ptr [rsp + 0x40]
14213cef2  mov      rsi, qword ptr [rsp + 0x48]
14213cef7  movaps   xmm6, xmmword ptr [rsp + 0x20]
14213cefc  add      rsp, 0x30
14213cf00  pop      rdi
14213cf01  ret      
14213cf02  or       byte ptr [rsi + 0xac], 1
14213cf09  jmp      0x14213ceed
### FUNC 0x14213cf10 0x14213d0a5 len=405
14213cf10  mov      qword ptr [rsp + 0x18], rbx
14213cf15  push     rdi
14213cf16  sub      rsp, 0x230
14213cf1d  mov      rax, qword ptr [rip + 0x198901c]
14213cf24  xor      rax, rsp
14213cf27  mov      qword ptr [rsp + 0x220], rax
14213cf2f  mov      rdi, rdx
14213cf32  mov      rbx, rcx
14213cf35  mov      edx, 0xff
14213cf3a  lea      rcx, [rsp + 0x20]
14213cf3f  mov      r8d, 0x1fe
14213cf45  call     0x141c233c0
14213cf4a  mov      edx, dword ptr [rbx + 0x224]
14213cf50  mov      rcx, rdi
14213cf53  call     0x140c76760
14213cf58  mov      rcx, qword ptr [rbx + 0xa0]
14213cf5f  xor      r8d, r8d
14213cf62  mov      rax, rcx
14213cf65  mov      dword ptr [rbx + 0x220], r8d
14213cf6c  shr      rax, 0x30
14213cf70  cmp      eax, 0xffff
14213cf75  jne      0x14213cf8c
14213cf77  cmp      ecx, -1
14213cf7a  jne      0x14213cf8c
14213cf7c  shr      rcx, 0x20
14213cf80  test     cx, cx
14213cf83  jne      0x14213cf8c
14213cf85  mov      ecx, 0xffffffff
14213cf8a  jmp      0x14213cfb3
14213cf8c  movsxd   rcx, dword ptr [rbx + 0x1f8]
14213cf93  cmp      ecx, -1
14213cf96  je       0x14213cf9e
14213cf98  mov      word ptr [rsp + rcx*2 + 0x20], r8w
14213cf9e  mov      rax, qword ptr [rdi]
14213cfa1  mov      word ptr [rax], cx
14213cfa4  mov      ecx, dword ptr [rbx + 0x220]
14213cfaa  lea      eax, [rcx + 1]
14213cfad  mov      dword ptr [rbx + 0x220], eax
14213cfb3  mov      dword ptr [rbx + 0x1f8], ecx
14213cfb9  mov      r10d, r8d
14213cfbc  cmp      dword ptr [rbx + 0xd8], r8d
14213cfc3  jle      0x14213d042
14213cfc5  mov      r11, r8
14213cfc8  nop      dword ptr [rax + rax]
14213cfd0  mov      r9, qword ptr [rbx + 0xc8]
14213cfd7  add      r9, r11
14213cfda  cmp      dword ptr [r9 + 0xa8], r10d
14213cfe1  jne      0x14213d02f
14213cfe3  movsxd   rax, dword ptr [r9 + 0xa0]
14213cfea  cmp      eax, -1
14213cfed  je       0x14213cffe
14213cfef  mov      rcx, rax
14213cff2  movzx    eax, word ptr [rbx + 0x220]
14213cff9  mov      word ptr [rsp + rcx*2 + 0x20], ax
14213cffe  movsxd   rdx, dword ptr [rbx + 0x220]
14213d005  mov      rcx, qword ptr [rdi]
14213d008  movzx    eax, word ptr [r9 + 0xa0]
14213d010  mov      word ptr [rcx + rdx*2], ax
14213d014  mov      eax, dword ptr [rbx + 0x220]
14213d01a  mov      dword ptr [r9 + 0xa0], eax
14213d021  mov      byte ptr [r9 + 0xa4], 1
14213d029  inc      dword ptr [rbx + 0x220]
14213d02f  inc      r10d
14213d032  add      r11, 0xb0
14213d039  cmp      r10d, dword ptr [rbx + 0xd8]
14213d040  jl       0x14213cfd0
14213d042  cmp      dword ptr [rbx + 0x124], r8d
14213d049  jle      0x14213d084
14213d04b  mov      rdx, r8
14213d04e  nop      
14213d050  mov      r9, qword ptr [rbx + 0x118]
14213d057  movsxd   rax, dword ptr [r9 + rdx + 0xf0]
14213d05f  cmp      eax, -1
14213d062  je       0x14213d071
14213d064  movsx    ecx, word ptr [rsp + rax*2 + 0x20]
14213d069  mov      dword ptr [r9 + rdx + 0xf0], ecx
14213d071  inc      r8d
14213d074  add      rdx, 0x100
14213d07b  cmp      r8d, dword ptr [rbx + 0x124]
14213d082  jl       0x14213d050
14213d084  mov      rcx, qword ptr [rsp + 0x220]
14213d08c  xor      rcx, rsp
14213d08f  call     0x1426c3d40
14213d094  mov      rbx, qword ptr [rsp + 0x250]
14213d09c  add      rsp, 0x230
14213d0a3  pop      rdi
14213d0a4  ret      
### FUNC 0x14213d0b0 0x14213d0d9 len=41
14213d0b0  mov      r11, rsp
14213d0b3  push     rbp
14213d0b4  push     rbx
14213d0b5  push     rdi
14213d0b6  push     r12
14213d0b8  push     r13
14213d0ba  lea      rbp, [r11 - 0x118]
14213d0c1  sub      rsp, 0x1f0
14213d0c8  mov      rax, qword ptr [rip + 0x1988e71]
14213d0cf  xor      rax, rsp
14213d0d2  mov      qword ptr [rbp + 0x90], rax
### FUNC 0x14213d0d9 0x14213d5b9 len=1248
14213d0d9  mov      qword ptr [r11 + 0x10], rsi
14213d0dd  mov      rdi, rcx
14213d0e0  mov      qword ptr [r11 + 0x18], r14
14213d0e4  add      rcx, 0x1d0
14213d0eb  mov      qword ptr [r11 + 0x20], r15
14213d0ef  movaps   xmmword ptr [r11 - 0x68], xmm9
14213d0f4  mov      edx, dword ptr [rdi + 0x104]
14213d0fa  add      edx, edx
14213d0fc  movaps   xmmword ptr [r11 - 0x78], xmm10
14213d101  call     0x142cee0e0
14213d106  xor      r12d, r12d
14213d109  mov      qword ptr [rsp + 0x60], rax
14213d10e  lea      rdx, [rip + 0xe3d8eb]
14213d115  mov      r13, rax
14213d118  cmp      dword ptr [rdi + 0x104], r12d
14213d11f  jle      0x14213d340
14213d125  xor      esi, esi
14213d127  mov      qword ptr [rsp + 0x30], rax
14213d12c  mov      r13d, 2
14213d132  cmp      dword ptr [rdi + 0xf4], -1
14213d139  jne      0x14213d267
14213d13f  mov      ecx, dword ptr [rdi + 0xec]
14213d145  mov      eax, ecx
14213d147  test     ecx, ecx
14213d149  jns      0x14213d14e
14213d14b  lea      eax, [rcx + 1]
14213d14e  sar      eax, 1
14213d150  mov      r8, rdx
14213d153  mov      qword ptr [rsp + 0x20], rdx
14213d158  mov      edx, 0x10
14213d15d  lea      r14d, [rax + rcx]
14213d161  cmp      r14d, r13d
14213d164  cmovl    r14d, r13d
14213d168  xor      r9d, r9d
14213d16b  lea      ecx, [r14 + r14*4]
14213d16f  shl      ecx, 4
14213d172  call     0x142cadee0
14213d177  movsxd   r15, r14d
14213d17a  xor      edx, edx
14213d17c  mov      rcx, rax
14213d17f  mov      rbx, rax
14213d182  lea      r8, [r15 + r15*4]
14213d186  shl      r8, 4
14213d18a  call     0x142efe950
14213d18f  movsxd   rcx, dword ptr [rdi + 0xec]
14213d196  mov      r8, qword ptr [rdi + 0xe0]
14213d19d  lea      r9, [rcx + rcx*4]
14213d1a1  shl      r9, 4
14213d1a5  add      r9, rbx
14213d1a8  cmp      rbx, r9
14213d1ab  je       0x14213d1ff
14213d1ad  lea      rdx, [rbx + 0x20]
14213d1b1  mov      rcx, r8
14213d1b4  lea      rdx, [rdx + 0x50]
14213d1b8  mov      rax, r8
14213d1bb  add      r8, 0x50
14213d1bf  movups   xmm0, xmmword ptr [rcx]
14213d1c2  movups   xmmword ptr [rdx - 0x70], xmm0
14213d1c6  movups   xmm1, xmmword ptr [rcx + 0x10]
14213d1ca  movups   xmmword ptr [rdx - 0x60], xmm1
14213d1ce  movups   xmm0, xmmword ptr [rcx + 0x20]
14213d1d2  movups   xmmword ptr [rdx - 0x50], xmm0
14213d1d6  movups   xmm1, xmmword ptr [rcx + 0x30]
14213d1da  movups   xmmword ptr [rdx - 0x40], xmm1
14213d1de  mov      eax, dword ptr [rcx + 0x40]
14213d1e1  mov      dword ptr [rdx - 0x30], eax
14213d1e4  mov      eax, dword ptr [rcx + 0x44]
14213d1e7  mov      dword ptr [rdx - 0x2c], eax
14213d1ea  mov      eax, dword ptr [rcx + 0x48]
14213d1ed  mov      dword ptr [rdx - 0x28], eax
14213d1f0  mov      eax, dword ptr [rcx + 0x48]
14213d1f3  mov      dword ptr [rdx - 0x28], eax
14213d1f6  lea      rax, [rdx - 0x20]
14213d1fa  cmp      rax, r9
14213d1fd  jne      0x14213d1b1
14213d1ff  movsxd   rcx, dword ptr [rdi + 0xec]
14213d206  lea      r9, [r15 - 1]
14213d20a  mov      dword ptr [rdi + 0xf4], ecx
14213d210  mov      r8, rcx
14213d213  cmp      rcx, r9
14213d216  jge      0x14213d23e
14213d218  lea      rdx, [r8 + r8*4]
14213d21c  inc      ecx
14213d21e  shl      rdx, 4
14213d222  mov      rax, r9
14213d225  add      rdx, 0x48
14213d229  add      rdx, rbx
14213d22c  sub      rax, r8
14213d22f  nop      
14213d230  mov      dword ptr [rdx], ecx
14213d232  lea      rdx, [rdx + 0x50]
14213d236  inc      ecx
14213d238  sub      rax, 1
14213d23c  jne      0x14213d230
14213d23e  lea      rax, [r9 + r9*4]
14213d242  add      rax, rax
14213d245  mov      dword ptr [rbx + rax*8 + 0x48], 0xffffffff
14213d24d  mov      rcx, qword ptr [rdi + 0xe0]
14213d254  call     0x142cadf00
14213d259  mov      qword ptr [rdi + 0xe0], rbx
14213d260  mov      dword ptr [rdi + 0xec], r14d
14213d267  movsxd   r9, dword ptr [rdi + 0xf4]
14213d26e  mov      rcx, qword ptr [rdi + 0xe0]
14213d275  lea      r8, [r9 + r9*4]
14213d279  add      r8, r8
14213d27c  mov      eax, dword ptr [rcx + r8*8 + 0x48]
14213d281  mov      dword ptr [rdi + 0xf4], eax
14213d287  lea      eax, [r9 + 1]
14213d28b  mov      dword ptr [rcx + r8*8 + 0x48], r9d
14213d290  inc      dword ptr [rdi + 0xe8]
14213d296  mov      ecx, dword ptr [rdi + 0xf0]
14213d29c  cmp      ecx, eax
14213d29e  cmovg    eax, ecx
14213d2a1  inc      r12d
14213d2a4  mov      dword ptr [rdi + 0xf0], eax
14213d2aa  mov      rdx, qword ptr [rdi + 0xf8]
14213d2b1  mov      rcx, qword ptr [rdi + 0xe0]
14213d2b8  movups   xmm0, xmmword ptr [rsi + rdx]
14213d2bc  movups   xmmword ptr [rcx + r8*8], xmm0
14213d2c1  movups   xmm1, xmmword ptr [rsi + rdx + 0x10]
14213d2c6  movups   xmmword ptr [rcx + r8*8 + 0x10], xmm1
14213d2cc  movups   xmm0, xmmword ptr [rsi + rdx + 0x20]
14213d2d1  movups   xmmword ptr [rcx + r8*8 + 0x20], xmm0
14213d2d7  movups   xmm1, xmmword ptr [rsi + rdx + 0x30]
14213d2dc  movups   xmmword ptr [rcx + r8*8 + 0x30], xmm1
14213d2e2  mov      eax, dword ptr [rsi + rdx + 0x40]
14213d2e6  mov      dword ptr [rcx + r8*8 + 0x40], eax
14213d2eb  mov      eax, dword ptr [rsi + rdx + 0x44]
14213d2ef  mov      dword ptr [rcx + r8*8 + 0x44], eax
14213d2f4  mov      eax, dword ptr [rsi + rdx + 0x48]
14213d2f8  mov      dword ptr [rcx + r8*8 + 0x48], eax
14213d2fd  mov      eax, dword ptr [rsi + rdx + 0x48]
14213d301  add      rsi, 0x50
14213d305  mov      dword ptr [rcx + r8*8 + 0x48], eax
14213d30a  lea      rdx, [rip + 0xe3d6ef]
14213d311  mov      rax, qword ptr [rdi + 0xe0]
14213d318  mov      dword ptr [rax + r8*8 + 0x48], r9d
14213d31d  mov      rax, qword ptr [rsp + 0x30]
14213d322  mov      word ptr [rax], r9w
14213d326  add      rax, r13
14213d329  mov      qword ptr [rsp + 0x30], rax
14213d32e  cmp      r12d, dword ptr [rdi + 0x104]
14213d335  jl       0x14213d132
14213d33b  mov      r13, qword ptr [rsp + 0x60]
14213d340  movss    xmm10, dword ptr [rip + 0xe4718f]
14213d349  xor      r12d, r12d
14213d34c  movss    xmm9, dword ptr [rip + 0xe43b0b]
14213d355  cmp      dword ptr [rdi + 0x114], r12d
14213d35c  jle      0x14213d555
14213d362  lea      r14, [rdi + 0xb0]
14213d369  xor      r15d, r15d
14213d36c  nop      dword ptr [rax]
14213d370  mov      rbx, qword ptr [rdi + 0x108]
14213d377  mov      rcx, r14
14213d37a  call     0x142136130
14213d37f  mov      r14, qword ptr [r14]
14213d382  movsxd   r11, eax
14213d385  imul     rsi, r11, 0xb0
14213d38c  lea      r10, [r14 + 0x20]
14213d390  add      r10, rsi
14213d393  mov      word ptr [rsi + r14 + 0x58], 0
14213d39b  movups   xmm0, xmmword ptr [r15 + rbx]
14213d3a0  movups   xmmword ptr [rsi + r14], xmm0
14213d3a5  movups   xmm1, xmmword ptr [r15 + rbx + 0x10]
14213d3ab  movups   xmmword ptr [rsi + r14 + 0x10], xmm1
14213d3b1  movups   xmm0, xmmword ptr [r15 + rbx + 0x20]
14213d3b7  movups   xmmword ptr [r10], xmm0
14213d3bb  movups   xmm1, xmmword ptr [r15 + rbx + 0x30]
14213d3c1  movups   xmmword ptr [r10 + 0x10], xmm1
14213d3c6  movups   xmm0, xmmword ptr [r15 + rbx + 0x40]
14213d3cc  movups   xmmword ptr [r10 + 0x20], xmm0
14213d3d1  mov      rax, qword ptr [r15 + rbx + 0x50]
14213d3d6  mov      qword ptr [rsi + r14 + 0x90], rax
14213d3de  mov      eax, dword ptr [r15 + rbx + 0x58]
14213d3e3  mov      dword ptr [rsi + r14 + 0x98], eax
14213d3eb  movzx    eax, byte ptr [r15 + rbx + 0x5c]
14213d3f1  mov      byte ptr [rsi + r14 + 0x9c], al
14213d3f9  xor      eax, eax
14213d3fb  mov      qword ptr [r15 + rbx + 0x50], rax
14213d400  mov      r9d, eax
14213d403  mov      dword ptr [r15 + rbx + 0x58], eax
14213d408  mov      byte ptr [r15 + rbx + 0x5c], al
14213d40d  cmp      dword ptr [rsi + r14 + 0x98], eax
14213d415  jle      0x14213d44d
14213d417  mov      r8d, eax
14213d41a  nop      word ptr [rax + rax]
14213d420  mov      rdx, qword ptr [rsi + r14 + 0x90]
14213d428  lea      r8, [r8 + 2]
14213d42c  inc      r9d
14213d42f  movzx    eax, word ptr [r8 + rdx - 2]
14213d435  movzx    ecx, word ptr [r13 + rax*2]
14213d43b  mov      word ptr [r8 + rdx - 2], cx
14213d441  cmp      r9d, dword ptr [rsi + r14 + 0x98]
14213d449  jl       0x14213d420
14213d44b  xor      eax, eax
14213d44d  movss    xmm0, dword ptr [rdi + 0x3c]
14213d452  lea      rdx, [rsp + 0x70]
14213d457  movss    xmm1, dword ptr [rdi + 0x40]
14213d45c  mov      ecx, 0x100
14213d461  cmp      byte ptr [rdi + 0x78], 0
14213d465  mulss    xmm0, xmm9
14213d46a  mov      qword ptr [rsp + 0x70], rax
14213d46f  mov      eax, 0x20
14213d474  cmovne   ax, cx
14213d478  movss    dword ptr [rbp - 0x64], xmm1
14213d47d  movss    xmm1, dword ptr [rdi + 0x50]
14213d482  mov      rcx, qword ptr [rdi + 0xa0]
14213d489  movss    dword ptr [rbp - 0x4c], xmm0
14213d48e  movss    xmm0, dword ptr [rdi + 0x44]
14213d493  movss    dword ptr [rbp - 0x60], xmm0
14213d498  movss    xmm0, dword ptr [rdi + 0x48]
14213d49d  movss    dword ptr [rbp - 0x70], xmm0
14213d4a2  movss    xmm0, dword ptr [rdi + 0x4c]
14213d4a7  movss    dword ptr [rbp - 0x6c], xmm0
14213d4ac  movss    xmm0, dword ptr [rdi + 0x5c]
14213d4b1  movss    dword ptr [rbp - 0x68], xmm1
14213d4b6  movss    xmm1, dword ptr [rdi + 0x58]
14213d4bb  mov      word ptr [rbp - 0x38], ax
14213d4bf  movzx    eax, word ptr [rdi + 0xa]
14213d4c3  movss    dword ptr [rbp - 0x3c], xmm0
14213d4c8  movss    dword ptr [rbp - 0x40], xmm1
14213d4cd  mov      qword ptr [rsp + 0x78], 0x42c80000
14213d4d6  mov      word ptr [rbp - 0x80], 1
14213d4dc  mov      qword ptr [rbp - 0x7c], 0xffffffffffffffff
14213d4e4  mov      dword ptr [rbp - 0x34], 0
14213d4eb  mov      qword ptr [rbp - 0x5c], 0x3f800000
14213d4f3  mov      dword ptr [rbp - 0x54], 0
14213d4fa  mov      dword ptr [rbp - 0x50], 0x3f800000
14213d501  mov      dword ptr [rbp - 0x48], 0x3dcccccd
14213d508  mov      dword ptr [rbp - 0x44], 0x7f7fffff
14213d50f  mov      dword ptr [rbp - 0x30], 0xffff0000
14213d516  mov      dword ptr [rbp - 0x2c], 0x3000100
14213d51d  mov      dword ptr [rbp - 0x28], 0x3f800000
14213d524  mov      qword ptr [rbp - 0x20], r10
14213d528  mov      word ptr [rbp - 0x36], ax
14213d52c  mov      dword ptr [rbp - 0x74], r11d
14213d530  call     0x142cb3940
14213d535  mov      qword ptr [rsi + r14 + 0x50], rax
14213d53a  inc      r12d
14213d53d  add      r15, 0x60
14213d541  lea      r14, [rdi + 0xb0]
14213d548  cmp      r12d, dword ptr [rdi + 0x114]
14213d54f  jl       0x14213d370
14213d555  xor      r12d, r12d
14213d558  mov      dword ptr [rdi + 0x114], r12d
14213d55f  cmp      dword ptr [rdi + 0x110], r12d
14213d566  jge      0x14213d5a7
14213d568  mov      rcx, qword ptr [rdi + 0x108]
14213d56f  mov      dword ptr [rdi + 0x110], r12d
14213d576  call     0x142cadf00
14213d57b  mov      eax, dword ptr [rdi + 0x110]
14213d581  lea      r8, [rip + 0xe3d478]
14213d588  xor      r9d, r9d
14213d58b  mov      qword ptr [rsp + 0x20], r8
14213d590  mov      edx, 0x10
14213d595  lea      ecx, [rax + rax*2]
14213d598  shl      ecx, 5
14213d59b  call     0x142cadee0
14213d5a0  mov      qword ptr [rdi + 0x108], rax
14213d5a7  mov      dword ptr [rsp + 0x40], r12d
14213d5ac  cmp      dword ptr [rdi + 0x124], r12d
14213d5b3  jle      0x14213dbe5
### FUNC 0x14213d5b9 0x14213dbe5 len=1580
14213d5b9  movaps   xmmword ptr [rsp + 0x1e0], xmm6
14213d5c1  mov      rdx, r12
14213d5c4  movaps   xmmword ptr [rsp + 0x1d0], xmm7
14213d5cc  movaps   xmmword ptr [rsp + 0x1c0], xmm8
14213d5d5  movaps   xmm8, xmmword ptr [rsp + 0x50]
14213d5db  mov      qword ptr [rsp + 0x68], rdx
14213d5e0  mov      rsi, qword ptr [rdi + 0x118]
14213d5e7  add      rsi, rdx
14213d5ea  cmp      dword ptr [rdi + 0x224], 0xff
14213d5f4  jl       0x14213d71e
14213d5fa  mov      rcx, rsi
14213d5fd  call     0x142ced8f0
14213d602  cmp      dword ptr [rsi + 0x38], 0
14213d606  mov      ebx, r12d
14213d609  jle      0x14213d627
14213d60b  nop      dword ptr [rax + rax]
14213d610  movsxd   rcx, ebx
14213d613  shl      rcx, 6
14213d617  add      rcx, qword ptr [rsi + 0x30]
14213d61b  call     0x142cd7b20
14213d620  inc      ebx
14213d622  cmp      ebx, dword ptr [rsi + 0x38]
14213d625  jl       0x14213d610
14213d627  mov      rcx, qword ptr [rsi + 0x30]
14213d62b  call     0x142cadf00
14213d630  mov      r8d, dword ptr [rsi + 0xe8]
14213d637  mov      r10d, r12d
14213d63a  test     r8d, r8d
14213d63d  jle      0x14213d66e
14213d63f  mov      r9, r12
14213d642  mov      rdx, qword ptr [rsi + 0xe0]
14213d649  lea      r9, [r9 + 2]
14213d64d  inc      r10d
14213d650  movzx    eax, word ptr [rdx + r9 - 2]
14213d656  movzx    ecx, word ptr [r13 + rax*2]
14213d65c  mov      word ptr [rdx + r9 - 2], cx
14213d662  mov      r8d, dword ptr [rsi + 0xe8]
14213d669  cmp      r10d, r8d
14213d66c  jl       0x14213d642
14213d66e  mov      r9d, r12d
14213d671  test     r8d, r8d
14213d674  jle      0x14213d6d5
14213d676  mov      r10, r12
14213d679  nop      dword ptr [rax]
14213d680  mov      rax, qword ptr [rsi + 0xe0]
14213d687  mov      r8, qword ptr [rdi + 0xe0]
14213d68e  movzx    edx, word ptr [r10 + rax]
14213d693  lea      rax, [rdx + rdx*4]
14213d697  add      rax, rax
14213d69a  cmp      dword ptr [r8 + rax*8 + 0x48], edx
14213d69f  jne      0x14213d6c2
14213d6a1  movsxd   rax, edx
14213d6a4  lea      rcx, [rax + rax*4]
14213d6a8  mov      eax, dword ptr [rdi + 0xf4]
14213d6ae  add      rcx, rcx
14213d6b1  mov      dword ptr [r8 + rcx*8 + 0x48], eax
14213d6b6  dec      dword ptr [rdi + 0xe8]
14213d6bc  mov      dword ptr [rdi + 0xf4], edx
14213d6c2  mov      r8d, dword ptr [rsi + 0xe8]
14213d6c9  inc      r9d
14213d6cc  add      r10, 2
14213d6d0  cmp      r9d, r8d
14213d6d3  jl       0x14213d680
14213d6d5  cmp      byte ptr [rsi + 0xec], 0
14213d6dc  mov      rax, qword ptr [rsi + 0xe0]
14213d6e3  je       0x14213d6fc
14213d6e5  add      r8d, r8d
14213d6e8  lea      rcx, [rdi + 0x148]
14213d6ef  xor      r9d, r9d
14213d6f2  mov      rdx, rax
14213d6f5  call     0x142cee060
14213d6fa  jmp      0x14213d704
14213d6fc  mov      rcx, rax
14213d6ff  call     0x141baff90
14213d704  mov      qword ptr [rsi + 0xe0], r12
14213d70b  mov      dword ptr [rsi + 0xe8], r12d
14213d712  mov      byte ptr [rsi + 0xec], 0
14213d719  jmp      0x14213dba4
14213d71e  lea      rcx, [rdi + 0xc8]
14213d725  call     0x1421363a0
14213d72a  mov      r15, qword ptr [rdi + 0xc8]
14213d731  mov      r9d, r12d
14213d734  movsxd   rcx, eax
14213d737  imul     r14, rcx, 0xb0
14213d73e  mov      dword ptr [rsp + 0x30], eax
14213d742  mov      word ptr [r14 + r15 + 0x34], 0
14213d74a  movups   xmm0, xmmword ptr [rsi]
14213d74d  movups   xmmword ptr [r14 + r15], xmm0
14213d752  movups   xmm1, xmmword ptr [rsi + 0x10]
14213d756  movups   xmmword ptr [r14 + r15 + 0x10], xmm1
14213d75c  mov      ecx, dword ptr [rsi + 0x20]
14213d75f  mov      dword ptr [r14 + r15 + 0x20], ecx
14213d764  movzx    eax, byte ptr [rsi + 0x24]
14213d768  mov      byte ptr [r14 + r15 + 0x24], al
14213d76d  mov      eax, dword ptr [rsi + 0x28]
14213d770  mov      dword ptr [r14 + r15 + 0x28], eax
14213d775  mov      eax, dword ptr [rsi + 0xf0]
14213d77b  mov      dword ptr [r14 + r15 + 0xa0], eax
14213d783  mov      byte ptr [r14 + r15 + 0xa4], 0
14213d78c  movups   xmm0, xmmword ptr [rsi + 0xc0]
14213d793  movups   xmmword ptr [r14 + r15 + 0x70], xmm0
14213d799  mov      eax, dword ptr [rsi + 0xd0]
14213d79f  mov      dword ptr [r14 + r15 + 0x80], eax
14213d7a7  mov      rax, qword ptr [rsi + 0xe0]
14213d7ae  mov      qword ptr [r14 + r15 + 0x90], rax
14213d7b6  mov      eax, dword ptr [rsi + 0xe8]
14213d7bc  mov      dword ptr [r14 + r15 + 0x98], eax
14213d7c4  movzx    eax, byte ptr [rsi + 0xec]
14213d7cb  mov      byte ptr [r14 + r15 + 0x9c], al
14213d7d3  mov      qword ptr [rsi + 0xe0], r12
14213d7da  mov      dword ptr [rsi + 0xe8], r12d
14213d7e1  mov      byte ptr [rsi + 0xec], 0
14213d7e8  cmp      dword ptr [r14 + r15 + 0x98], 0
14213d7f1  jle      0x14213d82b
14213d7f3  mov      r8, r12
14213d7f6  nop      word ptr [rax + rax]
14213d800  mov      rdx, qword ptr [r14 + r15 + 0x90]
14213d808  lea      r8, [r8 + 2]
14213d80c  inc      r9d
14213d80f  movzx    eax, word ptr [r8 + rdx - 2]
14213d815  movzx    ecx, word ptr [r13 + rax*2]
14213d81b  mov      word ptr [r8 + rdx - 2], cx
14213d821  cmp      r9d, dword ptr [r14 + r15 + 0x98]
14213d829  jl       0x14213d800
14213d82b  movzx    ecx, word ptr [rdi + 0x9c]
14213d832  lea      rdx, [rsp + 0x70]
14213d837  mov      qword ptr [rbp - 0x6c], 0
14213d83f  mov      eax, 0xffffffff
14213d844  mov      dword ptr [rbp - 0x5c], eax
14213d847  mov      rax, qword ptr [rdi + 0x88]
14213d84e  mov      dword ptr [rbp - 0x64], 0x3f800000
14213d855  mov      dword ptr [rbp - 0x58], 0x10101
14213d85c  mov      word ptr [rbp - 0x54], 0
14213d862  mov      qword ptr [rbp - 0x50], r12
14213d866  mov      byte ptr [rbp - 0x52], 1
14213d86a  mov      byte ptr [rbp - 0x70], 0
14213d86e  movups   xmm0, xmmword ptr [rsi + 0x50]
14213d872  movaps   xmmword ptr [rsp + 0x70], xmm0
14213d877  movups   xmm1, xmmword ptr [rsi + 0x40]
14213d87b  movss    xmm0, dword ptr [rdi + 0x54]
14213d880  movss    dword ptr [rbp - 0x60], xmm0
14213d885  movaps   xmmword ptr [rbp - 0x80], xmm1
14213d889  mov      qword ptr [rbp - 0x48], rax
14213d88d  call     0x142cc3d90
14213d892  mov      qword ptr [r14 + r15 + 0x2c], rax
14213d897  cmp      dword ptr [rsi + 0x38], 0
14213d89b  jle      0x14213d9de
14213d8a1  mov      r13d, dword ptr [rsp + 0x30]
14213d8a6  nop      word ptr [rax + rax]
14213d8b0  movaps   xmm0, xmmword ptr [rip + 0xe47149]
14213d8b7  xor      eax, eax
14213d8b9  movaps   xmm1, xmmword ptr [rip + 0xe4f490]
14213d8c0  mov      edx, 0xffffffff
14213d8c5  mov      rcx, qword ptr [rsi + 0x30]
14213d8c9  movaps   xmmword ptr [rbp + 0x60], xmm0
14213d8cd  movss    xmm0, dword ptr [rdi + 0x3c]
14213d8d2  mulss    xmm0, xmm9
14213d8d7  mov      qword ptr [rbp - 0x10], rax
14213d8db  mov      word ptr [rbp + 0x4c], ax
14213d8df  mov      dword ptr [rbp + 0x2c], eax
14213d8e2  mov      eax, 0x100
14213d8e7  movss    dword ptr [rbp + 0x34], xmm0
14213d8ec  movss    xmm0, dword ptr [rdi + 0x44]
14213d8f1  movss    dword ptr [rbp + 0x20], xmm0
14213d8f6  movss    xmm0, dword ptr [rdi + 0x48]
14213d8fb  movaps   xmmword ptr [rbp + 0x70], xmm1
14213d8ff  movss    xmm1, dword ptr [rdi + 0x40]
14213d904  mov      word ptr [rbp + 0x48], ax
14213d908  movzx    eax, word ptr [rdi + 8]
14213d90c  movss    dword ptr [rbp + 0x10], xmm0
14213d911  movss    xmm0, dword ptr [rdi + 0x4c]
14213d916  movss    dword ptr [rbp + 0x1c], xmm1
14213d91b  movss    xmm1, dword ptr [rdi + 0x50]
14213d920  mov      word ptr [rbp + 0x4a], ax
14213d924  movzx    eax, word ptr [rdi + 0xa8]
14213d92b  movss    dword ptr [rbp + 0x14], xmm0
14213d930  movss    xmm0, dword ptr [rdi + 0x5c]
14213d935  movss    dword ptr [rbp + 0x18], xmm1
14213d93a  movss    xmm1, dword ptr [rdi + 0x58]
14213d93f  mov      word ptr [rbp + 0x4e], ax
14213d943  movzx    eax, word ptr [rdi + 0xaa]
14213d94a  mov      dword ptr [rbp + 4], edx
14213d94d  mov      dword ptr [rbp + 0xc], edx
14213d950  lea      rdx, [rbp - 0x10]
14213d954  movsxd   rbx, r12d
14213d957  shl      rbx, 6
14213d95b  add      rcx, rbx
14213d95e  movss    dword ptr [rbp + 0x44], xmm0
14213d963  mov      qword ptr [rbp + 0x58], rcx
14213d967  mov      rcx, qword ptr [r14 + r15 + 0x2c]
14213d96c  movss    dword ptr [rbp + 0x40], xmm1
14213d971  mov      qword ptr [rbp - 8], 0x42c80000
14213d979  mov      word ptr [rbp], 1
14213d97f  mov      qword ptr [rbp + 0x24], 0x3f800000
14213d987  mov      dword ptr [rbp + 0x30], 0x3f800000
14213d98e  mov      dword ptr [rbp + 0x38], 0x3dcccccd
14213d995  mov      dword ptr [rbp + 0x3c], 0x7f7fffff
14213d99c  mov      dword ptr [rbp + 0x52], 0x100ffff
14213d9a3  mov      word ptr [rbp + 0x56], 0x200
14213d9a9  mov      dword ptr [rbp + 0x80], 0x3f800000
14213d9b3  mov      word ptr [rbp + 0x50], ax
14213d9b7  mov      dword ptr [rbp + 8], r13d
14213d9bb  call     0x142cb3940
14213d9c0  mov      rcx, qword ptr [rsi + 0x30]
14213d9c4  add      rcx, rbx
14213d9c7  call     0x142cd7b20
14213d9cc  inc      r12d
14213d9cf  cmp      r12d, dword ptr [rsi + 0x38]
14213d9d3  jl       0x14213d8b0
14213d9d9  mov      r13, qword ptr [rsp + 0x60]
14213d9de  mov      rcx, qword ptr [rsi + 0x30]
14213d9e2  call     0x142cadf00
14213d9e7  cmp      byte ptr [rsi + 0x60], 0
14213d9eb  je       0x14213da3f
14213d9ed  mov      rcx, qword ptr [r14 + r15 + 0x2c]
14213d9f2  call     0x142cb3e00
14213d9f7  subps    xmm0, xmmword ptr [rsi + 0x70]
14213d9fb  movups   xmm2, xmmword ptr [rsi + 0x90]
14213da02  lea      r8, [rsp + 0x50]
14213da07  mov      rcx, qword ptr [r14 + r15 + 0x2c]
14213da0c  lea      rdx, [rsp + 0x30]
14213da11  movaps   xmm1, xmm2
14213da14  movaps   xmmword ptr [rsp + 0x50], xmm2
14213da19  shufps   xmm1, xmm2, 0xc9
14213da1d  mulps    xmm1, xmm0
14213da20  shufps   xmm0, xmm0, 0xc9
14213da24  mulps    xmm0, xmm2
14213da27  subps    xmm0, xmm1
14213da2a  shufps   xmm0, xmm0, 0xc9
14213da2e  addps    xmm0, xmmword ptr [rsi + 0x80]
14213da35  movaps   xmmword ptr [rsp + 0x30], xmm0
14213da3a  call     0x142cb50e0
14213da3f  movups   xmm0, xmmword ptr [rsi + 0xb0]
14213da46  movaps   xmmword ptr [rsp + 0x30], xmm0
14213da4b  movss    xmm0, dword ptr [rsp + 0x30]
14213da51  ucomiss  xmm0, dword ptr [rip + 0x114f2e8]
14213da58  mov      dword ptr [rsp + 0x3c], 0
14213da60  jne      0x14213da84
14213da62  movss    xmm0, dword ptr [rsp + 0x34]
14213da68  ucomiss  xmm0, dword ptr [rip + 0x114f2d5]
14213da6f  jne      0x14213da84
14213da71  movss    xmm0, dword ptr [rsp + 0x38]
14213da77  ucomiss  xmm0, dword ptr [rip + 0x114f2ca]
14213da7e  je       0x14213db9b
14213da84  movups   xmm2, xmmword ptr [rsi + 0x40]
14213da88  movaps   xmm6, xmm10
14213da8c  movups   xmm0, xmmword ptr [rsi + 0xa0]
14213da93  movaps   xmm3, xmm2
14213da96  mov      rcx, qword ptr [r14 + r15 + 0x2c]
14213da9b  movaps   xmmword ptr [rsp + 0x50], xmm0
14213daa0  shufps   xmm3, xmm2, 0xd2
14213daa4  shufps   xmm2, xmm2, 0xc9
14213daa8  mov      qword ptr [rsp + 0x58], 0
14213dab1  movaps   xmm4, xmmword ptr [rsp + 0x50]
14213dab6  movaps   xmm1, xmm4
14213dab9  movaps   xmm0, xmm4
14213dabc  shufps   xmm1, xmm4, 0xd2
14213dac0  shufps   xmm0, xmm4, 0xc9
14213dac4  mulps    xmm1, xmm2
14213dac7  mulps    xmm0, xmm3
14213daca  subps    xmm1, xmm0
14213dacd  movss    xmm0, dword ptr [rsi + 0x4c]
14213dad2  shufps   xmm0, xmm0, 0
14213dad6  mulps    xmm0, xmm4
14213dad9  addps    xmm1, xmm0
14213dadc  movaps   xmm7, xmm1
14213dadf  shufps   xmm7, xmm1, 0xd2
14213dae3  mulps    xmm7, xmm2
14213dae6  shufps   xmm1, xmm1, 0xc9
14213daea  mulps    xmm1, xmm3
14213daed  subps    xmm7, xmm1
14213daf0  mulps    xmm7, xmmword ptr [rip + 0x114f289]
14213daf7  addps    xmm7, xmm4
14213dafa  addps    xmm7, xmmword ptr [rsi + 0x50]
14213dafe  call     0x142cb3e80
14213db03  mov      rbx, rax
14213db06  shr      rax, 0x30
14213db0a  cmp      eax, 0xffff
14213db0f  jne      0x14213db22
14213db11  cmp      ebx, -1
14213db14  jne      0x14213db22
14213db16  mov      rax, rbx
14213db19  shr      rax, 0x20
14213db1d  test     ax, ax
14213db20  je       0x14213db6b
14213db22  lea      rdx, [rsp + 0x50]
14213db27  movaps   xmmword ptr [rsp + 0x50], xmm7
14213db2c  mov      rcx, rbx
14213db2f  call     0x142cb9a50
14213db34  movaps   xmm2, xmm7
14213db37  subps    xmm2, xmm0
14213db3a  mulps    xmm2, xmm2
14213db3d  movaps   xmm3, xmm2
14213db40  movaps   xmm1, xmm2
14213db43  shufps   xmm3, xmm2, 0x55
14213db47  shufps   xmm1, xmm2, 0
14213db4b  addps    xmm3, xmm1
14213db4e  shufps   xmm2, xmm2, 0xaa
14213db52  addps    xmm3, xmm2
14213db55  comiss   xmm3, xmm6
14213db58  jae      0x14213db61
14213db5a  movaps   xmm8, xmm0
14213db5e  movaps   xmm6, xmm3
14213db61  mov      rcx, rbx
14213db64  call     0x142cb46b0
14213db69  jmp      0x14213db03
14213db6b  movss    xmm0, dword ptr [rdi + 0x40]
14213db70  lea      r8, [rsp + 0x50]
14213db75  mov      rcx, qword ptr [r14 + r15 + 0x2c]
14213db7a  lea      rdx, [rsp + 0x30]
14213db7f  shufps   xmm0, xmm0, 0
14213db83  mov      r9b, 1
14213db86  mulps    xmm0, xmmword ptr [rsp + 0x30]
14213db8b  movaps   xmmword ptr [rsp + 0x50], xmm8
14213db91  movaps   xmmword ptr [rsp + 0x30], xmm0
14213db96  call     0x142cb34f0
14213db9b  inc      dword ptr [rdi + 0x224]
14213dba1  xor      r12d, r12d
14213dba4  mov      ecx, dword ptr [rsp + 0x40]
14213dba8  mov      eax, 0x100
14213dbad  mov      rdx, qword ptr [rsp + 0x68]
14213dbb2  inc      ecx
14213dbb4  add      rdx, rax
14213dbb7  mov      dword ptr [rsp + 0x40], ecx
14213dbbb  mov      qword ptr [rsp + 0x68], rdx
14213dbc0  cmp      ecx, dword ptr [rdi + 0x124]
14213dbc6  jl       0x14213d5e0
14213dbcc  movaps   xmm8, xmmword ptr [rsp + 0x1c0]
14213dbd5  movaps   xmm7, xmmword ptr [rsp + 0x1d0]
14213dbdd  movaps   xmm6, xmmword ptr [rsp + 0x1e0]
### FUNC 0x14213dbe5 0x14213dc1f len=58
14213dbe5  cmp      dword ptr [rdi + 0x120], 0
14213dbec  movaps   xmm10, xmmword ptr [rsp + 0x1a0]
14213dbf5  movaps   xmm9, xmmword ptr [rsp + 0x1b0]
14213dbfe  mov      r15, qword ptr [rsp + 0x238]
14213dc06  mov      r14, qword ptr [rsp + 0x230]
14213dc0e  mov      rsi, qword ptr [rsp + 0x228]
14213dc16  mov      dword ptr [rdi + 0x124], r12d
14213dc1d  jge      0x14213dc60
### FUNC 0x14213dc1f 0x14213dcdf len=192
14213dc1f  mov      rcx, qword ptr [rdi + 0x118]
14213dc26  mov      dword ptr [rdi + 0x120], r12d
14213dc2d  call     0x142cadf00
14213dc32  mov      ecx, dword ptr [rdi + 0x120]
14213dc38  lea      rbx, [rip + 0xe3cdc1]
14213dc3f  shl      ecx, 8
14213dc42  xor      r9d, r9d
14213dc45  mov      r8, rbx
14213dc48  mov      qword ptr [rsp + 0x20], rbx
14213dc4d  mov      edx, 0x10
14213dc52  call     0x142cadee0
14213dc57  mov      qword ptr [rdi + 0x118], rax
14213dc5e  jmp      0x14213dc67
14213dc60  lea      rbx, [rip + 0xe3cd99]
14213dc67  cmp      dword ptr [rdi + 0x100], 0
14213dc6e  mov      dword ptr [rdi + 0x104], r12d
14213dc75  jge      0x14213dcb2
14213dc77  mov      rcx, qword ptr [rdi + 0xf8]
14213dc7e  mov      dword ptr [rdi + 0x100], r12d
14213dc85  call     0x142cadf00
14213dc8a  mov      eax, dword ptr [rdi + 0x100]
14213dc90  xor      r9d, r9d
14213dc93  mov      r8, rbx
14213dc96  mov      qword ptr [rsp + 0x20], rbx
14213dc9b  mov      edx, 0x10
14213dca0  lea      ecx, [rax + rax*4]
14213dca3  shl      ecx, 4
14213dca6  call     0x142cadee0
14213dcab  mov      qword ptr [rdi + 0xf8], rax
14213dcb2  mov      rdx, r13
14213dcb5  lea      rcx, [rdi + 0x1d0]
14213dcbc  call     0x142cee300
14213dcc1  mov      rcx, qword ptr [rbp + 0x90]
14213dcc8  xor      rcx, rsp
14213dccb  call     0x1426c3d40
14213dcd0  add      rsp, 0x1f0
14213dcd7  pop      r13
14213dcd9  pop      r12
14213dcdb  pop      rdi
14213dcdc  pop      rbx
14213dcdd  pop      rbp
14213dcde  ret      
### FUNC 0x14213dce0 0x14213dcef len=15
14213dce0  sub      rsp, 0x28
14213dce4  cmp      qword ptr [rcx + 8], 1
14213dce9  jne      0x14213dd74
### FUNC 0x14213dcef 0x14213dd74 len=133
14213dcef  mov      qword ptr [rsp + 0x30], rbx
14213dcf4  mov      qword ptr [rsp + 0x20], rdi
14213dcf9  mov      rdi, qword ptr [rcx]
14213dcfc  mov      eax, dword ptr [rdi + 0xc]
14213dcff  mov      edx, dword ptr [rdi + 8]
14213dd02  add      eax, eax
14213dd04  sar      eax, 1
14213dd06  inc      edx
14213dd08  cmp      edx, eax
14213dd0a  jle      0x14213dd1c
14213dd0c  mov      rcx, rdi
14213dd0f  call     0x14146dc50
14213dd14  test     al, al
14213dd16  jne      0x14213dd1c
14213dd18  xor      ebx, ebx
14213dd1a  jmp      0x14213dd53
14213dd1c  movsxd   rax, dword ptr [rdi + 8]
14213dd20  lea      rdx, [rip + 0x10bb931]
14213dd27  xor      ebx, ebx
14213dd29  lea      rcx, [rax + rax*2]
14213dd2d  mov      rax, qword ptr [rdi]
14213dd30  mov      qword ptr [rax + rcx*8 + 8], rbx
14213dd35  mov      qword ptr [rax + rcx*8 + 0x10], rbx
14213dd3a  mov      qword ptr [rax + rcx*8], rdx
14213dd3e  movsxd   rcx, dword ptr [rdi + 8]
14213dd42  lea      eax, [rcx + 1]
14213dd45  mov      dword ptr [rdi + 8], eax
14213dd48  lea      rcx, [rcx + rcx*2]
14213dd4c  mov      rax, qword ptr [rdi]
14213dd4f  lea      rbx, [rax + rcx*8]
14213dd53  mov      rdx, rbx
14213dd56  lea      rcx, [rip + 0x1db4e43]
14213dd5d  call     0x1421cdfd0
14213dd62  mov      rdi, qword ptr [rsp + 0x20]
14213dd67  mov      rax, rbx
14213dd6a  mov      rbx, qword ptr [rsp + 0x30]
14213dd6f  add      rsp, 0x28
14213dd73  ret      
### FUNC 0x14213dd74 0x14213dd7b len=7
14213dd74  xor      eax, eax
14213dd76  add      rsp, 0x28
14213dd7a  ret      
### FUNC 0x14213dd80 0x14213dfb7 len=567
14213dd80  mov      qword ptr [rsp + 8], rbx
14213dd85  mov      qword ptr [rsp + 0x10], rsi
14213dd8a  push     rdi
14213dd8b  sub      rsp, 0x20
14213dd8f  xor      esi, esi
14213dd91  mov      rbx, rcx
14213dd94  mov      edi, esi
14213dd96  nop      word ptr [rax + rax]
14213dda0  mov      rdx, qword ptr [rbx + 0x50]
14213dda4  mov      rcx, qword ptr [rbx + 0x58]
14213dda8  cmp      rcx, 1
14213ddac  lea      rax, [rdx + 8]
14213ddb0  cmovne   rax, rdx
14213ddb4  cmp      edi, dword ptr [rax]
14213ddb6  jge      0x14213de1e
14213ddb8  test     rcx, rcx
14213ddbb  jne      0x14213dde9
14213ddbd  xor      edx, edx
14213ddbf  mov      qword ptr [rbx + 0x58], 1
14213ddc7  mov      ecx, 0x10
14213ddcc  call     0x141baff30
14213ddd1  mov      rdx, rax
14213ddd4  test     rax, rax
14213ddd7  je       0x14213dde2
14213ddd9  mov      qword ptr [rax], rsi
14213dddc  mov      qword ptr [rax + 8], rsi
14213dde0  jmp      0x14213dde5
14213dde2  mov      rdx, rsi
14213dde5  mov      qword ptr [rbx + 0x50], rdx
14213dde9  cmp      qword ptr [rbx + 0x58], 1
14213ddee  lea      rax, [rdx + 8]
14213ddf2  mov      r8, qword ptr [rbx + 0x60]
14213ddf6  cmovne   rdx, rax
14213ddfa  movsxd   rax, edi
14213ddfd  lea      rcx, [rax + rax*2]
14213de01  mov      rax, qword ptr [rdx]
14213de04  lea      rcx, [rcx + 1]
14213de08  mov      edx, 8
14213de0d  lea      rcx, [rax + rcx*8]
14213de11  call     0x141c697a0
14213de16  mov      qword ptr [rbx + 0x60], rax
14213de1a  inc      edi
14213de1c  jmp      0x14213dda0
14213de1e  mov      edi, esi
14213de20  mov      rdx, qword ptr [rbx + 8]
14213de24  mov      rcx, qword ptr [rbx + 0x10]
14213de28  cmp      rcx, 1
14213de2c  lea      rax, [rdx + 8]
14213de30  cmovne   rax, rdx
14213de34  cmp      edi, dword ptr [rax]
14213de36  jge      0x14213de9e
14213de38  test     rcx, rcx
14213de3b  jne      0x14213de69
14213de3d  xor      edx, edx
14213de3f  mov      qword ptr [rbx + 0x10], 1
14213de47  mov      ecx, 0x10
14213de4c  call     0x141baff30
14213de51  mov      rdx, rax
14213de54  test     rax, rax
14213de57  je       0x14213de62
14213de59  mov      qword ptr [rax], rsi
14213de5c  mov      qword ptr [rax + 8], rsi
14213de60  jmp      0x14213de65
14213de62  mov      rdx, rsi
14213de65  mov      qword ptr [rbx + 8], rdx
14213de69  cmp      qword ptr [rbx + 0x10], 1
14213de6e  lea      rax, [rdx + 8]
14213de72  mov      r8, qword ptr [rbx + 0x18]
14213de76  cmovne   rdx, rax
14213de7a  movsxd   rax, edi
14213de7d  lea      rcx, [rax + rax*2]
14213de81  mov      rax, qword ptr [rdx]
14213de84  lea      rcx, [rcx + 1]
14213de88  mov      edx, 8
14213de8d  lea      rcx, [rax + rcx*8]
14213de91  call     0x141c697a0
14213de96  mov      qword ptr [rbx + 0x18], rax
14213de9a  inc      edi
14213de9c  jmp      0x14213de20
14213de9e  mov      edi, esi
14213dea0  mov      rdx, qword ptr [rbx + 0x28]
14213dea4  mov      rcx, qword ptr [rbx + 0x30]
14213dea8  cmp      rcx, 1
14213deac  lea      rax, [rdx + 8]
14213deb0  cmovne   rax, rdx
14213deb4  cmp      edi, dword ptr [rax]
14213deb6  jge      0x14213df1e
14213deb8  test     rcx, rcx
14213debb  jne      0x14213dee9
14213debd  xor      edx, edx
14213debf  mov      qword ptr [rbx + 0x30], 1
14213dec7  mov      ecx, 0x10
14213decc  call     0x141baff30
14213ded1  mov      rdx, rax
14213ded4  test     rax, rax
14213ded7  je       0x14213dee2
14213ded9  mov      qword ptr [rax], rsi
14213dedc  mov      qword ptr [rax + 8], rsi
14213dee0  jmp      0x14213dee5
14213dee2  mov      rdx, rsi
14213dee5  mov      qword ptr [rbx + 0x28], rdx
14213dee9  cmp      qword ptr [rbx + 0x30], 1
14213deee  lea      rax, [rdx + 8]
14213def2  mov      r8, qword ptr [rbx + 0x38]
14213def6  cmovne   rdx, rax
14213defa  movsxd   rax, edi
14213defd  lea      rcx, [rax + rax*2]
14213df01  mov      rax, qword ptr [rdx]
14213df04  lea      rcx, [rcx + 1]
14213df08  mov      edx, 8
14213df0d  lea      rcx, [rax + rcx*8]
14213df11  call     0x141c697a0
14213df16  mov      qword ptr [rbx + 0x38], rax
14213df1a  inc      edi
14213df1c  jmp      0x14213dea0
14213df1e  mov      edi, esi
14213df20  mov      rdx, qword ptr [rbx + 0x70]
14213df24  mov      rcx, qword ptr [rbx + 0x78]
14213df28  cmp      rcx, 1
14213df2c  lea      rax, [rdx + 8]
14213df30  cmovne   rax, rdx
14213df34  cmp      edi, dword ptr [rax]
14213df36  jge      0x14213dfa7
14213df38  test     rcx, rcx
14213df3b  jne      0x14213df69
14213df3d  xor      edx, edx
14213df3f  mov      qword ptr [rbx + 0x78], 1
14213df47  mov      ecx, 0x10
14213df4c  call     0x141baff30
14213df51  mov      rdx, rax
14213df54  test     rax, rax
14213df57  je       0x14213df62
14213df59  mov      qword ptr [rax], rsi
14213df5c  mov      qword ptr [rax + 8], rsi
14213df60  jmp      0x14213df65
14213df62  mov      rdx, rsi
14213df65  mov      qword ptr [rbx + 0x70], rdx
14213df69  cmp      qword ptr [rbx + 0x78], 1
14213df6e  lea      rax, [rdx + 8]
14213df72  mov      r8, qword ptr [rbx + 0x80]
14213df79  cmovne   rdx, rax
14213df7d  movsxd   rax, edi
14213df80  lea      rcx, [rax + rax*2]
14213df84  mov      rax, qword ptr [rdx]
14213df87  lea      rcx, [rcx + 1]
14213df8b  mov      edx, 8
14213df90  lea      rcx, [rax + rcx*8]
14213df94  call     0x141c697a0
14213df99  mov      qword ptr [rbx + 0x80], rax
14213dfa0  inc      edi
14213dfa2  jmp      0x14213df20
14213dfa7  mov      rbx, qword ptr [rsp + 0x30]
14213dfac  mov      rsi, qword ptr [rsp + 0x38]
14213dfb1  add      rsp, 0x20
14213dfb5  pop      rdi
14213dfb6  ret      
### FUNC 0x14213dfc0 0x14213dfe9 len=41
14213dfc0  push     rsi
14213dfc2  push     rdi
14213dfc3  push     r14
14213dfc5  sub      rsp, 0x40
14213dfc9  xor      r14d, r14d
14213dfcc  movaps   xmmword ptr [rsp + 0x20], xmm7
14213dfd1  mov      rdi, rdx
14213dfd4  movss    xmm7, dword ptr [rip + 0xe3cb08]
14213dfdc  mov      rsi, rcx
14213dfdf  cmp      dword ptr [rdx + 8], r14d
14213dfe3  jle      0x14213e17a
### FUNC 0x14213dfe9 0x14213e10d len=292
14213dfe9  mov      qword ptr [rsp + 0x60], rbx
14213dfee  xor      ebx, ebx
14213dff0  mov      qword ptr [rsp + 0x70], rbp
14213dff5  movaps   xmmword ptr [rsp + 0x30], xmm6
14213dffa  xorps    xmm6, xmm6
14213dffd  nop      dword ptr [rax]
14213e000  mov      rax, qword ptr [rdi]
14213e003  mov      rbp, qword ptr [rbx + rax + 0x10]
14213e008  test     rbp, rbp
14213e00b  je       0x14213e0e4
14213e011  comiss   xmm6, dword ptr [rbx + rax + 8]
14213e016  jae      0x14213e0e4
14213e01c  cmp      byte ptr [rbp + 0x18], 0
14213e020  je       0x14213e0e4
14213e026  lea      rcx, [rsi + 8]
14213e02a  call     0x14213dce0
14213e02f  mov      rcx, qword ptr [rdi]
14213e032  mov      rdx, qword ptr [rbx + rcx]
14213e036  mov      qword ptr [rax + 8], rdx
14213e03a  mov      rcx, qword ptr [rdi]
14213e03d  mov      edx, dword ptr [rbx + rcx + 0xc]
14213e041  lea      rcx, [rsi + 0x28]
14213e045  mov      dword ptr [rax + 0x10], edx
14213e048  call     0x14213dce0
14213e04d  mov      rcx, qword ptr [rdi]
14213e050  mov      rdx, qword ptr [rbx + rcx]
14213e054  mov      qword ptr [rax + 8], rdx
14213e058  mov      rcx, qword ptr [rdi]
14213e05b  mov      edx, dword ptr [rbx + rcx + 0xc]
14213e05f  mov      dword ptr [rax + 0x10], edx
14213e062  mov      rax, qword ptr [rdi]
14213e065  cmp      dword ptr [rbx + rax + 0xc], 0
14213e06a  movss    xmm7, dword ptr [rbx + rax + 8]
14213e070  jne      0x14213e090
14213e072  lea      rcx, [rsi + 0x50]
14213e076  call     0x14213dce0
14213e07b  mov      rcx, qword ptr [rdi]
14213e07e  mov      rdx, qword ptr [rbx + rcx]
14213e082  mov      qword ptr [rax + 8], rdx
14213e086  mov      rcx, qword ptr [rdi]
14213e089  mov      edx, dword ptr [rbx + rcx + 0xc]
14213e08d  mov      dword ptr [rax + 0x10], edx
14213e090  lea      rcx, [rbp + 8]
14213e094  mov      qword ptr [rsp + 0x68], 6
14213e09d  lea      rdx, [rsp + 0x68]
14213e0a2  call     0x140599970
14213e0a7  test     rax, rax
14213e0aa  je       0x14213e0e4
14213e0ac  lea      rdx, [rax + 0x30]
14213e0b0  mov      rcx, rax
14213e0b3  call     0x14131efb0
14213e0b8  test     al, al
14213e0ba  jne      0x14213e0c6
14213e0bc  mov      rax, qword ptr [rdi]
14213e0bf  cmp      dword ptr [rbx + rax + 0xc], 0
14213e0c4  jne      0x14213e0e4
14213e0c6  lea      rcx, [rsi + 0x70]
14213e0ca  call     0x14213dce0
14213e0cf  mov      rcx, qword ptr [rdi]
14213e0d2  mov      rdx, qword ptr [rbx + rcx]
14213e0d6  mov      qword ptr [rax + 8], rdx
14213e0da  mov      rcx, qword ptr [rdi]
14213e0dd  mov      edx, dword ptr [rbx + rcx + 0xc]
14213e0e1  mov      dword ptr [rax + 0x10], edx
14213e0e4  inc      r14d
14213e0e7  add      rbx, 0x18
14213e0eb  cmp      r14d, dword ptr [rdi + 8]
14213e0ef  jl       0x14213e000
14213e0f5  comiss   xmm7, dword ptr [rip + 0xe3c9e8]
14213e0fc  mov      rbp, qword ptr [rsp + 0x70]
14213e101  mov      rbx, qword ptr [rsp + 0x60]
14213e106  movaps   xmm6, xmmword ptr [rsp + 0x30]
14213e10b  jae      0x14213e17a
### FUNC 0x14213e10d 0x14213e188 len=123
14213e10d  cmp      qword ptr [rsi + 0x10], 0
14213e112  jne      0x14213e140
14213e114  xor      edx, edx
14213e116  mov      qword ptr [rsi + 0x10], 1
14213e11e  mov      ecx, 0x10
14213e123  call     0x141baff30
14213e128  test     rax, rax
14213e12b  je       0x14213e13c
14213e12d  mov      qword ptr [rax], 0
14213e134  mov      qword ptr [rax + 8], 0
14213e13c  mov      qword ptr [rsi + 8], rax
14213e140  cmp      qword ptr [rsi + 0x10], 1
14213e145  jne      0x14213e175
14213e147  mov      r8, qword ptr [rsi + 8]
14213e14b  movsxd   rdx, dword ptr [r8 + 8]
14213e14f  test     edx, edx
14213e151  je       0x14213e175
14213e153  lea      eax, [rdx - 1]
14213e156  mov      dword ptr [r8 + 8], eax
14213e15a  lea      rdx, [rdx + rdx*2]
14213e15e  mov      r8, qword ptr [r8]
14213e161  cdqe     
14213e163  lea      rcx, [rax + rax*2]
14213e167  mov      rax, qword ptr [r8 + rdx*8 - 0x18]
14213e16c  lea      rcx, [r8 + rcx*8]
14213e170  xor      edx, edx
14213e172  call     qword ptr [rax + 0x20]
14213e175  movss    dword ptr [rsi + 0x40], xmm7
14213e17a  movaps   xmm7, xmmword ptr [rsp + 0x20]
14213e17f  add      rsp, 0x40
14213e183  pop      r14
14213e185  pop      rdi
14213e186  pop      rsi
14213e187  ret      
### FUNC 0x14213e190 0x14213e1ae len=30
14213e190  mov      r11, rsp
14213e193  push     r14
14213e195  sub      rsp, 0xd0
14213e19c  mov      rax, qword ptr [rip + 0x1987d9d]
14213e1a3  xor      rax, rsp
14213e1a6  mov      qword ptr [rsp + 0xa8], rax
### FUNC 0x14213e1ae 0x14213e205 len=87
14213e1ae  mov      qword ptr [r11 + 0x18], rbx
14213e1b2  lea      rax, [rsp + 0x30]
14213e1b7  mov      qword ptr [r11 - 0x18], rsi
14213e1bb  mov      r14, rcx
14213e1be  mov      qword ptr [r11 - 0x20], rdi
14213e1c2  mov      rcx, rdx
14213e1c5  mov      qword ptr [r11 - 0x28], r15
14213e1c9  mov      rsi, rdx
14213e1cc  xor      r15d, r15d
14213e1cf  mov      qword ptr [rsp + 0x20], rax
14213e1d4  mov      dword ptr [rsp + 0x28], r15d
14213e1d9  mov      dword ptr [rsp + 0x2c], 0x80000005
14213e1e1  call     0x140badbf0
14213e1e6  mov      edx, eax
14213e1e8  lea      rcx, [rsp + 0x20]
14213e1ed  call     0x140e5dd00
14213e1f2  mov      rcx, rsi
14213e1f5  mov      edi, r15d
14213e1f8  call     0x140badbf0
14213e1fd  test     eax, eax
14213e1ff  jle      0x14213e286
### FUNC 0x14213e205 0x14213e286 len=129
14213e205  mov      qword ptr [rsp + 0xc8], rbp
14213e20d  nop      dword ptr [rax]
14213e210  mov      edx, edi
14213e212  mov      rcx, rsi
14213e215  call     0x14210e340
14213e21a  mov      rcx, rax
14213e21d  call     0x1420d1760
14213e222  mov      rbp, rax
14213e225  test     rax, rax
14213e228  je       0x14213e270
14213e22a  lea      rcx, [rsp + 0x20]
14213e22f  call     0x140796dc0
14213e234  mov      edx, edi
14213e236  mov      rcx, rsi
14213e239  mov      rbx, rax
14213e23c  call     0x14210e340
14213e241  mov      rcx, rax
14213e244  call     0x1420d1700
14213e249  mov      edx, edi
14213e24b  mov      qword ptr [rbx], rax
14213e24e  mov      rcx, rsi
14213e251  call     0x14210e340
14213e256  mov      edx, edi
14213e258  mov      ecx, dword ptr [rax + 0x18]
14213e25b  mov      dword ptr [rbx + 0xc], ecx
14213e25e  mov      rcx, rsi
14213e261  call     0x14210e340
14213e266  mov      ecx, dword ptr [rax + 0x1c]
14213e269  mov      dword ptr [rbx + 8], ecx
14213e26c  mov      qword ptr [rbx + 0x10], rbp
14213e270  mov      rcx, rsi
14213e273  inc      edi
14213e275  call     0x140badbf0
14213e27a  cmp      edi, eax
14213e27c  jl       0x14213e210
14213e27e  mov      rbp, qword ptr [rsp + 0xc8]
### FUNC 0x14213e286 0x14213e33f len=185
14213e286  lea      rax, [rip + 0x10bb653]
14213e28d  mov      qword ptr [r14 + 0x10], r15
14213e291  mov      rcx, r14
14213e294  mov      qword ptr [r14], rax
14213e297  mov      qword ptr [r14 + 0x20], rax
14213e29b  mov      qword ptr [r14 + 0x48], rax
14213e29f  mov      qword ptr [r14 + 0x68], rax
14213e2a3  mov      qword ptr [r14 + 0x30], r15
14213e2a7  mov      qword ptr [r14 + 0x58], r15
14213e2ab  mov      qword ptr [r14 + 0x78], r15
14213e2af  call     0x14146dac0
14213e2b4  mov      rax, qword ptr [r14 + 0x20]
14213e2b8  lea      rcx, [r14 + 0x20]
14213e2bc  mov      qword ptr [r14 + 0x18], 0xffffffffffffffff
14213e2c4  call     qword ptr [rax + 0x40]
14213e2c7  mov      rax, qword ptr [r14 + 0x48]
14213e2cb  lea      rcx, [r14 + 0x48]
14213e2cf  mov      qword ptr [r14 + 0x38], 0xffffffffffffffff
14213e2d7  mov      dword ptr [r14 + 0x40], 0x3f800000
14213e2df  call     qword ptr [rax + 0x40]
14213e2e2  mov      rax, qword ptr [r14 + 0x68]
14213e2e6  lea      rcx, [r14 + 0x68]
14213e2ea  mov      qword ptr [r14 + 0x60], 0xffffffffffffffff
14213e2f2  call     qword ptr [rax + 0x40]
14213e2f5  lea      rdx, [rsp + 0x20]
14213e2fa  mov      qword ptr [r14 + 0x80], 0xffffffffffffffff
14213e305  mov      rcx, r14
14213e308  call     0x14213dfc0
14213e30d  mov      rcx, r14
14213e310  call     0x14213dd80
14213e315  mov      rdx, qword ptr [rsp + 0x20]
14213e31a  mov      r15, qword ptr [rsp + 0xb0]
14213e322  mov      rdi, qword ptr [rsp + 0xb8]
14213e32a  mov      rsi, qword ptr [rsp + 0xc0]
14213e332  mov      rbx, qword ptr [rsp + 0xf0]
14213e33a  test     rdx, rdx
14213e33d  je       0x14213e355
### FUNC 0x14213e33f 0x14213e372 len=51
14213e33f  test     dword ptr [rsp + 0x2c], 0x80000000
14213e347  jne      0x14213e355
14213e349  lea      rcx, [rip + 0x18c39c8]
14213e350  call     0x140578190
14213e355  mov      rax, r14
14213e358  mov      rcx, qword ptr [rsp + 0xa8]
14213e360  xor      rcx, rsp
14213e363  call     0x1426c3d40
14213e368  add      rsp, 0xd0
14213e36f  pop      r14
14213e371  ret      
### FUNC 0x14213e3a0 0x14213e3cb len=43
14213e3a0  push     rbx
14213e3a2  sub      rsp, 0x20
14213e3a6  lea      rax, [rip + 0x1256e13]
14213e3ad  mov      rbx, rcx
14213e3b0  mov      qword ptr [rcx], rax
14213e3b3  test     dl, 1
14213e3b6  je       0x14213e3c2
14213e3b8  mov      edx, 8
14213e3bd  call     0x141baff90
14213e3c2  mov      rax, rbx
14213e3c5  add      rsp, 0x20
14213e3c9  pop      rbx
14213e3ca  ret      
### FUNC 0x14213e3f0 0x14213e404 len=20
14213e3f0  mov      qword ptr [rsp + 8], rcx
14213e3f5  push     rbx
14213e3f6  push     rbp
14213e3f7  push     rsi
14213e3f8  push     rdi
14213e3f9  push     r14
14213e3fb  push     r15
14213e3fd  sub      rsp, 0x38
14213e401  mov      rbx, rcx
### FUNC 0x14213e404 0x14213e4aa len=166
14213e404  mov      qword ptr [rsp + 0x28], r13
14213e409  xor      ecx, ecx
14213e40b  mov      dword ptr [rbx + 0x10], 0x200
14213e412  mov      qword ptr [rbx + 0x18], rcx
14213e416  lea      r15, [rbx + 0x18]
14213e41a  lea      r13, [rbx + 0x10]
14213e41e  mov      edx, 0x1000
14213e423  lea      rax, [rbx + 0x14]
14213e427  mov      dword ptr [rbx + 0xc], ecx
14213e42a  mov      qword ptr [rsp + 0x88], rax
14213e432  mov      r8d, 1
14213e438  lea      rax, [rip + 0xfb5ab9]
14213e43f  mov      dword ptr [rbx + 0x14], ecx
14213e442  lea      rcx, [rip + 0x18c38cf]
14213e449  mov      qword ptr [rbx], rax
14213e44c  mov      word ptr [rbx + 8], 0x20
14213e452  call     0x141c23490
14213e457  mov      qword ptr [r15], rax
14213e45a  lea      r9, [rbx + 0x14]
14213e45e  mov      rdi, r9
14213e461  mov      r14, r13
14213e464  mov      rsi, r15
14213e467  test     rax, rax
14213e46a  je       0x14213e49a
14213e46c  xor      edx, edx
14213e46e  cmp      dword ptr [r13], edx
14213e472  jle      0x14213e49a
14213e474  xor      ecx, ecx
14213e476  mov      rax, qword ptr [r15]
14213e479  lea      rcx, [rcx + 8]
14213e47d  inc      edx
14213e47f  mov      qword ptr [rcx + rax - 8], 0
14213e488  cmp      edx, dword ptr [r13]
14213e48c  jl       0x14213e476
14213e48e  lea      rdi, [rbx + 0x14]
14213e492  lea      r14, [rbx + 0x10]
14213e496  lea      rsi, [rbx + 0x18]
14213e49a  mov      rbp, qword ptr [rip + 0x2081a2f]
14213e4a1  test     rbp, rbp
14213e4a4  je       0x14213e83b
### FUNC 0x14213e4aa 0x14213e83b len=913
14213e4aa  mov      qword ptr [rsp + 0x30], r12
14213e4af  mov      edi, 0x80000001
14213e4b4  cmp      dword ptr [r9], 0
14213e4b8  mov      rax, qword ptr [rbp + 8]
14213e4bc  mov      rcx, qword ptr [rax + 0x18]
14213e4c0  mov      r12, qword ptr [rcx + 0x88]
14213e4c7  mov      dword ptr [rbx + 0xc], 2
14213e4ce  jne      0x14213e4e0
14213e4d0  mov      dword ptr [rsp + 0x80], 0
14213e4db  jmp      0x14213e573
14213e4e0  mov      rdx, r12
14213e4e3  mov      rax, r12
14213e4e6  not      rax
14213e4e9  shl      rdx, 0x15
14213e4ed  add      rdx, rax
14213e4f0  mov      rax, rdx
14213e4f3  shr      rax, 0x18
14213e4f7  xor      rax, rdx
14213e4fa  mov      edx, dword ptr [r13]
14213e4fe  imul     rcx, rax, 0x109
14213e505  mov      rax, rcx
14213e508  shr      rax, 0xe
14213e50c  xor      rax, rcx
14213e50f  imul     rcx, rax, 0x15
14213e513  test     edx, edx
14213e515  je       0x14213e52d
14213e517  mov      rax, rcx
14213e51a  shr      rax, 0x1c
14213e51e  xor      eax, ecx
14213e520  imul     ecx, eax, 0x80000001
14213e526  lea      eax, [rdx - 1]
14213e529  and      ecx, eax
14213e52b  jmp      0x14213e52f
14213e52d  xor      ecx, ecx
14213e52f  mov      rax, qword ptr [r15]
14213e532  xor      r14d, r14d
14213e535  movsxd   rcx, ecx
14213e538  mov      rdx, qword ptr [rax + rcx*8]
14213e53c  test     rdx, rdx
14213e53f  je       0x14213e555
14213e541  cmp      qword ptr [rdx + 0x18], r12
14213e545  je       0x14213e551
14213e547  mov      rdx, qword ptr [rdx]
14213e54a  test     rdx, rdx
14213e54d  jne      0x14213e541
14213e54f  jmp      0x14213e555
14213e551  mov      r14, qword ptr [rdx + 8]
14213e555  xor      edi, edi
14213e557  test     r14, r14
14213e55a  setne    dil
14213e55e  mov      dword ptr [rsp + 0x80], edi
14213e565  test     r14, r14
14213e568  jne      0x14213e7c9
14213e56e  mov      edi, 0x80000001
14213e573  mov      edx, 0x20
14213e578  lea      rcx, [rip + 0x18c3799]
14213e57f  mov      r8d, 1
14213e585  call     0x141c23490
14213e58a  mov      rbx, rax
14213e58d  test     rax, rax
14213e590  je       0x14213e7b9
14213e596  mov      edx, 0x28
14213e59b  lea      rcx, [rip + 0x18c3776]
14213e5a2  mov      r8d, 1
14213e5a8  call     0x141c23490
14213e5ad  mov      r8, r12
14213e5b0  mov      qword ptr [rbx + 8], rax
14213e5b4  shl      r8, 0x15
14213e5b8  mov      rcx, r12
14213e5bb  not      rcx
14213e5be  mov      qword ptr [rbx], 0
14213e5c5  add      r8, rcx
14213e5c8  mov      qword ptr [rbx + 0x18], r12
14213e5cc  mov      rcx, r8
14213e5cf  mov      r14, rax
14213e5d2  shr      rcx, 0x18
14213e5d6  xor      rcx, r8
14213e5d9  imul     rdx, rcx, 0x109
14213e5e0  mov      rcx, rdx
14213e5e3  shr      rcx, 0xe
14213e5e7  xor      rcx, rdx
14213e5ea  imul     rax, rcx, 0x15
14213e5ee  mov      r10, rax
14213e5f1  shr      r10, 0x1c
14213e5f5  xor      r10, rax
14213e5f8  imul     r10, rdi
14213e5fc  mov      qword ptr [rbx + 0x10], r10
14213e600  mov      r11d, dword ptr [r13]
14213e604  test     r11d, r11d
14213e607  je       0x14213e611
14213e609  dec      r11d
14213e60c  and      r11d, r10d
14213e60f  jmp      0x14213e614
14213e611  xor      r11d, r11d
14213e614  mov      rax, qword ptr [r15]
14213e617  xor      r9d, r9d
14213e61a  movsxd   rcx, r11d
14213e61d  xor      r8d, r8d
14213e620  mov      rdx, qword ptr [rax + rcx*8]
14213e624  test     rdx, rdx
14213e627  je       0x14213e65b
14213e629  nop      dword ptr [rax]
14213e630  cmp      qword ptr [rdx + 0x18], r12
14213e634  je       0x14213e780
14213e63a  cmp      qword ptr [rdx + 0x10], r10
14213e63e  jl       0x14213e64e
14213e640  mov      r9, rdx
14213e643  inc      r8d
14213e646  mov      rdx, qword ptr [rdx]
14213e649  test     rdx, rdx
14213e64c  jne      0x14213e630
14213e64e  mov      qword ptr [rbx], rdx
14213e651  test     r9, r9
14213e654  je       0x14213e65b
14213e656  mov      qword ptr [r9], rbx
14213e659  jmp      0x14213e665
14213e65b  mov      rax, qword ptr [r15]
14213e65e  movsxd   rcx, r11d
14213e661  mov      qword ptr [rax + rcx*8], rbx
14213e665  mov      r9, qword ptr [rsp + 0x88]
14213e66d  mov      rdx, qword ptr [rsp + 0x70]
14213e672  mov      eax, dword ptr [r9]
14213e675  inc      eax
14213e677  cmp      byte ptr [rdx + 9], 0
14213e67b  mov      dword ptr [r9], eax
14213e67e  je       0x14213e7c4
14213e684  mov      ecx, dword ptr [r13]
14213e688  cmp      ecx, 0x3fdc
14213e68e  jge      0x14213e7c4
14213e694  movzx    r9d, byte ptr [rdx + 8]
14213e699  cmp      r8d, r9d
14213e69c  jae      0x14213e6ab
14213e69e  xor      edx, edx
14213e6a0  div      ecx
14213e6a2  cmp      eax, r9d
14213e6a5  jb       0x14213e7bc
14213e6ab  lea      eax, [rcx + rcx]
14213e6ae  mov      r8d, 1
14213e6b4  lea      edi, [rax*8]
14213e6bb  mov      dword ptr [rsp + 0x78], eax
14213e6bf  mov      edx, edi
14213e6c1  lea      rcx, [rip + 0x18c3650]
14213e6c8  call     0x141c23490
14213e6cd  mov      rsi, rax
14213e6d0  test     rax, rax
14213e6d3  je       0x14213e780
14213e6d9  mov      edx, edi
14213e6db  mov      rcx, rax
14213e6de  call     0x141c23430
14213e6e3  mov      edi, dword ptr [rsp + 0x78]
14213e6e7  xor      ebx, ebx
14213e6e9  dec      edi
14213e6eb  cmp      dword ptr [r13], ebx
14213e6ef  jle      0x14213e764
14213e6f1  xor      r10d, r10d
14213e6f4  mov      rcx, qword ptr [r15]
14213e6f7  cmp      qword ptr [r10 + rcx], 0
14213e6fc  je       0x14213e758
14213e6fe  movsxd   r11, edi
14213e701  mov      r8, qword ptr [r10 + rcx]
14213e705  mov      rax, qword ptr [r8]
14213e708  mov      qword ptr [r10 + rcx], rax
14213e70c  movsxd   rax, dword ptr [r8 + 0x10]
14213e710  and      rax, r11
14213e713  mov      rdx, qword ptr [rsi + rax*8]
14213e717  test     rdx, rdx
14213e71a  jne      0x14213e725
14213e71c  mov      qword ptr [rsi + rax*8], r8
14213e720  mov      qword ptr [r8], rdx
14213e723  jmp      0x14213e74e
14213e725  mov      rax, qword ptr [rdx]
14213e728  test     rax, rax
14213e72b  je       0x14213e745
14213e72d  mov      r9, qword ptr [r8 + 0x10]
14213e731  cmp      qword ptr [rax + 0x10], r9
14213e735  jl       0x14213e745
14213e737  mov      rcx, qword ptr [rax]
14213e73a  mov      rdx, rax
14213e73d  mov      rax, rcx
14213e740  test     rcx, rcx
14213e743  jne      0x14213e731
14213e745  mov      rax, qword ptr [rdx]
14213e748  mov      qword ptr [r8], rax
14213e74b  mov      qword ptr [rdx], r8
14213e74e  mov      rcx, qword ptr [r15]
14213e751  cmp      qword ptr [r10 + rcx], 0
14213e756  jne      0x14213e701
14213e758  inc      ebx
14213e75a  add      r10, 8
14213e75e  cmp      ebx, dword ptr [r13]
14213e762  jl       0x14213e6f4
14213e764  mov      rdx, qword ptr [r15]
14213e767  lea      rcx, [rip + 0x18c35aa]
14213e76e  call     0x140578190
14213e773  mov      eax, dword ptr [rsp + 0x78]
14213e777  mov      dword ptr [r13], eax
14213e77b  mov      qword ptr [r15], rsi
14213e77e  jmp      0x14213e7bc
14213e780  mov      rcx, qword ptr [r14 + 0x18]
14213e784  test     rcx, rcx
14213e787  je       0x14213e79b
14213e789  mov      rax, qword ptr [rcx]
14213e78c  mov      edx, 5
14213e791  call     qword ptr [rax]
14213e793  mov      qword ptr [r14 + 0x18], 0
14213e79b  mov      rdx, rbx
14213e79e  lea      rcx, [rip + 0x18c3573]
14213e7a5  call     0x140578190
14213e7aa  mov      rdx, r14
14213e7ad  lea      rcx, [rip + 0x18c3564]
14213e7b4  call     0x140578190
14213e7b9  xor      r14d, r14d
14213e7bc  mov      r9, qword ptr [rsp + 0x88]
14213e7c4  mov      rbx, qword ptr [rsp + 0x70]
14213e7c9  cmp      dword ptr [rsp + 0x80], 0
14213e7d1  je       0x14213e7e0
14213e7d3  mov      rcx, qword ptr [rbp + 8]
14213e7d7  mov      eax, dword ptr [r14 + 0x18]
14213e7db  cmp      dword ptr [rcx + 0x20], eax
14213e7de  jl       0x14213e811
14213e7e0  mov      rax, qword ptr [rbp + 8]
14213e7e4  mov      rcx, qword ptr [rax]
14213e7e7  mov      qword ptr [r14], rcx
14213e7ea  mov      rax, qword ptr [rbp + 8]
14213e7ee  mov      rcx, qword ptr [rax + 8]
14213e7f2  mov      qword ptr [r14 + 8], rcx
14213e7f6  mov      rax, qword ptr [rbp + 8]
14213e7fa  mov      rcx, qword ptr [rax + 0x10]
14213e7fe  mov      qword ptr [r14 + 0x10], rcx
14213e802  mov      rax, qword ptr [rbp + 8]
14213e806  mov      ecx, dword ptr [rax + 0x20]
14213e809  mov      dword ptr [r14 + 0x18], ecx
14213e80d  mov      qword ptr [r14 + 0x20], r12
14213e811  mov      rbp, qword ptr [rbp]
14213e815  mov      edi, 0x80000001
14213e81a  test     rbp, rbp
14213e81d  jne      0x14213e4b4
14213e823  mov      r12, qword ptr [rsp + 0x30]
14213e828  lea      rdi, [rbx + 0x14]
14213e82c  mov      rbp, qword ptr [rip + 0x208169d]
14213e833  lea      r14, [rbx + 0x10]
14213e837  lea      rsi, [rbx + 0x18]
### FUNC 0x14213e83b 0x14213e849 len=14
14213e83b  mov      r13, qword ptr [rsp + 0x28]
14213e840  test     rbp, rbp
14213e843  je       0x14213e930
### FUNC 0x14213e849 0x14213e940 len=247
14213e849  lea      r15, [rip + 0x1e8bf00]
14213e850  cmp      dword ptr [rdi], 0
14213e853  mov      rax, qword ptr [rbp + 8]
14213e857  mov      rcx, qword ptr [rax + 0x18]
14213e85b  mov      r8, qword ptr [rcx + 0x88]
14213e862  jne      0x14213e868
14213e864  xor      ebx, ebx
14213e866  jmp      0x14213e8db
14213e868  mov      rdx, r8
14213e86b  mov      rax, r8
14213e86e  not      rax
14213e871  shl      rdx, 0x15
14213e875  add      rdx, rax
14213e878  mov      rax, rdx
14213e87b  shr      rax, 0x18
14213e87f  xor      rax, rdx
14213e882  mov      edx, dword ptr [r14]
14213e885  imul     rcx, rax, 0x109
14213e88c  mov      rax, rcx
14213e88f  shr      rax, 0xe
14213e893  xor      rax, rcx
14213e896  imul     rcx, rax, 0x15
14213e89a  test     edx, edx
14213e89c  je       0x14213e8b4
14213e89e  mov      rax, rcx
14213e8a1  shr      rax, 0x1c
14213e8a5  xor      eax, ecx
14213e8a7  imul     ecx, eax, 0x80000001
14213e8ad  lea      eax, [rdx - 1]
14213e8b0  and      ecx, eax
14213e8b2  jmp      0x14213e8b6
14213e8b4  xor      ecx, ecx
14213e8b6  mov      rax, qword ptr [rsi]
14213e8b9  xor      ebx, ebx
14213e8bb  movsxd   rcx, ecx
14213e8be  mov      rdx, qword ptr [rax + rcx*8]
14213e8c2  test     rdx, rdx
14213e8c5  je       0x14213e8db
14213e8c7  cmp      qword ptr [rdx + 0x18], r8
14213e8cb  je       0x14213e8d7
14213e8cd  mov      rdx, qword ptr [rdx]
14213e8d0  test     rdx, rdx
14213e8d3  jne      0x14213e8c7
14213e8d5  jmp      0x14213e8db
14213e8d7  mov      rbx, qword ptr [rdx + 8]
14213e8db  mov      rdx, qword ptr [rbp + 8]
14213e8df  mov      rax, qword ptr [rdx]
14213e8e2  cmp      qword ptr [rbx], rax
14213e8e5  jne      0x14213e90d
14213e8e7  mov      rdx, qword ptr [rdx + 0x18]
14213e8eb  xor      ecx, ecx
14213e8ed  mov      rax, qword ptr [rdx]
14213e8f0  test     rax, rax
14213e8f3  je       0x14213e907
14213e8f5  cmp      rax, r15
14213e8f8  je       0x14213e92c
14213e8fa  mov      rax, qword ptr [rdx + rcx*8 + 8]
14213e8ff  inc      rcx
14213e902  test     rax, rax
14213e905  jne      0x14213e8f5
14213e907  call     qword ptr [rbx]
14213e909  mov      qword ptr [rbx + 0x18], rax
14213e90d  mov      rbp, qword ptr [rbp]
14213e911  test     rbp, rbp
14213e914  jne      0x14213e850
14213e91a  mov      rax, qword ptr [rsp + 0x70]
14213e91f  add      rsp, 0x38
14213e923  pop      r15
14213e925  pop      r14
14213e927  pop      rdi
14213e928  pop      rsi
14213e929  pop      rbp
14213e92a  pop      rbx
14213e92b  ret      
14213e92c  xor      eax, eax
14213e92e  jmp      0x14213e909
14213e930  mov      rax, rbx
14213e933  add      rsp, 0x38
14213e937  pop      r15
14213e939  pop      r14
14213e93b  pop      rdi
14213e93c  pop      rsi
14213e93d  pop      rbp
14213e93e  pop      rbx
14213e93f  ret      
### FUNC 0x14213e940 0x14213eadc len=412
14213e940  mov      qword ptr [rsp + 8], rbx
14213e945  mov      qword ptr [rsp + 0x10], rsi
14213e94a  push     rdi
14213e94b  sub      rsp, 0x20
14213e94f  mov      rax, qword ptr [rdx]
14213e952  mov      rdi, rcx
14213e955  mov      rcx, rdx
14213e958  mov      rsi, r8
14213e95b  mov      rbx, rdx
14213e95e  call     qword ptr [rax + 8]
14213e961  cmp      dword ptr [rdi + 0x14], 0
14213e965  je       0x14213e9ef
14213e96b  mov      r9, qword ptr [rax + 0x88]
14213e972  mov      edx, dword ptr [rdi + 0x10]
14213e975  mov      rcx, r9
14213e978  shl      rcx, 0x15
14213e97c  mov      rax, r9
14213e97f  not      rax
14213e982  add      rcx, rax
14213e985  mov      rax, rcx
14213e988  shr      rax, 0x18
14213e98c  xor      rax, rcx
14213e98f  imul     rcx, rax, 0x109
14213e996  mov      rax, rcx
14213e999  shr      rax, 0xe
14213e99d  xor      rax, rcx
14213e9a0  imul     rcx, rax, 0x15
14213e9a4  test     edx, edx
14213e9a6  je       0x14213e9be
14213e9a8  mov      rax, rcx
14213e9ab  shr      rax, 0x1c
14213e9af  xor      eax, ecx
14213e9b1  imul     ecx, eax, 0x80000001
14213e9b7  lea      eax, [rdx - 1]
14213e9ba  and      ecx, eax
14213e9bc  jmp      0x14213e9c0
14213e9be  xor      ecx, ecx
14213e9c0  mov      rax, qword ptr [rdi + 0x18]
14213e9c4  xor      edx, edx
14213e9c6  movsxd   rcx, ecx
14213e9c9  mov      r8, qword ptr [rax + rcx*8]
14213e9cd  test     r8, r8
14213e9d0  je       0x14213e9e6
14213e9d2  cmp      qword ptr [r8 + 0x18], r9
14213e9d6  je       0x14213e9e2
14213e9d8  mov      r8, qword ptr [r8]
14213e9db  test     r8, r8
14213e9de  jne      0x14213e9d2
14213e9e0  jmp      0x14213e9ef
14213e9e2  mov      rdx, qword ptr [r8 + 8]
14213e9e6  test     rdx, rdx
14213e9e9  jne      0x14213eaae
14213e9ef  mov      rax, qword ptr [rbx]
14213e9f2  mov      rcx, rbx
14213e9f5  call     qword ptr [rax + 8]
14213e9f8  mov      r9, qword ptr [rax + 0x90]
14213e9ff  test     r9, r9
14213ea02  je       0x14213eaca
14213ea08  mov      r10d, dword ptr [rdi + 0x14]
14213ea0c  nop      dword ptr [rax]
14213ea10  mov      r8, qword ptr [r9 + 0x88]
14213ea17  test     r10d, r10d
14213ea1a  jne      0x14213ea20
14213ea1c  xor      edx, edx
14213ea1e  jmp      0x14213ea99
14213ea20  mov      rdx, r8
14213ea23  mov      rax, r8
14213ea26  not      rax
14213ea29  shl      rdx, 0x15
14213ea2d  add      rdx, rax
14213ea30  mov      rax, rdx
14213ea33  shr      rax, 0x18
14213ea37  xor      rax, rdx
14213ea3a  mov      edx, dword ptr [rdi + 0x10]
14213ea3d  imul     rcx, rax, 0x109
14213ea44  mov      rax, rcx
14213ea47  shr      rax, 0xe
14213ea4b  xor      rax, rcx
14213ea4e  imul     rcx, rax, 0x15
14213ea52  test     edx, edx
14213ea54  je       0x14213ea6c
14213ea56  mov      rax, rcx
14213ea59  shr      rax, 0x1c
14213ea5d  xor      eax, ecx
14213ea5f  imul     ecx, eax, 0x80000001
14213ea65  lea      eax, [rdx - 1]
14213ea68  and      ecx, eax
14213ea6a  jmp      0x14213ea6e
14213ea6c  xor      ecx, ecx
14213ea6e  mov      rax, qword ptr [rdi + 0x18]
14213ea72  xor      edx, edx
14213ea74  movsxd   rcx, ecx
14213ea77  mov      rax, qword ptr [rax + rcx*8]
14213ea7b  test     rax, rax
14213ea7e  je       0x14213ea94
14213ea80  cmp      qword ptr [rax + 0x18], r8
14213ea84  je       0x14213ea90
14213ea86  mov      rax, qword ptr [rax]
14213ea89  test     rax, rax
14213ea8c  jne      0x14213ea80
14213ea8e  jmp      0x14213ea99
14213ea90  mov      rdx, qword ptr [rax + 8]
14213ea94  test     rdx, rdx
14213ea97  jne      0x14213eaae
14213ea99  mov      r9, qword ptr [r9 + 0x90]
14213eaa0  test     r9, r9
14213eaa3  jne      0x14213ea10
14213eaa9  test     rdx, rdx
14213eaac  je       0x14213eaca
14213eaae  mov      rax, qword ptr [rdx + 8]
14213eab2  mov      rcx, rsi
14213eab5  call     rax
14213eab7  mov      rax, rsi
14213eaba  mov      rbx, qword ptr [rsp + 0x30]
14213eabf  mov      rsi, qword ptr [rsp + 0x38]
14213eac4  add      rsp, 0x20
14213eac8  pop      rdi
14213eac9  ret      
14213eaca  mov      rbx, qword ptr [rsp + 0x30]
14213eacf  xor      eax, eax
14213ead1  mov      rsi, qword ptr [rsp + 0x38]
14213ead6  add      rsp, 0x20
14213eada  pop      rdi
14213eadb  ret      
### FUNC 0x14213eae0 0x14213eb43 len=99
14213eae0  push     rbx
14213eae2  sub      rsp, 0x20
14213eae6  mov      rbx, qword ptr [rip + 0x20813db]
14213eaed  test     rbx, rbx
14213eaf0  je       0x14213eb3d
14213eaf2  cmp      qword ptr [rbx + 0x18], 0
14213eaf7  je       0x14213eb1a
14213eaf9  mov      rax, qword ptr [rbx]
14213eafc  mov      rcx, rbx
14213eaff  call     qword ptr [rax + 8]
14213eb02  mov      rdx, qword ptr [rbx + 0x18]
14213eb06  lea      rcx, [rip + 0x18c320b]
14213eb0d  call     0x140578190
14213eb12  mov      qword ptr [rbx + 0x18], 0
14213eb1a  lea      rax, [rip + 0xe3ebff]
14213eb21  mov      dword ptr [rbx + 0x10], 0
14213eb28  mov      edx, 0x28
14213eb2d  mov      qword ptr [rbx], rax
14213eb30  mov      rcx, rbx
14213eb33  add      rsp, 0x20
14213eb37  pop      rbx
14213eb38  jmp      0x141baff90
14213eb3d  add      rsp, 0x20
14213eb41  pop      rbx
14213eb42  ret      
### FUNC 0x14213ebe0 0x14213ec89 len=169
14213ebe0  push     rbx
14213ebe2  sub      rsp, 0x20
14213ebe6  mov      rax, qword ptr [rdx]
14213ebe9  mov      rbx, rcx
14213ebec  mov      rcx, rdx
14213ebef  call     qword ptr [rax + 8]
14213ebf2  cmp      dword ptr [rbx + 0x14], 0
14213ebf6  je       0x14213ec6e
14213ebf8  mov      r8, qword ptr [rax + 0x88]
14213ebff  mov      edx, dword ptr [rbx + 0x10]
14213ec02  mov      rcx, r8
14213ec05  shl      rcx, 0x15
14213ec09  mov      rax, r8
14213ec0c  not      rax
14213ec0f  add      rcx, rax
14213ec12  mov      rax, rcx
14213ec15  shr      rax, 0x18
14213ec19  xor      rax, rcx
14213ec1c  imul     rcx, rax, 0x109
14213ec23  mov      rax, rcx
14213ec26  shr      rax, 0xe
14213ec2a  xor      rax, rcx
14213ec2d  imul     rcx, rax, 0x15
14213ec31  test     edx, edx
14213ec33  je       0x14213ec4b
14213ec35  mov      rax, rcx
14213ec38  shr      rax, 0x1c
14213ec3c  xor      eax, ecx
14213ec3e  imul     ecx, eax, 0x80000001
14213ec44  lea      eax, [rdx - 1]
14213ec47  and      ecx, eax
14213ec49  jmp      0x14213ec4d
14213ec4b  xor      ecx, ecx
14213ec4d  mov      rax, qword ptr [rbx + 0x18]
14213ec51  movsxd   rcx, ecx
14213ec54  mov      rax, qword ptr [rax + rcx*8]
14213ec58  test     rax, rax
14213ec5b  je       0x14213ec6e
14213ec5d  nop      dword ptr [rax]
14213ec60  cmp      qword ptr [rax + 0x18], r8
14213ec64  je       0x14213ec76
14213ec66  mov      rax, qword ptr [rax]
14213ec69  test     rax, rax
14213ec6c  jne      0x14213ec60
14213ec6e  xor      eax, eax
14213ec70  add      rsp, 0x20
14213ec74  pop      rbx
14213ec75  ret      
14213ec76  mov      rax, qword ptr [rax + 8]
14213ec7a  test     rax, rax
14213ec7d  je       0x14213ec6e
14213ec7f  mov      rax, qword ptr [rax + 0x18]
14213ec83  add      rsp, 0x20
14213ec87  pop      rbx
14213ec88  ret      
### FUNC 0x14213ec90 0x14213ee19 len=393
14213ec90  mov      qword ptr [rsp + 8], rbx
14213ec95  push     rdi
14213ec96  sub      rsp, 0x20
14213ec9a  mov      rax, qword ptr [rdx]
14213ec9d  mov      rbx, rcx
14213eca0  mov      rcx, rdx
14213eca3  mov      rdi, rdx
14213eca6  call     qword ptr [rax + 8]
14213eca9  cmp      dword ptr [rbx + 0x14], 0
14213ecad  je       0x14213ed3d
14213ecb3  mov      r9, qword ptr [rax + 0x88]
14213ecba  mov      edx, dword ptr [rbx + 0x10]
14213ecbd  mov      rcx, r9
14213ecc0  shl      rcx, 0x15
14213ecc4  mov      rax, r9
14213ecc7  not      rax
14213ecca  add      rcx, rax
14213eccd  mov      rax, rcx
14213ecd0  shr      rax, 0x18
14213ecd4  xor      rax, rcx
14213ecd7  imul     rcx, rax, 0x109
14213ecde  mov      rax, rcx
14213ece1  shr      rax, 0xe
14213ece5  xor      rax, rcx
14213ece8  imul     rcx, rax, 0x15
14213ecec  test     edx, edx
14213ecee  je       0x14213ed06
14213ecf0  mov      rax, rcx
14213ecf3  shr      rax, 0x1c
14213ecf7  xor      eax, ecx
14213ecf9  imul     ecx, eax, 0x80000001
14213ecff  lea      eax, [rdx - 1]
14213ed02  and      ecx, eax
14213ed04  jmp      0x14213ed08
14213ed06  xor      ecx, ecx
14213ed08  mov      rax, qword ptr [rbx + 0x18]
14213ed0c  xor      edx, edx
14213ed0e  movsxd   rcx, ecx
14213ed11  mov      r8, qword ptr [rax + rcx*8]
14213ed15  test     r8, r8
14213ed18  je       0x14213ed34
14213ed1a  nop      word ptr [rax + rax]
14213ed20  cmp      qword ptr [r8 + 0x18], r9
14213ed24  je       0x14213ed30
14213ed26  mov      r8, qword ptr [r8]
14213ed29  test     r8, r8
14213ed2c  jne      0x14213ed20
14213ed2e  jmp      0x14213ed3d
14213ed30  mov      rdx, qword ptr [r8 + 8]
14213ed34  test     rdx, rdx
14213ed37  jne      0x14213edfe
14213ed3d  mov      rax, qword ptr [rdi]
14213ed40  mov      rcx, rdi
14213ed43  call     qword ptr [rax + 8]
14213ed46  mov      r9, qword ptr [rax + 0x90]
14213ed4d  test     r9, r9
14213ed50  je       0x14213ee0c
14213ed56  mov      r10d, dword ptr [rbx + 0x14]
14213ed5a  nop      word ptr [rax + rax]
14213ed60  mov      r8, qword ptr [r9 + 0x88]
14213ed67  test     r10d, r10d
14213ed6a  jne      0x14213ed70
14213ed6c  xor      edx, edx
14213ed6e  jmp      0x14213ede9
14213ed70  mov      rdx, r8
14213ed73  mov      rax, r8
14213ed76  not      rax
14213ed79  shl      rdx, 0x15
14213ed7d  add      rdx, rax
14213ed80  mov      rax, rdx
14213ed83  shr      rax, 0x18
14213ed87  xor      rax, rdx
14213ed8a  mov      edx, dword ptr [rbx + 0x10]
14213ed8d  imul     rcx, rax, 0x109
14213ed94  mov      rax, rcx
14213ed97  shr      rax, 0xe
14213ed9b  xor      rax, rcx
14213ed9e  imul     rcx, rax, 0x15
14213eda2  test     edx, edx
14213eda4  je       0x14213edbc
14213eda6  mov      rax, rcx
14213eda9  shr      rax, 0x1c
14213edad  xor      eax, ecx
14213edaf  imul     ecx, eax, 0x80000001
14213edb5  lea      eax, [rdx - 1]
14213edb8  and      ecx, eax
14213edba  jmp      0x14213edbe
14213edbc  xor      ecx, ecx
14213edbe  mov      rax, qword ptr [rbx + 0x18]
14213edc2  xor      edx, edx
14213edc4  movsxd   rcx, ecx
14213edc7  mov      rax, qword ptr [rax + rcx*8]
14213edcb  test     rax, rax
14213edce  je       0x14213ede4
14213edd0  cmp      qword ptr [rax + 0x18], r8
14213edd4  je       0x14213ede0
14213edd6  mov      rax, qword ptr [rax]
14213edd9  test     rax, rax
14213eddc  jne      0x14213edd0
14213edde  jmp      0x14213ede9
14213ede0  mov      rdx, qword ptr [rax + 8]
14213ede4  test     rdx, rdx
14213ede7  jne      0x14213edfe
14213ede9  mov      r9, qword ptr [r9 + 0x90]
14213edf0  test     r9, r9
14213edf3  jne      0x14213ed60
14213edf9  test     rdx, rdx
14213edfc  je       0x14213ee0c
14213edfe  mov      rbx, qword ptr [rsp + 0x30]
14213ee03  add      rsp, 0x20
14213ee07  pop      rdi
14213ee08  jmp      qword ptr [rdx + 0x10]
14213ee0c  mov      rbx, qword ptr [rsp + 0x30]
14213ee11  xor      eax, eax
14213ee13  add      rsp, 0x20
14213ee17  pop      rdi
14213ee18  ret      
### FUNC 0x14213ee20 0x14213ee59 len=57
14213ee20  sub      rsp, 0x28
14213ee24  xor      edx, edx
14213ee26  mov      ecx, 0x28
14213ee2b  call     0x141baff30
14213ee30  test     rax, rax
14213ee33  je       0x14213ee49
14213ee35  mov      rcx, rax
14213ee38  call     0x14213e3f0
14213ee3d  mov      qword ptr [rip + 0x2081084], rax
14213ee44  add      rsp, 0x28
14213ee48  ret      
14213ee49  mov      qword ptr [rip + 0x2081074], 0
14213ee54  add      rsp, 0x28
14213ee58  ret      
### FUNC 0x14213eec0 0x14213ef4b len=139
14213eec0  mov      qword ptr [rsp + 8], rbx
14213eec5  push     rdi
14213eec6  sub      rsp, 0x20
14213eeca  mov      eax, dword ptr [rcx + 0x34]
14213eecd  lea      rbx, [rcx + 0x28]
14213eed1  mov      rdi, rdx
14213eed4  add      eax, eax
14213eed6  mov      edx, dword ptr [rbx + 8]
14213eed9  sar      eax, 1
14213eedb  inc      edx
14213eedd  cmp      edx, eax
14213eedf  jle      0x14213ef01
14213eee1  mov      rcx, rbx
14213eee4  call     0x1405853c0
14213eee9  test     al, al
14213eeeb  jne      0x14213ef01
14213eeed  xor      edx, edx
14213eeef  mov      qword ptr [rdx], rdi
14213eef2  lea      rax, [rdx + 8]
14213eef6  mov      rbx, qword ptr [rsp + 0x30]
14213eefb  add      rsp, 0x20
14213eeff  pop      rdi
14213ef00  ret      
14213ef01  movsxd   rax, dword ptr [rbx + 8]
14213ef05  xor      edx, edx
14213ef07  lea      rcx, [rax + rax*2]
14213ef0b  mov      rax, qword ptr [rbx]
14213ef0e  mov      qword ptr [rax + rcx*8], rdx
14213ef12  mov      qword ptr [rax + rcx*8 + 8], rdx
14213ef17  mov      dword ptr [rax + rcx*8 + 0x10], edx
14213ef1b  mov      dword ptr [rax + rcx*8 + 0x14], 2
14213ef23  movsxd   rcx, dword ptr [rbx + 8]
14213ef27  lea      eax, [rcx + 1]
14213ef2a  mov      dword ptr [rbx + 8], eax
14213ef2d  lea      rcx, [rcx + rcx*2]
14213ef31  mov      rax, qword ptr [rbx]
14213ef34  mov      rbx, qword ptr [rsp + 0x30]
14213ef39  mov      qword ptr [rax + rcx*8], rdi
14213ef3d  lea      rdx, [rax + rcx*8]
14213ef41  lea      rax, [rdx + 8]
14213ef45  add      rsp, 0x20
14213ef49  pop      rdi
14213ef4a  ret      
### FUNC 0x14213ef50 0x14213f180 len=560
14213ef50  mov      qword ptr [rsp + 8], rbx
14213ef55  mov      byte ptr [rsp + 0x18], r8b
14213ef5a  push     rbp
14213ef5b  push     rsi
14213ef5c  push     rdi
14213ef5d  push     r12
14213ef5f  push     r13
14213ef61  push     r14
14213ef63  push     r15
14213ef65  sub      rsp, 0x20
14213ef69  mov      r15, rcx
14213ef6c  mov      ebx, r9d
14213ef6f  mov      rcx, rdx
14213ef72  movzx    r13d, r8b
14213ef76  mov      rbp, rdx
14213ef79  call     0x142388d20
14213ef7e  mov      rcx, rbp
14213ef81  mov      qword ptr [r15 + 0x10], rax
14213ef85  call     0x142388d20
14213ef8a  mov      rcx, rbp
14213ef8d  mov      qword ptr [r15 + 0x18], rax
14213ef91  call     0x142388d20
14213ef96  lea      rdx, [rsp + 0x78]
14213ef9b  mov      qword ptr [r15 + 0x20], rax
14213ef9f  mov      rcx, rbp
14213efa2  mov      byte ptr [rsp + 0x78], 0
14213efa7  call     0x142388a30
14213efac  movzx    eax, byte ptr [rsp + 0x78]
14213efb1  mov      rcx, rbp
14213efb4  and      al, 1
14213efb6  mov      byte ptr [r15 + 0xa0], al
14213efbd  call     0x142388f00
14213efc2  mov      rsi, rax
14213efc5  test     ebx, ebx
14213efc7  js       0x14213efd1
14213efc9  cmp      ebx, esi
14213efcb  jne      0x14213f165
14213efd1  mov      edx, dword ptr [r15 + 0x30]
14213efd5  lea      r14, [r15 + 0x28]
14213efd9  xor      ebx, ebx
14213efdb  cmp      esi, edx
14213efdd  jge      0x14213f01c
14213efdf  movsxd   rax, esi
14213efe2  sub      edx, esi
14213efe4  lea      rcx, [rax + rax*2]
14213efe8  mov      rax, qword ptr [r14]
14213efeb  lea      rbx, [rax + rcx*8]
14213efef  movsxd   rax, edx
14213eff2  lea      rcx, [rax + rax*2]
14213eff6  mov      rax, r14
14213eff9  lea      rdi, [rbx + rcx*8]
14213effd  cmp      rbx, rdi
14213f000  je       0x14213f018
14213f002  lea      rcx, [rbx + 8]
14213f006  call     0x140583c50
14213f00b  add      rbx, 0x18
14213f00f  cmp      rbx, rdi
14213f012  jne      0x14213f002
14213f014  lea      rax, [r15 + 0x28]
14213f018  xor      ebx, ebx
14213f01a  jmp      0x14213f083
14213f01c  mov      rax, r14
14213f01f  jle      0x14213f083
14213f021  mov      eax, dword ptr [r14 + 0xc]
14213f025  add      eax, eax
14213f027  sar      eax, 1
14213f029  cmp      esi, eax
14213f02b  jle      0x14213f03b
14213f02d  mov      edx, esi
14213f02f  mov      rcx, r14
14213f032  call     0x1405853c0
14213f037  test     al, al
14213f039  je       0x14213f08a
14213f03b  movsxd   rdx, dword ptr [r14 + 8]
14213f03f  mov      rax, qword ptr [r14]
14213f042  lea      rcx, [rdx + rdx*2]
14213f046  lea      r8, [rax + rcx*8]
14213f04a  mov      eax, esi
14213f04c  sub      eax, edx
14213f04e  cdqe     
14213f050  lea      rcx, [rax + rax*2]
14213f054  lea      rdx, [r8 + rcx*8]
14213f058  cmp      r8, rdx
14213f05b  je       0x14213f07f
14213f05d  lea      rax, [r8 + 0x10]
14213f061  mov      qword ptr [rax - 0x10], rbx
14213f065  mov      qword ptr [rax - 8], rbx
14213f069  mov      dword ptr [rax], ebx
14213f06b  mov      dword ptr [rax + 4], 2
14213f072  lea      rax, [rax + 0x18]
14213f076  lea      rcx, [rax - 0x10]
14213f07a  cmp      rcx, rdx
14213f07d  jne      0x14213f061
14213f07f  lea      rax, [r15 + 0x28]
14213f083  mov      dword ptr [r14 + 8], esi
14213f087  mov      r14, rax
14213f08a  movsxd   r12, esi
14213f08d  mov      edi, ebx
14213f08f  test     esi, esi
14213f091  jle      0x14213f0fe
14213f093  cmp      byte ptr [rsp + 0x70], 0
14213f098  lea      r13, [rsp + 0x78]
14213f09d  mov      esi, 0
14213f0a2  cmove    r13, rsi
14213f0a6  mov      rcx, rbp
14213f0a9  call     0x142388d20
14213f0ae  mov      rcx, qword ptr [r14]
14213f0b1  mov      r9, r13
14213f0b4  movzx    r8d, byte ptr [rsp + 0x70]
14213f0ba  mov      rdx, rbp
14213f0bd  mov      qword ptr [rsi + rcx], rax
14213f0c1  movsxd   rax, edi
14213f0c4  mov      dword ptr [rsp + 0x78], 0x3e8
14213f0cc  lea      rcx, [rax + rax*2]
14213f0d0  mov      rax, qword ptr [r14]
14213f0d3  lea      rcx, [rcx + 1]
14213f0d7  lea      rcx, [rax + rcx*8]
14213f0db  call     0x14193e9c0
14213f0e0  test     al, al
14213f0e2  je       0x14213f165
14213f0e8  inc      edi
14213f0ea  inc      rbx
14213f0ed  add      rsi, 0x18
14213f0f1  cmp      rbx, r12
14213f0f4  jl       0x14213f0a6
14213f0f6  movzx    r13d, byte ptr [rsp + 0x70]
14213f0fc  xor      ebx, ebx
14213f0fe  lea      rdx, [rsp + 0x78]
14213f103  mov      dword ptr [rsp + 0x78], ebx
14213f107  mov      rcx, rbp
14213f10a  call     0x142388ab0
14213f10f  mov      eax, dword ptr [rsp + 0x78]
14213f113  lea      rdx, [rsp + 0x78]
14213f118  mov      rcx, rbp
14213f11b  mov      dword ptr [r15 + 0x98], eax
14213f122  mov      dword ptr [rsp + 0x78], ebx
14213f126  call     0x142388ab0
14213f12b  mov      eax, dword ptr [rsp + 0x78]
14213f12f  mov      dword ptr [r15 + 0x9c], eax
14213f136  cmp      eax, dword ptr [rip + 0x2048fac]
14213f13c  je       0x14213f14a
14213f13e  and      eax, 0x1fffffff
14213f143  cmp      eax, 0x1fffffff
14213f148  jne      0x14213f158
14213f14a  mov      eax, dword ptr [r15 + 0x98]
14213f151  mov      dword ptr [r15 + 0x9c], eax
14213f158  test     r13b, r13b
14213f15b  je       0x14213f169
14213f15d  mov      eax, dword ptr [rbp + 0x14]
14213f160  cmp      dword ptr [rbp + 0x18], eax
14213f163  jbe      0x14213f169
14213f165  xor      al, al
14213f167  jmp      0x14213f16b
14213f169  mov      al, 1
14213f16b  mov      rbx, qword ptr [rsp + 0x60]
14213f170  add      rsp, 0x20
14213f174  pop      r15
14213f176  pop      r14
14213f178  pop      r13
14213f17a  pop      r12
14213f17c  pop      rdi
14213f17d  pop      rsi
14213f17e  pop      rbp
14213f17f  ret      
### FUNC 0x14213f180 0x14213f235 len=181
14213f180  mov      qword ptr [rsp + 8], rbx
14213f185  mov      qword ptr [rsp + 0x10], rbp
14213f18a  mov      qword ptr [rsp + 0x18], rsi
14213f18f  mov      qword ptr [rsp + 0x20], rdi
14213f194  push     r14
14213f196  sub      rsp, 0x20
14213f19a  mov      rax, qword ptr [rcx + 0x28]
14213f19e  mov      r14, r9
14213f1a1  mov      rdi, qword ptr [r8]
14213f1a4  mov      rsi, qword ptr [r8 + 8]
14213f1a8  movsxd   rbx, edx
14213f1ab  lea      rcx, [rdi + 8]
14213f1af  lea      r10, [rbx + rbx*2]
14213f1b3  mov      r11, qword ptr [rax + r10*8]
14213f1b7  xor      eax, eax
14213f1b9  cmp      rsi, 1
14213f1bd  cmovne   rcx, rdi
14213f1c1  mov      r10d, dword ptr [rcx]
14213f1c4  cmp      eax, r10d
14213f1c7  jge      0x14213f218
14213f1c9  cmp      rsi, 1
14213f1cd  movsxd   rdx, eax
14213f1d0  lea      rcx, [rdi + 8]
14213f1d4  cmove    rcx, rdi
14213f1d8  mov      rcx, qword ptr [rcx]
14213f1db  mov      r8, qword ptr [rcx + rdx*8]
14213f1df  test     r8, r8
14213f1e2  je       0x14213f200
14213f1e4  test     r11, r11
14213f1e7  je       0x14213f1f3
14213f1e9  cmp      r11, qword ptr [r8 + 0x10]
14213f1ed  je       0x14213f1f7
14213f1ef  inc      eax
14213f1f1  jmp      0x14213f1c4
14213f1f3  cmp      eax, ebx
14213f1f5  jne      0x14213f200
14213f1f7  mov      r9, qword ptr [r8 + 0x18]
14213f1fb  test     r9, r9
14213f1fe  jne      0x14213f204
14213f200  inc      eax
14213f202  jmp      0x14213f1c4
14213f204  mov      rcx, qword ptr [rsp + 0x50]
14213f209  xor      r8d, r8d
14213f20c  mov      rdx, r14
14213f20f  call     0x142153ab0
14213f214  mov      al, 1
14213f216  jmp      0x14213f21a
14213f218  xor      al, al
14213f21a  mov      rbx, qword ptr [rsp + 0x30]
14213f21f  mov      rbp, qword ptr [rsp + 0x38]
14213f224  mov      rsi, qword ptr [rsp + 0x40]
14213f229  mov      rdi, qword ptr [rsp + 0x48]
14213f22e  add      rsp, 0x20
14213f232  pop      r14
14213f234  ret      
### FUNC 0x14213f250 0x14213f35d len=269
14213f250  push     rbx
14213f252  push     rbp
14213f253  push     rsi
14213f254  push     rdi
14213f255  sub      rsp, 0xd8
14213f25c  mov      rax, qword ptr [rip + 0x1986cdd]
14213f263  xor      rax, rsp
14213f266  mov      qword ptr [rsp + 0xc0], rax
14213f26e  mov      rdi, qword ptr [rsp + 0x120]
14213f276  mov      rbp, r9
14213f279  mov      rsi, r8
14213f27c  call     0x14213eec0
14213f281  mov      rcx, rax
14213f284  mov      rbx, rax
14213f287  call     0x141941440
14213f28c  mov      rcx, rbx
14213f28f  call     0x14193e430
14213f294  mov      r9, rdi
14213f297  lea      rcx, [rsp + 0x20]
14213f29c  mov      r8, rbp
14213f29f  mov      rdx, rsi
14213f2a2  mov      rbx, rax
14213f2a5  call     0x1421665b0
14213f2aa  lea      rcx, [rsp + 0x20]
14213f2af  call     0x142167c50
14213f2b4  mov      rsi, qword ptr [rsp + 0x98]
14213f2bc  test     rsi, rsi
14213f2bf  je       0x14213f337
14213f2c1  xor      ebp, ebp
14213f2c3  mov      eax, dword ptr [rbx + 0xc]
14213f2c6  mov      edx, dword ptr [rbx + 8]
14213f2c9  add      eax, eax
14213f2cb  sar      eax, 1
14213f2cd  inc      edx
14213f2cf  cmp      edx, eax
14213f2d1  jle      0x14213f2df
14213f2d3  mov      rcx, rbx
14213f2d6  call     0x140598f20
14213f2db  test     al, al
14213f2dd  je       0x14213f320
14213f2df  movsxd   rcx, dword ptr [rbx + 8]
14213f2e3  mov      rdx, rsi
14213f2e6  shl      rcx, 5
14213f2ea  add      rcx, qword ptr [rbx]
14213f2ed  mov      qword ptr [rcx + 0x10], rbp
14213f2f1  lea      rdi, [rcx + 0x10]
14213f2f5  mov      qword ptr [rcx], rbp
14213f2f8  mov      dword ptr [rcx + 8], ebp
14213f2fb  mov      dword ptr [rcx + 0xc], 2
14213f302  mov      dword ptr [rcx + 0x18], ebp
14213f305  mov      dword ptr [rcx + 0x1c], 2
14213f30c  call     0x14193d210
14213f311  lea      rdx, [rsi + 0x10]
14213f315  mov      rcx, rdi
14213f318  call     0x14193d210
14213f31d  inc      dword ptr [rbx + 8]
14213f320  lea      rcx, [rsp + 0x20]
14213f325  call     0x142167d50
14213f32a  mov      rsi, qword ptr [rsp + 0x98]
14213f332  test     rsi, rsi
14213f335  jne      0x14213f2c3
14213f337  lea      rcx, [rsp + 0x20]
14213f33c  call     0x142166610
14213f341  mov      rcx, qword ptr [rsp + 0xc0]
14213f349  xor      rcx, rsp
14213f34c  call     0x1426c3d40
14213f351  add      rsp, 0xd8
14213f358  pop      rdi
14213f359  pop      rsi
14213f35a  pop      rbp
14213f35b  pop      rbx
14213f35c  ret      
### FUNC 0x14213f360 0x14213f369 len=9
14213f360  push     rbx
14213f362  sub      rsp, 0x30
14213f366  mov      rbx, rdx
### FUNC 0x14213f369 0x14213f3c7 len=94
14213f369  mov      qword ptr [rsp + 0x48], rsi
14213f36e  mov      rdx, qword ptr [rcx + 0x10]
14213f372  mov      qword ptr [rsp + 0x50], rdi
14213f377  mov      rdi, rcx
14213f37a  mov      rcx, rbx
14213f37d  mov      qword ptr [rsp + 0x20], r15
14213f382  call     0x142389510
14213f387  mov      rdx, qword ptr [rdi + 0x18]
14213f38b  mov      rcx, rbx
14213f38e  call     0x142389510
14213f393  mov      rdx, qword ptr [rdi + 0x20]
14213f397  mov      rcx, rbx
14213f39a  call     0x142389510
14213f39f  cmp      byte ptr [rdi + 0xa0], 0
14213f3a6  mov      rcx, rbx
14213f3a9  setne    dl
14213f3ac  call     0x1423891f0
14213f3b1  movsxd   r15, dword ptr [rdi + 0x30]
14213f3b5  mov      rcx, rbx
14213f3b8  mov      rdx, r15
14213f3bb  call     0x142389760
14213f3c0  xor      esi, esi
14213f3c2  test     r15, r15
14213f3c5  jle      0x14213f423
### FUNC 0x14213f3c7 0x14213f423 len=92
14213f3c7  mov      qword ptr [rsp + 0x40], rbp
14213f3cc  mov      ebp, esi
14213f3ce  mov      qword ptr [rsp + 0x28], r14
14213f3d3  mov      r14d, esi
14213f3d6  nop      word ptr [rax + rax]
14213f3e0  mov      rdx, qword ptr [rdi + 0x28]
14213f3e4  mov      rcx, rbx
14213f3e7  mov      rdx, qword ptr [r14 + rdx]
14213f3eb  call     0x142389510
14213f3f0  movsxd   rax, esi
14213f3f3  mov      rdx, rbx
14213f3f6  lea      rcx, [rax + rax*2]
14213f3fa  mov      rax, qword ptr [rdi + 0x28]
14213f3fe  lea      rcx, [rcx + 1]
14213f402  lea      rcx, [rax + rcx*8]
14213f406  call     0x141940540
14213f40b  inc      esi
14213f40d  lea      r14, [r14 + 0x18]
14213f411  inc      rbp
14213f414  cmp      rbp, r15
14213f417  jl       0x14213f3e0
14213f419  mov      r14, qword ptr [rsp + 0x28]
14213f41e  mov      rbp, qword ptr [rsp + 0x40]
### FUNC 0x14213f423 0x14213f451 len=46
14213f423  mov      edx, dword ptr [rdi + 0x98]
14213f429  mov      rcx, rbx
14213f42c  call     0x1423892b0
14213f431  mov      edx, dword ptr [rdi + 0x9c]
14213f437  mov      rcx, rbx
14213f43a  cmp      dword ptr [rdi + 0x98], edx
14213f440  mov      rdi, qword ptr [rsp + 0x50]
14213f445  mov      r15, qword ptr [rsp + 0x20]
14213f44a  mov      rsi, qword ptr [rsp + 0x48]
14213f44f  jne      0x14213f457
### FUNC 0x14213f451 0x14213f461 len=16
14213f451  mov      edx, dword ptr [rip + 0x2048c91]
14213f457  add      rsp, 0x30
14213f45b  pop      rbx
14213f45c  jmp      0x1423892b0
### FUNC 0x14213f510 0x14213f541 len=49
14213f510  push     rbx
14213f512  sub      rsp, 0x20
14213f516  lea      rax, [rcx + 0x18]
14213f51a  mov      dword ptr [rcx + 0x14], 0x80000004
14213f521  mov      qword ptr [rcx + 8], rax
14213f525  mov      rbx, rcx
14213f528  xor      eax, eax
14213f52a  mov      dword ptr [rcx + 0x10], eax
14213f52d  mov      qword ptr [rcx], rax
14213f530  call     0x141bb7280
14213f535  mov      dword ptr [rbx + 0x38], eax
14213f538  mov      rax, rbx
14213f53b  add      rsp, 0x20
14213f53f  pop      rbx
14213f540  ret      
### FUNC 0x14213f550 0x14213f55a len=10
14213f550  mov      qword ptr [rsp + 0x18], rbx
14213f555  push     rbp
14213f556  sub      rsp, 0x20
### FUNC 0x14213f55a 0x14213f575 len=27
14213f55a  mov      qword ptr [rsp + 0x30], rsi
14213f55f  lea      rbx, [rcx + 0x18]
14213f563  movsxd   rsi, dword ptr [rcx + 0x20]
14213f567  xor      ebp, ebp
14213f569  mov      byte ptr [rcx + 0x10], 0
14213f56d  mov      r10, rcx
14213f570  test     rsi, rsi
14213f573  jle      0x14213f5e7
### FUNC 0x14213f575 0x14213f5e7 len=114
14213f575  mov      qword ptr [rsp + 0x38], rdi
14213f57a  mov      edi, ebp
14213f57c  nop      dword ptr [rax]
14213f580  mov      rax, qword ptr [rbx]
14213f583  mov      r8, rbp
14213f586  mov      r11, qword ptr [rax + rdi]
14213f58a  mov      eax, ebp
14213f58c  movsxd   r9, dword ptr [r11 + 0x10]
14213f590  test     r9d, r9d
14213f593  jle      0x14213f5b3
14213f595  mov      rcx, qword ptr [r11 + 8]
14213f599  nop      dword ptr [rax]
14213f5a0  cmp      qword ptr [rcx], r10
14213f5a3  je       0x14213f5bf
14213f5a5  inc      eax
14213f5a7  inc      r8
14213f5aa  add      rcx, 8
14213f5ae  cmp      eax, r9d
14213f5b1  jl       0x14213f5a0
14213f5b3  mov      eax, 0xffffffff
14213f5b8  mov      r8, 0xffffffffffffffff
14213f5bf  lea      ecx, [r9 - 1]
14213f5c3  cmp      eax, ecx
14213f5c5  je       0x14213f5d4
14213f5c7  mov      rdx, qword ptr [r11 + 8]
14213f5cb  mov      rcx, qword ptr [rdx + r9*8 - 8]
14213f5d0  mov      qword ptr [rdx + r8*8], rcx
14213f5d4  dec      dword ptr [r11 + 0x10]
14213f5d8  add      rdi, 0x10
14213f5dc  sub      rsi, 1
14213f5e0  jne      0x14213f580
14213f5e2  mov      rdi, qword ptr [rsp + 0x38]
### FUNC 0x14213f5e7 0x14213f5f8 len=17
14213f5e7  mov      rsi, qword ptr [rsp + 0x30]
14213f5ec  mov      dword ptr [r10 + 0x20], ebp
14213f5f0  mov      rdx, qword ptr [rbx]
14213f5f3  test     rdx, rdx
14213f5f6  je       0x14213f613
### FUNC 0x14213f5f8 0x14213f621 len=41
14213f5f8  cmp      dword ptr [rbx + 0xc], ebp
14213f5fb  jl       0x14213f613
14213f5fd  lea      rcx, [rip + 0x18c2714]
14213f604  call     0x140578190
14213f609  and      dword ptr [rbx + 0xc], 0x80000000
14213f610  mov      qword ptr [rbx], rbp
14213f613  mov      dword ptr [rbx + 8], ebp
14213f616  mov      rbx, qword ptr [rsp + 0x40]
14213f61b  add      rsp, 0x20
14213f61f  pop      rbp
14213f620  ret      
### FUNC 0x14213f630 0x14213f6b2 len=130
14213f630  mov      qword ptr [rsp + 8], rbx
14213f635  mov      qword ptr [rsp + 0x10], rsi
14213f63a  push     rdi
14213f63b  sub      rsp, 0x20
14213f63f  mov      eax, dword ptr [rcx + 0x10]
14213f642  mov      rsi, rcx
14213f645  sub      eax, 1
14213f648  movsxd   rdi, eax
14213f64b  js       0x14213f66d
14213f64d  nop      dword ptr [rax]
14213f650  mov      rax, qword ptr [rsi + 8]
14213f654  mov      rdx, rsi
14213f657  mov      rcx, qword ptr [rax + rdi*8]
14213f65b  mov      r8, rcx
14213f65e  mov      rcx, qword ptr [rcx + 8]
14213f662  call     0x142152920
14213f667  sub      rdi, 1
14213f66b  jns      0x14213f650
14213f66d  xor      edi, edi
14213f66f  mov      qword ptr [rsi], rdi
14213f672  call     0x141bb7280
14213f677  mov      dword ptr [rsi + 0x38], eax
14213f67a  mov      rdx, qword ptr [rsi + 8]
14213f67e  test     rdx, rdx
14213f681  je       0x14213f69f
14213f683  cmp      dword ptr [rsi + 0x14], edi
14213f686  jl       0x14213f69f
14213f688  lea      rcx, [rip + 0x18c2689]
14213f68f  call     0x140578190
14213f694  and      dword ptr [rsi + 0x14], 0x80000000
14213f69b  mov      qword ptr [rsi + 8], rdi
14213f69f  mov      rbx, qword ptr [rsp + 0x30]
14213f6a4  mov      dword ptr [rsi + 0x10], edi
14213f6a7  mov      rsi, qword ptr [rsp + 0x38]
14213f6ac  add      rsp, 0x20
14213f6b0  pop      rdi
14213f6b1  ret      
### FUNC 0x14213f6c0 0x14213f6f5 len=53
14213f6c0  push     rbp
14213f6c2  push     rsi
14213f6c3  push     r12
14213f6c5  push     r13
14213f6c7  sub      rsp, 0x28
14213f6cb  mov      rax, qword ptr [rcx]
14213f6ce  xor      r13d, r13d
14213f6d1  mov      rbp, rcx
14213f6d4  test     rax, rax
14213f6d7  je       0x14213f6e6
14213f6d9  mov      rax, qword ptr [rax + 0x90]
14213f6e0  mov      r12, qword ptr [rax + 8]
14213f6e4  jmp      0x14213f6e9
14213f6e6  mov      r12, r13
14213f6e9  mov      esi, dword ptr [rcx + 0x10]
14213f6ec  sub      esi, 1
14213f6ef  js       0x14213f803
### FUNC 0x14213f6f5 0x14213f803 len=270
14213f6f5  mov      qword ptr [rsp + 0x60], r14
14213f6fa  mov      qword ptr [rsp + 0x20], r15
14213f6ff  mov      qword ptr [rsp + 0x50], rbx
14213f704  mov      qword ptr [rsp + 0x58], rdi
14213f709  nop      dword ptr [rax]
14213f710  mov      rax, qword ptr [rbp + 8]
14213f714  movsxd   rcx, esi
14213f717  mov      r15, qword ptr [rax + rcx*8]
14213f71b  mov      r14, qword ptr [r15]
14213f71e  cmp      byte ptr [r14 + 0x928], r13b
14213f725  jne      0x14213f7e6
14213f72b  mov      rdi, qword ptr [r15 + 8]
14213f72f  mov      rcx, rdi
14213f732  call     0x140764d40
14213f737  mov      rbx, rax
14213f73a  cmp      r12, r14
14213f73d  jne      0x14213f794
14213f73f  lea      rax, [rdi + 0x10]
14213f743  cmp      r15, rax
14213f746  jne      0x14213f7d7
14213f74c  test     dword ptr [rdi + 0x1b4], 0x20000
14213f756  je       0x14213f766
14213f758  mov      rax, qword ptr [rbx]
14213f75b  mov      rcx, rbx
14213f75e  call     qword ptr [rax + 0x158]
14213f764  jmp      0x14213f769
14213f766  mov      rbx, r13
14213f769  mov      rax, qword ptr [rdi]
14213f76c  mov      rcx, rdi
14213f76f  mov      rdx, qword ptr [rbp]
14213f773  call     qword ptr [rax + 0xc8]
14213f779  mov      rcx, rdi
14213f77c  call     0x1421522e0
14213f781  test     rbx, rbx
14213f784  je       0x14213f7df
14213f786  mov      rax, qword ptr [rbx]
14213f789  mov      rcx, rbx
14213f78c  call     qword ptr [rax + 0x160]
14213f792  jmp      0x14213f7df
14213f794  mov      eax, dword ptr [r14 + 0x914]
14213f79b  cmp      eax, -2
14213f79e  jbe      0x14213f7b2
14213f7a0  mov      rax, qword ptr [r14]
14213f7a3  mov      rcx, r14
14213f7a6  mov      dword ptr [r14 + 0x914], r13d
14213f7ad  call     qword ptr [rax + 0x20]
14213f7b0  jmp      0x14213f7bd
14213f7b2  test     eax, eax
14213f7b4  je       0x14213f7bd
14213f7b6  mov      dword ptr [r14 + 0x914], r13d
14213f7bd  lea      rax, [rdi + 0x10]
14213f7c1  mov      byte ptr [r14 + 0x43c], r13b
14213f7c8  cmp      r15, rax
14213f7cb  jne      0x14213f7d7
14213f7cd  mov      rcx, rdi
14213f7d0  call     0x14214d400
14213f7d5  jmp      0x14213f7df
14213f7d7  mov      rcx, rdi
14213f7da  call     0x14214eb70
14213f7df  cmp      esi, dword ptr [rbp + 0x10]
14213f7e2  cmovg    esi, dword ptr [rbp + 0x10]
14213f7e6  sub      esi, 1
14213f7e9  jns      0x14213f710
14213f7ef  mov      r15, qword ptr [rsp + 0x20]
14213f7f4  mov      r14, qword ptr [rsp + 0x60]
14213f7f9  mov      rdi, qword ptr [rsp + 0x58]
14213f7fe  mov      rbx, qword ptr [rsp + 0x50]
### FUNC 0x14213f803 0x14213f80e len=11
14213f803  add      rsp, 0x28
14213f807  pop      r13
14213f809  pop      r12
14213f80b  pop      rsi
14213f80c  pop      rbp
14213f80d  ret      
### FUNC 0x14213f810 0x14213f867 len=87
14213f810  mov      qword ptr [rsp + 8], rbx
14213f815  push     rdi
14213f816  sub      rsp, 0x20
14213f81a  mov      eax, dword ptr [rcx + 0x10]
14213f81d  mov      rbx, rcx
14213f820  sub      eax, 1
14213f823  movsxd   rdi, eax
14213f826  js       0x14213f84d
14213f828  nop      dword ptr [rax + rax]
14213f830  mov      rax, qword ptr [rbx + 8]
14213f834  mov      rdx, rbx
14213f837  mov      rcx, qword ptr [rax + rdi*8]
14213f83b  mov      r8, rcx
14213f83e  mov      rcx, qword ptr [rcx + 8]
14213f842  call     0x142152920
14213f847  sub      rdi, 1
14213f84b  jns      0x14213f830
14213f84d  mov      qword ptr [rbx], 0
14213f854  call     0x141bb7280
14213f859  mov      dword ptr [rbx + 0x38], eax
14213f85c  mov      rbx, qword ptr [rsp + 0x30]
14213f861  add      rsp, 0x20
14213f865  pop      rdi
14213f866  ret      
### FUNC 0x14213f870 0x14213f8c5 len=85
14213f870  mov      qword ptr [rsp + 8], rbx
14213f875  mov      qword ptr [rsp + 0x10], rdx
14213f87a  push     rdi
14213f87b  sub      rsp, 0x20
14213f87f  mov      rdi, rdx
14213f882  mov      rbx, rcx
14213f885  add      rcx, 8
14213f889  lea      rdx, [rsp + 0x38]
14213f88e  call     0x140565db0
14213f893  mov      rcx, qword ptr [rbx]
14213f896  test     rcx, rcx
14213f899  je       0x14213f8ba
14213f89b  mov      rdx, qword ptr [rdi + 8]
14213f89f  mov      r9d, dword ptr [rbx + 0x10]
14213f8a3  dec      r9d
14213f8a6  mov      r8d, dword ptr [rdx + 0x1b4]
14213f8ad  shr      r8d, 0x13
14213f8b1  and      r8b, 1
14213f8b5  call     0x142154eb0
14213f8ba  mov      rbx, qword ptr [rsp + 0x30]
14213f8bf  add      rsp, 0x20
14213f8c3  pop      rdi
14213f8c4  ret      
### FUNC 0x14213f8d0 0x14213f8e2 len=18
14213f8d0  push     rdi
14213f8d2  movsxd   rdi, dword ptr [rcx + 0x20]
14213f8d6  mov      r10, rcx
14213f8d9  mov      byte ptr [rcx + 0x10], 0
14213f8dd  test     rdi, rdi
14213f8e0  jle      0x14213f95d
### FUNC 0x14213f8e2 0x14213f95d len=123
14213f8e2  mov      qword ptr [rsp + 0x10], rbx
14213f8e7  xor      ebx, ebx
14213f8e9  nop      dword ptr [rax]
14213f8f0  mov      rax, qword ptr [r10 + 0x18]
14213f8f4  xor      r8d, r8d
14213f8f7  mov      r11, qword ptr [rbx + rax]
14213f8fb  xor      eax, eax
14213f8fd  movsxd   r9, dword ptr [r11 + 0x10]
14213f901  test     r9d, r9d
14213f904  jle      0x14213f923
14213f906  mov      rcx, qword ptr [r11 + 8]
14213f90a  nop      word ptr [rax + rax]
14213f910  cmp      qword ptr [rcx], r10
14213f913  je       0x14213f92f
14213f915  inc      eax
14213f917  inc      r8
14213f91a  add      rcx, 8
14213f91e  cmp      eax, r9d
14213f921  jl       0x14213f910
14213f923  mov      eax, 0xffffffff
14213f928  mov      r8, 0xffffffffffffffff
14213f92f  lea      ecx, [r9 - 1]
14213f933  cmp      eax, ecx
14213f935  je       0x14213f944
14213f937  mov      rdx, qword ptr [r11 + 8]
14213f93b  mov      rcx, qword ptr [rdx + r9*8 - 8]
14213f940  mov      qword ptr [rdx + r8*8], rcx
14213f944  dec      dword ptr [r11 + 0x10]
14213f948  add      rbx, 0x10
14213f94c  sub      rdi, 1
14213f950  jne      0x14213f8f0
14213f952  mov      rbx, qword ptr [rsp + 0x10]
14213f957  mov      dword ptr [r10 + 0x20], edi
14213f95b  pop      rdi
14213f95c  ret      
### FUNC 0x14213f95d 0x14213f966 len=9
14213f95d  mov      dword ptr [rcx + 0x20], 0
14213f964  pop      rdi
14213f965  ret      
### FUNC 0x14213fa40 0x14213fa6a len=42
14213fa40  mov      qword ptr [rsp + 8], rbx
14213fa45  push     rdi
14213fa46  sub      rsp, 0x20
14213fa4a  mov      rbx, rcx
14213fa4d  mov      rdi, rdx
14213fa50  mov      rcx, rdx
14213fa53  call     0x14214dc60
14213fa58  mov      qword ptr [rbx], rax
14213fa5b  mov      qword ptr [rbx + 8], rdi
14213fa5f  mov      rbx, qword ptr [rsp + 0x30]
14213fa64  add      rsp, 0x20
14213fa68  pop      rdi
14213fa69  ret      
### FUNC 0x14213fa70 0x14213fa85 len=21
14213fa70  push     rdi
14213fa72  sub      rsp, 0x20
14213fa76  mov      rdi, rdx
14213fa79  shl      rdi, 5
14213fa7d  add      rdi, rcx
14213fa80  cmp      rcx, rdi
14213fa83  je       0x14213fad2
### FUNC 0x14213fa85 0x14213fad2 len=77
14213fa85  mov      qword ptr [rsp + 0x30], rbx
14213fa8a  lea      rbx, [rcx + 0x14]
14213fa8e  mov      qword ptr [rsp + 0x38], rsi
14213fa93  xor      esi, esi
14213fa95  mov      rdx, qword ptr [rbx - 0xc]
14213fa99  test     rdx, rdx
14213fa9c  je       0x14213fab8
14213fa9e  cmp      dword ptr [rbx], esi
14213faa0  jl       0x14213fab8
14213faa2  lea      rcx, [rip + 0x18c226f]
14213faa9  call     0x140578190
14213faae  and      dword ptr [rbx], 0x80000000
14213fab4  mov      qword ptr [rbx - 0xc], rsi
14213fab8  mov      dword ptr [rbx - 4], esi
14213fabb  add      rbx, 0x20
14213fabf  lea      rax, [rbx - 0x14]
14213fac3  cmp      rax, rdi
14213fac6  jne      0x14213fa95
14213fac8  mov      rsi, qword ptr [rsp + 0x38]
14213facd  mov      rbx, qword ptr [rsp + 0x30]
### FUNC 0x14213fad2 0x14213fad8 len=6
14213fad2  add      rsp, 0x20
14213fad6  pop      rdi
14213fad7  ret      
### FUNC 0x14213fae0 0x14213fee9 len=1033
14213fae0  mov      qword ptr [rsp + 8], rbx
14213fae5  mov      qword ptr [rsp + 0x10], rsi
14213faea  mov      qword ptr [rsp + 0x18], rdi
14213faef  push     r14
14213faf1  sub      rsp, 0x40
14213faf5  mov      word ptr [rcx + 0x40], r9w
14213fafa  lea      rax, [rip + 0x1255717]
14213fb01  mov      qword ptr [rcx], rax
14213fb04  xor      ebx, ebx
14213fb06  mov      qword ptr [rcx + 0x18], rbx
14213fb0a  mov      rsi, rdx
14213fb0d  mov      qword ptr [rcx + 0x20], rbx
14213fb11  mov      rdi, rcx
14213fb14  mov      qword ptr [rcx + 0x28], rbx
14213fb18  mov      qword ptr [rcx + 0x30], rbx
14213fb1c  mov      qword ptr [rcx + 0x38], rdx
14213fb20  mov      qword ptr [rcx + 8], rbx
14213fb24  mov      word ptr [rcx + 0x10], bx
14213fb28  mov      rax, qword ptr [rip + 0x20810d9]
14213fb2f  mov      qword ptr [rcx + 0x48], rax
14213fb33  movzx    eax, byte ptr [rsp + 0x78]
14213fb38  mov      byte ptr [rcx + 0x8c], al
14213fb3e  lea      rax, [rcx + 0xa0]
14213fb45  mov      qword ptr [rcx + 0x90], rax
14213fb4c  lea      rax, [rcx + 0x120]
14213fb53  mov      qword ptr [rcx + 0x110], rax
14213fb5a  lea      rax, [rcx + 0x208]
14213fb61  mov      qword ptr [rcx + 0x1f8], rax
14213fb68  lea      rax, [rcx + 0x228]
14213fb6f  mov      qword ptr [rcx + 0x218], rax
14213fb76  lea      rax, [rcx + 0x278]
14213fb7d  mov      qword ptr [rcx + 0x268], rax
14213fb84  lea      rax, [rcx + 0x2a8]
14213fb8b  mov      qword ptr [rcx + 0x80], rbx
14213fb92  mov      dword ptr [rcx + 0x98], ebx
14213fb98  mov      dword ptr [rcx + 0x9c], 0x80000004
14213fba2  mov      qword ptr [rcx + 0xd0], rbx
14213fba9  mov      qword ptr [rcx + 0xd8], rbx
14213fbb0  mov      qword ptr [rcx + 0xe8], rbx
14213fbb7  mov      qword ptr [rcx + 0xf0], rbx
14213fbbe  mov      qword ptr [rcx + 0xf8], rbx
14213fbc5  mov      qword ptr [rcx + 0x100], rbx
14213fbcc  mov      dword ptr [rcx + 0x108], ebx
14213fbd2  mov      dword ptr [rcx + 0x118], ebx
14213fbd8  mov      dword ptr [rcx + 0x11c], 0x80000004
14213fbe2  mov      dword ptr [rcx + 0x200], ebx
14213fbe8  mov      dword ptr [rcx + 0x204], 0x80000002
14213fbf2  mov      dword ptr [rcx + 0x220], ebx
14213fbf8  mov      dword ptr [rcx + 0x224], 0x80000002
14213fc02  mov      dword ptr [rcx + 0x270], ebx
14213fc08  mov      dword ptr [rcx + 0x274], 0x80000001
14213fc12  mov      qword ptr [rcx + 0x280], r8
14213fc19  mov      qword ptr [rcx + 0x298], rax
14213fc20  mov      word ptr [rcx + 0x50], bx
14213fc24  mov      dword ptr [rcx + 0x54], 0xffffffff
14213fc2b  mov      dword ptr [rcx + 0x58], ebx
14213fc2e  mov      word ptr [rcx + 0x5c], bx
14213fc32  mov      byte ptr [rcx + 0x5e], bl
14213fc35  mov      word ptr [rcx + 0x60], bx
14213fc39  mov      qword ptr [rcx + 0x68], rbx
14213fc3d  mov      qword ptr [rcx + 0x70], rbx
14213fc41  mov      dword ptr [rcx + 0x78], 0xffffffff
14213fc48  mov      dword ptr [rcx + 0x88], ebx
14213fc4e  mov      word ptr [rcx + 0xc0], bx
14213fc55  mov      qword ptr [rcx + 0x288], 0xffffffffffffffff
14213fc60  mov      qword ptr [rcx + 0x290], rbx
14213fc67  mov      dword ptr [rcx + 0x2a0], ebx
14213fc6d  mov      dword ptr [rcx + 0x2a4], 0x80000004
14213fc77  mov      eax, dword ptr [rip + 0x204846b]
14213fc7d  mov      dword ptr [rcx + 0x2c8], eax
14213fc83  mov      eax, dword ptr [rip + 0x204845f]
14213fc89  mov      dword ptr [rcx + 0x2cc], eax
14213fc8f  mov      qword ptr [rcx + 0x2d0], rbx
14213fc96  mov      qword ptr [rcx + 0x2d8], rbx
14213fc9d  mov      dword ptr [rcx + 0x2e0], ebx
14213fca3  mov      qword ptr [rcx + 0x2e8], rbx
14213fcaa  mov      qword ptr [rcx + 0x2f0], rbx
14213fcb1  mov      dword ptr [rcx + 0x2f8], ebx
14213fcb7  mov      qword ptr [rcx + 0x300], rbx
14213fcbe  mov      qword ptr [rcx + 0x308], rbx
14213fcc5  mov      dword ptr [rcx + 0x310], ebx
14213fccb  mov      qword ptr [rcx + 0x318], rbx
14213fcd2  mov      qword ptr [rcx + 0x320], rbx
14213fcd9  mov      dword ptr [rcx + 0x328], ebx
14213fcdf  mov      qword ptr [rcx + 0x330], rbx
14213fce6  mov      qword ptr [rcx + 0x338], rbx
14213fced  lea      rax, [rip + 0x125550c]
14213fcf4  mov      dword ptr [rcx + 0x340], ebx
14213fcfa  mov      qword ptr [rcx + 0x388], rax
14213fd01  mov      qword ptr [rcx + 0x348], rbx
14213fd08  mov      qword ptr [rcx + 0x350], rbx
14213fd0f  mov      dword ptr [rcx + 0x358], ebx
14213fd15  mov      qword ptr [rcx + 0x360], rbx
14213fd1c  mov      qword ptr [rcx + 0x368], rbx
14213fd23  mov      dword ptr [rcx + 0x370], ebx
14213fd29  mov      qword ptr [rcx + 0x378], rbx
14213fd30  mov      qword ptr [rcx + 0x380], rbx
14213fd37  mov      qword ptr [rcx + 0x390], rbx
14213fd3e  mov      qword ptr [rcx + 0x398], rbx
14213fd45  mov      qword ptr [rcx + 0x3a0], rbx
14213fd4c  mov      qword ptr [rcx + 0x3b0], rbx
14213fd53  mov      qword ptr [rcx + 0x3a8], rbx
14213fd5a  mov      eax, dword ptr [rdx + 0x914]
14213fd60  cmp      eax, -2
14213fd63  jbe      0x14213fd76
14213fd65  mov      rax, qword ptr [rdx]
14213fd68  mov      rcx, rdx
14213fd6b  mov      dword ptr [rdx + 0x914], ebx
14213fd71  call     qword ptr [rax + 0x20]
14213fd74  jmp      0x14213fd80
14213fd76  test     eax, eax
14213fd78  je       0x14213fd80
14213fd7a  mov      dword ptr [rdx + 0x914], ebx
14213fd80  xor      edx, edx
14213fd82  mov      byte ptr [rsi + 0x43c], bl
14213fd88  mov      ecx, 0x240
14213fd8d  call     0x141baff30
14213fd92  test     rax, rax
14213fd95  je       0x14213fda4
14213fd97  mov      rdx, rdi
14213fd9a  mov      rcx, rax
14213fd9d  call     0x142153230
14213fda2  jmp      0x14213fda7
14213fda4  mov      rax, rbx
14213fda7  mov      qword ptr [rdi + 0xc8], rax
14213fdae  mov      qword ptr [rdi + 0x3a0], rdi
14213fdb5  cmp      dword ptr [rsp + 0x70], ebx
14213fdb9  je       0x14213fdc5
14213fdbb  or       dword ptr [rdi + 0x3b0], 0x800
14213fdc5  mov      rdx, qword ptr [rdi + 0x280]
14213fdcc  lea      rcx, [rdi + 0x288]
14213fdd3  xor      r8d, r8d
14213fdd6  mov      qword ptr [rdi + 0xe0], rbx
14213fddd  call     0x141fd3950
14213fde2  shr      eax, 0x1f
14213fde5  test     al, al
14213fde7  je       0x14213fed0
14213fded  movzx    eax, byte ptr [rip + 0x1255638]
14213fdf4  lea      rcx, [rip + 0x1255632]
14213fdfb  mov      r8, qword ptr [rdi + 0x280]
14213fe02  lea      rsi, [rip + 0x1255617]
14213fe09  test     al, al
14213fe0b  cmove    rsi, rcx
14213fe0f  cmp      byte ptr [rip + 0x1961da6], bl
14213fe15  je       0x14213fe58
14213fe17  test     dword ptr [rip + 0x1961d97], 0xffffff
14213fe21  jbe      0x14213fe51
14213fe23  lea      rdx, [rip + 0x1961d86]
14213fe2a  nop      word ptr [rax + rax]
14213fe30  mov      eax, ebx
14213fe32  inc      ebx
14213fe34  lea      rcx, [rax + rdx]
14213fe38  and      eax, 7
14213fe3b  movzx    eax, byte ptr [rax + rdx]
14213fe3f  xor      byte ptr [rcx + 0xc], al
14213fe42  mov      eax, dword ptr [rip + 0x1961d70]
14213fe48  and      eax, 0xffffff
14213fe4d  cmp      ebx, eax
14213fe4f  jb       0x14213fe30
14213fe51  mov      byte ptr [rip + 0x1961d63], 0
14213fe58  lea      rdx, [rip + 0x1961d5d]
14213fe5f  lea      rcx, [rsp + 0x20]
14213fe64  call     0x141bb9610
14213fe69  mov      rdx, rax
14213fe6c  cmp      dword ptr [rax + 0x14], 0x10
14213fe70  jbe      0x14213fe75
14213fe72  mov      rdx, qword ptr [rax]
14213fe75  mov      rcx, qword ptr [rdi + 0x38]
14213fe79  mov      r9d, 0x3fd
14213fe7f  mov      r8, rsi
14213fe82  mov      rax, qword ptr [rcx]
14213fe85  call     qword ptr [rax + 0x238]
14213fe8b  lea      rcx, [rsp + 0x20]
14213fe90  call     0x141bb8ea0
14213fe95  mov      rax, qword ptr [rdi + 0x288]
14213fe9c  cmp      rax, -1
14213fea0  je       0x14213fec5
14213fea2  mov      rdx, rax
14213fea5  and      rdx, 0xffffffffffffffc0
14213fea9  je       0x14213fec5
14213feab  xor      eax, dword ptr [rdx + 8]
14213feae  test     al, 0x3f
14213feb0  jne      0x14213fec5
14213feb2  lea      r8, [rdi + 0x288]
14213feb9  lea      rcx, [rip + 0x2078270]
14213fec0  call     0x141fd7050
14213fec5  mov      qword ptr [rdi + 0x288], 0xffffffffffffffff
14213fed0  mov      rbx, qword ptr [rsp + 0x50]
14213fed5  mov      rax, rdi
14213fed8  mov      rdi, qword ptr [rsp + 0x60]
14213fedd  mov      rsi, qword ptr [rsp + 0x58]
14213fee2  add      rsp, 0x40
14213fee6  pop      r14
14213fee8  ret      
### FUNC 0x14213fef0 0x14213ff05 len=21
14213fef0  mov      qword ptr [rsp + 0x10], rbx
14213fef5  push     rdi
14213fef6  sub      rsp, 0x20
14213fefa  mov      rbx, qword ptr [rcx]
14213fefd  mov      rdi, rcx
14213ff00  test     rbx, rbx
14213ff03  je       0x14213ff75
### FUNC 0x14213ff05 0x14213ff3c len=55
14213ff05  mov      qword ptr [rsp + 0x30], rsi
14213ff0a  movsxd   rsi, dword ptr [rcx + 8]
14213ff0e  shl      rsi, 4
14213ff12  add      rsi, rbx
14213ff15  cmp      rbx, rsi
14213ff18  je       0x14213ff31
14213ff1a  nop      word ptr [rax + rax]
14213ff20  mov      rcx, rbx
14213ff23  call     0x140726550
14213ff28  add      rbx, 0x10
14213ff2c  cmp      rbx, rsi
14213ff2f  jne      0x14213ff20
14213ff31  cmp      dword ptr [rdi + 0xc], 0
14213ff35  mov      rsi, qword ptr [rsp + 0x30]
14213ff3a  jl       0x14213ff65
### FUNC 0x14213ff3c 0x14213ff85 len=73
14213ff3c  mov      rdx, qword ptr [rdi]
14213ff3f  lea      rcx, [rip + 0x18c1dd2]
14213ff46  call     0x140578190
14213ff4b  xor      eax, eax
14213ff4d  and      dword ptr [rdi + 0xc], 0x80000000
14213ff54  mov      qword ptr [rdi], rax
14213ff57  mov      dword ptr [rdi + 8], eax
14213ff5a  mov      rbx, qword ptr [rsp + 0x38]
14213ff5f  add      rsp, 0x20
14213ff63  pop      rdi
14213ff64  ret      
14213ff65  xor      eax, eax
14213ff67  mov      dword ptr [rdi + 8], eax
14213ff6a  mov      rbx, qword ptr [rsp + 0x38]
14213ff6f  add      rsp, 0x20
14213ff73  pop      rdi
14213ff74  ret      
14213ff75  mov      rbx, qword ptr [rsp + 0x38]
14213ff7a  xor      eax, eax
14213ff7c  mov      dword ptr [rcx + 8], eax
14213ff7f  add      rsp, 0x20
14213ff83  pop      rdi
14213ff84  ret      
### FUNC 0x14213ff90 0x142140133 len=419
14213ff90  mov      qword ptr [rsp + 8], rbx
14213ff95  push     rdi
14213ff96  sub      rsp, 0x20
14213ff9a  lea      rax, [rip + 0x1255277]
14213ffa1  mov      rbx, rcx
14213ffa4  mov      qword ptr [rcx], rax
14213ffa7  add      rcx, 0x388
14213ffae  call     0x1421c0300
14213ffb3  mov      rdx, qword ptr [rbx + 0x378]
14213ffba  xor      edi, edi
14213ffbc  test     rdx, rdx
14213ffbf  je       0x14213ffe6
14213ffc1  cmp      dword ptr [rbx + 0x384], edi
14213ffc7  jl       0x14213ffe6
14213ffc9  lea      rcx, [rip + 0x18c1d48]
14213ffd0  call     0x140578190
14213ffd5  and      dword ptr [rbx + 0x384], 0x80000000
14213ffdf  mov      qword ptr [rbx + 0x378], rdi
14213ffe6  mov      dword ptr [rbx + 0x380], edi
14213ffec  mov      rdx, qword ptr [rbx + 0x298]
14213fff3  test     rdx, rdx
14213fff6  je       0x14214001d
14213fff8  cmp      dword ptr [rbx + 0x2a4], edi
14213fffe  jl       0x14214001d
142140000  lea      rcx, [rip + 0x18c1d11]
142140007  call     0x140578190
14214000c  and      dword ptr [rbx + 0x2a4], 0x80000000
142140016  mov      qword ptr [rbx + 0x298], rdi
14214001d  lea      rcx, [rbx + 0x218]
142140024  mov      dword ptr [rbx + 0x2a0], edi
14214002a  call     0x142140140
14214002f  mov      rdx, qword ptr [rbx + 0x1f8]
142140036  test     rdx, rdx
142140039  je       0x142140060
14214003b  cmp      dword ptr [rbx + 0x204], edi
142140041  jl       0x142140060
142140043  lea      rcx, [rip + 0x18c1cce]
14214004a  call     0x140578190
14214004f  and      dword ptr [rbx + 0x204], 0x80000000
142140059  mov      qword ptr [rbx + 0x1f8], rdi
142140060  lea      rcx, [rbx + 0x110]
142140067  mov      dword ptr [rbx + 0x200], edi
14214006d  call     0x14081d810
142140072  mov      rdx, qword ptr [rbx + 0xe8]
142140079  test     rdx, rdx
14214007c  je       0x1421400a3
14214007e  cmp      dword ptr [rbx + 0xf4], edi
142140084  jl       0x1421400a3
142140086  lea      rcx, [rip + 0x18c1c8b]
14214008d  call     0x140578190
142140092  and      dword ptr [rbx + 0xf4], 0x80000000
14214009c  mov      qword ptr [rbx + 0xe8], rdi
1421400a3  mov      dword ptr [rbx + 0xf0], edi
1421400a9  mov      rdx, qword ptr [rbx + 0xd0]
1421400b0  test     rdx, rdx
1421400b3  je       0x1421400da
1421400b5  cmp      dword ptr [rbx + 0xdc], edi
1421400bb  jl       0x1421400da
1421400bd  lea      rcx, [rip + 0x18c1c54]
1421400c4  call     0x140578190
1421400c9  and      dword ptr [rbx + 0xdc], 0x80000000
1421400d3  mov      qword ptr [rbx + 0xd0], rdi
1421400da  mov      dword ptr [rbx + 0xd8], edi
1421400e0  mov      rdx, qword ptr [rbx + 0x90]
1421400e7  test     rdx, rdx
1421400ea  je       0x142140111
1421400ec  cmp      dword ptr [rbx + 0x9c], edi
1421400f2  jl       0x142140111
1421400f4  lea      rcx, [rip + 0x18c1c1d]
1421400fb  call     0x140578190
142140100  and      dword ptr [rbx + 0x9c], 0x80000000
14214010a  mov      qword ptr [rbx + 0x90], rdi
142140111  lea      rcx, [rbx + 0x28]
142140115  mov      dword ptr [rbx + 0x98], edi
14214011b  call     0x14213fef0
142140120  lea      rcx, [rbx + 0x18]
142140124  mov      rbx, qword ptr [rsp + 0x30]
142140129  add      rsp, 0x20
14214012d  pop      rdi
14214012e  jmp      0x140726550
