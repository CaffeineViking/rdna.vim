# rdna.vim

Vim syntax highlighting for the AMD RDNA 1, 2, 3, 3.5 and 4 instruction sets, as written by the Radeon GPU Analyzer (RGA) and LLVM. Used for `*.amdisa` and `*.isa` files (the RGA defaults), or any buffer after `:set filetype=rdna`. See `example.isa` for an example.

## Jumping

| Keys            | Jumps to                                                                                |
|-----------------|-----------------------------------------------------------------------------------------|
| `gd` / `Ctrl-]` | The definition of a label or symbol, or the last write to a register above the cursor.  |
| `*` / `#`       | The next / previous use of a register, where `v4` also finds `v[3:5]`. Repeat with `n`. |
| `]]` / `[[`     | The next / previous label.                                                              |

The last write is the closest one above in the file, it doesn't follow branches. Use `let g:no_rdna_maps = 1` to disable these.

## References

1. ["RDNA 1" Instruction Set Architecture - Reference Guide](https://www.amd.com/system/files/TechDocs/rdna-shader-instruction-set-architecture.pdf)
2. ["RDNA 2" Instruction Set Architecture - Reference Guide](https://www.amd.com/system/files/TechDocs/rdna2-shader-instruction-set-architecture.pdf)
3. ["RDNA 3" Instruction Set Architecture - Reference Guide](https://www.amd.com/system/files/TechDocs/rdna3-shader-instruction-set-architecture-feb-2023_0.pdf)
4. ["RDNA 3.5" Instruction Set Architecture - Reference Guide](https://docs.amd.com/v/u/en-US/rdna35_instruction_set_architecture)
5. ["RDNA 4" Instruction Set Architecture - Reference Guide](https://docs.amd.com/v/u/en-US/rdna4-instruction-set-architecture)
6. [Machine-Readable GPU Instruction Set Architecture Specifications](https://gpuopen.com/machine-readable-isa/)
