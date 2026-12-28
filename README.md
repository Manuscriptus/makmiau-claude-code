# MakMiau for Claude Code

MakMiau is a small black cat who lives in your Mac menu bar. With this plugin he also keeps an eye on Claude Code, so you can look away while it works.

If you'd rather have a dog, a manul or a fox, you can swap him in the app.

## What he does

- Claude worked on a reply for 25 seconds or longer. He waves and tells you how long it took. He doesn't bother you about short replies.
- Claude has a question or needs your permission. He begs with his paw.
- You have several chats open. He tells you which folder it was.

## Setup

1. Get the free app from [makmiau.com](https://makmiau.com/en/?from=github). It needs macOS 13 or later. It isn't notarized, so the first time you open it you have to click Open Anyway in System Settings.
2. Paste this into Terminal, then restart Claude Code.

```
claude plugin marketplace add Manuscriptus/makmiau-claude-code
claude plugin install makmiau@makmiau
```

3. Did you add the hooks from makmiau.com to `~/.claude/settings.json` by hand before? Take them out, or the cat will tell you everything twice.

## Try it

- Ask Claude to "read this project and explain how it fits together" and switch to another window. When it's done, the cat waves.
- Ask Claude to "ask me three questions before you start". The cat starts begging when the first one comes up.
- Start chats in two different folders. The cat adds the folder name.

## If the cat stays quiet

Paste this into Terminal.

```
/Applications/MakMiau.app/Contents/MacOS/MakMiau say "hello"
```

If he says hello, the app is fine and the plugin isn't loaded yet. Restart Claude Code and look for makmiau in `/plugin`.

If he doesn't, check that the app is running and that "Listens to the terminal" is ticked in his settings. He also stays quiet when he's asleep, when he's hidden and while you're on a call.

`claude -p` and SDK runs don't count, because nobody is sitting in front of those.

## What it does with your data

The plugin is four hooks and [one short script](scripts/makmiau.sh). Claude Code gives the hook data to the script, and the script hands it to the app on your Mac. The plugin never goes online.

That data includes your prompt and Claude's last message. The app looks at the last message to see if there's a question at the end, and doesn't save it. What reaches the cat is the session ID, the folder name and whether there was a question. It travels as a macOS notification between processes, so other apps on your Mac could read those three things too.

The [privacy policy](https://makmiau.com/en/privacy/) covers the app and the website as well.

## Turning it off

Untick "Listens to the terminal" in the cat's settings, or run `claude plugin uninstall makmiau@makmiau` in Terminal.

## Good to know

The app is free but it isn't open source. This repository only has the plugin, under the MIT license. I make MakMiau on my own and it isn't affiliated with Anthropic.

Something broken, or you found a security problem? Open an issue or write to hello@makmiau.com.
