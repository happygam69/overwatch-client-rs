; 0x142cf3080..0x142cf3148 linear .pdata disassembly
0000000142cf3080  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000142cf3085  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000142cf308a  57                   push     rdi
0000000142cf308b  4883ec30             sub      rsp, 0x30
0000000142cf308f  488bf9               mov      rdi, rcx
0000000142cf3092  48c7410880000000     mov      qword ptr [rcx + 8], 0x80
0000000142cf309a  33f6                 xor      esi, esi
0000000142cf309c  488931               mov      qword ptr [rcx], rsi
0000000142cf309f  33c9                 xor      ecx, ecx
0000000142cf30a1  e85aaefbff           call     0x142cadf00
0000000142cf30a6  8b4f08               mov      ecx, dword ptr [rdi + 8]
0000000142cf30a9  488d1d50792800       lea      rbx, [rip + 0x287950]
0000000142cf30b0  c1e102               shl      ecx, 2
0000000142cf30b3  4533c9               xor      r9d, r9d
0000000142cf30b6  4c8bc3               mov      r8, rbx
0000000142cf30b9  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cf30be  ba10000000           mov      edx, 0x10
0000000142cf30c3  e818aefbff           call     0x142cadee0
0000000142cf30c8  488907               mov      qword ptr [rdi], rax
0000000142cf30cb  8bce                 mov      ecx, esi
0000000142cf30cd  48897710             mov      qword ptr [rdi + 0x10], rsi
0000000142cf30d1  48c7471880000000     mov      qword ptr [rdi + 0x18], 0x80
0000000142cf30d9  e822aefbff           call     0x142cadf00
0000000142cf30de  8b4f18               mov      ecx, dword ptr [rdi + 0x18]
0000000142cf30e1  4533c9               xor      r9d, r9d
0000000142cf30e4  c1e103               shl      ecx, 3
0000000142cf30e7  4c8bc3               mov      r8, rbx
0000000142cf30ea  ba10000000           mov      edx, 0x10
0000000142cf30ef  48895c2420           mov      qword ptr [rsp + 0x20], rbx
0000000142cf30f4  e8e7adfbff           call     0x142cadee0
0000000142cf30f9  48894710             mov      qword ptr [rdi + 0x10], rax
0000000142cf30fd  488d8f80000000       lea      rcx, [rdi + 0x80]
0000000142cf3104  c74720ffffffff       mov      dword ptr [rdi + 0x20], 0xffffffff
0000000142cf310b  48897724             mov      qword ptr [rdi + 0x24], rsi
0000000142cf310f  e8ec85fcff           call     0x142cbb700
0000000142cf3114  488d4f58             lea      rcx, [rdi + 0x58]
0000000142cf3118  e8e385fcff           call     0x142cbb700
0000000142cf311d  488d4f30             lea      rcx, [rdi + 0x30]
0000000142cf3121  e8da85fcff           call     0x142cbb700
0000000142cf3126  488d8fa8000000       lea      rcx, [rdi + 0xa8]
0000000142cf312d  e8ce85fcff           call     0x142cbb700
0000000142cf3132  488b5c2440           mov      rbx, qword ptr [rsp + 0x40]
0000000142cf3137  89b7d0000000         mov      dword ptr [rdi + 0xd0], esi
0000000142cf313d  488b742448           mov      rsi, qword ptr [rsp + 0x48]
0000000142cf3142  4883c430             add      rsp, 0x30
0000000142cf3146  5f                   pop      rdi
0000000142cf3147  c3                   ret      
