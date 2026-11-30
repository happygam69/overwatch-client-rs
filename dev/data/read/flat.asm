### FUNC 0x142ccad80 0x142ccb052 len=722
142ccad80  mov      qword ptr [rsp + 0x18], rbx
142ccad85  push     rbp
142ccad86  push     rsi
142ccad87  push     rdi
142ccad88  push     r12
142ccad8a  push     r13
142ccad8c  push     r14
142ccad8e  push     r15
142ccad90  sub      rsp, 0x240
142ccad97  mov      rax, qword ptr [rip + 0xdfb1a2]
142ccad9e  xor      rax, rsp
142ccada1  mov      qword ptr [rsp + 0x230], rax
142ccada9  movsxd   rbx, dword ptr [rcx + 0x2c]
142ccadad  lea      rdi, [rip + 0x2afc4c]
142ccadb4  mov      rbp, rcx
142ccadb7  mov      dword ptr [rdx + 0x20], ebx
142ccadba  mov      ecx, ebx
142ccadbc  mov      qword ptr [rsp + 0x20], rdi
142ccadc1  mov      r12d, r8d
142ccadc4  shl      ecx, 5
142ccadc7  mov      r15, rdx
142ccadca  xor      r9d, r9d
142ccadcd  mov      r8, rdi
142ccadd0  mov      edx, 0x10
142ccadd5  call     0x142cadee0
142ccadda  mov      r8, rbx
142ccaddd  mov      qword ptr [r15 + 0x10], rax
142ccade1  shl      r8, 5
142ccade5  xor      edx, edx
142ccade7  mov      rcx, rax
142ccadea  call     0x142efe950
142ccadef  mov      ecx, dword ptr [rbp + 0x38]
142ccadf2  xor      r9d, r9d
142ccadf5  mov      rbx, qword ptr [r15 + 0x10]
142ccadf9  mov      r8, rdi
142ccadfc  mov      dword ptr [r15 + 0x18], ecx
142ccae00  mov      edx, 0x10
142ccae05  shl      ecx, 5
142ccae08  mov      qword ptr [rsp + 0x20], rdi
142ccae0d  call     0x142cadee0
142ccae12  movsxd   r8, dword ptr [r15 + 0x18]
142ccae16  xor      edx, edx
142ccae18  shl      r8, 5
142ccae1c  mov      rcx, rax
142ccae1f  mov      qword ptr [r15], rax
142ccae22  call     0x142efe950
142ccae27  movdqa   xmm3, xmmword ptr [rip + 0x453291]
142ccae2f  mov      r11d, 1
142ccae35  maxps    xmm3, xmmword ptr [rip + 0x921ed4]
142ccae3c  mov      r9, qword ptr [r15]
142ccae3f  xor      r13d, r13d
142ccae42  mov      r14d, r11d
142ccae45  mov      dword ptr [rsp + 0x30], r12d
142ccae4a  mov      esi, r13d
142ccae4d  mov      edi, r11d
142ccae50  movsxd   rax, dword ptr [rsp + rdi*4 + 0x2c]
142ccae55  mov      rcx, rdi
142ccae58  mov      r8, qword ptr [rbp + 0x30]
142ccae5c  dec      rdi
142ccae5f  lea      rdx, [rax + rax*4]
142ccae63  add      rdx, rdx
142ccae66  mov      eax, dword ptr [r8 + rdx*8 + 0x40]
142ccae6b  cmp      esi, eax
142ccae6d  cmovg    eax, esi
142ccae70  mov      esi, eax
142ccae72  mov      eax, dword ptr [r8 + rdx*8 + 0x3c]
142ccae77  test     eax, eax
142ccae79  jle      0x142ccaf14
142ccae7f  mov      rcx, qword ptr [r8 + rdx*8 + 0x28]
142ccae84  mov      r10d, r13d
142ccae87  mov      byte ptr [r9 + 0x1f], al
142ccae8b  mov      rax, rbx
142ccae8e  sub      rax, qword ptr [r15 + 0x10]
142ccae92  sar      rax, 5
142ccae96  mov      dword ptr [r9 + 0x18], eax
142ccae9a  mov      byte ptr [r9 + 0x1e], 3
142ccae9f  movzx    eax, word ptr [r8 + rdx*8 + 0x44]
142ccaea5  mov      word ptr [r9 + 0x1c], ax
142ccaeaa  cmp      dword ptr [r8 + rdx*8 + 0x3c], r13d
142ccaeaf  jle      0x142ccaf0d
142ccaeb1  add      rcx, 0x3c
142ccaeb5  nop      word ptr [rax + rax]
142ccaec0  mov      eax, dword ptr [rcx - 4]
142ccaec3  lea      rcx, [rcx + 0x60]
142ccaec7  mov      dword ptr [rbx], eax
142ccaec9  inc      r10d
142ccaecc  mov      eax, dword ptr [rcx - 0x60]
142ccaecf  mov      dword ptr [rbx + 4], eax
142ccaed2  mov      eax, dword ptr [rcx - 0x5c]
142ccaed5  mov      dword ptr [rbx + 8], eax
142ccaed8  mov      eax, dword ptr [rcx - 0x58]
142ccaedb  mov      dword ptr [rbx + 0xc], eax
142ccaede  mov      eax, dword ptr [rcx - 0x54]
142ccaee1  mov      dword ptr [rbx + 0x10], eax
142ccaee4  mov      eax, dword ptr [rcx - 0x50]
142ccaee7  mov      dword ptr [rbx + 0x14], eax
142ccaeea  movzx    eax, word ptr [rcx - 0x4c]
142ccaeee  mov      word ptr [rbx + 0x18], ax
142ccaef2  movzx    eax, word ptr [rcx - 0x4a]
142ccaef6  mov      word ptr [rbx + 0x1a], ax
142ccaefa  movzx    eax, word ptr [rcx - 0x48]
142ccaefe  mov      word ptr [rbx + 0x1c], ax
142ccaf02  add      rbx, 0x20
142ccaf06  cmp      r10d, dword ptr [r8 + rdx*8 + 0x3c]
142ccaf0b  jl       0x142ccaec0
142ccaf0d  mov      eax, 0xffffffff
142ccaf12  jmp      0x142ccaf4a
142ccaf14  mov      dword ptr [r9 + 0x18], r13d
142ccaf18  mov      byte ptr [r9 + 0x1f], r13b
142ccaf1c  movzx    eax, byte ptr [r8 + rdx*8 + 0x30]
142ccaf22  mov      byte ptr [r9 + 0x1e], al
142ccaf26  movzx    eax, word ptr [r8 + rdx*8 + 0x44]
142ccaf2c  mov      word ptr [r9 + 0x1c], ax
142ccaf31  mov      eax, dword ptr [r8 + rdx*8 + 0x38]
142ccaf36  mov      dword ptr [rsp + rdi*4 + 0x30], eax
142ccaf3a  lea      rdi, [rcx + 1]
142ccaf3e  mov      eax, dword ptr [r8 + rdx*8 + 0x34]
142ccaf43  mov      dword ptr [rsp + rcx*4 + 0x30], eax
142ccaf47  mov      eax, r11d
142ccaf4a  movups   xmm1, xmmword ptr [r8 + rdx*8]
142ccaf4f  add      r14d, eax
142ccaf52  subps    xmm1, xmm3
142ccaf55  mov      rax, r9
142ccaf58  movaps   xmm2, xmm3
142ccaf5b  addps    xmm2, xmmword ptr [r8 + rdx*8 + 0x10]
142ccaf61  movss    dword ptr [r9], xmm1
142ccaf66  movaps   xmm0, xmm1
142ccaf69  shufps   xmm0, xmm1, 0x55
142ccaf6d  movss    dword ptr [r9 + 4], xmm0
142ccaf73  movaps   xmm0, xmm2
142ccaf76  movss    dword ptr [r9 + 0xc], xmm2
142ccaf7c  shufps   xmm0, xmm2, 0x55
142ccaf80  movss    dword ptr [r9 + 0x10], xmm0
142ccaf86  shufps   xmm2, xmm2, 0xaa
142ccaf8a  movss    dword ptr [r9 + 0x14], xmm2
142ccaf90  shufps   xmm1, xmm1, 0xaa
142ccaf94  movss    dword ptr [r9 + 8], xmm1
142ccaf9a  add      r9, 0x20
142ccaf9e  mov      qword ptr [r8 + rdx*8 + 0x20], rax
142ccafa3  test     r14d, r14d
142ccafa6  jne      0x142ccae50
142ccafac  mov      dword ptr [rsp + 0x30], r12d
142ccafb1  mov      r10, r11
142ccafb4  nop      dword ptr [rax]
142ccafb8  nop      dword ptr [rax + rax]
142ccafc0  movsxd   rax, dword ptr [rsp + r10*4 + 0x2c]
142ccafc5  mov      rbx, r10
142ccafc8  mov      r9, qword ptr [rbp + 0x30]
142ccafcc  dec      r10
142ccafcf  mov      edi, r11d
142ccafd2  dec      r11d
142ccafd5  lea      r8, [rax + rax*4]
142ccafd9  add      r8, r8
142ccafdc  cmp      dword ptr [r9 + r8*8 + 0x3c], r13d
142ccafe1  jg       0x142ccb01e
142ccafe3  movsxd   rax, dword ptr [r9 + r8*8 + 0x38]
142ccafe8  lea      r11d, [rdi + 1]
142ccafec  mov      rdx, qword ptr [r9 + r8*8 + 0x20]
142ccaff1  lea      rcx, [rax + rax*4]
142ccaff5  add      rcx, rcx
142ccaff8  mov      rax, qword ptr [r9 + rcx*8 + 0x20]
142ccaffd  sub      rax, rdx
142ccb000  sar      rax, 5
142ccb004  mov      dword ptr [rdx + 0x18], eax
142ccb007  mov      eax, dword ptr [r9 + r8*8 + 0x38]
142ccb00c  mov      dword ptr [rsp + r10*4 + 0x30], eax
142ccb011  lea      r10, [rbx + 1]
142ccb015  mov      eax, dword ptr [r9 + r8*8 + 0x34]
142ccb01a  mov      dword ptr [rsp + rbx*4 + 0x30], eax
142ccb01e  test     r11d, r11d
142ccb021  jne      0x142ccafc0
142ccb023  mov      dword ptr [r15 + 0x24], esi
142ccb027  mov      rcx, qword ptr [rsp + 0x230]
142ccb02f  xor      rcx, rsp
142ccb032  call     0x1426c3d40
142ccb037  mov      rbx, qword ptr [rsp + 0x290]
142ccb03f  add      rsp, 0x240
142ccb046  pop      r15
142ccb048  pop      r14
142ccb04a  pop      r13
142ccb04c  pop      r12
142ccb04e  pop      rdi
142ccb04f  pop      rsi
142ccb050  pop      rbp
142ccb051  ret      
