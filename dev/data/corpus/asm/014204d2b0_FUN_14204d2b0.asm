; 0x14204d2b0..0x14204d32c linear .pdata disassembly
000000014204d2b0  4053                 push     rbx
000000014204d2b2  4883ec20             sub      rsp, 0x20
000000014204d2b6  488d5910             lea      rbx, [rcx + 0x10]
000000014204d2ba  488bcb               mov      rcx, rbx
000000014204d2bd  e8aedfbfff           call     0x141c4b270
000000014204d2c2  f6431810             test     byte ptr [rbx + 0x18], 0x10
000000014204d2c6  745e                 je       0x14204d326
000000014204d2c8  33d2                 xor      edx, edx
000000014204d2ca  c740280000803f       mov      dword ptr [rax + 0x28], 0x3f800000
000000014204d2d1  48b9cad5453d1d1a3eca movabs   rcx, 0xca3e1a1d3d45d5ca
000000014204d2db  895014               mov      dword ptr [rax + 0x14], edx
000000014204d2de  48894808             mov      qword ptr [rax + 8], rcx
000000014204d2e2  488d0d97063201       lea      rcx, [rip + 0x1320697]
000000014204d2e9  488908               mov      qword ptr [rax], rcx
000000014204d2ec  488d0dcd063201       lea      rcx, [rip + 0x13206cd]
000000014204d2f3  48894818             mov      qword ptr [rax + 0x18], rcx
000000014204d2f7  48895044             mov      qword ptr [rax + 0x44], rdx
000000014204d2fb  4889504c             mov      qword ptr [rax + 0x4c], rdx
000000014204d2ff  48895054             mov      qword ptr [rax + 0x54], rdx
000000014204d303  4889505c             mov      qword ptr [rax + 0x5c], rdx
000000014204d307  895064               mov      dword ptr [rax + 0x64], edx
000000014204d30a  48895020             mov      qword ptr [rax + 0x20], rdx
000000014204d30e  885040               mov      byte ptr [rax + 0x40], dl
000000014204d311  48895034             mov      qword ptr [rax + 0x34], rdx
000000014204d315  89503c               mov      dword ptr [rax + 0x3c], edx
000000014204d318  c7402c0000803f       mov      dword ptr [rax + 0x2c], 0x3f800000
000000014204d31f  c740300000803f       mov      dword ptr [rax + 0x30], 0x3f800000
000000014204d326  4883c420             add      rsp, 0x20
000000014204d32a  5b                   pop      rbx
000000014204d32b  c3                   ret      
