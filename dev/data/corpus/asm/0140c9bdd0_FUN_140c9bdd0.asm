; 0x140c9bdd0..0x140c9bfd6 linear .pdata disassembly
0000000140c9bdd0  4053                 push     rbx
0000000140c9bdd2  57                   push     rdi
0000000140c9bdd3  4883ec38             sub      rsp, 0x38
0000000140c9bdd7  48896c2458           mov      qword ptr [rsp + 0x58], rbp
0000000140c9bddc  488bda               mov      rbx, rdx
0000000140c9bddf  4889742460           mov      qword ptr [rsp + 0x60], rsi
0000000140c9bde4  498bf1               mov      rsi, r9
0000000140c9bde7  488bf9               mov      rdi, rcx
0000000140c9bdea  4d85c9               test     r9, r9
0000000140c9bded  7404                 je       0x140c9bdf3
0000000140c9bdef  450fb609             movzx    r9d, byte ptr [r9]
0000000140c9bdf3  448b5218             mov      r10d, dword ptr [rdx + 0x18]
0000000140c9bdf7  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140c9bdfa  413bc2               cmp      eax, r10d
0000000140c9bdfd  734b                 jae      0x140c9be4a
0000000140c9bdff  488b5208             mov      rdx, qword ptr [rdx + 8]
0000000140c9be03  448d4001             lea      r8d, [rax + 1]
0000000140c9be07  8bc8                 mov      ecx, eax
0000000140c9be09  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140c9be0d  41c1e806             shr      r8d, 6
0000000140c9be11  48d3ea               shr      rdx, cl
0000000140c9be14  c1e806               shr      eax, 6
0000000140c9be17  413bc0               cmp      eax, r8d
0000000140c9be1a  7417                 je       0x140c9be33
0000000140c9be1c  418d423f             lea      eax, [r10 + 0x3f]
0000000140c9be20  c1e806               shr      eax, 6
0000000140c9be23  443bc0               cmp      r8d, eax
0000000140c9be26  730b                 jae      0x140c9be33
0000000140c9be28  488b03               mov      rax, qword ptr [rbx]
0000000140c9be2b  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9be2f  48894b08             mov      qword ptr [rbx + 8], rcx
0000000140c9be33  f6c201               test     dl, 1
0000000140c9be36  7412                 je       0x140c9be4a
0000000140c9be38  ba08000000           mov      edx, 8
0000000140c9be3d  488bcb               mov      rcx, rbx
0000000140c9be40  e8ab7498ff           call     0x1406232f0
0000000140c9be45  488be8               mov      rbp, rax
0000000140c9be48  eb04                 jmp      0x140c9be4e
0000000140c9be4a  410fb6e9             movzx    ebp, r9b
0000000140c9be4e  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9be53  4c8d4704             lea      r8, [rdi + 4]
0000000140c9be57  41b101               mov      r9b, 1
0000000140c9be5a  488bcb               mov      rcx, rbx
0000000140c9be5d  4885f6               test     rsi, rsi
0000000140c9be60  7443                 je       0x140c9bea5
0000000140c9be62  f30f104e04           movss    xmm1, dword ptr [rsi + 4]
0000000140c9be67  e8e4140100           call     0x140cad350
0000000140c9be6c  f30f104e08           movss    xmm1, dword ptr [rsi + 8]
0000000140c9be71  4c8d4708             lea      r8, [rdi + 8]
0000000140c9be75  41b101               mov      r9b, 1
0000000140c9be78  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9be7d  488bcb               mov      rcx, rbx
0000000140c9be80  e8cb140100           call     0x140cad350
0000000140c9be85  f30f104e10           movss    xmm1, dword ptr [rsi + 0x10]
0000000140c9be8a  4c8d4710             lea      r8, [rdi + 0x10]
0000000140c9be8e  41b101               mov      r9b, 1
0000000140c9be91  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9be96  488bcb               mov      rcx, rbx
0000000140c9be99  e8b2140100           call     0x140cad350
0000000140c9be9e  440fb7560c           movzx    r10d, word ptr [rsi + 0xc]
0000000140c9bea3  eb39                 jmp      0x140c9bede
0000000140c9bea5  0f57c9               xorps    xmm1, xmm1
0000000140c9bea8  e8a3140100           call     0x140cad350
0000000140c9bead  4c8d4708             lea      r8, [rdi + 8]
0000000140c9beb1  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9beb6  41b101               mov      r9b, 1
0000000140c9beb9  0f57c9               xorps    xmm1, xmm1
0000000140c9bebc  488bcb               mov      rcx, rbx
0000000140c9bebf  e88c140100           call     0x140cad350
0000000140c9bec4  4c8d4710             lea      r8, [rdi + 0x10]
0000000140c9bec8  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9becd  41b101               mov      r9b, 1
0000000140c9bed0  0f57c9               xorps    xmm1, xmm1
0000000140c9bed3  488bcb               mov      rcx, rbx
0000000140c9bed6  e875140100           call     0x140cad350
0000000140c9bedb  4533d2               xor      r10d, r10d
0000000140c9bede  448b4b18             mov      r9d, dword ptr [rbx + 0x18]
0000000140c9bee2  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140c9bee5  4c89742430           mov      qword ptr [rsp + 0x30], r14
0000000140c9beea  4c8d7308             lea      r14, [rbx + 8]
0000000140c9beee  413bc1               cmp      eax, r9d
0000000140c9bef1  7348                 jae      0x140c9bf3b
0000000140c9bef3  498b16               mov      rdx, qword ptr [r14]
0000000140c9bef6  448d4001             lea      r8d, [rax + 1]
0000000140c9befa  8bc8                 mov      ecx, eax
0000000140c9befc  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140c9bf00  41c1e806             shr      r8d, 6
0000000140c9bf04  48d3ea               shr      rdx, cl
0000000140c9bf07  c1e806               shr      eax, 6
0000000140c9bf0a  413bc0               cmp      eax, r8d
0000000140c9bf0d  7416                 je       0x140c9bf25
0000000140c9bf0f  418d413f             lea      eax, [r9 + 0x3f]
0000000140c9bf13  c1e806               shr      eax, 6
0000000140c9bf16  443bc0               cmp      r8d, eax
0000000140c9bf19  730a                 jae      0x140c9bf25
0000000140c9bf1b  488b03               mov      rax, qword ptr [rbx]
0000000140c9bf1e  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9bf22  49890e               mov      qword ptr [r14], rcx
0000000140c9bf25  f6c201               test     dl, 1
0000000140c9bf28  7411                 je       0x140c9bf3b
0000000140c9bf2a  ba10000000           mov      edx, 0x10
0000000140c9bf2f  488bcb               mov      rcx, rbx
0000000140c9bf32  e8b97398ff           call     0x1406232f0
0000000140c9bf37  440fb7d0             movzx    r10d, ax
0000000140c9bf3b  410fb7c2             movzx    eax, r10w
0000000140c9bf3f  488d5620             lea      rdx, [rsi + 0x20]
0000000140c9bf43  89470c               mov      dword ptr [rdi + 0xc], eax
0000000140c9bf46  400fb6c5             movzx    eax, bpl
0000000140c9bf4a  488b6c2458           mov      rbp, qword ptr [rsp + 0x58]
0000000140c9bf4f  8907                 mov      dword ptr [rdi], eax
0000000140c9bf51  4885f6               test     rsi, rsi
0000000140c9bf54  7507                 jne      0x140c9bf5d
0000000140c9bf56  488d15e30d5f02       lea      rdx, [rip + 0x25f0de3]
0000000140c9bf5d  4c8d4720             lea      r8, [rdi + 0x20]
0000000140c9bf61  c644242001           mov      byte ptr [rsp + 0x20], 1
0000000140c9bf66  41b101               mov      r9b, 1
0000000140c9bf69  488bcb               mov      rcx, rbx
0000000140c9bf6c  e80f1e0100           call     0x140cadd80
0000000140c9bf71  448b4b18             mov      r9d, dword ptr [rbx + 0x18]
0000000140c9bf75  8b431c               mov      eax, dword ptr [rbx + 0x1c]
0000000140c9bf78  488b742460           mov      rsi, qword ptr [rsp + 0x60]
0000000140c9bf7d  413bc1               cmp      eax, r9d
0000000140c9bf80  7210                 jb       0x140c9bf92
0000000140c9bf82  c6473000             mov      byte ptr [rdi + 0x30], 0
0000000140c9bf86  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140c9bf8b  4883c438             add      rsp, 0x38
0000000140c9bf8f  5f                   pop      rdi
0000000140c9bf90  5b                   pop      rbx
0000000140c9bf91  c3                   ret      
0000000140c9bf92  498b16               mov      rdx, qword ptr [r14]
0000000140c9bf95  448d4001             lea      r8d, [rax + 1]
0000000140c9bf99  8bc8                 mov      ecx, eax
0000000140c9bf9b  4489431c             mov      dword ptr [rbx + 0x1c], r8d
0000000140c9bf9f  41c1e806             shr      r8d, 6
0000000140c9bfa3  48d3ea               shr      rdx, cl
0000000140c9bfa6  c1e806               shr      eax, 6
0000000140c9bfa9  413bc0               cmp      eax, r8d
0000000140c9bfac  7416                 je       0x140c9bfc4
0000000140c9bfae  418d413f             lea      eax, [r9 + 0x3f]
0000000140c9bfb2  c1e806               shr      eax, 6
0000000140c9bfb5  443bc0               cmp      r8d, eax
0000000140c9bfb8  730a                 jae      0x140c9bfc4
0000000140c9bfba  488b03               mov      rax, qword ptr [rbx]
0000000140c9bfbd  4a8b0cc0             mov      rcx, qword ptr [rax + r8*8]
0000000140c9bfc1  49890e               mov      qword ptr [r14], rcx
0000000140c9bfc4  4c8b742430           mov      r14, qword ptr [rsp + 0x30]
0000000140c9bfc9  80e201               and      dl, 1
0000000140c9bfcc  885730               mov      byte ptr [rdi + 0x30], dl
0000000140c9bfcf  4883c438             add      rsp, 0x38
0000000140c9bfd3  5f                   pop      rdi
0000000140c9bfd4  5b                   pop      rbx
0000000140c9bfd5  c3                   ret      
