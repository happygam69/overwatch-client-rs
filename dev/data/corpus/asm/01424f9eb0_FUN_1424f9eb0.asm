; 0x1424f9eb0..0x1424f9f3e linear .pdata disassembly
00000001424f9eb0  4057                 push     rdi
00000001424f9eb2  4883ec20             sub      rsp, 0x20
00000001424f9eb6  488b7930             mov      rdi, qword ptr [rcx + 0x30]
00000001424f9eba  4885ff               test     rdi, rdi
00000001424f9ebd  7479                 je       0x1424f9f38
00000001424f9ebf  0fb64730             movzx    eax, byte ptr [rdi + 0x30]
00000001424f9ec3  84c0                 test     al, al
00000001424f9ec5  7571                 jne      0x1424f9f38
00000001424f9ec7  488d4f10             lea      rcx, [rdi + 0x10]
00000001424f9ecb  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001424f9ed0  e84bad1900           call     0x142694c20
00000001424f9ed5  4533c0               xor      r8d, r8d
00000001424f9ed8  c6473001             mov      byte ptr [rdi + 0x30], 1
00000001424f9edc  418bd0               mov      edx, r8d
00000001424f9edf  395708               cmp      dword ptr [rdi + 8], edx
00000001424f9ee2  7646                 jbe      0x1424f9f2a
00000001424f9ee4  0f1f4000             nop      dword ptr [rax]
00000001424f9ee8  0f1f840000000000     nop      dword ptr [rax + rax]
00000001424f9ef0  8bc2                 mov      eax, edx
00000001424f9ef2  486bc870             imul     rcx, rax, 0x70
00000001424f9ef6  488b4728             mov      rax, qword ptr [rdi + 0x28]
00000001424f9efa  443844012c           cmp      byte ptr [rcx + rax + 0x2c], r8b
00000001424f9eff  7422                 je       0x1424f9f23
00000001424f9f01  443844012e           cmp      byte ptr [rcx + rax + 0x2e], r8b
00000001424f9f06  7407                 je       0x1424f9f0f
00000001424f9f08  c644012d01           mov      byte ptr [rcx + rax + 0x2d], 1
00000001424f9f0d  eb14                 jmp      0x1424f9f23
00000001424f9f0f  4c89440108           mov      qword ptr [rcx + rax + 8], r8
00000001424f9f14  4c89440110           mov      qword ptr [rcx + rax + 0x10], r8
00000001424f9f19  4489440128           mov      dword ptr [rcx + rax + 0x28], r8d
00000001424f9f1e  448844012c           mov      byte ptr [rcx + rax + 0x2c], r8b
00000001424f9f23  ffc2                 inc      edx
00000001424f9f25  3b5708               cmp      edx, dword ptr [rdi + 8]
00000001424f9f28  72c6                 jb       0x1424f9ef0
00000001424f9f2a  488d4f10             lea      rcx, [rdi + 0x10]
00000001424f9f2e  e81dad1900           call     0x142694c50
00000001424f9f33  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001424f9f38  4883c420             add      rsp, 0x20
00000001424f9f3c  5f                   pop      rdi
00000001424f9f3d  c3                   ret      
