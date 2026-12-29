# Remap LG Magic Remote Buttons: Turn the Alexa Button into OK, Reversible

![A thumb pressing a TV remote in front of the words Remap LG OK](images/banner.png)

Is the OK button on your LG remote not working, or only when you press it very hard? Remap LG Remote makes another button, for example Alexa, send OK instead. It works on a **rooted** LG webOS TV, from a Windows PC, and **Undo.bat** gives the button back its old function.

**Used on:** LG 50QNED80 (webOS 25, version 10.3.2) with an MR24 Magic Remote

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Leave a tip" height="46"></a>
</p>

> [!NOTE]
> **Early version (0.1), tested on one TV.** Run it with `-Simulate` first.

## The problem: the OK button stopped working

On the LG Magic Remote, OK is the wheel itself, pressed down. It is used for almost everything: opening apps, choosing a video, pausing. When its contact gets dirty or worn, you have to press harder and harder, until it hardly works at all. The rest of the remote can still be fine.

Three signs that the button is the cause, and not the TV:

- OK works if you press it very hard
- the arrows, Home and volume respond normally
- new batteries change nothing

Cleaning around the wheel is worth trying first (see the [FAQ](#faq)). If that does not help, this tool moves OK to a button you do not use, so you can keep the remote.

## What has been tested

| Setup | Status |
|---|---|
| LG 50QNED80, webOS 10.3.2, MR24 remote, with CleanYourTV installed | Alexa button sends OK. Simulation, installing, status and undo. |
| Start after unplugging the TV | Not tested yet |
| OK with the pointer on screen | Not confirmed. The TV uses another code there, see the [FAQ](#faq). |
| Remapping to a button other than OK | Not tested on a TV |
| Simulated TV | Automatic tests for adding, removing, keeping other rules, attaching again and giving up |
| Other LG models, remotes and webOS versions | Not tested. The tool stops if it does not find what it needs. |
| LG TVs without root | Does not work |

## What it does

| Step | Change |
|---|---|
| Listens | You press the button, and the tool shows its code |
| Remaps | The TV receives the code you chose instead, OK by default. Holding the button works like holding the other one. |
| Keeps it | A small script on the TV sets it again each time the TV starts, about one minute after it turns on |

The remapped button loses its old function. The other buttons, and rules made by other tools, stay as they are.

## Prerequisites and dependencies

| What | Needed? | How you get it |
|---|---|---|
| LG webOS TV, **rooted** | Yes | Check your model on [CanI.RootMy.TV](https://cani.rootmy.tv/), then follow the [webosbrew guide](https://www.webosbrew.org/rooting/). Rooting has its own risks. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) with SSH Server on | Yes | On the TV: Homebrew Channel → Settings → **SSH Server**, then restart the TV |
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Yes | This tool uses the key hook that CleanYourTV puts on the TV. The hook is not included here. |
| Windows 10 or 11, with PowerShell 5.1 and OpenSSH Client | Yes | Included in Windows. If `ssh` is missing: Settings → System → Optional features. |
| TV and PC on the same network | Yes | |
| Internet connection | Only to download | |

## Quick start

![Four steps: open Start.bat, press the button, press Enter, undo](images/steps.png)

1. Turn the TV on. Find its IP address in the TV's network settings.
2. Extract the whole ZIP. Do not run it from inside the archive.
3. Open **Start.bat** and type the IP address.
4. When it says so, press the button you want to change, two or three times.
5. Press Enter to make it send OK, then try it on the TV.

## Undo

Open **Undo.bat** and type the IP address. The button works as before right away. If the PC is not available, run this on the TV as root:

```sh
sh /var/lib/webosbrew/init.d/70-remap-lg-remote undo
```

The key hook itself stays loaded, without rules from this tool, until the TV restarts.

## Command line

```powershell
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Learn
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1086=ok -Simulate
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Map 1086=ok
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\remap-remote.ps1 -Tv 192.168.1.50 -Undo
```

- `-Learn`: prints the codes of the buttons you press in the next 15 seconds
- `-Map`: `button=code`, separated by commas. `ok` means code 28. A second run adds to the first.
- `-Simulate`: shows what `-Map` would set
- `-Key`: the path of your SSH key, if it is not in the default place

Codes seen on the MR24 remote:

| Button | Code |
|---|---|
| Alexa | 1086 |
| Rakuten TV | 1044 |
| Home | 773 |
| Right arrow | 106 |
| OK, moving with the arrows | 28 |
| OK, with the pointer on screen | 272 |

## Use it with Claude Code, Codex or another AI CLI

[`AGENTS.md`](AGENTS.md) tells the agent how to work on the TV safely. Codex reads it automatically, and Claude Code loads it through `CLAUDE.md`. In any other tool, ask it to read `AGENTS.md` first.

> Read AGENTS.md. My rooted LG TV is at 192.168.1.50 and the OK button of the remote is worn out. Help me use another button for OK, and ask me before you change anything.

## Alternatives

| Tool | Better if you want |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | A button that opens an app or an input, from a menu on the TV. Its menu has no OK action. |
| [LG Input Hook](https://github.com/Simon34545/lginputhook) | An app on the TV that disables a button, replaces it or runs a command, without CleanYourTV |

## FAQ

**My LG remote's OK button does not work. Should I clean it first?** Yes. Take the batteries out and clean around the wheel with a cotton swab dampened with isopropyl alcohol. Remap it if that does not help.

**Can I use it without root?** No. LG does not let normal apps change what a button sends.

**Can it break the TV?** It does not change the firmware or system partitions. It loads a hook into LG's input service while the TV runs. If that service ends twice soon after, the script gives up and the remote stays as LG made it. Undo or a restart without the script removes it.

**The button does not click where the pointer is.** The TV uses code 28 with the arrows and 272 with the pointer. One button can send only one of them. Press an arrow first, then the button.

**The old function still works after I turn on the TV.** The script starts about one minute after the TV. Standby does not count as a restart.

**"Button already has another rule"?** CleanYourTV or another tool uses that button. Remove it there, then try again.

## Contributing

Open an [issue](../../issues) with your TV model, webOS version, remote model (for example MR24) and the button codes you found. Do not post passwords or SSH keys.

## License

[PolyForm Noncommercial 1.0.0](LICENSE). Free for noncommercial use. For commercial use, ask first in an [issue](../../issues). Independent project, not affiliated with LG, Amazon, Rakuten or the webosbrew project. Use at your own risk.

The key hook, [inputhookpp](https://github.com/sundermann/inputhookpp) (GPL-3.0), comes with CleanYourTV. It is neither included nor changed here.

The banner uses two photos from Pixabay ([main photo](https://pixabay.com/photos/remote-control-isolated-cut-out-hand-2116231/), [thumbs-up](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), which stay under the [Pixabay Content License](https://pixabay.com/service/license-summary/).
