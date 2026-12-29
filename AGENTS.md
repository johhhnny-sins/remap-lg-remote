# Instructions for AI coding agents

This repo changes what a button of an LG remote sends, on a rooted webOS TV, over SSH from a Windows PC. You are working on someone's real TV, as root.

## Workflow

1. Ask for the IP address of the TV and, if needed, the path of the SSH key.
2. Check the state, which changes nothing: `powershell -NoProfile -ExecutionPolicy Bypass -File remap-remote.ps1 -Tv <ip> -Status`
3. Find the code with `-Learn`. It loads the key hook until the next restart, so ask first. Tell the user to press the button now: it listens for 15 seconds.
4. Preview with `-Map <code>=ok -Simulate`, and say that the button loses its old function.
5. After the user confirms, run the same command without `-Simulate`. Let the user try the button.

Undo: `powershell -NoProfile -ExecutionPolicy Bypass -File remap-remote.ps1 -Tv <ip> -Undo`

Do not run `remap-remote.ps1` without `-Learn`, `-Map`, `-Status` or `-Undo`: it waits for keyboard answers.

## Rules

- Never change the TV before the user confirms.
- Do not remap OK, Power or Back.
- Do not change rules of other tools in `keybinds.json`, SSH, telnet, the firmware or system partitions.
- If the hook does not attach, stop and report it. Do not load it into other processes.

## Editing this repo

- `tv/70-remap-lg-remote` runs as root on the TV with a plain `sh`. Keep it ASCII, with LF line endings.
- Test with `sh test/test.sh`, then with `-Simulate` on a TV.
