; 0x142cdbb10..0x142cdbf53 linear .pdata disassembly
0000000142cdbb10  4055                 push     rbp
0000000142cdbb12  53                   push     rbx
0000000142cdbb13  56                   push     rsi
0000000142cdbb14  57                   push     rdi
0000000142cdbb15  4154                 push     r12
0000000142cdbb17  4155                 push     r13
0000000142cdbb19  4156                 push     r14
0000000142cdbb1b  4157                 push     r15
0000000142cdbb1d  488d6c24e1           lea      rbp, [rsp - 0x1f]
0000000142cdbb22  4881ecb8000000       sub      rsp, 0xb8
0000000142cdbb29  488b0510a4de00       mov      rax, qword ptr [rip + 0xdea410]
0000000142cdbb30  4833c4               xor      rax, rsp
0000000142cdbb33  48894507             mov      qword ptr [rbp + 7], rax
0000000142cdbb37  488bc2               mov      rax, rdx
0000000142cdbb3a  4889559f             mov      qword ptr [rbp - 0x61], rdx
0000000142cdbb3e  482bc1               sub      rax, rcx
0000000142cdbb41  4d8bf9               mov      r15, r9
0000000142cdbb44  4883e0c0             and      rax, 0xffffffffffffffc0
0000000142cdbb48  498bd8               mov      rbx, r8
0000000142cdbb4b  4c8bea               mov      r13, rdx
0000000142cdbb4e  488bf9               mov      rdi, rcx
0000000142cdbb51  483d00080000         cmp      rax, 0x800
0000000142cdbb57  0f8e8a000000         jle      0x142cdbbe7
0000000142cdbb5d  0f1f00               nop      dword ptr [rax]
0000000142cdbb60  4885db               test     rbx, rbx
0000000142cdbb63  0f8e0b010000         jle      0x142cdbc74
0000000142cdbb69  4d8bcf               mov      r9, r15
0000000142cdbb6c  488d4da7             lea      rcx, [rbp - 0x59]
0000000142cdbb70  4d8bc5               mov      r8, r13
0000000142cdbb73  488bd7               mov      rdx, rdi
0000000142cdbb76  e845faffff           call     0x142cdb5c0
0000000142cdbb7b  4c8b75a7             mov      r14, qword ptr [rbp - 0x59]
0000000142cdbb7f  488bcb               mov      rcx, rbx
0000000142cdbb82  488b75af             mov      rsi, qword ptr [rbp - 0x51]
0000000142cdbb86  498bc6               mov      rax, r14
0000000142cdbb89  482bc7               sub      rax, rdi
0000000142cdbb8c  48c1f902             sar      rcx, 2
0000000142cdbb90  48d1fb               sar      rbx, 1
0000000142cdbb93  498bd5               mov      rdx, r13
0000000142cdbb96  482bd6               sub      rdx, rsi
0000000142cdbb99  4803d9               add      rbx, rcx
0000000142cdbb9c  4883e0c0             and      rax, 0xffffffffffffffc0
0000000142cdbba0  4883e2c0             and      rdx, 0xffffffffffffffc0
0000000142cdbba4  4d8bcf               mov      r9, r15
0000000142cdbba7  4c8bc3               mov      r8, rbx
0000000142cdbbaa  483bc2               cmp      rax, rdx
0000000142cdbbad  7d10                 jge      0x142cdbbbf
0000000142cdbbaf  498bd6               mov      rdx, r14
0000000142cdbbb2  488bcf               mov      rcx, rdi
0000000142cdbbb5  e856ffffff           call     0x142cdbb10
0000000142cdbbba  488bfe               mov      rdi, rsi
0000000142cdbbbd  eb12                 jmp      0x142cdbbd1
0000000142cdbbbf  498bd5               mov      rdx, r13
0000000142cdbbc2  488bce               mov      rcx, rsi
0000000142cdbbc5  e846ffffff           call     0x142cdbb10
0000000142cdbbca  4d8bee               mov      r13, r14
0000000142cdbbcd  4c89759f             mov      qword ptr [rbp - 0x61], r14
0000000142cdbbd1  498bc5               mov      rax, r13
0000000142cdbbd4  482bc7               sub      rax, rdi
0000000142cdbbd7  4883e0c0             and      rax, 0xffffffffffffffc0
0000000142cdbbdb  483d00080000         cmp      rax, 0x800
0000000142cdbbe1  0f8f79ffffff         jg       0x142cdbb60
0000000142cdbbe7  493bfd               cmp      rdi, r13
0000000142cdbbea  0f8443030000         je       0x142cdbf33
0000000142cdbbf0  4c8d7740             lea      r14, [rdi + 0x40]
0000000142cdbbf4  4d3bf5               cmp      r14, r13
0000000142cdbbf7  0f8436030000         je       0x142cdbf33
0000000142cdbbfd  4c8be7               mov      r12, rdi
0000000142cdbc00  410f2806             movaps   xmm0, xmmword ptr [r14]
0000000142cdbc04  488d4dc7             lea      rcx, [rbp - 0x39]
0000000142cdbc08  410f284e10           movaps   xmm1, xmmword ptr [r14 + 0x10]
0000000142cdbc0d  488bd7               mov      rdx, rdi
0000000142cdbc10  0f2945c7             movaps   xmmword ptr [rbp - 0x39], xmm0
0000000142cdbc14  498bf6               mov      rsi, r14
0000000142cdbc17  410f284620           movaps   xmm0, xmmword ptr [r14 + 0x20]
0000000142cdbc1c  0f294dd7             movaps   xmmword ptr [rbp - 0x29], xmm1
0000000142cdbc20  410f284e30           movaps   xmm1, xmmword ptr [r14 + 0x30]
0000000142cdbc25  0f2945e7             movaps   xmmword ptr [rbp - 0x19], xmm0
0000000142cdbc29  0f294df7             movaps   xmmword ptr [rbp - 9], xmm1
0000000142cdbc2d  41ffd7               call     r15
0000000142cdbc30  84c0                 test     al, al
0000000142cdbc32  0f847e020000         je       0x142cdbeb6
0000000142cdbc38  4d8bc6               mov      r8, r14
0000000142cdbc3b  498bce               mov      rcx, r14
0000000142cdbc3e  4c2bc7               sub      r8, rdi
0000000142cdbc41  488bd7               mov      rdx, rdi
0000000142cdbc44  492bc8               sub      rcx, r8
0000000142cdbc47  4883c140             add      rcx, 0x40
0000000142cdbc4b  e860262200           call     0x142efe2b0
0000000142cdbc50  0f2845c7             movaps   xmm0, xmmword ptr [rbp - 0x39]
0000000142cdbc54  0f284dd7             movaps   xmm1, xmmword ptr [rbp - 0x29]
0000000142cdbc58  0f2907               movaps   xmmword ptr [rdi], xmm0
0000000142cdbc5b  0f2845e7             movaps   xmm0, xmmword ptr [rbp - 0x19]
0000000142cdbc5f  0f294f10             movaps   xmmword ptr [rdi + 0x10], xmm1
0000000142cdbc63  0f284df7             movaps   xmm1, xmmword ptr [rbp - 9]
0000000142cdbc67  0f294720             movaps   xmmword ptr [rdi + 0x20], xmm0
0000000142cdbc6b  0f294f30             movaps   xmmword ptr [rdi + 0x30], xmm1
0000000142cdbc6f  e9ae020000           jmp      0x142cdbf22
0000000142cdbc74  498bc5               mov      rax, r13
0000000142cdbc77  482bc7               sub      rax, rdi
0000000142cdbc7a  48c1f806             sar      rax, 6
0000000142cdbc7e  4c8be0               mov      r12, rax
0000000142cdbc81  48894597             mov      qword ptr [rbp - 0x69], rax
0000000142cdbc85  49d1fc               sar      r12, 1
0000000142cdbc88  4d85e4               test     r12, r12
0000000142cdbc8b  0f8ea0010000         jle      0x142cdbe31
0000000142cdbc91  488d50ff             lea      rdx, [rax - 1]
0000000142cdbc95  4d8bec               mov      r13, r12
0000000142cdbc98  4c8bf2               mov      r14, rdx
0000000142cdbc9b  49c1e506             shl      r13, 6
0000000142cdbc9f  49d1fe               sar      r14, 1
0000000142cdbca2  4c8975a7             mov      qword ptr [rbp - 0x59], r14
0000000142cdbca6  4c03ef               add      r13, rdi
0000000142cdbca9  488955b7             mov      qword ptr [rbp - 0x49], rdx
0000000142cdbcad  0f1f00               nop      dword ptr [rax]
0000000142cdbcb0  410f2845c0           movaps   xmm0, xmmword ptr [r13 - 0x40]
0000000142cdbcb5  4d8d6dc0             lea      r13, [r13 - 0x40]
0000000142cdbcb9  410f284d10           movaps   xmm1, xmmword ptr [r13 + 0x10]
0000000142cdbcbe  49ffcc               dec      r12
0000000142cdbcc1  0f2945c7             movaps   xmmword ptr [rbp - 0x39], xmm0
0000000142cdbcc5  498bf4               mov      rsi, r12
0000000142cdbcc8  410f284520           movaps   xmm0, xmmword ptr [r13 + 0x20]
0000000142cdbccd  498bcc               mov      rcx, r12
0000000142cdbcd0  0f294dd7             movaps   xmmword ptr [rbp - 0x29], xmm1
0000000142cdbcd4  410f284d30           movaps   xmm1, xmmword ptr [r13 + 0x30]
0000000142cdbcd9  0f2945e7             movaps   xmmword ptr [rbp - 0x19], xmm0
0000000142cdbcdd  0f294df7             movaps   xmmword ptr [rbp - 9], xmm1
0000000142cdbce1  4d3be6               cmp      r12, r14
0000000142cdbce4  7d6d                 jge      0x142cdbd53
0000000142cdbce6  66660f1f840000000000 nop      word ptr [rax + rax]
0000000142cdbcf0  488d1c09             lea      rbx, [rcx + rcx]
0000000142cdbcf4  488d4b02             lea      rcx, [rbx + 2]
0000000142cdbcf8  48c1e106             shl      rcx, 6
0000000142cdbcfc  4803cf               add      rcx, rdi
0000000142cdbcff  488d51c0             lea      rdx, [rcx - 0x40]
0000000142cdbd03  41ffd7               call     r15
0000000142cdbd06  f6d8                 neg      al
0000000142cdbd08  481bc9               sbb      rcx, rcx
0000000142cdbd0b  48c1e606             shl      rsi, 6
0000000142cdbd0f  4883c102             add      rcx, 2
0000000142cdbd13  4803cb               add      rcx, rbx
0000000142cdbd16  488bc1               mov      rax, rcx
0000000142cdbd19  48c1e006             shl      rax, 6
0000000142cdbd1d  0f280438             movaps   xmm0, xmmword ptr [rax + rdi]
0000000142cdbd21  0f29043e             movaps   xmmword ptr [rsi + rdi], xmm0
0000000142cdbd25  0f284c3810           movaps   xmm1, xmmword ptr [rax + rdi + 0x10]
0000000142cdbd2a  0f294c3e10           movaps   xmmword ptr [rsi + rdi + 0x10], xmm1
0000000142cdbd2f  0f28443820           movaps   xmm0, xmmword ptr [rax + rdi + 0x20]
0000000142cdbd34  0f29443e20           movaps   xmmword ptr [rsi + rdi + 0x20], xmm0
0000000142cdbd39  0f284c3830           movaps   xmm1, xmmword ptr [rax + rdi + 0x30]
0000000142cdbd3e  0f294c3e30           movaps   xmmword ptr [rsi + rdi + 0x30], xmm1
0000000142cdbd43  488bf1               mov      rsi, rcx
0000000142cdbd46  493bce               cmp      rcx, r14
0000000142cdbd49  7ca5                 jl       0x142cdbcf0
0000000142cdbd4b  488b4597             mov      rax, qword ptr [rbp - 0x69]
0000000142cdbd4f  488b55b7             mov      rdx, qword ptr [rbp - 0x49]
0000000142cdbd53  493bf6               cmp      rsi, r14
0000000142cdbd56  7536                 jne      0x142cdbd8e
0000000142cdbd58  a801                 test     al, 1
0000000142cdbd5a  7532                 jne      0x142cdbd8e
0000000142cdbd5c  48c1e006             shl      rax, 6
0000000142cdbd60  48c1e606             shl      rsi, 6
0000000142cdbd64  0f284438c0           movaps   xmm0, xmmword ptr [rax + rdi - 0x40]
0000000142cdbd69  0f29043e             movaps   xmmword ptr [rsi + rdi], xmm0
0000000142cdbd6d  0f284c38d0           movaps   xmm1, xmmword ptr [rax + rdi - 0x30]
0000000142cdbd72  0f294c3e10           movaps   xmmword ptr [rsi + rdi + 0x10], xmm1
0000000142cdbd77  0f284438e0           movaps   xmm0, xmmword ptr [rax + rdi - 0x20]
0000000142cdbd7c  0f29443e20           movaps   xmmword ptr [rsi + rdi + 0x20], xmm0
0000000142cdbd81  0f284c38f0           movaps   xmm1, xmmword ptr [rax + rdi - 0x10]
0000000142cdbd86  0f294c3e30           movaps   xmmword ptr [rsi + rdi + 0x30], xmm1
0000000142cdbd8b  488bf2               mov      rsi, rdx
0000000142cdbd8e  4c3be6               cmp      r12, rsi
0000000142cdbd91  7d62                 jge      0x142cdbdf5
0000000142cdbd93  0f1f4000             nop      dword ptr [rax]
0000000142cdbd97  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cdbda0  488d5eff             lea      rbx, [rsi - 1]
0000000142cdbda4  48d1fb               sar      rbx, 1
0000000142cdbda7  488d55c7             lea      rdx, [rbp - 0x39]
0000000142cdbdab  4c8bf3               mov      r14, rbx
0000000142cdbdae  49c1e606             shl      r14, 6
0000000142cdbdb2  4c03f7               add      r14, rdi
0000000142cdbdb5  498bce               mov      rcx, r14
0000000142cdbdb8  41ffd7               call     r15
0000000142cdbdbb  84c0                 test     al, al
0000000142cdbdbd  7432                 je       0x142cdbdf1
0000000142cdbdbf  410f2806             movaps   xmm0, xmmword ptr [r14]
0000000142cdbdc3  48c1e606             shl      rsi, 6
0000000142cdbdc7  0f29043e             movaps   xmmword ptr [rsi + rdi], xmm0
0000000142cdbdcb  410f284e10           movaps   xmm1, xmmword ptr [r14 + 0x10]
0000000142cdbdd0  0f294c3e10           movaps   xmmword ptr [rsi + rdi + 0x10], xmm1
0000000142cdbdd5  410f284620           movaps   xmm0, xmmword ptr [r14 + 0x20]
0000000142cdbdda  0f29443e20           movaps   xmmword ptr [rsi + rdi + 0x20], xmm0
0000000142cdbddf  410f284e30           movaps   xmm1, xmmword ptr [r14 + 0x30]
0000000142cdbde4  0f294c3e30           movaps   xmmword ptr [rsi + rdi + 0x30], xmm1
0000000142cdbde9  488bf3               mov      rsi, rbx
0000000142cdbdec  4c3be3               cmp      r12, rbx
0000000142cdbdef  7caf                 jl       0x142cdbda0
0000000142cdbdf1  4c8b75a7             mov      r14, qword ptr [rbp - 0x59]
0000000142cdbdf5  0f2845c7             movaps   xmm0, xmmword ptr [rbp - 0x39]
0000000142cdbdf9  0f284dd7             movaps   xmm1, xmmword ptr [rbp - 0x29]
0000000142cdbdfd  488b4597             mov      rax, qword ptr [rbp - 0x69]
0000000142cdbe01  48c1e606             shl      rsi, 6
0000000142cdbe05  488d50ff             lea      rdx, [rax - 1]
0000000142cdbe09  0f29043e             movaps   xmmword ptr [rsi + rdi], xmm0
0000000142cdbe0d  0f2845e7             movaps   xmm0, xmmword ptr [rbp - 0x19]
0000000142cdbe11  0f294c3e10           movaps   xmmword ptr [rsi + rdi + 0x10], xmm1
0000000142cdbe16  0f284df7             movaps   xmm1, xmmword ptr [rbp - 9]
0000000142cdbe1a  0f29443e20           movaps   xmmword ptr [rsi + rdi + 0x20], xmm0
0000000142cdbe1f  0f294c3e30           movaps   xmmword ptr [rsi + rdi + 0x30], xmm1
0000000142cdbe24  4d85e4               test     r12, r12
0000000142cdbe27  0f8f83feffff         jg       0x142cdbcb0
0000000142cdbe2d  4c8b6d9f             mov      r13, qword ptr [rbp - 0x61]
0000000142cdbe31  4883f802             cmp      rax, 2
0000000142cdbe35  0f8cf8000000         jl       0x142cdbf33
0000000142cdbe3b  498d75c0             lea      rsi, [r13 - 0x40]
0000000142cdbe3f  90                   nop      
0000000142cdbe40  0f2806               movaps   xmm0, xmmword ptr [rsi]
0000000142cdbe43  4c8d4dc7             lea      r9, [rbp - 0x39]
0000000142cdbe47  0f284e10             movaps   xmm1, xmmword ptr [rsi + 0x10]
0000000142cdbe4b  4c8bc6               mov      r8, rsi
0000000142cdbe4e  0f2945c7             movaps   xmmword ptr [rbp - 0x39], xmm0
0000000142cdbe52  4c2bc7               sub      r8, rdi
0000000142cdbe55  0f284620             movaps   xmm0, xmmword ptr [rsi + 0x20]
0000000142cdbe59  33d2                 xor      edx, edx
0000000142cdbe5b  0f294dd7             movaps   xmmword ptr [rbp - 0x29], xmm1
0000000142cdbe5f  488bcf               mov      rcx, rdi
0000000142cdbe62  0f284e30             movaps   xmm1, xmmword ptr [rsi + 0x30]
0000000142cdbe66  488bde               mov      rbx, rsi
0000000142cdbe69  0f2945e7             movaps   xmmword ptr [rbp - 0x19], xmm0
0000000142cdbe6d  0f2807               movaps   xmm0, xmmword ptr [rdi]
0000000142cdbe70  0f2906               movaps   xmmword ptr [rsi], xmm0
0000000142cdbe73  0f294df7             movaps   xmmword ptr [rbp - 9], xmm1
0000000142cdbe77  0f284f10             movaps   xmm1, xmmword ptr [rdi + 0x10]
0000000142cdbe7b  0f294e10             movaps   xmmword ptr [rsi + 0x10], xmm1
0000000142cdbe7f  0f284720             movaps   xmm0, xmmword ptr [rdi + 0x20]
0000000142cdbe83  0f294620             movaps   xmmword ptr [rsi + 0x20], xmm0
0000000142cdbe87  0f284f30             movaps   xmm1, xmmword ptr [rdi + 0x30]
0000000142cdbe8b  49c1f806             sar      r8, 6
0000000142cdbe8f  0f294e30             movaps   xmmword ptr [rsi + 0x30], xmm1
0000000142cdbe93  4c897c2420           mov      qword ptr [rsp + 0x20], r15
0000000142cdbe98  e8e3faffff           call     0x142cdb980
0000000142cdbe9d  482bdf               sub      rbx, rdi
0000000142cdbea0  4883ee40             sub      rsi, 0x40
0000000142cdbea4  4883e3c0             and      rbx, 0xffffffffffffffc0
0000000142cdbea8  4881fb80000000       cmp      rbx, 0x80
0000000142cdbeaf  7d8f                 jge      0x142cdbe40
0000000142cdbeb1  e97d000000           jmp      0x142cdbf33
0000000142cdbeb6  498bd4               mov      rdx, r12
0000000142cdbeb9  488d4dc7             lea      rcx, [rbp - 0x39]
0000000142cdbebd  498bdc               mov      rbx, r12
0000000142cdbec0  41ffd7               call     r15
0000000142cdbec3  84c0                 test     al, al
0000000142cdbec5  743c                 je       0x142cdbf03
0000000142cdbec7  660f1f840000000000   nop      word ptr [rax + rax]
0000000142cdbed0  0f2803               movaps   xmm0, xmmword ptr [rbx]
0000000142cdbed3  488d4dc7             lea      rcx, [rbp - 0x39]
0000000142cdbed7  0f2906               movaps   xmmword ptr [rsi], xmm0
0000000142cdbeda  0f284b10             movaps   xmm1, xmmword ptr [rbx + 0x10]
0000000142cdbede  0f294e10             movaps   xmmword ptr [rsi + 0x10], xmm1
0000000142cdbee2  0f284320             movaps   xmm0, xmmword ptr [rbx + 0x20]
0000000142cdbee6  0f294620             movaps   xmmword ptr [rsi + 0x20], xmm0
0000000142cdbeea  0f284b30             movaps   xmm1, xmmword ptr [rbx + 0x30]
0000000142cdbeee  0f294e30             movaps   xmmword ptr [rsi + 0x30], xmm1
0000000142cdbef2  488bf3               mov      rsi, rbx
0000000142cdbef5  4883eb40             sub      rbx, 0x40
0000000142cdbef9  488bd3               mov      rdx, rbx
0000000142cdbefc  41ffd7               call     r15
0000000142cdbeff  84c0                 test     al, al
0000000142cdbf01  75cd                 jne      0x142cdbed0
0000000142cdbf03  0f2845c7             movaps   xmm0, xmmword ptr [rbp - 0x39]
0000000142cdbf07  0f284dd7             movaps   xmm1, xmmword ptr [rbp - 0x29]
0000000142cdbf0b  0f2906               movaps   xmmword ptr [rsi], xmm0
0000000142cdbf0e  0f2845e7             movaps   xmm0, xmmword ptr [rbp - 0x19]
0000000142cdbf12  0f294e10             movaps   xmmword ptr [rsi + 0x10], xmm1
0000000142cdbf16  0f284df7             movaps   xmm1, xmmword ptr [rbp - 9]
0000000142cdbf1a  0f294620             movaps   xmmword ptr [rsi + 0x20], xmm0
0000000142cdbf1e  0f294e30             movaps   xmmword ptr [rsi + 0x30], xmm1
0000000142cdbf22  4983c640             add      r14, 0x40
0000000142cdbf26  4983c440             add      r12, 0x40
0000000142cdbf2a  4d3bf5               cmp      r14, r13
0000000142cdbf2d  0f85cdfcffff         jne      0x142cdbc00
0000000142cdbf33  488b4d07             mov      rcx, qword ptr [rbp + 7]
0000000142cdbf37  4833cc               xor      rcx, rsp
0000000142cdbf3a  e8017e9eff           call     0x1426c3d40
0000000142cdbf3f  4881c4b8000000       add      rsp, 0xb8
0000000142cdbf46  415f                 pop      r15
0000000142cdbf48  415e                 pop      r14
0000000142cdbf4a  415d                 pop      r13
0000000142cdbf4c  415c                 pop      r12
0000000142cdbf4e  5f                   pop      rdi
0000000142cdbf4f  5e                   pop      rsi
0000000142cdbf50  5b                   pop      rbx
0000000142cdbf51  5d                   pop      rbp
0000000142cdbf52  c3                   ret      
