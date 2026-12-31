" Language: AMD RDNA ISA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

" Covers RDNA 1, 2, 3, 3.5 and 4, as written by both RGA (SP3) and LLVM.
" Instructions are matched by family instead of being listed one by one,
" since the names differ between generations and between disassemblers.
" When several patterns match at the same place the last one defined wins.

if exists("b:current_syntax")
    finish
endif

syn case ignore
syn iskeyword @,48-57,_

" Operands such as vmcnt(0), hwreg(...), sendmsg(...), lit(...) and abs(...).
syn match rdnaFunction "\<\h\w*\ze("

" Modifiers with a value, e.g. offset:16, dmask:0xf, quad_perm:[3,2,1,0].
syn match rdnaModifier "\<\h\w*\ze:[^:[:space:]]"

" Modifiers without a value.
syn keyword rdnaModifier offen idxen addr64 glc dlc slc scc_wb nv tfe lwe lds gds
syn keyword rdnaModifier unorm da r128 a16 d16 done compr vm row_en clamp high
syn keyword rdnaModifier dpp sdwa row_mirror row_half_mirror scale_offset
" LLVM also accepts negated flags.
syn keyword rdnaModifier nooffen noidxen noglc nodlc noslc notfe nolwe nolds nogds
syn keyword rdnaModifier nounorm noda nor128 noa16 nod16 nodone nocompr novm
syn keyword rdnaModifier norow_en noclamp nohigh noaddr64

" Numbers.
syn match rdnaNumber "\w\@1<![-+]\?\<\d\+\>"
syn match rdnaNumber "\w\@1<![-+]\?\<0x\x\+\>"
syn match rdnaNumber "\w\@1<![-+]\?\<0b[01]\+\>"
syn match rdnaFloat  "\w\@1<![-+]\?\<\d\+\.\d*\%(e[-+]\?\d\+\)\?f\?\>"
syn match rdnaFloat  "\w\@1<![-+]\?\<\d\+e[-+]\?\d\+f\?\>"

syn region rdnaString start=+"+ skip=+\\.+ end=+"+ oneline

" General purpose registers: s0, v1.l, ttmp2, s[0:3], v[4:5].
syn match rdnaRegister "\<\%(s\|v\|ttmp\)\d\+\>\%(\.[lh]\>\)\?"
syn match rdnaRegister "\<\%(s\|v\|ttmp\)\ze\["

" Special registers.
syn keyword rdnaSpecialRegister vcc vcc_lo vcc_hi vccz src_vccz
syn keyword rdnaSpecialRegister exec exec_lo exec_hi execz src_execz
syn keyword rdnaSpecialRegister scc src_scc m0 pc null sgpr_null
syn keyword rdnaSpecialRegister flat_scratch flat_scratch_lo flat_scratch_hi
syn keyword rdnaSpecialRegister src_flat_scratch_base_lo src_flat_scratch_base_hi
syn keyword rdnaSpecialRegister xnack_mask xnack_mask_lo xnack_mask_hi
syn keyword rdnaSpecialRegister tba tba_lo tba_hi tma tma_lo tma_hi
syn keyword rdnaSpecialRegister shared_base src_shared_base
syn keyword rdnaSpecialRegister shared_limit src_shared_limit
syn keyword rdnaSpecialRegister private_base src_private_base
syn keyword rdnaSpecialRegister private_limit src_private_limit
syn keyword rdnaSpecialRegister pops_exiting_wave_id src_pops_exiting_wave_id
syn keyword rdnaSpecialRegister lds_direct src_lds_direct

" Interpolation sources and export targets.
syn match rdnaTarget "\<attr\d\+\%(\.[xyzw]\)\?\>"
syn match rdnaTarget "\<\%(mrt\|pos\|param\|dual_src_blend\)\d\+\>"
syn keyword rdnaTarget mrtz prim p0 p10 p20

" Named constants.
syn keyword rdnaConstant off
syn match rdnaConstant "\<SQ_\w\+\>"
syn match rdnaConstant "\<HW_REG_\w\+\>"
syn match rdnaConstant "\<\%(MSG\|GS_OP\|SYSMSG_OP\)_\w\+\>"
syn match rdnaConstant "\<BUF_\%(DATA_FORMAT\|NUM_FORMAT\|FMT\)_\w\+\>"
syn match rdnaConstant "\<UC_VERSION_\w\+\>"
syn match rdnaConstant "\<\%([12]D\%(_MSAA\)\?\%(_ARRAY\)\?\|3D\|CUBE\)\>"
" Cache policies.
syn match rdnaConstant "\<\%(TH\|SCOPE\)_\w\+\>"
" Arguments to s_delay_alu.
syn match rdnaConstant "\<\%(INSTID\|INSTSKIP\)_\w\+\>"
syn match rdnaConstant "\<\%(VALU\|TRANS32\|VALU_TRANS32\)_DEP_\d\>"
syn match rdnaConstant "\<\%(SALU\|FMA_ACCUM\)_CYCLE_\d\>"
syn match rdnaConstant "\<SKIP_\d\>"
syn keyword rdnaConstant NO_DEP SAME NEXT
" Arguments to s_wait_event.
syn keyword rdnaConstant export_ready dont_wait_export_ready
" Arguments to SDWA and ds_swizzle_b32.
syn match rdnaConstant "\<\%(BYTE_[0-3]\|WORD_[01]\|DWORD\)\>"
syn keyword rdnaConstant UNUSED_PAD UNUSED_SEXT UNUSED_PRESERVE
syn keyword rdnaConstant QUAD_PERM BITMASK_PERM BROADCAST SWAP REVERSE ROTATE FFT

