# coboblue.nvim

Neovim と Vim 用の暗色テーマです。チャコールグレーの背景に、関数名はシアン、数値は紫で表示します。

<img src="preview.png" width="460" alt="Lua の関数を表示した配色見本。7行目の背景は明るく、行番号は黄色">

Neovim での Lua の配色例です。構文の色分けは環境によって変わります。

## 普段の設定を変えずに試す

Git と Neovim または Vim を用意します。24 ビットカラー対応の端末でテーマのコードを開きます。

```sh
git clone https://github.com/cobo920/coboblue.nvim.git
cd coboblue.nvim
nvim -u NONE -i NONE -n --cmd 'set runtimepath^=.' \
  -c 'set termguicolors number cursorline' \
  -c 'syntax on' -c 'colorscheme coboblue' colors/coboblue.lua
```

<details>
<summary>Vim で試す場合</summary>

最初の2行で取得・移動し、`nvim` の代わりに次を実行します。`-N` で Vi 互換モードを解除します。

```sh
vim -N -u NONE -i NONE -n --cmd 'set runtimepath^=.' \
  -c 'set termguicolors number cursorline' \
  -c 'syntax on' -c 'colorscheme coboblue' colors/coboblue.vim
```

</details>

カーソルを上下に動かすと、黄色い行番号も移動します。`:colorscheme` で `coboblue` と出れば成功です。終了は Esc → `:q!` → Enter です。

## いつも使うには

標準の設定場所を使う例です。コピー先のフォルダは必要に応じて作り、同名ファイルの上書きに注意してください。

**Neovim** では [coboblue.lua](colors/coboblue.lua) を `~/.config/nvim/colors/` に置き、`~/.config/nvim/init.lua` に追加します。

```lua
vim.opt.termguicolors = true
vim.cmd("colorscheme coboblue")
```

**Vim** では [coboblue.vim](colors/coboblue.vim) を `~/.vim/colors/` に置き、`~/.vimrc` に追加します。

```vim
if has('termguicolors')
  set termguicolors
endif
colorscheme coboblue
```

元に戻すには `:colorscheme default` を実行し、追加した設定とテーマファイルを取り除きます。

[配色表・プラグイン対応・読み込みの確認](docs/colors.md)

## 来歴とライセンス

旧 Vim 版は Vim 同梱の [darkblue](https://github.com/vim/vim/blob/7f2dd1e90c1d4a30c791fae20014594641769a1e/runtime/colors/darkblue.vim)（Bohdan Vlasyuk 氏が保守した版）の項目と並びを参考にしました。公開版は Neovim 用に調整した色を基準に Lua と Vim script で書き直しました。Vim 本体や同梱テーマのソースは含みません。[MIT License](LICENSE)
