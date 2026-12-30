<img src="assets/icon.svg" width="88" alt="">

# Limitly

A tiny Mac menu bar app that shows how much of your Claude, Codex, GitHub Copilot, OpenCode Go and OpenRouter limits you've used.

Usually you find out about a limit when you hit it, halfway through something. Limitly tells you before that.

<img src="assets/preview.png" width="720" alt="Limitly's Overview page">

<sub>Sample numbers.</sub>

## What it does

- Shows your fullest limit in the menu bar. Click it to see every tool.
- Warns you if you're going too fast and will run out before the reset.
- Shows Claude's weekly limit for single models too, like Fable.
- Suggests which tool to use next when one is almost full.
- Alerts you at 50, 70, 80 or 90%, you pick, then at 95% and 100%. It tells you again when a nearly full limit resets.
- Keeps 30 days of history on your Mac.
- Turns your week into a picture you can post.
- Opens from anywhere with `⌃⌥L`.

There's also a small floating widget, a light and a dark look, and three menu bar styles.

<img src="assets/panel.png" width="342" alt="The menu bar panel, with every limit for Claude, Codex and Copilot">

<img src="assets/dashboard.png" width="720" alt="Limitly's Dashboard page, with every limit and a chart of the last 7 days">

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
| Claude Pro, Max and Ultra | 5-hour, weekly, weekly per model | Claude Code's own `/usage` command |
| Codex | Whatever your plan has | Codex's own `codex app-server` |
| GitHub Copilot Pro, Pro+ and Max | Monthly credits | GitHub's [billing API](https://docs.github.com/en/rest/billing/usage), through its `gh` tool |
| OpenCode Go | 5-hour, weekly, monthly | OpenCode's [usage endpoint](https://opencode.ai/docs/console/go/) |
| OpenRouter | Credits, or the limit on your key | OpenRouter's [key endpoint](https://openrouter.ai/docs/api-reference/limits) |

Claude, Codex and Copilot are there from the start. The other two are under **Add tool**.

Good to know:

- Claude's numbers cover your whole account. You need Claude Code on your Mac and signed in, but you don't have to keep it open.
- Copilot needs `gh` with GitHub's "user" permission. GitHub has no smaller one for this. Limitly shows you the command and you run it yourself.
- GitHub shares what you've used, not how much you get, so you pick your Copilot plan. Free, Student and company plans don't work yet.
- API keys don't have plan limits, so there's nothing to show for them.
- I've used it with a real Claude plan. The other four are built from their docs and still need testing on real accounts. If something looks off, please open an issue.

## Is it safe?

- It never reads your Claude, Codex or GitHub login, your cookies or your chats. It asks their own tools for the numbers.
- No tracking and no account. Your history is one small file in `~/Library/Application Support/Limitly`.
- When it opens, it asks GitHub if there's a newer version. Nothing about you or your limits is sent. You can turn this off on the About page.
- Your API keys stay in the Mac's Keychain. The OpenCode key is only sent to `opencode.ai`, and the OpenRouter key only to `openrouter.ai`.
- Normally it doesn't change any Claude files. If it can't read `/usage`, it offers Claude Code's [status line](https://code.claude.com/docs/en/statusline) as a backup. Only if you click **Connect** does it add a `statusLine` entry to `~/.claude/settings.json`, and it saves a copy of the old file first. Turn Claude off in Settings and the entry is removed.

## Install

Get the latest version from [Releases](https://github.com/urvichawla/limitly/releases/latest). You need an Apple silicon Mac with macOS 15 or later.

1. Open the `.dmg` and drag Limitly into Applications.
2. Open it. The app isn't notarized by Apple, so macOS will stop it the first time.
3. Go to System Settings → Privacy & Security and click **Open Anyway**. You only do this once.

Limitly lives in the menu bar, at the top of your screen.

## Build it yourself

You need Apple's command line tools and [Blood 0.0.20](https://github.com/anomalyco/blood/releases/tag/v0.0.20).

```sh
git clone https://github.com/urvichawla/limitly.git
cd limitly
sh tools/build.sh
open build/Limitly.app
```

`sh tools/package.sh` makes the `.dmg`, and `blood test` runs the tests.

## Already have a status line?

You only need this if you use the status line backup. Limitly won't replace yours. Save this as a script, put your own command on the last line, and use the script as your `statusLine` command:

```sh
#!/bin/sh
input=$(cat)
printf '%s' "$input" | /Applications/Limitly.app/Contents/Helpers/limitly-statusline >/dev/null
printf '%s' "$input" | your-status-line
```

## Looking around the code

- `core` reads the limits and does the maths. The tests are here too.
- `app` is the menu bar app. Every macOS call it makes is listed in `app/mac.blood`.
- `hook` is the small program Claude Code runs if you use the status line backup.

Blood is very new and still changing, so a later version may need a few fixes here.

## License

[MIT](LICENSE)

The Claude and Codex logos are from [Simple Icons](https://simpleicons.org). The Copilot and OpenRouter icons are simple drawings, not the official logos. All logos belong to their owners. Limitly isn't made by or connected to any of these companies.