" Vector ALU, and the separator between dual-issued instructions.
syn match rdnaVector "\<v_\w\+\>"
syn match rdnaOperator "::"

" Scalar ALU.
syn match rdnaScalar "\<s_\w\+\>"

" Memory.
syn match rdnaMemory "\<s_\%(buffer\|scratch\)_\w\+\>"
syn match rdnaMemory "\<s_\%(load\|store\|atomic\|dcache\|icache\|gl1\|atc\|prefetch\)_\w\+\>"
syn match rdnaMemory "\<t\?buffer_\w\+\>"
syn match rdnaMemory "\<image_\w\+\>"
syn match rdnaMemory "\<\%(flat\|scratch\)_\%(load\|store\|atomic\)_\w\+\>"
syn match rdnaMemory "\<global_\%(load\|store\|atomic\|prefetch\|inv\|wb\|wbinv\)\%(_\w\+\)\?\>"
syn match rdnaMemory "\<ds_\w\+\>"
syn match rdnaMemory "\<lds_\%(direct\|param\)_load\>"
syn match rdnaMemory "\<bvh\w*_intersect_ray\>"
syn match rdnaExport "\<\%(exp\|export\)\>"

" Synchronization and scheduling.
syn match rdnaSync "\<s_wait\w*\>"
syn match rdnaSync "\<s_barrier\w*\>"
syn match rdnaSync "\<s_sendmsg\w*\>"
syn match rdnaSync "\<s_\%(delay_alu\|clause\|nop\|sleep\|sleep_var\|wakeup\)\>"
syn match rdnaSync "\<s_\%(inst_prefetch\|set_inst_prefetch_distance\)\>"

" Control flow, where the operand of a branch is a label.
syn match rdnaBranch "\<s_c\?branch\w*\>" nextgroup=rdnaLabelRef skipwhite
syn match rdnaBranch "\<s_\%(call\|setpc\|swappc\|rfe\)_\w\+\>"
syn match rdnaBranch "\<s_subvector_loop_\%(begin\|end\)\>" nextgroup=rdnaLabelRef skipwhite
syn match rdnaBranch "\<s_\%(endpgm\w*\|code_end\|trap\|sethalt\|setkill\)\>"

" Labels.
syn match rdnaLabelRef "[.$@]\?\h[[:alnum:]_.$@]*" contained
syn match rdnaLabelRef "\<label_\w\+\>"
syn match rdnaLabelRef "\.L\w\+\>"
syn match rdnaLabel "^\s*\zs[.$@]\?\h[[:alnum:]_.$@]*:\ze\%(\s\|$\)"

" Assembler directives, e.g. .text and .amdhsa_next_free_vgpr.
syn match rdnaDirective "^\s*\zs\.\h\w*\%([.]\w\+\)*\>:\@!"

" Keys in the metadata that LLVM puts after the shader, e.g. .sgpr_count: 18
syn match rdnaMetadata "^\s\+\%(-\s\+\)\?\zs\.\C\l[a-z0-9_]*:\ze\%(\s\|$\)"

" Macro arguments, symbol types and the C preprocessor.
syn match rdnaMacroArg  "\\[[:alnum:]_@]\+"
syn match rdnaConstant  "@\%(progbits\|nobits\|note\|function\|object\)\>"
syn match rdnaDirective "^\s*#\s*\%(define\|undef\|include\|if\|ifdef\|ifndef\|elif\|else\|endif\|pragma\|error\|warning\|line\)\>"

" The header and footer that RGA puts around the shader.
syn match rdnaHeader "^\s*\zsshader\ze\s\+\h"
syn match rdnaHeader "^\s*\zsend\ze\s*$"
syn match rdnaHeader "^\s*\zs\%(asic\|type\|sgpr_count\|vgpr_count\|wave_size\)\ze("

" The statistics that RGA puts after the shader, e.g. NumVgprs = 75;
syn match rdnaStatistic "^\h[[:alnum:]_:]*\%(\s*([^)]*)\)\?\ze\s*="

" Comments.
syn keyword rdnaTodo TODO FIXME XXX NOTE contained
syn match  rdnaComment ";.*"  contains=rdnaTodo,@Spell
syn match  rdnaComment "//.*" contains=rdnaTodo,@Spell
syn region rdnaComment start="/\*" end="\*/" contains=rdnaTodo,@Spell

syn sync ccomment rdnaComment minlines=50

syn case match

hi def link rdnaComment         Comment
hi def link rdnaTodo            Todo
hi def link rdnaNumber          Number
hi def link rdnaFloat           Float
hi def link rdnaString          String
hi def link rdnaConstant        Constant
hi def link rdnaRegister        Identifier
hi def link rdnaSpecialRegister Identifier
hi def link rdnaTarget          Identifier
hi def link rdnaFunction        Function
hi def link rdnaModifier        StorageClass
hi def link rdnaOperator        Operator
hi def link rdnaVector          Type
hi def link rdnaScalar          Statement
hi def link rdnaMemory          PreProc
hi def link rdnaExport          PreProc
hi def link rdnaSync            Special
hi def link rdnaBranch          Conditional
hi def link rdnaLabel           Label
hi def link rdnaLabelRef        Label
hi def link rdnaDirective       PreProc
hi def link rdnaMetadata        StorageClass
hi def link rdnaMacroArg        Special
hi def link rdnaHeader          PreProc
hi def link rdnaStatistic       Identifier

let b:current_syntax = "rdna"
