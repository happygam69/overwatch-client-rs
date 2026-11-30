; 0x1426c3d60..0x1426c3e16 linear .pdata disassembly
00000001426c3d60  4053                 push     rbx
00000001426c3d62  4883ec20             sub      rsp, 0x20
00000001426c3d66  b902000000           mov      ecx, 2
00000001426c3d6b  e890ce0200           call     0x1426f0c00
00000001426c3d70  e8970e0000           call     0x1426c4c0c
00000001426c3d75  8bc8                 mov      ecx, eax
00000001426c3d77  e834d00200           call     0x1426f0db0
00000001426c3d7c  e87f4fe8fd           call     0x140548d00
00000001426c3d81  8bd8                 mov      ebx, eax
00000001426c3d83  e89cea0200           call     0x1426f2824
00000001426c3d88  b901000000           mov      ecx, 1
00000001426c3d8d  8918                 mov      dword ptr [rax], ebx
00000001426c3d8f  e804fcffff           call     0x1426c3998
00000001426c3d94  84c0                 test     al, al
00000001426c3d96  7473                 je       0x1426c3e0b
00000001426c3d98  e8bf0e0000           call     0x1426c4c5c
00000001426c3d9d  488d0df40e0000       lea      rcx, [rip + 0xef4]
00000001426c3da4  e89ffdffff           call     0x1426c3b48
00000001426c3da9  e8b2c8e8fd           call     0x140550660
00000001426c3dae  8bc8                 mov      ecx, eax
00000001426c3db0  e89fc10200           call     0x1426eff54
00000001426c3db5  85c0                 test     eax, eax
00000001426c3db7  7552                 jne      0x1426c3e0b
00000001426c3db9  e8560e0000           call     0x1426c4c14
00000001426c3dbe  e87d0e0000           call     0x1426c4c40
00000001426c3dc3  85c0                 test     eax, eax
00000001426c3dc5  740c                 je       0x1426c3dd3
00000001426c3dc7  488d0d324fe8fd       lea      rcx, [rip - 0x217b0ce]
00000001426c3dce  e88dce0200           call     0x1426f0c60
00000001426c3dd3  e84866e7fd           call     0x14053a420
00000001426c3dd8  e84366e7fd           call     0x14053a420
00000001426c3ddd  e81e4fe8fd           call     0x140548d00
00000001426c3de2  8bc8                 mov      ecx, eax
00000001426c3de4  e893d60200           call     0x1426f147c
00000001426c3de9  e88262e7fd           call     0x14053a070
00000001426c3dee  84c0                 test     al, al
00000001426c3df0  7405                 je       0x1426c3df7
00000001426c3df2  e885c80200           call     0x1426f067c
00000001426c3df7  e8044fe8fd           call     0x140548d00
00000001426c3dfc  e8afc0f8fd           call     0x14064feb0
00000001426c3e01  85c0                 test     eax, eax
00000001426c3e03  7506                 jne      0x1426c3e0b
00000001426c3e05  4883c420             add      rsp, 0x20
00000001426c3e09  5b                   pop      rbx
00000001426c3e0a  c3                   ret      
00000001426c3e0b  b907000000           mov      ecx, 7
00000001426c3e10  e8f70a0000           call     0x1426c490c
00000001426c3e15  cc                   int3     
