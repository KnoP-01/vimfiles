" delete comment leader (") if J(oin) is used
setlocal fo+=j
" dont insert comment leader on i_<CR> or o or O
" setlocal fo-=ro

" the following is done by a modeline
" set softtabstop=2
" set shiftwidth=2
" set expandtab

xnoremap <silent><buffer>af :<C-U>silent normal [[V][<CR>
xnoremap <silent><buffer>if :<C-U>silent normal [[jV][k<CR>
omap <silent><buffer>af :normal Vaf<CR>
omap <silent><buffer>if :normal Vif<CR>


setl keywordprg=:vertical\ help
