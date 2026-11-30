; 0x141af0370..0x141af0418 linear .pdata disassembly
0000000141af0370  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000141af0375  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000141af037a  57                   push     rdi
0000000141af037b  4883ec50             sub      rsp, 0x50
0000000141af037f  4c8d4150             lea      r8, [rcx + 0x50]
0000000141af0383  488bda               mov      rbx, rdx
0000000141af0386  488b5120             mov      rdx, qword ptr [rcx + 0x20]
0000000141af038a  488d4158             lea      rax, [rcx + 0x58]
0000000141af038e  4889442440           mov      qword ptr [rsp + 0x40], rax
0000000141af0393  4c8d5148             lea      r10, [rcx + 0x48]
0000000141af0397  4c89442438           mov      qword ptr [rsp + 0x38], r8
0000000141af039c  4c8d5940             lea      r11, [rcx + 0x40]
0000000141af03a0  4c89542430           mov      qword ptr [rsp + 0x30], r10
0000000141af03a5  488d7138             lea      rsi, [rcx + 0x38]
0000000141af03a9  4c8bc1               mov      r8, rcx
0000000141af03ac  4c895c2428           mov      qword ptr [rsp + 0x28], r11
0000000141af03b1  488bf9               mov      rdi, rcx
0000000141af03b4  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000141af03b9  4c8d4930             lea      r9, [rcx + 0x30]
0000000141af03bd  488bcb               mov      rcx, rbx
0000000141af03c0  e87b6a12ff           call     0x140c16e40
0000000141af03c5  84c0                 test     al, al
0000000141af03c7  7433                 je       0x141af03fc
0000000141af03c9  488b06               mov      rax, qword ptr [rsi]
0000000141af03cc  8b10                 mov      edx, dword ptr [rax]
0000000141af03ce  488b4720             mov      rax, qword ptr [rdi + 0x20]
0000000141af03d2  81e2ff030000         and      edx, 0x3ff
0000000141af03d8  488b4820             mov      rcx, qword ptr [rax + 0x20]
0000000141af03dc  488b4138             mov      rax, qword ptr [rcx + 0x38]
0000000141af03e0  488b0cd0             mov      rcx, qword ptr [rax + rdx*8]
0000000141af03e4  48894f10             mov      qword ptr [rdi + 0x10], rcx
0000000141af03e8  c6472800             mov      byte ptr [rdi + 0x28], 0
0000000141af03ec  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000141af03f1  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000141af03f6  4883c450             add      rsp, 0x50
0000000141af03fa  5f                   pop      rdi
0000000141af03fb  c3                   ret      
0000000141af03fc  48c7471000000000     mov      qword ptr [rdi + 0x10], 0
0000000141af0404  c6472801             mov      byte ptr [rdi + 0x28], 1
0000000141af0408  488b5c2460           mov      rbx, qword ptr [rsp + 0x60]
0000000141af040d  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000141af0412  4883c450             add      rsp, 0x50
0000000141af0416  5f                   pop      rdi
0000000141af0417  c3                   ret      
