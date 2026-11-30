0001424d7a40  sub      rsp, 0x48
0001424d7a44  mov      rax, qword ptr [rip + 0x15d837d]
0001424d7a4b  lea      rcx, [rip + 0xaa2fae]
0001424d7a52  imul     r8d, edx
0001424d7a56  mov      r9d, 0x10
0001424d7a5c  mov      dword ptr [rsp + 0x30], 0
0001424d7a64  xor      edx, edx
0001424d7a66  mov      qword ptr [rsp + 0x28], rcx
0001424d7a6b  mov      rcx, qword ptr [rip + 0x15d835e]
0001424d7a72  mov      byte ptr [rsp + 0x20], 0
0001424d7a77  call     rax
0001424d7a79  add      rsp, 0x48
0001424d7a7d  ret      
0001424d7a7e  int3     
0001424d7a7f  int3     
0001424d7a80  sub      rsp, 0x48
0001424d7a84  test     rdx, rdx
0001424d7a87  je       0x1424d7aae
0001424d7a89  mov      rax, qword ptr [rip + 0x15d8338]
0001424d7a90  xor      ecx, ecx
0001424d7a92  mov      dword ptr [rsp + 0x30], ecx
0001424d7a96  xor      r9d, r9d
0001424d7a99  mov      qword ptr [rsp + 0x28], rcx
0001424d7a9e  xor      r8d, r8d
0001424d7aa1  mov      byte ptr [rsp + 0x20], cl
0001424d7aa5  mov      rcx, qword ptr [rip + 0x15d8324]
0001424d7aac  call     rax
0001424d7aae  add      rsp, 0x48
0001424d7ab2  ret      
0001424d7ab3  int3     
0001424d7ab4  int3     
0001424d7ab5  int3     
0001424d7ab6  int3     
0001424d7ab7  int3     
0001424d7ab8  int3     
0001424d7ab9  int3     
0001424d7aba  int3     
0001424d7abb  int3     
0001424d7abc  int3     
0001424d7abd  int3     
0001424d7abe  int3     
0001424d7abf  int3     
0001424d7ac0  mov      qword ptr [rsp + 8], rbx
0001424d7ac5  push     rdi
0001424d7ac6  sub      rsp, 0x20
0001424d7aca  mov      rdi, qword ptr [rcx + 0x18]
0001424d7ace  lea      rax, [rip + 0xf9b403]
0001424d7ad5  mov      qword ptr [rcx], rax
0001424d7ad8  mov      rbx, rcx
0001424d7adb  test     rdi, rdi
0001424d7ade  je       0x1424d7b04
0001424d7ae0  mov      rcx, rdi
0001424d7ae3  call     0x142524d10
0001424d7ae8  mov      rax, qword ptr [rip + 0x15d82d1]
0001424d7aef  lea      rcx, [rip + 0x15d82ca]
0001424d7af6  mov      rdx, rdi
0001424d7af9  call     qword ptr [rax + 0x30]
0001424d7afc  mov      qword ptr [rbx + 0x18], 0
0001424d7b04  mov      rbx, qword ptr [rsp + 0x30]
0001424d7b09  add      rsp, 0x20
0001424d7b0d  pop      rdi
0001424d7b0e  ret      
0001424d7b0f  int3     
0001424d7b10  mov      qword ptr [rsp + 8], rbx
0001424d7b15  mov      qword ptr [rsp + 0x10], rsi
0001424d7b1a  push     rdi
0001424d7b1b  sub      rsp, 0x20
0001424d7b1f  mov      rdi, qword ptr [rcx + 0x18]
0001424d7b23  lea      rax, [rip + 0xf9b3ce]
0001424d7b2a  mov      qword ptr [rcx], rax
0001424d7b2d  mov      esi, edx
0001424d7b2f  mov      rbx, rcx
0001424d7b32  test     rdi, rdi
0001424d7b35  je       0x1424d7b5b
0001424d7b37  mov      rcx, rdi
0001424d7b3a  call     0x142526c40
0001424d7b3f  mov      rax, qword ptr [rip + 0x15d827a]
0001424d7b46  lea      rcx, [rip + 0x15d8273]
0001424d7b4d  mov      rdx, rdi
0001424d7b50  call     qword ptr [rax + 0x30]
0001424d7b53  mov      qword ptr [rbx + 0x18], 0
0001424d7b5b  test     sil, 1
0001424d7b5f  je       0x1424d7b6e
0001424d7b61  mov      edx, 0x28
0001424d7b66  mov      rcx, rbx
0001424d7b69  call     0x141baff90
0001424d7b6e  mov      rsi, qword ptr [rsp + 0x38]
0001424d7b73  mov      rax, rbx
0001424d7b76  mov      rbx, qword ptr [rsp + 0x30]
0001424d7b7b  add      rsp, 0x20
0001424d7b7f  pop      rdi
0001424d7b80  ret      
0001424d7b81  int3     
0001424d7b82  int3     
0001424d7b83  int3     
0001424d7b84  int3     
0001424d7b85  int3     
0001424d7b86  int3     
0001424d7b87  int3     
0001424d7b88  int3     
0001424d7b89  int3     
0001424d7b8a  int3     
0001424d7b8b  int3     
0001424d7b8c  int3     
0001424d7b8d  int3     
0001424d7b8e  int3     
0001424d7b8f  int3     
