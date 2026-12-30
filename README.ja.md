# LG マジックリモコンのボタン割り当てを変更：どのボタンも別のボタンの代わりに、元に戻せます

![Remap LG TV というタイトルの横で、テレビのリモコンを押す親指](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · **日本語** · [한국어](README.ko.md) · [Română](README.ro.md)

Remap LG Remote は、LG マジックリモコンのボタンに別のボタンの働きをさせるツールです。Alexa や Netflix など使わないボタンに、必要な機能を割り当てられます。たとえば、効きが悪くなった OK ボタンの代わりにできます。**root 化済み**の LG webOS テレビに対応し、Windows PC から操作します。**Undo.bat** を使えば、すべてのボタンが元の機能に戻ります。

**使用した環境：** LG 50QNED80（webOS 25、バージョン 10.3.2）、マジックリモコン MR24

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**選ぶ理由**

- **どのボタンも OK にできる**：OK ボタンが摩耗したときに便利です
- **コードを調べる必要なし**：リモコンで 2 つのボタンを押すだけです
- **まとめて元に戻せる**：**Undo.bat** がすべてのボタンを元の機能に戻します

> [!NOTE]
> **初期バージョン (0.1) です。テストしたテレビは 1 台だけです。** まず `-Simulate` で試してください。

## こんなときに

- **ボタンがへたってきた。** OK ボタンを強く押さないと反応しない、またはまったく反応しない場合に、使わないボタンへ機能を移せば、リモコンを使い続けられます。
- **いつも間違えて押してしまう。** Alexa や Netflix のボタンを、押しても困らない機能に変えられます。
- **ボタンの位置が使いにくい。** 親指に近い別のボタンにも、同じ機能を持たせられます。

どちらのボタンもリモコンで実際に押して選ぶので、コードを調べる必要はありません。

原因はボタンでしょうか、テレビでしょうか。矢印、Home、音量が普通に反応し、電池を替えても変わらず、OK を強く押すと反応するなら、おそらくボタン側の問題です。まずはボタンの周りを掃除してみてください（[FAQ](#faq) を参照）。

## テスト状況

| 環境 | 結果 |
|---|---|
| LG 50QNED80、webOS 10.3.2、MR24 リモコン、CleanYourTV 導入済み | Alexa ボタンで OK を送信。シミュレーション、導入、状態の確認、復元も確認済み。 |
| 電源プラグを抜いた後の起動 | 未テスト |
| 画面にポインターが出ているときの OK | 未確認。この場合、テレビは別のコードを使います。[FAQ](#faq) を参照してください。 |
| ほかの組み合わせ（例：Rakuten TV ボタンを Home として使う） | 模擬テレビでのみテスト済み |
| 模擬テレビ | 2 つのボタンを押して選ぶ操作、2 つのボタンの同時設定、シミュレーション、状態の確認、復元、ほかのツールのルールの保持 |
| ほかの LG テレビ、リモコン、webOS バージョン | 未テスト。必要なものが見つからない場合、ツールは停止します。 |
| root 化していない LG テレビ | 動作しません |

## できること

| 手順 | 変わること |
|---|---|
| 検出 | 変更したいボタンを押します |
| 選択 | OK にするなら Enter を押します。ほかの機能にするなら **P** を入力し、まねさせたいボタンを押します |
| 割り当て | 以後、テレビには 2 つ目のボタンのコードが届きます |
| 維持 | テレビに置いた小さなスクリプトが、起動のたびに約 1 分後に設定し直します |

割り当てを変えたボタンは、元の機能を失います。ほかのボタンや、ほかのツールが作ったルールはそのままです。複数のボタンを変更するときは、1 つずつツールを実行してください。

制限は 2 つあります。OK 自体は、何も選べなくなるため変更できません。また、ツールが検出できるボタンでなければなりません。いつでも電源を切ったり前の画面に戻ったりできるよう、Power と Back も変更しないでください。

## 必要なもの

| 項目 | 必須 | 入手方法 |
|---|---|---|
| **root 化済み**の LG webOS テレビ | 必須 | [CanI.RootMy.TV](https://cani.rootmy.tv/) で機種を確認し、[webosbrew のガイド](https://www.webosbrew.org/rooting/)に従ってください。root 化そのものにもリスクがあります。 |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel)（SSH Server を有効化） | 必須 | テレビで Homebrew Channel → Settings → **SSH Server** を有効にし、テレビを再起動します |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 必須 | CleanYourTV がボタン操作の取得に使うコンポーネントを利用します。このリポジトリには含まれていません。 |
| Windows 10 または 11（PowerShell 5.1 と OpenSSH Client） | 必須 | Windows に付属しています。`ssh` がない場合は、設定 → システム → オプション機能から追加します。 |
| テレビと PC が同じネットワークにあること | 必須 | |
| インターネット接続 | ダウンロード時のみ | |

## クイックスタート

![4 つの手順：Start.bat を開く、ボタンを押す、新しい機能を選ぶ、元に戻す](images/steps.png)

1. テレビの電源を入れ、ネットワーク設定で IP アドレスを確認します。
2. ZIP をすべて展開します。圧縮ファイルの中から直接実行しないでください。
3. **Start.bat** を開き、IP アドレスを入力します。
4. 案内が出たら、変更したいボタンを 2、3 回押します。
5. OK として使うなら Enter を押します。それ以外の機能にするなら、`P` と入力して Enter を押し、まねさせたいボタンを押します。
6. テレビで試してみてください。

## 元に戻す

**Undo.bat** を開き、IP アドレスを入力します。割り当てを変えたボタンは、すべてすぐに元どおりになります。PC が使えないときは、テレビ上で root として次を実行してください。

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

ボタン操作を取得するコンポーネントは、このツールのルールがない状態で、テレビを再起動するまで読み込まれたままになります。

## コマンドライン

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`：これから 15 秒間に押したボタンのコードを表示します
- `-Map`：`button=code` の形式で、複数ある場合はカンマで区切ります。例では、Rakuten TV が Home、Alexa が OK として働きます。もう一度実行すると、前の設定に追加されます。
- `-Simulate`：`-Map` で設定される内容を表示します
- `-Key`：SSH 鍵が既定の場所にない場合のパス

MR24 リモコンで確認したコードです。お使いのリモコンでは異なることがあるため、`-Learn` で確かめてください。

| ボタン | コード |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| 右矢印 | 106 |
| OK（矢印で操作しているとき） | 28 |
| OK（画面にポインターが出ているとき） | 272 |

## Claude Code、Codex などの AI CLI で使う

[`AGENTS.md`](AGENTS.md) に、AI がテレビで安全に作業するための手順があります。Codex は自動で読み込み、Claude Code は `CLAUDE.md` 経由で読み込みます。ほかのツールでは、最初に `AGENTS.md` を読むよう指示してください。

> AGENTS.md を読んでください。root 化済みの LG テレビは 192.168.1.50 にあります。リモコンのボタンを別のボタンとして使えるように手伝ってください。変更する前に必ず確認してください。

## ほかのツールとの比較

| ツール | サイズ | ボタンの選び方 |
|---|---|---|
| **Remap LG Remote** | **0.5 MB、CleanYourTV は別** | **リモコンで押すだけ** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2.9 MB | ログでコードを調べる |

2026 年 12 月 30 日に確認。LG Input Hook は CleanYourTV なしで動き、ボタンの無効化やコマンドの実行もできます。

## ほかの選択肢

| ツール | 向いている用途 |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | テレビのメニューから、ボタンにアプリの起動や入力切替を割り当てたい場合。メニューに OK の操作はありません。 |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | CleanYourTV なしで、テレビ上のアプリからボタンの無効化、置き換え、コマンドの実行をしたい場合 |

テレビの動作も遅いですか？ [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv) は、同じく root 化済みの LG テレビのメモリを空けるツールです。

## FAQ

**Netflix、Alexa、Prime Video のボタンも変更できますか？** はい。ボタンを押したときにツールが検出できれば変更できます。これまでに実際のテレビで変更したのは Alexa ボタンだけです。

**LG リモコンの OK ボタンが効きません。先に掃除したほうがよいですか？** はい。電池を外し、イソプロピルアルコールで湿らせた綿棒でホイールの周りを拭いてください。改善しなければ、別のボタンに機能を移してください。

**root 化しなくても使えますか？** いいえ。LG は、ボタンが送る内容を通常のアプリが変更することを許可していません。

**テレビが壊れることはありますか？** ファームウェアやシステムパーティションは変更しません。テレビの動作中に、リモコンを読み取る LG のサービスへコンポーネントを読み込みます。その直後にサービスが 2 回終了した場合、スクリプトは中止し、リモコンは LG の初期状態のままになります。元に戻すか、スクリプトがない状態で再起動すると、コンポーネントはなくなります。

**新しい OK ボタンで、ポインターの位置をクリックできません。** テレビは矢印での操作中はコード 28、ポインター使用時は 272 を使います。1 つのボタンが送れるのはどちらか一方です。先に矢印を押してから、そのボタンを押してください。

**テレビをつけた後も、ボタンが元の機能のままです。** スクリプトは、テレビの起動から約 1 分後に動き始めます。スタンバイからの復帰は再起動に含まれません。

**「Button already has another rule」と表示されます。** CleanYourTV などのツールがそのボタンを使っています。そちらでルールを削除してから、もう一度試してください。

## 協力するには

[issue](../../issues) を作成し、テレビの機種、webOS のバージョン、リモコンの型番（例：MR24）、見つけたボタンのコードを書いてください。パスワードや SSH 鍵は載せないでください。

質問やアイデアは [Discussions](../../discussions) へどうぞ。

## ライセンス

[PolyForm Noncommercial 1.0.0](LICENSE)。非商用であれば無料です。商用利用の場合は、事前に [issue](../../issues) でお問い合わせください。本プロジェクトは独立したもので、LG、Amazon、Rakuten、webosbrew プロジェクトとは関係ありません。ご利用は自己責任でお願いします。

ボタン操作を取得するコンポーネント [inputhookpp](https://github.com/sundermann/inputhookpp)（GPL-3.0）は、CleanYourTV に付属しています。このリポジトリには含まれておらず、変更もしていません。

バナーの写真 2 点（[メイン写真](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/)、[親指を立てた手](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)）は Pixabay のもので、[Pixabay コンテンツライセンス](https://pixabay.com/service/license-summary/)が適用されます。
