" Language: AMD RDNA ISA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:did_ftplugin")
    finish
endif

let b:did_ftplugin = 1

if exists("g:no_plugin_maps") || exists("g:no_rdna_maps")
    finish
endif

" Jump to where a label is defined, or to where a register was last written.
nnoremap <buffer> <silent> gd :<C-u>call rdna#Definition()<CR>
nnoremap <buffer> <silent> <C-]> :<C-u>call rdna#Definition()<CR>

" Search for the register under the cursor, including ranges that contain it.
nnoremap <buffer> <expr> * rdna#Search("*")
nnoremap <buffer> <expr> # rdna#Search("#")

" Jump between labels.
nnoremap <buffer> <silent> ]] :<C-u>call rdna#Label("W", v:count1)<CR>
nnoremap <buffer> <silent> [[ :<C-u>call rdna#Label("bW", v:count1)<CR>
onoremap <buffer> <silent> ]] :<C-u>call rdna#Label("W", v:count1)<CR>
onoremap <buffer> <silent> [[ :<C-u>call rdna#Label("bW", v:count1)<CR>
xnoremap <buffer> <silent> ]] :<C-u>exe "normal! gv"<Bar>call rdna#Label("W", v:count1)<CR>
xnoremap <buffer> <silent> [[ :<C-u>exe "normal! gv"<Bar>call rdna#Label("bW", v:count1)<CR>

let b:undo_ftplugin = "silent! nunmap <buffer> gd|silent! nunmap <buffer> <C-]>"
    \ . "|silent! nunmap <buffer> *|silent! nunmap <buffer> #"
    \ . "|silent! unmap <buffer> ]]|silent! unmap <buffer> [["
