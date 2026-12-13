# coboblue.nvim

Neovim のための暗色テーマです。チャコールグレーの背景に、キーワードは深い青、関数名はシアン、数値は紫、文字列は赤で表示します。[Lua 版](colors/coboblue.lua) を基準に、[Vim script 版](colors/coboblue.vim) の配色と装飾もそろえています。

![暗い背景に Lua の関数と色の計算式を表示した coboblue の配色例](preview.png)

Neovim の Tree-sitter で色を付けた Lua の例です。`:TOhtml` の出力に行番号とカーソル行の色を加えました。

## 設定を変えずに試す

24 ビットカラーに対応した端末で、次のコマンドを実行します。

```sh
git clone https://github.com/cobo920/coboblue.nvim.git
cd coboblue.nvim
nvim -u NONE -i NONE -n --cmd 'set runtimepath^=.' \
  -c 'set termguicolors number cursorline' -c 'syntax on' \
  -c 'colorscheme coboblue' colors/coboblue.lua
```

Vim で試すには、最後のコマンドの `nvim` を `vim` に、末尾を `colors/coboblue.vim` に変えてください。エディタを閉じると普段の設定に戻ります。

## Neovim

リポジトリをプラグインとして読み込むか、`colors/coboblue.lua` だけを標準設定の `~/.config/nvim/colors/` に置きます。すでに同名のファイルがある場合は、上書きの前に内容を確認してください。

`init.lua` でテーマを読み込む例です。

```lua
vim.opt.termguicolors = true
vim.cmd("colorscheme coboblue")
```

両方のテーマファイルが同じディレクトリにある場合、Neovim 0.8 以降では `.vim` が先に読み込まれても隣の `.lua` に処理を渡します。以前の `coboblue.vim` が別の場所に残っているときは、`:scriptnames` でどのファイルを読み込んだか確認できます。

行番号・選択範囲・検索のほか、Tree-sitter、LSP の参照箇所、診断メッセージ、Gitsigns、Telescope にも色を定義しています。テーマ単体で使えます。

## Vim

`colors/coboblue.vim` を `~/.vim/colors/` に置き、`.vimrc` に次の設定を加えます。

```vim
if has('termguicolors')
  set termguicolors
endif
colorscheme coboblue
```

Vim 版は単体で動きます。Neovim で定義した 136 グループのうち、`@` から始まる Tree-sitter 用の 12 グループを除く 124 グループで RGB と装飾をそろえています。実際に使われるグループはエディタやプラグインによって異なります。

## 配色の調整

| 用途 | 色 |
| --- | --- |
| 通常の背景 | `#222729` |
| カーソル行 | `#2a3032` |
| 選択範囲 | `#3a4246` |
| 本文 | `#d3d7cf` |
| 関数名 | `#34e2e2` |
| コメント | `#4e9a06`（斜体） |

カーソル行は `:set cursorline` で表示できます。24 ビットカラーを使わない場合は `termguicolors` の指定を省いてください。端末の色数やフォントによって発色や斜体、波線の見え方が変わります。

元に戻すには `:colorscheme default` を実行し、追加した設定行とテーマファイルを取り除きます。

## 来歴とライセンス

旧 Vim 版では、Vim に同梱されていた [darkblue](https://github.com/vim/vim/blob/7f2dd1e90c1d4a30c791fae20014594641769a1e/runtime/colors/darkblue.vim)（Bohdan Vlasyuk 氏が保守した版）のハイライト項目とその並びを参考にしていました。公開版では、手元で調整した Neovim の配色を基準にして、Lua と Vim script で色を適用する処理を書き直しました。Vim 本体や同梱テーマのソースは含みません。

[MIT License](LICENSE)
