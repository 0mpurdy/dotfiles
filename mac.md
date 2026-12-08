# Setting up a mac

 - Check for updates

## Settings

- For external keyboard, choose "British PC" as input language so that keys
  like #\\\` all work.
- Change settings
  + Display resolution
  + Gestures
  + Set up internet accounts
  + Remap caps lock key
- Clone dotfiles repo
- Set up [ssh keys][github-ssh]
- Disable `<C-space>` for toggling keyboard layout so that nvim mappings pass
  through

## Apps

See  [apps](apps.md) for generic apps

- Screen management
  + ~~Magnet~~
  + Rectangle
- Apple software suite
  + Numbers
  + Pages
  + Keynote
  + iMovie
  + XCode
- [Homebrew][homebrew]
- [iTerm][iterm]
  + Set up key bindings `<cmd><left>` for "Previous Tab" and `<cmd><right>` for
    "Next tab"
- [Boop](https://github.com/IvanMathy/Boop) - install from mac app store
- [Git stats] (`brew install git-quick-stats`)

  zshrc config

  ```
  export PATH="/usr/local/opt/coreutils/libexec/gnubin:$PATH"
  ```

[homebrew]: https://brew.sh
[iterm]: https://www.iterm2.com
[Git stats]: https://github.com/git-quick-stats/git-quick-stats
