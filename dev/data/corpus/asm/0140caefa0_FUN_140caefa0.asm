; 0x140caefa0..0x140caf397 linear .pdata disassembly
0000000140caefa0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caefa5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140caefaa  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140caefaf  57                   push     rdi
0000000140caefb0  4154                 push     r12
0000000140caefb2  4155                 push     r13
0000000140caefb4  4156                 push     r14
0000000140caefb6  4157                 push     r15
0000000140caefb8  4883ec20             sub      rsp, 0x20
0000000140caefbc  488bf9               mov      rdi, rcx
0000000140caefbf  4c63e2               movsxd   r12, edx
0000000140caefc2  8b490c               mov      ecx, dword ptr [rcx + 0xc]
0000000140caefc5  4c8d7708             lea      r14, [rdi + 8]
0000000140caefc9  03c9                 add      ecx, ecx
0000000140caefcb  498bf0               mov      rsi, r8
0000000140caefce  4d6306               movsxd   r8, dword ptr [r14]
0000000140caefd1  d1f9                 sar      ecx, 1
0000000140caefd3  418d5801             lea      ebx, [r8 + 1]
0000000140caefd7  3bd9                 cmp      ebx, ecx
0000000140caefd9  0f8f62020000         jg       0x140caf241
0000000140caefdf  488b17               mov      rdx, qword ptr [rdi]
0000000140caefe2  4b8d0c40             lea      rcx, [r8 + r8*2]
0000000140caefe6  4803c9               add      rcx, rcx
0000000140caefe9  453be0               cmp      r12d, r8d
0000000140caefec  0f8d06020000         jge      0x140caf1f8
0000000140caeff2  8b44cad8             mov      eax, dword ptr [rdx + rcx*8 - 0x28]
0000000140caeff6  8944ca08             mov      dword ptr [rdx + rcx*8 + 8], eax
0000000140caeffa  488b44cae0           mov      rax, qword ptr [rdx + rcx*8 - 0x20]
0000000140caefff  488944ca10           mov      qword ptr [rdx + rcx*8 + 0x10], rax
0000000140caf004  8b44cae8             mov      eax, dword ptr [rdx + rcx*8 - 0x18]
0000000140caf008  8944ca18             mov      dword ptr [rdx + rcx*8 + 0x18], eax
0000000140caf00c  8b44caec             mov      eax, dword ptr [rdx + rcx*8 - 0x14]
0000000140caf010  8944ca1c             mov      dword ptr [rdx + rcx*8 + 0x1c], eax
0000000140caf014  8b44caf0             mov      eax, dword ptr [rdx + rcx*8 - 0x10]
0000000140caf018  8944ca20             mov      dword ptr [rdx + rcx*8 + 0x20], eax
0000000140caf01c  488d05ed104602       lea      rax, [rip + 0x24610ed]
0000000140caf023  488904ca             mov      qword ptr [rdx + rcx*8], rax
0000000140caf027  488b44caf8           mov      rax, qword ptr [rdx + rcx*8 - 8]
0000000140caf02c  488944ca28           mov      qword ptr [rdx + rcx*8 + 0x28], rax
0000000140caf031  49630e               movsxd   rcx, dword ptr [r14]
0000000140caf034  8bc1                 mov      eax, ecx
0000000140caf036  412bc4               sub      eax, r12d
0000000140caf039  ffc8                 dec      eax
0000000140caf03b  488d0c49             lea      rcx, [rcx + rcx*2]
0000000140caf03f  4c63c8               movsxd   r9, eax
0000000140caf042  48c1e104             shl      rcx, 4
0000000140caf046  48030f               add      rcx, qword ptr [rdi]
0000000140caf049  4b8d0421             lea      rax, [r9 + r12]
0000000140caf04d  4c8d0440             lea      r8, [rax + rax*2]
0000000140caf051  49c1e004             shl      r8, 4
0000000140caf055  4c0307               add      r8, qword ptr [rdi]
0000000140caf058  493bc8               cmp      rcx, r8
0000000140caf05b  0f8456010000         je       0x140caf1b7
0000000140caf061  4983f904             cmp      r9, 4
0000000140caf065  0f8207010000         jb       0x140caf172
0000000140caf06b  498d51fc             lea      rdx, [r9 - 4]
0000000140caf06f  48c1ea02             shr      rdx, 2
0000000140caf073  48ffc2               inc      rdx
0000000140caf076  486bc2fc             imul     rax, rdx, -4
0000000140caf07a  4c03c8               add      r9, rax
0000000140caf07d  0f1f00               nop      dword ptr [rax]
0000000140caf080  418b40d8             mov      eax, dword ptr [r8 - 0x28]
0000000140caf084  8941d8               mov      dword ptr [rcx - 0x28], eax
0000000140caf087  498b40e0             mov      rax, qword ptr [r8 - 0x20]
0000000140caf08b  488941e0             mov      qword ptr [rcx - 0x20], rax
0000000140caf08f  418b40e8             mov      eax, dword ptr [r8 - 0x18]
0000000140caf093  8941e8               mov      dword ptr [rcx - 0x18], eax
0000000140caf096  418b40ec             mov      eax, dword ptr [r8 - 0x14]
0000000140caf09a  8941ec               mov      dword ptr [rcx - 0x14], eax
0000000140caf09d  418b40f0             mov      eax, dword ptr [r8 - 0x10]
0000000140caf0a1  8941f0               mov      dword ptr [rcx - 0x10], eax
0000000140caf0a4  498b40f8             mov      rax, qword ptr [r8 - 8]
0000000140caf0a8  488941f8             mov      qword ptr [rcx - 8], rax
0000000140caf0ac  418b40a8             mov      eax, dword ptr [r8 - 0x58]
0000000140caf0b0  8941a8               mov      dword ptr [rcx - 0x58], eax
0000000140caf0b3  498b40b0             mov      rax, qword ptr [r8 - 0x50]
0000000140caf0b7  488941b0             mov      qword ptr [rcx - 0x50], rax
0000000140caf0bb  418b40b8             mov      eax, dword ptr [r8 - 0x48]
0000000140caf0bf  8941b8               mov      dword ptr [rcx - 0x48], eax
0000000140caf0c2  418b40bc             mov      eax, dword ptr [r8 - 0x44]
0000000140caf0c6  8941bc               mov      dword ptr [rcx - 0x44], eax
0000000140caf0c9  418b40c0             mov      eax, dword ptr [r8 - 0x40]
0000000140caf0cd  8941c0               mov      dword ptr [rcx - 0x40], eax
0000000140caf0d0  498b40c8             mov      rax, qword ptr [r8 - 0x38]
0000000140caf0d4  488941c8             mov      qword ptr [rcx - 0x38], rax
0000000140caf0d8  418b8078ffffff       mov      eax, dword ptr [r8 - 0x88]
0000000140caf0df  898178ffffff         mov      dword ptr [rcx - 0x88], eax
0000000140caf0e5  498b4080             mov      rax, qword ptr [r8 - 0x80]
0000000140caf0e9  48894180             mov      qword ptr [rcx - 0x80], rax
0000000140caf0ed  418b4088             mov      eax, dword ptr [r8 - 0x78]
0000000140caf0f1  894188               mov      dword ptr [rcx - 0x78], eax
0000000140caf0f4  418b408c             mov      eax, dword ptr [r8 - 0x74]
0000000140caf0f8  89418c               mov      dword ptr [rcx - 0x74], eax
0000000140caf0fb  418b4090             mov      eax, dword ptr [r8 - 0x70]
0000000140caf0ff  894190               mov      dword ptr [rcx - 0x70], eax
0000000140caf102  498b4098             mov      rax, qword ptr [r8 - 0x68]
0000000140caf106  48894198             mov      qword ptr [rcx - 0x68], rax
0000000140caf10a  418b8048ffffff       mov      eax, dword ptr [r8 - 0xb8]
0000000140caf111  898148ffffff         mov      dword ptr [rcx - 0xb8], eax
0000000140caf117  498b8050ffffff       mov      rax, qword ptr [r8 - 0xb0]
0000000140caf11e  48898150ffffff       mov      qword ptr [rcx - 0xb0], rax
0000000140caf125  418b8058ffffff       mov      eax, dword ptr [r8 - 0xa8]
0000000140caf12c  898158ffffff         mov      dword ptr [rcx - 0xa8], eax
0000000140caf132  418b805cffffff       mov      eax, dword ptr [r8 - 0xa4]
0000000140caf139  89815cffffff         mov      dword ptr [rcx - 0xa4], eax
0000000140caf13f  418b8060ffffff       mov      eax, dword ptr [r8 - 0xa0]
0000000140caf146  898160ffffff         mov      dword ptr [rcx - 0xa0], eax
0000000140caf14c  498b8068ffffff       mov      rax, qword ptr [r8 - 0x98]
0000000140caf153  4981e8c0000000       sub      r8, 0xc0
0000000140caf15a  48898168ffffff       mov      qword ptr [rcx - 0x98], rax
0000000140caf161  4881e9c0000000       sub      rcx, 0xc0
0000000140caf168  4883ea01             sub      rdx, 1
0000000140caf16c  0f850effffff         jne      0x140caf080
0000000140caf172  4d85c9               test     r9, r9
0000000140caf175  7440                 je       0x140caf1b7
0000000140caf177  4983c010             add      r8, 0x10
0000000140caf17b  4883c110             add      rcx, 0x10
0000000140caf17f  418b40c8             mov      eax, dword ptr [r8 - 0x38]
0000000140caf183  4d8d40d0             lea      r8, [r8 - 0x30]
0000000140caf187  8941c8               mov      dword ptr [rcx - 0x38], eax
0000000140caf18a  488d49d0             lea      rcx, [rcx - 0x30]
0000000140caf18e  498b00               mov      rax, qword ptr [r8]
0000000140caf191  488901               mov      qword ptr [rcx], rax
0000000140caf194  418b4008             mov      eax, dword ptr [r8 + 8]
0000000140caf198  894108               mov      dword ptr [rcx + 8], eax
0000000140caf19b  418b400c             mov      eax, dword ptr [r8 + 0xc]
0000000140caf19f  89410c               mov      dword ptr [rcx + 0xc], eax
0000000140caf1a2  418b4010             mov      eax, dword ptr [r8 + 0x10]
0000000140caf1a6  894110               mov      dword ptr [rcx + 0x10], eax
0000000140caf1a9  498b4018             mov      rax, qword ptr [r8 + 0x18]
0000000140caf1ad  48894118             mov      qword ptr [rcx + 0x18], rax
0000000140caf1b1  4983e901             sub      r9, 1
0000000140caf1b5  75c8                 jne      0x140caf17f
0000000140caf1b7  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140caf1ba  4b8d1464             lea      rdx, [r12 + r12*2]
0000000140caf1be  488b0f               mov      rcx, qword ptr [rdi]
0000000140caf1c1  4c8d7708             lea      r14, [rdi + 8]
0000000140caf1c5  4803d2               add      rdx, rdx
0000000140caf1c8  8944d108             mov      dword ptr [rcx + rdx*8 + 8], eax
0000000140caf1cc  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caf1d0  488944d110           mov      qword ptr [rcx + rdx*8 + 0x10], rax
0000000140caf1d5  8b4618               mov      eax, dword ptr [rsi + 0x18]
0000000140caf1d8  8944d118             mov      dword ptr [rcx + rdx*8 + 0x18], eax
0000000140caf1dc  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140caf1df  8944d11c             mov      dword ptr [rcx + rdx*8 + 0x1c], eax
0000000140caf1e3  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caf1e6  8944d120             mov      dword ptr [rcx + rdx*8 + 0x20], eax
0000000140caf1ea  488b4628             mov      rax, qword ptr [rsi + 0x28]
0000000140caf1ee  488944d128           mov      qword ptr [rcx + rdx*8 + 0x28], rax
0000000140caf1f3  e97d010000           jmp      0x140caf375
0000000140caf1f8  488d05010f4602       lea      rax, [rip + 0x2460f01]
0000000140caf1ff  488904ca             mov      qword ptr [rdx + rcx*8], rax
0000000140caf203  8b4608               mov      eax, dword ptr [rsi + 8]
0000000140caf206  8944ca08             mov      dword ptr [rdx + rcx*8 + 8], eax
0000000140caf20a  488b4610             mov      rax, qword ptr [rsi + 0x10]
0000000140caf20e  488944ca10           mov      qword ptr [rdx + rcx*8 + 0x10], rax
0000000140caf213  8b4618               mov      eax, dword ptr [rsi + 0x18]
0000000140caf216  8944ca18             mov      dword ptr [rdx + rcx*8 + 0x18], eax
0000000140caf21a  8b461c               mov      eax, dword ptr [rsi + 0x1c]
0000000140caf21d  8944ca1c             mov      dword ptr [rdx + rcx*8 + 0x1c], eax
0000000140caf221  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caf224  8944ca20             mov      dword ptr [rdx + rcx*8 + 0x20], eax
0000000140caf228  488d05e10e4602       lea      rax, [rip + 0x2460ee1]
0000000140caf22f  488904ca             mov      qword ptr [rdx + rcx*8], rax
0000000140caf233  488b4628             mov      rax, qword ptr [rsi + 0x28]
0000000140caf237  488944ca28           mov      qword ptr [rdx + rcx*8 + 0x28], rax
0000000140caf23c  e934010000           jmp      0x140caf375
0000000140caf241  85c9                 test     ecx, ecx
0000000140caf243  740d                 je       0x140caf252
0000000140caf245  8bc1                 mov      eax, ecx
0000000140caf247  d1f8                 sar      eax, 1
0000000140caf249  03c8                 add      ecx, eax
0000000140caf24b  3bcb                 cmp      ecx, ebx
0000000140caf24d  0f4ccb               cmovl    ecx, ebx
0000000140caf250  8bd9                 mov      ebx, ecx
0000000140caf252  8d145b               lea      edx, [rbx + rbx*2]
0000000140caf255  41b801000000         mov      r8d, 1
0000000140caf25b  c1e204               shl      edx, 4
0000000140caf25e  488d0db32ad502       lea      rcx, [rip + 0x2d52ab3]
0000000140caf265  e82642f700           call     0x141c23490
0000000140caf26a  4533ff               xor      r15d, r15d
0000000140caf26d  4c8d7708             lea      r14, [rdi + 8]
0000000140caf271  4885c0               test     rax, rax
0000000140caf274  418bef               mov      ebp, r15d
0000000140caf277  4d8bee               mov      r13, r14
0000000140caf27a  0f45eb               cmovne   ebp, ebx
0000000140caf27d  751a                 jne      0x140caf299
0000000140caf27f  448b7f0c             mov      r15d, dword ptr [rdi + 0xc]
0000000140caf283  488b07               mov      rax, qword ptr [rdi]
0000000140caf286  438d2c3f             lea      ebp, [r15 + r15]
0000000140caf28a  41c1ef1f             shr      r15d, 0x1f
0000000140caf28e  d1fd                 sar      ebp, 1
0000000140caf290  4885c0               test     rax, rax
0000000140caf293  0f84e1000000         je       0x140caf37a
0000000140caf299  488b17               mov      rdx, qword ptr [rdi]
0000000140caf29c  4d8bc4               mov      r8, r12
0000000140caf29f  488bc8               mov      rcx, rax
0000000140caf2a2  e859100000           call     0x140cb0300
0000000140caf2a7  4c8bd0               mov      r10, rax
0000000140caf2aa  4889442450           mov      qword ptr [rsp + 0x50], rax
0000000140caf2af  488d054a0e4602       lea      rax, [rip + 0x2460e4a]
0000000140caf2b6  4f8d0c64             lea      r9, [r12 + r12*2]
0000000140caf2ba  49c1e104             shl      r9, 4
0000000140caf2be  4b890411             mov      qword ptr [r9 + r10], rax
0000000140caf2c2  8b4e08               mov      ecx, dword ptr [rsi + 8]
0000000140caf2c5  43894c1108           mov      dword ptr [r9 + r10 + 8], ecx
0000000140caf2ca  488b4e10             mov      rcx, qword ptr [rsi + 0x10]
0000000140caf2ce  4b894c1110           mov      qword ptr [r9 + r10 + 0x10], rcx
0000000140caf2d3  8b4e18               mov      ecx, dword ptr [rsi + 0x18]
0000000140caf2d6  43894c1118           mov      dword ptr [r9 + r10 + 0x18], ecx
0000000140caf2db  8b4e1c               mov      ecx, dword ptr [rsi + 0x1c]
0000000140caf2de  43894c111c           mov      dword ptr [r9 + r10 + 0x1c], ecx
0000000140caf2e3  498d4930             lea      rcx, [r9 + 0x30]
0000000140caf2e7  8b4620               mov      eax, dword ptr [rsi + 0x20]
0000000140caf2ea  4903ca               add      rcx, r10
0000000140caf2ed  4389441120           mov      dword ptr [r9 + r10 + 0x20], eax
0000000140caf2f2  488d05170e4602       lea      rax, [rip + 0x2460e17]
0000000140caf2f9  4b890411             mov      qword ptr [r9 + r10], rax
0000000140caf2fd  488b4628             mov      rax, qword ptr [rsi + 0x28]
0000000140caf301  4b89441128           mov      qword ptr [r9 + r10 + 0x28], rax
0000000140caf306  418b4500             mov      eax, dword ptr [r13]
0000000140caf30a  488b17               mov      rdx, qword ptr [rdi]
0000000140caf30d  412bc4               sub      eax, r12d
0000000140caf310  4c63c0               movsxd   r8, eax
0000000140caf313  4903d1               add      rdx, r9
0000000140caf316  e8e50f0000           call     0x140cb0300
0000000140caf31b  488b1f               mov      rbx, qword ptr [rdi]
0000000140caf31e  49634500             movsxd   rax, dword ptr [r13]
0000000140caf322  488d3440             lea      rsi, [rax + rax*2]
0000000140caf326  48c1e604             shl      rsi, 4
0000000140caf32a  4803f3               add      rsi, rbx
0000000140caf32d  483bde               cmp      rbx, rsi
0000000140caf330  7417                 je       0x140caf349
0000000140caf332  488b03               mov      rax, qword ptr [rbx]
0000000140caf335  33d2                 xor      edx, edx
0000000140caf337  488bcb               mov      rcx, rbx
0000000140caf33a  ff10                 call     qword ptr [rax]
0000000140caf33c  4883c330             add      rbx, 0x30
0000000140caf340  483bde               cmp      rbx, rsi
0000000140caf343  75ed                 jne      0x140caf332
0000000140caf345  4c8d7708             lea      r14, [rdi + 8]
0000000140caf349  837f0c00             cmp      dword ptr [rdi + 0xc], 0
0000000140caf34d  7c0f                 jl       0x140caf35e
0000000140caf34f  488b17               mov      rdx, qword ptr [rdi]
0000000140caf352  488d0dbf29d502       lea      rcx, [rip + 0x2d529bf]
0000000140caf359  e8328e8cff           call     0x140578190
0000000140caf35e  488b442450           mov      rax, qword ptr [rsp + 0x50]
0000000140caf363  0fbaf51f             btr      ebp, 0x1f
0000000140caf367  41c1e71f             shl      r15d, 0x1f
0000000140caf36b  440bfd               or       r15d, ebp
0000000140caf36e  488907               mov      qword ptr [rdi], rax
0000000140caf371  44897f0c             mov      dword ptr [rdi + 0xc], r15d
0000000140caf375  41ff06               inc      dword ptr [r14]
0000000140caf378  b001                 mov      al, 1
0000000140caf37a  488b5c2458           mov      rbx, qword ptr [rsp + 0x58]
0000000140caf37f  488b6c2460           mov      rbp, qword ptr [rsp + 0x60]
0000000140caf384  488b742468           mov      rsi, qword ptr [rsp + 0x68]
0000000140caf389  4883c420             add      rsp, 0x20
0000000140caf38d  415f                 pop      r15
0000000140caf38f  415e                 pop      r14
0000000140caf391  415d                 pop      r13
0000000140caf393  415c                 pop      r12
0000000140caf395  5f                   pop      rdi
0000000140caf396  c3                   ret      
