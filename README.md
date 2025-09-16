# susevim

In `.changes` files used in rpm packaging we often use abbreviations in openSUSE.
One of which is `bsc#123456` which stands for `buzilla.suse.com` as well as `boo#123456` for `bugzilla.opensuse.org`.
When we submit a package from one OBS project to another we reference them by `SR#123456` which stands for `submit request 123456`.

This small plugin makes it a tad faster to navigate to the appropriate URLs.

Go to a line containing one of the keywords and hit `<leader> b` to open the bugzilla URL in your browser.
Hit `<leader> s` to open the submit request.

## Installation

### Manual

```
mkdir ~/.vim/pugin
wget https://raw.githubusercontent.com/jubalh/susevim/refs/heads/master/susevim.vim -P ~/.vim/plugin
```

### Using vim-plug

Using [vim-plug](https://github.com/junegunn/vim-plug) add the following to `~/.vimrc`:

```
call plug#begin()

Plug 'jubalh/susevim'

call plug#end()
```
