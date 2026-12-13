# coboblue.nvim

Vim と Neovim で使える、チャコールグレーを背景にした配色テーマです。キーワードは深い青、定数は明るい青、文字列は赤で表示します。Vim script だけで動きます。

## 設定を変えずに試す

```sh
git clone https://github.com/cobo920/coboblue.nvim.git
cd coboblue.nvim
nvim -u NONE -i NONE -n --cmd 'set runtimepath^=.' -c 'syntax on' -c 'colorscheme coboblue' colors/coboblue.vim
```

Vim では最後の行の `nvim` を `vim` に置き換えます。エディタを閉じると元の設定に戻ります。

## インストール

上で取得したディレクトリから `colors/coboblue.vim` をコピーします。同名のファイルがある場合は、上書きの前に内容を確認してください。

| エディタ | 標準のコピー先（Linux、macOS） |
| --- | --- |
| Neovim | `~/.config/nvim/colors/coboblue.vim` |
| Vim | `~/.vim/colors/coboblue.vim` |

エディタで `:colorscheme coboblue` を実行します。毎回使う場合は、次のいずれかを設定ファイルに追加します。

**init.lua**

```lua
vim.cmd("colorscheme coboblue")
```

**init.vim または .vimrc**

```vim
colorscheme coboblue
```

24ビットカラーに対応した端末では、テーマの読み込み前に `:set termguicolors` を試してください。端末の標準色を使う場合は、端末側のパレットによって見え方が変わります。

元に戻すには `:colorscheme default` を実行し、追加した設定行とコピーしたテーマファイルを取り除きます。

## 配色とライセンス

配色の着想元には Vim の [darkblue](https://github.com/vim/vim/blob/7f2dd1e90c1d4a30c791fae20014594641769a1e/runtime/colors/darkblue.vim)（Bohdan Vlasyuk 氏が保守した版）があります。coboblue の配色と装飾をパレットとグループの組み合わせで実装しました。Vim 本体や同梱テーマのソースは含みません。

[MIT License](LICENSE)
