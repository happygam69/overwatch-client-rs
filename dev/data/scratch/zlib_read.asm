0001424d7ca0  mov      qword ptr [rsp + 0x18], rbp
0001424d7ca5  push     rsi
0001424d7ca6  push     rdi
0001424d7ca7  push     r15
0001424d7ca9  sub      rsp, 0x20
0001424d7cad  mov      r15, qword ptr [rsp + 0x68]
0001424d7cb2  xor      eax, eax
0001424d7cb4  mov      rsi, qword ptr [rsp + 0x70]
0001424d7cb9  mov      ebp, r8d
0001424d7cbc  mov      rdi, rcx
0001424d7cbf  mov      dword ptr [r15], eax
0001424d7cc2  mov      dword ptr [rsi], eax
0001424d7cc4  test     rdx, rdx
0001424d7cc7  je       0x1424d7d73
0001424d7ccd  test     r9, r9
0001424d7cd0  je       0x1424d7d73
0001424d7cd6  cmp      byte ptr [rcx + 0x10], 0
0001424d7cda  mov      eax, dword ptr [rsp + 0x60]
0001424d7cde  mov      qword ptr [rsp + 0x40], rbx
0001424d7ce3  mov      qword ptr [rsp + 0x48], r14
0001424d7ce8  lea      rbx, [r9 + rax]
0001424d7cec  je       0x1424d7d10
0001424d7cee  cmp      eax, 1
0001424d7cf1  jb       0x1424d7d6f
0001424d7cf3  cmp      byte ptr [r9], 0x5a
0001424d7cf7  jne      0x1424d7d45
0001424d7cf9  lea      rax, [r9 + 1]
0001424d7cfd  mov      byte ptr [rcx + 0x10], 0
0001424d7d01  inc      dword ptr [rsi]
0001424d7d03  mov      r9, rax
0001424d7d06  inc      dword ptr [rcx + 0xc]
0001424d7d09  cmp      rax, rbx
0001424d7d0c  je       0x1424d7d6f
0001424d7d0e  jmp      0x1424d7d1d
0001424d7d10  cmp      r9, rbx
0001424d7d13  jne      0x1424d7d1d
0001424d7d15  mov      eax, dword ptr [rcx + 8]
0001424d7d18  cmp      dword ptr [rcx + 0xc], eax
0001424d7d1b  jb       0x1424d7d6f
0001424d7d1d  mov      r14, qword ptr [rcx + 0x18]
0001424d7d21  sub      ebx, r9d
0001424d7d24  mov      rcx, r14
0001424d7d27  mov      qword ptr [r14 + 0x10], rdx
0001424d7d2b  mov      edx, 1
0001424d7d30  mov      dword ptr [r14 + 0x18], ebp
0001424d7d34  mov      qword ptr [r14], r9
0001424d7d37  mov      dword ptr [r14 + 8], ebx
0001424d7d3b  call     0x1425233d0
0001424d7d40  cmp      eax, 1
0001424d7d43  jbe      0x1424d7d5f
0001424d7d45  mov      al, 8
0001424d7d47  mov      r14, qword ptr [rsp + 0x48]
0001424d7d4c  mov      rbx, qword ptr [rsp + 0x40]
0001424d7d51  mov      rbp, qword ptr [rsp + 0x50]
0001424d7d56  add      rsp, 0x20
0001424d7d5a  pop      r15
0001424d7d5c  pop      rdi
0001424d7d5d  pop      rsi
0001424d7d5e  ret      
0001424d7d5f  sub      ebx, dword ptr [r14 + 8]
0001424d7d63  add      dword ptr [rsi], ebx
0001424d7d65  sub      ebp, dword ptr [r14 + 0x18]
0001424d7d69  add      dword ptr [r15], ebp
0001424d7d6c  add      dword ptr [rdi + 0xc], ebx
0001424d7d6f  xor      al, al
0001424d7d71  jmp      0x1424d7d47
0001424d7d73  mov      rbp, qword ptr [rsp + 0x50]
0001424d7d78  mov      al, 3
0001424d7d7a  add      rsp, 0x20
0001424d7d7e  pop      r15
