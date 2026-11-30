; 0x140cb0db0..0x140cb0eb6 linear .pdata disassembly
0000000140cb0db0  48895c2408           mov      qword ptr [rsp + 8], rbx
0000000140cb0db5  4889742410           mov      qword ptr [rsp + 0x10], rsi
0000000140cb0dba  57                   push     rdi
0000000140cb0dbb  4883ec20             sub      rsp, 0x20
0000000140cb0dbf  488d053af34502       lea      rax, [rip + 0x245f33a]
0000000140cb0dc6  488bf1               mov      rsi, rcx
0000000140cb0dc9  488901               mov      qword ptr [rcx], rax
0000000140cb0dcc  488d5a28             lea      rbx, [rdx + 0x28]
0000000140cb0dd0  8b4208               mov      eax, dword ptr [rdx + 8]
0000000140cb0dd3  894108               mov      dword ptr [rcx + 8], eax
0000000140cb0dd6  488b4210             mov      rax, qword ptr [rdx + 0x10]
0000000140cb0dda  48894110             mov      qword ptr [rcx + 0x10], rax
0000000140cb0dde  8b4218               mov      eax, dword ptr [rdx + 0x18]
0000000140cb0de1  894118               mov      dword ptr [rcx + 0x18], eax
0000000140cb0de4  8b421c               mov      eax, dword ptr [rdx + 0x1c]
0000000140cb0de7  89411c               mov      dword ptr [rcx + 0x1c], eax
0000000140cb0dea  8b4220               mov      eax, dword ptr [rdx + 0x20]
0000000140cb0ded  488bd3               mov      rdx, rbx
0000000140cb0df0  894120               mov      dword ptr [rcx + 0x20], eax
0000000140cb0df3  488d05def34502       lea      rax, [rip + 0x245f3de]
0000000140cb0dfa  488901               mov      qword ptr [rcx], rax
0000000140cb0dfd  4883c128             add      rcx, 0x28
0000000140cb0e01  e8ba000000           call     0x140cb0ec0
0000000140cb0e06  488d0533f34502       lea      rax, [rip + 0x245f333]
0000000140cb0e0d  48894628             mov      qword ptr [rsi + 0x28], rax
0000000140cb0e11  0fb68330010000       movzx    eax, byte ptr [rbx + 0x130]
0000000140cb0e18  888658010000         mov      byte ptr [rsi + 0x158], al
0000000140cb0e1e  0fb68331010000       movzx    eax, byte ptr [rbx + 0x131]
0000000140cb0e25  888659010000         mov      byte ptr [rsi + 0x159], al
0000000140cb0e2b  8b8334010000         mov      eax, dword ptr [rbx + 0x134]
0000000140cb0e31  89865c010000         mov      dword ptr [rsi + 0x15c], eax
0000000140cb0e37  8b8338010000         mov      eax, dword ptr [rbx + 0x138]
0000000140cb0e3d  898660010000         mov      dword ptr [rsi + 0x160], eax
0000000140cb0e43  8b833c010000         mov      eax, dword ptr [rbx + 0x13c]
0000000140cb0e49  898664010000         mov      dword ptr [rsi + 0x164], eax
0000000140cb0e4f  8b8340010000         mov      eax, dword ptr [rbx + 0x140]
0000000140cb0e55  898668010000         mov      dword ptr [rsi + 0x168], eax
0000000140cb0e5b  8b8344010000         mov      eax, dword ptr [rbx + 0x144]
0000000140cb0e61  89866c010000         mov      dword ptr [rsi + 0x16c], eax
0000000140cb0e67  8b8348010000         mov      eax, dword ptr [rbx + 0x148]
0000000140cb0e6d  898670010000         mov      dword ptr [rsi + 0x170], eax
0000000140cb0e73  8b834c010000         mov      eax, dword ptr [rbx + 0x14c]
0000000140cb0e79  898674010000         mov      dword ptr [rsi + 0x174], eax
0000000140cb0e7f  8b8350010000         mov      eax, dword ptr [rbx + 0x150]
0000000140cb0e85  898678010000         mov      dword ptr [rsi + 0x178], eax
0000000140cb0e8b  8b8354010000         mov      eax, dword ptr [rbx + 0x154]
0000000140cb0e91  89867c010000         mov      dword ptr [rsi + 0x17c], eax
0000000140cb0e97  8b8358010000         mov      eax, dword ptr [rbx + 0x158]
0000000140cb0e9d  488b5c2430           mov      rbx, qword ptr [rsp + 0x30]
0000000140cb0ea2  898680010000         mov      dword ptr [rsi + 0x180], eax
0000000140cb0ea8  488bc6               mov      rax, rsi
0000000140cb0eab  488b742438           mov      rsi, qword ptr [rsp + 0x38]
0000000140cb0eb0  4883c420             add      rsp, 0x20
0000000140cb0eb4  5f                   pop      rdi
0000000140cb0eb5  c3                   ret      
