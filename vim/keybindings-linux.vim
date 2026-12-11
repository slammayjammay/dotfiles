vnoremap <leader>8 y:call system('cat \| wl-copy', getreg('"'))<CR>
nnoremap <leader>y :call system('wl-copy', expand("%:~:."))<CR>
nnoremap <leader><leader>y :call system('wl-copy', expand("%:t"))<CR>
nnoremap <leader><leader>v :call system('wl-copy', @v)<CR>
