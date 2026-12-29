<img src="assets/icon.svg" width="88" alt="">

# Limitly

A tiny Mac menu bar app that shows how much of your Claude, Codex and OpenCode Go limits you've used.

Usually you find out about a limit when you hit it, halfway through something. Limitly tells you before that.

<img src="assets/preview.png" width="720" alt="Limitly's Overview page">

<sub>Sample numbers.</sub>

## What it does

- Shows your fullest limit in the menu bar. Click it to see every tool.
- Tells you if you'll run out before the reset, going by your speed so far.
- Suggests which tool to use next when one is almost full.
- Alerts you at 80%, 95% and 100%, and again when a nearly full limit resets.
- Keeps 30 days of history on your Mac.
- Turns your week into a picture you can post.
- Opens from anywhere with `⌃⌥L`.

There's also a small floating widget, a light and a dark look, and three menu bar styles.

<img src="assets/alert.png" width="372" alt="An alert: Claude is almost out, use Codex next">

<img src="assets/week.png" width="560" alt="The weekly picture: My week in AI">

## Small on purpose

An app that sits in your menu bar all day shouldn't cost you anything. This one is written entirely in [Blood](https://blood-lang.org) and draws its own screens. There's no Electron and no browser inside.

| | |
|---|---|
| App size | 1.2 MB |
| Memory with the widget on | about 25 MB |
| Memory with the dashboard full screen | 50 to 60 MB |
| CPU when idle | 0% |

Measured on an Apple silicon Mac with macOS 26.6. It goes higher for a moment while a window opens.

## What it supports

| Tool | Limits | Where the numbers come from |
|---|---|---|
| Claude Pro, Max and Ultra | 5-hour, weekly | Claude Code's [status line](https://code.claude.com/docs/en/statusline) |
| Codex | Whatever your plan has | Codex's own `codex app-server` |
| OpenCode Go | 5-hour, weekly, monthly | OpenCode's [usage endpoint](https://opencode.ai/docs/console/go/) |

Good to know:

- Claude's numbers cover your whole account, but only update while you use Claude Code in the terminal.
- API keys don't have plan limits, so there's nothing to show for them.
- I've used it with a real Claude plan. Codex and OpenCode Go are built from their docs and still need testing on real accounts. If something looks off, please open an issue.

## Is it safe?

- It never reads your Claude or Codex login, your cookies or your chats.
- No tracking and no account. Your history is one small file in `~/Library/Application Support/Limitly`.
- Your OpenCode key stays in the Mac's Keychain and is only sent to `opencode.ai`.
- It edits one file, and only after you click **Connect**. It adds a `statusLine` entry to `~/.claude/settings.json` and saves a copy of the old file first. Turn Claude off in Settings and the entry is removed.

## Install

There's no download yet, so you build it yourself. You need an Apple silicon Mac with macOS 15 or later, Apple's command line tools and [Blood 0.0.20](https://github.com/anomalyco/blood/releases/tag/v0.0.20).

```sh
git clone https://github.com/urvichawla/limitly.git
cd limitly
sh tools/build.sh
open build/Limitly.app
```

Move `Limitly.app` to Applications before you connect Claude Code, because the status line points to wherever the app is.

To run the tests, use `blood test`.

## Already have a status line?

Limitly won't replace it. Save this as a script, put your own command on the last line, and use the script as your `statusLine` command:

```sh
#!/bin/sh
input=$(cat)
printf '%s' "$input" | /Applications/Limitly.app/Contents/Helpers/limitly-statusline >/dev/null
printf '%s' "$input" | your-status-line
```

## Looking around the code

- `core` reads the limits and does the maths. The tests are here too.
- `app` is the menu bar app. Every macOS call it makes is listed in `app/mac.blood`.
- `hook` is the small program Claude Code runs for its status line.

Blood is very new and still changing, so a later version may need a few fixes here.

## License

[MIT](LICENSE)

The Claude and Codex logos are from [Simple Icons](https://simpleicons.org). All logos belong to their owners. Limitly isn't made by or connected to Anthropic, OpenAI or OpenCode.
