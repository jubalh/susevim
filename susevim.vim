" Place your cursor anywhere on a line that contains the pattern `bsc#<number>`
" Press the `<leader>b` key combination
" This will open the corresponding Bugzilla link in your default web browser.

" Function
function! OpenBugzillaLink()
  let line = getline('.')
  let match = matchstr(line, '\(bsc\|boo\)#\([0-9]\+\)')
  
  if !empty(match)
    let bug_id = matchstr(match, '[0-9]\+')
    
    let url = 'https://bugzilla.suse.com/show_bug.cgi?id=' . bug_id
    let command = 'xdg-open ' . shellescape(url)

    silent call system(command)
    echo 'Opening ' . url
  else
    echo 'No Bugzilla ID (bsc#<number>) found on this line.'
  endif
endfunction

function! OpenSRLink()
  let line = getline('.')

  let match = matchstr(line, 'SR#\([0-9]\+\)')
  
  if !empty(match)
    let sr_id = matchstr(match, '[0-9]\+')
    
    let url = 'https://build.opensuse.org/request/show/' . sr_id
    let command = 'xdg-open ' . shellescape(url)

    silent call system(command)
    echo 'Opening ' . url
  else
    echo 'No SR (SR#<number>) found on this line.'
  endif
endfunction

" Map
nnoremap <leader>b :call OpenBugzillaLink()<CR>
command! BugzillaOpen call OpenBugzillaLink()

nnoremap <leader>s :call OpenSRLink()<CR>
command! SROpen call OpenSRLink()
