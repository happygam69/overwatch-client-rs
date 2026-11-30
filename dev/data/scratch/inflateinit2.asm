000142524d90  push     rbx
000142524d92  push     rdi
000142524d93  sub      rsp, 0x28
000142524d97  mov      edi, edx
000142524d99  mov      rbx, rcx
000142524d9c  test     r8, r8
000142524d9f  je       0x14252500c
000142524da5  cmp      byte ptr [r8], 0x31
000142524da9  jne      0x14252500c
000142524daf  cmp      r9d, 0x58
000142524db3  jne      0x14252500c
000142524db9  test     rcx, rcx
000142524dbc  jne      0x142524dca
000142524dbe  mov      eax, 0xfffffffe
000142524dc3  add      rsp, 0x28
000142524dc7  pop      rdi
000142524dc8  pop      rbx
000142524dc9  ret      
000142524dca  mov      rax, qword ptr [rcx + 0x30]
000142524dce  mov      qword ptr [rsp + 0x50], r14
000142524dd3  mov      qword ptr [rsp + 0x20], r15
000142524dd8  xor      r15d, r15d
000142524ddb  mov      qword ptr [rcx + 0x20], r15
000142524ddf  test     rax, rax
000142524de2  jne      0x142524df8
000142524de4  lea      rax, [rip + 0x3905]
000142524deb  mov      qword ptr [rcx + 0x40], r15
000142524def  mov      qword ptr [rcx + 0x30], rax
000142524df3  mov      ecx, r15d
000142524df6  jmp      0x142524dfc
000142524df8  mov      rcx, qword ptr [rcx + 0x40]
000142524dfc  cmp      qword ptr [rbx + 0x38], r15
000142524e00  jne      0x142524e0d
000142524e02  lea      rdx, [rip - 0xaa589]
000142524e09  mov      qword ptr [rbx + 0x38], rdx
000142524e0d  mov      edx, 1
000142524e12  mov      r8d, 0x1bf0
000142524e18  call     rax
000142524e1a  mov      r14, rax
000142524e1d  test     rax, rax
000142524e20  jne      0x142524e38
000142524e22  mov      r14, qword ptr [rsp + 0x50]
000142524e27  mov      eax, 0xfffffffc
000142524e2c  mov      r15, qword ptr [rsp + 0x20]
000142524e31  add      rsp, 0x28
000142524e35  pop      rdi
000142524e36  pop      rbx
000142524e37  ret      
000142524e38  mov      qword ptr [rbx + 0x28], r14
000142524e3c  mov      qword ptr [rax], rbx
000142524e3f  mov      qword ptr [rax + 0x40], r15
000142524e43  mov      dword ptr [rax + 8], 0x3f34
000142524e4a  mov      qword ptr [rsp + 0x40], rbp
000142524e4f  mov      qword ptr [rsp + 0x48], rsi
000142524e54  cmp      qword ptr [rbx + 0x30], r15
000142524e58  je       0x142524fd4
000142524e5e  mov      r8, qword ptr [rbx + 0x38]
000142524e62  test     r8, r8
000142524e65  je       0x142524fd4
000142524e6b  mov      rsi, qword ptr [rbx + 0x28]
000142524e6f  test     rsi, rsi
000142524e72  je       0x142524fd4
000142524e78  cmp      qword ptr [rsi], rbx
000142524e7b  jne      0x142524fd4
000142524e81  mov      eax, dword ptr [rsi + 8]
000142524e84  sub      eax, 0x3f34
000142524e89  cmp      eax, 0x1f
000142524e8c  ja       0x142524fd4
000142524e92  test     edi, edi
000142524e94  jns      0x142524ea6
000142524e96  cmp      edi, -0xf
000142524e99  jl       0x142524fd4
000142524e9f  mov      ebp, r15d
000142524ea2  neg      edi
000142524ea4  jmp      0x142524eb6
000142524ea6  mov      ebp, edi
000142524ea8  shr      ebp, 4
000142524eab  add      ebp, 5
000142524eae  cmp      edi, 0x30
000142524eb1  jge      0x142524eb6
000142524eb3  and      edi, 0xf
000142524eb6  test     edi, edi
000142524eb8  je       0x142524ec6
000142524eba  lea      eax, [rdi - 8]
000142524ebd  cmp      eax, 7
000142524ec0  ja       0x142524fd4
000142524ec6  mov      rdx, qword ptr [rsi + 0x40]
000142524eca  test     rdx, rdx
000142524ecd  je       0x142524edf
000142524ecf  cmp      dword ptr [rsi + 0x30], edi
000142524ed2  je       0x142524edf
000142524ed4  mov      rcx, qword ptr [rbx + 0x40]
000142524ed8  call     r8
000142524edb  mov      qword ptr [rsi + 0x40], r15
000142524edf  mov      dword ptr [rsi + 0x10], ebp
000142524ee2  mov      dword ptr [rsi + 0x30], edi
000142524ee5  cmp      qword ptr [rbx + 0x30], r15
000142524ee9  je       0x142524fd4
000142524eef  cmp      qword ptr [rbx + 0x38], r15
000142524ef3  je       0x142524fd4
000142524ef9  mov      rcx, qword ptr [rbx + 0x28]
000142524efd  test     rcx, rcx
000142524f00  je       0x142524fd4
000142524f06  cmp      qword ptr [rcx], rbx
000142524f09  jne      0x142524fd4
000142524f0f  mov      eax, dword ptr [rcx + 8]
000142524f12  sub      eax, 0x3f34
000142524f17  cmp      eax, 0x1f
000142524f1a  ja       0x142524fd4
000142524f20  mov      qword ptr [rcx + 0x34], r15
000142524f24  mov      dword ptr [rcx + 0x3c], r15d
000142524f28  cmp      qword ptr [rbx + 0x30], r15
000142524f2c  je       0x142524fc9
000142524f32  cmp      qword ptr [rbx + 0x38], r15
000142524f36  je       0x142524fc9
000142524f3c  mov      rcx, qword ptr [rbx + 0x28]
000142524f40  test     rcx, rcx
000142524f43  je       0x142524fc9
000142524f49  cmp      qword ptr [rcx], rbx
000142524f4c  jne      0x142524fc9
000142524f4e  mov      eax, dword ptr [rcx + 8]
000142524f51  sub      eax, 0x3f34
000142524f56  cmp      eax, 0x1f
000142524f59  ja       0x142524fc9
000142524f5b  mov      dword ptr [rcx + 0x24], r15d
000142524f5f  mov      dword ptr [rbx + 0x1c], r15d
000142524f63  mov      dword ptr [rbx + 0xc], r15d
000142524f67  mov      qword ptr [rbx + 0x20], r15
000142524f6b  mov      eax, dword ptr [rcx + 0x10]
000142524f6e  test     eax, eax
000142524f70  je       0x142524f78
000142524f72  and      eax, 1
000142524f75  mov      dword ptr [rbx + 0x4c], eax
000142524f78  lea      rax, [rcx + 0x550]
000142524f7f  mov      qword ptr [rcx + 8], 0x3f34
000142524f87  mov      qword ptr [rcx + 0x88], rax
000142524f8e  mov      edi, r15d
000142524f91  mov      qword ptr [rcx + 0x68], rax
000142524f95  mov      qword ptr [rcx + 0x60], rax
000142524f99  mov      dword ptr [rcx + 0x14], r15d
000142524f9d  mov      dword ptr [rcx + 0x18], 0xffffffff
000142524fa4  mov      dword ptr [rcx + 0x1c], 0x8000
000142524fab  mov      qword ptr [rcx + 0x28], r15
000142524faf  mov      qword ptr [rcx + 0x48], r15
000142524fb3  mov      dword ptr [rcx + 0x1be0], 1
000142524fbd  mov      dword ptr [rcx + 0x1be4], 0xffffffff
000142524fc7  jmp      0x142524fce
000142524fc9  mov      edi, 0xfffffffe
000142524fce  test     edi, edi
000142524fd0  je       0x142524feb
000142524fd2  jmp      0x142524fd9
000142524fd4  mov      edi, 0xfffffffe
000142524fd9  mov      r8, qword ptr [rbx + 0x38]
000142524fdd  mov      rdx, r14
000142524fe0  mov      rcx, qword ptr [rbx + 0x40]
000142524fe4  call     r8
000142524fe7  mov      qword ptr [rbx + 0x28], r15
000142524feb  mov      rsi, qword ptr [rsp + 0x48]
000142524ff0  mov      eax, edi
000142524ff2  mov      rbp, qword ptr [rsp + 0x40]
000142524ff7  mov      r14, qword ptr [rsp + 0x50]
000142524ffc  mov      dword ptr [rbx + 0x50], r15d
000142525000  mov      r15, qword ptr [rsp + 0x20]
000142525005  add      rsp, 0x28
000142525009  pop      rdi
00014252500a  pop      rbx
00014252500b  ret      
00014252500c  mov      eax, 0xfffffffa
000142525011  add      rsp, 0x28
000142525015  pop      rdi
000142525016  pop      rbx
000142525017  ret      
000142525018  int3     
000142525019  int3     
00014252501a  int3     
00014252501b  int3     
00014252501c  int3     
00014252501d  int3     
00014252501e  int3     
00014252501f  int3     
