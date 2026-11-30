; 0x14248f0d0..0x14248f142 linear .pdata disassembly
000000014248f0d0  4057                 push     rdi
000000014248f0d2  4883ec30             sub      rsp, 0x30
000000014248f0d6  488bf9               mov      rdi, rcx
000000014248f0d9  83fa26               cmp      edx, 0x26
000000014248f0dc  7652                 jbe      0x14248f130
000000014248f0de  83c2fa               add      edx, -6
000000014248f0e1  48895c2440           mov      qword ptr [rsp + 0x40], rbx
000000014248f0e6  41b910000000         mov      r9d, 0x10
000000014248f0ec  c744242001000000     mov      dword ptr [rsp + 0x20], 1
000000014248f0f4  4883c106             add      rcx, 6
000000014248f0f8  e8d3bb2000           call     0x14269acd0
000000014248f0fd  0fb64706             movzx    eax, byte ptr [rdi + 6]
000000014248f101  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
000000014248f106  8807                 mov      byte ptr [rdi], al
000000014248f108  0fb64707             movzx    eax, byte ptr [rdi + 7]
000000014248f10c  884701               mov      byte ptr [rdi + 1], al
000000014248f10f  c647022f             mov      byte ptr [rdi + 2], 0x2f
000000014248f113  0fb64708             movzx    eax, byte ptr [rdi + 8]
000000014248f117  884703               mov      byte ptr [rdi + 3], al
000000014248f11a  0fb64709             movzx    eax, byte ptr [rdi + 9]
000000014248f11e  884704               mov      byte ptr [rdi + 4], al
000000014248f121  b826000000           mov      eax, 0x26
000000014248f126  c647052f             mov      byte ptr [rdi + 5], 0x2f
000000014248f12a  4883c430             add      rsp, 0x30
000000014248f12e  5f                   pop      rdi
000000014248f12f  c3                   ret      
000000014248f130  85d2                 test     edx, edx
000000014248f132  7403                 je       0x14248f137
000000014248f134  c60100               mov      byte ptr [rcx], 0
000000014248f137  b826000000           mov      eax, 0x26
000000014248f13c  4883c430             add      rsp, 0x30
000000014248f140  5f                   pop      rdi
000000014248f141  c3                   ret      
