0001424d7b90  push     rbx
0001424d7b92  sub      rsp, 0x40
0001424d7b96  mov      dword ptr [rcx + 8], edx
0001424d7b99  mov      rbx, rcx
0001424d7b9c  mov      byte ptr [rcx + 0x10], r8b
0001424d7ba0  xor      edx, edx
0001424d7ba2  mov      rax, qword ptr [rip + 0x15d821f]
0001424d7ba9  lea      rcx, [rip + 0xaa2e50]
0001424d7bb0  mov      dword ptr [rsp + 0x30], 0
0001424d7bb8  mov      r9d, 8
0001424d7bbe  mov      qword ptr [rsp + 0x28], rcx
0001424d7bc3  mov      r8d, 0x58
0001424d7bc9  mov      rcx, qword ptr [rip + 0x15d8200]
0001424d7bd0  mov      byte ptr [rsp + 0x20], 0
0001424d7bd5  call     rax
0001424d7bd7  mov      rcx, rax
0001424d7bda  mov      qword ptr [rbx + 0x18], rax
0001424d7bde  add      rsp, 0x40
0001424d7be2  pop      rbx
0001424d7be3  jmp      0x1424d8030
0001424d7be8  int3     
0001424d7be9  int3     
0001424d7bea  int3     
0001424d7beb  int3     
0001424d7bec  int3     
0001424d7bed  int3     
0001424d7bee  int3     
0001424d7bef  int3     
0001424d7bf0  mov      qword ptr [rsp + 8], rbx
0001424d7bf5  mov      qword ptr [rsp + 0x10], rbp
0001424d7bfa  mov      qword ptr [rsp + 0x18], rsi
0001424d7bff  mov      qword ptr [rsp + 0x20], rdi
0001424d7c04  push     r14
0001424d7c06  sub      rsp, 0x40
0001424d7c0a  movzx    eax, byte ptr [rsp + 0x78]
0001424d7c0f  mov      rdi, rcx
0001424d7c12  movzx    ebx, byte ptr [rsp + 0x70]
0001424d7c17  mov      esi, r9d
0001424d7c1a  mov      dword ptr [rcx + 8], edx
0001424d7c1d  mov      r14d, r8d
0001424d7c20  mov      byte ptr [rcx + 0x14], bl
0001424d7c23  mov      ebp, edx
0001424d7c25  mov      byte ptr [rcx + 0x15], al
0001424d7c28  xor      edx, edx
0001424d7c2a  mov      rax, qword ptr [rip + 0x15d8197]
0001424d7c31  lea      rcx, [rip + 0xaa2dc8]
0001424d7c38  mov      dword ptr [rsp + 0x30], 0
