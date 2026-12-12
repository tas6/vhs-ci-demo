# vhs-ci-demo

[VHS](https://github.com/charmbracelet/vhs) のデモ用サンプルです。小さな todo CLI（`todo`）の画面を、
tape（`demo.tape`）から GIF に撮り、GitHub Actions で撮り直して確かめます。

## 使い方

- `todo add <内容> [--due YYYY-MM-DD]`
- `todo list`

![demo](docs/demo.gif)

## 撮り直し

- 手元: `make demo`
- CI: PR では撮って `docs/golden.txt`（最後の画面の文字の記録）と比べ、main では GIF を撮り直して commit します
