# vhs-demo

YouTube チャンネル「ずんだもんの実験道具箱」の VHS v2 の回「【VHS v2】README のデモGIF、撮り直しを Claude Code と CI に任せる」で使った実演の一式です。

[VHS](https://github.com/charmbracelet/vhs)（Charm 製・MIT）は、端末の操作を書いたテキスト（tape）から GIF を撮る道具です。このリポジトリでは、小さな todo CLI の画面を tape から撮り、GitHub Actions でプルリクエストのたびに撮って最後の画面の文字を記録と比べ、main では GIF を撮り直してコミットで戻します。動画と同じ中身を保つため、公開後はファイルを加筆・修正しません。

![demo](docs/demo.gif)

## 中身

| ファイル | 中身 |
|---|---|
| [`todo`](todo) | 小さな todo CLI（Python 3）。`todo add <内容> [--due YYYY-MM-DD]` と `todo list` だけ。中身は `todo.txt` に書く（git には置かない） |
| [`demo.tape`](demo.tape) | VHS の tape。`Output` を2行書き、GIF（`docs/demo.gif`）と、画面を文字で残したファイル（`docs/frames.ascii`・tape の1命令ごとの全コマ・git には置かない）を同時に出す |
| [`Makefile`](Makefile) | `make demo` で撮り、`docs/frames.ascii` から最後の画面だけを記録 [`docs/golden.txt`](docs/golden.txt) へ取り出す |
| [`CLAUDE.md`](CLAUDE.md) | 1行だけ「README のデモ GIF は `make demo` で撮る」。Claude Code がセッションの始めに読む、リポの指示ファイルです |
| [`.github/workflows/ci.yml`](.github/workflows/ci.yml) | プルリクエスト用（vhs-check）。tape で撮り、最後の画面を取り出して `docs/golden.txt` と比べる（`git diff --exit-code`）。違えば止まる |
| [`.github/workflows/gif.yml`](.github/workflows/gif.yml) | main 用（vhs-gif）。`demo.tape` か `todo` が変わったら tape で撮り直し、GIF が変わっていれば別のアクション（git-auto-commit-action）がコミットで戻す |
| [`docs/demo.gif`](docs/demo.gif) | README に載る GIF。main で CI が撮った物 |

動画の第5章のプルリクエストは [#1](https://github.com/zun-tools/vhs-demo/pull/1)「list: 期限順に並べ、整形を関数に分ける」です。一覧の表示に桁ぞろえが入って vhs-check が止まり、その表示を残すと決めて `make demo` で記録を撮り直したら通りました。マージした後に main で CI が撮り直した GIF のコミットが `e5b7faf Update generated VHS GIF` です。

## 使い方

必要な物:

- VHS v2（`brew install vhs`。Go で入れるなら `go install charm.land/vhs/v2@latest`。VHS の README にある `go install github.com/charmbracelet/vhs@latest` の行では旧版が入ります（2026-12-11 時点））
- ffmpeg（Homebrew の vhs なら一緒に入ります）
- Python 3・make・awk

```bash
git clone https://github.com/zun-tools/vhs-demo
cd vhs-demo
make demo           # docs/demo.gif と docs/golden.txt を撮り直す
git diff docs/golden.txt   # 最後の画面の文字が変わったか
```

`make demo` は撮る前に `todo.txt` を消し、リポの直下を `PATH` の先頭に足して tape の中の `todo` が届くようにします。フォントの索引のキャッシュはリポの `.cache/` に置きます（git には置かない）。

自分のリポに写すときは、tape・Makefile の `demo`・CLAUDE.md の1行・ワークフロー2つの4つを置き、Claude Code には直したいことに続けて「tape を直して、画面の記録も撮り直して。」と頼みます。README の GIF は main で CI が撮るので、手元と AI が直すのはコード・tape・記録（`docs/golden.txt`）までです。

## CI の組み方の注意

- 比べるのは最後の画面の文字だけです。途中のコマは手元と CI で少しずれました。色やフォントも比べません
- うちでは、CI の2回とも最後の画面は手元の記録と一致しました。手元では10回中1回だけ、最後の画面も違いました
- vhs-action の既定のフォントでは、日本語の「期限」が空白になりました。ワークフローの `sudo apt-get install -y fonts-noto-cjk` の1手はそのためです
- GitHub Actions は `charmbracelet/vhs-action@v3` が VHS v2 で撮ります。`@v2` のままだと旧版で撮ります
- GIF をコミットし直すのは vhs-action ではなく [git-auto-commit-action](https://github.com/stefanzweifel/git-auto-commit-action) です。そのジョブには `contents: write` の権限を付けています。公式の例: [auto-commit.yml](https://github.com/charmbracelet/vhs-action/blob/main/examples/auto-commit.yml)
- 画面を文字で残して git に置き、差分を確かめる使い方は [VHS の README](https://github.com/charmbracelet/vhs/blob/v2.0.0/README.md#continuous-integration) にあります
- 新しい版の VHS に上げたら、記録（`docs/golden.txt`）を一度撮り直してください。v2.0.0 で文字の出力の作り方が変わっています

## 実測の時点

2026-12-12 に、VHS v2.0.0（手元は macOS arm64 のリリースのバイナリ）と GitHub Actions の `charmbracelet/vhs-action@v3`・`actions/checkout@v7`・`stefanzweifel/git-auto-commit-action@v7` で撮りました。GitHub Actions は、公開リポの標準のランナーなら無料です（2026-12-12 時点）。

## ライセンス

MIT（[`LICENSE`](LICENSE)）
