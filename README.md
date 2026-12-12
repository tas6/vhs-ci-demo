# vhs-ci-demo

[VHS](https://github.com/charmbracelet/vhs) のデモ用サンプルです。小さな todo CLI（`todo`）の画面を、
tape（`demo.tape`）から GIF に撮り、GitHub Actions で撮り直して確かめます。

## 使い方

- `todo add <内容>`
- `todo list`

![demo](docs/demo.gif)

## 撮り直し

- 手元: `make demo`
- CI: （準備中）
