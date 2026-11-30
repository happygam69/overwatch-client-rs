; 0x142cffdb0..0x142cfffc5 linear .pdata disassembly
0000000142cffdb0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cffdb5  57                   push     rdi
0000000142cffdb6  4883ec20             sub      rsp, 0x20
0000000142cffdba  488bd9               mov      rbx, rcx
0000000142cffdbd  33ff                 xor      edi, edi
0000000142cffdbf  488b09               mov      rcx, qword ptr [rcx]
0000000142cffdc2  4885c9               test     rcx, rcx
0000000142cffdc5  7408                 je       0x142cffdcf
0000000142cffdc7  e834e1faff           call     0x142cadf00
0000000142cffdcc  48893b               mov      qword ptr [rbx], rdi
0000000142cffdcf  48897b08             mov      qword ptr [rbx + 8], rdi
0000000142cffdd3  488d8358040000       lea      rax, [rbx + 0x458]
0000000142cffdda  897b10               mov      dword ptr [rbx + 0x10], edi
0000000142cffddd  b908000000           mov      ecx, 8
0000000142cffde2  48897b18             mov      qword ptr [rbx + 0x18], rdi
0000000142cffde6  48897b20             mov      qword ptr [rbx + 0x20], rdi
0000000142cffdea  897b28               mov      dword ptr [rbx + 0x28], edi
0000000142cffded  48897b30             mov      qword ptr [rbx + 0x30], rdi
0000000142cffdf1  48897b38             mov      qword ptr [rbx + 0x38], rdi
0000000142cffdf5  897b40               mov      dword ptr [rbx + 0x40], edi
0000000142cffdf8  48897b48             mov      qword ptr [rbx + 0x48], rdi
0000000142cffdfc  0f1f4000             nop      dword ptr [rax]
0000000142cffe00  4889b8f8fbffff       mov      qword ptr [rax - 0x408], rdi
0000000142cffe07  488938               mov      qword ptr [rax], rdi
0000000142cffe0a  4889b800040000       mov      qword ptr [rax + 0x400], rdi
0000000142cffe11  4889b800fcffff       mov      qword ptr [rax - 0x400], rdi
0000000142cffe18  48897808             mov      qword ptr [rax + 8], rdi
0000000142cffe1c  4889b808040000       mov      qword ptr [rax + 0x408], rdi
0000000142cffe23  4889b808fcffff       mov      qword ptr [rax - 0x3f8], rdi
0000000142cffe2a  48897810             mov      qword ptr [rax + 0x10], rdi
0000000142cffe2e  4889b810040000       mov      qword ptr [rax + 0x410], rdi
0000000142cffe35  4889b810fcffff       mov      qword ptr [rax - 0x3f0], rdi
0000000142cffe3c  48897818             mov      qword ptr [rax + 0x18], rdi
0000000142cffe40  4889b818040000       mov      qword ptr [rax + 0x418], rdi
0000000142cffe47  4889b818fcffff       mov      qword ptr [rax - 0x3e8], rdi
0000000142cffe4e  48897820             mov      qword ptr [rax + 0x20], rdi
0000000142cffe52  4889b820040000       mov      qword ptr [rax + 0x420], rdi
0000000142cffe59  4889b820fcffff       mov      qword ptr [rax - 0x3e0], rdi
0000000142cffe60  48897828             mov      qword ptr [rax + 0x28], rdi
0000000142cffe64  4889b828040000       mov      qword ptr [rax + 0x428], rdi
0000000142cffe6b  4889b828fcffff       mov      qword ptr [rax - 0x3d8], rdi
0000000142cffe72  48897830             mov      qword ptr [rax + 0x30], rdi
0000000142cffe76  4889b830040000       mov      qword ptr [rax + 0x430], rdi
0000000142cffe7d  4889b830fcffff       mov      qword ptr [rax - 0x3d0], rdi
0000000142cffe84  48897838             mov      qword ptr [rax + 0x38], rdi
0000000142cffe88  4889b838040000       mov      qword ptr [rax + 0x438], rdi
0000000142cffe8f  4889b838fcffff       mov      qword ptr [rax - 0x3c8], rdi
0000000142cffe96  48897840             mov      qword ptr [rax + 0x40], rdi
0000000142cffe9a  4889b840040000       mov      qword ptr [rax + 0x440], rdi
0000000142cffea1  4889b840fcffff       mov      qword ptr [rax - 0x3c0], rdi
0000000142cffea8  48897848             mov      qword ptr [rax + 0x48], rdi
0000000142cffeac  4889b848040000       mov      qword ptr [rax + 0x448], rdi
0000000142cffeb3  4889b848fcffff       mov      qword ptr [rax - 0x3b8], rdi
0000000142cffeba  48897850             mov      qword ptr [rax + 0x50], rdi
0000000142cffebe  4889b850040000       mov      qword ptr [rax + 0x450], rdi
0000000142cffec5  4889b850fcffff       mov      qword ptr [rax - 0x3b0], rdi
0000000142cffecc  48897858             mov      qword ptr [rax + 0x58], rdi
0000000142cffed0  4889b858040000       mov      qword ptr [rax + 0x458], rdi
0000000142cffed7  4889b858fcffff       mov      qword ptr [rax - 0x3a8], rdi
0000000142cffede  48897860             mov      qword ptr [rax + 0x60], rdi
0000000142cffee2  4889b860040000       mov      qword ptr [rax + 0x460], rdi
0000000142cffee9  4889b860fcffff       mov      qword ptr [rax - 0x3a0], rdi
0000000142cffef0  48897868             mov      qword ptr [rax + 0x68], rdi
0000000142cffef4  4889b868040000       mov      qword ptr [rax + 0x468], rdi
0000000142cffefb  4889b868fcffff       mov      qword ptr [rax - 0x398], rdi
0000000142cfff02  48897870             mov      qword ptr [rax + 0x70], rdi
0000000142cfff06  4889b870040000       mov      qword ptr [rax + 0x470], rdi
0000000142cfff0d  4889b870fcffff       mov      qword ptr [rax - 0x390], rdi
0000000142cfff14  48897878             mov      qword ptr [rax + 0x78], rdi
0000000142cfff18  4889b878040000       mov      qword ptr [rax + 0x478], rdi
0000000142cfff1f  488d8080000000       lea      rax, [rax + 0x80]
0000000142cfff26  4883e901             sub      rcx, 1
0000000142cfff2a  0f85d0feffff         jne      0x142cffe00
0000000142cfff30  488b8b780c0000       mov      rcx, qword ptr [rbx + 0xc78]
0000000142cfff37  89bb50040000         mov      dword ptr [rbx + 0x450], edi
0000000142cfff3d  89bb580c0000         mov      dword ptr [rbx + 0xc58], edi
0000000142cfff43  4889bb600c0000       mov      qword ptr [rbx + 0xc60], rdi
0000000142cfff4a  4889bb680c0000       mov      qword ptr [rbx + 0xc68], rdi
0000000142cfff51  4889bb700c0000       mov      qword ptr [rbx + 0xc70], rdi
0000000142cfff58  4889bba40c0000       mov      qword ptr [rbx + 0xca4], rdi
0000000142cfff5f  0f28059a4a2800       movaps   xmm0, xmmword ptr [rip + 0x284a9a]
0000000142cfff66  0f1183800c0000       movups   xmmword ptr [rbx + 0xc80], xmm0
0000000142cfff6d  4889bbac0c0000       mov      qword ptr [rbx + 0xcac], rdi
0000000142cfff74  4889bbb80c0000       mov      qword ptr [rbx + 0xcb8], rdi
0000000142cfff7b  4889bbc00c0000       mov      qword ptr [rbx + 0xcc0], rdi
0000000142cfff82  0f2805774a2800       movaps   xmm0, xmmword ptr [rip + 0x284a77]
0000000142cfff89  0f1183900c0000       movups   xmmword ptr [rbx + 0xc90], xmm0
0000000142cfff90  c783a00c0000ffffffff mov      dword ptr [rbx + 0xca0], 0xffffffff
0000000142cfff9a  4885c9               test     rcx, rcx
0000000142cfff9d  741b                 je       0x142cfffba
0000000142cfff9f  488b09               mov      rcx, qword ptr [rcx]
0000000142cfffa2  e859dffaff           call     0x142cadf00
0000000142cfffa7  488b8b780c0000       mov      rcx, qword ptr [rbx + 0xc78]
0000000142cfffae  e84ddffaff           call     0x142cadf00
0000000142cfffb3  4889bb780c0000       mov      qword ptr [rbx + 0xc78], rdi
0000000142cfffba  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000142cfffbf  4883c420             add      rsp, 0x20
0000000142cfffc3  5f                   pop      rdi
0000000142cfffc4  c3                   ret      
