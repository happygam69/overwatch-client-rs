; 0x1406895d0..0x1406896db linear .pdata disassembly
00000001406895d0  48895c2408           mov      qword ptr [rsp + 8], rbx
00000001406895d5  4889742410           mov      qword ptr [rsp + 0x10], rsi
00000001406895da  57                   push     rdi
00000001406895db  4883ec20             sub      rsp, 0x20
00000001406895df  488bd9               mov      rbx, rcx
00000001406895e2  8bfa                 mov      edi, edx
00000001406895e4  4881c1d0170000       add      rcx, 0x17d0
00000001406895eb  e8d0feffff           call     0x1406894c0
00000001406895f0  488d8b00170000       lea      rcx, [rbx + 0x1700]
00000001406895f7  e8c4feffff           call     0x1406894c0
00000001406895fc  33f6                 xor      esi, esi
00000001406895fe  488d056bf68f02       lea      rax, [rip + 0x28ff66b]
0000000140689605  48898360160000       mov      qword ptr [rbx + 0x1660], rax
000000014068960c  89b340160000         mov      dword ptr [rbx + 0x1640], esi
0000000140689612  488b9398130000       mov      rdx, qword ptr [rbx + 0x1398]
0000000140689619  4885d2               test     rdx, rdx
000000014068961c  7425                 je       0x140689643
000000014068961e  39b3a4130000         cmp      dword ptr [rbx + 0x13a4], esi
0000000140689624  7c1d                 jl       0x140689643
0000000140689626  488d0deb863703       lea      rcx, [rip + 0x33786eb]
000000014068962d  e85eebeeff           call     0x140578190
0000000140689632  81a3a413000000000080 and      dword ptr [rbx + 0x13a4], 0x80000000
000000014068963c  4889b398130000       mov      qword ptr [rbx + 0x1398], rsi
0000000140689643  89b3a0130000         mov      dword ptr [rbx + 0x13a0], esi
0000000140689649  488b93b0120000       mov      rdx, qword ptr [rbx + 0x12b0]
0000000140689650  4885d2               test     rdx, rdx
0000000140689653  7425                 je       0x14068967a
0000000140689655  39b3bc120000         cmp      dword ptr [rbx + 0x12bc], esi
000000014068965b  7c1d                 jl       0x14068967a
000000014068965d  488d0db4863703       lea      rcx, [rip + 0x33786b4]
0000000140689664  e827ebeeff           call     0x140578190
0000000140689669  81a3bc12000000000080 and      dword ptr [rbx + 0x12bc], 0x80000000
0000000140689673  4889b3b0120000       mov      qword ptr [rbx + 0x12b0], rsi
000000014068967a  488d8bf00d0000       lea      rcx, [rbx + 0xdf0]
0000000140689681  89b3b8120000         mov      dword ptr [rbx + 0x12b8], esi
0000000140689687  e8e4e86500           call     0x140ce7f70
000000014068968c  488d8b70090000       lea      rcx, [rbx + 0x970]
0000000140689693  e8c8feffff           call     0x140689560
0000000140689698  488d8bf0040000       lea      rcx, [rbx + 0x4f0]
000000014068969f  e8bcfeffff           call     0x140689560
00000001406896a4  488d4b70             lea      rcx, [rbx + 0x70]
00000001406896a8  e8b3feffff           call     0x140689560
00000001406896ad  488bcb               mov      rcx, rbx
00000001406896b0  e87be4ebff           call     0x140547b30
00000001406896b5  40f6c701             test     dil, 1
00000001406896b9  740d                 je       0x1406896c8
00000001406896bb  baa0180000           mov      edx, 0x18a0
00000001406896c0  488bcb               mov      rcx, rbx
00000001406896c3  e8c8685201           call     0x141baff90
00000001406896c8  488b742438           mov      rsi, qword ptr [rsp + 0x38]
00000001406896cd  488bc3               mov      rax, rbx
00000001406896d0  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
00000001406896d5  4883c420             add      rsp, 0x20
00000001406896d9  5f                   pop      rdi
00000001406896da  c3                   ret      
