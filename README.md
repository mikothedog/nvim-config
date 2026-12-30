<div align="center">
<pre style="display: inline-block; text-align: left;">
  ____   ____   ____   ____ 
 ||h || ||j || ||k || ||l ||
 ||__|| ||__|| ||__|| ||__||
 |/__\| |/__\| |/__\| |/__\|
 </pre>
</div>

## Neovim 0.13

Neovim installs plugins from `nvim-pack-lock.json` on first launch. Keep the
lockfile in Git. Install Git, ripgrep, Make and a C compiler for plugin setup
and Telescope search. Mason manages the language servers and StyLua. Go
formatting uses `gofmt` from the Go toolchain.

- Use `:packupdate` to review plugin updates and `:write` to apply them.
- After pulling a changed lockfile, use `:packupdate ++lockfile` and restart.
- Use `:Mason` to inspect tools and `:TSInstall` to add Tree-sitter parsers.
- Blink uses Neovim snippets. Press `Ctrl-y` to accept a completion and
  `Tab` or `Shift-Tab` to move between snippet fields.

When using GNU Stow, create `~/.local/share/nvim/site/pack` as a real
directory before stowing the theme. Its `theme` and `local` entries can be
symlinks. Neovim manages `core/opt` there independently.
