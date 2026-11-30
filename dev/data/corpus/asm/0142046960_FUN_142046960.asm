; 0x142046960..0x142046acf linear .pdata disassembly
0000000142046960  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142046965  4889742410           mov      qword ptr [rsp + 0x10], rsi
000000014204696a  57                   push     rdi
000000014204696b  4883ec20             sub      rsp, 0x20
000000014204696f  33f6                 xor      esi, esi
0000000142046971  c7411401000000       mov      dword ptr [rcx + 0x14], 1
0000000142046978  48b8cad5453d1d1a3eca movabs   rax, 0xca3e1a1d3d45d5ca
0000000142046982  c7818000000000000000 mov      dword ptr [rcx + 0x80], 0
000000014204698c  48894108             mov      qword ptr [rcx + 8], rax
0000000142046990  488bf9               mov      rdi, rcx
0000000142046993  488d05664e3201       lea      rax, [rip + 0x1324e66]
000000014204699a  4889b1b8000000       mov      qword ptr [rcx + 0xb8], rsi
00000001420469a1  488901               mov      qword ptr [rcx], rax
00000001420469a4  ba04000000           mov      edx, 4
00000001420469a9  488d05904e3201       lea      rax, [rip + 0x1324e90]
00000001420469b0  4889b1c0000000       mov      qword ptr [rcx + 0xc0], rsi
00000001420469b7  48894120             mov      qword ptr [rcx + 0x20], rax
00000001420469bb  4889b1c8000000       mov      qword ptr [rcx + 0xc8], rsi
00000001420469c2  4889b1d0000000       mov      qword ptr [rcx + 0xd0], rsi
00000001420469c9  4889b120010000       mov      qword ptr [rcx + 0x120], rsi
00000001420469d0  4889b128010000       mov      qword ptr [rcx + 0x128], rsi
00000001420469d7  4881c130010000       add      rcx, 0x130
00000001420469de  e84dcabdff           call     0x141c23430
00000001420469e3  ba01000000           mov      edx, 1
00000001420469e8  48897770             mov      qword ptr [rdi + 0x70], rsi
00000001420469ec  488d4f28             lea      rcx, [rdi + 0x28]
00000001420469f0  e83bcabdff           call     0x141c23430
00000001420469f5  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001420469fa  488bc7               mov      rax, rdi
00000001420469fd  48897730             mov      qword ptr [rdi + 0x30], rsi
0000000142046a01  48897738             mov      qword ptr [rdi + 0x38], rsi
0000000142046a05  48897740             mov      qword ptr [rdi + 0x40], rsi
0000000142046a09  4889b7e8000000       mov      qword ptr [rdi + 0xe8], rsi
0000000142046a10  4889b790000000       mov      qword ptr [rdi + 0x90], rsi
0000000142046a17  4889b798000000       mov      qword ptr [rdi + 0x98], rsi
0000000142046a1e  4889b7a0000000       mov      qword ptr [rdi + 0xa0], rsi
0000000142046a25  4889b7a8000000       mov      qword ptr [rdi + 0xa8], rsi
0000000142046a2c  4889b7b0000000       mov      qword ptr [rdi + 0xb0], rsi
0000000142046a33  89776c               mov      dword ptr [rdi + 0x6c], esi
0000000142046a36  4889b7d8000000       mov      qword ptr [rdi + 0xd8], rsi
0000000142046a3d  4889b7e0000000       mov      qword ptr [rdi + 0xe0], rsi
0000000142046a44  4889b784000000       mov      qword ptr [rdi + 0x84], rsi
0000000142046a4b  40887778             mov      byte ptr [rdi + 0x78], sil
0000000142046a4f  4889b710010000       mov      qword ptr [rdi + 0x110], rsi
0000000142046a56  89b718010000         mov      dword ptr [rdi + 0x118], esi
0000000142046a5c  66c747280101         mov      word ptr [rdi + 0x28], 0x101
0000000142046a62  c7873801000001000000 mov      dword ptr [rdi + 0x138], 1
0000000142046a6c  c74750ffff7f7f       mov      dword ptr [rdi + 0x50], 0x7f7fffff
0000000142046a73  c74754ffff7f7f       mov      dword ptr [rdi + 0x54], 0x7f7fffff
0000000142046a7a  48c74758ffff7f7f     mov      qword ptr [rdi + 0x58], 0x7f7fffff
0000000142046a82  c74760ffff7fff       mov      dword ptr [rdi + 0x60], 0xff7fffff
0000000142046a89  c74764ffff7fff       mov      dword ptr [rdi + 0x64], 0xff7fffff
0000000142046a90  c74768ffff7fff       mov      dword ptr [rdi + 0x68], 0xff7fffff
0000000142046a97  c7477c01000000       mov      dword ptr [rdi + 0x7c], 1
0000000142046a9e  c78780000000ffffffff mov      dword ptr [rdi + 0x80], 0xffffffff
0000000142046aa8  0f2805b1622401       movaps   xmm0, xmmword ptr [rip + 0x12462b1]
0000000142046aaf  4889b7f0000000       mov      qword ptr [rdi + 0xf0], rsi
0000000142046ab6  4889b7f8000000       mov      qword ptr [rdi + 0xf8], rsi
0000000142046abd  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000142046ac2  0f118700010000       movups   xmmword ptr [rdi + 0x100], xmm0
0000000142046ac9  4883c420             add      rsp, 0x20
0000000142046acd  5f                   pop      rdi
0000000142046ace  c3                   ret      
