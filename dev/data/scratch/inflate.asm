0001425233d0  mov      dword ptr [rsp + 0x10], edx
0001425233d4  push     rbx
0001425233d5  push     rbp
0001425233d6  push     rsi
0001425233d7  push     rdi
0001425233d8  push     r12
0001425233da  push     r13
0001425233dc  push     r14
0001425233de  push     r15
0001425233e0  sub      rsp, 0x58
0001425233e4  mov      r11d, edx
0001425233e7  mov      r12, rcx
0001425233ea  test     rcx, rcx
0001425233ed  je       0x142524c73
0001425233f3  cmp      qword ptr [rcx + 0x30], 0
0001425233f8  je       0x142524c73
0001425233fe  cmp      qword ptr [rcx + 0x38], 0
000142523403  je       0x142524c73
000142523409  mov      r13, qword ptr [rcx + 0x28]
00014252340d  test     r13, r13
000142523410  je       0x142524c73
000142523416  cmp      qword ptr [r13], rcx
00014252341a  jne      0x142524c73
000142523420  mov      ecx, dword ptr [r13 + 8]
000142523424  lea      eax, [rcx - 0x3f34]
00014252342a  cmp      eax, 0x1f
00014252342d  ja       0x142524c73
000142523433  cmp      qword ptr [r12 + 0x10], 0
000142523439  lea      rax, [r12 + 0x10]
00014252343e  je       0x142524c73
000142523444  cmp      qword ptr [r12], 0
000142523449  jne      0x14252345e
00014252344b  cmp      dword ptr [r12 + 8], 0
000142523451  jne      0x142524c73
000142523457  lea      rdx, [r12 + 0x10]
00014252345c  jmp      0x142523461
00014252345e  mov      rdx, rax
000142523461  mov      qword ptr [rsp + 0x48], rax
000142523466  cmp      ecx, 0x3f3f
00014252346c  jne      0x142523480
00014252346e  mov      dword ptr [r13 + 8], 0x3f40
000142523476  mov      ecx, 0x3f40
00014252347b  mov      qword ptr [rsp + 0x48], rdx
000142523480  mov      r10d, dword ptr [r12 + 0x18]
000142523485  xor      r15d, r15d
000142523488  mov      r9, qword ptr [rax]
00014252348b  add      ecx, 0xffffc0cc
000142523491  mov      esi, dword ptr [r12 + 8]
000142523496  mov      r8d, r10d
000142523499  mov      rbp, qword ptr [r12]
00014252349d  mov      r14d, dword ptr [r13 + 0x48]
0001425234a1  mov      ebx, dword ptr [r13 + 0x4c]
0001425234a5  mov      qword ptr [rsp + 0x40], r9
0001425234aa  mov      dword ptr [rsp + 0xb8], r10d
0001425234b2  mov      dword ptr [rsp + 0x38], esi
0001425234b6  mov      dword ptr [rsp + 0xa0], r10d
0001425234be  mov      dword ptr [rsp + 0xb0], r15d
0001425234c6  cmp      ecx, 0x1f
0001425234c9  ja       0x142524c73
0001425234cf  movsxd   rax, ecx
0001425234d2  lea      rdx, [rip - 0x25234d9]
0001425234d9  lea      rdi, [rip + 0xf52a30]
0001425234e0  mov      ecx, dword ptr [rdx + rax*4 + 0x2524c8c]
0001425234e7  add      rcx, rdx
0001425234ea  jmp      rcx
0001425234ec  cmp      dword ptr [r13 + 0x10], 0
0001425234f1  jne      0x142523500
0001425234f3  mov      dword ptr [r13 + 8], 0x3f40
0001425234fb  jmp      0x142523c0f
000142523500  cmp      ebx, 0x10
000142523503  jae      0x142523525
000142523505  test     esi, esi
000142523507  je       0x142523db5
00014252350d  movzx    eax, byte ptr [rbp]
000142523511  mov      ecx, ebx
000142523513  shl      eax, cl
000142523515  dec      esi
000142523517  add      r14d, eax
00014252351a  inc      rbp
00014252351d  add      ebx, 8
000142523520  cmp      ebx, 0x10
000142523523  jb       0x142523505
000142523525  test     byte ptr [r13 + 0x10], 2
00014252352a  je       0x14252359b
00014252352c  cmp      r14d, 0x8b1f
000142523533  jne      0x14252359b
000142523535  cmp      dword ptr [r13 + 0x30], 0
00014252353a  jne      0x142523544
00014252353c  mov      dword ptr [r13 + 0x30], 0xf
000142523544  test     byte ptr [r12 + 0x50], 1
00014252354a  jne      0x142523588
00014252354c  xor      r8d, r8d
00014252354f  xor      edx, edx
000142523551  xor      ecx, ecx
000142523553  call     0x142528250
000142523558  mov      dword ptr [r13 + 0x20], eax
00014252355c  lea      rdx, [rsp + 0x30]
000142523561  mov      word ptr [rsp + 0x30], 0x8b1f
000142523568  mov      r8d, 2
00014252356e  mov      ecx, dword ptr [r13 + 0x20]
000142523572  call     0x142528250
000142523577  mov      r9, qword ptr [rsp + 0x40]
00014252357c  mov      r10d, dword ptr [rsp + 0xb8]
000142523584  mov      dword ptr [r13 + 0x20], eax
000142523588  mov      r14d, r15d
00014252358b  mov      dword ptr [r13 + 8], 0x3f35
000142523593  mov      ebx, r15d
000142523596  jmp      0x142523c0f
00014252359b  mov      rax, qword ptr [r13 + 0x28]
00014252359f  test     rax, rax
0001425235a2  je       0x1425235ab
0001425235a4  mov      dword ptr [rax + 0x40], 0xffffffff
0001425235ab  test     byte ptr [r13 + 0x10], 1
0001425235b0  je       0x142523697
0001425235b6  mov      eax, r14d
0001425235b9  movzx    ecx, r14b
0001425235bd  shr      eax, 8
0001425235c0  shl      ecx, 8
0001425235c3  add      ecx, eax
0001425235c5  mov      eax, 0x8421085
0001425235ca  mul      ecx
0001425235cc  mov      eax, ecx
0001425235ce  sub      eax, edx
0001425235d0  shr      eax, 1
0001425235d2  add      eax, edx
0001425235d4  shr      eax, 4
0001425235d7  imul     eax, eax, 0x1f
0001425235da  cmp      ecx, eax
0001425235dc  jne      0x142523697
0001425235e2  mov      eax, r14d
0001425235e5  and      al, 0xf
0001425235e7  cmp      al, 8
0001425235e9  je       0x1425235fd
0001425235eb  mov      qword ptr [r12 + 0x20], rdi
0001425235f0  mov      dword ptr [r13 + 8], 0x3f51
0001425235f8  jmp      0x142523c0f
0001425235fd  mov      eax, dword ptr [r13 + 0x30]
000142523601  add      ebx, -4
000142523604  shr      r14d, 4
000142523608  mov      ecx, r14d
00014252360b  and      ecx, 0xf
00014252360e  add      ecx, 8
000142523611  test     eax, eax
000142523613  jne      0x14252361b
000142523615  mov      dword ptr [r13 + 0x30], ecx
000142523619  mov      eax, ecx
00014252361b  cmp      ecx, 0xf
00014252361e  ja       0x14252367e
000142523620  cmp      ecx, eax
000142523622  ja       0x14252367e
000142523624  mov      eax, 1
000142523629  mov      dword ptr [r13 + 0x18], r15d
00014252362d  shl      eax, cl
00014252362f  mov      dword ptr [r13 + 0x1c], eax
000142523633  test     byte ptr [r12 + 0x50], 1
000142523639  jne      0x14252365d
00014252363b  xor      r8d, r8d
00014252363e  xor      edx, edx
000142523640  xor      ecx, ecx
000142523642  call     0x142527e70
000142523647  mov      r9, qword ptr [rsp + 0x40]
00014252364c  mov      r10d, dword ptr [rsp + 0xb8]
000142523654  mov      dword ptr [r13 + 0x20], eax
000142523658  mov      dword ptr [r12 + 0x4c], eax
00014252365d  shr      r14d, 8
000142523661  mov      ebx, r15d
000142523664  not      r14d
000142523667  and      r14d, 2
00014252366b  or       r14d, 0x3f3d
000142523672  mov      dword ptr [r13 + 8], r14d
000142523676  mov      r14d, r15d
000142523679  jmp      0x142523c0f
00014252367e  lea      rax, [rip + 0xf528ab]
000142523685  mov      qword ptr [r12 + 0x20], rax
00014252368a  mov      dword ptr [r13 + 8], 0x3f51
000142523692  jmp      0x142523c0f
000142523697  lea      rax, [rip + 0xf5285a]
00014252369e  mov      qword ptr [r12 + 0x20], rax
0001425236a3  mov      dword ptr [r13 + 8], 0x3f51
0001425236ab  jmp      0x142523c0f
0001425236b0  cmp      ebx, 0x10
0001425236b3  jae      0x1425236d5
0001425236b5  test     esi, esi
0001425236b7  je       0x142523db5
0001425236bd  movzx    eax, byte ptr [rbp]
0001425236c1  mov      ecx, ebx
0001425236c3  shl      eax, cl
0001425236c5  dec      esi
0001425236c7  add      r14d, eax
0001425236ca  inc      rbp
0001425236cd  add      ebx, 8
0001425236d0  cmp      ebx, 0x10
0001425236d3  jb       0x1425236b5
0001425236d5  mov      dword ptr [r13 + 0x18], r14d
0001425236d9  cmp      r14b, 8
0001425236dd  je       0x1425236f1
0001425236df  mov      qword ptr [r12 + 0x20], rdi
0001425236e4  mov      dword ptr [r13 + 8], 0x3f51
0001425236ec  jmp      0x142523c0f
0001425236f1  test     r14d, 0xe000
0001425236f8  je       0x142523713
0001425236fa  lea      rax, [rip + 0xf52847]
000142523701  mov      qword ptr [r12 + 0x20], rax
000142523706  mov      dword ptr [r13 + 8], 0x3f51
00014252370e  jmp      0x142523c0f
000142523713  mov      rcx, qword ptr [r13 + 0x28]
000142523717  test     rcx, rcx
00014252371a  je       0x142523727
00014252371c  mov      eax, r14d
00014252371f  shr      eax, 8
000142523722  and      eax, 1
000142523725  mov      dword ptr [rcx], eax
000142523727  test     byte ptr [r12 + 0x50], 1
00014252372d  jne      0x142523766
00014252372f  test     dword ptr [r13 + 0x18], 0x200
000142523737  je       0x142523766
000142523739  test     byte ptr [r13 + 0x10], 4
00014252373e  je       0x142523766
000142523740  mov      byte ptr [rsp + 0x30], r14b
000142523745  lea      rdx, [rsp + 0x30]
00014252374a  shr      r14d, 8
00014252374e  mov      r8d, 2
000142523754  mov      byte ptr [rsp + 0x31], r14b
000142523759  mov      ecx, dword ptr [r13 + 0x20]
00014252375d  call     0x142528250
000142523762  mov      dword ptr [r13 + 0x20], eax
000142523766  mov      r14d, r15d
000142523769  mov      dword ptr [r13 + 8], 0x3f36
000142523771  mov      ebx, r15d
000142523774  jmp      0x142523780
000142523776  cmp      ebx, 0x20
000142523779  jae      0x1425237a0
00014252377b  nop      dword ptr [rax + rax]
000142523780  test     esi, esi
000142523782  je       0x142523db5
000142523788  movzx    eax, byte ptr [rbp]
00014252378c  mov      ecx, ebx
00014252378e  shl      eax, cl
000142523790  dec      esi
000142523792  add      r14d, eax
000142523795  inc      rbp
000142523798  add      ebx, 8
00014252379b  cmp      ebx, 0x20
00014252379e  jb       0x142523780
0001425237a0  mov      rax, qword ptr [r13 + 0x28]
0001425237a4  test     rax, rax
0001425237a7  je       0x1425237ad
0001425237a9  mov      dword ptr [rax + 4], r14d
0001425237ad  test     byte ptr [r12 + 0x50], 1
0001425237b3  jne      0x142523800
0001425237b5  test     dword ptr [r13 + 0x18], 0x200
0001425237bd  je       0x142523800
0001425237bf  test     byte ptr [r13 + 0x10], 4
0001425237c4  je       0x142523800
0001425237c6  mov      eax, r14d
0001425237c9  mov      byte ptr [rsp + 0x30], r14b
0001425237ce  shr      eax, 8
0001425237d1  lea      rdx, [rsp + 0x30]
0001425237d6  mov      byte ptr [rsp + 0x31], al
0001425237da  mov      r8d, 4
0001425237e0  mov      eax, r14d
0001425237e3  shr      r14d, 0x18
0001425237e7  shr      eax, 0x10
0001425237ea  mov      byte ptr [rsp + 0x32], al
0001425237ee  mov      byte ptr [rsp + 0x33], r14b
0001425237f3  mov      ecx, dword ptr [r13 + 0x20]
0001425237f7  call     0x142528250
0001425237fc  mov      dword ptr [r13 + 0x20], eax
000142523800  mov      r14d, r15d
000142523803  mov      dword ptr [r13 + 8], 0x3f37
00014252380b  mov      ebx, r15d
00014252380e  jmp      0x142523815
000142523810  cmp      ebx, 0x10
000142523813  jae      0x142523835
000142523815  test     esi, esi
000142523817  je       0x142523db5
00014252381d  movzx    eax, byte ptr [rbp]
000142523821  mov      ecx, ebx
000142523823  shl      eax, cl
000142523825  dec      esi
000142523827  add      r14d, eax
00014252382a  inc      rbp
00014252382d  add      ebx, 8
000142523830  cmp      ebx, 0x10
000142523833  jb       0x142523815
000142523835  mov      rdx, qword ptr [r13 + 0x28]
000142523839  mov      ecx, r14d
00014252383c  shr      ecx, 8
00014252383f  test     rdx, rdx
000142523842  je       0x142523852
000142523844  movzx    eax, r14b
000142523848  mov      dword ptr [rdx + 8], eax
00014252384b  mov      rax, qword ptr [r13 + 0x28]
00014252384f  mov      dword ptr [rax + 0xc], ecx
000142523852  test     byte ptr [r12 + 0x50], 1
000142523858  jne      0x14252388c
00014252385a  test     dword ptr [r13 + 0x18], 0x200
000142523862  je       0x14252388c
000142523864  test     byte ptr [r13 + 0x10], 4
000142523869  je       0x14252388c
00014252386b  mov      byte ptr [rsp + 0x30], r14b
000142523870  lea      rdx, [rsp + 0x30]
000142523875  mov      byte ptr [rsp + 0x31], cl
000142523879  mov      r8d, 2
00014252387f  mov      ecx, dword ptr [r13 + 0x20]
000142523883  call     0x142528250
000142523888  mov      dword ptr [r13 + 0x20], eax
00014252388c  mov      r14d, r15d
00014252388f  mov      dword ptr [r13 + 8], 0x3f38
000142523897  mov      ebx, r15d
00014252389a  test     dword ptr [r13 + 0x18], 0x400
0001425238a2  je       0x142523928
0001425238a8  cmp      ebx, 0x10
0001425238ab  jae      0x1425238d0
0001425238ad  nop      dword ptr [rax]
0001425238b0  test     esi, esi
0001425238b2  je       0x142523db5
0001425238b8  movzx    eax, byte ptr [rbp]
0001425238bc  mov      ecx, ebx
0001425238be  shl      eax, cl
0001425238c0  dec      esi
0001425238c2  add      r14d, eax
0001425238c5  inc      rbp
0001425238c8  add      ebx, 8
0001425238cb  cmp      ebx, 0x10
0001425238ce  jb       0x1425238b0
0001425238d0  mov      rax, qword ptr [r13 + 0x28]
0001425238d4  mov      dword ptr [r13 + 0x50], r14d
0001425238d8  test     rax, rax
0001425238db  je       0x1425238e1
0001425238dd  mov      dword ptr [rax + 0x18], r14d
0001425238e1  test     byte ptr [r12 + 0x50], 1
0001425238e7  jne      0x142523920
0001425238e9  test     dword ptr [r13 + 0x18], 0x200
0001425238f1  je       0x142523920
0001425238f3  test     byte ptr [r13 + 0x10], 4
0001425238f8  je       0x142523920
0001425238fa  mov      byte ptr [rsp + 0x30], r14b
0001425238ff  lea      rdx, [rsp + 0x30]
000142523904  shr      r14d, 8
000142523908  mov      r8d, 2
00014252390e  mov      byte ptr [rsp + 0x31], r14b
000142523913  mov      ecx, dword ptr [r13 + 0x20]
000142523917  call     0x142528250
00014252391c  mov      dword ptr [r13 + 0x20], eax
000142523920  mov      r14d, r15d
000142523923  mov      ebx, r15d
000142523926  jmp      0x142523935
000142523928  mov      rax, qword ptr [r13 + 0x28]
00014252392c  test     rax, rax
00014252392f  je       0x142523935
000142523931  mov      qword ptr [rax + 0x10], r15
000142523935  mov      dword ptr [r13 + 8], 0x3f39
00014252393d  test     dword ptr [r13 + 0x18], 0x400
000142523945  je       0x1425239e8
00014252394b  mov      eax, dword ptr [r13 + 0x50]
00014252394f  mov      edi, esi
000142523951  cmp      eax, esi
000142523953  cmovbe   edi, eax
000142523956  test     edi, edi
000142523958  je       0x1425239e0
00014252395e  mov      rcx, qword ptr [r13 + 0x28]
000142523962  test     rcx, rcx
000142523965  je       0x1425239a3
000142523967  mov      r10, qword ptr [rcx + 0x10]
00014252396b  test     r10, r10
00014252396e  je       0x1425239a3
000142523970  mov      r9d, dword ptr [rcx + 0x18]
000142523974  mov      r8d, dword ptr [rcx + 0x1c]
000142523978  sub      r9d, eax
00014252397b  cmp      r9d, r8d
00014252397e  jae      0x1425239a3
000142523980  mov      edx, r8d
000142523983  lea      ecx, [rdi + r9]
000142523987  sub      edx, r9d
00014252398a  mov      eax, edi
00014252398c  cmp      ecx, r8d
00014252398f  mov      ecx, r9d
000142523992  cmova    eax, edx
000142523995  add      rcx, r10
000142523998  mov      r8d, eax
00014252399b  mov      rdx, rbp
00014252399e  call     0x142efe2b0
0001425239a3  test     byte ptr [r12 + 0x50], 1
0001425239a9  jne      0x1425239cf
0001425239ab  test     dword ptr [r13 + 0x18], 0x200
0001425239b3  je       0x1425239cf
0001425239b5  test     byte ptr [r13 + 0x10], 4
0001425239ba  je       0x1425239cf
0001425239bc  mov      ecx, dword ptr [r13 + 0x20]
0001425239c0  mov      r8d, edi
0001425239c3  mov      rdx, rbp
0001425239c6  call     0x142528250
0001425239cb  mov      dword ptr [r13 + 0x20], eax
0001425239cf  mov      eax, edi
0001425239d1  sub      esi, edi
0001425239d3  add      rbp, rax
0001425239d6  mov      eax, dword ptr [r13 + 0x50]
0001425239da  sub      eax, edi
0001425239dc  mov      dword ptr [r13 + 0x50], eax
0001425239e0  test     eax, eax
0001425239e2  jne      0x142523db5
0001425239e8  mov      dword ptr [r13 + 0x50], r15d
0001425239ec  mov      dword ptr [r13 + 8], 0x3f3a
0001425239f4  test     dword ptr [r13 + 0x18], 0x800
0001425239fc  je       0x142523a86
000142523a02  test     esi, esi
000142523a04  je       0x142523db5
000142523a0a  mov      edi, r15d
000142523a0d  nop      dword ptr [rax]
000142523a10  mov      eax, edi
000142523a12  inc      edi
000142523a14  movzx    r15d, byte ptr [rax + rbp]
000142523a19  mov      rax, qword ptr [r13 + 0x28]
000142523a1d  test     rax, rax
000142523a20  je       0x142523a3c
000142523a22  mov      rdx, qword ptr [rax + 0x20]
000142523a26  test     rdx, rdx
000142523a29  je       0x142523a3c
000142523a2b  mov      ecx, dword ptr [r13 + 0x50]
000142523a2f  cmp      ecx, dword ptr [rax + 0x28]
000142523a32  jae      0x142523a3c
000142523a34  mov      byte ptr [rcx + rdx], r15b
000142523a38  inc      dword ptr [r13 + 0x50]
000142523a3c  test     r15b, r15b
000142523a3f  je       0x142523a45
000142523a41  cmp      edi, esi
000142523a43  jb       0x142523a10
000142523a45  test     byte ptr [r12 + 0x50], 1
000142523a4b  jne      0x142523a71
000142523a4d  test     dword ptr [r13 + 0x18], 0x200
000142523a55  je       0x142523a71
000142523a57  test     byte ptr [r13 + 0x10], 4
000142523a5c  je       0x142523a71
000142523a5e  mov      ecx, dword ptr [r13 + 0x20]
000142523a62  mov      r8d, edi
000142523a65  mov      rdx, rbp
000142523a68  call     0x142528250
000142523a6d  mov      dword ptr [r13 + 0x20], eax
000142523a71  mov      eax, edi
000142523a73  sub      esi, edi
000142523a75  add      rbp, rax
000142523a78  test     r15b, r15b
000142523a7b  jne      0x142523db5
000142523a81  xor      r15d, r15d
000142523a84  jmp      0x142523a93
000142523a86  mov      rax, qword ptr [r13 + 0x28]
000142523a8a  test     rax, rax
000142523a8d  je       0x142523a93
000142523a8f  mov      qword ptr [rax + 0x20], r15
000142523a93  mov      dword ptr [r13 + 0x50], r15d
000142523a97  mov      dword ptr [r13 + 8], 0x3f3b
000142523a9f  test     dword ptr [r13 + 0x18], 0x1000
000142523aa7  je       0x142523b36
000142523aad  test     esi, esi
000142523aaf  je       0x142523db5
000142523ab5  mov      edi, r15d
000142523ab8  nop      dword ptr [rax + rax]
000142523ac0  mov      eax, edi
000142523ac2  inc      edi
000142523ac4  movzx    r15d, byte ptr [rax + rbp]
000142523ac9  mov      rax, qword ptr [r13 + 0x28]
000142523acd  test     rax, rax
000142523ad0  je       0x142523aec
000142523ad2  mov      rdx, qword ptr [rax + 0x30]
000142523ad6  test     rdx, rdx
000142523ad9  je       0x142523aec
000142523adb  mov      ecx, dword ptr [r13 + 0x50]
000142523adf  cmp      ecx, dword ptr [rax + 0x38]
000142523ae2  jae      0x142523aec
000142523ae4  mov      byte ptr [rcx + rdx], r15b
000142523ae8  inc      dword ptr [r13 + 0x50]
000142523aec  test     r15b, r15b
000142523aef  je       0x142523af5
000142523af1  cmp      edi, esi
000142523af3  jb       0x142523ac0
000142523af5  test     byte ptr [r12 + 0x50], 1
000142523afb  jne      0x142523b21
000142523afd  test     dword ptr [r13 + 0x18], 0x200
000142523b05  je       0x142523b21
000142523b07  test     byte ptr [r13 + 0x10], 4
000142523b0c  je       0x142523b21
000142523b0e  mov      ecx, dword ptr [r13 + 0x20]
000142523b12  mov      r8d, edi
000142523b15  mov      rdx, rbp
000142523b18  call     0x142528250
000142523b1d  mov      dword ptr [r13 + 0x20], eax
000142523b21  mov      eax, edi
000142523b23  sub      esi, edi
000142523b25  add      rbp, rax
000142523b28  test     r15b, r15b
000142523b2b  jne      0x142523db5
000142523b31  xor      r15d, r15d
000142523b34  jmp      0x142523b43
000142523b36  mov      rax, qword ptr [r13 + 0x28]
000142523b3a  test     rax, rax
000142523b3d  je       0x142523b43
000142523b3f  mov      qword ptr [rax + 0x30], r15
000142523b43  mov      r9, qword ptr [rsp + 0x40]
000142523b48  mov      r10d, dword ptr [rsp + 0xb8]
000142523b50  mov      dword ptr [r13 + 8], 0x3f3c
000142523b58  test     dword ptr [r13 + 0x18], 0x200
000142523b60  je       0x142523bbc
000142523b62  cmp      ebx, 0x10
000142523b65  jae      0x142523b87
000142523b67  test     esi, esi
000142523b69  je       0x142523db5
000142523b6f  movzx    eax, byte ptr [rbp]
000142523b73  mov      ecx, ebx
000142523b75  shl      eax, cl
000142523b77  dec      esi
000142523b79  add      r14d, eax
000142523b7c  inc      rbp
000142523b7f  add      ebx, 8
000142523b82  cmp      ebx, 0x10
000142523b85  jb       0x142523b67
000142523b87  test     byte ptr [r12 + 0x50], 1
000142523b8d  jne      0x142523bb6
000142523b8f  test     byte ptr [r13 + 0x10], 4
000142523b94  je       0x142523bb6
000142523b96  movzx    eax, word ptr [r13 + 0x20]
000142523b9b  cmp      r14d, eax
000142523b9e  je       0x142523bb6
000142523ba0  lea      rax, [rip + 0xf523c1]
000142523ba7  mov      qword ptr [r12 + 0x20], rax
000142523bac  mov      dword ptr [r13 + 8], 0x3f51
000142523bb4  jmp      0x142523c0f
000142523bb6  mov      r14d, r15d
000142523bb9  mov      ebx, r15d
000142523bbc  mov      rcx, qword ptr [r13 + 0x28]
000142523bc0  test     rcx, rcx
000142523bc3  je       0x142523bdd
000142523bc5  mov      eax, dword ptr [r13 + 0x18]
000142523bc9  sar      eax, 9
000142523bcc  and      eax, 1
000142523bcf  mov      dword ptr [rcx + 0x3c], eax
000142523bd2  mov      rax, qword ptr [r13 + 0x28]
000142523bd6  mov      dword ptr [rax + 0x40], 1
000142523bdd  test     byte ptr [r12 + 0x50], 1
000142523be3  jne      0x142523bfa
000142523be5  xor      r8d, r8d
000142523be8  xor      edx, edx
000142523bea  xor      ecx, ecx
000142523bec  call     0x142528250
000142523bf1  mov      dword ptr [r13 + 0x20], eax
000142523bf5  mov      dword ptr [r12 + 0x4c], eax
000142523bfa  mov      dword ptr [r13 + 8], 0x3f3f
000142523c02  mov      r10d, dword ptr [rsp + 0xb8]
000142523c0a  mov      r9, qword ptr [rsp + 0x40]
000142523c0f  mov      ecx, dword ptr [r13 + 8]
000142523c13  sub      ecx, 0x3f34
000142523c19  cmp      ecx, 0x1f
000142523c1c  ja       0x142524c73
000142523c22  mov      r8d, dword ptr [rsp + 0xa0]
000142523c2a  xor      r15d, r15d
000142523c2d  mov      r11d, dword ptr [rsp + 0xa8]
000142523c35  jmp      0x1425234cf
000142523c3a  cmp      ebx, 0x20
000142523c3d  jae      0x142523c60
000142523c3f  nop      
000142523c40  test     esi, esi
000142523c42  je       0x142523db5
000142523c48  movzx    eax, byte ptr [rbp]
000142523c4c  mov      ecx, ebx
000142523c4e  shl      eax, cl
000142523c50  dec      esi
000142523c52  add      r14d, eax
000142523c55  inc      rbp
000142523c58  add      ebx, 8
000142523c5b  cmp      ebx, 0x20
000142523c5e  jb       0x142523c40
000142523c60  test     byte ptr [r12 + 0x50], 1
000142523c66  jne      0x142523c74
000142523c68  bswap    r14d
000142523c6b  mov      dword ptr [r13 + 0x20], r14d
000142523c6f  mov      dword ptr [r12 + 0x4c], r14d
000142523c74  mov      r14d, r15d
000142523c77  mov      dword ptr [r13 + 8], 0x3f3e
000142523c7f  mov      ebx, r15d
000142523c82  cmp      dword ptr [r13 + 0x14], 0
000142523c87  je       0x142524b2c
000142523c8d  test     byte ptr [r12 + 0x50], 1
000142523c93  jne      0x142523cbf
000142523c95  xor      r8d, r8d
000142523c98  xor      edx, edx
000142523c9a  xor      ecx, ecx
000142523c9c  call     0x142527e70
000142523ca1  mov      r9, qword ptr [rsp + 0x40]
000142523ca6  mov      r10d, dword ptr [rsp + 0xb8]
000142523cae  mov      r11d, dword ptr [rsp + 0xa8]
000142523cb6  mov      dword ptr [r13 + 0x20], eax
000142523cba  mov      dword ptr [r12 + 0x4c], eax
000142523cbf  mov      dword ptr [r13 + 8], 0x3f3f
000142523cc7  lea      eax, [r11 - 5]
000142523ccb  cmp      eax, 1
000142523cce  jbe      0x142523db5
000142523cd4  cmp      dword ptr [r13 + 0xc], 0
000142523cd9  je       0x142523cf2
000142523cdb  mov      ecx, ebx
000142523cdd  mov      dword ptr [r13 + 8], 0x3f4e
000142523ce5  and      ecx, 7
000142523ce8  shr      r14d, cl
000142523ceb  sub      ebx, ecx
000142523ced  jmp      0x142523c0f
000142523cf2  cmp      ebx, 3
000142523cf5  jae      0x142523d17
000142523cf7  test     esi, esi
000142523cf9  je       0x142523db5
000142523cff  movzx    eax, byte ptr [rbp]
000142523d03  mov      ecx, ebx
000142523d05  shl      eax, cl
000142523d07  dec      esi
000142523d09  add      r14d, eax
000142523d0c  inc      rbp
000142523d0f  add      ebx, 8
000142523d12  cmp      ebx, 3
000142523d15  jb       0x142523cf7
000142523d17  mov      eax, r14d
000142523d1a  and      eax, 1
000142523d1d  mov      dword ptr [r13 + 0xc], eax
000142523d21  mov      eax, r14d
000142523d24  shr      eax, 1
000142523d26  and      eax, 3
000142523d29  je       0x142523e52
000142523d2f  sub      eax, 1
000142523d32  je       0x142523d76
000142523d34  sub      eax, 1
000142523d37  je       0x142523d62
000142523d39  cmp      eax, 1
000142523d3c  jne      0x142523e5a
000142523d42  lea      rax, [rip + 0xf52237]
000142523d49  add      ebx, -3
000142523d4c  mov      qword ptr [r12 + 0x20], rax
000142523d51  mov      dword ptr [r13 + 8], 0x3f51
000142523d59  shr      r14d, 3
000142523d5d  jmp      0x142523c0f
000142523d62  add      ebx, -3
000142523d65  mov      dword ptr [r13 + 8], 0x3f44
000142523d6d  shr      r14d, 3
000142523d71  jmp      0x142523c0f
000142523d76  mov      dword ptr [r13 + 0x70], 9
000142523d7e  lea      rax, [rip + 0xf518cb]
000142523d85  mov      qword ptr [r13 + 0x60], rax
000142523d89  lea      rax, [rip + 0xf520c0]
000142523d90  mov      qword ptr [r13 + 0x68], rax
000142523d94  mov      dword ptr [r13 + 0x74], 5
000142523d9c  mov      dword ptr [r13 + 8], 0x3f47
000142523da4  cmp      r11d, 6
000142523da8  jne      0x142523e5a
000142523dae  add      ebx, -3
000142523db1  shr      r14d, 3
000142523db5  mov      edi, dword ptr [rsp + 0xa0]
000142523dbc  mov      r15d, dword ptr [rsp + 0xb0]
000142523dc4  mov      ecx, dword ptr [rsp + 0xa8]
000142523dcb  mov      rax, qword ptr [rsp + 0x40]
000142523dd0  mov      qword ptr [r12 + 0x10], rax
000142523dd5  mov      eax, dword ptr [rsp + 0xb8]
000142523ddc  mov      dword ptr [r12 + 0x18], eax
000142523de1  mov      qword ptr [r12], rbp
000142523de5  mov      dword ptr [r12 + 8], esi
000142523dea  cmp      dword ptr [r13 + 0x34], 0
000142523def  mov      dword ptr [r13 + 0x48], r14d
000142523df3  mov      dword ptr [r13 + 0x4c], ebx
000142523df7  jne      0x142523e23
000142523df9  cmp      edi, dword ptr [r12 + 0x18]
000142523dfe  je       0x142524b9a
000142523e04  mov      eax, dword ptr [r13 + 8]
000142523e08  cmp      eax, 0x3f51
000142523e0d  jge      0x142524b9a
000142523e13  cmp      eax, 0x3f4e
000142523e18  jl       0x142523e23
000142523e1a  cmp      ecx, 4
000142523e1d  je       0x142524b9a
000142523e23  mov      rdx, qword ptr [r12 + 0x10]
000142523e28  mov      r8d, edi
000142523e2b  sub      r8d, dword ptr [r12 + 0x18]
000142523e30  mov      rcx, r12
000142523e33  call     0x142525030
000142523e38  test     eax, eax
000142523e3a  je       0x142524b9a
000142523e40  mov      dword ptr [r13 + 8], 0x3f52
000142523e48  mov      eax, 0xfffffffc
000142523e4d  jmp      0x142524c78
000142523e52  mov      dword ptr [r13 + 8], 0x3f41
000142523e5a  add      ebx, -3
000142523e5d  shr      r14d, 3
000142523e61  jmp      0x142523c0f
000142523e66  mov      ecx, ebx
000142523e68  and      ecx, 7
000142523e6b  shr      r14d, cl
000142523e6e  sub      ebx, ecx
000142523e70  cmp      ebx, 0x20
000142523e73  jae      0x142523e95
000142523e75  test     esi, esi
000142523e77  je       0x142523db5
000142523e7d  movzx    eax, byte ptr [rbp]
000142523e81  mov      ecx, ebx
000142523e83  shl      eax, cl
000142523e85  dec      esi
000142523e87  add      r14d, eax
000142523e8a  inc      rbp
000142523e8d  add      ebx, 8
000142523e90  cmp      ebx, 0x20
000142523e93  jb       0x142523e75
000142523e95  mov      eax, r14d
000142523e98  movzx    ecx, r14w
000142523e9c  not      eax
000142523e9e  shr      eax, 0x10
000142523ea1  cmp      ecx, eax
000142523ea3  je       0x142523ebe
000142523ea5  lea      rax, [rip + 0xf520ec]
000142523eac  mov      qword ptr [r12 + 0x20], rax
000142523eb1  mov      dword ptr [r13 + 8], 0x3f51
000142523eb9  jmp      0x142523c0f
000142523ebe  mov      dword ptr [r13 + 0x50], ecx
000142523ec2  mov      r14d, r15d
000142523ec5  mov      dword ptr [r13 + 8], 0x3f42
000142523ecd  mov      ebx, r15d
000142523ed0  cmp      r11d, 6
000142523ed4  je       0x142523db5
000142523eda  mov      dword ptr [r13 + 8], 0x3f43
000142523ee2  mov      eax, dword ptr [r13 + 0x50]
000142523ee6  test     eax, eax
000142523ee8  je       0x142523f43
000142523eea  cmp      eax, esi
000142523eec  mov      r15d, esi
000142523eef  cmovbe   r15d, eax
000142523ef3  cmp      r15d, r10d
000142523ef6  cmova    r15d, r10d
000142523efa  test     r15d, r15d
000142523efd  je       0x142523db5
000142523f03  mov      r8d, r15d
000142523f06  mov      rdx, rbp
000142523f09  mov      rcx, r9
000142523f0c  mov      edi, r15d
000142523f0f  call     0x142efe2b0
000142523f14  mov      r10d, dword ptr [rsp + 0xb8]
000142523f1c  sub      esi, r15d
000142523f1f  mov      r9, qword ptr [rsp + 0x40]
000142523f24  sub      r10d, r15d
000142523f27  add      r9, rdi
000142523f2a  mov      dword ptr [rsp + 0xb8], r10d
000142523f32  add      rbp, rdi
000142523f35  mov      qword ptr [rsp + 0x40], r9
000142523f3a  sub      dword ptr [r13 + 0x50], r15d
000142523f3e  jmp      0x142523c0f
000142523f43  mov      dword ptr [r13 + 8], 0x3f3f
000142523f4b  jmp      0x142523c0f
000142523f50  cmp      ebx, 0xe
000142523f53  jae      0x142523f75
000142523f55  test     esi, esi
000142523f57  je       0x142523db5
000142523f5d  movzx    eax, byte ptr [rbp]
000142523f61  mov      ecx, ebx
000142523f63  shl      eax, cl
000142523f65  dec      esi
000142523f67  add      r14d, eax
000142523f6a  inc      rbp
000142523f6d  add      ebx, 8
000142523f70  cmp      ebx, 0xe
000142523f73  jb       0x142523f55
000142523f75  mov      ecx, r14d
000142523f78  add      ebx, -0xe
000142523f7b  shr      r14d, 5
000142523f7f  and      ecx, 0x1f
000142523f82  mov      edx, r14d
000142523f85  add      ecx, 0x101
000142523f8b  shr      r14d, 5
000142523f8f  and      edx, 0x1f
000142523f92  mov      eax, r14d
000142523f95  mov      dword ptr [r13 + 0x7c], ecx
000142523f99  and      eax, 0xf
000142523f9c  shr      r14d, 4
000142523fa0  add      eax, 4
000142523fa3  inc      edx
000142523fa5  mov      dword ptr [r13 + 0x80], edx
000142523fac  mov      dword ptr [r13 + 0x78], eax
000142523fb0  cmp      ecx, 0x11e
000142523fb6  ja       0x1425240e4
000142523fbc  cmp      edx, 0x1e
000142523fbf  ja       0x1425240e4
000142523fc5  mov      dword ptr [r13 + 0x84], r15d
000142523fcc  lea      rdx, [rip - 0x2523fd3]
000142523fd3  mov      dword ptr [r13 + 8], 0x3f45
000142523fdb  mov      eax, dword ptr [r13 + 0x84]
000142523fe2  cmp      eax, dword ptr [r13 + 0x78]
000142523fe6  jae      0x14252404b
000142523fe8  cmp      ebx, 3
000142523feb  jae      0x142524010
000142523fed  nop      dword ptr [rax]
000142523ff0  test     esi, esi
000142523ff2  je       0x142523db5
000142523ff8  movzx    eax, byte ptr [rbp]
000142523ffc  mov      ecx, ebx
000142523ffe  shl      eax, cl
000142524000  dec      esi
000142524002  add      r14d, eax
000142524005  inc      rbp
000142524008  add      ebx, 8
00014252400b  cmp      ebx, 3
00014252400e  jb       0x142523ff0
000142524010  mov      eax, dword ptr [r13 + 0x84]
000142524017  movzx    ecx, r14w
00014252401b  and      cx, 7
00014252401f  shr      r14d, 3
000142524023  add      ebx, -3
000142524026  movzx    eax, word ptr [rdx + rax*2 + 0x3475ed0]
00014252402e  mov      word ptr [r13 + rax*2 + 0x90], cx
000142524037  inc      dword ptr [r13 + 0x84]
00014252403e  mov      eax, dword ptr [r13 + 0x84]
000142524045  cmp      eax, dword ptr [r13 + 0x78]
000142524049  jb       0x142523fe8
00014252404b  cmp      eax, 0x13
00014252404e  jae      0x142524074
000142524050  movzx    eax, word ptr [rdx + rax*2 + 0x3475ed0]
000142524058  mov      word ptr [r13 + rax*2 + 0x90], r15w
000142524061  inc      dword ptr [r13 + 0x84]
000142524068  mov      eax, dword ptr [r13 + 0x84]
00014252406f  cmp      eax, 0x13
000142524072  jb       0x142524050
000142524074  lea      rcx, [r13 + 0x70]
000142524078  mov      r8d, 0x13
00014252407e  lea      rax, [r13 + 0x550]
000142524085  mov      dword ptr [rcx], 7
00014252408b  lea      r9, [r13 + 0x88]
000142524092  mov      qword ptr [r13 + 0x60], rax
000142524096  mov      qword ptr [r9], rax
000142524099  lea      rdx, [r13 + 0x90]
0001425240a0  lea      rax, [r13 + 0x310]
0001425240a7  mov      qword ptr [rsp + 0x28], rax
0001425240ac  mov      qword ptr [rsp + 0x20], rcx
0001425240b1  xor      ecx, ecx
0001425240b3  call     0x142528700
0001425240b8  mov      r10d, dword ptr [rsp + 0xb8]
0001425240c0  mov      dword ptr [rsp + 0xb0], eax
0001425240c7  test     eax, eax
0001425240c9  je       0x1425240fd
0001425240cb  lea      rax, [rip + 0xf51f0e]
0001425240d2  mov      qword ptr [r12 + 0x20], rax
0001425240d7  mov      dword ptr [r13 + 8], 0x3f51
0001425240df  jmp      0x142523c0a
0001425240e4  lea      rax, [rip + 0xf51ecd]
0001425240eb  mov      qword ptr [r12 + 0x20], rax
0001425240f0  mov      dword ptr [r13 + 8], 0x3f51
0001425240f8  jmp      0x142523c0f
0001425240fd  mov      dword ptr [r13 + 0x84], r15d
000142524104  mov      dword ptr [r13 + 8], 0x3f46
00014252410c  mov      eax, dword ptr [r13 + 0x80]
000142524113  add      eax, dword ptr [r13 + 0x7c]
000142524117  cmp      dword ptr [r13 + 0x84], eax
00014252411e  jae      0x14252434d
000142524124  nop      dword ptr [rax]
000142524128  nop      dword ptr [rax + rax]
000142524130  mov      r8d, dword ptr [r13 + 0x70]
000142524134  mov      eax, 1
000142524139  mov      r9, qword ptr [r13 + 0x60]
00014252413d  mov      ecx, r8d
000142524140  shl      eax, cl
000142524142  lea      ecx, [rax - 1]
000142524145  mov      eax, r14d
000142524148  and      rcx, rax
00014252414b  mov      eax, dword ptr [r9 + rcx*4]
00014252414f  mov      ecx, eax
000142524151  shr      ecx, 8
000142524154  movzx    edx, cl
000142524157  mov      ecx, eax
000142524159  shr      ecx, 0x10
00014252415c  mov      dword ptr [rsp + 0x34], eax
000142524160  cmp      edx, ebx
000142524162  jbe      0x1425241aa
000142524164  test     esi, esi
000142524166  je       0x142523db5
00014252416c  movzx    eax, byte ptr [rbp]
000142524170  mov      ecx, ebx
000142524172  shl      eax, cl
000142524174  dec      esi
000142524176  add      r14d, eax
000142524179  mov      ecx, r8d
00014252417c  mov      eax, 1
000142524181  mov      edx, r14d
000142524184  shl      eax, cl
000142524186  inc      rbp
000142524189  dec      eax
00014252418b  add      ebx, 8
00014252418e  and      rax, rdx
000142524191  mov      eax, dword ptr [r9 + rax*4]
000142524195  mov      ecx, eax
000142524197  shr      ecx, 8
00014252419a  movzx    edx, cl
00014252419d  mov      ecx, eax
00014252419f  shr      ecx, 0x10
0001425241a2  mov      dword ptr [rsp + 0x34], eax
0001425241a6  cmp      edx, ebx
0001425241a8  ja       0x142524164
0001425241aa  cmp      cx, 0x10
0001425241ae  jae      0x1425241de
0001425241b0  movzx    ecx, dl
0001425241b3  shr      r14d, cl
0001425241b6  sub      ebx, ecx
0001425241b8  mov      ecx, dword ptr [r13 + 0x84]
0001425241bf  shr      eax, 0x10
0001425241c2  mov      word ptr [r13 + rcx*2 + 0x90], ax
0001425241cb  inc      dword ptr [r13 + 0x84]
0001425241d2  mov      r8d, dword ptr [r13 + 0x84]
0001425241d9  jmp      0x142524323
0001425241de  movzx    edx, dl
0001425241e1  jne      0x142524248
0001425241e3  add      edx, 2
0001425241e6  cmp      ebx, edx
0001425241e8  jae      0x14252420f
0001425241ea  nop      word ptr [rax + rax]
0001425241f0  test     esi, esi
0001425241f2  je       0x142523db5
0001425241f8  movzx    eax, byte ptr [rbp]
0001425241fc  mov      ecx, ebx
0001425241fe  shl      eax, cl
000142524200  dec      esi
000142524202  add      r14d, eax
000142524205  inc      rbp
000142524208  add      ebx, 8
00014252420b  cmp      ebx, edx
00014252420d  jb       0x1425241f0
00014252420f  movzx    ecx, byte ptr [rsp + 0x35]
000142524214  mov      eax, dword ptr [r13 + 0x84]
00014252421b  sub      ebx, ecx
00014252421d  shr      r14d, cl
000142524220  test     eax, eax
000142524222  je       0x142524339
000142524228  mov      edx, r14d
00014252422b  add      ebx, -2
00014252422e  and      edx, 3
000142524231  shr      r14d, 2
000142524235  add      edx, 3
000142524238  dec      eax
00014252423a  movzx    r9d, word ptr [r13 + rax*2 + 0x90]
000142524243  jmp      0x1425242e1
000142524248  cmp      cx, 0x11
00014252424c  jne      0x142524293
00014252424e  add      edx, 3
000142524251  cmp      ebx, edx
000142524253  jae      0x142524274
000142524255  test     esi, esi
000142524257  je       0x142523db5
00014252425d  movzx    eax, byte ptr [rbp]
000142524261  mov      ecx, ebx
000142524263  shl      eax, cl
000142524265  dec      esi
000142524267  add      r14d, eax
00014252426a  inc      rbp
00014252426d  add      ebx, 8
000142524270  cmp      ebx, edx
000142524272  jb       0x142524255
000142524274  movzx    ecx, byte ptr [rsp + 0x35]
000142524279  mov      eax, 0xfffffffd
00014252427e  shr      r14d, cl
000142524281  mov      r9d, r15d
000142524284  mov      edx, r14d
000142524287  and      edx, 7
00014252428a  add      edx, 3
00014252428d  shr      r14d, 3
000142524291  jmp      0x1425242dd
000142524293  add      edx, 7
000142524296  cmp      ebx, edx
000142524298  jae      0x1425242bf
00014252429a  nop      word ptr [rax + rax]
0001425242a0  test     esi, esi
0001425242a2  je       0x142523db5
0001425242a8  movzx    eax, byte ptr [rbp]
0001425242ac  mov      ecx, ebx
0001425242ae  shl      eax, cl
0001425242b0  dec      esi
0001425242b2  add      r14d, eax
0001425242b5  inc      rbp
0001425242b8  add      ebx, 8
0001425242bb  cmp      ebx, edx
0001425242bd  jb       0x1425242a0
0001425242bf  movzx    ecx, byte ptr [rsp + 0x35]
0001425242c4  mov      eax, 0xfffffff9
0001425242c9  shr      r14d, cl
0001425242cc  movzx    r9d, r15w
0001425242d0  mov      edx, r14d
0001425242d3  and      edx, 0x7f
0001425242d6  add      edx, 0xb
0001425242d9  shr      r14d, 7
0001425242dd  sub      eax, ecx
0001425242df  add      ebx, eax
0001425242e1  mov      r8d, dword ptr [r13 + 0x84]
0001425242e8  mov      eax, dword ptr [r13 + 0x7c]
0001425242ec  add      eax, dword ptr [r13 + 0x80]
0001425242f3  lea      ecx, [r8 + rdx]
0001425242f7  cmp      ecx, eax
0001425242f9  ja       0x142524339
0001425242fb  nop      dword ptr [rax + rax]
000142524300  mov      eax, r8d
000142524303  mov      word ptr [r13 + rax*2 + 0x90], r9w
00014252430c  mov      r8d, dword ptr [r13 + 0x84]
000142524313  lea      r8d, [r8 + 1]
000142524317  mov      dword ptr [r13 + 0x84], r8d
00014252431e  add      edx, -1
000142524321  jne      0x142524300
000142524323  mov      eax, dword ptr [r13 + 0x7c]
000142524327  add      eax, dword ptr [r13 + 0x80]
00014252432e  cmp      r8d, eax
000142524331  jb       0x142524130
000142524337  jmp      0x14252434d
000142524339  lea      rax, [rip + 0xf51cc0]
000142524340  mov      qword ptr [r12 + 0x20], rax
000142524345  mov      dword ptr [r13 + 8], 0x3f51
00014252434d  cmp      dword ptr [r13 + 8], 0x3f51
000142524355  je       0x142523c0a
00014252435b  cmp      word ptr [r13 + 0x290], 0
000142524364  jne      0x14252437f
000142524366  lea      rax, [rip + 0xf51cb3]
00014252436d  mov      qword ptr [r12 + 0x20], rax
000142524372  mov      dword ptr [r13 + 8], 0x3f51
00014252437a  jmp      0x142523c0a
00014252437f  mov      r8d, dword ptr [r13 + 0x7c]
000142524383  lea      rax, [r13 + 0x550]
00014252438a  mov      qword ptr [r13 + 0x88], rax
000142524391  lea      r15, [r13 + 0x310]
000142524398  mov      qword ptr [r13 + 0x60], rax
00014252439c  lea      rdx, [r13 + 0x90]
0001425243a3  lea      rax, [r13 + 0x70]
0001425243a7  mov      qword ptr [rsp + 0x28], r15
0001425243ac  lea      r9, [r13 + 0x88]
0001425243b3  mov      dword ptr [rax], 9
0001425243b9  mov      ecx, 1
0001425243be  mov      qword ptr [rsp + 0x20], rax
0001425243c3  call     0x142528700
0001425243c8  mov      dword ptr [rsp + 0xb0], eax
0001425243cf  test     eax, eax
0001425243d1  je       0x1425243ec
0001425243d3  lea      rax, [rip + 0xf51c6e]
0001425243da  mov      qword ptr [r12 + 0x20], rax
0001425243df  mov      dword ptr [r13 + 8], 0x3f51
0001425243e7  jmp      0x142523c02
0001425243ec  mov      rax, qword ptr [r13 + 0x88]
0001425243f3  lea      rcx, [r13 + 0x74]
0001425243f7  mov      r8d, dword ptr [r13 + 0x80]
0001425243fe  lea      r9, [r13 + 0x88]
000142524405  mov      qword ptr [r13 + 0x68], rax
000142524409  mov      eax, dword ptr [r13 + 0x7c]
00014252440d  mov      dword ptr [rcx], 6
000142524413  mov      qword ptr [rsp + 0x28], r15
000142524418  mov      qword ptr [rsp + 0x20], rcx
00014252441d  mov      ecx, 2
000142524422  lea      rdx, [rax*2 + 0x90]
00014252442a  add      rdx, r13
00014252442d  call     0x142528700
000142524432  mov      dword ptr [rsp + 0xb0], eax
000142524439  mov      r15d, eax
00014252443c  test     eax, eax
00014252443e  je       0x142524459
000142524440  lea      rax, [rip + 0xf51c21]
000142524447  mov      qword ptr [r12 + 0x20], rax
00014252444c  mov      dword ptr [r13 + 8], 0x3f51
000142524454  jmp      0x142523c02
000142524459  mov      ecx, dword ptr [rsp + 0xa8]
000142524460  mov      dword ptr [r13 + 8], 0x3f47
000142524468  cmp      ecx, 6
00014252446b  je       0x142524b8e
000142524471  mov      r9, qword ptr [rsp + 0x40]
000142524476  xor      r15d, r15d
000142524479  mov      r8d, dword ptr [rsp + 0xa0]
000142524481  mov      r10d, dword ptr [rsp + 0xb8]
000142524489  mov      dword ptr [r13 + 8], 0x3f48
000142524491  cmp      esi, 6
000142524494  jb       0x14252450c
000142524496  cmp      r10d, 0x102
00014252449d  jb       0x14252450c
00014252449f  mov      rdi, qword ptr [rsp + 0x48]
0001425244a4  mov      edx, r8d
0001425244a7  mov      dword ptr [r12 + 0x18], r10d
0001425244ac  mov      rcx, r12
0001425244af  mov      qword ptr [r12], rbp
0001425244b3  mov      dword ptr [r12 + 8], esi
0001425244b8  mov      qword ptr [rdi], r9
0001425244bb  mov      dword ptr [r13 + 0x48], r14d
0001425244bf  mov      dword ptr [r13 + 0x4c], ebx
0001425244c3  call     0x142528cc0
0001425244c8  cmp      dword ptr [r13 + 8], 0x3f3f
0001425244d0  mov      r9, qword ptr [rdi]
0001425244d3  mov      r10d, dword ptr [r12 + 0x18]
0001425244d8  mov      rbp, qword ptr [r12]
0001425244dc  mov      esi, dword ptr [r12 + 8]
0001425244e1  mov      r14d, dword ptr [r13 + 0x48]
0001425244e5  mov      ebx, dword ptr [r13 + 0x4c]
0001425244e9  mov      qword ptr [rsp + 0x40], r9
0001425244ee  mov      dword ptr [rsp + 0xb8], r10d
0001425244f6  jne      0x142523c0f
0001425244fc  mov      dword ptr [r13 + 0x1be4], 0xffffffff
000142524507  jmp      0x142523c0f
00014252450c  mov      r8d, dword ptr [r13 + 0x70]
000142524510  mov      eax, 1
000142524515  mov      rdi, qword ptr [r13 + 0x60]
000142524519  mov      ecx, r8d
00014252451c  shl      eax, cl
00014252451e  mov      dword ptr [r13 + 0x1be4], r15d
000142524525  lea      ecx, [rax - 1]
000142524528  mov      eax, r14d
00014252452b  and      rcx, rax
00014252452e  mov      eax, dword ptr [rdi + rcx*4]
000142524531  mov      ecx, eax
000142524533  shr      ecx, 8
000142524536  movzx    ecx, cl
000142524539  cmp      ecx, ebx
00014252453b  jbe      0x14252457c
00014252453d  nop      dword ptr [rax]
000142524540  test     esi, esi
000142524542  je       0x142523db5
000142524548  movzx    eax, byte ptr [rbp]
00014252454c  mov      ecx, ebx
00014252454e  shl      eax, cl
000142524550  dec      esi
000142524552  add      r14d, eax
000142524555  mov      ecx, r8d
000142524558  mov      eax, 1
00014252455d  mov      edx, r14d
000142524560  shl      eax, cl
000142524562  inc      rbp
000142524565  dec      eax
000142524567  add      ebx, 8
00014252456a  and      rax, rdx
00014252456d  mov      eax, dword ptr [rdi + rax*4]
000142524570  mov      ecx, eax
000142524572  shr      ecx, 8
000142524575  movzx    ecx, cl
000142524578  cmp      ecx, ebx
00014252457a  ja       0x142524540
00014252457c  test     al, al
00014252457e  je       0x14252463e
000142524584  test     al, 0xf0
000142524586  jne      0x14252463e
00014252458c  mov      ecx, eax
00014252458e  mov      dword ptr [rsp + 0x34], eax
000142524592  movzx    r11d, byte ptr [rsp + 0x35]
000142524598  mov      r8d, 1
00014252459e  shr      ecx, 8
0001425245a1  mov      edx, eax
0001425245a3  movzx    r9d, cl
0001425245a7  movzx    ecx, al
0001425245aa  add      ecx, r9d
0001425245ad  shr      eax, 0x10
0001425245b0  shl      r8d, cl
0001425245b3  mov      ecx, r9d
0001425245b6  dec      r8d
0001425245b9  and      r8d, r14d
0001425245bc  shr      r8d, cl
0001425245bf  add      r8d, eax
0001425245c2  mov      eax, dword ptr [rdi + r8*4]
0001425245c6  mov      ecx, eax
0001425245c8  shr      ecx, 8
0001425245cb  movzx    r8d, cl
0001425245cf  add      r8d, r9d
0001425245d2  cmp      r8d, ebx
0001425245d5  jbe      0x14252462e
0001425245d7  movzx    r10d, word ptr [rsp + 0x36]
0001425245dd  nop      dword ptr [rax]
0001425245e0  test     esi, esi
0001425245e2  je       0x142523db5
0001425245e8  movzx    eax, byte ptr [rbp]
0001425245ec  mov      ecx, ebx
0001425245ee  shl      eax, cl
0001425245f0  mov      r8d, 1
0001425245f6  add      r14d, eax
0001425245f9  movzx    ecx, dl
0001425245fc  add      ecx, r11d
0001425245ff  dec      esi
000142524601  shl      r8d, cl
000142524604  inc      rbp
000142524607  dec      r8d
00014252460a  mov      ecx, r11d
00014252460d  and      r8d, r14d
000142524610  add      ebx, 8
000142524613  shr      r8d, cl
000142524616  add      r8d, r10d
000142524619  mov      eax, dword ptr [rdi + r8*4]
00014252461d  mov      ecx, eax
00014252461f  shr      ecx, 8
000142524622  movzx    r8d, cl
000142524626  add      r8d, r11d
000142524629  cmp      r8d, ebx
00014252462c  ja       0x1425245e0
00014252462e  mov      ecx, r11d
000142524631  shr      r14d, cl
000142524634  sub      ebx, r11d
000142524637  mov      dword ptr [r13 + 0x1be4], ecx
00014252463e  mov      ecx, eax
000142524640  shr      ecx, 8
000142524643  movzx    edx, cl
000142524646  add      dword ptr [r13 + 0x1be4], edx
00014252464d  mov      ecx, edx
00014252464f  shr      r14d, cl
000142524652  sub      ebx, edx
000142524654  mov      ecx, eax
000142524656  shr      ecx, 0x10
000142524659  mov      dword ptr [r13 + 0x50], ecx
00014252465d  test     al, al
00014252465f  jne      0x14252466e
000142524661  mov      dword ptr [r13 + 8], 0x3f4d
000142524669  jmp      0x142523c02
00014252466e  test     al, 0x20
000142524670  je       0x142524682
000142524672  mov      dword ptr [r13 + 0x1be4], 0xffffffff
00014252467d  jmp      0x142523bfa
000142524682  test     al, 0x40
000142524684  je       0x14252469f
000142524686  lea      rax, [rip + 0xf519f3]
00014252468d  mov      qword ptr [r12 + 0x20], rax
000142524692  mov      dword ptr [r13 + 8], 0x3f51
00014252469a  jmp      0x142523c02
00014252469f  movzx    ecx, al
0001425246a2  and      ecx, 0xf
0001425246a5  mov      dword ptr [r13 + 8], 0x3f49
0001425246ad  mov      dword ptr [r13 + 0x58], ecx
0001425246b1  mov      edx, dword ptr [r13 + 0x58]
0001425246b5  test     edx, edx
0001425246b7  je       0x1425246fd
0001425246b9  cmp      ebx, edx
0001425246bb  jae      0x1425246df
0001425246bd  nop      dword ptr [rax]
0001425246c0  test     esi, esi
0001425246c2  je       0x142523db5
0001425246c8  movzx    eax, byte ptr [rbp]
0001425246cc  mov      ecx, ebx
0001425246ce  shl      eax, cl
0001425246d0  dec      esi
0001425246d2  add      r14d, eax
0001425246d5  inc      rbp
0001425246d8  add      ebx, 8
0001425246db  cmp      ebx, edx
0001425246dd  jb       0x1425246c0
0001425246df  mov      ecx, edx
0001425246e1  mov      eax, 1
0001425246e6  shl      eax, cl
0001425246e8  sub      ebx, edx
0001425246ea  dec      eax
0001425246ec  and      eax, r14d
0001425246ef  shr      r14d, cl
0001425246f2  add      dword ptr [r13 + 0x50], eax
0001425246f6  add      dword ptr [r13 + 0x1be4], edx
0001425246fd  mov      eax, dword ptr [r13 + 0x50]
000142524701  mov      dword ptr [r13 + 0x1be8], eax
000142524708  mov      dword ptr [r13 + 8], 0x3f4a
000142524710  mov      r8d, dword ptr [r13 + 0x74]
000142524714  mov      eax, 1
000142524719  mov      r11, qword ptr [r13 + 0x68]
00014252471d  mov      ecx, r8d
000142524720  shl      eax, cl
000142524722  lea      ecx, [rax - 1]
000142524725  mov      eax, r14d
000142524728  and      rcx, rax
00014252472b  mov      eax, dword ptr [r11 + rcx*4]
00014252472f  mov      ecx, eax
000142524731  shr      ecx, 8
000142524734  movzx    ecx, cl
000142524737  cmp      ecx, ebx
000142524739  jbe      0x14252477d
00014252473b  nop      dword ptr [rax + rax]
000142524740  test     esi, esi
000142524742  je       0x142523db5
000142524748  movzx    eax, byte ptr [rbp]
00014252474c  mov      ecx, ebx
00014252474e  shl      eax, cl
000142524750  dec      esi
000142524752  add      r14d, eax
000142524755  mov      ecx, r8d
000142524758  mov      eax, 1
00014252475d  mov      edx, r14d
000142524760  shl      eax, cl
000142524762  inc      rbp
000142524765  dec      eax
000142524767  add      ebx, 8
00014252476a  and      rax, rdx
00014252476d  mov      eax, dword ptr [r11 + rax*4]
000142524771  mov      ecx, eax
000142524773  shr      ecx, 8
000142524776  movzx    ecx, cl
000142524779  cmp      ecx, ebx
00014252477b  ja       0x142524740
00014252477d  test     al, 0xf0
00014252477f  jne      0x14252482f
000142524785  mov      ecx, eax
000142524787  mov      dword ptr [rsp + 0x34], eax
00014252478b  movzx    edi, byte ptr [rsp + 0x35]
000142524790  mov      r8d, 1
000142524796  shr      ecx, 8
000142524799  mov      edx, eax
00014252479b  movzx    r9d, cl
00014252479f  movzx    ecx, al
0001425247a2  add      ecx, r9d
0001425247a5  shr      eax, 0x10
0001425247a8  shl      r8d, cl
0001425247ab  mov      ecx, r9d
0001425247ae  dec      r8d
0001425247b1  and      r8d, r14d
0001425247b4  shr      r8d, cl
0001425247b7  add      r8d, eax
0001425247ba  mov      eax, dword ptr [r11 + r8*4]
0001425247be  mov      ecx, eax
0001425247c0  shr      ecx, 8
0001425247c3  movzx    r8d, cl
0001425247c7  add      r8d, r9d
0001425247ca  cmp      r8d, ebx
0001425247cd  jbe      0x142524821
0001425247cf  movzx    r10d, word ptr [rsp + 0x36]
0001425247d5  test     esi, esi
0001425247d7  je       0x142523db5
0001425247dd  movzx    eax, byte ptr [rbp]
0001425247e1  mov      ecx, ebx
0001425247e3  shl      eax, cl
0001425247e5  mov      r8d, 1
0001425247eb  add      r14d, eax
0001425247ee  movzx    ecx, dl
0001425247f1  add      ecx, edi
0001425247f3  dec      esi
0001425247f5  shl      r8d, cl
0001425247f8  inc      rbp
0001425247fb  dec      r8d
0001425247fe  mov      ecx, edi
000142524800  and      r8d, r14d
000142524803  add      ebx, 8
000142524806  shr      r8d, cl
000142524809  add      r8d, r10d
00014252480c  mov      eax, dword ptr [r11 + r8*4]
000142524810  mov      ecx, eax
000142524812  shr      ecx, 8
000142524815  movzx    r8d, cl
000142524819  add      r8d, edi
00014252481c  cmp      r8d, ebx
00014252481f  ja       0x1425247d5
000142524821  mov      ecx, edi
000142524823  sub      ebx, edi
000142524825  shr      r14d, cl
000142524828  add      dword ptr [r13 + 0x1be4], ecx
00014252482f  mov      r9, qword ptr [rsp + 0x40]
000142524834  mov      ecx, eax
000142524836  mov      r10d, dword ptr [rsp + 0xb8]
00014252483e  shr      ecx, 8
000142524841  movzx    ecx, cl
000142524844  add      dword ptr [r13 + 0x1be4], ecx
00014252484b  sub      ebx, ecx
00014252484d  shr      r14d, cl
000142524850  test     al, 0x40
000142524852  je       0x14252486d
000142524854  lea      rax, [rip + 0xf51845]
00014252485b  mov      qword ptr [r12 + 0x20], rax
000142524860  mov      dword ptr [r13 + 8], 0x3f51
000142524868  jmp      0x142523c0f
00014252486d  mov      r8d, dword ptr [rsp + 0xa0]
000142524875  mov      ecx, eax
000142524877  shr      ecx, 0x10
00014252487a  mov      dword ptr [r13 + 0x54], ecx
00014252487e  movzx    ecx, al
000142524881  and      ecx, 0xf
000142524884  mov      dword ptr [r13 + 8], 0x3f4b
00014252488c  mov      dword ptr [r13 + 0x58], ecx
000142524890  mov      edx, dword ptr [r13 + 0x58]
000142524894  test     edx, edx
000142524896  je       0x1425248dd
000142524898  cmp      ebx, edx
00014252489a  jae      0x1425248bf
00014252489c  nop      dword ptr [rax]
0001425248a0  test     esi, esi
0001425248a2  je       0x142523db5
0001425248a8  movzx    eax, byte ptr [rbp]
0001425248ac  mov      ecx, ebx
0001425248ae  shl      eax, cl
0001425248b0  dec      esi
0001425248b2  add      r14d, eax
0001425248b5  inc      rbp
0001425248b8  add      ebx, 8
0001425248bb  cmp      ebx, edx
0001425248bd  jb       0x1425248a0
0001425248bf  mov      ecx, edx
0001425248c1  mov      eax, 1
0001425248c6  shl      eax, cl
0001425248c8  sub      ebx, edx
0001425248ca  dec      eax
0001425248cc  and      eax, r14d
0001425248cf  shr      r14d, cl
0001425248d2  add      dword ptr [r13 + 0x54], eax
0001425248d6  add      dword ptr [r13 + 0x1be4], edx
0001425248dd  mov      dword ptr [r13 + 8], 0x3f4c
0001425248e5  test     r10d, r10d
0001425248e8  je       0x142523db5
0001425248ee  mov      eax, r8d
0001425248f1  mov      r8d, dword ptr [r13 + 0x54]
0001425248f5  sub      eax, r10d
0001425248f8  cmp      r8d, eax
0001425248fb  jbe      0x142524959
0001425248fd  sub      r8d, eax
000142524900  cmp      r8d, dword ptr [r13 + 0x38]
000142524904  jbe      0x142524929
000142524906  cmp      dword ptr [r13 + 0x1be0], 0
00014252490e  je       0x142524929
000142524910  lea      rax, [rip + 0xf517a1]
000142524917  mov      qword ptr [r12 + 0x20], rax
00014252491c  mov      dword ptr [r13 + 8], 0x3f51
000142524924  jmp      0x142523c0f
000142524929  mov      eax, dword ptr [r13 + 0x3c]
00014252492d  mov      rcx, qword ptr [r13 + 0x40]
000142524931  cmp      r8d, eax
000142524934  jbe      0x142524942
000142524936  mov      edx, dword ptr [r13 + 0x34]
00014252493a  sub      r8d, eax
00014252493d  sub      edx, r8d
000142524940  jmp      0x142524947
000142524942  sub      eax, r8d
000142524945  mov      edx, eax
000142524947  mov      eax, dword ptr [r13 + 0x50]
00014252494b  add      rdx, rcx
00014252494e  cmp      r8d, eax
000142524951  mov      ecx, eax
000142524953  cmovbe   ecx, r8d
000142524957  jmp      0x142524965
000142524959  mov      eax, dword ptr [r13 + 0x50]
00014252495d  mov      rdx, r9
000142524960  sub      rdx, r8
000142524963  mov      ecx, eax
000142524965  cmp      ecx, r10d
000142524968  cmova    ecx, r10d
00014252496c  sub      r10d, ecx
00014252496f  sub      eax, ecx
000142524971  mov      dword ptr [rsp + 0xb8], r10d
000142524979  sub      rdx, r9
00014252497c  mov      dword ptr [r13 + 0x50], eax
000142524980  movzx    eax, byte ptr [rdx + r9]
000142524985  mov      byte ptr [r9], al
000142524988  inc      r9
00014252498b  add      ecx, -1
00014252498e  jne      0x142524980
000142524990  mov      qword ptr [rsp + 0x40], r9
000142524995  cmp      dword ptr [r13 + 0x50], ecx
000142524999  jne      0x142523c0f
00014252499f  mov      dword ptr [r13 + 8], 0x3f48
0001425249a7  jmp      0x142523c0f
0001425249ac  test     r10d, r10d
0001425249af  je       0x142523db5
0001425249b5  movzx    eax, byte ptr [r13 + 0x50]
0001425249ba  mov      byte ptr [r9], al
0001425249bd  inc      r9
0001425249c0  dec      r10d
0001425249c3  mov      qword ptr [rsp + 0x40], r9
0001425249c8  mov      dword ptr [rsp + 0xb8], r10d
0001425249d0  mov      dword ptr [r13 + 8], 0x3f48
0001425249d8  jmp      0x142523c0f
0001425249dd  cmp      dword ptr [r13 + 0x10], 0
0001425249e2  je       0x142524abb
0001425249e8  cmp      ebx, 0x20
0001425249eb  jae      0x142524a10
0001425249ed  nop      dword ptr [rax]
0001425249f0  test     esi, esi
0001425249f2  je       0x142523db5
0001425249f8  movzx    eax, byte ptr [rbp]
0001425249fc  mov      ecx, ebx
0001425249fe  shl      eax, cl
000142524a00  dec      esi
000142524a02  add      r14d, eax
000142524a05  inc      rbp
000142524a08  add      ebx, 8
000142524a0b  cmp      ebx, 0x20
000142524a0e  jb       0x1425249f0
000142524a10  sub      r8d, r10d
000142524a13  add      dword ptr [r12 + 0x1c], r8d
000142524a18  add      dword ptr [r13 + 0x24], r8d
000142524a1c  test     byte ptr [r13 + 0x10], 4
000142524a21  je       0x142524a66
000142524a23  test     r8d, r8d
000142524a26  je       0x142524a66
000142524a28  test     byte ptr [r12 + 0x50], 1
000142524a2e  jne      0x142524a66
000142524a30  mov      ecx, dword ptr [r13 + 0x20]
000142524a34  mov      rdx, r9
000142524a37  mov      eax, r8d
000142524a3a  sub      rdx, rax
000142524a3d  cmp      dword ptr [r13 + 0x18], 0
000142524a42  je       0x142524a4b
000142524a44  call     0x142528250
000142524a49  jmp      0x142524a50
000142524a4b  call     0x142527e70
000142524a50  mov      r9, qword ptr [rsp + 0x40]
000142524a55  mov      r10d, dword ptr [rsp + 0xb8]
000142524a5d  mov      dword ptr [r13 + 0x20], eax
000142524a61  mov      dword ptr [r12 + 0x4c], eax
000142524a66  test     byte ptr [r13 + 0x10], 4
000142524a6b  mov      edi, r10d
000142524a6e  mov      dword ptr [rsp + 0xa0], r10d
000142524a76  je       0x142524aab
000142524a78  test     byte ptr [r12 + 0x50], 1
000142524a7e  jne      0x142524aab
000142524a80  cmp      dword ptr [r13 + 0x18], 0
000142524a85  mov      eax, r14d
000142524a88  jne      0x142524a8c
000142524a8a  bswap    eax
000142524a8c  cmp      eax, dword ptr [r13 + 0x20]
000142524a90  je       0x142524aab
000142524a92  lea      rax, [rip + 0xf5163f]
000142524a99  mov      qword ptr [r12 + 0x20], rax
000142524a9e  mov      dword ptr [r13 + 8], 0x3f51
000142524aa6  jmp      0x142523c0f
000142524aab  mov      r14d, r15d
000142524aae  mov      dword ptr [r13 + 8], 0x3f4f
000142524ab6  mov      ebx, r15d
000142524ab9  jmp      0x142524ad3
000142524abb  mov      edi, dword ptr [rsp + 0xa0]
000142524ac2  mov      dword ptr [r13 + 8], 0x3f4f
000142524aca  jmp      0x142524ad3
000142524acc  mov      edi, dword ptr [rsp + 0xa0]
000142524ad3  cmp      dword ptr [r13 + 0x10], 0
000142524ad8  je       0x142524b57
000142524ada  cmp      dword ptr [r13 + 0x18], 0
000142524adf  je       0x142524b57
000142524ae1  cmp      ebx, 0x20
000142524ae4  jae      0x142524b06
000142524ae6  test     esi, esi
000142524ae8  je       0x142523dbc
000142524aee  movzx    eax, byte ptr [rbp]
000142524af2  mov      ecx, ebx
000142524af4  shl      eax, cl
000142524af6  dec      esi
000142524af8  add      r14d, eax
000142524afb  inc      rbp
000142524afe  add      ebx, 8
000142524b01  cmp      ebx, 0x20
000142524b04  jb       0x142524ae6
000142524b06  test     byte ptr [r13 + 0x10], 4
000142524b0b  je       0x142524b51
000142524b0d  cmp      r14d, dword ptr [r13 + 0x24]
000142524b11  je       0x142524b51
000142524b13  lea      rax, [rip + 0xf515d6]
000142524b1a  mov      qword ptr [r12 + 0x20], rax
000142524b1f  mov      dword ptr [r13 + 8], 0x3f51
000142524b27  jmp      0x142523c0f
000142524b2c  mov      qword ptr [r12 + 0x10], r9
000142524b31  mov      eax, 2
000142524b36  mov      dword ptr [r12 + 0x18], r10d
000142524b3b  mov      qword ptr [r12], rbp
000142524b3f  mov      dword ptr [r12 + 8], esi
000142524b44  mov      dword ptr [r13 + 0x48], r14d
000142524b48  mov      dword ptr [r13 + 0x4c], ebx
000142524b4c  jmp      0x142524c78
000142524b51  mov      r14d, r15d
000142524b54  mov      ebx, r15d
000142524b57  mov      dword ptr [r13 + 8], 0x3f50
000142524b5f  mov      r15d, 1
000142524b65  jmp      0x142523dc4
000142524b6a  mov      edi, dword ptr [rsp + 0xa0]
000142524b71  mov      r15d, 1
000142524b77  jmp      0x142523dc4
000142524b7c  mov      edi, dword ptr [rsp + 0xa0]
000142524b83  mov      r15d, 0xfffffffd
000142524b89  jmp      0x142523dc4
000142524b8e  mov      edi, dword ptr [rsp + 0xa0]
000142524b95  jmp      0x142523dcb
000142524b9a  sub      edi, dword ptr [r12 + 0x18]
000142524b9f  mov      r10d, dword ptr [rsp + 0x38]
000142524ba4  sub      r10d, dword ptr [r12 + 8]
000142524ba9  add      dword ptr [r12 + 0xc], r10d
000142524bae  add      dword ptr [r12 + 0x1c], edi
000142524bb3  add      dword ptr [r13 + 0x24], edi
000142524bb7  test     byte ptr [r13 + 0x10], 4
000142524bbc  mov      dword ptr [rsp + 0x38], r10d
000142524bc1  je       0x142524c01
000142524bc3  test     edi, edi
000142524bc5  je       0x142524c01
000142524bc7  test     byte ptr [r12 + 0x50], 1
000142524bcd  jne      0x142524c01
000142524bcf  mov      rdx, qword ptr [r12 + 0x10]
000142524bd4  mov      r8d, edi
000142524bd7  mov      ecx, dword ptr [r13 + 0x20]
000142524bdb  mov      eax, edi
000142524bdd  sub      rdx, rax
000142524be0  cmp      dword ptr [r13 + 0x18], 0
000142524be5  je       0x142524bee
000142524be7  call     0x142528250
000142524bec  jmp      0x142524bf3
000142524bee  call     0x142527e70
000142524bf3  mov      r10d, dword ptr [rsp + 0x38]
000142524bf8  mov      dword ptr [r13 + 0x20], eax
000142524bfc  mov      dword ptr [r12 + 0x4c], eax
000142524c01  mov      edx, dword ptr [r13 + 8]
000142524c05  cmp      edx, 0x3f47
000142524c0b  je       0x142524c1d
000142524c0d  cmp      edx, 0x3f42
000142524c13  je       0x142524c1d
000142524c15  xor      r9d, r9d
000142524c18  mov      r8d, r9d
000142524c1b  jmp      0x142524c26
000142524c1d  mov      r8d, 0x100
000142524c23  xor      r9d, r9d
000142524c26  mov      eax, dword ptr [r13 + 0xc]
000142524c2a  neg      eax
000142524c2c  mov      eax, 0x80
000142524c31  sbb      ecx, ecx
000142524c33  and      ecx, 0x40
000142524c36  cmp      edx, 0x3f3f
000142524c3c  cmove    r9d, eax
000142524c40  add      ecx, r9d
000142524c43  add      ecx, dword ptr [r13 + 0x4c]
000142524c47  add      ecx, r8d
000142524c4a  mov      dword ptr [r12 + 0x48], ecx
000142524c4f  test     r10d, r10d
000142524c52  jne      0x142524c58
000142524c54  test     edi, edi
000142524c56  je       0x142524c62
000142524c58  cmp      dword ptr [rsp + 0xa8], 4
000142524c60  jne      0x142524c6e
000142524c62  test     r15d, r15d
000142524c65  mov      eax, 0xfffffffb
000142524c6a  cmove    r15d, eax
000142524c6e  mov      eax, r15d
000142524c71  jmp      0x142524c78
000142524c73  mov      eax, 0xfffffffe
000142524c78  add      rsp, 0x58
000142524c7c  pop      r15
000142524c7e  pop      r14
000142524c80  pop      r13
000142524c82  pop      r12
000142524c84  pop      rdi
000142524c85  pop      rsi
000142524c86  pop      rbp
000142524c87  pop      rbx
000142524c88  ret      
000142524c89  nop      dword ptr [rax]
000142524c8c  in       al, dx
000142524c8d  xor      al, 0x52
000142524c8f  add      dh, byte ptr [rax + 0x76025236]
