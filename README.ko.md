# LG 매직 리모컨 버튼 재설정: 어떤 버튼이든 다른 버튼처럼, 되돌리기 가능

![Remap LG TV 제목 옆에서 TV 리모컨을 누르는 엄지손가락](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · [Español](README.es.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · **한국어** · [Română](README.ro.md)

Remap LG Remote는 LG 매직 리모컨의 버튼이 다른 버튼의 역할을 하게 해 줍니다. Alexa, Netflix처럼 쓰지 않는 버튼에 필요한 기능을 넣을 수 있습니다. 예를 들어 OK 버튼이 닳았을 때 다른 버튼을 OK로 쓸 수 있습니다. **루팅된** LG webOS TV에서 작동하고 Windows PC에서 실행하며, **Undo.bat**을 실행하면 모든 버튼이 원래 기능으로 돌아갑니다.

**사용한 환경:** LG 50QNED80(webOS 25, 버전 10.3.2), 매직 리모컨 MR24

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

**이 도구를 고르는 이유**

- **어떤 버튼이든 OK로 바꿀 수 있음**: OK 버튼이 닳았을 때 유용합니다
- **코드를 찾을 필요 없음**: 리모컨에서 두 버튼을 누르면 됩니다
- **한 번에 모두 되돌리기**: **Undo.bat** 파일이 모든 버튼을 원래 기능으로 돌립니다

> [!NOTE]
> **초기 버전(0.1)이며 TV 한 대에서만 테스트했습니다.** 먼저 `-Simulate`로 실행해 보세요.

## 이럴 때 유용합니다

- **버튼이 닳았을 때.** OK 버튼을 아주 세게 눌러야 반응하거나 아예 반응하지 않는다면, 쓰지 않는 버튼으로 기능을 옮기고 리모컨을 계속 쓸 수 있습니다.
- **자꾸 잘못 누르는 버튼이 있을 때.** Alexa나 Netflix 버튼을 눌러도 문제없는 기능으로 바꾸세요.
- **버튼 위치가 불편할 때.** 엄지에 더 가까운 버튼에도 같은 기능을 넣을 수 있습니다.

두 버튼 모두 리모컨에서 직접 눌러 고르므로 버튼 코드를 알 필요가 없습니다.

버튼 문제일까요, TV 문제일까요? 방향 버튼, Home, 음량 버튼은 잘 되고, 건전지를 바꿔도 그대로이며, OK를 아주 세게 누르면 작동한다면 버튼 문제일 가능성이 큽니다. 먼저 버튼 주변을 닦아 보세요([FAQ](#faq) 참고).

## 테스트 현황

| 환경 | 결과 |
|---|---|
| LG 50QNED80, webOS 10.3.2, MR24 리모컨, CleanYourTV 설치됨 | Alexa 버튼이 OK를 보냅니다. 시뮬레이션, 설치, 상태 확인, 되돌리기도 확인했습니다. |
| TV 전원 플러그를 뽑았다가 켠 경우 | 아직 테스트하지 않음 |
| 화면에 포인터가 있을 때의 OK | 확인되지 않음. 이때 TV는 다른 코드를 사용합니다. [FAQ](#faq)를 참고하세요. |
| 다른 조합(예: Rakuten TV 버튼을 Home으로 사용) | 가상 TV에서만 테스트함 |
| 가상 TV | 두 버튼을 눌러 선택하기, 버튼 두 개를 한 번에 설정하기, 시뮬레이션, 상태 확인, 되돌리기, 다른 도구의 규칙 유지 |
| 다른 LG TV, 리모컨, webOS 버전 | 테스트하지 않음. 필요한 것을 찾지 못하면 도구가 멈춥니다. |
| 루팅하지 않은 LG TV | 작동하지 않음 |

## 기능

| 단계 | 바뀌는 내용 |
|---|---|
| 감지 | 바꾸고 싶은 버튼을 누릅니다 |
| 선택 | OK로 쓰려면 Enter를 누르고, 아니면 **P**를 입력한 뒤 따라 하게 할 버튼을 누릅니다 |
| 재설정 | 그때부터 TV는 두 번째 버튼의 코드를 받습니다 |
| 유지 | TV에 있는 작은 스크립트가 TV를 켤 때마다 약 1분 뒤 설정을 다시 적용합니다 |

재설정한 버튼은 원래 기능을 잃습니다. 다른 버튼과 다른 도구가 만든 규칙은 그대로 유지됩니다. 여러 버튼을 바꾸려면 버튼마다 도구를 한 번씩 실행하세요.

제한은 두 가지입니다. OK 버튼은 바꾸면 아무것도 선택할 수 없게 되므로 바꿀 수 없습니다. 또한 도구가 감지할 수 있는 버튼이어야 합니다. 언제든 TV를 끄고 뒤로 갈 수 있도록 Power와 Back 버튼도 바꾸지 마세요.

## 필요한 것

| 항목 | 필수 여부 | 구하는 방법 |
|---|---|---|
| **루팅된** LG webOS TV | 필수 | [CanI.RootMy.TV](https://cani.rootmy.tv/)에서 모델을 확인한 뒤 [webosbrew 가이드](https://www.webosbrew.org/rooting/)를 따르세요. 루팅 자체에도 위험이 있습니다. |
| SSH Server를 켠 [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | 필수 | TV에서 Homebrew Channel → Settings → **SSH Server**를 켠 다음 TV를 다시 시작하세요 |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | 필수 | 이 도구는 CleanYourTV가 TV에 설치하는 버튼 입력 후킹 모듈을 사용합니다. 모듈은 여기에 포함되어 있지 않습니다. |
| Windows 10 또는 11(PowerShell 5.1과 OpenSSH Client 포함) | 필수 | Windows에 포함되어 있습니다. `ssh`가 없으면 설정 → 시스템 → 선택적 기능에서 추가하세요. |
| 같은 네트워크에 연결된 TV와 PC | 필수 | |
| 인터넷 연결 | 다운로드할 때만 | |

## 빠른 시작

![네 단계: Start.bat 열기, 버튼 누르기, 새 기능 고르기, 되돌리기](images/steps.png)

1. TV를 켜고 네트워크 설정에서 IP 주소를 확인합니다.
2. ZIP 파일 전체의 압축을 풉니다. 압축 파일 안에서 바로 실행하지 마세요.
3. **Start.bat**을 열고 IP 주소를 입력합니다.
4. 안내가 나오면 바꾸고 싶은 버튼을 두세 번 누릅니다.
5. OK로 쓰려면 Enter를 누릅니다. 다른 기능으로 쓰려면 `P`를 입력하고 Enter를 누른 다음, 따라 하게 할 버튼을 누릅니다.
6. TV에서 사용해 봅니다.

## 되돌리기

**Undo.bat**을 열고 IP 주소를 입력합니다. 재설정한 모든 버튼이 바로 원래대로 작동합니다. PC를 쓸 수 없다면 TV에서 root로 다음을 실행하세요.

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

버튼 입력 후킹 모듈은 이 도구의 규칙이 없는 상태로 TV를 다시 시작할 때까지 남아 있습니다.

## 명령줄

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773 -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1044=773,1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`: 앞으로 15초 동안 누르는 버튼의 코드를 보여 줍니다
- `-Map`: `button=code` 형식이며 쉼표로 구분합니다. 예시에서는 Rakuten TV가 Home으로, Alexa가 OK로 작동합니다. 다시 실행하면 기존 설정에 추가됩니다.
- `-Simulate`: `-Map`이 설정할 내용을 보여 줍니다
- `-Key`: SSH 키가 기본 위치에 없을 때 키의 경로

MR24 리모컨에서 확인한 코드입니다. 리모컨마다 다를 수 있으니 `-Learn`으로 확인하세요.

| 버튼 | 코드 |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| 오른쪽 방향 버튼 | 106 |
| OK(방향 버튼으로 이동할 때) | 28 |
| OK(화면에 포인터가 있을 때) | 272 |

## Claude Code, Codex 등 AI CLI와 함께 쓰기

[`AGENTS.md`](AGENTS.md)에는 AI가 TV에서 안전하게 작업하는 방법이 적혀 있습니다. Codex는 자동으로 읽고, Claude Code는 `CLAUDE.md`를 통해 불러옵니다. 다른 도구에서는 `AGENTS.md`를 먼저 읽으라고 요청하세요.

> AGENTS.md를 읽어 줘. 루팅된 내 LG TV의 주소는 192.168.1.50이야. 리모컨 버튼 하나가 다른 버튼처럼 작동하게 도와주고, 무엇이든 바꾸기 전에 먼저 나에게 물어봐.

## 다른 도구와 비교

| 도구 | 크기 | 버튼을 고르는 방법 |
|---|---|---|
| **Remap LG Remote** | **0.5 MB, CleanYourTV 별도** | **리모컨에서 직접 누름** |
| [LG Input Hook 1.5.1](https://github.com/Simon34545/lginputhook) | 2.9 MB | 로그에서 코드를 찾음 |

2026년 12월 30일에 확인했습니다. LG Input Hook은 CleanYourTV 없이 작동하며, 버튼을 끄거나 명령을 실행할 수도 있습니다.

## 다른 도구

| 도구 | 이런 경우에 더 좋습니다 |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | TV 메뉴에서 버튼에 앱이나 입력 소스 열기를 지정하고 싶을 때. 메뉴에 OK 동작은 없습니다. |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | CleanYourTV 없이 TV 앱에서 버튼을 끄거나 바꾸거나 명령을 실행하고 싶을 때 |

TV도 느린가요? [Debloat LG TV](https://github.com/johhhnny-sins/debloat-lg-tv)는 마찬가지로 루팅된 LG TV의 메모리를 확보해 줍니다.

## FAQ

**Netflix, Alexa, Prime Video 버튼도 바꿀 수 있나요?** 네, 버튼을 눌렀을 때 도구가 감지하면 바꿀 수 있습니다. 지금까지 실제 TV에서 바꿔 본 것은 Alexa 버튼뿐입니다.

**LG 리모컨의 OK 버튼이 안 됩니다. 먼저 닦아야 하나요?** 네. 건전지를 빼고 이소프로필 알코올을 묻힌 면봉으로 휠 주변을 닦으세요. 그래도 안 되면 기능을 다른 버튼으로 옮기세요.

**루팅하지 않아도 되나요?** 아니요. LG는 일반 앱이 버튼이 보내는 신호를 바꾸도록 허용하지 않습니다.

**TV가 고장 날 수 있나요?** 펌웨어나 시스템 파티션은 바꾸지 않습니다. TV가 켜져 있는 동안 리모컨을 읽는 LG 서비스에 모듈을 불러옵니다. 그 직후 서비스가 두 번 종료되면 스크립트가 작업을 포기하고 리모컨은 LG의 원래 상태로 남습니다. 되돌리거나 스크립트 없이 다시 시작하면 모듈이 사라집니다.

**새 OK 버튼이 포인터가 있는 곳을 클릭하지 않습니다.** TV는 방향 버튼을 쓸 때 코드 28을, 포인터를 쓸 때 272를 사용하며, 버튼 하나는 둘 중 하나만 보낼 수 있습니다. 먼저 방향 버튼을 누른 다음 그 버튼을 누르세요.

**TV를 켠 뒤에도 버튼이 원래 기능으로 작동합니다.** 스크립트는 TV가 켜지고 약 1분 뒤에 시작됩니다. 대기 모드에서 켜는 것은 다시 시작이 아닙니다.

**"Button already has another rule"이 나오나요?** CleanYourTV나 다른 도구가 그 버튼을 쓰고 있습니다. 그곳에서 규칙을 지운 뒤 다시 시도하세요.

## 기여하기

[issue](../../issues)를 열고 TV 모델, webOS 버전, 리모컨 모델(예: MR24), 찾은 버튼 코드를 적어 주세요. 비밀번호나 SSH 키는 올리지 마세요.

질문이나 아이디어는 [Discussions](../../discussions)에 남겨 주세요.

## 라이선스

[PolyForm Noncommercial 1.0.0](LICENSE). 비상업적 용도로는 무료입니다. 상업적으로 쓰려면 먼저 [issue](../../issues)로 문의하세요. LG, Amazon, Rakuten, webosbrew 프로젝트와 관련 없는 독립 프로젝트입니다. 사용에 따른 책임은 사용자에게 있습니다.

버튼 입력 후킹 모듈인 [inputhookpp](https://github.com/sundermann/inputhookpp)(GPL-3.0)는 CleanYourTV와 함께 제공됩니다. 여기에는 포함되어 있지 않으며 수정하지도 않았습니다.

배너에 쓰인 사진 두 장([메인 사진](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/), [엄지를 든 손](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/))은 Pixabay에서 가져왔으며 [Pixabay 콘텐츠 라이선스](https://pixabay.com/service/license-summary/)가 적용됩니다.
