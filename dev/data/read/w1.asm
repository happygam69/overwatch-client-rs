### FUNC 0x142ccc120 0x142ccc197 len=119
142ccc120  mov      r11, rsp
142ccc123  push     rbx
142ccc124  sub      rsp, 0x70
142ccc128  mov      rax, qword ptr [rip + 0xdf9e11]
142ccc12f  xor      rax, rsp
142ccc132  mov      qword ptr [rsp + 0x60], rax
142ccc137  xor      eax, eax
142ccc139  mov      r8, rdx
142ccc13c  mov      rdx, rcx
142ccc13f  mov      qword ptr [r11 - 0x48], rax
142ccc143  lea      rcx, [r11 - 0x58]
142ccc147  mov      qword ptr [r11 - 0x40], rax
142ccc14b  mov      qword ptr [r11 - 0x38], rax
142ccc14f  mov      qword ptr [r11 - 0x30], rax
142ccc153  mov      qword ptr [r11 - 0x28], rax
142ccc157  mov      qword ptr [r11 - 0x20], rax
142ccc15b  call     0x142cca460
142ccc160  mov      rcx, qword ptr [rsp + 0x50]
142ccc165  movzx    ebx, al
142ccc168  call     0x142cadf00
142ccc16d  mov      rcx, qword ptr [rsp + 0x40]
142ccc172  call     0x142cadf00
142ccc177  mov      rcx, qword ptr [rsp + 0x30]
142ccc17c  call     0x142cadf00
142ccc181  movzx    eax, bl
142ccc184  mov      rcx, qword ptr [rsp + 0x60]
142ccc189  xor      rcx, rsp
142ccc18c  call     0x1426c3d40
142ccc191  add      rsp, 0x70
142ccc195  pop      rbx
142ccc196  ret      
### FUNC 0x142ccc1a0 0x142ccc1d6 len=54
142ccc1a0  push     rbx
142ccc1a2  sub      rsp, 0x20
142ccc1a6  mov      rbx, rcx
142ccc1a9  mov      rcx, qword ptr [rcx]
142ccc1ac  call     0x142cadf00
142ccc1b1  mov      rcx, qword ptr [rbx + 8]
142ccc1b5  call     0x142cadf00
142ccc1ba  mov      rcx, qword ptr [rbx + 0x10]
142ccc1be  call     0x142cadf00
142ccc1c3  xor      eax, eax
142ccc1c5  mov      qword ptr [rbx], rax
142ccc1c8  mov      qword ptr [rbx + 8], rax
142ccc1cc  mov      qword ptr [rbx + 0x10], rax
142ccc1d0  add      rsp, 0x20
142ccc1d4  pop      rbx
142ccc1d5  ret      
