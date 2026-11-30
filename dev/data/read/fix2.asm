### FUNC 0x141ff5875 0x141ff58a4 len=47
141ff5875  mov      rbx, qword ptr [rdi + 0x60]
141ff5879  mov      r8d, dword ptr [rdi + 0x1c]
141ff587d  mov      r9b, 1
141ff5880  mov      rdx, rbx
141ff5883  mov      rcx, rdi
141ff5886  call     0x141fe37a0
141ff588b  lea      rcx, [rsp + 0x20]
141ff5890  call     0x1421d2510
141ff5895  mov      eax, 0x11
141ff589a  add      rsp, 0xb8
141ff58a1  pop      rdi
141ff58a2  pop      rbx
141ff58a3  ret      
### FUNC 0x141ff58b0 0x141ff58c8 len=24
141ff58b0  push     rbp
141ff58b2  sub      rsp, 0x20
141ff58b6  mov      eax, 0x800
141ff58bb  mov      rbp, rcx
141ff58be  test     word ptr [rcx + 0x20], ax
141ff58c2  je       0x141ff5bc0
### FUNC 0x141ff58c8 0x141ff58e8 len=32
141ff58c8  mov      qword ptr [rsp + 0x40], rdi
141ff58cd  mov      rdi, qword ptr [rcx + 0x60]
141ff58d1  test     rdi, rdi
141ff58d4  je       0x141ff5bb0
141ff58da  mov      rcx, qword ptr [rdi + 0x1d0]
141ff58e1  lea      rdx, [rip + 0xe53d68]
### FUNC 0x141ff58e8 0x141ff5bab len=707
141ff58e8  mov      qword ptr [rsp + 0x30], rbx
141ff58ed  xor      r9d, r9d
141ff58f0  mov      r8, rdi
141ff58f3  mov      qword ptr [rsp + 0x38], rsi
141ff58f8  call     0x140550660
141ff58fd  mov      rax, qword ptr [rdi + 0x1d0]
141ff5904  cmp      rax, -1
141ff5908  je       0x141ff592d
141ff590a  mov      rdx, rax
141ff590d  and      rdx, 0xffffffffffffffc0
141ff5911  je       0x141ff592d
141ff5913  xor      eax, dword ptr [rdx + 8]
141ff5916  test     al, 0x3f
141ff5918  jne      0x141ff592d
141ff591a  lea      r8, [rdi + 0x1d0]
141ff5921  lea      rcx, [rip + 0x21c2808]
141ff5928  call     0x141fd7050
141ff592d  xor      ebx, ebx
141ff592f  mov      qword ptr [rdi + 0x1d0], 0xffffffffffffffff
141ff593a  cmp      dword ptr [rdi + 0x1b0], ebx
141ff5940  jbe      0x141ff599c
141ff5942  mov      rax, qword ptr [rdi + 0x2e8]
141ff5949  lea      rdx, [rip + 0xe53d00]
141ff5950  mov      rcx, qword ptr [rax + rbx*8]
141ff5954  lea      rsi, [rax + rbx*8]
141ff5958  xor      r9d, r9d
141ff595b  mov      r8, rdi
141ff595e  call     0x140550660
141ff5963  mov      rax, qword ptr [rsi]
141ff5966  cmp      rax, -1
141ff596a  je       0x141ff5992
141ff596c  mov      rdx, rax
141ff596f  and      rdx, 0xffffffffffffffc0
141ff5973  je       0x141ff598b
141ff5975  xor      eax, dword ptr [rdx + 8]
141ff5978  test     al, 0x3f
141ff597a  jne      0x141ff598b
141ff597c  mov      r8, rsi
141ff597f  lea      rcx, [rip + 0x21c27aa]
141ff5986  call     0x141fd7050
141ff598b  mov      qword ptr [rsi], 0xffffffffffffffff
141ff5992  inc      ebx
141ff5994  cmp      ebx, dword ptr [rdi + 0x1b0]
141ff599a  jb       0x141ff5942
141ff599c  mov      rcx, qword ptr [rdi + 0x1d8]
141ff59a3  lea      rdx, [rip + 0xe53ca6]
141ff59aa  xor      r9d, r9d
141ff59ad  mov      r8, rdi
141ff59b0  call     0x140550660
141ff59b5  mov      rax, qword ptr [rdi + 0x1d8]
141ff59bc  cmp      rax, -1
141ff59c0  je       0x141ff59e5
141ff59c2  mov      rdx, rax
141ff59c5  and      rdx, 0xffffffffffffffc0
141ff59c9  je       0x141ff59e5
141ff59cb  xor      eax, dword ptr [rdx + 8]
141ff59ce  test     al, 0x3f
141ff59d0  jne      0x141ff59e5
141ff59d2  lea      r8, [rdi + 0x1d8]
141ff59d9  lea      rcx, [rip + 0x21c2750]
141ff59e0  call     0x141fd7050
141ff59e5  mov      rcx, qword ptr [rdi + 0x1e0]
141ff59ec  lea      rdx, [rip + 0xe53c5d]
141ff59f3  xor      r9d, r9d
141ff59f6  mov      qword ptr [rdi + 0x1d8], 0xffffffffffffffff
141ff5a01  mov      r8, rdi
141ff5a04  call     0x140550660
141ff5a09  mov      rax, qword ptr [rdi + 0x1e0]
141ff5a10  cmp      rax, -1
141ff5a14  je       0x141ff5a39
141ff5a16  mov      rdx, rax
141ff5a19  and      rdx, 0xffffffffffffffc0
141ff5a1d  je       0x141ff5a39
141ff5a1f  xor      eax, dword ptr [rdx + 8]
141ff5a22  test     al, 0x3f
141ff5a24  jne      0x141ff5a39
141ff5a26  lea      r8, [rdi + 0x1e0]
141ff5a2d  lea      rcx, [rip + 0x21c26fc]
141ff5a34  call     0x141fd7050
141ff5a39  mov      rcx, qword ptr [rdi + 0x1f0]
141ff5a40  lea      rdx, [rip + 0xe53c09]
141ff5a47  xor      r9d, r9d
141ff5a4a  mov      qword ptr [rdi + 0x1e0], 0xffffffffffffffff
141ff5a55  mov      r8, rdi
141ff5a58  call     0x140550660
141ff5a5d  mov      rax, qword ptr [rdi + 0x1f0]
141ff5a64  cmp      rax, -1
141ff5a68  je       0x141ff5a8d
141ff5a6a  mov      rdx, rax
141ff5a6d  and      rdx, 0xffffffffffffffc0
141ff5a71  je       0x141ff5a8d
141ff5a73  xor      eax, dword ptr [rdx + 8]
141ff5a76  test     al, 0x3f
141ff5a78  jne      0x141ff5a8d
141ff5a7a  lea      r8, [rdi + 0x1f0]
141ff5a81  lea      rcx, [rip + 0x21c26a8]
141ff5a88  call     0x141fd7050
141ff5a8d  mov      rcx, qword ptr [rdi + 0x1e8]
141ff5a94  lea      rdx, [rip + 0xe53bb5]
141ff5a9b  xor      r9d, r9d
141ff5a9e  mov      qword ptr [rdi + 0x1f0], 0xffffffffffffffff
141ff5aa9  mov      r8, rdi
141ff5aac  call     0x140550660
141ff5ab1  mov      rax, qword ptr [rdi + 0x1e8]
141ff5ab8  cmp      rax, -1
141ff5abc  je       0x141ff5ae1
141ff5abe  mov      rdx, rax
141ff5ac1  and      rdx, 0xffffffffffffffc0
141ff5ac5  je       0x141ff5ae1
141ff5ac7  xor      eax, dword ptr [rdx + 8]
141ff5aca  test     al, 0x3f
141ff5acc  jne      0x141ff5ae1
141ff5ace  lea      r8, [rdi + 0x1e8]
141ff5ad5  lea      rcx, [rip + 0x21c2654]
141ff5adc  call     0x141fd7050
141ff5ae1  mov      rcx, qword ptr [rdi + 0x1f8]
141ff5ae8  lea      rdx, [rip + 0xe53b61]
141ff5aef  xor      r9d, r9d
141ff5af2  mov      qword ptr [rdi + 0x1e8], 0xffffffffffffffff
141ff5afd  mov      r8, rdi
141ff5b00  call     0x140550660
141ff5b05  mov      rax, qword ptr [rdi + 0x1f8]
141ff5b0c  cmp      rax, -1
141ff5b10  je       0x141ff5b35
141ff5b12  mov      rdx, rax
141ff5b15  and      rdx, 0xffffffffffffffc0
141ff5b19  je       0x141ff5b35
141ff5b1b  xor      eax, dword ptr [rdx + 8]
141ff5b1e  test     al, 0x3f
141ff5b20  jne      0x141ff5b35
141ff5b22  lea      r8, [rdi + 0x1f8]
141ff5b29  lea      rcx, [rip + 0x21c2600]
141ff5b30  call     0x141fd7050
141ff5b35  mov      qword ptr [rdi + 0x1f8], 0xffffffffffffffff
141ff5b40  lea      rbx, [rdi + 0x208]
141ff5b47  mov      esi, 0x1c
141ff5b4c  nop      dword ptr [rax]
141ff5b50  mov      rcx, qword ptr [rbx]
141ff5b53  lea      rdx, [rip + 0xe53af6]
141ff5b5a  xor      r9d, r9d
141ff5b5d  mov      r8, rdi
141ff5b60  call     0x140550660
141ff5b65  mov      rax, qword ptr [rbx]
141ff5b68  cmp      rax, -1
141ff5b6c  je       0x141ff5b8d
141ff5b6e  mov      rdx, rax
141ff5b71  and      rdx, 0xffffffffffffffc0
141ff5b75  je       0x141ff5b8d
141ff5b77  xor      eax, dword ptr [rdx + 8]
141ff5b7a  test     al, 0x3f
141ff5b7c  jne      0x141ff5b8d
141ff5b7e  mov      r8, rbx
141ff5b81  lea      rcx, [rip + 0x21c25a8]
141ff5b88  call     0x141fd7050
141ff5b8d  mov      qword ptr [rbx], 0xffffffffffffffff
141ff5b94  add      rbx, 8
141ff5b98  sub      rsi, 1
141ff5b9c  jne      0x141ff5b50
141ff5b9e  mov      rsi, qword ptr [rsp + 0x38]
141ff5ba3  mov      rcx, rbp
141ff5ba6  mov      rbx, qword ptr [rsp + 0x30]
