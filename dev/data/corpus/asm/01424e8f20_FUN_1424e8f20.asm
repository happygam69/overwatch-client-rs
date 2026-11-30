; 0x1424e8f20..0x1424e90e7 linear .pdata disassembly
00000001424e8f20  48895c2410           mov      qword ptr [rsp + 0x10], rbx
00000001424e8f25  4889742420           mov      qword ptr [rsp + 0x20], rsi
00000001424e8f2a  57                   push     rdi
00000001424e8f2b  4881ec60040000       sub      rsp, 0x460
00000001424e8f32  488b0507d05d01       mov      rax, qword ptr [rip + 0x15dd007]
00000001424e8f39  4833c4               xor      rax, rsp
00000001424e8f3c  4889842450040000     mov      qword ptr [rsp + 0x450], rax
00000001424e8f44  498bf8               mov      rdi, r8
00000001424e8f47  488bd9               mov      rbx, rcx
00000001424e8f4a  83fa03               cmp      edx, 3
00000001424e8f4d  0f84da000000         je       0x1424e902d
00000001424e8f53  83fa05               cmp      edx, 5
00000001424e8f56  0f845e010000         je       0x1424e90ba
00000001424e8f5c  83fa07               cmp      edx, 7
00000001424e8f5f  7568                 jne      0x1424e8fc9
00000001424e8f61  4881c1b8000000       add      rcx, 0xb8
00000001424e8f68  41c60000             mov      byte ptr [r8], 0
00000001424e8f6c  e8ff8c0300           call     0x142521c70
00000001424e8f71  4c8b8398000000       mov      r8, qword ptr [rbx + 0x98]
00000001424e8f78  4c8d4b60             lea      r9, [rbx + 0x60]
00000001424e8f7c  ba0c030000           mov      edx, 0x30c
00000001424e8f81  488d8c2440010000     lea      rcx, [rsp + 0x140]
00000001424e8f89  e8f209ffff           call     0x1424d9980
00000001424e8f8e  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
00000001424e8f92  4c8d842440010000     lea      r8, [rsp + 0x140]
00000001424e8f9a  33d2                 xor      edx, edx
00000001424e8f9c  41b104               mov      r9b, 4
00000001424e8f9f  89542420             mov      dword ptr [rsp + 0x20], edx
00000001424e8fa3  488d93b8000000       lea      rdx, [rbx + 0xb8]
00000001424e8faa  488b09               mov      rcx, qword ptr [rcx]
00000001424e8fad  e80e970300           call     0x1425226c0
00000001424e8fb2  84c0                 test     al, al
00000001424e8fb4  741a                 je       0x1424e8fd0
00000001424e8fb6  440fb6c0             movzx    r8d, al
00000001424e8fba  488d4c2440           lea      rcx, [rsp + 0x40]
00000001424e8fbf  ba00010000           mov      edx, 0x100
00000001424e8fc4  e887a30300           call     0x142523350
00000001424e8fc9  b001                 mov      al, 1
00000001424e8fcb  e9f2000000           jmp      0x1424e90c2
00000001424e8fd0  ba08000000           mov      edx, 8
00000001424e8fd5  488bcb               mov      rcx, rbx
00000001424e8fd8  e8a3b5fdff           call     0x1424c4580
00000001424e8fdd  c60701               mov      byte ptr [rdi], 1
00000001424e8fe0  488d05f9060000       lea      rax, [rip + 0x6f9]
00000001424e8fe7  488b4b10             mov      rcx, qword ptr [rbx + 0x10]
00000001424e8feb  488d93b8000000       lea      rdx, [rbx + 0xb8]
00000001424e8ff2  4c8b83f8000000       mov      r8, qword ptr [rbx + 0xf8]
00000001424e8ff9  4533c9               xor      r9d, r9d
00000001424e8ffc  48895c2430           mov      qword ptr [rsp + 0x30], rbx
00000001424e9001  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424e9006  8b8300010000         mov      eax, dword ptr [rbx + 0x100]
00000001424e900c  488b09               mov      rcx, qword ptr [rcx]
00000001424e900f  89442420             mov      dword ptr [rsp + 0x20], eax
00000001424e9013  e8089e0300           call     0x142522e20
00000001424e9018  488983c8000000       mov      qword ptr [rbx + 0xc8], rax
00000001424e901f  4885c0               test     rax, rax
00000001424e9022  7566                 jne      0x1424e908a
00000001424e9024  8807                 mov      byte ptr [rdi], al
00000001424e9026  b001                 mov      al, 1
00000001424e9028  e995000000           jmp      0x1424e90c2
00000001424e902d  ba04000000           mov      edx, 4
00000001424e9032  e849b5fdff           call     0x1424c4580
00000001424e9037  c60701               mov      byte ptr [rdi], 1
00000001424e903a  488d0dcf050000       lea      rcx, [rip + 0x5cf]
00000001424e9041  4c8b8b98000000       mov      r9, qword ptr [rbx + 0x98]
00000001424e9048  488d4358             lea      rax, [rbx + 0x58]
00000001424e904c  33d2                 xor      edx, edx
00000001424e904e  48895c2438           mov      qword ptr [rsp + 0x38], rbx
00000001424e9053  48894c2430           mov      qword ptr [rsp + 0x30], rcx
00000001424e9058  4c8d4360             lea      r8, [rbx + 0x60]
00000001424e905c  488b8ba8000000       mov      rcx, qword ptr [rbx + 0xa8]
00000001424e9063  4885db               test     rbx, rbx
00000001424e9066  480f44c2             cmove    rax, rdx
00000001424e906a  488b5310             mov      rdx, qword ptr [rbx + 0x10]
00000001424e906e  4889442428           mov      qword ptr [rsp + 0x28], rax
00000001424e9073  0fb683b1000000       movzx    eax, byte ptr [rbx + 0xb1]
00000001424e907a  88442420             mov      byte ptr [rsp + 0x20], al
00000001424e907e  488b12               mov      rdx, qword ptr [rdx]
00000001424e9081  e89a1fffff           call     0x1424db020
00000001424e9086  84c0                 test     al, al
00000001424e9088  7504                 jne      0x1424e908e
00000001424e908a  32c0                 xor      al, al
00000001424e908c  eb34                 jmp      0x1424e90c2
00000001424e908e  c60700               mov      byte ptr [rdi], 0
00000001424e9091  80bbb000000000       cmp      byte ptr [rbx + 0xb0], 0
00000001424e9098  7528                 jne      0x1424e90c2
00000001424e909a  488b9398000000       mov      rdx, qword ptr [rbx + 0x98]
00000001424e90a1  488d4b60             lea      rcx, [rbx + 0x60]
00000001424e90a5  e85607ffff           call     0x1424d9800
00000001424e90aa  ba05000000           mov      edx, 5
00000001424e90af  488bcb               mov      rcx, rbx
00000001424e90b2  e8c9b4fdff           call     0x1424c4580
00000001424e90b7  488bcb               mov      rcx, rbx
00000001424e90ba  488bd7               mov      rdx, rdi
00000001424e90bd  e8fe080000           call     0x1424e99c0
00000001424e90c2  488b8c2450040000     mov      rcx, qword ptr [rsp + 0x450]
00000001424e90ca  4833cc               xor      rcx, rsp
00000001424e90cd  e86eac1d00           call     0x1426c3d40
00000001424e90d2  4c8d9c2460040000     lea      r11, [rsp + 0x460]
00000001424e90da  498b5b18             mov      rbx, qword ptr [r11 + 0x18]
00000001424e90de  498b7328             mov      rsi, qword ptr [r11 + 0x28]
00000001424e90e2  498be3               mov      rsp, r11
00000001424e90e5  5f                   pop      rdi
00000001424e90e6  c3                   ret      
