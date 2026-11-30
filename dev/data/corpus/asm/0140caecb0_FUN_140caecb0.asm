; 0x140caecb0..0x140caee49 linear .pdata disassembly
0000000140caecb0  48895c2410           mov      qword ptr [rsp + 0x10], rbx
0000000140caecb5  48896c2418           mov      qword ptr [rsp + 0x18], rbp
0000000140caecba  4889742420           mov      qword ptr [rsp + 0x20], rsi
0000000140caecbf  57                   push     rdi
0000000140caecc0  4883ec50             sub      rsp, 0x50
0000000140caecc4  488b9930010000       mov      rbx, qword ptr [rcx + 0x130]
0000000140caeccb  498bf0               mov      rsi, r8
0000000140caecce  48638138010000       movsxd   rax, dword ptr [rcx + 0x138]
0000000140caecd5  488bea               mov      rbp, rdx
0000000140caecd8  488d0c40             lea      rcx, [rax + rax*2]
0000000140caecdc  488d3ccb             lea      rdi, [rbx + rcx*8]
0000000140caece0  483bdf               cmp      rbx, rdi
0000000140caece3  743f                 je       0x140caed24
0000000140caece5  6666660f1f840000000000 nop      word ptr [rax + rax]
0000000140caecf0  488b03               mov      rax, qword ptr [rbx]
0000000140caecf3  488d5308             lea      rdx, [rbx + 8]
0000000140caecf7  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140caecfc  4889442430           mov      qword ptr [rsp + 0x30], rax
0000000140caed01  e8fae3c800           call     0x14193d100
0000000140caed06  4839742430           cmp      qword ptr [rsp + 0x30], rsi
0000000140caed0b  0f84d8000000         je       0x140caede9
0000000140caed11  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140caed16  e8354f8dff           call     0x140583c50
0000000140caed1b  4883c318             add      rbx, 0x18
0000000140caed1f  483bdf               cmp      rbx, rdi
0000000140caed22  75cc                 jne      0x140caecf0
0000000140caed24  4c89742460           mov      qword ptr [rsp + 0x60], r14
0000000140caed29  488d542420           lea      rdx, [rsp + 0x20]
0000000140caed2e  4533f6               xor      r14d, r14d
0000000140caed31  c744242c02000000     mov      dword ptr [rsp + 0x2c], 2
0000000140caed39  488bcd               mov      rcx, rbp
0000000140caed3c  4c89742420           mov      qword ptr [rsp + 0x20], r14
0000000140caed41  4489742428           mov      dword ptr [rsp + 0x28], r14d
0000000140caed46  e885e3c800           call     0x14193d0d0
0000000140caed4b  8b4c242c             mov      ecx, dword ptr [rsp + 0x2c]
0000000140caed4f  83e905               sub      ecx, 5
0000000140caed52  0f84aa000000         je       0x140caee02
0000000140caed58  83e906               sub      ecx, 6
0000000140caed5b  0f84a1000000         je       0x140caee02
0000000140caed61  83e901               sub      ecx, 1
0000000140caed64  7409                 je       0x140caed6f
0000000140caed66  83f901               cmp      ecx, 1
0000000140caed69  0f85bd000000         jne      0x140caee2c
0000000140caed6f  488b7c2420           mov      rdi, qword ptr [rsp + 0x20]
0000000140caed74  4885ff               test     rdi, rdi
0000000140caed77  0f84af000000         je       0x140caee2c
0000000140caed7d  f605e484480310       test     byte ptr [rip + 0x34884e4], 0x10
0000000140caed84  7457                 je       0x140caeddd
0000000140caed86  488b1f               mov      rbx, qword ptr [rdi]
0000000140caed89  4885db               test     rbx, rbx
0000000140caed8c  744b                 je       0x140caedd9
0000000140caed8e  48637708             movsxd   rsi, dword ptr [rdi + 8]
0000000140caed92  48c1e605             shl      rsi, 5
0000000140caed96  4803f3               add      rsi, rbx
0000000140caed99  483bde               cmp      rbx, rsi
0000000140caed9c  741c                 je       0x140caedba
0000000140caed9e  6690                 nop      
0000000140caeda0  488d4b10             lea      rcx, [rbx + 0x10]
0000000140caeda4  e8a74e8dff           call     0x140583c50
0000000140caeda9  488bcb               mov      rcx, rbx
0000000140caedac  e89f4e8dff           call     0x140583c50
0000000140caedb1  4883c320             add      rbx, 0x20
0000000140caedb5  483bde               cmp      rbx, rsi
0000000140caedb8  75e6                 jne      0x140caeda0
0000000140caedba  4439770c             cmp      dword ptr [rdi + 0xc], r14d
0000000140caedbe  7c19                 jl       0x140caedd9
0000000140caedc0  488b17               mov      rdx, qword ptr [rdi]
0000000140caedc3  488d0d4e2fd502       lea      rcx, [rip + 0x2d52f4e]
0000000140caedca  e8c1938cff           call     0x140578190
0000000140caedcf  81670c00000080       and      dword ptr [rdi + 0xc], 0x80000000
0000000140caedd6  4c8937               mov      qword ptr [rdi], r14
0000000140caedd9  44897708             mov      dword ptr [rdi + 8], r14d
0000000140caeddd  488bd7               mov      rdx, rdi
0000000140caede0  488d0d69844803       lea      rcx, [rip + 0x3488469]
0000000140caede7  eb3e                 jmp      0x140caee27
0000000140caede9  488d542438           lea      rdx, [rsp + 0x38]
0000000140caedee  488bcd               mov      rcx, rbp
0000000140caedf1  e80ae3c800           call     0x14193d100
0000000140caedf6  488d4c2438           lea      rcx, [rsp + 0x38]
0000000140caedfb  e8504e8dff           call     0x140583c50
0000000140caee00  eb2f                 jmp      0x140caee31
0000000140caee02  488b5c2420           mov      rbx, qword ptr [rsp + 0x20]
0000000140caee07  4885db               test     rbx, rbx
0000000140caee0a  7420                 je       0x140caee2c
0000000140caee0c  f6053584480310       test     byte ptr [rip + 0x3488435], 0x10
0000000140caee13  7408                 je       0x140caee1d
0000000140caee15  488bcb               mov      rcx, rbx
0000000140caee18  e8a340c900           call     0x141942ec0
0000000140caee1d  488bd3               mov      rdx, rbx
0000000140caee20  488d0d09844803       lea      rcx, [rip + 0x3488409]
0000000140caee27  e864c4f900           call     0x141c4b290
0000000140caee2c  4c8b742460           mov      r14, qword ptr [rsp + 0x60]
0000000140caee31  488b5c2468           mov      rbx, qword ptr [rsp + 0x68]
0000000140caee36  488bc5               mov      rax, rbp
0000000140caee39  488b6c2470           mov      rbp, qword ptr [rsp + 0x70]
0000000140caee3e  488b742478           mov      rsi, qword ptr [rsp + 0x78]
0000000140caee43  4883c450             add      rsp, 0x50
0000000140caee47  5f                   pop      rdi
0000000140caee48  c3                   ret      
